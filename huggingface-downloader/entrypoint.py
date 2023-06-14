#!/usr/bin/env python3

# https://huggingface.co/docs/datasets/quickstart
import argparse
from huggingface_hub import snapshot_download
from datasets import load_dataset

parser = argparse.ArgumentParser(description='download huggingface dataset',)
parser.add_argument("-t", "--type", nargs=1, type=str, choices=["model", "dataset"],
                    help='type of the download')
parser.add_argument("-p", "--path", nargs=1, type=str, default="./",
                    help='path to save the model or dataset')
parser.add_argument("name", nargs=1, type=str,
                    help='name of the model or dataset')
args = parser.parse_args()

if __name__ == "__main__":
    name, path, type = args.name[0], args.path[0], args.type[0]
    # dataset download must use load_dataset, not snapshot_download
    # dataset may contains data from external url.
    if type == "dataset":
        load_dataset(name, split='train').save_to_disk(path)
    else:
        snapshot_download(repo_id=name, local_dir=path, repo_type=type)
