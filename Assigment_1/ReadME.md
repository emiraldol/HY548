# Assignment 1 | Emiraldo Lamkja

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

To start a container with specific settings we use the `run` command. We use the `-d` flag to run it in the background and the `-p` flag to map the HOSTPORT to the CONTAINERPORT. Our command:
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

To remove a container we need to stop it first and then run the command:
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

**However**, our container doesn't have any editor installed to edit the HTML, so I downloaded the `vim` editor with the commands:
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