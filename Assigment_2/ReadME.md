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

This file is included in `Assignment_2/1/Nginx.yaml`.  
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

We created both the `ConfigMap` and the `Job` inside a single file named `2/wget_csd.yaml`.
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

- **b**

The whole `YAML` file is named `2/wget_csdb.yaml` for this question.

We start by creating the `volume`.The `YAML` file for the `volume` is the following:

```
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: wget-csd-pvc
spec:
  accessModes:
    - ReadWriteOnce
  resources:
    requests:
      storage: 1Gi
---
```

This is a `PersistentVolumeClaim` similar to the one presented in the slides.

Next we define our `ConfigMap` which is similar to the one used in question `2.a` but with some additional lines:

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
    wget -E -k -p -P /data/ https://www.csd.uoc.gr/
    mv /data/www.csd.uoc.gr/* /data/
---
```

We use the `-nH (no-host-directories)` flag to ensure that wget saves the downloaded files directly into the current directory `/data` without creating a sub-folder named after the domain.Additionally we include the rm `-rf /data/*` command to clear the shared volume before each download.

Moving on we have our `CronJob`:

```
apiVersion: batch/v1
kind: CronJob
metadata:
  name: wget-csd-cronjob
spec:
  schedule: "15 2 * * *"
  jobTemplate:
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
            - name: persistent-volume
              mountPath: /data
          volumes:
          - name: config-volume
            configMap:
              name: wget-csd-config
          - name: persistent-volume
            persistentVolumeClaim:
              claimName: wget-csd-pvc
          restartPolicy: Never
```

This configuration is similar to the `Job` created in question `2.a`.  
The difference is that here we use a `CronJob` which runs according to a schedule and we also include the `PersistentVolumeClaim` so the downloaded files are stored in a persistent shared volume.

Lastly we have our `Nginx Pod` :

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
    volumeMounts:
    - name: persistent-volume
      mountPath: /usr/share/nginx/html
  volumes:
  - name: persistent-volume
    persistentVolumeClaim:
      claimName: wget-csd-pvc
```

This is the same `Nginx Pod` we used previously with the addition of the `PersistentVolumeClaim`.  
The `volume` is mounted to `/usr/share/nginx/html` which allows `Nginx` to serve the files downloaded by the `CronJob`.

**Side Note**: If we apply this configuration we would normally need to wait until 2:15 at night for the `CronJob` to start a `Pod` that downloads the CSD webpage.

However we can create a `Job` that performs the same task as the `CronJob` without waiting by running the following command:

```
kubectl create job --from=cronjob/wget-csd-cronjob csd-test-job
```

This allows us to test whether the CSD page is downloaded immediately without waiting for the scheduled execution time.

We can test it using the following command:

```
kubectl port-forward nginx-pod  8080:80
```

Then by visiting `http://localhost:8080/` in the browser we can see the CSD page.

- **c**

The whole `YAML` file for this question is named `2/wget_csdc.yaml`.

Replacing the previous `Pod` with a `Deployment` results in the following configuration:

```
apiVersion: apps/v1
kind: Deployment
metadata:
  name: nginx-deployment
spec:
  replicas: 1
  selector:
    matchLabels:
      app: nginx
  template:
    metadata:
      labels:
        app: nginx
    spec:
      initContainers:
      - name: init-wget
        image: ubuntu:24.04
        command: ["/bin/bash", "/scripts/wget-csd.sh"]
        volumeMounts:
        - name: config-volume
          mountPath: /scripts
        - name: persistent-volume
          mountPath: /data
      containers:
      - name: nginx
        image: nginx:1.29.5-alpine
        ports:
        - containerPort: 80
        volumeMounts:
        - name: persistent-volume
          mountPath: /usr/share/nginx/html
      volumes:
      - name: persistent-volume
        persistentVolumeClaim:
          claimName: wget-csd-pvc
      - name: config-volume
        configMap:
          name: wget-csd-config

```

Initially we can see a standard `Deployment` configuration along with the `PersistentVolumeClaim` and the `ConfigMap` that we defined earlier.

The most important part is the `initContainers` section.  
`initContainers` run before the main application `containers` start. In this case the `init-wget` container executes the script that downloads the CSD page and stores it in the shared `persistent volume`. After the download is completed the main `nginx container` starts and serves the downloaded files.

To check if the `init container` ran successfully we run:

```
kubectl logs *PODNAME* -c init-wget
```

In our case:

```
kubectl logs nginx-deployment-79c8d548c9-msrxt init-wget
```

Our output is:

```
Get:1 http://security.ubuntu.com/ubuntu noble-security InRelease [126 kB]
Get:2 http://archive.ubuntu.com/ubuntu noble InRelease [256 kB]
Get:3 http://security.ubuntu.com/ubuntu noble-security/multiverse amd64 Packages [34.8 kB]
Get:4 http://security.ubuntu.com/ubuntu noble-security/restricted amd64 Packages [3406 kB]
Get:5 http://archive.ubuntu.com/ubuntu noble-updates InRelease [126 kB]
Get:6 http://archive.ubuntu.com/ubuntu noble-backports InRelease [126 kB]
Get:7 http://security.ubuntu.com/ubuntu noble-security/universe amd64 Packages [1261 kB]
Get:8 http://archive.ubuntu.com/ubuntu noble/restricted amd64 Packages [117 kB]
...
```

This confirms that the `init container` executed successfully and downloaded the CSD webpage.

Next we can `port-forward` the running `Pod` using:

```
kubectl port-forward nginx-deployment-79c8d548c9-msrxt 8080:80
```

By visiting `http://localhost:8080/` in the browser we can see the CSD page.

## 3.

- **a**

We start with our `Dockerfile` :

```
FROM nginx:1.29.5-alpine


ENV URL=https://www.csd.uoc.gr/


COPY start.sh /start.sh

RUN apk add --no-cache wget bash

CMD ["/start.sh"]

```

As we can see we use the `nginx` Alpine version as the base image.  
We define a default `ENV` variable that points to the CSD webpage in case the user does not give one or forget one.

We install `wget` and `bash` and then `COPY` our `start.sh` script which is the following:

```
#!/bin/bash

rm -rf /usr/share/nginx/html/*
cd /usr/share/nginx/html

wget -E -k -p -nH "$URL"

nginx -g 'daemon off;'
```

This script first removes any previously downloaded HTML files and then downloads the webpage again using `wget`.Then start the `nginx`.

Next we build the image using the `build` command. In our case we assign it the tag `nginx-custom`. The command is:

```
docker build -t nginx-custom .
```

Afterwards in order to push the image to `Docker Hub` we need to assign a tag that includes our `Docker Hub` username. In our case:

```
docker tag nginx-custom  emiraldol/nginx-custom
```

Finally, if we are logged in to both `Docker Hub` and `Docker` we can push the image using:

```
docker push emiraldol/nginx-custom
```

- **b**

Our `YAML` file is named `3/wget_customb.yaml`.

First we create a `ConfigMap` in case the user wants to change the target URL. The `ConfigMap` is:


```
apiVersion: v1
kind: ConfigMap
metadata:
  name: website-config
data:
  TARGET_URL: "https://www.csd.uoc.gr/"
```



Next we have our `Service` which is of type `LoadBalancer`. The service configuration is:


```
apiVersion: v1
kind: Service
metadata:
  name: nginx-service
spec:
  selector:
    app: nginx
  ports:
  - protocol: TCP
    port: 80
    targetPort: 80
  type: LoadBalancer
```

Finally we have our `Deployment` which uses 2 `replicas`.  
It uses the label `nginx` so that it can be connected to the `Service` and it also utilizes the `ConfigMap` to set the `ENV` value dynamically.

We apply the configuration using the command:
```
kubectl apply -f wget_customb.yaml
```

Next we check the services with:
```
kubectl get svc
```

We get:
```
C:\Users\emila\Desktop\CSD\LastYear\Hy548\Assigment_2\3>kubectl get svc
NAME            TYPE           CLUSTER-IP     EXTERNAL-IP   PORT(S)        AGE
kubernetes      ClusterIP      10.96.0.1      <none>        443/TCP        7d19h
nginx-service   LoadBalancer   10.96.140.21   <pending>     80:31100/TCP   13m
```
As we can see the service is waiting for an `external IP`.  
To assign a `temporary (local) IP` for testing we run:
```
minikube tunnel
```

Then in a new terminal (without closing the tunnel) we run again:
```
kubectl get svc
```

Now we get:
```
C:\Users\emila\Desktop\CSD\LastYear\Hy548\Assigment_2\3>kubectl get svc
NAME            TYPE           CLUSTER-IP     EXTERNAL-IP   PORT(S)        AGE
kubernetes      ClusterIP      10.96.0.1      <none>        443/TCP        7d19h
nginx-service   LoadBalancer   10.96.140.21   127.0.0.1     80:31100/TCP   15m
```

We can see that the service now has an external IP.

To verify that the two `Pods` were created we run:
```
C:\Users\emila\Desktop\CSD\LastYear\Hy548\Assigment_2\3>kubectl get pods
NAME                                READY   STATUS    RESTARTS   AGE
nginx-deployment-58cfbbbf55-xs2d8   1/1     Running   0          16m
nginx-deployment-58cfbbbf55-zll47   1/1     Running   0          16m
```

This confirms that the two `Pods` were created as they share the same prefix name generated by the `Deployment`.

We can check `http://localhost/` which will give the CSD page.

- **c**

The `YAML` file is named `3/wget_customc.yaml`.

The configuration is similar to the previous one with the main difference being that the `Service` is now of type `ClusterIP` instead of `LoadBalancer` so that it can work with the `Ingress`.  
Moreover we added another `ConfigMap`, `Deployment`, and `Service` for the Math page.

Our `Ingress` :

```
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: csd-math-ingress
  annotations:
    nginx.ingress.kubernetes.io/rewrite-target: / 
spec:
  ingressClassName: nginx
  rules:
  - http:
      paths:
      - path: /csd
        pathType: Prefix
        backend:
          service:
            name: csd-service
            port:
              number: 80
      - path: /math
        pathType: Prefix
        backend:
          service:
            name: math-service
            port:
              number: 80
```


This follows a standard `Ingress` configuration.  
We define two paths `/csd` and `/math` each routing goes to a different `Service`.
