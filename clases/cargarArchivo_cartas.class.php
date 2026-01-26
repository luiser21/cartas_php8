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
class cargarArchivo extends crearHtml{
    
    public $_titulo = 'CARGAR MASIVO';
    public $_subTitulo = 'Subir Archivo y enviar';
    public $_datos = '';
    public $Table = 'upload_file';
    public $PrimaryKey = 'id_upload_file';
    
    
    
   /**
    * mecanismos::Contenido()
    * Crea primer formulario de interfaz visual para el usuario.
    * 
    * @return Html con contenido de formulario
    */
   function Contenido(){
     

        $html =  '   
        <section class="main-content-wrapper">
            <!-- <div class="pageheader">
                <h1>'.$this->_titulo.'</h1>
                <p class="description">'.$this->_subTitulo.'</p>
                <div class="breadcrumb-wrapper hidden-xs">
                    <span class="label">Estas Aqu&iacute;:</span>
                    <ol class="breadcrumb">
                        <li class="active">Seleccione la programación que desea ver </li>
                    </ol>
                </div>
            </div> !-->
            
<div class="col-md-16">
                        <div class="panel panel-default panelCrear">
                            <div class="panel-heading">
                                <h3 class="panel-title">CARGAR DATOS MASIVAMENTE</h3>
                                <div class="actions pull-right">
                                    <i class="fa fa-expand"></i>
                                    <i class="fa fa-chevron-down"></i>
                                    <i class="fa fa-times"></i>
                                </div>
                            </div>
                            <div class="panel-body">
                                <form id="formCrear" role="form">
                                                             

                                    <div class="form-group">
                                        <label for="nombre">Archivo:</label>
                                        '.
                                        $this->create_input('file','archivo','arhivo',false,'0')
                                        .
                                        $this->create_input('hidden',$this->PrimaryKey,$this->PrimaryKey,false,'0').
                                        $this->create_input('hidden','id_usuario','id_usuario',false,$_SESSION['id_usuario']).
                                        '
                                        
                                    </div>'; 
                                    if(	$_SESSION["tipo_usuario"]<>3){
                                         $html.='<button type="button" id="subirArchivo_cargue" class="btn btn-primary">Cargar Datos</button>';
                                    }
                                    $html.='&nbsp;&nbsp;<button type="button" id="descargarPlantillacargue" class="btn btn-primary">Descargar Plantilla</button>
									<div id="Resultado" style="display:none">RESULTADO</div>
                                </form>
                            </div>
                        </div>
                    </div> '.$this->tablaDatos().'
                    
                        </div>
                    </div>
                </div>              
            
        </section>  ';
        
        return $html;             
        
    }
     
    /**
     * editarOt::registrarArchivos()
     * 
     * @return
     */
    function registrarArchivos(){
        $Ruta = './archivosApp/';
		$origen = $_FILES['archivo']['tmp_name'];
		$nombreImagen = $_FILES['archivo']['name'];
		
		$destino =$Ruta.$nombreImagen;
		$tipo = $_FILES['archivo']['type'];

		$tamano = $_FILES['archivo']['size'];
        try{
            $this->leerCsv($origen,$nombreImagen  );
        }catch(Exception $e){
           $_respuesta = array('Codigo' => $e->getCode(), "Mensaje" => $e->getMessage());
           echo json_encode( $_respuesta  ); 
        }	

    }
    
