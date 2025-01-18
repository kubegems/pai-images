import argparse
import logging
import os
import requests
import json
import pyarrow as pa
from datasets import load_dataset
import textattack.augmentation as augmentation
import textattack.transformations as transformations
from textattack.constraints.semantics import WordEmbeddingDistance
from textattack.constraints.pre_transformation import (
    RepeatModification,
    StopwordModification,
)
import nltk
import OpenHowNet


logging.basicConfig(
    format="%(asctime)s - %(levelname)s - %(name)s -   %(message)s",
    datefmt="%Y-%m-%d %H:%M:%S",
    level=logging.INFO,
)
log = logging.getLogger(__name__)
log.setLevel(logging.DEBUG)


def enhance_item(
    input: dict,
    model: str,
    endpoint: str = "http://127.0.0.1:11434",
) -> dict:
    input_data = getattr(input, "data")
    prompt = f"""将下面的数据进行扩展，生成与之语义相似的新数据，输出至少三条，输出与原格式相同，多条数据之间用换行符分隔。
    ```
    {json.dumps(input_data, ensure_ascii=False)}
    ```
"""
    try:
        response = requests.post(
            f"{endpoint}/api/generate",
            json={
                "model": model or "qwen2.5:7b",
                "prompt": prompt,
                "format": "json",
            },
            headers={
                "Content-Type": "application/json",
            },
        )
        response.raise_for_status()  # 确保请求成功
        result = response.json()
        log.debug(f"response: {result}")
        output = result.get("response", "")
        json_output = json.loads(output)
        return json_output
    except Exception as e:
        log.error(f"Error: {e}")
        return input  # 出现错误时返回原始文本


def get_key_candidates(input: pa.Table, keys):
    for key in input.column_names:
        val = input[key].to_pylist()
        # check if value is a list of empty string
        if isinstance(val, list) and all([v == "" for v in val]):
            continue
        return key, val


def get_arumenter(
    model: str,
    word_swap_percent: float,
    transformations_per_example: int,
    lang="eng",
):
    # nltk.download("omw-1.4")
    # OpenHowNet.download()
    chain = [
        # transformations.WordSwapRandomCharacterInsertion(),  #  用于插入随机字符
        # transformations.WordInsertionRandomSynonym(),  #  用于插入同义词
        # transformations.WordSwapWordNet(language=lang),  # 用于替换同义词
        # transformations.WordSwapEmbedding(),  # 用于替换词向量
        transformations.WordSwapRandomCharacterDeletion(),  #  用于删除字符
        transformations.ChineseMorphonymCharacterSwap(),  #  用于扩展词汇
        # transformations.ChineseWordSwapHowNet(),
    ]
    constraints = [
        RepeatModification(),
        StopwordModification(),
    ]
    augmentation.EmbeddingAugmenter()
    if model:
        chain.append(transformations.WordSwapMaskedLM(model=model))
    return augmentation.Augmenter(
        transformation=transformations.CompositeTransformation(chain),
        constraints=constraints,
        pct_words_to_swap=word_swap_percent,
        transformations_per_example=transformations_per_example,
    )


def enhance_text(input, augmenter: augmentation.Augmenter) -> list:
    try:
        return augmenter.augment(input)
    except Exception as e:
        log.error(f"Error: {e}")
        return input


def enhance(table: pa.Table, augmenter) -> list:
    # append new data to the table
    row = table.slice(0, 1)
    colname, colval = get_key_candidates(row, ["input", "instruction"])
    if not colname:
        return table
    enhanced_data = enhance_text(colval[0], augmenter)
    # create new rows
    new_table = {col: [] for col in table.column_names}
    for data in enhanced_data:
        for k, v in table.to_pydict().items():
            if k == colname:
                new_table[k].append(data)
            else:
                new_table[k].append(v[0])
    return pa.table(new_table)


def dataset_enhancement(
    input: str = ".",
    output: str = "",
    endpoint: str = "",
    model: str = "",
    dataset_name: str = "",
    word_swap_percent: float = 0.2,
    transformations_per_example: int = 3,
):
    if os.path.isfile(input):
        output = output or f"{os.path.splitext(input)[0]}_enhanced"
        extension = os.path.splitext(input)[1]
        if not extension:
            log.error("please provide a valid file with extension")
            return
        loader_type = extension[1:]
        if loader_type == "jsonl":
            loader_type = "json"
        dataset = load_dataset(loader_type, data_files=input)
    else:
        output = output or f"{input}/enhanced/"
        dataset = load_dataset(input, name=dataset_name)

    augmenter = get_arumenter(model, word_swap_percent, transformations_per_example)
    # expand dataset every item to multiple items
    # and return a new dataset
    enhanced_dataset = dataset.map(
        lambda x: enhance(x.pa_table, augmenter), batched=True, batch_size=1
    )
    # save to jsonl fromat
    for split, split_dataset in enhanced_dataset.items():
        split_dataset.to_json(output + f"_{split}.jsonl", force_ascii=False)
    log.info(f"Enhanced dataset saved to {output}")


def main():
    parser = argparse.ArgumentParser(description="Enhance dataset using a model")
    parser.add_argument(
        "--input", type=str, help="dataset directory or name", default="/data"
    )
    parser.add_argument("--output", type=str, help="output")
    parser.add_argument("--endpoint", type=str, help="model endpoint")
    parser.add_argument("--dataset", type=str, help="sub dataset name")
    parser.add_argument("--model", type=str, help="model name")
    parser.add_argument(
        "--wordSwapPercent", type=float, help="word swap percent", default=0.2
    )
    parser.add_argument(
        "--transformationsPerExample",
        type=int,
        help="transformations per example",
        default=3,
    )
    args = parser.parse_args()
    dataset_enhancement(
        args.input,
        args.output,
        endpoint=args.endpoint,
        model=args.model,
        dataset_name=args.dataset,
        word_swap_percent=args.wordSwapPercent,
        transformations_per_example=args.transformationsPerExample,
    )


if __name__ == "__main__":
    main()
