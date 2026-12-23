# Load Test: Belajar Bareng API with Apache JMeter

Load test for the **Belajar Bareng** REST API (`https://belajar-bareng.onrender.com`) with Apache JMeter 5.6. Each virtual user logs in, extracts the bearer token from the response, and calls **Get User** with that token.

## Results (sample run, 22 October 2026)

| Request | Samples | Errors | Average | Min | Max | 90th percentile |
| --- | --- | --- | --- | --- | --- | --- |
| `[POST] Login` | 50 | 0% | 315 ms | 197 ms | 1,510 ms | 340 ms |
| `[GET] Get User` | 50 | 0% | 438 ms | 370 ms | 798 ms | 508 ms |
| **Total** | **100** | **0%** | **376 ms** | 197 ms | 1,510 ms | 507 ms |

Throughput was about **2.1 requests per second** over a 48-second run. The one slow login (1.5 s) was the first request, while the free Render instance was waking up.

The full HTML dashboard (APDEX, response time over time, throughput) is in [`sample-run/report/`](sample-run/report/). Download the repo and open `sample-run/report/index.html` in a browser.

## Test design

| Setting | Value |
| --- | --- |
| Virtual users | 10 |
| Ramp-up | 50 seconds (one new user about every 5 seconds) |
| Iterations per user | 5 |
| Requests per iteration | `POST /api/login`, then `GET /api/users` |
| Total requests | 10 users × 5 iterations × 2 requests = 100 |

### Flow

1. `[POST] /api/login` with a JSON body `{"username": "...", "password": "..."}`.
2. A **JSON Extractor** saves the token (`$..token`) into `${token}`.
3. `[GET] /api/users` with the header `Authorization: Bearer ${token}`.

### Assertions

- **Response Assertion**: HTTP status code is `200` for both requests.

## Project structure

```
LoadTest/
├── BelajarBareng-LoadTest.jmx   # JMeter test plan
├── run-test.sh                  # Run on Linux or macOS
├── run-test.bat                 # Run on Windows
└── sample-run/
    ├── results.jtl              # Raw results of the sample run
    └── report/                  # HTML dashboard of the sample run
```

## How to run

Requirements: Java 8 or newer and Apache JMeter 5.6 with `jmeter` on your `PATH`.

```bash
# Linux or macOS
./run-test.sh                      # uses API_USERNAME / API_PASSWORD, or the demo account
./run-test.sh myuser mypassword    # or your own account

# Windows
run-test.bat
run-test.bat myuser mypassword
```

Without arguments, both scripts use the `API_USERNAME` and `API_PASSWORD` environment variables if they are set (the same names as in [API-Automation](https://github.com/dikaapd/API-Automation)), and otherwise the demo account.

Each run writes its results and dashboard to `results/<date-time>/` (ignored by Git). To run JMeter by hand:

```bash
jmeter -n -t BelajarBareng-LoadTest.jmx -Jusername=admin -Jpassword=admin \
  -l results/results.jtl -e -o results/report
```

Credentials are read from the `username` and `password` JMeter properties, so they are not hard-coded in the test plan. To change the load, edit the Thread Group (number of threads, ramp-up, loop count) in the JMeter GUI.

## Related projects

- [API-Automation](https://github.com/dikaapd/API-Automation): functional tests for the same API
- [QA portfolio overview](https://github.com/dikaapd)
