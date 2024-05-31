# this script archived
#!/bin/bash

# ngc image tmp is not writeable
[[ ! -w /tmp ]] && chmod 0777 /tmp

# apt-key for nvidia/torch image
EXISTNEWKEY=$(apt-key list 2> /dev/null|grep 'EB69 3B30 35CD 5710 E231')
if [[ ! $EXISTNEWKEY ]];then
    apt-key adv --fetch-keys https://developer.download.nvidia.com/compute/cuda/repos/ubuntu1804/x86_64/3bf863cc.pub
fi

EXISTOLDKEY=$(apt-key list 2> /dev/null|grep 'AE09 FE4B BD22 3A84 B2CC')
if [[ ! $EXISTOLDKEY ]];then
    apt-key adv --fetch-keys https://developer.download.nvidia.com/compute/machine-learning/repos/ubuntu1804/x86_64/7fa2af80.pub
fi
