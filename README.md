# GDG Flutter Tasks — Week 3, 4 & 5

**GDG on Campus — COMSATS University Islamabad, Attock Campus**
Submitted by: **Muhammad Abdul Hanan (Hanan bin Saleh)** · GitHub: [@hanova-dev](https://github.com/hanova-dev)

This repository contains my Flutter tasks for Week 3, Week 4 and Week 5, plus the Student Profile Card assessment. Each folder is a separate Flutter project.

| Folder | Task | Main topics |
|---|---|---|
| [`week3_todo_app`](week3_todo_app) | To-Do App | StatefulWidget, setState(), TextField, TextEditingController, Checkbox, Radio, Switch, Dropdown |
| [`week4_login_registration`](week4_login_registration) | Login & Registration App | Form, GlobalKey&lt;FormState&gt;, TextFormField, validation, obscureText, keyboard types |
| [`assessment_student_profile_card`](assessment_student_profile_card) | Student Profile Card | Scaffold, AppBar, Row/Column, Container, CircleAvatar, Chip, ElevatedButton, SnackBar |
| [`week5_multi_screen_app`](week5_multi_screen_app) | Multi-Screen App | Navigator.push/pop, named routes, passing data, BottomNavigationBar |

## How to run

```bash
cd week3_todo_app        # or any other folder
flutter create .         # generates android/ios/web platform folders (only needed once)
flutter pub get
flutter run
```

Each app is a single `lib/main.dart` file, so it can also be pasted directly into [DartPad](https://dartpad.dev) to run in the browser.

---

## Week 3 — To-Do App (User Interaction & State)

- Add a task with a **TextField** + **TextEditingController**, and pick its priority from a **Dropdown**
- Display tasks in a list, mark complete with a **Checkbox**, delete with an icon button
- **Clear Completed** button removes all finished tasks
- **Radio buttons** filter All / Active / Completed, and a **Switch** toggles dark mode
- Data is stored temporarily in a `List<Task>`; every change goes through `setState()`

| Task list | Completed + dark mode | Clear completed |
|---|---|---|
| <img src="screenshots/week3_1_task_list.png" width="230"> | <img src="screenshots/week3_2_completed_dark_mode.png" width="230"> | <img src="screenshots/week3_3_clear_completed.png" width="230"> |

## Week 4 — Login & Registration App (Forms & Validation)

- **Login:** email, password (with show/hide), login button, "Forgot password?" text and "Create account" option
- **Registration:** name, email, password, confirm password and register button
- Validation for empty fields, valid email, password length (min 6) and matching passwords
- Uses `Form`, `GlobalKey<FormState>`, `TextFormField`, controllers, `obscureText` and keyboard types

| Login | Login validation | Register validation | Register success |
|---|---|---|---|
| <img src="screenshots/week4_1_login.png" width="180"> | <img src="screenshots/week4_2_login_validation.png" width="180"> | <img src="screenshots/week4_3_register_validation.png" width="180"> | <img src="screenshots/week4_4_register_success.png" width="180"> |

## Assessment — Student Profile Card App

- Scaffold with AppBar titled **"Student Profile"**
- Circular profile (**CircleAvatar**), Name, Registration Number, Department and Semester
- Three skills shown as **Chip** widgets
- **ElevatedButton "Show Details"** calls a separate `showDetails()` function that shows a **SnackBar**

| Profile card | Show Details → SnackBar |
|---|---|
| <img src="screenshots/profile_1_card.png" width="230"> | <img src="screenshots/profile_2_snackbar.png" width="230"> |

## Week 5 — Multi-Screen App (Navigation)

- **Home, Product Details, Profile and Settings** screens
- **BottomNavigationBar** switches between Home / Profile / Settings
- Tapping a product opens the Details screen with a **named route** (`/details`) and passes the `Product` object as `arguments`
- Details screen returns a result with `Navigator.pop(context, true)` → product is added to the cart (badge + SnackBar)
- Settings → About uses `Navigator.push()` with `MaterialPageRoute`

| Home | Product details | Added to cart | Profile | Settings |
|---|---|---|---|---|
| <img src="screenshots/week5_1_home.png" width="150"> | <img src="screenshots/week5_2_product_details.png" width="150"> | <img src="screenshots/week5_3_added_to_cart.png" width="150"> | <img src="screenshots/week5_4_profile.png" width="150"> | <img src="screenshots/week5_5_settings.png" width="150"> |

---
Screenshots were taken by running the apps in DartPad (Flutter 3.50.1, mobile preview).
