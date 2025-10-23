FROM mambaorg/micromamba:latest

USER root
RUN apt-get update && apt-get install -y --no-install-recommends bash tini git curl build-essential &&     rm -rf /var/lib/apt/lists/*

WORKDIR /workspace
RUN chown -R mambauser:users /workspace

COPY --chown=mambauser:users environment.yml /tmp/environment.yml
RUN micromamba create -y -n sds -f /tmp/environment.yml && micromamba clean --all --yes

ENV PATH=/opt/conda/envs/sds/bin:$PATH
ENV JUPYTER_TOKEN=dev
ENV PYTHONUNBUFFERED=1

EXPOSE 8888
CMD ["bash", "-lc", "micromamba run -n sds jupyter lab --ip=0.0.0.0 --port=8888 --no-browser --NotebookApp.token=$JUPYTER_TOKEN --ServerApp.root_dir=/workspace --NotebookApp.allow_root=True"]
