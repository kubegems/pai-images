#!/usr/bin/env python3

# https://huggingface.co/docs/datasets/quickstart
import argparse
import json
from os import environ
from huggingface_hub import snapshot_download
from huggingface_hub.hf_api import repo_info
from datasets import load_dataset
from kubernetes import client, config


def try_patch_back_metadata(name: str, repo_type: str = "model", token: str = None):
    ssname, ssnamespace = environ.get("PAI_STORAGE_SET_NAME"), environ.get(
        "PAI_STORAGE_SET_NAMESPACE"
    )
    if not ssname or not ssnamespace:
        print(
            "env PAI_STORAGE_SET_NAME or PAI_STORAGE_SET_NAMESPACE not set, skip patching back metadata"
        )
        return

    info = repo_info(name, repo_type=repo_type, token=token)
    metadata = {
        "tags": list(set(info.cardData.get("tags", []) + info.tags)),
        "language": info.cardData.get("language", None),
        "inference": info.cardData.get("inference", None),
        "license": info.cardData.get("license", None),
        # "pipeline_tag": info.pipeline_tag,
        # "model_type": repo_type if info.config is None else info.config.get("model_type", None),
    }

    config.load_kube_config()
    api = client.CustomObjectsApi()
    api.patch_namespaced_custom_object(
        group="pai.kubegems.io",
        version="v1beta1",
        plural="storagesets",
        name=ssname,
        namespace=ssnamespace,
        body={
            "metadata": {
                "annotations": {
                    "models.kubegems.io/repo-info": json.dumps(metadata),
                }
            }
        },
    )


def download(name: str, repo_type: str = "model", path: str = ".", token: str = None):
    # dataset download must use load_dataset, not snapshot_download
    # dataset may contains data from external url.
    if repo_type == "dataset":
        load_dataset(name, split="train", use_auth_token=token).save_to_disk(path)
    else:
        snapshot_download(repo_id=name, local_dir=path, repo_type=repo_type)


def main():
    parser = argparse.ArgumentParser(description="download huggingface dataset")
    supported_types = ["model", "dataset"]
    parser.add_argument("-t", "--type", nargs="?", choices=supported_types)
    parser.add_argument("--token", nargs="?", help="token to access private repo")
    parser.add_argument("name", nargs=1, help="name of the model or dataset")
    parser.add_argument("path", nargs="?", default="./", help="path to save")
    args = parser.parse_args()

    name, path, typ = args.name[0], args.path, args.type
    token = args.token

    # download model or dataset
    download(name, repo_type=typ, path=path, token=token)
    # patch back metadata to kubernetes
    try_patch_back_metadata(name, repo_type=typ, token=token)


if __name__ == "__main__":
    main()
