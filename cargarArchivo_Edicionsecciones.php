<?php
session_start();
if(!$_SESSION['id_usuario'])
    header('Location: ./login.php');
include './clases/packege.php';
include('./clases/cargarArchivo_Edicionsecciones.class.php');
 
$ob = new cargarArchivo;
$ob->Iniciar();
?>