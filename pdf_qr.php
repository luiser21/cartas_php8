<?php

/*if($_GET["plantas"]==1 && $_GET["seccion"]==0 && $_GET["equipo"]==0 ){

    $filename = "cartalubricacion.pdf";

    header("Content-Type: application/force-download");

    header("Content-Disposition: attachment; filename=\"$filename\"");

    readfile("ECOPETROL/cartalubricacion.pdf");

    exit;

}else*/



$_GET["tipo"]=isset($_GET["tipo"])?$_GET["tipo"]:'mecanismos';
$_GET["search"]=isset($_GET["search"])?$_GET["search"]:'';

try{
ini_set('max_execution_time', 0);



        

        require_once(dirname(__FILE__).'/html2pdf/html2pdf.class.php');

        

        //Recogemos el contenido de la vista

        

        ob_start();


        include(dirname(__FILE__).'/vistaImprimir_qr.php');

        

        //Pasamos esa vista a PDF

        

        $content = ob_get_clean();

        

        // convert in PDF

        

        $html2pdf = new HTML2PDF('P', 'A4', 'es',true, 'UTF-8',array(20,20,20,20));

        

        //$html2pdf->setDefaultFont('Arial');

        $html2pdf->pdf->SetDisplayMode('fullpage');

        $html2pdf->WriteHTML($content);

        

      //  $html2pdf->createIndex('Tabla de Contenido', 20, 12, false, true, 1);

        
        if($tipo=='mecanismos'){
            $html2pdf->Output('codigos_qr_mecanismos.pdf','D');
        }else if($tipo=='secciones'){
            $html2pdf->Output('codigos_qr_secciones.pdf','D');
        }else if($tipo=='equipos'){
            $html2pdf->Output('codigos_qr_equipos.pdf','D');
        }else if($tipo=='componentes'){
            $html2pdf->Output('codigos_qr_componentes.pdf','D');
        } 

   } catch (Html2PdfException $e) {
    $html2pdf->clean();

    $formatter = new ExceptionFormatter($e);
    echo $formatter->getHtmlMessage();
}



?>