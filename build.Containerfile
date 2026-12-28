FROM docker.io/library/python:3.15@sha256:0f36e2be713cc9740668084fb1313a5bf7020eb9d5af26006026c5234b4fe5b6
ENV SOURCE_DATE_EPOCH=1700000000
RUN python -m pip install build
COPY ./requirements.txt /requirements.txt
RUN python -m pip install --no-deps -r /requirements.txt
COPY . /src
RUN python -m build --skip-dependency-check --outdir /out /src
