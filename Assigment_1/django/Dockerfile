FROM python:3.13.2-bookworm

ENV PYTHONUNBUFFERED=1


WORKDIR /app
COPY . /app

#Run this as ONCE (Not multiple run commands) for performance install the vim-tiny 
#and remove the cache like you told in the class.
RUN apt-get update && \
    apt-get install -y vim-tiny && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* /var/cache/apt/archives/*

RUN pip install --no-cache-dir -r requirements.txt



#With this we tell the docker that whatever happens this folder is persistent data.
#If the user forget -v the docker run will create an anonymous volume this way we dont lose the actual data
VOLUME ["/app/db"]




CMD ["./start.sh"]
