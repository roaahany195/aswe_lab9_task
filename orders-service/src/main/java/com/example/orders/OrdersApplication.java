package com.example.orders;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.client.RestTemplate;

import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;

@SpringBootApplication
public class OrdersApplication {

    public static void main(String[] args) {
        SpringApplication.run(OrdersApplication.class, args);
    }
}

@RestController
class OrdersController {

    private final List<String> orders = new CopyOnWriteArrayList<>();
    private final RestTemplate restTemplate = new RestTemplate();
    private final String restaurantUrl;

    public OrdersController(
            @Value("${restaurant.base-url:http://localhost:8081}") String restaurantUrl) {
        this.restaurantUrl = restaurantUrl;
    }

    @PostMapping("/orders")
    public String order(
            @RequestParam("customer") String customer,
            @RequestParam("item") String item) {

        Double price = restTemplate.getForObject(
                restaurantUrl + "/menu/price?item={item}",
                Double.class,
                item
        );

        if (price == null) {
            return "Error: not on the menu";
        }

        orders.add(customer + ":" + item);

        return "Order for " + item + " costs " + price + " EGP";
    }

    @GetMapping("/orders")
    public List<String> getOrders() {
        return List.copyOf(orders);
    }
}
