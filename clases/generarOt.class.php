<?php
/**
 * clasificaciones
 * 
 * @package carLub
 * @author JAVIER ARDILA
 * @copyright 2017
 * @version $Id$
 * @access public
 */
class generarOt extends crearHtml{
    
    public $_titulo = 'GENERAR OT';
    public $_subTitulo = 'Agendar una visita';
    public $_datos = '';
    public $Table = 'ot_detalle';
    public $PrimaryKey = 'id_detalle';
    
    
    
   /**
    * generarOt::Contenido()
    * 
    * @return
    */
   function Contenido(){        
    
     $sql = "SELECT descripcion codigo, descripcion from unidades WHERE activo = 1 and descripcion in('Dias','Horas')";
     $arrUnidad = $this->Consulta($sql);   
    
     $sql = 'SELECT id_planta codigo, descripcion from plantas WHERE activo = 1';
     $arrPlantas = $this->Consulta($sql);    
	 
	 $sql = 'SELECT id_rutas codigo, descripcion from rutas WHERE activo = 1';
     $arrRutas = $this->Consulta($sql);    
	 
	      $ejecutatenparada=array( 0=> array( "codigo"=> "SI",
											"descripcion"=>"SI" ),
							1=> array( "codigo"=> "NO",
											"descripcion"=>"NO" ));
	 
        return '<section class="main-content-wrapper">
            <div class="pageheader">
                <h1>'.$this->_titulo.'</h1>
                <p class="description">'.$this->_subTitulo.'</p>
                <div class="breadcrumb-wrapper hidden-xs">
                    <span class="label">Estas Aquí:</span>
                    <ol class="breadcrumb">
                        <li class="active">Generar Ot</li>
                    </ol>
                </div>
            </div>
            
            <div class="col-md-8">
                        <div class="panel panel-default panelCrear">
                            <div class="panel-heading">
                                <h3 class="panel-title">Generar OT</h3>
                                <div class="actions pull-right">
                                    <i class="fa fa-expand"></i>
                                    <i class="fa fa-chevron-down"></i>
                                    <i class="fa fa-times"></i>
                                </div>
                            </div>
                            <div class="panel-body">
                                <form id="formCrear" role="form">
                                    
									 <div class="form-group">
                                        <label for="fecha_fin">Rutas:</label>
                                        '.$this->crearSelect('id_rutas','id_rutas',$arrRutas,false,false,false,'class="form-control"').'
                                        
                                    </div>
                                    <div class="form-group">
                                        <label for="nombre">Plantas:</label>
                                        '.
                                        
                                        $this->crearSelect('id_planta','id_planta',$arrPlantas,false,false,false,'class="form-control" onchange="traerCombo(this.value,\'combo_id_secciones\',\'comboSeccion\')"').
                                        $this->create_input('hidden',$this->PrimaryKey,$this->PrimaryKey,false,'0').
                                        $this->create_input('hidden','id_usuario','id_usuario',false,$_SESSION['id_usuario']).
                                        '
                                        
                                    </div>
                                                                          
                                    <div class="form-group">
                                        <label for="id_cursos">Seccion:</label>
                                        <span id="combo_id_secciones"> -- </span>
                                        
                                    </div>
                                    
                                     <div class="form-group">
                                        <label for="id_cursos">Equipo:</label>
                                        <span id="combo_id_equipo"> -- </span>
                                        
                                    </div>
                                    <div class="form-group">
                                        <label for="fecha_fin">Tipo Frecuencia:</label>
                                        '.$this->crearSelect('id_unidad','id_unidad',$arrUnidad,false,false,false,'class="form-control"').'
                                     
									</div>
									<div class="form-group">
										'.$this->create_input('checkbox','fechaven','fechaven',true,'1',true,'','checked="checked"').'									
                                        <label for="nombre">Fecha de Vencimiento</label>
                                    </div>	
									
									<div class="form-group">
										'.$this->create_input('checkbox','id_tareas_alto_riesgo','id_tareas_alto_riesgo',false,'1').'
                                        <label for="nombre">Tarea Alto Riesgo</label>
                                    </div>	
									<div class="form-group">
                                        <label for="ejecutar_en_parada">Ejecutar en Parada:</label>
                                        <div class="col-sm-10">
                                            '.$this->crearSelect('ejecutar_en_parada','ejecutar_en_parada',$ejecutatenparada,false,'','','class="form-control noSellado"').'
                                        </div>
                                    </div>   
                                    <br/>
                                    <div class="form-group">
                                        <label for="fecha_ini">Fecha Inicio:</label>
                                        <div class="calendar-block"></div>
                                        '.$this->create_input('date','fecha_ini','fecha_ini','AAAA-MM-DD',false,'form-control').'
                                        
                                    </div>
                                    
                                    <div class="form-group">
                                        <label for="id_cursos">Fecha Fin:</label>
                                        '.$this->create_input('date','fecha_fin','fecha_fin','AAAA-MM-DD',false,'form-control').'
                                        
                                    </div>
                                    
                                    <div class="form-group">
                                        <label for="descripcion">Observaciones:</label>
                                        <textarea rows="4" class="form-control"  cols="50" id="observaciones" name="observaciones"></textarea>
                                    </div>                                        
                                                
                                    <button type="button" id="buscarMecanismo" class="btn btn-primary">Buscar mecanismos</button>
                                    <div class="panel" id="Resultado" style="display:none">RESULTADO</div>
                                </form>
                            </div>
                        </div>
                    </div>
                    
                        </div>
                    </div>
                </div>                    

        </section>  ';    
        
    }
    
  

