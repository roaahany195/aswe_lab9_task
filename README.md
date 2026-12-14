# Food Delivery Microservices

This package contains two separate Spring Boot applications:

- Restaurant Service: port 8081; owns menu prices.
- Orders Service: port 8082; owns orders and requests prices from Restaurant over HTTP.

## Requirements

- JDK 17 or newer installed and available as `java` on PATH.
- Internet access on the first run. The included `mvnw.cmd` downloads Apache Maven 3.9.9 automatically; you do not need to install Maven separately.

Check Java:

```powershell
java -version
```

## Run

1. Extract this ZIP.
2. Double-click `run-all.bat`.
3. On first run, wait while Maven downloads and Spring dependencies are downloaded.
4. Two terminal windows will open. Wait for `Started RestaurantApplication` and `Started OrdersApplication`.

You can also start each service separately using `run-restaurant.bat` and `run-orders.bat`.

## Manual tests

```powershell
curl.exe "http://localhost:8081/menu/price?item=pizza"
```
Expected: `120.0`

```powershell
curl.exe -X POST "http://localhost:8082/orders?customer=Sara&item=pizza"
```
Expected: `Order for pizza costs 120.0 EGP`

```powershell
curl.exe -X POST "http://localhost:8082/orders?customer=Sara&item=burger"
```
Expected: `Order for burger costs 90.0 EGP`

```powershell
curl.exe -X POST "http://localhost:8082/orders?customer=Sara&item=pasta"
```
Expected: `Error: not on the menu`

```powershell
curl.exe "http://localhost:8082/orders"
```
Shows successful orders stored in the Orders service.

## Automated tests

With both services running, open PowerShell in this folder and execute:

```powershell
powershell -ExecutionPolicy Bypass -File .\test.ps1
```

## Independent operation test

Stop only Orders with Ctrl+C in its terminal. Keep Restaurant running, then run:

```powershell
curl.exe "http://localhost:8081/menu/price?item=burger"
```

Expected: `90.0`

## Scope note

To stay close to the starter code, each service uses in-memory data. Data is lost when the service restarts. For real independent scaling, Orders instances need a shared persistent database owned by the Orders team, plus a load balancer. The service-to-service price request is synchronous, preserving the original checkout flow.
