package com.michelle;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class PlantController {

    private static final Logger logger =
            LoggerFactory.getLogger(PlantController.class);

    @GetMapping("/")
    public String home(Model model) {
        logger.info("Plant Care Tracker home page accessed");
        logger.debug("Loading all plant records for display");

        model.addAttribute("plants", PlantDatabase.getAllPlants());

        return "index";
    }

    @PostMapping("/add")
    public String addPlant(
            @RequestParam String name,
            @RequestParam String type,
            @RequestParam String wateringFrequency,
            @RequestParam String sunlight,
            @RequestParam String location,
            @RequestParam String notes,
            @RequestParam String dateAdded) {

        if (name == null || name.isBlank()) {
            logger.warn("Attempted to add a plant with a blank name");
            return "redirect:/";
        }

        logger.debug("Preparing to add plant with name={} and type={}", name, type);

        Plant plant = new Plant(
                0,
                name,
                type,
                wateringFrequency,
                sunlight,
                location,
                notes,
                dateAdded
        );

        PlantDatabase.addPlant(plant);

        logger.info("Plant added successfully: name={}, type={}, location={}",
                name, type, location);

        return "redirect:/";
    }

    @PostMapping("/delete")
    public String deletePlant(@RequestParam int id) {

        if (id <= 0) {
            logger.warn("Invalid plant ID supplied for deletion: {}", id);
            return "redirect:/";
        }

        logger.debug("Attempting to delete plant with ID={}", id);

        PlantDatabase.deletePlant(id);

        logger.info("Plant deleted successfully: ID={}", id);

        return "redirect:/";
    }

    @PostMapping("/update")
    public String updatePlant(
            @RequestParam int id,
            @RequestParam String wateringFrequency,
            @RequestParam String location,
            @RequestParam String notes) {

        if (id <= 0) {
            logger.warn("Invalid plant ID supplied for update: {}", id);
            return "redirect:/";
        }

        logger.debug("Updating plant ID={} with watering frequency={} and location={}",
                id, wateringFrequency, location);

        PlantDatabase.updatePlant(id, wateringFrequency, location, notes);

        logger.info("Plant updated successfully: ID={}, location={}", id, location);

        return "redirect:/";
    }

    @GetMapping("/logging-test-error")
    public String loggingTestError() {

        try {
            throw new IllegalStateException(
                    "Demonstration error for Assignment 7 logging"
            );
        } catch (IllegalStateException e) {
            logger.error("Demonstration error detected while testing application logging", e);
        }

        return "redirect:/";
    }
}