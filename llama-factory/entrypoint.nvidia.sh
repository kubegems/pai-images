#!/bin/bash
set -e

/etc/init.d/ssh start

if [[ "${framework_type}" == "deepspeed" ]]; then
    if [[ -n "${zero_stage}" ]] && [[ "${offload}" == "true" ]]; then
        cp /app/LLaMA-Factory/examples/deepspeed/ds_z${zero_stage}_offload_config.json > /app/ds_z${zero_stage}_offload_config.json
        if [[ "$optim" == "OneBitAdam" ]];then
            jq '. + {optimizer: {type: "OneBitAdam", params: {lr: 4e-4, weight_decay: 0.01, bias_correction: false, freeze_step: 23000, comm_backend_name: "nccl"}}}' /app/LLaMA-Factory/examples/deepspeed/ds_z${zero_stage}_offload_config.json > /app/ds_z${zero_stage}_offload_config.json
        elif [[ "$optim" == "LAMB" ]];then
            jq '. + {optimizer: {type: "LAMB", params: {bias_correction: true, betas: [0.9, 0.999], eps: 1e-08, max_coeff: 10.0, min_coeff: 0.01, eps_inside_sqrt: false}}}' /app/LLaMA-Factory/examples/deepspeed/ds_z${zero_stage}_offload_config.json > /app/ds_z${zero_stage}_offload_config.json
        fi
    elif [ -n "$zero_stage" ] && [ "$offload" != "true" ]; then
        cp /app/LLaMA-Factory/examples/deepspeed/ds_z${zero_stage}_config.json > /app/ds_z${zero_stage}_config.json
        if [[ "$optim" == "OneBitAdam" ]];then
            jq '. + {optimizer: {type: "OneBitAdam", params: {lr: 4e-4, weight_decay: 0.01, bias_correction: false, freeze_step: 23000, comm_backend_name: "nccl"}}}' /app/LLaMA-Factory/examples/deepspeed/ds_z${zero_stage}_config.json > /app/ds_z${zero_stage}_config.json
        elif [[ "$optim" == "LAMB" ]];then
            jq '. + {optimizer: {type: "LAMB", params: {bias_correction: true, betas: [0.9, 0.999], eps: 1e-08, max_coeff: 10.0, min_coeff: 0.01, eps_inside_sqrt: false}}}' /app/LLaMA-Factory/examples/deepspeed/ds_z${zero_stage}_config.json > /app/ds_z${zero_stage}_config.json
        fi
    else
        cp /app/LLaMA-Factory/examples/deepspeed/ds_z${zero_stage}_config.json > /app/ds_z${zero_stage}_config.json
        if [[ "$optim" == "OneBitAdam" ]];then
            jq '. + {optimizer: {type: "OneBitAdam", params: {lr: 4e-4, weight_decay: 0.01, bias_correction: false, freeze_step: 23000, comm_backend_name: "nccl"}}}' /app/LLaMA-Factory/examples/deepspeed/ds_z${zero_stage}_config.json > /app/ds_z${zero_stage}_config.json
        elif [[ "$optim" == "LAMB" ]];then
            jq '. + {optimizer: {type: "LAMB", params: {bias_correction: true, betas: [0.9, 0.999], eps: 1e-08, max_coeff: 10.0, min_coeff: 0.01, eps_inside_sqrt: false}}}' /app/LLaMA-Factory/examples/deepspeed/ds_z${zero_stage}_config.json > /app/ds_z${zero_stage}_config.json
        fi
    fi
fi
exec "$@" 