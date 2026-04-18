# Assignment 3 | Emiraldo Lamkja csd5059

## 1.

The required files are located in the folder `Assigment_3/1`.

- **a**

File name:`hello-ingress.yaml`.

To define resource limits for each pod we add the `resources` field followed by the `limits` section. Inside `limits` we specify:
`memory` for memory usage and `cpu` for CPU usage

- **b**

To enable this functionality we added the `requests` field in `hello-ingress.yaml` setting the CPU request to `100m`. This allows us to use 80% of it (`80m`) as a threshold.

The autoscaler uses the CPU requests as a reference to determine scaling.

**BenchMarking**

Files names: `Assigment_3/1/autoscaller.yaml` , `Assigment_3/1/hello-ingress.yaml`

Scaling stop at 8 containers.

For benchmarking i used **Apache Benchmark (ab)** through its container.

First test:

```
ab -n 2000 -c 200 http://hello:8080/hello
```

This command sends 2000 requests with a concurrency level of 200 users.

```
If you don't see a command prompt, try pressing enter.
/usr/local/apache2 # ab -n 2000 -c 200  http://hello:8080/hello
This is ApacheBench, Version 2.3 <$Revision: 1923142 $>
Copyright 1996 Adam Twiss, Zeus Technology Ltd, http://www.zeustech.net/
Licensed to The Apache Software Foundation, http://www.apache.org/

Benchmarking hello (be patient)
Completed 200 requests
Completed 400 requests
Completed 600 requests
Completed 800 requests
Completed 1000 requests
Completed 1200 requests
Completed 1400 requests
Completed 1600 requests
Completed 1800 requests
Completed 2000 requests
Finished 2000 requests


Server Software:
Server Hostname:        hello
Server Port:            8080

Document Path:          /hello
Document Length:        177 bytes

Concurrency Level:      200
Time taken for tests:   10.672 seconds
Complete requests:      2000
Failed requests:        0
Non-2xx responses:      2000
Total transferred:      896000 bytes
HTML transferred:       354000 bytes
Requests per second:    187.41 [#/sec] (mean)
Time per request:       1067.168 [ms] (mean)
Time per request:       5.336 [ms] (mean, across all concurrent requests)
Transfer rate:          81.99 [Kbytes/sec] received

Connection Times (ms)
              min  mean[+/-sd] median   max
Connect:        0    2   1.6      2       9
Processing:    16 1063 1039.0    702    4336
Waiting:       10  671 515.2    587    3390
Total:         16 1065 1038.7    704    4336

Percentage of the requests served within a certain time (ms)
  50%    704
  66%    799
  75%    819
  80%    820
  90%   3680
  95%   4329
  98%   4333
  99%   4335
```

Second test:

```
ab -n 20000 -c 30 http://hello:8080/hello
```

This command sends 20000 requests with a concurrency level of 30 users.

```
/usr/local/apache2 # ab -n 20000 -c 30 http://hello:8080/hello
This is ApacheBench, Version 2.3 <$Revision: 1923142 $>
Copyright 1996 Adam Twiss, Zeus Technology Ltd, http://www.zeustech.net/
Licensed to The Apache Software Foundation, http://www.apache.org/

Benchmarking hello (be patient)
Completed 2000 requests
Completed 4000 requests
Completed 6000 requests
Completed 8000 requests
Completed 10000 requests
Completed 12000 requests
Completed 14000 requests
Completed 16000 requests
Completed 18000 requests
Completed 20000 requests
Finished 20000 requests


Server Software:
Server Hostname:        hello
Server Port:            8080

Document Path:          /hello
Document Length:        177 bytes

Concurrency Level:      30
Time taken for tests:   16.177 seconds
Complete requests:      20000
Failed requests:        0
Non-2xx responses:      20000
Total transferred:      8960000 bytes
HTML transferred:       3540000 bytes
Requests per second:    1236.35 [#/sec] (mean)
Time per request:       24.265 [ms] (mean)
Time per request:       0.809 [ms] (mean, across all concurrent requests)
Transfer rate:          540.90 [Kbytes/sec] received

Connection Times (ms)
              min  mean[+/-sd] median   max
Connect:        0    0   0.2      0       3
Processing:     0   24  39.7      3     285
Waiting:        0   20  35.1      2     281
Total:          0   24  39.7      3     285

Percentage of the requests served within a certain time (ms)
  50%      3
  66%     10
  75%     22
  80%     68
  90%     88
  95%     96
  98%    117
  99%    182
 100%    285 (longest request)
```

## 2.

The folder is located at `Assignment_3/2`.

- **a**

To make this work we need to create a folder named `templates`.  
Additionally we need a `Chart.yaml` file for **Helm** to function properly and a `values.yaml` file to provide dynamic values that will be injected into the templates.

In this question i added in `values.yaml`:

```
message: "Hello world helm style"
```

Inside the `templates` folder i added the resource from **Question 1**, named `deployment.yaml`.

In the deployment file i included the following snippet:

```
    - name: MESSAGE
          value: {{.Values.message}}
```

so i can change from the values.
If we try `wget` we get after installing helm:

