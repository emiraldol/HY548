# Assignment 4 | Emiraldo Lamkja csd5059

## 1.

The files are located at `Assigment_4/1`.

- **a**

First, we create the **Custom Resource Definition (CRD)**.  
It is based on the following file with modifications:  
https://github.com/chazapis/hy548/blob/master/crds-kopf/greeting-crd.yaml

**File:** `fruit-csd.yaml`:

```
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: fruits.hy548.csd.uoc.gr
spec:
  group: hy548.csd.uoc.gr
  versions:
    - name: v1
      served: true
      storage: true
      schema:
        openAPIV3Schema:
          type: object
          properties:
            spec:
              type: object
              properties:
                origin:
                  type: string
                count:
                  type: integer
                grams:
                  type: integer
  scope: Namespaced
  names:
    plural: fruits
    singular: fruit
    kind: Fruit
```

Then we apply the CRD:

```
kubectl appy -f fruit-csd.yaml
```

- **b**

Next we create an instance of the custom resource:

```
apiVersion: hy548.csd.uoc.gr/v1
kind: Fruit
metadata:
  name: apple
spec:
  origin: Krousonas
  count: 3
  grams: 980
```

We apply it using:

```
kubectl appy -f apple.yaml
```

- **c**

To retrieve the resource in YAML format we run:

```
kubectl get fruit apple -o yaml
```

- **d**

To list all instances of the resource we run:

```
kubectl get fruits
```

Which gives:

```
C:\Users\emila\Desktop\CSD\LastYear\Hy548\Assigment_4\1>kubectl get fruits
NAME    AGE
apple   3m55s
```

## 2.

The files are located at `Assigment_4/2/crds-kopf`.

- **a**

First we create our docker file:

```
FROM python:3.11-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

CMD ["kopf", "run", "--all-namespaces", "controller.py"]
```

Next, we build the Docker image. In this case the image is tagged with my Docker Hub username:

```
docker build -t emiraldol/kopf .
```

If we are already logged in to `Docker Hub` we push the image:

```
docker push emiraldol/kopf
```

- **b**

After pushing the Docker image, we create the `greeting-controller.yaml`.

First, we define a `ServiceAccount` which will be used by the controller:
```
apiVersion: v1
kind: ServiceAccount
metadata:
  name: greeting-controller-sa
  namespace: default
```

Next we define a `ClusterRole` to grant the necessary permissions:

```
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRole
metadata:
  name: greeting-controller-role
rules:
  - apiGroups: ["apiextensions.k8s.io"]
    resources: ["customresourcedefinitions"]
    verbs: ["get", "list", "watch"]
  - apiGroups: ["hy548.csd.uoc.gr"]
    resources: ["greetings"]
    verbs: ["get", "list", "watch", "patch"]
  - apiGroups: ["", "apps"]
    resources: ["services", "deployments", "events", "namespaces"]
    verbs: ["create", "get", "list", "watch", "patch", "delete"]
---
```

Then we `bind` the role to the `ServiceAccount` using a `ClusterRoleBinding`:

```
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: greeting-controller-binding
subjects:
  - kind: ServiceAccount
    name: greeting-controller-sa
    namespace: default
roleRef:
  kind: ClusterRole
  name: greeting-controller-role
  apiGroup: rbac.authorization.k8s.io
```

Finally we define the `Deployment` for the controller:

```
apiVersion: apps/v1
kind: Deployment
metadata:
  name: greeting-controller
  namespace: default
spec:
  replicas: 1
  selector:
    matchLabels:
      app: greeting-controller
  template:
    metadata:
      labels:
        app: greeting-controller
    spec:
      serviceAccountName: greeting-controller-sa
      containers:
      - name: controller
        image: emiraldol/kopf
        imagePullPolicy: Always
```
To verify that everything works correctly we apply the configurations:
```
kubectl apply -f greeting-crd.yaml
kubectl apply -f greeting-controller.yaml
```
In one terminal we monitor the controller logs:
```
kubectl logs -f deployment/greeting-controller
```
Initial output:
```
kubectl logs -f deployment/greeting-controller
[2026-04-18 18:30:37,696] kopf._core.engines.a [INFO    ] Initial authentication has been initiated.
[2026-04-18 18:30:37,698] kopf.activities.auth [INFO    ] Activity 'login_via_client' succeeded.
[2026-04-18 18:30:37,699] kopf._core.engines.a [INFO    ] Initial authentication has finished.
```


Next, we apply the example `hello-world.yaml` in another terminal.

After that the logs show the controller in action:
```
C:\Users\emila\Desktop\CSD\LastYear\Hy548\Assigment_4\2>kubectl logs -f deployment/greeting-controller
[2026-04-18 18:30:37,696] kopf._core.engines.a [INFO    ] Initial authentication has been initiated.
[2026-04-18 18:30:37,698] kopf.activities.auth [INFO    ] Activity 'login_via_client' succeeded.
[2026-04-18 18:30:37,699] kopf._core.engines.a [INFO    ] Initial authentication has finished.
[2026-04-18 18:55:55,530] kopf.objects         [INFO    ] [default/hello-world] Object hello-world created in namespace default.
[2026-04-18 18:55:55,531] kopf.objects         [INFO    ] [default/hello-world] Rendering template...
[2026-04-18 18:55:55,542] kopf.objects         [INFO    ] [default/hello-to-all] Object hello-to-all created in namespace default.
[2026-04-18 18:55:55,543] kopf.objects         [INFO    ] [default/hello-to-all] Rendering template...
[2026-04-18 18:55:55,559] kopf.objects         [INFO    ] [default/hello-world] Service created.
[2026-04-18 18:55:55,562] kopf.objects         [INFO    ] [default/hello-to-all] Service created.
[2026-04-18 18:55:55,575] kopf.objects         [INFO    ] [default/hello-world] Deployment created.
[2026-04-18 18:55:55,602] kopf.objects         [INFO    ] [default/hello-to-all] Deployment created.
[2026-04-18 18:55:55,603] kopf.objects         [INFO    ] [default/hello-world] Handler 'create_fn' succeeded.
[2026-04-18 18:55:55,604] kopf.objects         [INFO    ] [default/hello-world] Creation is processed: 1 succeeded; 0 failed.
[2026-04-18 18:55:55,606] kopf.objects         [INFO    ] [default/hello-to-all] Handler 'create_fn' succeeded.
[2026-04-18 18:55:55,606] kopf.objects         [INFO    ] [default/hello-to-all] Creation is processed: 1 succeeded; 0 failed.
```

## 3.



