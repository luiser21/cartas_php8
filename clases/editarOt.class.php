<?php
/**
 * mecanismos
 * 
 * @package carLub
 * @author Javier Ardila
 * Clase dependiente de crearHtml.class.php
 * @copyright 2017
 * @version 0.1
 * @access public
 */
class editarOt extends crearHtml{
    
    public $_titulo = 'EDITAR OT';
    public $_subTitulo = 'Ver detalle y editar una ot';
    public $_datos = '';
    public $Table = 'mecanismos'; 
    public $PrimaryKey = 'id_mecanismos';
    
    
    
   /**
    * mecanismos::Contenido()
    * Crea primer formulario de interfaz visual para el usuario.
    * 
    * @return Html con contenido de formulario
    */
   function Contenido(){
    
     $sql = "SELECT id_ot as codigo, observacion_inicial descripcion ,
CONCAT( `id_ot` ,' - ', `fecha_inicial`,' / ', `fecha_final`, ' - ', `observacion_inicial`) as descripcion
FROM ot WHERE estado = 0 ORDER BY  id_ot DESC";
     $arrOts = $this->Consulta($sql);
     
	$sql = "SELECT rutas_dependencia  FROM parametros p
			INNER JOIN usuarios_parametros u ON u.id_parametro=p.id_parametro
			WHERE u.id_usuario=".$_SESSION['id_usuario']." and p.activo=1";
    $arrParametros = $this->Consulta($sql);  
  
	$_SESSION['rutas_dependencia'] =$arrParametros[0]['rutas_dependencia'];
  
   $html =  '
        <section class="main-content-wrapper">
            <!-- <div class="pageheader">
                <h1>'.$this->_titulo.'</h1>
                <p class="description">'.$this->_subTitulo.'</p>
                <div class="breadcrumb-wrapper hidden-xs">
                    <span class="label">Estas Aqu&iacute;:</span>
                    <ol class="breadcrumb">
                        <li class="active">Seleccione la programaci�n que desea ver </li>
                    </ol>
                </div>
            </div> !-->
            
<div class="col-md-16">
                        <div class="panel panel-default panelCrear">
                            <div class="panel-heading">
                                <h3 class="panel-title">VER OT</h3>
                                <div class="actions pull-right">
                                    <i class="fa fa-expand"></i>
                                    <i class="fa fa-chevron-down"></i>
                                    <i class="fa fa-times"></i>
                                </div>
                            </div>
                            <div class="panel-body">
                                <form id="formCrear" role="form" action="verOtCsv.php">
                                    <div class="form-group">
                                        <label for="nombre">Ots Generadas:</label>
                                        ';

                                        $selectHtml = $this->crearSelect('id_ot','id_ot',$arrOts,false,false,false,'class="form-control"');
                                        if(isset($_GET['id_ot']) && !empty($_GET['id_ot'])){
                                            $selectHtml = str_replace('value="'.$_GET['id_ot'].'"', 'value="'.$_GET['id_ot'].'" selected', $selectHtml);
                                        }
                                        $html .= $selectHtml;

                                        $html .= $this->create_input('hidden',$this->PrimaryKey,$this->PrimaryKey,false,'0').
                                        $this->create_input('hidden','id_usuario','id_usuario',false,$_SESSION['id_usuario']).
                                        '
                                        
                                    </div>
                                    
                                    <button type="button" id="verDetalleOt" class="btn btn-primary">Ver detalle programaci&oacute;n</button>
                                    <button type="button" id="descargarDetalleOt" class="btn btn-primary">Descargar detalle programaci&oacute;n</button>
									<button type="button" id="verDetalleOtQR" class="btn btn-primary">Ver detalle programaci&oacute;n QR</button>
                                     
                                    <div class="form-group" style="display:inline-block; margin-left:10px;">
                                        <label class="radio-inline" style="margin-right:8px;">
                                            <input type="radio" name="filtro_ot" value="todo" '.((isset($_GET['filtro_ot']) && $_GET['filtro_ot'] == 'todo') || !isset($_GET['filtro_ot']) ? 'checked' : '').'> Todo
                                        </label>
                                        <label class="radio-inline">
                                            <input type="radio" name="filtro_ot" value="pendiente" '.(isset($_GET['filtro_ot']) && $_GET['filtro_ot'] == 'pendiente' ? 'checked' : '').'> Pendiente
                                        </label>
                                    </div>
                                     
                                     ';
                                    									
									//$_GET['mecanismo']=7184;
									if (isset($_GET['mecanismo']) && !empty($_GET['mecanismo'])) {
										$idMecanismo = $_GET['mecanismo'];
										$id_ot = $_GET['id_ot'];
                                        $filtro = $_GET['filtro_ot'];

										 $arrDetalleOts = $this->traerDetalleOt($idMecanismo,$filtro,$id_ot);
										// Hacer algo con el valor del idmecanismo, como ejecutar una funci�n
										$html.=' <div class="panel" id="Resultado" style="display:block">
											<style>@keyframes spin{0%{transform:rotate(0deg)}100%{transform:rotate(360deg)}}</style>
											<div id="loadingSpinner" style="text-align:center; padding:50px;">
												<div style="border:4px solid #f3f3f3;border-top:4px solid #3498db;border-radius:50%;width:50px;height:50px;animation:spin 1s linear infinite;margin:0 auto;"></div>
												<p style="margin-top:15px; font-size:16px;"><strong>Cargando datos...</strong></p>
											</div>
											<div id="contenidoTabla" style="display:none;">
											<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
											<script src="https://cdn.datatables.net/1.10.25/js/jquery.dataTables.min.js"></script>
											<script>
												$(document).ready(function() {
												   $("#tablaDetalle").dataTable();
												   $("#loadingSpinner").hide();
												   $("#contenidoTabla").fadeIn(500);
												});
											</script>	

											<section id="main-content" class="animated fadeInUp">
												<div class="row">
													<div class="col-md-12">
														<div class="panel panel-default">
															<div class="panel-body">
															<div class="table-responsive">
															<form name="formCrear">
																<table id="tablaDetalle" class="table table-striped table-bordered" cellspacing="0" width="100%">
																	<thead>
																		<tr>
																			<th>Fecha</th>
																			<th>Planta</th>
																			<th>Secci&oacute;n</th>
																			<th>Equipo</th>
																			<th>Cod Equipo</th>
																			<th>Componente</th>
																			<th>Mecanismo</th>																		   
																			<th>Metodo</th>
																			<th>Frecuencia</th>
																			<th>Tarea</th>
																			<th>Ptos</th>
																			<th>Lubricante</th>
																			<th>Cant</th>
																			<th>Und</th>
																			<th>Minutos</th>
																			<th>En Parada</th>
																			<th>Alto Riesgo</th>
																			<th>Procedimiento</th>
																			<th>Gestion</th>
																			<th>Cant Real</th>
																			<th>Min Real</th>
																			<th>Fecha Real</th>
																			<th>Observ Ejec</th>
																			<th>Editar</th>
																			<th>No Ejec</th>
																		</tr>
																	</thead>
																	<tbody>';
																	$i=0;
																	$k=0;
																	foreach($arrDetalleOts as $Detalle){
																		$html .=  '<tr>
																			<td align="center">'.mb_convert_encoding($Detalle['fecha_prog'], 'UTF-8', 'ISO-8859-1').'</td>
																			<td align="center">'.mb_convert_encoding($Detalle['planta'], 'UTF-8', 'ISO-8859-1').'</td>
																			<td align="center">'.mb_convert_encoding($Detalle['seccion'], 'UTF-8', 'ISO-8859-1').'</td>
																			<td align="center">'.mb_convert_encoding($Detalle['equipo'], 'UTF-8', 'ISO-8859-1').'</td>
																			<td align="center">'.mb_convert_encoding($Detalle['eq_codigo_empresa'], 'UTF-8', 'ISO-8859-1').'</td>
																			<td align="center">'.mb_convert_encoding($Detalle['componente'], 'UTF-8', 'ISO-8859-1').'</td>
																			<td align="center">'.mb_convert_encoding($Detalle['mecanismo'], 'UTF-8', 'ISO-8859-1').'</td>
																			<td align="center">'.mb_convert_encoding($Detalle['metodo'], 'UTF-8', 'ISO-8859-1').'</td>
																			<td align="center">'.mb_convert_encoding($Detalle['frecuencia'], 'UTF-8', 'ISO-8859-1').'</td>
																			<td align="center">'.mb_convert_encoding($Detalle['tareas'], 'UTF-8', 'ISO-8859-1').'</td>
																			<td align="center">'.mb_convert_encoding($Detalle['puntos'], 'UTF-8', 'ISO-8859-1').'</td>
																			<td align="center">'.mb_convert_encoding($Detalle['lubricante'], 'UTF-8', 'ISO-8859-1').'</td>
																			<td align="center">'.mb_convert_encoding($Detalle['cantidad'], 'UTF-8', 'ISO-8859-1').'</td>
																			<td align="center">'.mb_convert_encoding($Detalle['unidad'], 'UTF-8', 'ISO-8859-1').'</td>
																			<td align="center">'.mb_convert_encoding($Detalle['cantidad'], 'UTF-8', 'ISO-8859-1').'</td>
																			<td align="center">'.mb_convert_encoding($Detalle['ejecutar_en_parada'], 'UTF-8', 'ISO-8859-1').'</td>
																			<td align="center">'.mb_convert_encoding($Detalle['tareaaltoriesgo'], 'UTF-8', 'ISO-8859-1').'</td>
																			<td align="center"><a href='.mb_convert_encoding($Detalle['archivo']).' download>'.mb_convert_encoding($Detalle['procedimiento'], 'UTF-8', 'ISO-8859-1').'</a></td>
																			<td align="center">'.mb_convert_encoding($Detalle['editado'], 'UTF-8', 'ISO-8859-1').'</td>	
																		   <td align="center">'.$this->create_input('text','cantidad_real','cantidad_real',false,$Detalle['cantidad_real'],$i,false,'maxlength="4" size="4" disabled="1"').'</td>
																			<td align="center">'.$this->create_input('text','minutos_real','minutos_real',false,$Detalle['minutos_ejec_real'],$i,false,'maxlength="4" size="4" disabled="1"').'</td>
																		   <td align="center">'.$this->create_input('date','fecha_'.$Detalle['id_detalle'],'fecha_'.$Detalle['id_detalle'],"YYYY/MM/DD",$Detalle['fecha_real'],$i,false,'maxlength="10" size="10" disabled="1"').'</td> 
																			<td align="center">'.$this->create_input('textarea','observaciones_r','observaciones_r',false,$Detalle['observaciones_ejec'],$i,false,' disabled="1"').'</td>';
																			if($Detalle['editado']==0 && $_SESSION['rutas_dependencia']==1 ){
																				if($k==1){
																					$html .=  '<td align="center"><input type="checkbox" name="chk" value="" onclick="habilitarCampo('.$i.')" disabled="1" > </td>';
																				}else{
																					$k=1;
																					$html .=  '<td align="center"><input type="checkbox" name="chk" value="" onclick="habilitarCampo('.$i.')" > </td>';											
																				}
																			}elseif($Detalle['editado']==1 && $_SESSION['rutas_dependencia']==1){
																				$html .=  '<td align="center"><input type="checkbox" name="chk" value="" onclick="habilitarCampo('.$i.')" > </td>';
																			}elseif($_SESSION['rutas_dependencia']==0){
																				$html .=  '<td align="center"><input type="checkbox" name="chk" value="" onclick="habilitarCampo('.$i.')" > </td>';
																			}
																			$checkedEjec = ($Detalle['ejecutado'] == 2) ? 'checked' : '';
																			$html .=  '<td align="center"><input type="checkbox" name="ejec" value="'.$Detalle['id_detalle'].'" onclick="habilitarCampo_noejecutado('.$i.')" '.$checkedEjec.' >';
																			// Si ejecutado=2, agregar hidden para rastrear que estaba marcado
																			if($Detalle['ejecutado'] == 2) {
																				$html .= '<input type="hidden" name="ejec_previo[]" value="'.$Detalle['id_detalle'].'">';
																			}
																			$html .= '
																																'.$this->create_input('hidden','id_detalle','id_detalle',false,$Detalle['id_detalle'],$i,false,' disabled="1"').'
																								'.$this->create_input('hidden','id_mec_met','id_mec_met',false,$Detalle['id_mec_met'],$i,false,'').'
																			</td>
																												 
													</tr>';
																		$i++;
																	}
																		
																		
								$html .='                           </tbody>
																</table>
																<button type="button" class="btn btn-primary" onclick="fn_guardaEdicion();">Guardar Cambios</button>
																<div id="preGuarda"><button type="button" class="btn btn-primary" onclick="pre_cierreOt();">Cerrar OT</button></div>
																<div id="divObservacionesFinal" style="display:none">
																	<div class="form-group">
																		<label for="nombre">Observaciones Finales:
																		
																		'.$this->create_input('hidden','idOt','idOt',false,$arrDetalleOts[0]['id_ot']).'</label>
																		'.
																		$this->create_input('textarea','observaciones_final','observaciones_final')
																		.

																		'
																		
																	</div>
																  <button type="button" class="btn btn-primary" onclick="fn_guardaOt();">Cerrar OT</button>
																</div>
																<div class="panel" id="ResultadoEdicion" style="display:none">RESULTADO</div>
																</form>
																</div>
										   </div>
														</div>
													</div>
												</div>
											</section>
										</section>
										</div>
										</div> ';
									}else{
										$html.=' <div class="panel" id="Resultado" style="display:none">RESULTADO</div> ';
									}
								$html.=  '	
                                </form>
                            </div>
                        </div>
                    </div> 
                    
                        </div>
                    </div>
                </div>

        </section>  ';

        return $html;             
        
    }

