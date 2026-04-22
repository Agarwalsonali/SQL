# User Management Application

A simple web application for managing users with a MySQL database. This project demonstrates CRUD (Create, Read, Update, Delete) operations using Node.js, Express, and EJS templating.

## Features

- **View All Users** - Display a list of all registered users
- **User Count** - See the total number of users in the system
- **Create User** - Add new users with username, email, and password
- **Edit User** - Update user information (with password verification)
- **Delete User** - Remove users from the database (with password verification)
- **User Details** - View individual user information

## Tech Stack

- **Backend**: Node.js with Express.js
- **Database**: MySQL 2
- **Template Engine**: EJS
- **Data Faker**: Faker.js (for generating sample data)
- **Utilities**: 
  - UUID for generating unique user IDs
  - method-override for HTTP method overriding (PATCH, DELETE support)

## Project Structure

```
├── index.js              # Main application file
├── package.json          # Project dependencies and metadata
├── sql1.sql              # SQL queries examples
├── sql2.sql              # Additional SQL queries
└── views/
    ├── home.ejs          # Home page (user count)
    ├── showusers.ejs     # Display all users
    ├── new.ejs           # Add new user form
    ├── edit.ejs          # Edit user form
    └── delete.ejs        # Delete user confirmation
```

## Prerequisites

- Node.js (v14 or higher)
- MySQL Server
- npm package manager

## Installation

1. Clone or download this project
2. Install dependencies:
   ```bash
   npm install
   ```

3. Set up MySQL Database:
   - Create a database named `delta_app`
   - Create a `user` table with the following structure:
     ```sql
     CREATE TABLE user (
       id VARCHAR(36) PRIMARY KEY,
       username VARCHAR(100),
       email VARCHAR(100),
       password VARCHAR(100)
     );
     ```

4. Update database credentials in `index.js`:
   ```javascript
   const connection = mysql.createConnection({
       host: 'localhost',
       user: 'root',
       database: 'delta_app',
       password: 'sql@123'  // Change this to your MySQL password
   });
   ```

## Running the Application

```bash
node index.js
```

The server will start on **http://localhost:8080**

## API Routes

| Method | Route | Description |
|--------|-------|-------------|
| GET | `/` | Home page - shows user count |
| GET | `/user` | Show all users |
| GET | `/user/new` | New user form |
| POST | `/user/new` | Create new user |
| GET | `/user/:id/edit` | Edit user form |
| PATCH | `/user/:id` | Update user information |
| GET | `/user/:id/delete` | Delete confirmation page |
| DELETE | `/user/:id/` | Delete user from database |

## Usage Example

1. Navigate to `http://localhost:8080/`
2. Click on "View Users" to see all users
3. Click "Add New User" to create a new user
4. Click "Edit" next to a user to modify their information
5. Click "Delete" to remove a user (password verification required)

## SQL Files

- **sql1.sql** - Contains various SQL query examples for user management
- **sql2.sql** - Additional SQL queries and database operations


## Dependencies

- `@faker-js/faker` - Generate realistic fake data
- `ejs` - Embedded JavaScript templating
- `express` - Web application framework
- `method-override` - Middleware for HTTP method override
- `mysql2` - MySQL database driver
- `uuid` - Generate unique identifiers
