<?php
session_start();
?>
<style type="text/css">   
    <!--
    .Estilo44 {font-family: Arial, Helvetica, sans-serif; font-weight: bold; font-size: 10px; }
    .Estilo45 {font-family: Arial, Helvetica, sans-serif; font-size: 8px; }
    .Estilo46 {font-family: Arial, Helvetica, sans-serif; font-weight: bold; font-size: 14px; }
    table {border-collapse:collapse}
    td {border:1px solid black}
    -->   
<!--
	table.page_footer {width: 100%; border: none; background-color: #FFFFFF; border-top: solid 1mm #FFFFFF; padding: 2mm}
-->
.hoja-carta {
  width: 21cm;
  height: 29.7cm;
  margin: auto;
  padding: 2cm;
  background: white;
  box-shadow: 0 0 10px rgba(0,0,0,0.3);
  border: 1px solid #ccc;
  page-break-after: always;
}

@media print {
  .hoja-carta {
    box-shadow: none;
    border: none;
    page-break-after: always;
  }
}
</style>
<?php
include('clases/sql.php');
include('clases/crearHtml.class.php');

$dbgestion = new crearHtml(); 
$arrEmpresas = $dbgestion->generar_informe_empresa();
$logo1=$arrEmpresas[0]['LOGO'];
$logo2=$arrEmpresas[0]['LOGO2'];

// normalizar parámetros GET: si no vienen, dejar 0 (o '' si prefieres cadena vacía)
$mecanismo  = (isset($_GET['mecanismo'])   && $_GET['mecanismo']   !== '') ? $_GET['mecanismo']   : 0;
$seccion    = (isset($_GET['seccion'])     && $_GET['seccion']     !== '') ? $_GET['seccion']     : 0;
$equipo     = (isset($_GET['equipo'])      && $_GET['equipo']      !== '') ? $_GET['equipo']      : 0;
$componente = (isset($_GET['componente'])  && $_GET['componente']  !== '') ? $_GET['componente']  : 0;

// usar las variables normalizadas en lugar de acceder directamente a $_GET
$arrEquipos = $dbgestion->generarreporte_qr($mecanismo, $seccion, $equipo, $componente);
//var_dump(count($arrEquipos));exit;
$l = 0;
date_default_timezone_set('America/Bogota');

//var_dump(count($arrEquipos));
$division=count($arrEquipos)/40;
//echo '<br/>';
//var_dump($division);
$paginas=ceil($division)-1;

$nombrcampo='CODIGO:';
/*$httpHost = explode('.',$_SERVER['HTTP_HOST']);
if($httpHost[0]=='smurfit'){
	$nombrcampo='UBICACION TECNICA:';
}else{
	$nombrcampo='CODIGO:';
}
        */

//exit; 

    
    $l = 0;
    $seccionindice='';
foreach ($arrEquipos as $value) {
    $l++;  
    $arrcomponentes = $dbgestion->generarreporte2_qr($value['id_mecanismos'],$value['id_secciones'],$value['id_equipos'], $value['id_componentes']);
   
    if(count($arrcomponentes)>0){
       
       // if ($l == 150)
         //   break;
    ?>
   <div class="hoja-carta">
        <br>
        <br><br>        
        <?php if ($l==1){ ?>
        <bookmark title="Planta <?php echo $value['PLANTA'] ?>" level="0" ></bookmark>
         <?php }if ($seccionindice<>$value['SECCION']){ ?>
        <bookmark title='Seccion <?php echo $value['SECCION'] ?>' level="0" ></bookmark>
         <?php }
         $seccionindice=$value['SECCION'];
         ?>
         <bookmark title='Maquina <?php echo $value['MAQUINA'] ?>' level="1" ></bookmark>
       
        <table width="80%" height="108" align="center">
            <tr>
                <td colspan="16" rowspan="2" align="center">&nbsp; &nbsp; &nbsp; &nbsp;<img src="<?php echo $arrEmpresas[0]['LOGO'];?>" width="150" height="80" align="middle">
                    <span class="Estilo46">&nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;CARTA DE LUBRICACION &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;
                    </span>
                    <?php  //if (file_exists($arrEmpresas[0]['LOGO2'])) {?>
                    <img src="<?php echo $arrEmpresas[0]['LOGO2'];?>" width="100" height="80" align="middle" /> 
                    <?php //} ?>
                </td>
                <td colspan="2"><span class="Estilo44">Codigo Carta  </span></td>
            </tr>
            <tr>
                <td height="45" colspan="2"><span class="Estilo44">No &nbsp; <?php echo $value['CODIGO_CARTA'] ?></span></td>
            </tr>
            <tr>
                <td height="6" colspan="2"><span class="Estilo44">EMPRESA: <?php echo $arrEmpresas[0]['EMPRESA'] ?></span></td>
                <td colspan="4"><span class="Estilo44">ACT. INDUSTRIAL: <?php echo utf8_decode($arrEmpresas[0]['TIPOACTIVIDAD']) ?></span></td>
                <td colspan="7"><span class="Estilo44">LUGAR: <?php echo utf8_decode($arrEmpresas[0]['ubicacion'])   ?></span></td>
                <td colspan="5"><span class="Estilo44">FECHA: <?php echo date("F j, Y, g:i a") ?></span></td>
            </tr>
            <tr>
                <td height="6" colspan="2"><span class="Estilo44">PLANTA:  <?php echo $value['PLANTA'].' - '.$value['UBICACION'] ?></span></td>
                <td colspan="16"><span class="Estilo44">SECCION: <?php echo $value['SECCION'] ?></span></td>
            </tr>
            <tr>
                <td height="6" colspan="6"><span class="Estilo44">MAQUINA <?php echo ($l <= 7) ? '0' . $l : $l ?>:  <?php echo $value['MAQUINA'] ?></span></td>
                <td colspan="7"><span class="Estilo44"><?php echo $nombrcampo.' '.$value['CODIGO_EMPRESA'] ?></span></td>
                <td colspan="7"><span class="Estilo44">FABRICANTE:</span></td>
            </tr>
    <?php
   
    $mecanismos=count($arrcomponentes);
    $componente2 = "";
    $contador=0;
    $i = 0;
    $y=0;
    $k=0;
    $j=0;
    $validar=false;
    foreach ($arrcomponentes as $value2) {
        $componente = $value2['id_componentes'];
        $idmecanismos=$value2['ID_MECA'];
        $k++;
        $i++;
        $j++;
        $contador++;
        if($j==1 && $validar==true){ 
           
            ?>
        <br>
        <br><br>
        <div class="hoja-carta">
        <table width="80%" height="108" align="center">
            <tr>
                <td colspan="16" rowspan="2" align="center">&nbsp; &nbsp; &nbsp; &nbsp;<img src="<?php echo $arrEmpresas[0]['LOGO'];?>" width="150" height="80" align="middle">
                    <span class="Estilo46">&nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;CARTA DE LUBRICACION&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;                    </span>
                    <?php  //if (file_exists($arrEmpresas[0]['LOGO2'])) {?>
                    <img src="<?php echo $arrEmpresas[0]['LOGO2'];?>" width="80" height="80" align="middle" /> 
                    <?php //} ?>                </td>
                <td colspan="2"><span class="Estilo44">Codigo Carta </span></td>
            </tr>
            <tr>
                <td height="45" colspan="3"><span class="Estilo44">No &nbsp; <?php echo $value['CODIGO_CARTA'] ?></span></td>
            </tr>
            <tr>
                <td height="6" colspan="2"><span class="Estilo44">EMPRESA: <?php echo $arrEmpresas[0]['EMPRESA'] ?></span></td>
                <td colspan="4"><span class="Estilo44">ACT. INDUSTRIAL: <?php echo utf8_decode($arrEmpresas[0]['TIPOACTIVIDAD']) ?></span></td>
                <td colspan="7"><span class="Estilo44">LUGAR: <?php echo utf8_decode($arrEmpresas[0]['ubicacion'])?></span></td>
                <td colspan="5"><span class="Estilo44">FECHA: <?php echo date("F j, Y, g:i a") ?></span></td>
            </tr>
            <tr>
                <td height="6" colspan="2"><span class="Estilo44">PLANTA:  <?php echo $value['PLANTA'].' - '.$value['UBICACION'] ?></span></td>
                <td colspan="16"><span class="Estilo44">SECCION: <?php echo $value['SECCION'] ?></span></td>
            </tr>
            <tr>
                <td height="6" colspan="6"><span class="Estilo44">MAQUINA <?php echo ($l <= 7) ? '0' . $l : $l ?>:  <?php echo $value['MAQUINA'] ?></span></td>
                <td colspan="7"><span class="Estilo44"><?php echo $nombrcampo.' '.$value['CODIGO_EMPRESA'] ?></span></td>
                <td colspan="7"><span class="Estilo44">FABRICANTE:</span></td>
            </tr>
        <?php 
        
        }if ($componente2 != $componente) {
           $y++;
           $k=1;
           if($j<=6){
            ?>
                    <tr  >
                        <td height="6" colspan="6"><span class="Estilo44">COMPONENTE <?php echo ' ' . ($y <= 7) ? '0' . $y : $y;
            // Texto largo que deseas dividir en líneas
		$textoLargo = $value2['COMPONENTE'];
		// Define la longitud máxima de línea (el número de caracteres antes de realizar el salto de línea)
		$longitudMaximaLinea = 45;
		// Aplica la función wordwrap para dividir el texto en líneas
		$textoDividido = wordwrap($textoLargo, $longitudMaximaLinea, "\n");
		  echo ': ' . nl2br($textoDividido);  ?></span></td>
                        <td colspan="7"><span class="Estilo44">CODIGO:</span></td>
                        <td colspan="5"><span class="Estilo44">FABRICANTE:</span></td>
                    </tr>
            <?php } 
        }if ($i == 1  or ($j==1 && $validar==true)) { ?>
        					
                        <tr  style="text-align: center; font-size: 10px;font-weight: bold;">
                            <td width="10" rowspan="2">No</td>
                            <td rowspan="2" >MECANISMO</td>
                            <td height="6" colspan="11">LUBRICANTE</td>
                            <td colspan="5">PROCESO</td>
                        </tr> 
                        <tr   style="text-align: center; font-size: 10px;font-weight: bold;">
                            <td width="30"  height="12">Clase</td>
                            <td width="30">Tipo</td>
                            <td width="40">Categoria</td>
                            <td width="70">Clasificaci&oacute;n</td>
                            <td width="20">Nombre</td>
                            <td width="30">Marca</td>
                            <td width="40">Proced.</td>
                            <td width="30">Ejec. en Parada </td>
                            <td width="60">Alto Riesgo </td>
                            <td width="60">M&eacute;todo Lubricaci&oacute;n</td>
                            <td width="30">Tarea</td>
                            <td width="20">Ptos</td>
                            <td width="20">Frec</td>
                            <td width="30" colspan="2">Cantidad</td>
                            <td width="10" colspan="1">R&oacute;tulo</td>
                        </tr>  
                        
            <?php } if($j<=6){
                ?>
                        <tr>
                            <td style="font-size: 10px;" align="center" ><?php echo ($k <= 7) ? '0' . $k : $k ?></td>
                            <td style="font-size: 10px;  width:200%;"><?php  $httpHost = explode('.',$_SERVER['HTTP_HOST']);
							
                            //session_start();
                            //$dominio = $dbgestion->getEmpresaUrl();
                            //if($dominio=='casaluker'){
                                echo $value2['CODIGOEMPRESA'].'-'.utf8_decode($value2['MECANISMO']);
                            //}else{
                              //  echo  $value2['MECANISMO'];
                               // }
                             ?></td>
                            <td style="font-size: 10px;" align="center" ><?php echo $value2['CLASE'] ?></td>
                            <td style="font-size: 10px;  width:60%;" align="center"><?php echo $value2['TIPO'] ?></td>
                            <td style="font-size: 10px;" align="center" ><?php echo $value2['CATEGORIA'] ?></td>
                            <td style="font-size: 10px;" align="center" ><?php echo $value2['CLASIFICACION'] ?></td>
                            <td style="font-size: 9px; width:85%; text-align: center" ><span align="center" ><?php
								echo $value2['NOM_LUBRICANTE']; /*
								$httpHost = explode('.',$_SERVER['HTTP_HOST']);
								if($httpHost[0]=='smurfit'){
									$nombrelubricante=explode('-',$value2['NOM_LUBRICANTE']);
									echo trim($nombrelubricante[0].'<br>'.$nombrelubricante[1]);
								}else{
									echo $value2['NOM_LUBRICANTE'];
								}*/
							?></span></td>
                            <td style="font-size: 10px; width:70%;" align="center" ><?php echo $value2['MARCA'] ?></td>
                            <td style="font-size: 10px; width:20%;" align="center" ><a href="http://<?php echo $_SERVER['HTTP_HOST'].'/'.$value2['archivo'] ?>"><?php echo $value2['codigo_procedimiento'] ?></a></td>
                            <td style="font-size: 10px;  width:5%;" align="center" ><?php echo $value2['ejecutar_en_parada'] ?></td>
                            <td style="font-size: 8px; width:60%;" align="center" ><?php echo $value2['TAREAALTORIESGO'] ?></td>
                            <td style="font-size: 10px; width:60%;" align="center" ><?php echo $value2['METODO'] ?></td>
                            <td style="font-size: 10px; width:60%;" align="center" ><?php echo $value2['TAREAS'] ?></td>
                            <td style="font-size: 10px;" align="center"><?php echo $value2['PUNTOS'] ?></td>
                            <td style="font-size: 10px;" align="center"><?php echo $value2['FRECUENCIAS']." ".$value2['abreviaturaf']?></td>
                            <td style="font-size: 10px;" align="center" ><?php echo $value2['cantidad'] ?></td>
                            <td style="font-size: 10px;" align="center" ><?php echo $value2['abreviatura'] ?></td>
                            
                            <td style="font-size: 10px;" align="center"> 
                            <?php if($value2['RUTA']!='' || $value2['RUTA']!=null){ 
                                        $rotulo=$value2['RUTA'].$value2['ROTULO'];
                                      //  if (file_exists($rotulo)) {
                                ?>
                            <img src="<?php echo $rotulo?>" width="50" height="50" align="center" />
                             <?php // } 
                                        }?>                            </td>
                        </tr>
                <?php
                 }
           $componente2 = $value2['id_componentes'];
       
      
           if($j==6 or $contador==$mecanismos){
                 $j=0;
                 $validar=true;
           ?>
        </table>
           </div>
     <?php  } 
      }
     $arrimagenes = $dbgestion->generarreporte_imagen($value['id_equipos']); 
    // $arrimagenes = array();
  
     if($arrimagenes[0]['RUTA']!=null){
        foreach ($arrimagenes as $value4) {
            $imagen=$value4['RUTA'].$value4['IMAGEN'];
           
     ?>     
    
        <?php 
        $httpHost = explode('.',$_SERVER['HTTP_HOST']);
             if($httpHost[1]=='ilsaslubrimaq'){
        ?>
        <table>
         <tr>
                <td  style="width: 100%; border: none;align="center">&nbsp; &nbsp; &nbsp; &nbsp;
                <img src="<?php echo $logo1;?>" width="150" height="80">
                    <span class="Estilo46">&nbsp; &nbsp; &nbsp; &nbsp;&nbsp; 
                    &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; 
                    &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp;&nbsp; 
                    &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;
                    &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; 
                    &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; 
                    &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp;&nbsp; 
                    &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;
                    &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; 
                    &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; 
                    &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp;&nbsp; 
                    &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;
                    </span>
                    <img src="<?php echo $logo2;?>" width="80" height="80" />                     
                </td>
            </tr>
        </table>
        <?php }else{ ?>
        <div class="hoja-carta">
        <br>
        <br><br>
        <br><br>
        <?php } ?>
        <H1 align="center">
            <span align="center"><img src="<?php echo $imagen?>"  width="600" height="500"  align="center" /></span>
        </H1>
        <br>
        <br><br>
        <br></div>
        </div>

<?php }}
}} ?>