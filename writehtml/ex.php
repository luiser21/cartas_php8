<?php
require('WriteHTML.php');

 include('../vistaImprimir_qr.php');
        $content = ob_get_clean();
$pdf=new PDF_HTML();
$pdf->AddPage();
$pdf->SetFont('Arial');
$pdf->WriteHTML($content);
$pdf->Output();
?>
