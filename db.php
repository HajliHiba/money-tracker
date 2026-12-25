<?php
try {
$pdo = new PDO(
    'mysql:host=${MYSQL_HOST} ; dbname =${MYSQL_DATABASE}; charset= utf8mb4','${dbuser}','${MYSQL_ROOT_PASSWORD}',
    [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    ]
);
} catch (PDOException $e) {
    die("Database connection failed: " . $e->getMessage());
}