    function leerCsv($archivo,$destino){

        $registros = array();
        $c = 0;
		$d=0;
        $fila = 1;
		$arrData=array();
        if (($fichero = fopen( $archivo, "r")) !== FALSE) {
            // Lee los nombres de los campos
            $nombres_campos = fgetcsv($fichero, 0, ";", "\"", "\"");
             $num_campos = count($nombres_campos);            
            try{
			set_time_limit(0);
			
			while (($datos = fgetcsv($fichero, 1000, ";")) !== FALSE) {
					$numero = count($datos);                   
				 
					$this->validarData($datos[3],'numero',$d,'CONSECUTIVO_SECCION');
					$this->validarData($datos[7],'numero',$d,'CONSECUTIVO_EQUIPO');
					$this->validarData($datos[11],'numero',$d,'CONSEC_COMPON');
					$this->validarData($datos[13],'numero',$d,'CONSEC_MECA');
					
				  //  $this->validarData($datos[19],'numero',$d,'CANTIDAD_LUB');
					$this->validarData($datos[22],'numero',$d,'MINUTOS_EJECUCION');
					
					$this->validarData($datos[0],'vacio',$d,'PLANTA');
					$this->validarData($datos[1],'vacio',$d,'UBICACION_PLANTA');
					$this->validarData($datos[2],'vacio',$d,'SECCION');
					$this->validarData($datos[4],'vacio',$d,'EQUIPO');
					$this->validarData($datos[9],'vacio',$d,'COMPONENTE');
				    $this->validarData($datos[12],'vacio',$d,'MECANISMO');
					
					$arrData[$d]['PLANTA']= trim($datos[0]);
					$arrData[$d]['UBICACION_PLANTA']= trim($datos[1]);
                    $arrData[$d]['SECCION']= trim($datos[2]);
                    $arrData[$d]['CONSECUTIVO_SECCION']= trim($datos[3]);
                    $arrData[$d]['EQUIPO']=trim($datos[4]);
                    $arrData[$d]['FABRICANTE']=trim($datos[5]); 
                    $arrData[$d]['COD_EMPRESA']=trim($datos[6]); 
                    $arrData[$d]['CONSECUTIVO_EQUIPO']=trim($datos[7]); 
                    $arrData[$d]['COD_CARTA']=trim($datos[8]); 
                    $arrData[$d]['COMPONENTE']=trim($datos[9]); 
                    $arrData[$d]['FABRICANTE_COMP']=trim($datos[10]); 
                    $arrData[$d]['CONSEC_COMPON']=trim($datos[11]); 
                    $arrData[$d]['MECANISMO']=trim($datos[12]); 
					$arrData[$d]['CONSEC_MECA']=trim($datos[13]);
                    $arrData[$d]['METODO']=trim($datos[14]); 					
					$arrData[$d]['TAREAS']=trim($datos[15]); 
                    $arrData[$d]['PUNTOS']=(!empty($datos[16]))? trim($datos[16]):1; 
                    $arrData[$d]['LUBRICANTE']=trim($datos[17]); 
					$arrData[$d]['APLICACION']=trim($datos[18]);
                    $arrData[$d]['FRECUENCIA']=trim($datos[19]); 					
					$arrData[$d]['CANTIDAD_LUB']=trim($datos[20]); 

     		        $rawCant = trim($datos[20]);
                    $rawCant = str_replace(' ', '', $rawCant); // quitar espacios
                    if ($rawCant !== '') {
                        // si contiene ambos '.' y ',' asumimos '.' = miles y ',' = decimal
                        if (strpos($rawCant, ',') !== false && strpos($rawCant, '.') !== false) {
                            $rawCant = str_replace('.', '', $rawCant); // quitar miles
                            $rawCant = str_replace(',', '.', $rawCant); // decimal a punto
                        } else {
                            // si solo contiene coma, convertir a punto
                            $rawCant = str_replace(',', '.', $rawCant);
                        }
                        // dejar solo dígitos, punto y signo negativo
                        $rawCant = preg_replace('/[^0-9\.\-]/', '', $rawCant);
                        if ($rawCant === '' || !is_numeric($rawCant)) $rawCant = '0';
                    } else {
                        $rawCant = '0';
                    }

                    $arrData[$d]['CANTIDAD_LUB'] = $rawCant;

					$arrData[$d]['UNIDAD']=trim($datos[21]);
                    $arrData[$d]['MINUTOS_EJECUCION']=trim($datos[22]); 
					$arrData[$d]['QR']=(!empty($datos[23]))? trim($datos[23]):0; 
                
					
					$d++;
			}	
			//var_dump($arrData);exit;
			foreach($arrData as $value){
                  //  $numero = count($datos);  
                                 
                    

                   
				//var_dump($arrData);
				///////PLANTAS------------------------------------------//////
     			   $id_planta=0;		
				   $sql="SELECT id_planta FROM plantas where upper(descripcion='".$value['PLANTA']."')";
				   $planta = $this->Consulta($sql,1);
				 //  echo '-'.PHP_EOL;
				   if(count($planta)==0){
					   	$Query="INSERT INTO plantas ( descripcion,codigo_empresa,consecutivo,activo,ubicacion) VALUES
						 ('".$arrData[$c]['PLANTA']."','0',0,1,'".$value['UBICACION_PLANTA']."')";
						$this->QuerySql( $Query );
						
						$Query="select last_insert_id()";
						$planta = $this->Consulta($sql,1);	
						$id_planta=$planta[0]['id_planta'];
				   }else{
						$id_planta=$planta[0]['id_planta'];
				   }
				   
				   //////SECCION  ------------------------------------------------------------/////
				    $id_secciones=0;		
				   $sql="SELECT id_secciones FROM secciones where upper(descripcion='".$value['SECCION']."') and id_planta=".$id_planta;
				   $secciones = $this->Consulta($sql,1);
				  //  echo '-'.PHP_EOL; 
				//  echo ''.PHP_EOL;
				//echo ''.PHP_EOL;
				   if(count($secciones)==0){
					   	$Query="INSERT INTO secciones (id_planta,descripcion,consecutivo,activo) VALUES
						 (".$id_planta.",'".$value['SECCION']."','".$value['CONSECUTIVO_SECCION']."',1)";
						$this->QuerySql( $Query );
						
						$Query="select last_insert_id()";
						$secciones = $this->Consulta($sql,1);	
						$id_secciones=$secciones[0]['id_secciones'];
						// echo '-'.PHP_EOL;
				   }else{
						$id_secciones=$secciones[0]['id_secciones'];
				   }
				   
				   
					//////EQUIPOS  ------------------------------------------------------------/////
				    $id_equipos=0;		
				    $sql="SELECT id_equipos FROM equipos where upper(descripcion='".$value['EQUIPO']."') and id_secciones=".$id_secciones;
				   $equipos = $this->Consulta($sql,1);
				   // echo '-'.PHP_EOL;
				  // echo ''.PHP_EOL;
				//echo ''.PHP_EOL;
				   if(count($equipos)==0){
					  
					   	$Query="INSERT INTO equipos (id_secciones,id_fabricante,descripcion,codigo_empresa,consecutivo,codigo_carta,activo) VALUES
						 (".$id_secciones.",'".$value['FABRICANTE']."','".$value['EQUIPO']."','".$value['COD_EMPRESA']."','".$value['CONSECUTIVO_EQUIPO']."','".$value['COD_CARTA']."',1)";
						$this->QuerySql( $Query );
						
						$Query="select last_insert_id()";
						$equipos = $this->Consulta($sql,1);			   
						$id_equipos=$equipos[0]['id_equipos'];
						// echo '-'.PHP_EOL;
				   }else{
						$id_equipos=$equipos[0]['id_equipos'];
				   }
				 
				   	//////COMPONENTE  ------------------------------------------------------------/////
				    $id_componentes=0;		
				    $sql="SELECT id_componentes FROM componentes where (upper(trim(descripcion)) = upper(trim('".utf8_encode($value['COMPONENTE'])."')) or upper(trim(descripcion)) = upper(trim('".$value['COMPONENTE']."'))) and id_equipos=".$id_equipos;
				   $componentes = $this->Consulta($sql,1);
				//   var_dump($componentes);
				//  echo ''.PHP_EOL;
				//echo ''.PHP_EOL;
				   if(count($componentes)==0){
					  
						$Query="INSERT INTO componentes (id_equipos,descripcion,consecutivo,activo) VALUES
						 (".$id_equipos.",'".$value['COMPONENTE']."','".$value['CONSEC_COMPON']."',1)";
						$this->QuerySql( $Query );

						$Query="select last_insert_id()";
						$componentes = $this->Consulta($sql,1);	
									   
						$id_componentes=$componentes[0]['id_componentes'];
						// echo '-'.PHP_EOL;
				   }else{
						$id_componentes=$componentes[0]['id_componentes'];
				   }
				 //  ECHO 'COMPONENTE';
				   
				  // ECHO $id_componentes;
				   	//////MECANISMO  ------------------------------------------------------------/////
				    $id_mecanismos=0;		
				   $sql="SELECT id_mecanismos FROM mecanismos where (upper(descripcion='".utf8_encode($value['MECANISMO'])."') or upper(descripcion='".$value['MECANISMO']."')) and id_componente=".$id_componentes;
				   $mecanismos = $this->Consulta($sql,1);
				 //   echo '-'.PHP_EOL;
				 //echo ''.PHP_EOL;
				//echo ''.PHP_EOL;
				   if(count($mecanismos)==0){
						if($value['QR']=='NO' || $value['QR']=='N' || $value['QR']=='si' || $value['QR']=='s' || $value['QR']=='0' || $value['QR']==0){
							$value['QR']=0;
						}elseif($value['QR']=='NO' || $value['QR']=='N' || $value['QR']=='si' || $value['QR']=='s' || $value['QR']=='0' || $value['QR']==0){
							$value['QR']=1;
						}
					   	$Query="INSERT INTO mecanismos (id_componente,descripcion,consecutivo,activo,qr) VALUES
						 (".$id_componentes.",'".utf8_encode($value['MECANISMO'])."','".$value['CONSEC_MECA']."',1,".$value['QR'].")";
						$this->QuerySql( $Query );
						
						$Query="select last_insert_id()";
						$mecanismos = $this->Consulta($sql,1);			   
						$id_mecanismos=$mecanismos[0]['id_mecanismos'];
				   }else{
						$id_mecanismos=$mecanismos[0]['id_mecanismos'];
				   }
				   
				   
				   	//////METODO  ------------------------------------------------------------/////
				    $id_metodos=0;		
				   $sql="SELECT id_metodos FROM metodos where upper(descripcion='".utf8_encode($value['METODO'])."')";
				   $metodos = $this->Consulta($sql,1);
				  // echo ''.PHP_EOL;
				//echo ''.PHP_EOL;
				   if(count($metodos)==0){
					   $_respuesta = array('Codigo' => 0, "Mensaje" => "Metodo no existe '".$value['METODO']."'  Fila ".($c+2).'. <br> No se actualizo ningun registro');
					  echo json_encode( $_respuesta ) ;
					  exit;
					   
				   }else{
						$id_metodos=$metodos[0]['id_metodos'];
				   }
				   
				   	//////TAREA  ------------------------------------------------------------/////
				    $id_tareas=0;		
				   $sql="SELECT id_tareas FROM tareas where upper(descripcion='".utf8_encode($value['TAREAS'])."')";
				   $tareas = $this->Consulta($sql,1);
				//   echo ''.PHP_EOL;
				//echo ''.PHP_EOL;
				   if(count($tareas)!=0){
					  //$_respuesta = array('Codigo' => 0, "Mensaje" => "Tarea no existe '".$value['TAREAS']."'  Fila ".($c+2).'. <br> No se actualizo ningun registro');
					  //echo json_encode( $_respuesta ) ;
					  //exit;
					   $id_tareas=$tareas[0]['id_tareas'];
					   
					 //  echo ''.PHP_EOL;
					//echo ''.PHP_EOL;
					   //////MEC MET  ------------------------------------------------------------/////
						$id_mec_met=0;		
						$id_frecuencias=0;
						$sql="SELECT id_frecuencias FROM frecuencias where upper(descripcion='".$value['FRECUENCIA']."')";
						$frecuencias = $this->Consulta($sql,1);
						$id_frecuencias=(isset($frecuencias[0]['id_frecuencias']))?$frecuencias[0]['id_frecuencias']:0;
					//	echo ''.PHP_EOL;
					//echo ''.PHP_EOL;
						$id_aplicacion=0;
						$sql="SELECT id_aplicacion FROM aplicaciones_lub where upper(aplicacion='".$value['APLICACION']."')";
						$aplicaciones = $this->Consulta($sql,1);
						$id_aplicacion=(isset($aplicaciones[0]['id_aplicacion']))?$aplicaciones[0]['id_aplicacion']:0;
						//echo ''.PHP_EOL;
					//echo ''.PHP_EOL;
						$id_unidad=0;
						$sql="SELECT id_unidades FROM unidades where upper(abreviatura='".$value['UNIDAD']."')";
						$unidades = $this->Consulta($sql,1);
						$id_unidad=(isset($unidades[0]['id_unidades']))?$unidades[0]['id_unidades']:0;
						//echo ''.PHP_EOL;
					//echo ''.PHP_EOL;
						$id_lubricacion=0;
						$sql="SELECT id_lubricantes FROM lubricantes where upper(descripcion='".$value['LUBRICANTE']."')";
						$lubricante = $this->Consulta($sql,1);
						$id_lubricacion=(isset($lubricante[0]['id_lubricantes']))?$lubricante[0]['id_lubricantes']:0;
					  // echo ''.PHP_EOL;
					//echo ''.PHP_EOL;
						$sql="SELECT id_mec_met FROM mec_met where id_mecanismos=".$id_mecanismos." 
								AND id_metodos=".$id_metodos."  
								AND id_tareas=".$id_tareas."  
								AND id_frecuencias=".$id_frecuencias."
								AND id_aplicacion=".$id_aplicacion."
								AND id_unidad_cant=".$id_unidad." 
								AND cod_lubricante=".$id_lubricacion."
								AND minutos_ejecucion=".$value['MINUTOS_EJECUCION']." 
								AND puntos=".$value['PUNTOS']." 
								AND cantidad='".$value['CANTIDAD_LUB']."'";
						$mec_met = $this->Consulta($sql,1);
				
					//echo ''.PHP_EOL;
					//echo ''.PHP_EOL;				
					   if(count($mec_met)==0){
						
							$sql="INSERT INTO mec_met (
								id_mecanismos, 
								id_metodos, 
								id_tareas, 
								id_frecuencias, 
								id_aplicacion, 
								id_unidad_cant, 
								cod_lubricante, 
								minutos_ejecucion, 
								puntos, 
								cantidad, 
								id_usuario) 
								values (
								".$id_mecanismos." , 
								".$id_metodos.",
								".$id_tareas.", 
								".$id_frecuencias.", 
								".$id_aplicacion.", 
								".$id_unidad.", 
								".$id_lubricacion.", 
								".$value['MINUTOS_EJECUCION'].", 
								".$value['PUNTOS'].", 
								".$value['CANTIDAD_LUB'].", 
								2)";
								//exit;
							$datos = $this->Consulta($sql,1);
					   }
				   }
				     	//////METODO  ------------------------------------------------------------/////
				    $id_metodos=0;		
				   $sql="SELECT id_metodos FROM metodos where upper(descripcion='".utf8_encode($value['METODO'])."') or  
				   upper(descripcion='".$value['METODO']."')";
				   $metodos = $this->Consulta($sql,1);
			       $id_metodos=(isset($metodos[0]['id_metodos']))?$metodos[0]['id_metodos']:0;
				  // echo ''.PHP_EOL; Sellado
				//echo ''.PHP_EOL;
			//	print_r($metodos);
				   if(count($metodos)>=1 && ($value['METODO']=='Sellado' || $value['METODO']=='SELLADO')){
				
				//   exit;
					  //$_respuesta = array('Codigo' => 0, "Mensaje" => "Tarea no existe '".$value['TAREAS']."'  Fila ".($c+2).'. <br> No se actualizo ningun registro');
					  //echo json_encode( $_respuesta ) ;
					  //exit;
					   $id_tareas=0;
						$id_mec_met=0;		
						$id_frecuencias=0;						
						$id_aplicacion=0;
						$id_unidad=0;
						$id_lubricacion=0;						
						$sql="SELECT id_mec_met FROM mec_met where id_mecanismos=".$id_mecanismos." 
								AND id_metodos=".$id_metodos."  
								AND id_tareas=".$id_tareas."  
								AND id_frecuencias=".$id_frecuencias."
								AND id_aplicacion=".$id_aplicacion."
								AND id_unidad_cant=".$id_unidad." 
								AND cod_lubricante=".$id_lubricacion."
								AND minutos_ejecucion=0
								AND puntos=0 
								AND cantidad='0'";
						$mec_met = $this->Consulta($sql,1);
					//echo ''.PHP_EOL;
					//echo ''.PHP_EOL;	
					//print_r($mec_met);			
					   if(count($mec_met)==0){
						
							$sql="INSERT INTO mec_met (
								id_mecanismos, 
								id_metodos, 
								id_tareas, 
								id_frecuencias, 
								id_aplicacion, 
								id_unidad_cant, 
								cod_lubricante, 
								minutos_ejecucion, 
								puntos, 
								cantidad, 
								id_usuario) 
								values (
								".$id_mecanismos." , 
								".$id_metodos.",
								".$id_tareas.", 
								".$id_frecuencias.", 
								".$id_aplicacion.", 
								".$id_unidad.", 
								".$id_lubricacion.", 
								0, 
								0, 
								'0', 
								2)";
							$datos = $this->Consulta($sql,1);
					   }
				   }
				//	echo ''.PHP_EOL;
				//echo ''.PHP_EOL;
				   $c++;
                   
            }
			 
			
			
			$Query="INSERT INTO upload_file ( FILE,TRANSFERIR,DATOSINVALIDOS,DATOSVALIDOOS) VALUES
			 ('".$destino."',".$c.",0,".$c.")";
			$this->QuerySql( $Query );
            
        /**
         * Envia actualización masiva
        */
        
       
            //echo 'Se han editado ('.$j.') registros de '.$c;
            $_respuesta = array('Codigo' => 0, "Mensaje" => 'Se han cargando '.$d.' registros. ');
            echo json_encode( $_respuesta );
        }catch(Exception $e){
		    $_respuesta = array('Codigo' => 0, "Mensaje" => $e->getMessage());
            echo json_encode( $_respuesta );
           
        }

