FROM ghcr.io/local-inference-lab/vllm:release-10152026

# Install only the RunPod serverless wrapper deps without touching torch/vllm/b12x
RUN python3 -m pip install --no-cache-dir "runpod~=2.5.0" "aiohttp>=3.9" "certifi>=2026.10.19"

ARG MODEL_NAME=""
ARG MODEL_REVISION=""
ARG TOKENIZER_NAME=""
ARG TOKENIZER_REVISION=""
ARG QUANTIZATION=""
ARG BASE_PATH="/runpod-volume"

ENV MODEL_NAME=$MODEL_NAME \
    MODEL_REVISION=$MODEL_REVISION \
    TOKENIZER_NAME=$TOKENIZER_NAME \
    TOKENIZER_REVISION=$TOKENIZER_REVISION \
    QUANTIZATION=$QUANTIZATION \
    BASE_PATH=$BASE_PATH \
    HF_HOME="${BASE_PATH}/huggingface-cache/hub" \
    HUGGINGFACE_HUB_CACHE="${BASE_PATH}/huggingface-cache/hub" \
    HF_DATASETS_CACHE="${BASE_PATH}/huggingface-cache/datasets" \
    VLLM_CACHE_ROOT="${BASE_PATH}/vllm-cache" \
    HF_HUB_ENABLE_HF_TRANSFER=0 \
    TOKENIZERS_PARALLELISM=false

COPY src /src

ENTRYPOINT ["python3", "/src/main.py"]
