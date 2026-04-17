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
<?php
include_once('clases/sql.php');
include_once('clases/crearHtml.class.php');
session_start();
$PNG_TEMP_DIR = dirname(__FILE__).DIRECTORY_SEPARATOR.'phpqrcode/temp'.DIRECTORY_SEPARATOR;
$PNG_WEB_DIR = 'phpqrcode/temp/';
include "phpqrcode/qrlib.php";
$matrixPointSize = min(max((int)7, 1), 10);
$dbgestion = new crearHtml(); 
$arrEmpresas = $dbgestion->generar_informe_empresa();

$tipo=isset($_GET["tipo"])?$_GET["tipo"]:'mecanismos';
$search=isset($_GET["search"])?$_GET["search"]:'';
ini_set('memory_limit', '5120M');
ini_set('max_execution_time', 0); 
$k=0; 
    if($tipo=='mecanismos'){
		
		$arrcomponentes = $dbgestion->generarreporte3_qr($tipo,$search);	
		for($i=0; $i<=count($arrcomponentes); $i++) {      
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
								
							   <td width="95" align="center" style="font-size: 10px;" >
							   <?php echo 'Mecanismo';?><br/>
							   <?php echo $arrcomponentes[$i]['CODIGOEMPRESA']; ?><br/>
							   <img src="<?php echo $arrEmpresas[0]['LOGO'];?>" width="90" height="50" align="middle">                           </td>
							   <td width="65" align="center" style="font-size: 10px;"><?php 
							   $_REQUEST['data']='M-'.$arrcomponentes[$i]['ID_MECA'];
							   $filename = $PNG_TEMP_DIR.md5($_REQUEST['data'].'|L|'.$matrixPointSize).'.png';
							   QRcode::png($_REQUEST['data'], $filename, 'L', $matrixPointSize, 2);
								echo '<img src="'.$PNG_WEB_DIR.basename($filename).'" />';    ?>           </td>
							   
							   <?php if(isset($arrcomponentes[$k]['ID_MECA'])){ ?>
							   <td width="92" align="center" style="font-size: 10px;">
							 <?php echo 'Mecanismo';?><br/>  
							   <?php echo  $arrcomponentes[$k]['CODIGOEMPRESA']; ?><br/>
							  <img src="<?php echo $arrEmpresas[0]['LOGO'];?>" width="90" height="50" align="middle">              </td>
							   <td width="52" align="center" style="font-size: 10px;"><?php 
							   $_REQUEST['data']='M-'.$arrcomponentes[$k]['ID_MECA'];
							   $filename = $PNG_TEMP_DIR.md5($_REQUEST['data'].'|L|'.$matrixPointSize).'.png';
							    QRcode::png($_REQUEST['data'], $filename, 'L', $matrixPointSize, 2);
								echo '<img src="'.$PNG_WEB_DIR.basename($filename).'" />';  							   ?>         

                               </td>
							   <?php } ?>
							   
							</tr>
						
                </table> 
			 <?php } ?>

				
<?php $i=$i+1;
//echo $i.PHP_EOL;
		}
	}
   if($tipo=='secciones'){
		$arrcomponentes = $dbgestion->generarreporte3_qr($tipo,$search);
		for($i=0; $i<=count($arrcomponentes); $i++) {	  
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
								
							   <td width="95" align="center" style="font-size: 10px;" >
							   <?php echo 'Sección';?><br/>
							   <?php echo $arrcomponentes[$i]['CODIGOEMPRESA']; ?><br/>
                                <img src="<?php echo $arrEmpresas[0]['LOGO'];?>" width="90" height="50" align="middle">                           </td>
                                <td width="65" align="center" style="font-size: 10px;"><?php 
							   $_REQUEST['data']='S-'.$arrcomponentes[$i]['ID_MECA'];
                                $filename = $PNG_TEMP_DIR.md5($_REQUEST['data'].'|L|'.$matrixPointSize).'.png';
                                QRcode::png($_REQUEST['data'], $filename, 'L', $matrixPointSize, 2);
                                 echo '<img src="'.$PNG_WEB_DIR.basename($filename).'" />';    ?>           </td>
							   
							   <?php if(isset($arrcomponentes[$k]['ID_MECA'])){ ?>
							   <td width="92" align="center" style="font-size: 10px;">
							   <?php echo 'Sección';?><br/>  
							   <?php echo  $arrcomponentes[$k]['CODIGOEMPRESA']; ?><br/>
							  <img src="<?php echo $arrEmpresas[0]['LOGO'];?>" width="90" height="50" align="middle">              </td>
							   <td width="52" align="center" style="font-size: 10px;"><?php 
							   $_REQUEST['data']='S-'.$arrcomponentes[$k]['ID_MECA'];
							    $filename = $PNG_TEMP_DIR.md5($_REQUEST['data'].'|L|'.$matrixPointSize).'.png';
							    QRcode::png($_REQUEST['data'], $filename, 'L', $matrixPointSize, 2);
								echo '<img src="'.$PNG_WEB_DIR.basename($filename).'" />';  							   ?>         

                               </td>
							   <?php } ?>
							   
							</tr>
						
                </table> 
			 <?php } ?>

				
<?php $i=$i+1;
//echo $i.PHP_EOL;
		}
	}	
	if($tipo=='equipos'){
		$arrcomponentes = $dbgestion->generarreporte3_qr($tipo,$search);
		for($i=0; $i<=count($arrcomponentes); $i++) {	  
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
								
							   <td width="95" align="center" style="font-size: 10px;" >
							   <?php echo 'Equipo';?><br/>
							   <?php echo $arrcomponentes[$i]['CODIGOEMPRESA']; ?><br/>
                                <img src="<?php echo $arrEmpresas[0]['LOGO'];?>" width="90" height="50" align="middle">                           </td>
                                <td width="65" align="center" style="font-size: 10px;"><?php 
							   $_REQUEST['data']='E-'.$arrcomponentes[$i]['ID_MECA'];
                                $filename = $PNG_TEMP_DIR.md5($_REQUEST['data'].'|L|'.$matrixPointSize).'.png';
                                QRcode::png($_REQUEST['data'], $filename, 'L', $matrixPointSize, 2);
                                 echo '<img src="'.$PNG_WEB_DIR.basename($filename).'" />';    ?>           </td>
							   
							   <?php if(isset($arrcomponentes[$k]['ID_MECA'])){ ?>
							   <td width="92" align="center" style="font-size: 10px;">
							   <?php echo 'Equipo';?><br/>  
							   <?php echo  $arrcomponentes[$k]['CODIGOEMPRESA']; ?><br/>
							  <img src="<?php echo $arrEmpresas[0]['LOGO'];?>" width="90" height="50" align="middle">              </td>
							   <td width="52" align="center" style="font-size: 10px;"><?php 
							   $_REQUEST['data']='E-'.$arrcomponentes[$k]['ID_MECA'];
							    $filename = $PNG_TEMP_DIR.md5($_REQUEST['data'].'|L|'.$matrixPointSize).'.png';
							    QRcode::png($_REQUEST['data'], $filename, 'L', $matrixPointSize, 2);
								echo '<img src="'.$PNG_WEB_DIR.basename($filename).'" />';  							   ?>         

                               </td>
							   <?php } ?>
							   
							</tr>
						
                </table> 
			 <?php } ?>
<?php $i=$i+1;
//echo $i.PHP_EOL;
		}
	}	
	if($tipo=='componentes'){
		$arrcomponentes = $dbgestion->generarreporte3_qr($tipo,$search);
		for($i=0; $i<=count($arrcomponentes); $i++) {      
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
								
							   <td width="95" align="center" style="font-size: 10px;" >
							   <?php echo 'Componente';?><br/>
							   <?php echo $arrcomponentes[$i]['CODIGOEMPRESA']; ?><br/>
                                <img src="<?php echo $arrEmpresas[0]['LOGO'];?>" width="90" height="50" align="middle">                           </td>
                                <td width="65" align="center" style="font-size: 10px;"><?php 
							   $_REQUEST['data']='C-'.$arrcomponentes[$i]['ID_MECA'];
                                $filename = $PNG_TEMP_DIR.md5($_REQUEST['data'].'|L|'.$matrixPointSize).'.png';
                                QRcode::png($_REQUEST['data'], $filename, 'L', $matrixPointSize, 2);
                                 echo '<img src="'.$PNG_WEB_DIR.basename($filename).'" />';    ?>           </td>
							   
							   <?php if(isset($arrcomponentes[$k]['ID_MECA'])){ ?>
							   <td width="92" align="center" style="font-size: 10px;">
								 <?php echo 'Componente';?><br/>
							   <?php echo  $arrcomponentes[$k]['CODIGOEMPRESA']; ?><br/>
							  <img src="<?php echo $arrEmpresas[0]['LOGO'];?>" width="90" height="50" align="middle">              </td>
							   <td width="52" align="center" style="font-size: 10px;"><?php 
							   $_REQUEST['data']='C-'.$arrcomponentes[$k]['ID_MECA'];
							    $filename = $PNG_TEMP_DIR.md5($_REQUEST['data'].'|L|'.$matrixPointSize).'.png';
							    QRcode::png($_REQUEST['data'], $filename, 'L', $matrixPointSize, 2);
								echo '<img src="'.$PNG_WEB_DIR.basename($filename).'" />';  							   ?>         

                               </td>
							   <?php } ?>
							   
							</tr>
						
                </table> 
			 <?php } ?>
<?php $i=$i+1;
//echo $i.PHP_EOL;
		}
	}	
?>

