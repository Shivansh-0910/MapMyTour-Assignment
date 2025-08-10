# Simple Tour Package API

A RESTful API built with Spring Boot for managing tour packages. This project provides endpoints to create, retrieve, and manage tour package information.

## Features

- ✅ Create Tour Package (POST /api/tours)
- ✅ List All Tour Packages (GET /api/tours)
- ✅ Get Tour by ID (GET /api/tours/{id})
- ✅ Input Validation & Error Handling
- ✅ PostgreSQL Database Integration
- ✅ Proper HTTP Status Codes

## Technology Stack

- **Java 17**
- **Spring Boot 3.2.0**
- **Spring Data JPA**
- **PostgreSQL**
- **Maven**

## Prerequisites

Before running this application, make sure you have the following installed:

1. **Java 17** or higher
2. **Maven 3.6** or higher
3. **PostgreSQL 12** or higher

## Database Setup

1. Install PostgreSQL on your system
2. Create a new database:
   ```sql
   CREATE DATABASE tour_packages_db;
   ```
3. Create a user (optional, you can use the default postgres user):
   ```sql
   CREATE USER tour_user WITH PASSWORD 'your_password';
   GRANT ALL PRIVILEGES ON DATABASE tour_packages_db TO tour_user;
   ```

## Configuration

Update the database configuration in `src/main/resources/application.properties`:

```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/tour_packages_db
spring.datasource.username=your_username
spring.datasource.password=your_password
```

## Running the Application

### Method 1: Using Maven
```bash
mvn spring-boot:run
```

### Method 2: Using JAR file
```bash
mvn clean package
java -jar target/tour-package-api-0.0.1-SNAPSHOT.jar
```

The application will start on `http://localhost:8080`

## API Endpoints

### 1. Create Tour Package
**POST** `/api/tours`

**Request Body:**
```json
{
  "image": "https://images.unsplash.com/photo-1598275277521-1885382d523a",
  "discountInPercentage": "17%",
  "title": "Himalayan Trek Adventure",
  "description": "14-day trek through the Himalayas",
  "duration": "14Days/13Nights",
  "actualPrice": "$1200",
  "discountedPrice": "$1000"
}
```

**Response:** `201 Created`
```json
{
  "id": 1,
  "image": "https://images.unsplash.com/photo-1598275277521-1885382d523a",
  "discountInPercentage": "17%",
  "title": "Himalayan Trek Adventure",
  "description": "14-day trek through the Himalayas",
  "duration": "14Days/13Nights",
  "actualPrice": "$1200",
  "discountedPrice": "$1000"
}
```

### 2. List All Tour Packages
**GET** `/api/tours`

**Response:** `200 OK`
```json
[
  {
    "id": 1,
    "image": "https://images.unsplash.com/photo-1598275277521-1885382d523a",
    "discountInPercentage": "17%",
    "title": "Himalayan Trek Adventure",
    "description": "14-day trek through the Himalayas",
    "duration": "14Days/13Nights",
    "actualPrice": "$1200",
    "discountedPrice": "$1000"
  }
]
```

### 3. Get Tour by ID
**GET** `/api/tours/{id}`

**Response:** `200 OK`
```json
{
  "id": 1,
  "image": "https://images.unsplash.com/photo-1598275277521-1885382d523a",
  "discountInPercentage": "17%",
  "title": "Himalayan Trek Adventure",
  "description": "14-day trek through the Himalayas",
  "duration": "14Days/13Nights",
  "actualPrice": "$1200",
  "discountedPrice": "$1000"
}
```

## Error Handling

The API returns appropriate HTTP status codes:

- `200 OK` - Successful operation
- `201 Created` - Resource created successfully
- `400 Bad Request` - Validation errors
- `404 Not Found` - Resource not found
- `500 Internal Server Error` - Server errors

### Validation Errors Example
```json
{
  "title": "Title is required",
  "description": "Description is required"
}
```

## Testing the API

You can test the API using tools like:
- **Postman**
- **cURL**
- **Insomnia**

### Example cURL Commands

1. **Create a tour package:**
```bash
curl -X POST http://localhost:8080/api/tours \
  -H "Content-Type: application/json" \
  -d '{
    "image": "https://images.unsplash.com/photo-1598275277521-1885382d523a",
    "discountInPercentage": "17%",
    "title": "Himalayan Trek Adventure",
    "description": "14-day trek through the Himalayas",
    "duration": "14Days/13Nights",
    "actualPrice": "$1200",
    "discountedPrice": "$1000"
  }'
```

2. **Get all tours:**
```bash
curl -X GET http://localhost:8080/api/tours
```

3. **Get tour by ID:**
```bash
curl -X GET http://localhost:8080/api/tours/1
```

## Project Structure

```
src/
├── main/
│   ├── java/
│   │   └── com/
│   │       └── mapmytour/
│   │           ├── TourPackageApiApplication.java
│   │           ├── controller/
│   │           │   └── TourController.java
│   │           ├── entity/
│   │           │   └── Tour.java
│   │           ├── repository/
│   │           │   └── TourRepository.java
│   │           └── service/
│   │               └── TourService.java
│   └── resources/
│       └── application.properties
└── test/
    └── java/
        └── com/
            └── mapmytour/
                └── TourPackageApiApplicationTests.java
```

## Database Schema

The application automatically creates the following table:

```sql
CREATE TABLE tours (
    id BIGSERIAL PRIMARY KEY,
    image VARCHAR(255) NOT NULL,
    discount_in_percentage VARCHAR(255) NOT NULL,
    title VARCHAR(255) NOT NULL,
    description VARCHAR(1000) NOT NULL,
    duration VARCHAR(255) NOT NULL,
    actual_price VARCHAR(255) NOT NULL,
    discounted_price VARCHAR(255) NOT NULL
);
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## License

This project is created for the MapMyTour Backend Intern assignment.

## Contact

For any questions or issues, please contact: info@mapmytour.in
