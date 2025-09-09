# Project Architecture Overview

## Introduction
This project is a Spring Boot application designed with dynamic service routing based on external configuration. It leverages a generic controller to handle incoming requests and dispatch them to the appropriate business services, with automatic request parameter conversion and a generic DAO layer for database interactions.

## Core Components

### GenericController
- Acts as a centralized REST controller that receives all incoming requests.
- Routes requests dynamically based on the `serviceType` path variable.
- Invokes configured services and applies corresponding parameter transformers automatically.
- Handles response construction with consistent status and data formatting.

### Service Configuration (application.yml)
- Externalizes all URL-to-service mappings.
- Defines each service with:
    - `path`: logical service path identifier (e.g., `search-hotel`)
    - `service`: fully qualified service implementation class
    - `paramTransformer`: class to convert raw input parameters into typed request DTOs
    - `description`: description of the service responsibility
- Supports adding or modifying services without code changes, enhancing flexibility.

### Service Auto-Invocation and Parameter Conversion
- `ServiceFactory` dynamically loads and returns service beans based on `serviceType`.
- `ParamTransformerFactory` provides the appropriate parameter transformer based on the service configuration.
- Request parameters are implicitly converted to strongly typed DTOs for service execution.

### Generic DAO Layer
- Abstracts database interactions.
- Each service implements:
    - A DAO class wired to a generic `GenericDao` interface.
    - A `RowMapper` class to map `ResultSet` rows to domain objects.
- Enables consistent, reusable database operations across services.

## Implementing New Service Modules

To implement a new service, create the following components:
- **DAO Class:** Implements data access logic, wired to the generic DAO.
- **RowMapper Class:** Translates database query results into domain models.
- **Request DTO:** Defines the shape of incoming request data.
- **Response DTO:** Defines the response data structure.
- **Service Implementation:** Implements the `BaseService` interface, encapsulating business logic.
- **Parameter Transformer:** Implements `ParamTransformer` to convert raw input into the request DTO.

## Request Flow

1. Client sends HTTP request to `/{serviceType}` endpoint.
2. `GenericController` extracts `serviceType` and request body.
3. Factory classes load and instantiate the appropriate service and parameter transformer.
4. The transformer converts the raw input into typed request DTO.
5. The service executes business logic, interacts with the DAO layer for persistence.
6. Controller returns a structured JSON response containing the execution result.

## Benefits

- **Scalability:** Easily add new services through configuration and modular components.
- **Maintainability:** Clear separation of concerns for routing, parameter transformation, business logic, and data layer.
- **Flexibility:** Externalized configuration allows modifications without redeploying code.
- **Reusability:** Generic DAO and parameter transformation promote consistent patterns across services.

---

This architecture embraces modern Spring Boot practices for building flexible, maintainable, and extensible backend systems supporting dynamic service routing and execution.
