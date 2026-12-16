FROM base

RUN apt update \
    && apt install -y \
       python3-pip \
       python3-dev \
       python3-venv \
       iputils-ping \
       build-essential \
       graphviz \
       graphviz-dev \
    && rm -rf /var/lib/apt/lists/*

COPY configs/requirements.txt /root/

RUN cd /root \
    && mkdir venvs \
    && python3 -m venv venvs/default \
    && echo "source /root/venvs/default/bin/activate" >> .bashrc \
    && source /root/venvs/default/bin/activate \
    && pip install --no-cache-dir --upgrade pip \
    && pip install --no-cache-dir -r requirements.txt \
    && rm requirements.txt