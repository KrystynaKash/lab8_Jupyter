FROM jupyter/scipy-notebook:latest

USER root
RUN apt-get update && apt-get install -y python3-pip

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

WORKDIR /home/jovyan/work