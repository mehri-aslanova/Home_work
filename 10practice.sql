-- 1 задание
-- В исходной таблице в столбце team_members записано несколько имен сотрудников в одной ячейке
-- Чтобы таблица соответствовала 1НФ, каждый сотрудник должен быть записан отдельно
DROP TABLE Projects;

-- Таблица проектов
CREATE TABLE Projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL
);

-- Таблица сотрудников в проектах
CREATE TABLE ProjectEmployees (
    project_id INT,
    employee_name VARCHAR(255),

    PRIMARY KEY (project_id, employee_name),

    FOREIGN KEY (project_id)
        REFERENCES Projects(project_id)
);

-- 2 задание
-- В исходной таблице имя и email зависят только от идентификатора клиента, а название оборудования только от его идентификатора
-- Поэтому таблицу нужно разделить на несколько частей, чтобы не хранить одну и ту же информацию повторно
-- Таблица клиентов
CREATE TABLE Clients (
    client_id INT PRIMARY KEY,
    client_name VARCHAR(255) NOT NULL,
    client_email VARCHAR(255) UNIQUE NOT NULL
);

-- Таблица оборудования
CREATE TABLE Equipment (
    equipment_id INT PRIMARY KEY,
    equipment_name VARCHAR(255) NOT NULL
);

-- Таблица аренды оборудования
CREATE TABLE EquipmentRentals (
    client_id INT,
    equipment_id INT,
    rental_date DATE NOT NULL,

    PRIMARY KEY (client_id, equipment_id),

    FOREIGN KEY (client_id)
        REFERENCES Clients(client_id),

    FOREIGN KEY (equipment_id)
        REFERENCES Equipment(equipment_id)
);

-- 3 задание
-- 1НФ:
-- В исходной таблице все задания и оценки хранятся в одной ячейке
-- Нужно разделить их, чтобы каждое задание и оценка хранились отдельно
-- 2НФ:
-- Имя студента зависит только от его идентификатора, а преподаватель только от идентификатора курса
-- Поэтому нужно вынести эти данные в отдельные таблицы
-- Таблица студентов
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(255) NOT NULL
);

-- Таблица курсов
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_professor VARCHAR(255) NOT NULL
);

-- Таблица заданий
CREATE TABLE Assignments (
    assignment_id INT PRIMARY KEY,
    course_id INT NOT NULL,
    assignment_name VARCHAR(255) NOT NULL,

    FOREIGN KEY (course_id)
        REFERENCES Courses(course_id),

    UNIQUE (course_id, assignment_name)
);

-- Таблица оценок студентов
CREATE TABLE StudentGrades (
    student_id INT,
    assignment_id INT,
    grade INT,

    PRIMARY KEY (student_id, assignment_id),

    FOREIGN KEY (student_id)
        REFERENCES Students(student_id),

    FOREIGN KEY (assignment_id)
        REFERENCES Assignments(assignment_id),

    CHECK (grade BETWEEN 0 AND 100)
);
