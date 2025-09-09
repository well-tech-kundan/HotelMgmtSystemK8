package com.hubble.hotel.base.delete.examples;

import java.io.File;
import java.io.FileWriter;
import java.io.FileReader;
import java.io.BufferedReader;
import java.io.IOException;

public class FileExample {

    public static void main(String[] args) {
        String fileName = "./src/example.txt";

        // Step 1: Create the file
        try {
            File file = new File(fileName);
            if (file.createNewFile()) {
                System.out.println("File created: " + file.getName());
            } else {
                System.out.println("File already exists.");
            }
        } catch (IOException e) {
            System.out.println("Error creating file.");
            e.printStackTrace();
        }

        // Step 2: Write to the file
        try (FileWriter writer = new FileWriter(fileName)) {
            writer.write("Hello, this is a sample file.\n");
            writer.write("Welcome to file handling in Java.");
            System.out.println("Data written to file.");
        } catch (IOException e) {
            System.out.println("Error writing to file.");
            e.printStackTrace();
        }

        // Step 3: Read from the file
        try (BufferedReader reader = new BufferedReader(new FileReader(fileName))) {
            String line;
            System.out.println("\nReading file content:");
            while ((line = reader.readLine()) != null) {
                System.out.println(line);
            }
        } catch (IOException e) {
            System.out.println("Error reading file.");
            e.printStackTrace();
        }
    }
}