    public function traerDetalleOt($mecanismo=0,$filtro='todo',$id_ot=0,$filtrarPorFecha=false){
       
        if (!is_array($this->_datos)) $this->_datos = array();
        $this->_datos['id_ot'] = $id_ot; 

      
      $sql = "SELECT 
    otd.id_ot,
    otd.id_detalle,
    mec.id_mec_met,
    pl.descripcion planta,
    sec.descripcion seccion,
	eq.descripcion equipo,
    eq.codigo_empresa eq_codigo_empresa,
    com.descripcion componente,
	meca.descripcion mecanismo,
    meca.codigoempresa as mc_codigoempresa,
    me.descripcion metodo,
    fre.descripcion frecuencia,
	otd.puntos,
	me.descripcion metodo,
	tar.descripcion tareas,
	lub.descripcion lubricante,
	otd.cantidad,
	pro.descripcion procedimiento,
	pro.archivo,
    uni.abreviatura unidad,
    mec.ejecutar_en_parada,
    tarr.descripcion tareaaltoriesgo,
    otd.fecha_prog,
    otd.fecha_real,
    otd.cantidad_real,
    otd.minutos_ejec_real,
    otd.observaciones_ejec,
    otd.ejecutado,
	CASE otd.ejecutado
      WHEN 1 THEN 'EJECUTADO'
      WHEN 2 THEN 'NO EJECUTADO'
      WHEN 0 THEN 'PENDIENTE'
   END AS editado
FROM
 ot_detalle otd 
INNER JOIN mec_met mec on mec.id_mecanismos = otd.id_mecanismos and mec.id_metodos = otd.id_metodos and mec.id_tareas = otd.id_tareas 
INNER JOIN unidades uni on uni.id_unidades = otd.codunidad_cant  
INNER JOIN mecanismos meca ON mec.id_mecanismos = meca.id_mecanismos
INNER JOIN componentes com ON meca.id_componente = com.id_componentes
INNER JOIN equipos eq ON com.id_equipos = eq.id_equipos
INNER JOIN secciones sec ON eq.id_secciones = sec.id_secciones
INNER JOIN plantas pl ON sec.id_planta = pl.id_planta
INNER JOIN metodos me ON mec.id_metodos = me.id_metodos
INNER JOIN tareas tar ON tar.id_tareas = mec.id_tareas
INNER JOIN lubricantes lub ON lub.id_lubricantes = otd.id_lubricante
INNER JOIN frecuencias fre ON otd.id_frecuencias = fre.id_frecuencias
LEFT JOIN ot ON ot.id_ot = otd.id_ot
LEFT JOIN tareas_alto_riesgo tarr ON tarr.id_tareas_alto_riesgo=mec.id_tareas_alto_riesgo
LEFT JOIN procedimientos pro ON pro.id_procedimiento=mec.id_procedimiento
WHERE 1=1 ";

 // Normalizar y detectar prefijo (M/S/E/C-) en $mecanismo
        $prefix = '';
        $idVal = 0;
        if (is_string($mecanismo) && preg_match('/^([MSECmsec])[-_]?(\d+)$/', trim($mecanismo), $m)) {
            $prefix = strtoupper($m[1]);
            $idVal = intval($m[2]);
        } else {
            // si viene numérico o string numérico
            $idVal = intval($mecanismo);
        }

        // Construir condiciones según prefijo / id
        $conds = array();

        // si viene id_ot (prioritario) o no
        if($idVal == 0){
            // no id de mecanismo prefijado; usar id_ot si existe
            if($this->_datos['id_ot'] > 0){
                $conds[] = "otd.id_ot = '".intval($this->_datos['id_ot'])."'";
            }
        } else {
            // si hay prefijo, filtrar por la tabla correspondiente
            switch($prefix){
                case 'S': // secciones
                    $conds[] = "sec.id_secciones = '".intval($idVal)."'";
                    break;
                case 'E': // equipos
                    $conds[] = "eq.id_equipos = '".intval($idVal)."'";
                    break;
                case 'C': // componentes
                    $conds[] = "com.id_componentes = '".intval($idVal)."'";
                    break;
                case 'M':
                default:
                    // si no hay prefijo o M, usar mecanismo id
                    $conds[] = "meca.id_mecanismos = '".intval($idVal)."'";
                    break;
            }
        }

        // si no vino id ni mecanismo, y existe id_ot, añadirlo
        if($this->_datos['id_ot'] > 0){
            $conds[] = "otd.id_ot = '".intval($this->_datos['id_ot'])."'";
        }
        // filtrar por rango de fechas del OT (solo cuando se solicita explícitamente)
        if($filtrarPorFecha){
            $conds[] = "otd.fecha_prog BETWEEN ot.fecha_inicial AND ot.fecha_final";
        }

        // aplicar filtro radio: 'pendiente' => editado = 0
        if(strtolower($filtro) === 'pendiente'){
            $conds[] = "otd.ejecutado in (0,2)"; // pendiente o no ejecutado
        }

        if(count($conds)){
            $sql .= " AND " . implode(" AND ", $conds);
        }

$sql.= " ORDER BY pl.consecutivo, sec.consecutivo, eq.consecutivo, com.consecutivo, meca.consecutivo, me.id_metodos ASC
";

return $this->Consulta($sql);

    }
    
