<?php
declare(strict_types=1);
if (session_status() === PHP_SESSION_NONE) session_start();
$configFile=__DIR__.'/../config/database.php';
if (!file_exists($configFile)) { http_response_code(500); exit('Please copy config/database.sample.php to config/database.php and add your database details.'); }
$config=require $configFile;
try {$pdo=new PDO("mysql:host={$config['host']};dbname={$config['name']};charset=utf8mb4",$config['user'],$config['pass'],[PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION,PDO::ATTR_DEFAULT_FETCH_MODE=>PDO::FETCH_ASSOC]);}
catch(PDOException $e){http_response_code(500);exit('Database connection failed. Check config/database.php');}
function settings(PDO $pdo): array { $r=$pdo->query("SELECT setting_key,setting_value FROM settings")->fetchAll();$out=[];foreach($r as $x)$out[$x['setting_key']]=$x['setting_value'];return $out;}
function admin_only(){if(empty($_SESSION['admin_id'])){header('Location: login.php');exit;}}
function e($v){return htmlspecialchars((string)$v,ENT_QUOTES,'UTF-8');}
