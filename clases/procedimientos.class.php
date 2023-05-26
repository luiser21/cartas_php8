<script>
function fn_generar_pdf(id,f,formulario){
		window.open("pdf.php?id_procedimiento=" + id, '_blank');
		
}
function recargaDatos(formulario,Busqueda=''){
    if(formulario){
        var datos = $('#'+formulario).serializeArray();
    }else{
        var datos = '';
    }
    $.post(file,{ 'process':'tablaDatos', 'd':'r','m':datos},function(r){
        $('.recargaDatos').html(r);
        //j = $('#tablaDatos').dataTable();
        var table = $('#tablaDatos').DataTable();
        if(Busqueda != ''){
            $('.dataTables_filter input').val(Busqueda);
            table.search( Busqueda ).draw();
        }
    });
}
function fn_eliminar(id,f,formulario){
    
    if( confirm('¿ Realmentte desea eliminar este item? ') ){
        $.post(f, { 'process':'runEliminar', 'd':id},function(r){
            
            $("#Resultado").fadeIn(3000).html(r.Mensaje);
            if(r.Codigo == 99){
                jQuery("#Resultado").addClass('alert alert-danger alert-dismissable');
                return false;
            }else{
                jQuery("#Resultado").removeClass('alert alert-danger alert-dismissable');
                jQuery("#Resultado").addClass('alert alert-success alert-dismissable');
            }
            
        },'json').done(recargaDatos(formulario));
    }
  
}
function efectoPanel(panel){
        $("."+panel).fadeOut("slow");
        $("."+panel).fadeIn(1000);
}
function fn_editar(id,f){
    
    efectoPanel('panelCrear');
    if($('#guardarImagen').length){
        var text = $("#guardarImagen").html();
    }
    else if($("#guardarCurso").length){
        var text = $("#guardarCurso").html();
    }
    else{
        var text = $("#guardaMecMet").html();
    }
    
    $(".btn-primary").html( text.replace('Guardar','Editar') );
   if ( $("#limpiarForm").length < 1 ) {
        $(".btn-primary").after(' <input type="button" style="display:none" id="limpiarForm" class="btn btn-primary" value="Registro Nuevo" onclick="fn_limpiarForm()" />');
    }
    $("#limpiarForm").fadeIn(3000);
    
    $.post(f, { 'process':'getDatos', 'd':id},function(res){ 
        if(ckeditor != '')
            CKEDITOR.instances.descripcionC.setData(res.descripcionCapitulo);
        for( campo in res){
            var tmp = campo.toLowerCase();                                    
            if( $('#'+campo).length > 0)
                $('#'+campo).val($.trim(res[campo]));
        }
    }, 'json');
    
}
</script><?php
class Procedimientos extends crearHtml{
    
    public $_titulo = 'ADMINISTRAR TABLA PROCEDIMIENTOS';
    public $_subTitulo = 'Crear Procedimientos';
    public $_datos = '';
    public $Table = 'procedimientos';
    public $PrimaryKey = 'id_procedimiento';
    
    
    
   function Contenido(){
         $html='<section class="main-content-wrapper">
            <div class="pageheader">
                <h1>'.$this->_titulo.'</h1>
                <p class="description">'.$this->_subTitulo.'</p>
                <div class="breadcrumb-wrapper hidden-xs">
                    <span class="label">Estas Aquí:</span>
                    <ol class="breadcrumb">
                        <li class="active">Administrar Procedimientos</li>
                    </ol>
                </div>
            </div>
            
            <div class="col-md-8">
                        <div class="panel panel-default panelCrear">
                            <div class="panel-heading">
                                <h3 class="panel-title">PROCEDIMIENTOS</h3>
                                <div class="actions pull-right">
                                    <i class="fa fa-expand"></i>
                                    <i class="fa fa-chevron-down"></i>
                                    <i class="fa fa-times"></i>
                                </div>
                            </div>
                            <div class="panel-body">
                                <form id="formCrear" role="form" method="post" action="guardapdf.php" enctype="multipart/form-data">
                                    <div class="form-group">
                                        <label for="nombre">Nombre Procedimiento:</label>
                                        '.                                        
                                        $this->create_input('text','descripcion','descripcion','Nombre del procedimiento',false,'form-control required').
                                        $this->create_input('hidden',$this->PrimaryKey,$this->PrimaryKey,false,'0').
                                        $this->create_input('hidden','id_usuario','id_usuario',false,$_SESSION['id_usuario']).
                                        '                                        
                                    </div>
                                    <div class="form-group">
                                        <label for="id_cursos">Codigo Procedimiento:</label>
                                        '.$this->create_input('text','codigo_procedimiento','codigo_procedimiento','Codigo del procedimiento',false,'form-control required').'
                                        
                                    </div> 
									<div class="form-group">
    							      <label class="col-sm-2 control-label">Archivo</label>    							   
    							     	<input type="file" class="form-control required" accept=".pdf" id="archivo[]" name="archivo[]" multiple="" onchange="controlpdf(this)">
    							    </div>
                                   '; 
                                    if(	$_SESSION["tipo_usuario"]<>3){
                                         $html.='<button type="submit" id="guardarImagen" class="btn btn-primary">Guardar Procedimiento</button>';
                                    }
                                    $html.='<div id="Resultado" style="display:none">RESULTADO</div>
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
    
    function guardarDatos(){
        $this->runActualizar();        
    }

    function fn_guardar(){
        $this->runActualizar();
    }
    
    function runEliminar(){
        $_respuesta = array('Codigo' => 99, "Mensaje" => 'Registro Eliminado con exito');
        $sql = 'DELETE  FROM procedimientos WHERE id_procedimiento = ' .  $this->_datos;
        try{
        $this->QuerySql($sql);
        }catch (exception $e) {
            $_respuesta = array('Codigo' => 99, "Mensaje" => $e->getMessage());
        }
        print_r(json_encode($_respuesta));
    }
    
    function fn_editar(){
        
    }
    
    function getDatos(){
        $res = $this->Consulta('SELECT * FROM '.$this->Table .' WHERE '.$this->PrimaryKey.' = '.$this->_datos);
        $resultado = $res[0];
        
        print_r( json_encode( $resultado ) );
    }
    
    function _mostrar(){
      /**  $this->arrCss = array('./css/misDatos.css','./css/theme.blue.css');
        $this->arrJs = array('./js/jsCrud.js');*/
        $html = $this->Cabecera();
        $html .= $this->contenido();
      //  $html .= $this->tablaDatos();
        $html .= $this->Pata();
        echo $html;
    }
    
    function tablaDatos(){

        $editar = $this->Imagenes($this->PrimaryKey,0);
        $eliminar = $this->Imagenes($this->PrimaryKey,1);
		$archivo = $this->Imagenes($this->PrimaryKey,14);
        $sql = 'SELECT t.descripcion, codigo_procedimiento,'.$archivo.','.$eliminar.' FROM '.$this->Table.' t
          WHERE t.activo = 1';
        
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
    		$tablaHtml .= $this->print_table($_array_formu, 5, true, 'table table-striped table-bordered',"id='tablaDatos'");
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