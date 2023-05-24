<?php
session_start();
if(!$_SESSION['id_usuario'])
    header('Location: ./login.php');
include './clases/packege.php';
include('./clases/rutas.class.php');
 
$ob = new Rutas;
$ob->Iniciar();
?>