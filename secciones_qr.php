<?php
session_start();
if(!$_SESSION['id_usuario'])
    header('Location: ./login.php');
include './clases/packege.php';
include('./clases/secciones_qr.class.php');

$ob = new SeccionesQR;
$ob->Iniciar();
?>