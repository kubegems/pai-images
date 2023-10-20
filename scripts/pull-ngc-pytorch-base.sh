#!/bin/bash

# ngc image release every month
# name format is {year}.{month}-py3

versions=(22.06-py3 22.12-py3 23.06-py3)

pullbase() {
    arr=$1
    for version in ${arr[*]};do
        docker pull nvcr.io/nvidia/pytorch:${version}
    done
}


pullbase "${versions[*]}"