    public function verDetalleOt(){
      
        
        if (isset($_REQUEST['d']) && is_array($_REQUEST['d'])) {
            foreach ($_REQUEST['d'] as $item) {
                if (isset($item['name']) && $item['name'] === 'filtro_ot') {
                    $filtro = $item['value'];
                    break;
                }
            }
        }
        $id_ot = $_REQUEST['id_ot'];

        $arrDetalleOts = $this->traerDetalleOt(0,$filtro,$id_ot);       
//imprimir($arrDetalleOts);
        $html = '<section id="main-content" class="animated fadeInUp">
                <div class="row">
                    <div class="col-md-12">
                        <div class="panel panel-default">
                            <div class="panel-body">
                            <div class="table-responsive">
                            <form name="formCrear">
                                <table id="tablaDetalle" class="table table-striped table-bordered" cellspacing="0" width="100%">
                                    <thead>
                                        <tr>
                                            <th>Fecha</th>
                                            <th>Planta</th>
                                            <th>Secci&oacute;n</th>
                                            <th>Equipo</th>
                                            <th>Componente</th>
                                            <th>Mecanismo</th>
                                           
                                            <th>Metodo</th>
                                            <th>Frecuencia</th>
                                            <th>Tarea</th>
                                            <th>Ptos</th>
                                            <th>Lubricante</th>
                                            <th>Und</th>
                                            <th>En Parada</th>
											<th>Alto Riesgo</th>
											<th>Procedimiento</th>
											<th>Gestion</th>
                                            <th>Cant Real</th>
                                            <th>Min Real</th>
                                            <th>Fecha Real</th>
                                            <th>Observ Ejec</th>
                                            <th>Editar</th>
                                            <th>No Ejec</th>
                                        </tr>
                                    </thead>
                                    <tbody>';
                                    $i=0;
									$k=0;
                                    foreach($arrDetalleOts as $Detalle){
									
                                        $html .=  '<tr>
                                            <td align="center">'.mb_convert_encoding($Detalle['fecha_prog'], 'UTF-8', 'ISO-8859-1').'</td>
                                            <td align="center">'.mb_convert_encoding($Detalle['planta'], 'UTF-8', 'ISO-8859-1').'</td>
                                            <td align="center">'.mb_convert_encoding($Detalle['seccion'], 'UTF-8', 'ISO-8859-1').'</td>
                                            <td align="center">'.mb_convert_encoding($Detalle['equipo'], 'UTF-8', 'ISO-8859-1').'</td>
                                            <td align="center">'.mb_convert_encoding($Detalle['componente'], 'UTF-8', 'ISO-8859-1').'</td>
                                            <td align="center">'.mb_convert_encoding($Detalle['mecanismo'], 'UTF-8', 'ISO-8859-1').'</td>
                                            <td align="center">'.mb_convert_encoding($Detalle['metodo'], 'UTF-8', 'ISO-8859-1').'</td>
                                            <td align="center">'.mb_convert_encoding($Detalle['frecuencia'], 'UTF-8', 'ISO-8859-1').'</td>
                                            <td align="center">'.mb_convert_encoding($Detalle['tareas'], 'UTF-8', 'ISO-8859-1').'</td>
                                            <td align="center">'.mb_convert_encoding($Detalle['puntos'], 'UTF-8', 'ISO-8859-1').'</td>
                                            <td align="center">'.mb_convert_encoding($Detalle['lubricante'], 'UTF-8', 'ISO-8859-1').'</td>
                                            <td align="center">'.mb_convert_encoding($Detalle['unidad'], 'UTF-8', 'ISO-8859-1').'</td>
                                            <td align="center">'.mb_convert_encoding($Detalle['ejecutar_en_parada'], 'UTF-8', 'ISO-8859-1').'</td>
											<td align="center">'.mb_convert_encoding($Detalle['tareaaltoriesgo'], 'UTF-8', 'ISO-8859-1').'</td>
											<td align="center"><a href='.mb_convert_encoding($Detalle['archivo']).' download>'.mb_convert_encoding($Detalle['procedimiento'], 'UTF-8', 'ISO-8859-1').'</a></td>
											<td align="center">'.mb_convert_encoding($Detalle['editado'], 'UTF-8', 'ISO-8859-1').'</td>	
											<td align="center">'.$this->create_input('text','cantidad_real','cantidad_real',false,$Detalle['cantidad_real'],$i,false,'maxlength="4" size="4" disabled="1"').'</td>
                                            <td align="center">'.$this->create_input('text','minutos_real','minutos_real',false,$Detalle['minutos_ejec_real'],$i,false,'maxlength="4" size="4" disabled="1"').'</td>
                                           <td align="center">'.$this->create_input('date','fecha_'.$Detalle['id_detalle'],'fecha_'.$Detalle['id_detalle'],"YYYY/MM/DD",$Detalle['fecha_real'],$i,false,'maxlength="10" size="10" disabled="1"').'</td> 
                                            <td align="center">'.$this->create_input('textarea','observaciones_r','observaciones_r',false,$Detalle['observaciones_ejec'],$i,false,' disabled="1"').'</td>';
                                            if($Detalle['editado']==0 && $_SESSION['rutas_dependencia']==1 ){
												if($k==1){
													$html .=  '<td align="center"><input type="checkbox" name="chk" value="" onclick="habilitarCampo('.$i.')" disabled="1" > </td>';
												}else{
													$k=1;
													$html .=  '<td align="center"><input type="checkbox" name="chk" value="" onclick="habilitarCampo('.$i.')" > </td>';											
												}
											}elseif($Detalle['editado']==1 && $_SESSION['rutas_dependencia']==1){
												$html .=  '<td align="center"><input type="checkbox" name="chk" value="" onclick="habilitarCampo('.$i.')" > </td>';
											}elseif($_SESSION['rutas_dependencia']==0){
												$html .=  '<td align="center"><input type="checkbox" name="chk" value="" onclick="habilitarCampo('.$i.')" > </td>';
											}
											$checkedEjec = ($Detalle['ejecutado'] == 2) ? 'checked' : '';
											$html .=  '<td align="center"><input type="checkbox" name="ejec" value="'.$Detalle['id_detalle'].'" onclick="habilitarCampo_noejecutado('.$i.')" '.$checkedEjec.' >';
											// Si ejecutado=2, agregar hidden para rastrear que estaba marcado
											if($Detalle['ejecutado'] == 2) {
												$html .= '<input type="hidden" name="ejec_previo[]" value="'.$Detalle['id_detalle'].'">';
											}
											$html .= '
                                                                '.$this->create_input('hidden','id_detalle','id_detalle',false,$Detalle['id_detalle'],$i,false,' disabled="1"').'
                                                                '.$this->create_input('hidden','id_mec_met','id_mec_met',false,$Detalle['id_mec_met'],$i,false,'').'
                                            </td>
                                                                                 
 					</tr>';
                                        $i++;
                                    }
                                        
                                        
$html .='                           </tbody>
                                </table>
                                <button type="button" class="btn btn-primary" onclick="fn_guardaEdicion();">Guardar Cambios</button>
                                <div id="preGuarda"><button type="button" class="btn btn-primary" onclick="pre_cierreOt();">Cerrar OT</button></div>
                                <div id="divObservacionesFinal" style="display:none">
                                    <div class="form-group">
                                        <label for="nombre">Observaciones Finales:
                                        
                                        '.$this->create_input('hidden','idOt','idOt',false,$arrDetalleOts[0]['id_ot']).'</label>
                                        '.
                                        $this->create_input('textarea','observaciones_final','observaciones_final')
                                        .

                                        '
                                        
                                    </div>
                                  <button type="button" class="btn btn-primary" onclick="fn_guardaOt();">Cerrar OT</button>
                                </div>
                                <div class="panel" id="ResultadoEdicion" style="display:none">RESULTADO</div>
                                </form>
                                </div>
           </div>
                        </div>
                    </div>
                </div>
            </section>
        </section>';
                
                echo $html;
        
    }
    
