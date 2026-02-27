# Assignment 1 | Emiraldo Lamkja csd5059

## 1.

- **a**

To download existing images from Docker Hub we use the `pull` command. The syntax is:
```
docker pull IMAGE[:TAG]
```
In our case:
```
docker pull nginx:1.29.5
docker pull nginx:1.29.5-alpine
```

- **b**

To verify the images we have downloaded and check their details we use:
```
docker images
```
That gives us something like this:
```
REPOSITORY   TAG             IMAGE ID       CREATED        SIZE
nginx        1.29.5          0236ee02dcbc   25 hours ago   237MB
nginx        1.29.5-alpine   1d13701a5f9f   2 weeks ago    92.5MB
```
We clearly now see the sizes. Nginx has 237MB and the alpine version has 92.5MB.

- **c**

To start a container with specific settings we use the `run` command. We use the `-d` flag to run it in the background and the `-p` flag to map the `HOSTPORT` to the `CONTAINERPORT`.  

Our command:
```
docker run -d -p 8000:80 nginx:1.29.5
```
Afterwards, if we check at `http://localhost:8000` we get:
```
Welcome to nginx!
If you see this page, the nginx web server is successfully installed and working. Further configuration is required.

For online documentation and support please refer to nginx.org.
Commercial support is available at nginx.com.

Thank you for using nginx.
```

- **d**

To see all active containers and their status run:
```
docker ps
```
In our case:
```
CONTAINER ID   IMAGE          COMMAND                  CREATED         STATUS         PORTS                                     NAMES
faaa274e4bf9   nginx:1.29.5   "/docker-entrypoint.…"   5 minutes ago   Up 6 minutes   0.0.0.0:8000->80/tcp, [::]:8000->80/tcp   kind_banach
```
The `kind_banach` is our running container because of the image and port info.

- **e**

To see the logs of a container run:
```
docker logs CONTAINER ID OR NAME
```
In our case:
```
docker logs kind_banach
```
We get :
```
/docker-entrypoint.sh: /docker-entrypoint.d/ is not empty, will attempt to perform configuration
/docker-entrypoint.sh: Looking for shell scripts in /docker-entrypoint.d/
/docker-entrypoint.sh: Launching /docker-entrypoint.d/10-listen-on-ipv6-by-default.sh
10-listen-on-ipv6-by-default.sh: info: Getting the checksum of /etc/nginx/conf.d/default.conf
10-listen-on-ipv6-by-default.sh: info: Enabled listen on IPv6 in /etc/nginx/conf.d/default.conf
/docker-entrypoint.sh: Sourcing /docker-entrypoint.d/15-local-resolvers.envsh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/20-envsubst-on-templates.sh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/30-tune-worker-processes.sh
/docker-entrypoint.sh: Configuration complete; ready for start up
2026/02/26 18:57:01 [notice] 1#1: using the "epoll" event method
2026/02/26 18:57:01 [notice] 1#1: nginx/1.29.5
2026/02/26 18:57:01 [notice] 1#1: built by gcc 14.2.0 (Debian 14.2.0-19)
2026/02/26 18:57:01 [notice] 1#1: OS: Linux 6.6.87.2-microsoft-standard-WSL2
2026/02/26 18:57:01 [notice] 1#1: getrlimit(RLIMIT_NOFILE): 1048576:1048576
2026/02/26 18:57:01 [notice] 1#1: start worker processes
2026/02/26 18:57:01 [notice] 1#1: start worker process 29
2026/02/26 18:57:01 [notice] 1#1: start worker process 30
2026/02/26 18:57:01 [notice] 1#1: start worker process 31
2026/02/26 18:57:01 [notice] 1#1: start worker process 32
2026/02/26 18:57:01 [notice] 1#1: start worker process 33
2026/02/26 18:57:01 [notice] 1#1: start worker process 34
2026/02/26 18:57:01 [notice] 1#1: start worker process 35
2026/02/26 18:57:01 [notice] 1#1: start worker process 36
2026/02/26 18:57:01 [notice] 1#1: start worker process 37
2026/02/26 18:57:01 [notice] 1#1: start worker process 38
2026/02/26 18:57:01 [notice] 1#1: start worker process 39
2026/02/26 18:57:01 [notice] 1#1: start worker process 40
2026/02/26 18:57:01 [notice] 1#1: start worker process 41
2026/02/26 18:57:01 [notice] 1#1: start worker process 42
2026/02/26 18:57:01 [notice] 1#1: start worker process 43
2026/02/26 18:57:01 [notice] 1#1: start worker process 44
```


- **f**

To stop a container we run:
```
docker stop CONTAINER ID OR NAME
```
In our case:
```
docker stop kind_banach
```


- **g**

To start a container we run:
```
docker start CONTAINER ID OR NAME
```
In our case:
```
docker start kind_banach
```

- **h**

To remove a container we need to `stop` it first and then run the command:
```
docker rm CONTAINER NAME OR ID
```
In our case:
```
docker stop kind_banach
docker rm kind_banach
```

**Side Note**: You can forcefully delete a running container with:
```
docker rm -f CONTAINER ID OR NAME
```

