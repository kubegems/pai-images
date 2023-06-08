FROM pytorch/pytorch:1.13.1-cuda11.6-cudnn8-devel

RUN apt update && apt install -y git openssh-server pdsh
RUN git clone https://github.com/THUDM/ChatGLM-6B.git /workspace/chatglm-6b

WORKDIR /workspace/chatglm-6b

RUN pip install -r requirements.txt
RUN pip install transformers==4.28.1 deepspeed==0.8.3 rouge_chinese nltk jieba datasets

