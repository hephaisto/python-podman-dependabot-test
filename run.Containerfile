FROM docker.io/library/python:3.15@sha256:19e36b1a5ab24d9cc0d33d86a73f4a50c1e74cdce0ef4e638b5da6e915ae4364
ARG build_container

COPY ./requirements.txt /requirements.txt
RUN python -m pip install --no-deps -r /requirements.txt

# The application comes last since it will be updated every commit
# because the git revision changes. Even if you have high update rates
# for the lockfile, the wheel will change every build anyway.
COPY --from=${build_container} /out/*.whl /wheels/
RUN python -m pip install --no-deps /wheels/*.whl


ENTRYPOINT ["run-web-ui"]
