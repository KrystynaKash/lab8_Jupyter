FROM jupyter/scipy-notebook:latest

USER root

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

WORKDIR /home/jovyan/work

CMD ["start-notebook.sh", "--NotebookApp.token=''"]