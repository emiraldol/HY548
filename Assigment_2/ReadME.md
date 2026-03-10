# Assignment 2 | Emiraldo Lamkja csd5059

## 1.

- **a**

After installing `minikube` from  
*https://minikube.sigs.k8s.io/docs/start/?arch=%2Fwindows%2Fx86-64%2Fstable%2F.exe+download*  
we run:

```
minikube start
```

to start `minikube`.

To create the `pod` we must first create a `yaml` file.  
My `yaml` file:

```
apiVersion: v1
kind: Pod
metadata:
  name: nginx-pod
spec:
  containers:
  - name: nginx
    image: nginx:1.29.5-alpine
    ports:
    - containerPort: 80
      name: http
      protocol: TCP
```

This file is included in `Assignment_2/Nginx.yaml`.  
After being to the same `directory` we run:

```
kubectl apply -f Nginx.yaml
```

If the command is successful it returns:

```
pod/nginx-pod created
```

We can verify that everything is running using the command:

```
kubectl get pods
```

which returns something like:

```
NAME        READY   STATUS    RESTARTS   AGE
nginx-pod   1/1     Running   0          12m
```

- **b**

To forward a `port` to a `container` inside a `pod` we run:

```
kubectl port-forward *PODNAME* 8080:80
```

In our case:

```
kubectl port-forward nginx-pod 8080:80
```

- **c**

To view the logs of the `container` inside the `pod` we run:

```
kubectl logs *PODNAME*
```

In our case:

```
kubectl logs nginx-pod
```

which gives the following output:

```
C:\Users\emila\Desktop\CSD\LastYear\Hy548\Assigment_2>kubectl logs nginx-pod
/docker-entrypoint.sh: /docker-entrypoint.d/ is not empty, will attempt to perform configuration
/docker-entrypoint.sh: Looking for shell scripts in /docker-entrypoint.d/
/docker-entrypoint.sh: Launching /docker-entrypoint.d/10-listen-on-ipv6-by-default.sh
10-listen-on-ipv6-by-default.sh: info: Getting the checksum of /etc/nginx/conf.d/default.conf
10-listen-on-ipv6-by-default.sh: info: Enabled listen on IPv6 in /etc/nginx/conf.d/default.conf
/docker-entrypoint.sh: Sourcing /docker-entrypoint.d/15-local-resolvers.envsh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/20-envsubst-on-templates.sh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/30-tune-worker-processes.sh
/docker-entrypoint.sh: Configuration complete; ready for start up
2026/03/09 15:42:04 [notice] 1#1: using the "epoll" event method
2026/03/09 15:42:04 [notice] 1#1: nginx/1.29.5
2026/03/09 15:42:04 [notice] 1#1: built by gcc 15.2.0 (Alpine 15.2.0)
2026/03/09 15:42:04 [notice] 1#1: OS: Linux 6.6.87.2-microsoft-standard-WSL2
2026/03/09 15:42:04 [notice] 1#1: getrlimit(RLIMIT_NOFILE): 1048576:1048576
2026/03/09 15:42:04 [notice] 1#1: start worker processes
2026/03/09 15:42:04 [notice] 1#1: start worker process 30
2026/03/09 15:42:04 [notice] 1#1: start worker process 31
2026/03/09 15:42:04 [notice] 1#1: start worker process 32
2026/03/09 15:42:04 [notice] 1#1: start worker process 33
2026/03/09 15:42:04 [notice] 1#1: start worker process 34
2026/03/09 15:42:04 [notice] 1#1: start worker process 35
2026/03/09 15:42:04 [notice] 1#1: start worker process 36
2026/03/09 15:42:04 [notice] 1#1: start worker process 37
2026/03/09 15:42:04 [notice] 1#1: start worker process 38
2026/03/09 15:42:04 [notice] 1#1: start worker process 39
2026/03/09 15:42:04 [notice] 1#1: start worker process 40
2026/03/09 15:42:04 [notice] 1#1: start worker process 41
2026/03/09 15:42:04 [notice] 1#1: start worker process 42
2026/03/09 15:42:04 [notice] 1#1: start worker process 43
2026/03/09 15:42:04 [notice] 1#1: start worker process 44
2026/03/09 15:42:04 [notice] 1#1: start worker process 45
127.0.0.1 - - [09/Mar/2026:15:58:41 +0000] "GET / HTTP/1.1" 200 615 "-" "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36" "-"
2026/03/09 15:58:41 [error] 30#30: *1 open() "/usr/share/nginx/html/favicon.ico" failed (2: No such file or directory), client: 127.0.0.1, server: localhost, request: "GET /favicon.ico HTTP/1.1", host: "localhost:8080", referrer: "http://localhost:8080/"
127.0.0.1 - - [09/Mar/2026:15:58:41 +0000] "GET /favicon.ico HTTP/1.1" 404 555 "http://localhost:8080/" "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36" "-"
127.0.0.1 - - [09/Mar/2026:15:58:42 +0000] "GET / HTTP/1.1" 304 0 "-" "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36" "-"
127.0.0.1 - - [09/Mar/2026:15:58:43 +0000] "GET / HTTP/1.1" 304 0 "-" "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36" "-"
127.0.0.1 - - [09/Mar/2026:15:58:43 +0000] "GET / HTTP/1.1" 304 0 "-" "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36" "-"
```

