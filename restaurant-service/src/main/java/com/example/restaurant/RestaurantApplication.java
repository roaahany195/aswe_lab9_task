package com.example.restaurant;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@SpringBootApplication
public class RestaurantApplication {

    public static void main(String[] args) {
        SpringApplication.run(RestaurantApplication.class, args);
    }
}

@RestController
class RestaurantController {

    private final Map<String, Double> menuPrices =
            new ConcurrentHashMap<>(Map.of(
                    "pizza", 120.0,
                    "burger", 90.0
            ));

    @GetMapping("/menu/price")
    public Double price(@RequestParam("item") String item) {
        return menuPrices.get(item);
    }
}
