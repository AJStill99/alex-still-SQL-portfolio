-- 1. Detect duplicate emails
SELECT email, COUNT(*) AS occurrences
FROM users
GROUP BY email
HAVING COUNT(*) > 1;

-- 2. Detect invalid email format (basic)
SELECT *
FROM users
WHERE email NOT LIKE '%@%.%'
   OR email LIKE '% %'  -- contains spaces
   OR email LIKE '%.@%'  -- dot immediately before @
   OR email LIKE '%@.%'; -- dot immediately after @

-- 3. Detect weak or short passwords
SELECT *
FROM users
WHERE LENGTH(password) < 8
   OR password IN ('password', '123456', 'qwerty');

-- 4. Detect invalid roles
SELECT *
FROM users
WHERE role NOT IN ('admin', 'user', 'customer', 'guest')
  AND role IS NOT NULL;

-- 5. Detect missing critical fields
SELECT *
FROM users
WHERE email IS NULL
   OR password IS NULL
   OR created_at IS NULL;
