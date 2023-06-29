<?php
/**
 * mecanismos
 * 
 * @package carLub
 * @author Javier Ardila
 * Clase dependientede crearHtml.class.php
 * @copyright 2017
 * @version 0.1
 * @access public
 */
class descarcarMecMet extends crearHtml{
    
  public function traerMecMet(){
        

        $sql = "SELECT
	RC.id_rc,
	S.descripcion ruta,
	S.codigo_ruta,
	P.descripcion planta,
		SS.descripcion secciones,
		E.descripcion Equipo,
		C.descripcion componente,
	  RC.fecha_registro as fecha_registro
	FROM
		  rutas_componentes RC
		INNER JOIN componentes C ON C.id_componentes = RC.id_componentes
		INNER JOIN rutas S ON S.id_rutas = RC.id_rutas		
		INNER JOIN equipos E ON E.id_equipos = C.id_equipos AND E.activo = 1 
		INNER JOIN secciones SS ON SS.id_secciones = E.id_secciones AND SS.activo = 1 
		INNER JOIN plantas P ON P.id_planta = SS.id_planta and P.activo = 1   			
		WHERE RC.activo = 1
";

return $this->Consulta($sql);

    }
    
    public function verDetalleOt(){
        
        $arrDetalleOts = $this->traerDetalleOt();       

        $html = '<section id="main-content" class="animated fadeInUp">
                <div class="row">
                    <div class="col-md-12">
                        <div class="panel panel-default">
                            <div class="panel-body">
                            <div class="table-responsive">
                                <table id="tablaDetalle" class="table table-striped table-bordered" cellspacing="0" width="100%">
                                    <thead>
                                        <tr>
                                            <th>Fecha</th>
                                            <th>Secci&oacute;n</th>
                                            <th>Equipo</th>
                                            <th>E Cod Empresa</th>
                                            <th>Componente</th>
                                            <th>C Cod Empresa</th>
                                            <th>Mecanismo</th>
                                            <th>M Cod Empresa</th>
                                            <th>Metodo</th>
                                            <th>Tarea</th>
                                            <th>Ptos</th>
                                            <th>Lubricante</th>
                                            <th>Cant</th>
                                            <th>Und</th>
                                            <th>Observaciones</th>
                                            <th>Ejec</th>
                                        </tr>
                                    </thead>
                                    <tbody>';
                                    foreach($arrDetalleOts as $Detalle){
                                        $html .=  '<tr>
                                            <td align="center">'.utf8_encode($Detalle['fecha_prog']).'</td>
                                            <td align="center">'.utf8_encode($Detalle['seccion']).'</td>
                                            <td align="center">'.utf8_encode($Detalle['equipo']).'</td>
                                            <td align="center">'.utf8_encode($Detalle['e_codigo_empresa']).'</td>
                                            <td align="center">'.utf8_encode($Detalle['componente']).'</td>
                                            <td align="center">'.utf8_encode($Detalle['c_codigo_empresa']).'</td>
                                            <td align="center">'.utf8_encode($Detalle['mecanismo']).'</td>
                                            <td align="center">'.utf8_encode($Detalle['m_codigo_empresa']).'</td>
                                            <td align="center">'.utf8_encode($Detalle['metodo']).'</td>
                                            <td align="center">'.utf8_encode($Detalle['tareas']).'</td>
                                            <td align="center">'.utf8_encode($Detalle['puntos']).'</td>
                                            <td align="center">'.utf8_encode($Detalle['lubricante']).'</td>
                                            <td align="center">'.utf8_encode($Detalle['cantidad']).'</td>
                                            <td align="center">'.utf8_encode($Detalle['unidad']).'</td>
                                            <td align="center">'.utf8_encode($Detalle['observaciones_ejec']).'</td>
                                            <td align="center"><input type="checkbox" name="chk" value=""> </td>
                                        </tr>';
                                    }
                                        
                                        
$html .='                           </tbody>
                                </table>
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
     * descarcarMecMet::getDatos()
     * Extrae todos los datos y los retorna como Json, creada para llenar formularios en el editar de cada interfaz 
     * @return void
     */
    function getDatos(){
        $res = $this->Consulta('SELECT * FROM '.$this->Table .' WHERE '.$this->PrimaryKey.' = '.$this->_datos);
        print_r( json_encode( $res[0] ) );
    }
    
    /**
     * descarcarMecMet::_mostrar()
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
     * descarcarMecMet::tablaDatos()
     * Muestra listado de datos en las interfaces de usuario 
     * @return Tabla con contenido HTML (Lista de datos)
     */
    function tablaDatos(){

        $editar = $this->Imagenes($this->PrimaryKey,0);
        $eliminar = $this->Imagenes($this->PrimaryKey,1);
        $sql = "SELECT
  p.id_procedimiento as ID, 
  p.descripcion AS procedimiento,
  p.codigo_procedimiento as codigo,
  SUBSTRING_INDEX(p.archivo, '/', -1) as archivo,
  p.fecha_registro as fecha_registro
FROM
  procedimientos p";
        
        $datos = $this->Consulta($sql,1); 
        if(count($datos)){
            $_array_formu = array();
            $_array_formu = $this->generateHead($datos);
            $this->CamposHead = ( isset($_array_formu[0]) && is_array($_array_formu[0]) )? $_array_formu[0]: array();
            
            $tablaHtml  = '<div class="row">
                    <div class="col-md-12">
                        <div class="panel panel-default">
                            <div class="panel-body recargaDatos"  style="page-break-after: always;">
                            <div class="table-responsive">';
            $tablaHtml  .='';
    		$tablaHtml .= $this->print_table($_array_formu, 4, true, 'table table-striped table-bordered',"id='tablaDatos'");
    		$tablaHtml .=' </div>
           </div>
                        </div>
                    </div>
                </div>
            ';
        }else{
            $tablaHtml = '<div class="col-md-8">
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