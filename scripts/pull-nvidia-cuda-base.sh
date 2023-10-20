#!/bin/bash

versions=(12.2.0 11.8.0 11.7.1 11.6.2 11.5.2 11.4.3 11.2.2 11.1.1 11.0.3)
system=ubuntu20.04
kind=devel

pullbase() {
    arr=$1
    for version in ${arr[*]};do
        docker pull nvidia/cuda:${version}-${2}-${3}
    done
}


pullbase "${versions[*]}" $kind $system
