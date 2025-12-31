# CPT316 Assignment 2 - System Architecture

## Introduction

*   A **digital solution** designed to streamline **shoe retail operations**.
*   **Replace manual record-keeping** with a centralized and real-time database.
*   Handle the **unique complexity of footwear** (Brands, Models, Sizes, and Colors).

## Problem Statement

*   Complex Variants: Tracking specific Size or Color combinations manually causes "**ghost stock**" errors.
*   Slow Operations: **Physical counting** is time-consuming and reduces staff productivity.
*   Lost Sales: **No low-stock alerts** mean popular sizes run out unnoticed.

## Project Objective

*   Centralize Data: Eliminate spreadsheets or paper by storing all stock data in one secure database by using **PostgreSQL**.
*   Automate Management: Enable instant adding and updating of stock with a user-friendly interface by using **Node-RED**.
*   Real-Time Visualization: Provide a **dashboard** to instantly view stock levels and identify low-stock items.
*   Precision Search: Allow staff to **filter inventory instantly** by specific attributes.

## Simple Manual to Setup Project

### Database

1. Install **PostgreSQL**.
2. Create a new database.
3. Execute the following SQL scripts in order:
   1. [database/create_tables.sql](database/create_tables.sql)
   2. [database/create_trigger.sql](database/create_trigger.sql)
   3. [database/insert_data.sql](database/insert_data.sql)

### Backend

1. Navigate to the backend directory.
    ```bash
    cd backend
    ```
2. Setup a new Python environment (<= Python 3.11 version) and install required libraries.
    ```bash
    python -m venv venv
    # Windows: venv\Scripts\activate
    # Mac/Linux: source venv/bin/activate
    pip install -r requirements.txt
    ```
3. Create a `.env` file in the `backend` folder.
    ```
    # Database Configuration
    DB_HOST=127.0.0.1
    DB_PORT=<your DB port>
    DB_NAME=<your DB name>
    DB_USER=<your DB user>
    DB_PASS=<your DB password>

    # Server Port
    PORT_NUMBER=8000
    ```
4. Run the application.
    ```bash
    python app.py
    ```

### Frontend
1. Start Node-RED.
    ```bash
    cd frontend
    npx node-red
    ```

## System Architecture

![System Architecture](assets/system-architecture.png)

## Database Schema

![Database Schema](assets/database-schema.png)

## Application

![Application](assets/application.png)

## Architecture Layers

This project adopts a robust 3-tier architecture, leveraging distinct programming paradigms to ensure separation of concerns, scalability, and real-time responsiveness.

### 1. Presentation Layer (Frontend)
**Technology:** Node-RED

The frontend is implemented using Node-RED, focusing on visualization and user interaction through a flow-based approach.

*   **Event-Driven & Flow-Based:** Logic is expressed via message passing between nodes rather than linear control structures. User interactions (form submissions, selection changes) generate events that trigger HTTP requests to the backend.
*   **Declarative UI:** Dashboard widgets, templates, and layout components specify *what* should be displayed. Global styling is enforced through CSS templates.
*   **Reactive:** The layer utilizes WebSocket integration to listen for backend-emitted events (such as stock updates). This allows the UI to update automatically in real-time without explicit polling.

### 2. Application Layer (Backend)
**Technology:** Python Flask (REST API)

The backend acts as the intermediary logic layer, exposing RESTful endpoints invoked by the Node-RED frontend.

*   **Procedural Logic:** Endpoints execute imperative sequences of operations: parsing JSON input $\rightarrow$ validating fields $\rightarrow$ opening DB connections $\rightarrow$ executing SQL $\rightarrow$ returning JSON.
*   **Modular Design:** Functionality is organized using Flask Blueprints to separate concerns by domain (e.g., `products_blueprint`, `inventory_blueprint`). Shared services, such as database connectivity, are centralized to improve maintainability.
*   **Event-Driven Updates:** The backend emits events (e.g., `stock_update`) immediately after state changes, decoupling data processing from UI refresh logic.

### 3. Database Layer
**Technology:** PostgreSQL

The database layer is responsible for persistent storage, data integrity, and internal automation logic.

*   **Active Database Logic (Triggers):** The database implements procedural logic using PL/pgSQL. A stored function `update_product_stock_status` and associated triggers automatically update the product status ('In Stock', 'Low Stock', 'Out of Stock') whenever stock levels change, ensuring business rules are enforced at the data level.
*   **Normalized Schema & Integrity:** The schema uses a normalized design with base tables (`PRODUCTS`, `COLORS`, `SIZES`) and intermediary tables (`PRODUCT_COLOR_SIZES`) to define valid product variants. Data integrity is strictly enforced via Foreign Keys with cascading deletes and `CHECK` constraints (e.g., ensuring non-negative stock).
*   **Declarative Querying:** The system relies on raw SQL queries (e.g., `SELECT`, `JOIN`) to declare required data, allowing the PostgreSQL engine to optimize the execution plan for retrieval.