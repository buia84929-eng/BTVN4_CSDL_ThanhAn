USE btvn2;

SELECT date_of_birth
FROM students
WHERE id = 'S01';
    
SELECT id,full_name,date_of_birth,gender
FROM students
WHERE date_of_birth > (
    SELECT date_of_birth
    FROM students
    WHERE id = 'S01'
);

SELECT s.full_name, s.id, e.score
FROM students s
JOIN enrollments e ON s.id = e.student_id
JOIN courses c ON e.course_id = c.id
WHERE c.course_name = 'Web Development'
AND e.score = (
    SELECT MAX(e2.score)
    FROM enrollments e2
    JOIN courses c2 ON e2.course_id = c2.id
    WHERE c2.course_name = 'Web Development'
);

SELECT 1
FROM enrollments e
WHERE e.student_id = s.id;
    
SELECT s.id,s.full_name,s.date_of_birth,s.gender
FROM students s
WHERE NOT EXISTS (
    SELECT 1
    FROM enrollments e
    WHERE e.student_id = s.id
);

SELECT id 
    FROM courses 
    WHERE course_name = 'Soft Skills';
DELETE FROM enrollments
WHERE course_id = (
    SELECT id 
    FROM courses 
    WHERE course_name = 'Soft Skills'
);

SET SQL_SAFE_UPDATES = 0;
        
DELETE FROM courses
WHERE id = (
    SELECT id FROM (
        SELECT id 
        FROM courses 
        WHERE course_name = 'Soft Skills'
    ) AS temp
);