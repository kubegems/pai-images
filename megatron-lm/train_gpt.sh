#!/bin/bash

export CUDA_DEVICE_MAX_CONNECTIONS=1
GPUS_PER_NODE=${GPUS_PER_NODE:-1}
MASTER_ADDR=${MASTER_ADDR:-localhost}
MASTER_PORT=${MASTER_PORT:-6000}
NUM_NODES=${NUM_NODES:-1}
NODE_RANK=${NODE_RANK:-0}
WORLD_SIZE=$(($GPUS_PER_NODE*$NUM_NODES))

CHECKPOINT_PATH=${CHECKPOINT_PATH:-ckpt}
TENSORBOARD_LOGS_PATH=${TENSORBOARD_LOGS_PATH:-/workspace/output/logs}
VOCAB_FILE=${VOCAB_FILE:-/workspace/datasets/data/gpt2-vocab.json}
MERGE_FILE=${MERGE_FILE:-/workspace/datasets/data/gpt2-merges.txt}
DATA_PATH=${DATA_PATH:-/workspace/datasets/data/meg-gpt2_text_document}

# 模型参数
NUM_LAYERS=${NUM_LAYERS:-12}
HIDDEN_SIZE=${HIDDEN_SIZE:-512}
NUM_ATTENTION_HEADS=${NUM_ATTENTION_HEADS:-8}
SEQ_LENGTH=${SEQ_LENGTH:-1024}
MAX_POSITION_EMBEDDINGS=${MAX_POSITION_EMBEDDINGS:-1024}
ATTENTION_BACKEND=${ATTENTION_BACKEND:-auto}

# 训练参数
MICRO_BATCH_SIZE=${MICRO_BATCH_SIZE:-4}
GLOBAL_BATCH_SIZE=${GLOBAL_BATCH_SIZE:-8}
TOKENIZER_TYPE=${TOKENIZER_TYPE:-GPT2BPETokenizer}
TRAIN_ITERS=${TRAIN_ITERS:-1000}
WEIGHT_DECAY=${WEIGHT_DECAY:-0.1}
ADAM_BETA1=${ADAM_BETA1:-0.9}
ADAM_BETA2=${ADAM_BETA2:-0.95}
INIT_METHOD_STD=${INIT_METHOD_STD:-0.006}
CLIP_GRAD=${CLIP_GRAD:-1.0}
FP16=${FP16:-"--fp16"}
LR=${LR:-6.0e-5}
LR_DECAY_STYLE=${LR_DECAY_STYLE:-cosine}
MIN_LR=${MIN_LR:-6.0e-6}
LR_WARMUP_FRACTION=${LR_WARMUP_FRACTION:-.001}
LR_DECAY_ITERS=${LR_DECAY_ITERS:-1000}

# 并行参数
TENSOR_MODEL_PARALLEL_SIZE=${TENSOR_MODEL_PARALLEL_SIZE:-1}
PIPELINE_MODEL_PARALLEL_SIZE=${PIPELINE_MODEL_PARALLEL_SIZE:-1}

# 数据参数
SPLIT=${SPLIT:-949,50,1}

# 日志与评估参数
LOG_INTERVAL=${LOG_INTERVAL:-100}
SAVE_INTERVAL=${SAVE_INTERVAL:-1000}
EVAL_INTERVAL=${EVAL_INTERVAL:-1000}
EVAL_ITERS=${EVAL_ITERS:-10}

DISTRIBUTED_ARGS=(
    --nproc_per_node $GPUS_PER_NODE
    --nnodes $NUM_NODES
    --master_addr $MASTER_ADDR
    --master_port $MASTER_PORT
)

GPT_MODEL_ARGS=(
    --num-layers $NUM_LAYERS
    --hidden-size $HIDDEN_SIZE
    --num-attention-heads $NUM_ATTENTION_HEADS
    --seq-length $SEQ_LENGTH
    --max-position-embeddings $MAX_POSITION_EMBEDDINGS
    --attention-backend $ATTENTION_BACKEND
)

TRAINING_ARGS=(
    --micro-batch-size $MICRO_BATCH_SIZE
    --global-batch-size $GLOBAL_BATCH_SIZE
    --tokenizer-type $TOKENIZER_TYPE
    --train-iters $TRAIN_ITERS
    --weight-decay $WEIGHT_DECAY
    --adam-beta1 $ADAM_BETA1
    --adam-beta2 $ADAM_BETA2
    --init-method-std $INIT_METHOD_STD
    --clip-grad $CLIP_GRAD
    $FP16
    --lr $LR
    --lr-decay-style $LR_DECAY_STYLE
    --min-lr $MIN_LR
    --lr-warmup-fraction $LR_WARMUP_FRACTION
    --lr-decay-iters $LR_DECAY_ITERS
)

MODEL_PARALLEL_ARGS=(
    --tensor-model-parallel-size $TENSOR_MODEL_PARALLEL_SIZE
    --pipeline-model-parallel-size $PIPELINE_MODEL_PARALLEL_SIZE
)

DATA_ARGS=(
    --data-path $DATA_PATH
    --vocab-file $VOCAB_FILE
    --merge-file $MERGE_FILE
    --split $SPLIT
)

EVAL_AND_LOGGING_ARGS=(
    --log-interval $LOG_INTERVAL
    --save-interval $SAVE_INTERVAL
    --eval-interval $EVAL_INTERVAL
    --save $CHECKPOINT_PATH
    --load $CHECKPOINT_PATH
    --eval-iters $EVAL_ITERS
    --tensorboard-dir $TENSORBOARD_LOGS_PATH
)

torchrun "${DISTRIBUTED_ARGS[@]}" pretrain_gpt.py \
    "${GPT_MODEL_ARGS[@]}" \
    "${TRAINING_ARGS[@]}" \
    "${MODEL_PARALLEL_ARGS[@]}" \
    "${DATA_ARGS[@]}" \
    "${EVAL_AND_LOGGING_ARGS[@]}"
