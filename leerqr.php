<?php
session_start();
if(!$_SESSION['id_usuario'])
    header('Location: ./login.php');
include './clases/packege.php';
include('./clases/leerqr.class.php');
 
$ob = new Leerqr;
$ob->Iniciar();
?>