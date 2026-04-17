<style type="text/css">   
    <!--
    .Estilo44 {font-family: Arial, Helvetica, sans-serif; font-weight: bold; font-size: 8px; }
    .Estilo45 {font-family: Arial, Helvetica, sans-serif; font-size: 8px; }
    .Estilo46 {font-family: Arial, Helvetica, sans-serif; font-weight: bold; font-size: 8px; }
    table {border-collapse:collapse; border:1px solid black}
      td {border:1px solid black}
    -->   
<!--
	table.page_footer {width: 100%; border: none; background-color: #FFFFFF; border-top: solid 1mm #FFFFFF; padding: 2mm}
-->
</style>
<script type="text/javascript" src="qrcode-svg-master/lib/qrcode.js"></script>
<?php
include_once('clases/sql.php');
include_once('clases/crearHtml.class.php');
session_start();
//$PNG_TEMP_DIR = dirname(__FILE__).DIRECTORY_SEPARATOR.'phpqrcode/temp'.DIRECTORY_SEPARATOR;
//$PNG_WEB_DIR = 'phpqrcode/temp/';
//include "phpqrcode/qrlib.php";
//include "phpqrcode-master/qrlib.php";
 //echo QRcode::svg('hola');exit; 
//$matrixPointSize = min(max((int)7, 1), 10);
$dbgestion = new crearHtml(); 
$arrEmpresas = $dbgestion->generar_informe_empresa();

ini_set('memory_limit', '5120M');
ini_set('max_execution_time', 0); 
$k=0; 
   
    $arrcomponentes = $dbgestion->generarreporte3_qr();	
	for($i=0; $i<=1; $i++) {      
	//echo $i.PHP_EOL;
		$k=$i+1;	
			?>
			<br/><br/>
			 <?php if(isset($arrcomponentes[$i]['ID_MECA'])){ ?>
			<table width="464" height="108" align="center">     
                		<tr  style="text-align: center; font-size: 10px;font-weight: bold;">
                            <td colspan="2"  style="font-size: 8px;"><?php echo strtoupper($arrcomponentes[$i]['MECANISMO'])?></td>                            
                             
                           
							  <?php if(isset($arrcomponentes[$k]['ID_MECA'])){ ?>
							  <td width="50" rowspan="2" ></td>                           
                            <td colspan="2" style="font-size: 8px;"><?php echo strtoupper($arrcomponentes[$k]['MECANISMO'])?></td>
							  <?php }?>
                        </tr>   
						 
							<tr>
								
							   <td width="95" align="center" style="font-size: 10px;" ><?php echo $arrcomponentes[$i]['CODIGOEMPRESA']; ?><br/>
							   <img src="<?php echo $arrEmpresas[0]['LOGO'];?>" width="90" height="50" align="middle">                           </td>
							   <td width="65" align="center" style="font-size: 10px;"><?php 
							   $b=$arrcomponentes[$i]['ID_MECA'];
							   //$filename = $PNG_TEMP_DIR.md5($_REQUEST['data'].'|L|'.$matrixPointSize).'.jpg';
							   //echo QRcode::svg($_REQUEST['data']);  ?>   <div id="container<?php echo $b?>"></div>

<script  type="text/javascript">
var codigo1=<?php echo '"'.$b.'"'; ?>;
var container=<?php echo '"container'.$b.'"'; ?>;
var qrcode = new QRCode({ content: codigo1, join: true });
var svg = qrcode.svg();
alert(svg);
document.getElementById(container).innerHTML = svg;
</script>                                      </td>
							   
							   <?php if(isset($arrcomponentes[$k]['ID_MECA'])){ ?>
							   <td width="92" align="center" style="font-size: 10px;"><?php echo  $arrcomponentes[$k]['CODIGOEMPRESA']; ?><br/>
							  <img src="<?php echo $arrEmpresas[0]['LOGO'];?>" width="90" height="50" align="middle">              </td>
							   <td width="52" align="center" style="font-size: 10px;"><?php 
							   $a=$arrcomponentes[$k]['ID_MECA'];
							   //$filename = $PNG_TEMP_DIR.md5($_REQUEST['data'].'|L|'.$matrixPointSize).'.jpg';
							   //echo QRcode::svg($_REQUEST['data']);  ?>          <div id="container2<?php echo $a?>"></div>

<script type="text/javascript">
var codigo=<?php echo '"'.$a.'"'; ?>;
var container2=<?php echo '"container2'.$a.'"'; ?>;
var qrcode = new QRCode({ content: codigo, join: true });
var svg = qrcode.svg();
document.getElementById(container2).innerHTML = svg;
</script>                                   </td>
							   <?php } ?>
							   
							</tr>
						
                </table> 
			 <?php } ?>

				
<?php $i=$i+1;
//echo $i.PHP_EOL;
	}
 ?>
 
 