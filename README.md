## Assignment #1: Docker Containers

## What this Stack does

The purpose of this assignment is to build and run a simple two-container stack using
Docker and Docker Compose. One container will run a PostgreSQL database, while the other
will host a lightweight Python application. The Python app will connect to the database,
query a few rows, compute basic statistics, and then print and save the results. This exercise
introduces the fundamentals of multi-container setups, including service networking,
environment variables, and reproducible workflows. 

## Exact commands to run/stop 

**Option A: Using Make** \
From the root of the repository: \
`make build                    # build image` \
`make up                       # build image and start containers` \
`make down                     # stops and removes containers, networks, and volumes` \
`make clean                    # down + delete ./out then recreate it` \
`make all                      # clean + up (fresh run)` 

**Option B: Docker Compose (if you don't have make)** \
`docker compose up --build     # build & start` \
`docker compose down -v        # stops and removes containers, networks, and volumes ` \
`rm -rf out && mkdir -p out    # clear output folder so summary.json gets refreshed` 

## Example output from out/summary.json

The app computed simple statistics from the database. 

1) Total number of trips:
```
SELECT COUNT(*) FROM trips;
```
2) Average fare by city:
```
SELECT city, AVG(fare) AS avg_fare
FROM trips
GROUP BY city
ORDER BY city;
```
3) Top N trips by minutes in descending order:
```
SELECT id, city, minutes, fare
FROM trips
ORDER BY minutes DESC
LIMIT %s;
```

Output generate from the app

```
{
  "total_trips": 12,
  "avg_fare_by_city": [
    {
      "city": "Atlanta",
      "avg_fare": 18.65
    },
    {
      "city": "Boston",
      "avg_fare": 39.175
    },
    {
      "city": "Charlotte",
      "avg_fare": 16.25
    },
    {
      "city": "Chicago",
      "avg_fare": 21.825
    },
    {
      "city": "New York",
      "avg_fare": 19.0
    },
    {
      "city": "San Francisco",
      "avg_fare": 20.25
    }
  ],
  "top_by_minutes": [
    {
      "id": 12,
      "city": "Boston",
      "minutes": 60,
      "fare": 58.25
    },
    {
      "id": 10,
      "city": "Chicago",
      "minutes": 40,
      "fare": 35.9
    },
    {
      "id": 8,
      "city": "Atlanta",
      "minutes": 29,
      "fare": 27.8
    },
    {
      "id": 6,
      "city": "San Francisco",
      "minutes": 28,
      "fare": 29.3
    },
    {
      "id": 4,
      "city": "New York",
      "minutes": 26,
      "fare": 27.1
    },
    {
      "id": 11,
      "city": "Boston",
      "minutes": 22,
      "fare": 20.1
    },
    {
      "id": 2,
      "city": "Charlotte",
      "minutes": 21,
      "fare": 20.0
    },
    {
      "id": 7,
      "city": "Atlanta",
      "minutes": 12,
      "fare": 9.5
    },
    {
      "id": 1,
      "city": "Charlotte",
      "minutes": 12,
      "fare": 12.5
    },
    {
      "id": 5,
      "city": "San Francisco",
      "minutes": 11,
      "fare": 11.2
    }
  ]
}
```

## Where outputs are written

On the host: `./out/summary.json` /
In the container: `/out/summary.json` /
These paths are defined by the volume mapping in `compose.yml`
```
volumes:
  - ./out:/out
```

## Troubleshooting

Throughout this project, I encountered and resolved a few key issues:

-   **Preventing Port Conflicts:**  Before starting the application, I checked if port 5432 was in use, since a conflict would prevent the database from running. I used the command `netstat -ano | findstr :5432` on Windows to ensure the port was free.

-   **Resolving Missing Makefile Dependencies:** The `make` command was not recognized in my Windows Subsystem for Linux (WSL) environment. I resolved this by installing it with the command `sudo apt install -y make`.

-   **Preventing Configuration Discrepancies:** I ensured that the database connection credentials were consistent across `docker-compose.yml`, `main.py`, and the application's `.env` file, enabling the app to access them appropriately via OS environment variables.

## Reflection

Throughout this project, I further honed my skills with Docker and Docker Compose by configuring multi-container applications. I gained more experience integrating environment variables to manage database credentials and ensured easier reproducability with a Makefile. My understanding of the Docker CLI, SQL, and Git improved as I applied them to build a complete and functional application. 