- **d**

To open a shell inside a `container` within a `pod` we run:

```
kubectl exec -it *PODNAME* -- /bin/sh
```

In our case:

```
kubectl exec -it nginx-pod -- /bin/sh
```

This opens a shell inside the container.

The `HTML` page is located in the `/usr/share/nginx/html/index.html` directory.  
Therefore we navigate to it using:

```
cd /usr/share/nginx/html
```

To edit the `HTML` page we can use `vi` which is already installed in the container:

```
vi index.html
```

After editing the first sentence and refreshing the browser we get:

```
Welcome to MY nginx!
If you see this page, the nginx web server is successfully installed and working. Further configuration is required.

For online documentation and support please refer to nginx.org.
Commercial support is available at nginx.com.

Thank you for using nginx.
```

- **e**

To "download" the `index.html` file we use the `cp` command which copies files from the `container` running inside the `pod` to our local machine.

We run:

```
kubectl cp *PODNAME*:<PATH> <PATH>
```

In our case:

```
kubectl cp nginx-pod:/usr/share/nginx/html/index.html ./index.html
```

After making some changes to the `index.html` file locally we need to "upload" it back to the `container` inside the `pod`.

We run:

```
kubectl cp <PATH> demo:<PATH>
```

in our case:

```
kubectl cp ./index.html nginx-pod:/usr/share/nginx/html/index.html
```

Now refreshing the browser we get:

```
Welcome to CSDDDDDDDDDDDDDDDD!
OMG I LOVEE BANANASSSSSSSSSSSS.

america vs iran before gta 6 is crazyy nginx.org.
Commercial support is available at nginx.com.

Thank you for using nginx.
```

- **f**

To stop and delete the `pod` running the `container` we run:

```
kubectl delete -f Nginx.yaml
```

Now if we run:

```
kubectl get pods
```

we get :

```
C:\Users\emila\Desktop\CSD\LastYear\Hy548\Assigment_2>kubectl get pods
No resources found in default namespace.
```

## 2.

- **a**


We created both the `ConfigMap` and the `Job` inside a single file named `wget_csd.yaml`.
We start by creating the `ConfigMap`.This is where we store the script that will run inside our container.

Our `ConfigMap` is the following:

```
apiVersion: v1
kind: ConfigMap
metadata:
  name: wget-csd-config
data:
  wget-csd.sh: |
    #!/bin/bash
    apt-get update
    apt-get install -y wget
    wget -E -k -p https://www.csd.uoc.gr/
```

As we can see this is a simple `ConfigMap` that contains one data entry: `wget-csd.sh`.  
This file is a script that will run inside the `ubuntu:24.04` container.


The script includes the commands:

```
 apt-get update
    apt-get install -y wget
```

because this version of `Ubuntu` does not have `wget` pre-installed so we need to install it manually before using it.


Next we create the `Job`. Our `Job` is the following:
```
apiVersion: batch/v1
kind: Job
metadata:
  name: wget-csd-job
spec:
  template:
    spec:
      containers:
      - name: ubuntu
        image: ubuntu:24.04
        command: ["/bin/bash", "/scripts/wget-csd.sh"]
        volumeMounts:
        - name: config-volume
          mountPath: /scripts
      volumes:
      - name: config-volume
        configMap:
          name: wget-csd-config
      restartPolicy: Never
```
As we can see this follows the standard structure for creating a `Job`.  
However we added the `command` field to execute the script that we defined in our `ConfigMap`.

The script is mounted inside the container at the `/scripts` directory using `volumeMounts` which allows the container to access and run the `wget-csd.sh` file.

To verify that the `Job` has been created we run:
```
kubectl get jobs
```

which returns something like:
```
NAME           STATUS     COMPLETIONS   DURATION   AGE
wget-csd-job   Complete   1/1           24s        6h30m
```

As discussed in class a `Job` eventually creates `Pods`. Therefore if we run:
```
kubectl get pods
```

We can see that the `Job` created a pod:
```
NAME                 READY   STATUS      RESTARTS   AGE
wget-csd-job-kxdjz   0/1     Completed   0          6h31m
```
