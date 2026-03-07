<?php
session_start();
if(!$_SESSION['id_usuario'])
    header('Location: ./login.php');
include './clases/packege.php';
include('./clases/editarOt.class.php');
 
$host = $_SERVER['HTTP_HOST'];
$parts = explode('.', $host);
$subdomain = $parts[0]; 
 
$ob = new editarOt;

header("Content-type: text/csv");
header("Content-Disposition: attachment; filename=Detalle_OT_".$subdomain."_".$_REQUEST['id_ot'].".csv");
header("Pragma: no-cache");
header("Expires: 0");


$filtro = isset($_GET['filtro_ot']) ? $_GET['filtro_ot'] : 'todo';
$id_ot= isset($_GET['id_ot']) ? $_GET['id_ot'] : 0;
$mecanismo= isset($_GET['mecanismo']) ? $_GET['mecanismo'] : 0;

$arr = $ob->traerDetalleOt($mecanismo, $filtro, $id_ot, true);
$arrCsv = $ob->generateHead($arr);
echo $ob->print_table_plain($arrCsv);



?>