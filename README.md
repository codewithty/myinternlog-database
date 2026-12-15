# MyInternLog Database

This is a sample database for MyInternLog, an app I'm building. The idea is that after an internship, a lot of us feel like we could've done more. We also want to be able to talk about what we did clearly and never forget it, and we struggle to turn what we accomplished into resume bullets. My goal for the app is to help with all of these problems.

This database models interns, their internships, the notes they log, and the resume bullets that come from those notes. It's a stepping stone for me to understand how the app's data would work with real users, and what I need to plan for.

## Files
- `myinternlog.dbml`: design of the database
- `MyInternLog.pdf`: easy view of the diagram
- `myinternlog.sql`: the real meat and potatoes (creates all the tables, inserts, data, runs 3 queries)

## How to run

1. Open DB Browser for SQLite
2. New Database (cancel create table window)
3. Execute SQL
4. Open `myinternlog.sql` (folder icon under "New Database")
5. RUN/Execute All (play button 3 icons to the right of the folder) , Click Yes on the PRAGMA prompt

## Questions/Answers

**1. Which resume bullets don't have a note with a measured result behind them?**
- "Increased responsiveness" is the only one. It needs a number before it goes on a resume.

**2. Which tags are used the most across notes?**
- Python 5, Practice 3, Deadline 2, Research 2, Presentation 1

**3. How many different days did each intern log?**
- Mina 6, Tyler 3, Tali 2, Alan 0, David 0
