<?php
session_start();
if(!$_SESSION['id_usuario'])
    header('Location: ./login.php');
include './clases/packege.php';
include('./clases/cargarArchivo_cartas.class.php');
 
$ob = new cargarArchivo;
if(  isset($_GET['plantilla']) ){
    $ob->generarPlantilla();    
}else{
$ob->Iniciar();
}
?>