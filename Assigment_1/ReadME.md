# Assigment 1  by Emiraldo Lamkja

## 1.
- a. To donwload existing images from docker hub we need to pull them.We do it like this: 
```
docker pull IMAGE[:TAG]
```
In our case:
```
docker pull nginx:1.29.5
docker pull nginx:1.29.5-alpine
```
- b.To do that we need to check all our existing images we have.We 
do that with the command :
```
docker images
```
that gives us something like this:
```
REPOSITORY   TAG             IMAGE ID       CREATED        SIZE
nginx        1.29.5          0236ee02dcbc   25 hours ago   237MB
nginx        1.29.5-alpine   1d13701a5f9f   2 weeks ago    92.5MB
```
- c. Firstly to start a container we need the run command.Afterwards we need the -d to start in background, and  we need the -p HOSTPORT:CONTAINERPORT to run the ports.Lastly we need our image we want to run. In our case:
```
docker run -d -p 8000:80 nginx:1.29.5 
```



