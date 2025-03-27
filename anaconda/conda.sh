#!/bin/bash
set -x
set -e
if [ "$#" -lt 4 ]; then
	echo "Usage: $0 dir python-version pip-server requirement-file conda-sources..."
	exit 1
fi

prefix="$1"
pythonversion="$2"
pipserver="$3"
requirements="$4"
shift 4
echo "need add cond resources: $@"
for arg in "$@"; do
	conda config --add default_channels $arg
done
conda config --set show_channel_urls yes
name=`echo $HOSTNAME | awk -F '-' '{print $4}'`
if [ ! -d "$prefix" ]; then
	echo "'$prefix' is not exist"
	exit 1
fi

echo "Creating and initializing conda environment"
conda create --prefix=${prefix} --yes python=${pythonversion}

echo "Conda create finished"
source activate ${prefix}

echo "install ipykernel"
conda install -p ${prefix} --yes ipykernel

echo "set ${prefix} ipykernel into Jupyter Notebook "
python -m ipykernel install --user --name "${name}" --display-name "${name}"

echo "Set pip server"
pip config set global.index-url "${pipserver}"

echo "Installing dependencies from '$requirements' using pip..."
pip install -r ${requirements}

echo "Conda init python env finished"