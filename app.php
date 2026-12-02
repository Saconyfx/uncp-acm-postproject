<?php
declare(strict_types=1);
ini_set('session.use_strict_mode','1');
session_name('ACMPOSTSESSION');
session_set_cookie_params(['lifetime'=>0,'path'=>'/','httponly'=>true,'secure'=>!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS']!=='off','samesite'=>'Lax']);
session_start();
header('Cache-Control: no-store');
header('X-Content-Type-Options: nosniff');
header('X-Frame-Options: SAMEORIGIN');
function e($v): string { return htmlspecialchars((string)$v, ENT_QUOTES, 'UTF-8'); }
function url(string $page): string { return 'index.php?page='.rawurlencode($page); }
function redirect(string $page): void { header('Location: '.url($page)); exit; }
function csrf(): string { if(empty($_SESSION['csrf'])) $_SESSION['csrf']=bin2hex(random_bytes(32)); return $_SESSION['csrf']; }
function csrf_field(): void { echo '<input type="hidden" name="csrf" value="'.e(csrf()).'">'; }
function check_csrf(): void { $v=$_POST['csrf']??''; if(!is_string($v)||!hash_equals(csrf(),$v)){http_response_code(403);exit('This form expired. Return to the previous page and refresh.');} }
function db(): PDO {
 static $pdo;
 if($pdo) return $pdo;
 $file=__DIR__.'/config.php';
 $c=require (is_file($file)?$file:__DIR__.'/config.example.php');
 $pdo=new PDO('mysql:host='.$c['host'].';port='.$c['port'].';dbname='.$c['database'].';charset=utf8mb4',$c['username'],$c['password'],[PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION,PDO::ATTR_DEFAULT_FETCH_MODE=>PDO::FETCH_ASSOC,PDO::ATTR_EMULATE_PREPARES=>false]);
 return $pdo;
}
function member(): ?array {
 if(empty($_SESSION['member_id']))return null;
 $q=db()->prepare('SELECT id,name,email,major,year_of_study,bio,created_at FROM members WHERE id=?');
 $q->execute([$_SESSION['member_id']]); $row=$q->fetch();
 if(!$row){unset($_SESSION['member_id']);return null;}
 return $row;
}
function field(string $name): string { $v=$_POST[$name]??''; return is_string($v)?trim($v):''; }
function flash(string $message): void {$_SESSION['flash']=$message;}

