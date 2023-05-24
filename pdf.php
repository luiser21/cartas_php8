<?php
/*if($_GET["plantas"]==1 && $_GET["seccion"]==0 && $_GET["equipo"]==0 ){
    $filename = "cartalubricacion.pdf";
    header("Content-Type: application/force-download");
    header("Content-Disposition: attachment; filename=\"$filename\"");
    readfile("ECOPETROL/cartalubricacion.pdf");
    exit;
}else*/session_start();$carpeta=explode('_',$_SESSION['bdatos']);$carpeta2=$carpeta[1];ini_set('max_execution_time', 0);set_time_limit(-1); 
if((isset($_GET["plantas"]) && isset($_GET["seccion"])) or $_GET["equipo"] && $_GET["seccion"]<>0){
    				require_once(dirname(__FILE__).'/html2pdf/html2pdf.class.php');   	//Recogemos el contenido de la vista       	ob_start();       	include(dirname(__FILE__).'/vistaImprimir.php');	//Pasamos esa vista a PDF	$content = ob_get_clean();	// convert in PDF	$html2pdf = new HTML2PDF('P', 'A4', 'es',true, 'UTF-8',array(10,10,10,10));	$html2pdf->setDefaultFont('Arial');	$html2pdf->WriteHTML($content);	$html2pdf->createIndex('Tabla de Contenido', 20, 12, false, true, 1);		//if($_GET["equipo"]==0 && $_GET["seccion"]==0){		$html2pdf->Output(strtoupper($carpeta2).'/'.strtoupper($carpeta2).'_cartalubricacion.pdf','f');		// Define headers/*		$fileName = basename(strtoupper($carpeta2).'_cartalubricacion.pdf');		$filePath = strtoupper($carpeta2).'/'.$fileName;		header("Cache-Control: public");		header("Content-Description: File Transfer");		header("Content-Disposition: attachment; filename=$fileName");		header("Content-Type: application/pdf");		header("Content-Type: application/force-download");		header("Content-Transfer-Encoding: binary");				// Read the file		readfile($filePath);		exit;		*/	//}else{	//	$html2pdf->Output($carpeta2.'_cartalubricacion.pdf','D');//	}		
	
}
?>