    /**
     * generarOt::buscarMecanismos()
     * @author Javier Ardila
     *  Realiza busqueda de mecanimos que se van a  agendar para una o varias plantas
     * @return none
     */  
	function buscarMecanismos(){
				$arrMecanismos = $this->traerMecMetAgendar();
				$cantidad = count($arrMecanismos);
				
				echo '<div class="alert alert-info alert-dismissable">
						Se encontrar&oacute;n <strong>'.$cantidad .'</strong> trabajos para agendar
					  </div>';
					  if($cantidad > 0){
						  echo '<button type="button" class="btn btn-success" onclick="fn_crearOt();"><i class="fa fa-check"></i> Crear Ot</button>
						  <div id="divCrearOt"> </div>
						  ';
					  }
	}
    function comboSeccion(){
		$arr=array();
		$sql='';
		if(!empty($this->_datos) && isset($this->_datos)){
			$sql = "SELECT 0 as codigo, 'TODOS' AS descripcion from DUAL  UNION 
					SELECT id_secciones codigo, descripcion FROM secciones WHERE id_planta ='".$this->_datos."' and activo = 1";
			$arr = $this->Consulta($sql);
		}
        
        echo $this->crearSelect('id_secciones','id_secciones',$arr,false,false,false,'class="form-control" onchange="traerCombo_seccion(this.value,\'combo_id_equipo\',\'comboEquipos\')"');
    }
    function comboEquipos(){
		$arr=array();
		$sql ='';
		if(!empty($this->_datos) && isset($this->_datos)){
			$partes = explode("-", $this->_datos);
			$sql='';
			if (strpos($this->_datos, '-') == false) {
				$sql = "SELECT 0 as codigo, 'TODOS' AS descripcion from DUAL
								UNION 
						SELECT `id_equipos` codigo, descripcion FROM `equipos` WHERE `id_secciones` = '".$this->_datos."' and activo = 1";
			}elseif(strpos($this->_datos, '-') !== false){
				if(isset($partes[0]) && isset($partes[1])){
					$sql = "SELECT e.id_equipos codigo, e.descripcion FROM equipos e
							INNER JOIN componentes c ON c.id_equipos=e.id_equipos
							INNER JOIN rutas_componentes r ON r.id_componentes=c.id_componentes
							WHERE e.id_secciones = '".$partes[0]."' and e.activo = 1 and r.id_rutas='".$partes[1]."'";
				}			
			}
			 $arr = $this->Consulta($sql);
		}
       
        echo $this->crearSelect('id_equipos','id_equipos',$arr,false,false,false,'class="form-control"');
    }
    /**
     * generarOt::crearOt()
     * @author Javier Ardila
     *  Recibe información de $this->_datos para ingresar la OT.
     * @return none
     */    
  public function crearOt(){
    //imprimir($this->_datos);
    $this->guardaOt();
    $this->guardaDetalleOt();
  }
  
