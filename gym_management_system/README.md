# Gym Management System

A Flutter application for managing gym members and their fees.

## Features

- **Member Management:** Add, view, edit, and delete gym members.
- **Fees Management:** Manage fee details for each member, including payment status, due dates, and payment history.
- **New Member Registration:** Register new members and store their details in a database.
- **CRUD Operations:** The application supports basic CRUD (Create, Read, Update, Delete) operations for members and fees.

## Setup

1. **Clone the repository:**
   ```bash
   git clone https://github.com/DebdootManna/gym_management_system.git
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the application:**
   - **For iOS:**
     ```bash
     open -a Simulator
     flutter run
     ```
   - **For macOS:**
     ```bash
     flutter run -d macos
     ```

## Testing

### Member Management

1. **Add a new member:**
   - Click on the "New Member Registration" button on the home screen.
   - Fill in the member's details and click "Add Member".
   - The new member should appear in the member list.

2. **View member details:**
   - Click on a member in the member list.
   - The member's details should be displayed.

3. **Edit a member:**
   - On the member details screen, click the edit icon.
   - Modify the member's details and click "Update Member".
   - The updated details should be reflected in the member list and details screen.

4. **Delete a member:**
   - On the member details screen, click the delete icon.
   - The member should be removed from the member list.

### Fees Management

1. **View fees:**
   - On the member details screen, click "Manage Fees".
   - The fee details for the selected member should be displayed.

2. **Add a new fee:**
   - On the fee management screen, click the add icon.
   - Fill in the fee details and click "Add Fee".
   - The new fee record should appear in the fee list.

3. **Delete a fee:**
   - On the fee management screen, click the delete icon next to a fee record.
   - The fee record should be removed from the list.

## Database

The application uses an SQLite database to store the data. The database is initialized with some sample data for members and fees.

This app is made by Debdoot Manna 23CS043 for internal practical exam.