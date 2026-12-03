<?php
require_once __DIR__.'/includes/bootstrap.php';
if($_SERVER['REQUEST_METHOD']!=='POST'){header('Location: index.php#contact');exit;}
$name=trim($_POST['name']??'');$company=trim($_POST['company']??'');$email=trim($_POST['email']??'');$phone=trim($_POST['phone']??'');$product=trim($_POST['product']??'');$message=trim($_POST['message']??'');
if(!$name||!filter_var($email,FILTER_VALIDATE_EMAIL)||!$message){header('Location: index.php?sent=invalid#contact');exit;}
$s=$pdo->prepare("INSERT INTO enquiries(name,company,email,phone,product,message) VALUES(?,?,?,?,?,?)");$s->execute([$name,$company,$email,$phone,$product,$message]);
header('Location: index.php?sent=1#contact');exit;
