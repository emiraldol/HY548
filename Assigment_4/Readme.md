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

