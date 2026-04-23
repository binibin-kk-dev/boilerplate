FROM python:3.12-slim

WORKDIR /app

COPY ./app/requirements.txt /app/requirements.txt
COPY ./app/frontend /app/frontend
# COPY ./app/frontend/package*.json /app/frontend/

ENV PYTHONUNBUFFERED=1
ENV TZ=Asia/Seoul
ENV DEBIAN_FRONTEND=noninteractive
ENV DEBCONF_NONINTERACTIVE_SEEN=true

RUN echo "tzdata tzdata/Areas select Asia" | debconf-set-selections && \
    echo "tzdata tzdata/Zones/Asia select Seoul" | debconf-set-selections

RUN apt-get update && apt-get install -y --no-install-recommends \
    python3-dev \
    python3-pip \
    build-essential \
    cmake \
    net-tools \
    vim \
    openssh-server \
    curl \
    tzdata \
    default-libmysqlclient-dev \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL https://deb.nodesource.com/setup_22.x | bash - \
    && apt-get update \
    && apt-get install -y nodejs

RUN ln -sf /usr/bin/python3 /usr/bin/python \
    && ln -sf /usr/bin/pip3 /usr/bin/pip \
    && ln -sf /usr/bin/pydoc3 /usr/bin/pydoc \
    && ln -sf /usr/bin/python3-config /usr/bin/python-config

RUN python3 -m pip install --upgrade pip

RUN pip install -r /app/requirements.txt

RUN cd /app/frontend && npm install