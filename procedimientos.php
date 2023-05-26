<?php
session_start();
if(!$_SESSION['id_usuario'])
    header('Location: ./login.php');
include './clases/packege.php';
include('./clases/procedimientos.class.php');
 
$ob = new Procedimientos;
$ob->Iniciar();
?>