# University Management System (emu8086 Assembly)

A console-based University Management System written in 8086 Assembly Language for **emu8086**. It supports role-based authentication and management for Admins, Teachers, and Students, including course registration, attendance, marks, and grade calculation.

## Features

### Admin
- **Dashboard**: View system overview.
- **Course Management**: Add, view, update, and delete courses (up to 15 courses).
- **Teacher Management**: Add, view, update, and delete teacher records (up to 8 teachers).
- **Student Management**: Add, view, update, and delete student records (up to 20 students).

### Teacher
- **Profile**: View teacher profile details.
- **My Courses**: View assigned courses.
- **Attendance & Marks**: Add, update, and delete student attendance and marks.

### Student
- **Profile**: View student profile details.
- **Course Registration**: Add or drop courses.
- **Academic Record**: View attendance, marks, and calculated grades (`A+`, `A`, `B`, `C`, `D`, `F`).

## Default Credentials

| Role | ID | Password |
| :--- | :--- | :--- |
| **Admin** | `admin` | `admin123` |
| **Teacher** | `T0001` | `teach123` |
| **Student** | `S0001` | `12345678` |

*(Enter `0` at the ID prompt to exit the program.)*

## How to Run

1. Download and install **emu8086** (8086 Microprocessor Emulator).
2. Open `U_M_S.asm` in emu8086.
3. Click **Emulate** (or **Compile** and **Run**).
4. Use the default credentials above to log in and explore the menus.

## File Structure

- `U_M_S.asm` — Complete 8086 assembly source code (`.MODEL SMALL`, `.STACK 100h`).