    /**
     * editarOt::guardarDatos()
     * 
     * @return void
     */
    function guardarDatos(){
        $this->guardaOtDetalle();
    }
    
    
    /**
     * editarOt::actualizaEjecutados()
     * Actualiza ejecutado 1 de todos los detalles excetuando los que tengan check "No ejecutado"
     * $this->_datos['ejec']  = arreglo que trae los NO ejecutados 
     * @return void
     */
    function actualizaEjecutados(){        
        $idD = ( isset( $this->_datos['ejec'] ) && !empty( $this->_datos['ejec'] ) ) ? $this->_datos['ejec'] : '';
        $idD = $this->keyToVal( $idD );
        $idOt= $this->_datos['idot'];
        $and = '';
        
        if( !empty($idD) && is_array($idD) ){
            $and = " AND id_detalle NOT IN(".implode(',',$idD).") ";
        }elseif( isset( $this->_datos['ejec'] ) )
            $and = " AND id_detalle != '".$idD."'";
            
    //    $sql = "UPDATE `ot_detalle` SET ejecutado = '1' where id_ot = '".$idOt."' $and ";
    //    $this->QuerySql($sql);
    }
    
    /**
     * editarOt::guardaOtDetalle()
     * Metodo se llama desde el boton guardar Cambios, actualiza ot_detalle unicamente con los campos modificados 
     * Actualiza Ejecutado en 1
     * @return void
     */
    function guardaOtDetalle(){
			
       // if(!isset( $this->_datos['id_detalle'] ) or !isset( $this->_datos['ejec'] )  ){
         //   $_respuesta = array( 'Codigo' => 1, "Mensaje" => 'No se encontro ningun registro modificado para editar' );
            
        //}else{
			foreach ($this->_datos as $key => $value) {
				if (strpos($key, "fecha_") !== false) {
					 $parts = explode("_", $key);
					if ($parts[0] === "fecha") {
						$id = $parts[1];
						$sql = "UPDATE `ot_detalle` SET `fecha_real`='".$value."'
								WHERE id_detalle =  '".$id."'
								";
						$this->QuerySql($sql);
					//	echo "ID: $id, Valor: $value" . PHP_EOL;
					}
					//echo "Clave: $key, Valor: $value" . PHP_EOL;
				}
			}
			//imprimir($this->_datos);EXIT;
            $id_detalle = $this->keyToVal($this->_datos['id_detalle']);
			$ejecutado = $this->keyToVal($this->_datos['ejec']);
            $cantidad_real = $this->keyToVal($this->_datos['cantidad_real']);
            $minutos_real = $this->keyToVal($this->_datos['minutos_real']);
            $fecha_r = $this->keyToVal($this->_datos['fecha_r']);
            $observaciones_r = $this->keyToVal($this->_datos['observaciones_r']);
			//imprimir($this->keyToVal);
			//imprimir($ejecutado);exit;
            if( is_array( $id_detalle ) ){
                $i = 0;
                foreach( $id_detalle as $v ){					
				
						$sql = "UPDATE `ot_detalle` SET `cantidad_real`='".$cantidad_real[$i]."', `minutos_ejec_real`='".$minutos_real[$i]."',`ejecutado`=1,editado=1,`observaciones_ejec`= '".$observaciones_r[$i]."'
								WHERE id_detalle =  '".$v."'
								";
						$this->QuerySql($sql);
						$_respuesta = array('Codigo' => 99, "Mensaje" => 'Se han modificado con exito los registros');
						$i++;
				
                    
                }     
            }else{
                $sql = "UPDATE `ot_detalle` SET `cantidad_real`='".$this->_datos['cantidad_real']."',`minutos_ejec_real`='".$this->_datos['minutos_real']."',`ejecutado`=1,editado=1,`observaciones_ejec`= '".$this->_datos['observaciones_r']."'
                        WHERE id_detalle =  '".$this->_datos['id_detalle']."'";
                $this->QuerySql($sql);
                $_respuesta = array('Codigo' => 99, "Mensaje" => 'El registro se modifico con exito');
            }
			
			 if( is_array( $ejecutado ) ){
                $i = 0;
                foreach( $ejecutado as $v ){

						$sql = "UPDATE `ot_detalle` SET `cantidad_real`='0', `minutos_ejec_real`='0', `fecha_real`='',`ejecutado`=2,`observaciones_ejec`=''
								WHERE id_detalle =  '".$v."'
								";
						$this->QuerySql($sql);
						$_respuesta = array('Codigo' => 99, "Mensaje" => 'Se han modificado con exito los registros');
						$i++;


                }
            }else if( isset($this->_datos['ejec']) && !empty($this->_datos['ejec']) ){
                $sql = "UPDATE `ot_detalle` SET `cantidad_real`='0',`minutos_ejec_real`='0',`fecha_real`='',`ejecutado`=2,`observaciones_ejec`=''
                        WHERE id_detalle =  '".$this->_datos['ejec']."'";
                $this->QuerySql($sql);
                $_respuesta = array('Codigo' => 99, "Mensaje" => 'El registro se modifico con exito');
            }

			// Procesar los checkboxes desmarcados (estaban en ejecutado=2 pero ahora no)
			$id_ot = isset($this->_datos['idot']) ? $this->_datos['idot'] : '';
			if(!empty($id_ot)) {
				$ejec_actual = is_array($ejecutado) ? $ejecutado : (isset($this->_datos['ejec']) && !empty($this->_datos['ejec']) ? array($this->_datos['ejec']) : array());

				// Actualizar a ejecutado=0 los que tienen ejecutado=2 pero no están marcados
				if(!empty($ejec_actual)) {
					$ids_marcados = implode(',', $ejec_actual);
					$sql = "UPDATE `ot_detalle` SET `ejecutado`=0 WHERE id_ot = '".$id_ot."' AND ejecutado = 2 AND id_detalle NOT IN (".$ids_marcados.")";
				} else {
					// Si no hay ninguno marcado, actualizar todos los que tienen ejecutado=2
					$sql = "UPDATE `ot_detalle` SET `ejecutado`=0 WHERE id_ot = '".$id_ot."' AND ejecutado = 2";
				}
				$this->QuerySql($sql);
				$_respuesta = array('Codigo' => 99, "Mensaje" => 'Se han modificado con exito los registros');
			}

        //}
        print_r(json_encode($_respuesta));
    }
    
    
    
