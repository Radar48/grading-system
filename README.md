# 🎓 Student Marks Analysis System (8086 Assembly - EMU8086)

## 📌 Overview

This project is a **Student Marks Analysis System** implemented using **8086 Assembly Language** in the **EMU8086 emulator**.
It simulates a basic academic system that processes student marks and generates meaningful insights such as rankings, grades, and statistics.

---

## ⚙️ Features

* 📥 Accepts number of students (up to 100)
* ✏️ Takes marks input for each student
* 🔄 Sorts marks in **descending order**
* 🏆 Displays ranked results
* 🎓 Assigns grades automatically (A–F)
* 📊 Calculates:

  * Highest mark
  * Lowest mark
  * Average score
* ✔️ Counts:

  * Passed students
  * Failed students

---

## 🧠 Grading System

| Marks Range | Grade |
| ----------- | ----- |
| 70 – 100    | A     |
| 60 – 69     | B     |
| 50 – 59     | C     |
| 40 – 49     | D     |
| Below 40    | F     |

---

## 🔄 Program Flow

```
Start
  ↓
Input number of students
  ↓
Input marks
  ↓
Sort marks (Bubble Sort)
  ↓
Display ranked list + grades
  ↓
Calculate statistics
  ↓
Display pass/fail count
  ↓
End
```

---

## 🛠️ Technologies Used

* **8086 Assembly Language**
* **EMU8086 Emulator**
* DOS Interrupts (`INT 21H`)

---

## 💻 How to Run

1. Install EMU8086 from: http://www.emu8086.com/
2. Open EMU8086
3. Create a new project
4. Paste the code into the editor
5. Compile and Run

---

## 🧾 Sample Output

```
--- Sorted Marks (High to Low) ---
1: 85 Grade: A
2: 72 Grade: A
3: 64 Grade: B
4: 51 Grade: C
5: 43 Grade: D
6: 30 Grade: F

Highest: 85
Lowest: 30
Average: 57
Passed: 5
Failed: 1
```

---

## 🧩 Key Concepts Demonstrated

* Arrays and memory handling
* Looping and iteration
* Conditional branching
* Sorting algorithms (Bubble Sort)
* Interrupt-driven input/output

---

## ⚠️ Limitations

* Uses Bubble Sort (not efficient for large datasets)
* No input validation for invalid marks
* Limited to 100 students

---

## 🚀 Future Improvements

* Implement faster sorting (e.g., Selection Sort)
* Add student names
* Improve UI formatting
* Add grade distribution statistics

---

## 📚 References

* EMU8086. (n.d.). *EMU8086 microprocessor emulator documentation*. Retrieved from http://www.emu8086.com/

---

## 👤 Author

* Name: *Akhwale*

---

## 📜 License

This project is for educational purposes.
