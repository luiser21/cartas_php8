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
    
  public function traerMecMet($buscar){
        

        $sql = "SELECT
pl.id_planta,
  pl.descripcion planta,
pl.ubicacion,
sec.id_secciones,
  sec.descripcion seccion,
sec.consecutivo e_consec_seccion,
  eq.id_equipos id_equipo,
  eq.descripcion equipo,
eq.codigo_empresa e_codigo_empresa,
eq.id_fabricante,
  eq.consecutivo e_consec_equipo,

  com.id_componentes id_componente,
  com.descripcion componente,
  com.consecutivo c_consec_componente,
 com.tempmaxima c_temp_maxima, 
com.id_fabricante com_fabricante,
rc.id_rutas,

  meca.id_mecanismos id_mecanismo,
  meca.descripcion mecanismo,
  meca.qr m_qr,
 meca.id_componente m_id_componente,
  meca.consecutivo m_consec_mecanismo,
  '' as mover_componente

FROM
  equipos eq
INNER JOIN
  componentes com ON eq.id_equipos = com.id_equipos
INNER JOIN
  mecanismos meca ON meca.id_componente= com.id_componentes
INNER JOIN
  secciones sec ON eq.id_secciones = sec.id_secciones
INNER JOIN
  plantas pl ON sec.id_planta = pl.id_planta
LEFT JOIN
 rutas_componentes rc ON rc.id_componentes=com.id_componentes
";
if(!empty($buscar)){
	 $sql.=" WHERE upper(meca.descripcion) LIKE '%".$buscar."%'";
}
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
                                            <td align="center">'.mb_convert_encoding($Detalle['fecha_prog'], 'UTF-8', 'ISO-8859-1').'</td>
                                            <td align="center">'.mb_convert_encoding($Detalle['seccion'], 'UTF-8', 'ISO-8859-1').'</td>
                                            <td align="center">'.mb_convert_encoding($Detalle['equipo'], 'UTF-8', 'ISO-8859-1').'</td>
                                            <td align="center">'.mb_convert_encoding($Detalle['e_codigo_empresa'], 'UTF-8', 'ISO-8859-1').'</td>
                                            <td align="center">'.mb_convert_encoding($Detalle['componente'], 'UTF-8', 'ISO-8859-1').'</td>
                                            <td align="center">'.mb_convert_encoding($Detalle['c_codigo_empresa'], 'UTF-8', 'ISO-8859-1').'</td>
                                            <td align="center">'.mb_convert_encoding($Detalle['mecanismo'], 'UTF-8', 'ISO-8859-1').'</td>
                                            <td align="center">'.mb_convert_encoding($Detalle['m_codigo_empresa'], 'UTF-8', 'ISO-8859-1').'</td>
                                            <td align="center">'.mb_convert_encoding($Detalle['metodo'], 'UTF-8', 'ISO-8859-1').'</td>
                                            <td align="center">'.mb_convert_encoding($Detalle['tareas'], 'UTF-8', 'ISO-8859-1').'</td>
                                            <td align="center">'.mb_convert_encoding($Detalle['puntos'], 'UTF-8', 'ISO-8859-1').'</td>
                                            <td align="center">'.mb_convert_encoding($Detalle['lubricante'], 'UTF-8', 'ISO-8859-1').'</td>
                                            <td align="center">'.mb_convert_encoding($Detalle['cantidad'], 'UTF-8', 'ISO-8859-1').'</td>
                                            <td align="center">'.mb_convert_encoding($Detalle['unidad'], 'UTF-8', 'ISO-8859-1').'</td>
                                            <td align="center">'.mb_convert_encoding($Detalle['observaciones_ejec'], 'UTF-8', 'ISO-8859-1').'</td>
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