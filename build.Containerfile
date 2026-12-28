FROM docker.io/library/python:3.15@sha256:19e36b1a5ab24d9cc0d33d86a73f4a50c1e74cdce0ef4e638b5da6e915ae4364
ENV SOURCE_DATE_EPOCH=1700000000
RUN python -m pip install build
COPY ./requirements.txt /requirements.txt
RUN python -m pip install --no-deps -r /requirements.txt
COPY . /src
RUN python -m build --skip-dependency-check --outdir /out /src