    public function cerrarOt(){        
        
     //   $this->actualizaEjecutados();
        /**
         * Actualiza los MecMet Con el cierre de OT.
         * 
        */
        
        
        $idD = ( isset( $this->_datos['ejec'] ) && !empty( $this->_datos['ejec'] ) ) ? $this->_datos['ejec'] : '';
        $idD = $this->keyToVal( $idD );
        $idOt= $this->_datos['idot'];
        $and = '';        
/**        
*        if( !empty($idD) && is_array($idD) ){
*            $and = " AND OTD.id_detalle NOT IN(".implode(',',$idD).") ";
*        }elseif( isset( $this->_datos['ejec'] ) )
*            $and = " AND OTD.id_detalle != '".$idD."'";        
*/        
	$and = " AND OTD.ejecutado = '1'";

        
        $mec_met = $this->keyToVal($this->_datos['id_mec_met']);
        if( is_array( $mec_met ) ){
            $i = 0;
            foreach( $mec_met as $v ){
                $sql = " 
                UPDATE `mec_met` MM
                INNER JOIN ot_detalle OTD ON MM.id_mecanismos = OTD.id_mecanismos and MM.id_metodos = OTD.id_metodos
                INNER JOIN frecuencias fr ON fr.id_frecuencias = MM.id_frecuencias                 
                SET ultima_fecha_ejec = OTD.fecha_real, `proxima_fecha_ejec` = ADDDATE(OTD.fecha_real, INTERVAL fr.dias_horas DAY)
                WHERE OTD.id_ot = '".$idOt."' $and ";
                $this->QuerySql($sql);
                $_respuesta = array('Codigo' => 99, "Mensaje" => 'Se han modificado con exito los registros');
                $i++;
            }     
            }else{
                $sql = "UPDATE `mec_met` MM
                INNER JOIN ot_detalle OTD ON MM.id_mecanismos = OTD.id_mecanismos and MM.id_metodos = OTD.id_metodos
                INNER JOIN frecuencias fr ON fr.id_frecuencias = MM.id_frecuencias                 
                SET ultima_fecha_ejec = OTD.fecha_real, `proxima_fecha_ejec` = ADDDATE(OTD.fecha_real, INTERVAL fr.dias_horas DAY)
                WHERE OTD.id_ot = '".$idOt."' AND `id_mec_met` = '".$this->_datos['id_mec_met']."' $and ";
                $this->QuerySql($sql);
                $_respuesta = array('Codigo' => 99, "Mensaje" => 'El registro se modifico con exito');
            } 
        /**
         * Realiza el cierre de OT.
         * 
        */            
        $sql = "UPDATE `ot` SET `fecha_cierre`=SYSDATE(),`observacion_final`='".$this->_datos['observaciones_final']."',`id_usuario_final`='".$_SESSION['id_usuario']."',`fecha_registro_final`=SYSDATE(),`estado`=1 WHERE id_ot = '".$this->_datos['id_ot']."'";
        $_respuesta = array('Codigo' => 99, "Mensaje" => 'Ot cerrada con exito');
        $this->QuerySql($sql);
        //print_r(json_encode($_respuesta));
        
       
        
        /**
         * SELECT `id_mec_met` , `ultima_fecha_ejec`,`proxima_fecha_ejec` , ADDDATE(SYSDATE(), INTERVAL fr.dias_horas DAY) DIAS FROM `mec_met` MM 
INNER JOIN frecuencias fr  ON fr.id_frecuencias = MM.id_frecuencias
WHERE `id_mec_met` = 2048;
*/
    }    
    