---

## 2.

- **a**

To run a shell in a running container we need the command `exec -it`, which means execute terminal interactively. We add `bash` or `sh` at the end, so the full command is:
```
docker exec -it CONTAINER ID OR NAME bash
```
In our case:
```
docker exec -it hopeful_villani bash
```

Afterwards, after some googling, the HTML page is in the `/usr/share/nginx/html/index.html` directory. So we run `cd` inside the container:
```
cd /usr/share/nginx/html
```

**However**, our container doesn't have any text editor installed to edit the HTML, so I downloaded the `vim` editor with the commands:
```
apt-get update
apt-get install vim -y
```
Afterwards:
```
vim index.html
```
Edit the file and save. After going back to `http://localhost:8000` we see the changes.

- **b**

To get something from a container to our local computer, we don't actually download it, we `copy` it. So we need the `cp` command. It works like this:
```
docker cp DOCKER ID OR NAME:NAMEFILE OURFILEDESTINATION
```
So to download the `index.html` we do this:
```
docker cp hopeful_villani:/usr/share/nginx/html/index.html ./index.html
```

So I did some changes in the `index.html`, so it is time to "upload" it. We do the same thing but now in a different order:
```
docker cp OURFILEDESTINATION DOCKER ID OR NAME:NAMEFILE
```
In our case:
```
docker cp ./index.html hopeful_villani:/usr/share/nginx/html/index.html
```

- **c**

No, the changes are gone and we start from scratch. This happens because of how the Docker image structure is built. It uses layers (or blockchain as you called them in class) where the image layers are read-only and only the top container layer has write permissions. When we delete the container we are actually deleting that specific writable layer only, while the original image remains unchanged.

- **d**

I created a local folder named *test_site* with an *index.html* file inside. I used the `-v` flag to mount this folder to the container. This overrides the default Nginx page and serves my local file instead. The full command now:
```
docker run -d -p 8000:80 -v C:\Users\emila\Desktop\CSD\LastYear\Hy548\Assigment_1\test_site\index.html:/usr/share/nginx/html/index.html nginx:1.29.5
```

**Side Note**: You can use `PWD` instead of the full path, but because of compatibility issues I chose to give the full path.

---

## 3.

- **a**

Let's start with `vim-tiny` first. To install `vim-tiny` we need to add some lines in our `Dockerfile`. To pre-install packages in our container we use `RUN [commands]`.

It is best practice to have one `RUN` instead of many, for better performance.

In our case we have:    
```
RUN apt-get update && \
    apt-get install -y vim-tiny
```
**Side Note**: After installing packages it is better to clean the cache for faster build.

In our case:
```
RUN apt-get update && \
    apt-get install -y vim-tiny && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* /var/cache/apt/archives/*
```
Even though some people say that Docker images run `apt-get clean` automatically, I added it anyway to be sure.We still however need to manually remove `/var/lib/apt/lists/*` because these files are not removed by `clean` and they add several MB to the image size.


Moving on, after building the image and running the container for the first time, we can see that the app, and especially `sqlite`, needs a directory named `db` to run. Our container does not have this directory.

To include it, we can use `RUN` again and create it before the container starts. To do that, we add this in the `Dockerfile`:

```
RUN mkdir /app/db && chmod 777 /app/db
```
This way we create the directory and give permission to it.


Lastly, in our `Dockerfile` we need to inform Docker that `/app/db` is a volume. To do that we add:

```
VOLUME ["/app/db"]
```

This way Docker knows that this directory has `persistent` data. If the user runs the container without the `-v` flag,it will create an `anonymous volume` ensuring that the data persists even if the container is removed instead of storing them in the container temporary writable layer.

Even if the user deletes the container, the data will still be saved in a `volume`.

We are done with the image, so now it is time to build it. To build an image we run:
```
docker build .
```

It will automatically search for a `Dockerfile` in our current working directory. In our case i added the `-t` flag to remember which image I created. The command now is:

```
docker build -t TAG:VERSION .
```
In our case
```
docker build -t django .
```
If we do not specify a version, it will automatically add `latest`. After running this and then `docker images` we get:

```
REPOSITORY   TAG             IMAGE ID       CREATED          SIZE
django       latest          bac6acc1bc34   43 seconds ago   1.55GB
nginx        1.29.5          0236ee02dcbc   2 days ago       237MB
nginx        1.29.5-alpine   1d13701a5f9f   3 weeks ago      92.5MB
```


Now to run the container we could simply run `docker run django`, but we need to remember 3 important points:

1. If we check `start.sh` we can see that it uses a port, so we need to use the `-p` flag.
2. We want to run it in the background instead of locking the terminal, so we use the `-d` flag.
3. We need to set a `volume` and not let Docker use an `anonymous volume`, so we use the `-v` flag with a `named volume`.

All those points together give us:
```
docker run -d -p 8000:8000 -v django_volume:/app/db django 
```
I chose a named volume  `"django_volume"` because it is a good way to store data that Docker manages.
But during development, a `bind mount` something like `-v $(pwd)/db:/app/db` is better if we want to open and edit the `sqlite` file from our computer.