    /**
     * generarOt::guardaOt()
     * @author Javier Ardila
     *  Guarda la data en la tabla OT.
     * @return none
     */     
  
  public function guardaOt(){
    $sql = "INSERT INTO `ot` (
	`id_planta`,
        `fecha_inicial`,
	`fecha_final`,
	`observacion_inicial`,
	`id_usuario_incial`,
	`fecha_registro_inical`,
	`estado`
)
VALUES
	(
		'".$this->_datos['id_planta']."',
                '".$this->_datos['fecha_ini']."',
		'".$this->_datos['fecha_fin']."',
		'".$this->_datos['observaciones']."',
		'".$this->_datos['id_usuario']."',
		NOW(),
		0
	)";
    
    

    
    $this->QuerySql($sql);
  }
  
  public function guardaDetalleOt(){  
    $idOt = $this->mysqli->insert_id;
	
	
	
//	imprimir($this->_datos);
	if($this->_datos['id_unidad'] == "Horas" && $this->_datos['fechaven']=='1'){
        $whereHoras = " AND  mec.horas_acum_prox_prog > eq.horas_acum ";  
    }
	if($this->_datos['id_unidad'] == "Dias" && $this->_datos['fechaven']=='1' && !empty($this->_datos['fecha_fin'])){
        $whereHoras = " AND mec.proxima_fecha_ejec <= '".$this->_datos['fecha_fin']."' ";    
    }
	if($this->_datos['ejecutar_en_parada'] == "1"){
        $whereEjecutar = " AND  mec.ejecutar_en_parada='SI' ";    
    }
	if($this->_datos['id_tareas_alto_riesgo'] == "1"){
        $whereTareaalto = " AND  mec.id_tareas_alto_riesgo is not null ";    
    }
	if(isset($this->_datos['id_rutas']) && !empty($this->_datos['id_rutas'])){
        $whereRuta = " AND  r.id_rutas='".$this->_datos['id_rutas']."'   ";    
    }
	if(isset($this->_datos['id_planta']) && !empty($this->_datos['id_planta'])){
        $wherePlanta = " AND  pl.id_planta='".$this->_datos['id_planta']."'   ";    
    }
	if(isset($this->_datos['id_secciones']) && !empty($this->_datos['id_secciones'])){
        $whereSeccion = " AND   sec.id_secciones='".$this->_datos['id_secciones']."' ";    
    }
	if(isset($this->_datos['id_equipos']) &&  !empty($this->_datos['id_equipos'])){
        $whereEquipo = " AND  eq.id_equipos='".$this->_datos['id_equipos']."'  ";    
    }
	//exit;
    $sql = "
    INSERT INTO `ot_detalle` (
	`id_ot`,
	`id_mecanismos`,
	`id_metodos`,
	`id_tareas`,
	`id_lubricante`,
	`id_frecuencias`,
	`codunidad_frec`,
	`puntos`,
	`cantidad`,
    `cantidad_real`,
    `codunidad_cant`,
    `codunidad_cant_real`,
    `fecha_prog`,
    `fecha_real`,
    `ejecutado`,
    `observaciones_prog`,
    `minutos_ejec_prog`,
    `minutos_ejec_real`
    
)

		SELECT
        '".$idOt."',
        meca.`id_mecanismos`,
    	mec.id_metodos,
    	mec.id_tareas,
    	mec.cod_lubricante,
    	mec.id_frecuencias,
        fre.id_unidad,
    	mec.puntos,
    	mec.cantidad,
        mec.cantidad cantidad_real,
        mec.id_unidad_cant,
        mec.id_unidad_cant id_cantidad_real,
        mec.proxima_fecha_ejec,
        mec.proxima_fecha_ejec fecha_real,
        '1',
        mec.`observaciones`,
        mec.`minutos_ejecucion`,
        mec.`minutos_ejecucion`
                
        FROM
            mec_met mec
            INNER JOIN frecuencias fre on mec.id_frecuencias = fre.id_frecuencias
            INNER JOIN mecanismos meca ON mec.id_mecanismos = meca.id_mecanismos			
            INNER JOIN componentes com ON meca.id_componente = com.id_componentes
			LEFT JOIN rutas_componentes r ON r.id_componentes=com.id_componentes	
            INNER JOIN equipos eq ON com.id_equipos = eq.id_equipos
            INNER JOIN secciones sec ON eq.id_secciones = sec.id_secciones
            INNER JOIN plantas pl ON sec.id_planta = pl.id_planta
            INNER JOIN metodos met ON met.id_metodos = mec.id_metodos
            INNER JOIN tareas tar ON tar.id_tareas = mec.id_tareas
            INNER JOIN lubricantes lub ON lub.id_lubricantes = mec.cod_lubricante
            INNER JOIN unidades uni ON uni.id_unidades = mec.id_unidad_cant
            INNER JOIN aplicaciones_lub apl ON apl.id_aplicacion = mec.id_aplicacion       
	WHERE meca.id_mecanismos not in (select d.id_mecanismos from ot_detalle d inner join ot o on (d.id_ot=o.id_ot) where o.estado=0)
	".$whereHoras." ".$whereEjecutar." ".$whereTareaalto." ".$whereSeccion." ".$whereEquipo." ".$whereRuta." ".$wherePlanta;
    $this->QuerySql($sql);
        
    $sqlUpdate = "UPDATE ot_detalle 
                    SET `fecha_prog` = '".$this->_datos['fecha_ini']."', 
                        `fecha_real` = '".$this->_datos['fecha_ini']."' 
                    WHERE fecha_real < '".$this->_datos['fecha_ini']."' 
                    AND id_ot = $idOt";
    $this->QuerySql($sqlUpdate);
    
    echo '<div class="alert alert-success alert-dismissable">
                                    <button type="button" class="close" data-dismiss="alert" aria-hidden="true">×</button>
                                    <strong>Correcto!</strong> Se ha generado la OT '.$idOt.'.</div>';
    
  }
  
  public function traerMecMetAgendar(){
    $whereHoras ='';
	//imprimir($this->_datos);
	if($this->_datos['id_unidad'] == "Horas" && $this->_datos['fechaven']=='1'){
        $whereHoras = " AND  mec.horas_acum_prox_prog > eq.horas_acum ";  
    }
	if($this->_datos['id_unidad'] == "Dias" && $this->_datos['fechaven']=='1' && !empty($this->_datos['fecha_fin'])){
        $whereHoras = " AND mec.proxima_fecha_ejec <= '".$this->_datos['fecha_fin']."' ";    
    }
	if($this->_datos['ejecutar_en_parada'] == "SI"){
        $whereEjecutar = " AND  mec.ejecutar_en_parada='SI' ";    
    }
	if($this->_datos['ejecutar_en_parada'] == "NO"){
        $whereEjecutar = " AND  mec.ejecutar_en_parada='NO' ";    
    }
	if($this->_datos['id_tareas_alto_riesgo'] == "1"){
        $whereTareaalto = " AND  mec.id_tareas_alto_riesgo is not null ";    
    }
	if(isset($this->_datos['id_rutas']) && !empty($this->_datos['id_rutas'])){
        $whereRuta = " AND  r.id_rutas='".$this->_datos['id_rutas']."'   ";    
    }
	if(isset($this->_datos['id_planta']) && !empty($this->_datos['id_planta'])){
        $wherePlanta = " AND  pl.id_planta='".$this->_datos['id_planta']."'   ";    
    }
	if(isset($this->_datos['id_secciones']) && !empty($this->_datos['id_secciones'])){
        $whereSeccion = " AND   sec.id_secciones='".$this->_datos['id_secciones']."' ";    
    }
	if(isset($this->_datos['id_equipos']) &&  !empty($this->_datos['id_equipos'])){
        $whereEquipo = " AND  eq.id_equipos='".$this->_datos['id_equipos']."'  ";    
    }
    $sql = "SELECT
            		meca.`id_mecanismos`,
                	mec.id_metodos,
                	mec.id_tareas,
                	mec.cod_lubricante,
                	mec.id_frecuencias,
                	mec.cod_lubricante,
                	mec.puntos,
                	mec.cantidad,
                	'codunidad_cant' codunidad_cant
            FROM
            	mec_met mec
            INNER JOIN mecanismos meca ON mec.id_mecanismos = meca.id_mecanismos            
            INNER JOIN componentes com ON meca.id_componente = com.id_componentes
			LEFT JOIN rutas_componentes r ON r.id_componentes=com.id_componentes	
            INNER JOIN equipos eq ON com.id_equipos = eq.id_equipos
            INNER JOIN secciones sec ON eq.id_secciones = sec.id_secciones
            INNER JOIN plantas pl ON sec.id_planta = pl.id_planta
            INNER JOIN metodos met ON met.id_metodos = mec.id_metodos
            INNER JOIN tareas tar ON tar.id_tareas = mec.id_tareas
            INNER JOIN lubricantes lub ON lub.id_lubricantes = mec.cod_lubricante
            INNER JOIN unidades uni ON uni.id_unidades = mec.id_unidad_cant
            INNER JOIN frecuencias fre ON fre.id_frecuencias = mec.id_frecuencias
            INNER JOIN aplicaciones_lub apl ON apl.id_aplicacion = mec.id_aplicacion
	    WHERE meca.id_mecanismos not in (select d.id_mecanismos from ot_detalle d inner join ot o on (d.id_ot=o.id_ot) where o.estado=0)		
        ".$whereHoras." ".$whereEjecutar." ".$whereTareaalto." ".$whereSeccion." ".$whereEquipo." ".$whereRuta." ".$wherePlanta;
		//echo $sql;
            return  $this->Consulta($sql);
  }
  
  
    /**
     * generarOt::guardarDatos()
     * 
     * @return
     */
    function guardarDatos(){
        $this->runActualizar();        
    }

    /**
     * generarOt::fn_guardar()
     * 
     * @return
     */
    function fn_guardar(){
        $this->runActualizar();
    }
    
    /**
     * generarOt::runEliminar()
     * 
     * @return
     */
    function runEliminar(){
        $sql = 'UPDATE '.$this->Table .' SET activo = 0 WHERE '.$this->PrimaryKey.' = '.$this->_datos;
        $this->QuerySql($sql);
        //$_respuesta = array('Codigo' => 1, "Mensaje" => 'Se ha eliminado el item con &eacute;xito');
        echo 'Se ha eliminado el item con &eacute;xito';
    }
    
    /**
     * generarOt::fn_editar()
     * 
     * @return
     */
    function fn_editar(){
        
    }
    
    /**
     * generarOt::getDatos()
     * 
     * @return
     */
    function getDatos(){
        $res = $this->Consulta('SELECT * FROM '.$this->Table .' WHERE '.$this->PrimaryKey.' = '.$this->_datos);
        print_r( json_encode( $res[0] ) );
    }
    
    /**
     * generarOt::_mostrar()
     * 
     * @return
     */
    function _mostrar(){
      /**  $this->arrCss = array('./css/misDatos.css','./css/theme.blue.css');
        $this->arrJs = array('./js/jsCrud.js');*/
        $html = $this->Cabecera();
        $html .= $this->contenido();
      //  $html .= $this->tablaDatos();
        $html .= $this->Pata();
        echo $html;
    }
    
   
}
?>