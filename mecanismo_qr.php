<?php
session_start();
if(!$_SESSION['id_usuario'])
    header('Location: ./login.php');
include './clases/packege.php';
include('./clases/mecanismo_qr.class.php');
 
$ob = new Mecanismoqr;
$ob->Iniciar();
?>