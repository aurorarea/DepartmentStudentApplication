# README


1.Clone the repository 

```bash
git clone https://github.com/aurorarea/DepartmentStudentApplication.git


2. Open in project folder

cd DepartmentStudentApplication

waut 10 secs for db:prepare to finish migrating , tends to fail if website is launched immediately.

2. Type in the command prompt  to build and start the application

docker compose up --build -d && docker compose exec web bin/rails db:prepare


3. Browser link

http://localhost:3002

4. Use these accounts with different permission levels to check

ADMIN PERMISSION LEVEL
Email: thaya.mihathi@admin.ph
Password:youlldogreater

Email: nneverio@admin.ph
Password:qwerty123

Email: mgvictoria@adnu.edu.ph
Password:mhonique28

TEACHER PERMISSION LEVEL

Email: teacher1@adnu.edu
Password:teacher1

Email: teacher2@adnu.edu
Password:teacher2

STUDENT PERMISSION LEVEL

Email: salmero@adnu.edu.ph
Password:youlldogreater



GROUP MEMBERS OF THIS PROJECT:

SAMANTHA LOUISE D. ALMERO
MHONIQUE GRACE VICTORIA
NEIL M. NEVERIO
