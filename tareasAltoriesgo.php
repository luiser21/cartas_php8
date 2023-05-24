<?php
session_start();
if(!$_SESSION['id_usuario'])
    header('Location: ./login.php');
include './clases/packege.php';
include('./clases/tareasAltoriesgo.class.php');
 
$ob = new Tareasaltoriesgo;
$ob->Iniciar();
?>