        fclose($fichero);
        }
        //$_respuesta = array('Codigo' => 99, "Mensaje" => 'Se han editado ('.$c.') registros con exito');
            
        //print_r(json_encode($_respuesta));        
    }     

    /**
     * cargarArchivo::validarData()
     * Valida que la data que se esta insertando sea según lo exigido al usuario
     * @param mixed $data dato a validar
     * @param mixed $tipo numero, texto, fecha(dd/mm/aaaa)
     * @return void
     */
    function validarData($data,$tipo,$linea,$campo){
        $c = $linea;
        switch($tipo){
            case 'numero':
                if(!is_numeric($data)){
                    $_respuesta = array('Codigo' => 0, "Mensaje" => "Debe ser numerico el campo '".$campo."': '".$data."' - Fila ".($c+2).'. <br> No se actualizo ningun registro');
                    echo json_encode( $_respuesta ) ;
                    exit;
                }    
            break;
			case 'vacio':
                if( empty($data)){
                    $_respuesta = array('Codigo' => 0, "Mensaje" => "No puede estar vacio el campo '".$campo."'. Fila ".($c+2).'. <br> No se actualizo ningun registro');
                    echo json_encode( $_respuesta ) ;
                    exit;
                }    
            break;
            case 'fecha':
                $fecha = explode('/',$data);
                if( empty($data) || @!checkdate($fecha[1],$fecha[0],$fecha[2]) ){
                    throw new Exception("No puede estar vacio el campo '".$campo."' y debe contener format de fecha <strong>dd/mm/aaaa</strong>. <br> Fila ".($c+2).'. <br> No se actualizo ningun registro', 99);
                }    
            break;
        }
        
        
    }
     
	 function generarPlantilla(){
      
       $fileName = basename('PLANTILLA_CARGUE.csv');
		$filePath = $fileName;
		if(!empty($fileName) && file_exists($filePath)){
			// Define headers
			header("Content-type: text/csv");
			header("Content-Disposition: attachment; filename=$fileName");
			header("Pragma: no-cache");
			header("Expires: 0");
			
			// Read the file
			readfile($filePath);
			exit;
		}else{
			echo 'The file does not exist.';
		}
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
        
        $and = '';
        
        if( !empty($idD) && is_array($idD) ){
            $and = " AND id_detalle NOT IN(".implode(',',$idD).") ";
        }elseif( isset( $this->_datos['ejec'] ) )
            $and = " AND id_detalle != '".$idD."'";
            
        $sql = "UPDATE `ot_detalle` SET ejecutado = '1' where  $and ";
        $this->QuerySql($sql);
    }
    
    /**
     * editarOt::guardaOtDetalle()
     * Metodo se llama desde el boton guardar Cambios, actualiza ot_detalle unicamente con los campos modificados 
     * Actualiza Ejecutado en 1
     * @return void
     */
    function guardaOtDetalle(){
        if(!isset( $this->_datos['id_detalle'] ) ){
            $_respuesta = array( 'Codigo' => 1, "Mensaje" => 'No se encontro ningun registro modificado para editar' );
            
        }else{
            $id_detalle = $this->keyToVal($this->_datos['id_detalle']);
            $cantidad_real = $this->keyToVal($this->_datos['cantidad_real']);
            $fecha_r = $this->keyToVal($this->_datos['fecha_r']);
            $observaciones_r = $this->keyToVal($this->_datos['observaciones_r']);
    
            if( is_array( $id_detalle ) ){
                $i = 0;
                foreach( $id_detalle as $v ){
                    $sql = "UPDATE `ot_detalle` SET `cantidad_real`='".$cantidad_real[$i]."',`fecha_real`='".$fecha_r[$i]."',`ejecutado`=1,`observaciones_ejec`= '".$observaciones_r[$i]."'
                            WHERE id_detalle =  '".$v."'
                            ";
                    $this->QuerySql($sql);
                    $_respuesta = array('Codigo' => 99, "Mensaje" => 'Se han modificado con exito los registros');
                    $i++;
                    
                }     
            }else{
                $sql = "UPDATE `ot_detalle` SET `cantidad_real`='".$this->_datos['cantidad_real']."',`fecha_real`='".$this->_datos['fecha_r']."',`ejecutado`=1,`observaciones_ejec`= '".$this->_datos['observaciones_r']."'
                            WHERE id_detalle =  '".$this->_datos['id_detalle']."'";
                $this->QuerySql($sql);
                $_respuesta = array('Codigo' => 99, "Mensaje" => 'El registro se modifico con exito');
            }
        }
        print_r(json_encode($_respuesta));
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
    function tablaDatos(){

        $editar = $this->Imagenes($this->PrimaryKey,0);
        $eliminar = $this->Imagenes($this->PrimaryKey,1);
        $sql = 'SELECT
        
    FILE archivo,
    TRANSFERIR DATOS,
	DATOSVALIDOOS validos,
    DATOSINVALIDOS invalidos,
	CREADO fecha
FROM
 upload_file  
ORDER BY CREADO ASC';
        
        $datos = $this->Consulta($sql,1); 
        if(count($datos)){
            $_array_formu = array();
            $_array_formu = $this->generateHead($datos);
            $this->CamposHead = ( isset($_array_formu[0]) && is_array($_array_formu[0]) )? $_array_formu[0]: array();
            
            $tablaHtml  = '
			<div id="content" class="col-lg-12" style="text-align: center;margin-bottom: 25px;">
           <div class="alert alert-warning" role="alert">
           </div>
        </div>
			<div class="row">
                    <div class="col-md-12">
                        <div class="panel panel-default">
                            <div class="panel-body recargaDatos"  style="page-break-after: always;">
                            <div class="table-responsive">';
            $tablaHtml  .='';
    		$tablaHtml .= $this->print_table($_array_formu, 5, true, 'table table-striped table-bordered',"id='tablaDatos'");
    		$tablaHtml .=' </div>
           </div>
		       

                        </div>
                    </div>
                </div>
            ';
        }else{
            $tablaHtml = '<div id="content" class="col-lg-12" style="text-align: center;margin-bottom: 25px;">
           <div class="alert alert-warning" role="alert">
           </div>
        </div><div class="col-md-8">
                            <div class="alert alert-info alert-dismissable">
                                <button class="close" aria-hidden="true" data-dismiss="alert" type="button">×</button>
                                <strong>Atenci&oacute;n</strong>
                                No se encontraron registros.
                            </div>
                          </div>';
        }
 
        if($this->_datos=='r')  echo $tablaHtml;
        else    return $tablaHtml;
        
    }   
}
?>