```
<!DOCTYPE html>
<html>
<head>
    <title>Hello Kubernetes!</title>
    <link rel="stylesheet" type="text/css" href="/hello/css/main.css">
    <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Ubuntu:300" >
</head>
<body>

  <div class="main">
    <img src="/hello/images/kubernetes.png"/>
    <div class="content">
      <div id="message">
  Hello world helm style
</div>
<div id="info">
  <table>
    <tr>
      <th>namespace:</th>
      <td>-</td>
    </tr>
    <tr>
      <th>pod:</th>
      <td>hello-74945bdb96-hcr5m</td>
    </tr>
    <tr>
      <th>node:</th>
      <td>- (Linux 6.6.87.2-microsoft-standard-WSL2)</td>
    </tr>
  </table>
</div>
<div id="footer">
  paulbouwer/hello-kubernetes:1.10.1 (linux/x64)
</div>
    </div>
  </div>

</body>
</html>pod "check-msg" deleted
```

which indicates that it works.

- **b**

We extend the `values.yaml` file by adding:

```
path: "/hello"
```

In deployment.yaml we modify the following environment variables:

```
  - name: HANDLER_PATH_PREFIX
          value: {{.Values.path}}
        - name: RENDER_PATH_PREFIX
          value: {{.Values.path}}
```

Additionally we make a small change in the ingress configuration:

```
 rules:
  - http:
      paths:
      - path: {{.Values.path}}
        pathType: Prefix
        backend:
          service:
            name: hello
            port:
              number: 8080
```

- **c**

First, we modify the `values.yaml` file to include:

```
limits: {}
```

This indicates that the limits field is optional.

Then in deployment.yaml we use a `conditional statement (if)`:

```
  {{- if .Values.limits }}
          limits:
            {{- toYaml .Values.limits | nindent 12 }}
          {{- end }}
```

This block adds the limits configuration only if a value is provided in values.yaml.

The `nindent 12` function ensures proper indentation (12 spaces) so the generated YAML remains valid and well-formatted.

- **d**

We only need to modify the `deployment.yaml` file by using a default value:

```
maxReplicas: {{ .Values.maxReplicas | default 10 }}
```

This means that:

If `maxReplicas` is defined in `values.yaml` that value will be used.
Otherwise the default value 10 will be applied.

- **Goodbye chart**

The files are located at: `Assignment_3/2/goodbye-chart`

To implement this, we follow the same steps as before:

- Create a `values.yaml` file
- Create a `Chart.yaml` file
- Create a `templates` folder

After completing the setup, we can run:

```
helm template test-run ./goodbye-chart
```

which gives us the `yaml` file:

```
---
# Source: goodbye-world/templates/deployment.yaml
apiVersion: v1
kind: Service
metadata:
  name: goodbye
spec:
  type: ClusterIP
  ports:
  - port: 8080
  selector:
    app: goodbye
---
# Source: goodbye-world/templates/deployment.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: goodbye
spec:
  replicas: 1
  selector:
    matchLabels:
      app: goodbye
  template:
    metadata:
      labels:
        app: goodbye
    spec:
      containers:
      - name: hello-kubernetes
        image: carvicsforth/hello-kubernetes:1.10
        resources:
          requests:
            cpu: "100m"
            memory: "128Mi"
          limits:
            cpu: 250m
        env:
        - name: HANDLER_PATH_PREFIX
          value: "/goodbye"
        - name: RENDER_PATH_PREFIX
          value: "/goodbye"
        - name: MESSAGE
          value: "Goodbye world!"
---
# Source: goodbye-world/templates/deployment.yaml
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata:
  name: goodbye-hpa
spec:
  scaleTargetRef:
    apiVersion: apps/v1
    kind: Deployment
    name: goodbye
  minReplicas: 1
  maxReplicas: 20
  metrics:
  - type: Resource
    resource:
      name: cpu
      target:
        type: Utilization
        averageUtilization: 80
---
# Source: goodbye-world/templates/deployment.yaml
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: goodbye-ingress
spec:
  rules:
  - http:
      paths:
      - path: /goodbye
        pathType: Prefix
        backend:
          service:
            name: goodbye
            port:
              number: 8080
```

## 3.

First we need to disable the default `ingress` addon:

```
minikube addons disable ingress
```

Then install the `Nginx ingress` with `Helm`:

```
helm repo add ingress-nginx https://kubernetes.github.io/ingress-nginx
```

Next we need to install the controller:

```
helm install my-nginx ingress-nginx/ingress-nginx --namespace ingress-nginx --create-namespace
```

We install it in a dedicated namespace to keep resources organized and easier to manage.

Our previous `Ingress` configuration was:

```
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: hello-ingress
spec:
  rules:
  - http:
      paths:
      - path: {{.Values.path}}
        pathType: Prefix
        backend:
          service:
            name: hello
            port:
              number: 8080
---
```

To make it work with the NGINX Ingress Controller we only need to add:

```
ingressClassName: nginx
```

Updated configuration:

```
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: hello-ingress
spec:
  ingressClassName: nginx
  rules:
    - http:
        paths:
          - path: {{ .Values.path }}
            pathType: Prefix
            backend:
              service:
                name: hello
                port:
                  number: 8080
```

The end.
