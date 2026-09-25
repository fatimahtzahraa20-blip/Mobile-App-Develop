# 📿 Tasbeeh Engine – Dart OOP Project

## 📌 Project Overview

The **Tasbeeh Engine** is a simple Dart console application developed using **Object-Oriented Programming (OOP)** concepts. It manages Dhikr names, counters, target limits, and completion status in a structured and reusable way.

## 🎯 Project Features

* Create different Tasbeeh/Dhikr counters.
* Increase the counter using the `increment()` method.
* Reset the counter using the `reset()` method.
* Check whether the target is completed.
* Display a message when the target is reached.
* Use predefined Tasbeeh types such as SubhanAllah, Alhamdulillah, and Allahu Akbar.

## 🧩 OOP Concepts Used

### 1. Class & Encapsulation

A `Tasbeeh` class is created with private properties:

* `_dhikrName`
* `_counter`
* `_target`

Getters are used to safely access these values.

### 2. Constructors

The project uses a default constructor and three named constructors:

* `Tasbeeh.subhanAllah()` → Target: 33
* `Tasbeeh.alhamdulillah()` → Target: 33
* `Tasbeeh.allahAkbar()` → Target: 34

### 3. Methods

The following methods are implemented:

* `increment()` → Increases the counter.
* `reset()` → Resets the counter to 0.
* `isCompleted` → Checks whether the target has been completed.

### 4. Mixin

A `NotificationMixin` is used to demonstrate an additional OOP concept.

When the target is completed, it displays:

`📳 [VIBRATION]: Target Completed!`

> Note: This is a console simulation of vibration and does not physically vibrate the device.

## ▶️ How to Run

1. Open DartPad.
2. Copy the Dart code into the editor.
3. Click **Run**.
4. Check the output in the console.

## 🛠️ Technology Used

* Dart
* Object-Oriented Programming (OOP)
* DartPad

## ✅ Conclusion

This project demonstrates how OOP can be used to create a simple, modular, secure, and reusable Tasbeeh counter system in Dart. The same business logic can later be integrated into a Flutter mobile application.
