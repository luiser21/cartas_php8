<?php
class Leerqr extends crearHtml{
    
    public $_titulo = 'ADMINISTRAR TABLA LEER QR';
    public $_subTitulo = '';
    public $_datos = '';
    public $Table = 'plantas';
    public $PrimaryKey = 'id_planta';
    
    
    
   function Contenido(){
         $html='<section class="main-content-wrapper">
            <div class="pageheader">
                <h1>'.$this->_titulo.'</h1>
                <p class="description">'.$this->_subTitulo.'</p>
                <div class="breadcrumb-wrapper hidden-xs">
                    <span class="label">Estas Aqu�:</span>
                    <ol class="breadcrumb">
                        <li class="active">Administrar QR</li>
                    </ol>
                </div>
            </div>
            
            <div class="col-md-8">
                       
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
        $sql = 'DELETE  P, S, E, C, M, MM FROM plantas P 
                LEFT JOIN secciones S ON S.id_planta = P.id_planta
                LEFT JOIN equipos E ON E.id_secciones = S.id_secciones
                LEFT JOIN componentes C ON C.id_equipos = E.id_equipos
                LEFT JOIN mecanismos M ON M.id_componente = C.id_componentes
                LEFT JOIN mec_met MM ON MM.id_mecanismos = M.id_mecanismos
                WHERE P.id_planta = ' .  $this->_datos;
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
        $sql = 'SELECT t.`descripcion`, `codigo_empresa`, `consecutivo`, ubicacion, '.$editar.','.$eliminar.' FROM '.$this->Table.' t
          WHERE t.activo = 1';
        
        $datos = $this->Consulta($sql,1); 
        if(count($datos)){
            $_array_formu = $this->generateHead($datos);
            $this->CamposHead = ( isset($_array_formu[0]) && is_array($_array_formu[0]) )? $_array_formu[0]: array();
            
            // Usamos output buffering para evitar errores por comillas en JS/HTML
            ob_start();
            ?>
            <div class="row">
              <div class="container" id="QR-Code">
                <div class="panel panel-info">
                  <div class="panel-heading">
                    <div class="navbar-form navbar-right">
                      <a href="../qrcode-reader-master/examples/index.php?ot_detalle=<?php echo isset($_GET['ot_detalle'])?htmlspecialchars($_GET['ot_detalle']):''; ?>">
                        <img src="../Imagenes/iphone.png" alt="Leer CodeQR con Iphone" style="width: 40px; height: 40px;">
                      </a>

                      <select class="form-control" id="camera-select"></select>
                      <div class="form-group">
                        <button title="Decode Image" class="btn btn-default btn-sm" id="decode-img" type="button" data-toggle="tooltip"><span class="glyphicon glyphicon-upload"></span></button>
                        <button title="Image shoot" class="btn btn-info btn-sm disabled" id="grab-img" type="button" data-toggle="tooltip"><span class="glyphicon glyphicon-picture"></span></button>
                        <button title="Play" class="btn btn-success btn-sm" id="play" type="button" data-toggle="tooltip"><span class="glyphicon glyphicon-play"></span></button>
                        <button title="Pause" class="btn btn-warning btn-sm" id="pause" type="button" data-toggle="tooltip"><span class="glyphicon glyphicon-pause"></span></button>
                        <button title="Stop streams" class="btn btn-danger btn-sm" id="stop" type="button" data-toggle="tooltip"><span class="glyphicon glyphicon-stop"></span></button>
                      </div>
                    </div>
                  </div>

                  <div class="panel-body text-center">
                    <div class="col-md-6">
                      <div class="well" style="position: relative;display: inline-block;">
                        <canvas width="320" height="240" id="webcodecam-canvas"></canvas>
                        <div class="scanner-laser laser-rightBottom" style="opacity: 0.5;"></div>
                        <div class="scanner-laser laser-rightTop" style="opacity: 0.5;"></div>
                        <div class="scanner-laser laser-leftBottom" style="opacity: 0.5;"></div>
                        <div class="scanner-laser laser-leftTop" style="opacity: 0.5;"></div>
                      </div>
                    </div>

                    <div class="col-md-6">
                      <div class="thumbnail" id="result">
                        <div class="well" style="overflow: hidden;">
                          <img width="320" height="240" id="scanned-img" src="">
                        </div>
                        <div class="caption">
                          <h3>Scanned result</h3>
                          <p id="scanned-QR"></p>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              </div>

              <!-- scripts -->
              <script type="text/javascript" src="../webcodecamjs-master/js/filereader.js"></script>
              <script type="text/javascript" src="../webcodecamjs-master/js/qrcodelib.js"></script>
            <?php
            // carga específica según ot_detalle
            if(isset($_GET['ot_detalle']) && $_GET['ot_detalle']==1){
                ?>
                <script type="text/javascript" src="../webcodecamjs-master/js/webcodecamjs_ot_detalle.js?v=<?php echo time(); ?>"></script>
                <script type="text/javascript" src="../webcodecamjs-master/js/main.js"></script>
                <?php
            } else {
                ?>
                <script type="text/javascript" src="../webcodecamjs-master/js/webcodecamjs.js?v=<?php echo time(); ?>"></script>
                <script type="text/javascript" src="../webcodecamjs-master/js/main.js"></script>
                <script type="text/javascript">
                (function(){
                    try{
                        var decoder = new WebCodeCamJS("#webcodecam-canvas");
                        decoder.buildSelectMenu("#camera-select", "environment|back|front").init({
                            resultFunction: function(result) {
                                console.log("QR leido:", result.format, result.code);
                                document.getElementById("scanned-QR").innerText = result.code;
                                document.getElementById("scanned-img").src = "";
                            }
                        });

                        document.getElementById("play").addEventListener("click", function(){ decoder.play(); }, false);
                        document.getElementById("pause").addEventListener("click", function(){ decoder.pause(); }, false);
                        document.getElementById("stop").addEventListener("click", function(){ decoder.stop(); }, false);

                        var sel = document.getElementById("camera-select");
                        sel.addEventListener("change", function(){
                            decoder.stop();
                            decoder.buildSelectMenu("#camera-select").init();
                            decoder.play();
                        }, false);

                        setTimeout(function(){
                            try{ decoder.play(); }catch(e){ console.warn("No se pudo iniciar auto-play de cámara:", e); }
                        }, 500);

                    }catch(e){
                        console.error("Error iniciando WebCodeCamJS:", e);
                        alert("Error inicializando la cámara. Revisa la consola para más detalles.");
                    }
                })();
                </script>
                <?php
            }

            echo '</div>'; // cierra row/container
            $tablaHtml = ob_get_clean();

            if($this->_datos=='r')  echo $tablaHtml;
            else    return $tablaHtml;

        }else{
            $tablaHtml = '<div class="col-md-8">No hay datos</div>';
            if($this->_datos=='r')  echo $tablaHtml;
            else    return $tablaHtml;
        }
    }   
}
?>