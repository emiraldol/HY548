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

- **a**


