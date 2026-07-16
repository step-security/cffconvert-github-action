FROM python:3.13-alpine

RUN apk --no-cache add build-base curl jq
RUN python3 -m pip install cffconvert==2.0.0

WORKDIR /app

COPY entrypoint.sh /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