Now if we do docker ps we get our running container in the background:
```
CONTAINER ID   IMAGE     COMMAND        CREATED          STATUS          PORTS                                         NAMES
669d50a839e1   django    "./start.sh"   10 minutes ago   Up 10 minutes   0.0.0.0:8000->8000/tcp, [::]:8000->8000/tcp   musing_wu
```

To answer the question about which image is bigger we need both `images`.

Our edited `image` as we saw earlier is:
```
REPOSITORY   TAG             IMAGE ID       CREATED        SIZE
django       latest          bac6acc1bc34   18 hours ago   1.55GB
```

To get the other image we check the `FROM` line in our `Dockerfile`. It uses `FROM python:3.13.2-bookworm` so we pull it with:

```
docker pull python:3.13.2-bookworm
```
After running `docker images` now we get:
```
REPOSITORY   TAG               IMAGE ID       CREATED         SIZE
django       latest            7a8a288cbe14   18 hours ago    1.55GB
python       3.13.2-bookworm   4165118ed569   12 months ago   1.47GB
```

As we can see our image has 80MB difference.The 80MB difference between the base image and my final image is almost entirely due to the `Python dependencies` and `vim-tiny`, but not the `db` because it is created at runtime through `python manage.py migrate in start.sh` and is stored in a `volume` so it does not add to the final image size.


- **b**

To pass `DJANGO_DEBUG=0` or `DJANGO_DEBUG=1` we use the `-e` flag. This flag is used for `environment variables`.

So now we have:

```
docker run -d -p 8000:8000 -e DJANGO_DEBUG=0 -v django_volume:/app/db django 
```
After running this and going to `http://localhost:8000/` we get:
```
Hello world!
```
We need to stop (or delete) the container and run a new one to free the port.

For `DJANGO_DEBUG=1`:
```
docker run -d -p 8000:8000 -e DJANGO_DEBUG=1 -v django_volume:/app/db django 
```
After running this and going to `http://localhost:8000/` we get:
```
Hello world! (DEBUG is on)
```
One big difference appears when we navigate to a page that does not exist.

For example if we go to `http://localhost:8000/asdsad` with `DJANGO_DEBUG=1` we get:
```
Page not found (404)
Request Method:	GET
Request URL:	http://localhost:8000/asdsad
Using the URLconf defined in mysite.urls, Django tried these URL patterns, in this order:

[name='index']
admin/
The current path, asdsad, didn’t match any of these.

You’re seeing this error because you have DEBUG = True in your Django settings file. Change that to False, and Django will display a standard 404 page.
```
Instead of simple `Page not found (404) ` which we get in production mode.

- **c**

To upload an image to `Docker Hub` we first need to log in:
```
docker login
```

After logging in, we use `tag` to create an alias for our image.  
The image must follow this format: `username/image_name:version`.

If the version is not specified, Docker will automatically add `latest`.

In my case:
```
docker tag django emiraldol/django  
```
Lastly, we push it to `Docker Hub` using:
```
docker push emiraldol/django
```

## 4.

I will explain the code from `HY548/.github/workflows/main.yml` step by step.
```
name: Build and push the image
on: 
  workflow_dispatch 
```
`name` specifies the name of the workflow. `on` defines the event trigger for GitHub Actions. In our case we wanted manual interferance  so i had to go with `workflow_dispatch` which you need to trigger yourself


Moving on we have:
```
jobs:
  build_container:
    runs-on: ubuntu-22.04
    steps:
      - name: Checkout code
        uses: actions/checkout@v4
      - name: Login to Docker Hub
        uses: docker/login-action@v3
        with:
          username: ${{ secrets.DOCKERHUB_USERNAME }}
          password: ${{ secrets.DOCKERHUB_TOKEN }}
```
`jobs` define what the workflow will do. Our first and only job is named `build_container`. We need to specify where it should run with `runs-on` and in this case i randomly chose a version of `ubuntu`.

Next, we have `steps` which lists the steps for a job. Each step starts with `- name`. In our case the first step is a `GitHub action` named `Checkout`. We named it "Checkout code" and it uses `actions/checkout@v4`. `uses` means we are using an existing action. The checkout action basically copies our repository to the `VM` where the workflow runs.

Additionally we have another `step` named "Login to Docker Hub" which this time `uses` a Docker action named `docker/login-action@v3`. As the name suggests it logs you into `Docker Hub`. We use `with` to pass our credentials which in my case are stored in `GitHub Actions secrets`.

Lastly we have our last `step`:
```
      - name: Build and push
        uses: docker/build-push-action@v6
        with:
          context: ./Assigment_1/django
          file: ./Assigment_1/django/Dockerfile
          push: true
          tags: emiraldol/django
```
This `step` uses an existing Docker action named `build-push-action@v6`. `context` sets `./Assigment_1/django` as the root directory in the `VM` and `file` specifies the location of the `Dockerfile` that Docker should use. `push` is an argument for the custom action which when set to true pushes the image to `Docker Hub`. Finally `tags` set the Docker image tag.


Thank you for reading,

**Emiraldo Lamkja**