    function fn_guardar(){
        $this->runActualizar();
    }
    
    /**
     * mecanismos::runEliminar()
     * Realiza eliminar Logico de la tabla parametrizada en los objetos globales 
     * @return void
     */
    function runEliminar(){
        $sql = 'UPDATE '.$this->Table .' SET activo = 0 WHERE '.$this->PrimaryKey.' = '.$this->_datos;
        $this->QuerySql($sql);
        //$_respuesta = array('Codigo' => 1, "Mensaje" => 'Se ha eliminado el item con &eacute;xito');
        echo 'Se ha eliminado el item con &eacute;xito';
    }
    
    function fn_editar(){
        
    }
    
    /**
     * mecanismos::getDatos()
     * Extrae todos los datos y los retorna como Json, creada para llenar formularios en el editar de cada interfaz 
     * @return void
     */
    function getDatos(){
        $res = $this->Consulta('SELECT * FROM '.$this->Table .' WHERE '.$this->PrimaryKey.' = '.$this->_datos);
        print_r( json_encode( $res[0] ) );
    }
    
    /**
     * mecanismos::_mostrar()
     * Muestra los datos armados atravez de 3 metodos $this->Cabecera(); $this->contenido(); $this->Pata();  
     * @return void
     */
    function _mostrar(){
        $html = $this->Cabecera();
        $html .= $this->contenido();
        $html .= $this->Pata();
        echo $html;
    }
    
    /**
     * mecanismos::tablaDatos()
     * Muestra listado de datos en las interfaces de usuario 
     * @return Tabla con contenido HTML (Lista de datos)
     */
    function tablaDatos(){}
}

?>
