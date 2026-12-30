FROM docker.io/library/debian:13@sha256:44d3090379a2b9c3035efbb6c4176fcd8f10c4ee8cb929b545126f6dc320b02f
ARG build_container
ENV SOURCE_DATE_EPOCH=1700000000

RUN apt-get update && apt-get install --trivial-only \
	libexpat1=2.9.0-1~deb13u1 \
	libpython3.13-minimal=3.13.5-2+deb13u5 \
	python3.13-minimal=3.13.5-2+deb13u5 \
	python3-minimal=3.13.5-1 \
	media-types=13.0.0 \
	netbase=6.5 \
	libffi8=3.4.8-2 \
	libncursesw6=6.5+20250216-2 \
	readline-common=8.2-6 \
	libreadline8t64=8.2-6 \
	libpython3.13-stdlib=3.13.5-2+deb13u5 \
	python3.13=3.13.5-2+deb13u5 \
	libpython3-stdlib=3.13.5-1 \
	python3=3.13.5-1 \
	openssl=3.5.10-1~deb13u1 \
	ca-certificates=20250419+deb13u1 \
	libatomic1=14.2.0-19 \
	libgpm2=1.20.7-11+b2 \
	python3-pip-whl=25.1.1+dfsg-1 \
	python3-setuptools-whl=78.1.1-0.1 \
	python3.13-venv=3.13.5-2+deb13u5 \
	python3-venv=3.13.5-1 \
	;
RUN python3 -m venv /opt/env

COPY ./tests/requirements.txt /requirements.txt
RUN /opt/env/bin/python -m pip install --no-deps -r /requirements.txt
RUN /opt/env/bin/python -m playwright install-deps chromium
RUN /opt/env/bin/python -m playwright install chromium

COPY --from=${build_container} /out/*.whl /wheels/
RUN /opt/env/bin/python -m pip install --no-deps /wheels/*.whl


ENTRYPOINT ["/opt/env/bin/pytest"]
