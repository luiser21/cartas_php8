<?php
class ejecutarWork{

	public $arrOts = array();
	public $clientews = '';
	public $objDB400 = false;
	public $objGestion = false;
	public $objMonitoreo = false;
	public $linkArchivo = false;
	public $ejecutar = false;
	public $objWfm = false;
	public $objOps = false;
	public $file='';
	public $orden = '';
	public $tipoOrden = '';
	public $actividadesAso;
	public $horaIni;
	public $horaFin;
	public $idAgenda=0;
	public $codigoActividad;
	public $notasCierre;
	public $queryFacturas = false;
	
	function ejecutar(){
		$this->iniciar();
		$this->getOts();
		$this->iniciaSoap();
		$this->verificaEstado();
	}
	
	function iniciar(){
		$this->objDB400 = new GestionBD('AS400');
		$this->objGestion = new GestionBD('AGENDAMIENTO');
		$this->objMonitoreo = new GestionBD('MONITOREO');	
		$this->objWfm = new GestionBD('WFMPRD');	
		$this->objOps = new GestionBD('OPS');	
	}	
	/**
     * Hitss Colombia
     * ejecutarWork::formateaRtaRest
     * Descripcion: cambia la respuesta del REST API para que coincida a la del SOAP, para que el 
     * resto del cÃƒÂ³digo no se vea afectado.
     * @access public
     * @param array
     * @author  Gustavo Bocanegra <gustavo.bocanegrav@claro.com.co>
     * @copyright: Copyright (c) 2020 Claro Colombia.
     * @version 1.0 18/01/2021
     * @return String
     *
    **/
    function formateaRtaRest($response)
    {
        $items             = !empty($response['items'])?$response['items']:'';
        $respuestaDepurada = array();

        foreach ($items as $key => $value) {

            if($value['activityType']!='SP' && $value['activityType']!='SUP' && $value['activityType']!='BL'
               &&$value['status']!='cancelled'&&$value['status']!='pending'&&$value['status']!='notdone'
               &&$value['status']!='suspended'){
                    $respuestaDepurada = $value;
                }
        }

        $respuestaFormateada = (object)array(
                               'activity_list'=>(object)array(
                                   'total'=> 1,
                                   'activities'=>(object)array(
                                             'activity'=>(object)array(
                                                         'properties'=>array(
                                                         '0'=>(object)array(
                                                              'name' =>'activity_notes',
                                                              'value'=>$respuestaDepurada['activity_notes']),
                                                         '1'=>(object)array(
                                                              'name' =>'status',
                                                              'value'=>$respuestaDepurada['status']),
                                                         '2'=>(object)array(
                                                              'name' =>'resource_id',
                                                              'value'=>$respuestaDepurada['resourceId']),
                                                         '3'=>(object)array(
                                                             'name' =>'XA_CodigoCausa3',
                                                             'value'=>$respuestaDepurada['XA_CodigoCausa3']),
                                                         '4'=>(object)array(
                                                             'name' =>'XA_ActividadesAsociadasReportadas_Manage',
                                                             'value'=>$respuestaDepurada['XA_ActividadesAsociadasReportadas_Manage']),
                                                         '5'=>(object)array(
                                                              'name' =>'closure_notes',
                                                              'value'=>$respuestaDepurada['closure_notes']),
                                                         '6'=>(object)array(
                                                              'name' =>'start_time',
                                                              'value'=>$respuestaDepurada['startTime']),
                                                         '7'=>(object)array(
                                                              'name' =>'end_time',
                                                              'value'=>$respuestaDepurada['endTime']),
                                                         '8'=>(object)array(
                                                              'name' =>'worktype',
                                                              'value'=>$respuestaDepurada['activityType']),
                                                         '9'=>(object)array(
                                                              'name' =>'appt_number',
                                                              'value'=>$respuestaDepurada['apptNumber']),
                                                         '10'=>(object)array(
                                                              'name' =>'A_IDAliado',
                                                              'value'=>$respuestaDepurada['A_IDAliado'])
                                                                   )))));

        return $respuestaFormateada;

    }

   /**
     * Hitss Colombia
     * ejecutarWork::   
     * Descripcion: 
     * @access public
     * @param array
     * @author  Gustavo Bocanegra <gustavo.bocanegrav@claro.com.co>
     * @copyright: Copyright (c) 2020 Claro Colombia.
     * @version 1.0 06/01/2021
     * @return String
     *
    **/
    function searchForActivities($param,$ot,$activitiyd,$coordx,$coordy,$cuenta,$ordentoa)
    {
       
    echo   $apptNumber=$ot.'_O_CO_'.$coordy;

        $parametrosGet = array('searchInField'=>'apptNumber',
                               'searchForValue'=>$param['apptNumber'],
                               'dateFrom'=>$param['date_from'],
                               'dateTo'=>$param['date_to'],
                               'fields'=>'resourceId,status,A_IDAliado,activityType,apptNumber,activityId,startTime,endTime,closure_notes,XA_CodigoCausa3,activity_notes,XA_ActividadesAsociadasReportadas_Manage'
                               );
        
        $Query = "SELECT UAGLAT, UAGLON
                                FROM CABLEDTA.UNITADDL
                                INNER JOIN CABLEDTA.UNITMSTR ON UAAKYÑ= UNAKYÑ
                                INNER JOIN CABLEDTA.SUBSMSTR ON UNAKYÑ= SUAKYÑ
                                WHERE SUACCT  = '".$cuenta."'";
        $this->objDB400->ConsultaArray(mb_convert_encoding($Query), 'UTF-8', 'ISO-8859-1');
        imprimir($this->objDB400->datos);
        if ($this->objDB400->datos <> array()) {
            if(is_numeric(trim($this->objDB400->datos[0]['UAGLAT'])) && is_numeric(trim($this->objDB400->datos[0]['UAGLON']))){
                $coordx=trim($this->objDB400->datos[0]['UAGLON']);
                $coordy=trim($this->objDB400->datos[0]['UAGLAT']);
            }
        }
        $postFieldsRest = array(
            'updateParameters'=>array(
                'identifyActivityBy' => 'activityId',
                'ifInFinalStatusThen' => 'doNothing'
            ),
            'activities'=>array(
                array(
                    'activityId' => $ordentoa,
                    'apptNumber' =>$apptNumber,
                    'longitude' => $coordx,
                    'latitude' => $coordy
                )
            )
        );
      //  IMPRIMIR($postFieldsRest);EXIT; 
      /*  
        $appnumber=explode('_',$this->requestService['activities'][0]['apptNumber']);
        $requestProper['trace']=true;
        $requestProper['appt_number']=$apptNumber;
        $requestProper['account']=$cuenta;
        $url = WebservicesModel::getURLbyDescription('REFRESHOT')['URL'];
        $respRestRefreshot= ApiRest::PUT_REFRESHOT($url,$requestProper);
        imprimir($requestProper);
        $response           =  json_decode($respRestRefreshot,true);
      */  
        
        
        $infoWS             = WebservicesModel::findOneByDescriptionMethod('REAGENDAR');
        $infoWS['URL']      = $infoWS['URL'].$infoWS['NAME'];
        imprimir($postFieldsRest);
        $respRestActualizar = ApiRest::POST($infoWS['URL'],$postFieldsRest);
        $response           =  json_decode($respRestActualizar,true);
        
      //  $response           = $this->formateaRtaBulkUpdate($response);
         /*
        $infoWS = WebservicesModel::findOneByDescriptionMethod('SEARCH_ACTIVITY');
        $infoWS['URL']=$infoWS['URL'].$infoWS['NAME'].'?'.http_build_query($parametrosGet);
     
        $respRestSearchActivity = ApiRest::GET($infoWS['URL']);
        
        $response =  json_decode($respRestSearchActivity,true);*/
        imprimir($response);
      //  exit;
      //  $response = $this->formateaRtaRest($response);

        return $response;
    }

	function verificaEstado(){
		$fecha2=date('Y/m/d'); 
		$nuevafecha = strtotime ( '-16 day' , strtotime ( $fecha2 ) ) ;
		$nuevafecha = date ( 'Y/m/d' , $nuevafecha );
		$fecha=$nuevafecha;
		if($this->ejecutar){
			//imprimir($this->arrOts);
			$total = count($this->arrOts);
			
			$y=1;
			$this->file = fopen("ABIERTARR.txt", "w+");	
			$this->file3 = fopen("ACTIVIDADES_OFSC_".date("d-m-Y").".txt", "a+");				
			$this->file2 = fopen("RAZONNOFACTURA.txt", "w+");				
			foreach($this->arrOts as $i => $ot){
			    	echo PHP_EOL;
					echo PHP_EOL;
					$this->consultaNotas($ot['OT'],$this->getCuenta($ot['OT']),$ot['TIPO'],$ot['DIAAGENDA'],$ot['ID_ORDEN'],$ot['IDALIADO'],0,$ot['ID_TT'],$ot['ORDEN_TOA']);	
					echo  'Proceando OT : '.$y.' - de - '.$total.PHP_EOL;
					echo PHP_EOL;
					echo PHP_EOL;
					$y++;
			}
				fclose($this->file);
				fclose($this->file2);
				fclose($this->file3);
			
		}else{
			echo 'No hay registros suficientes para iniciar ejecuciÃ³n.'.PHP_EOL;
		}
		$fecha=date('Y/m/d'); 
		echo 'Inicia envio de correo <br>';
		$Body="<div style='font-size:18px; color: #FF0000;'>
					<p align='center' class='Estilo1'>								
					FINALIZO TAREA WORKARROUND OPS-WFM CUENTA CUENTA<P>
					<P>Se finalizo el proceso con  </p> ".$total." ordenes procesadas del dia $fecha.
				</div><div style='width: 640px; font-family: Arial, Helvetica, sans-serif; font-size: 13px;'></div>";
		$HTML = true;
		$CCArray = array();
		$CCOArray = array();
		$Attachment = array('xx'=>'ABIERTARR.txt','xxx'=>'RAZONNOFACTURA.txt');
		
		//EnviarCorreo("goss_sop_fija_n3@claro.com.co",array('luis.cardenas@claro.com.co', 'agustin.martinezg@claro.com.co'),'FINALIZO TAREA WORKARROUND OPS-WFM CUENTA CUENTA',$Body,$HTML, $CCArray, $CCOArray,$Respuesta="", $Attachment); 
	}
	function getCuenta($ot){
		$sql = "SELECT DISTINCT MA.CUENTA FROM MGW_AGENDA MA
				INNER JOIN MGW_ORDEN  MO ON MA.ID_ORDEN = MO.ID_ORDEN 
				WHERE MO.ORDEN = '".$ot."'"; 
		$this->objGestion->consultaArray($sql);		
		return $this->objGestion->datos[0]['CUENTA'];		
				
	}
	
	function getOts(){
		
		$fecha2=date('Y/m/d'); 
		$nuevafecha = strtotime ( '-17 day' , strtotime ( $fecha2 ) ) ;
		$nuevafecha = date ( 'Y/m/d' , $nuevafecha );
		$fecha=$nuevafecha;
		$fecha='2022/05/18';
		$fecha2='2022/05/20';  
		echo $fecha.'  ';
		 $sql="SELECT DISTINCT O.ORDEN as OT, A.ORDEN_TOA,O.ID_TIPO_ORDEN as TIPO,TO_CHAR(A.DIAAGENDA, 'YYYY-MM-DD') AS DIAAGENDA,A.ID_ORDEN,A.IDALIADO,A.ID_TT 
				  FROM MGW_AGENDA A 
				  INNER JOIN MGW_ORDEN O ON O.ID_ORDEN = A.ID_ORDEN 
				  WHERE (A.DIAAGENDA BETWEEN TO_DATE ('$fecha :00:00', 'YYYY/MM/DD:HH24:MI') AND TO_DATE ('$fecha2 :23:59', 'YYYY/MM/DD:HH24:MI')
						OR A.HORA_LLEGADA BETWEEN TO_DATE ('$fecha :00:00', 'YYYY/MM/DD:HH24:MI') AND TO_DATE ('$fecha2 :23:59', 'YYYY/MM/DD:HH24:MI'))
						AND O.ORDEN IN (353740980,
353677891,
353473139,
353585546,
353824751,
353825004,
353772067,
353779382,
353645818,
353817953,
353750270,
353830504,
353782103,
353760357,
353831239,
353833624,
353586530,
353586525,
353474095,
353473969,
353827843,
353831471,
353814688,
353830378,
353435975,
353354513,
353829788,
353651332,
353651332,
353747955,
353830541,
353767286,
353471091,
353792964,
353819854,
353772122,
353010840,
353458678,
353780127,
353827401,
353798328,
353690829,
353830052,
353732535,
353779163,
353630665,
353694402,
353647050,
353831213,
353830970,
353807081,
353827661,
353833813,
353826262,
353828988,
353746641,
353623600,
353815126,
353817010,
353827137,
353779871,
353787707,
353687127,
353797704,
353829322,
353776824,
353829792,
353796655,
353827817,
353720299,
353720299,
353720299,
353765973,
353761362,
353833971,
353826444,
353830537,
353654520,
353790906,
353805705,
353774469,
353804092,
353704399,
353805931,
353737834,
353770234,
353829393,
353808893,
353738055,
353762500,
353761030,
353758710) 
ORDER BY O.ORDEN";   
		
		 
		// imprimir( $this->arrOts);
		
		 
		 
		 
		 $this->objWfm->consultaArray($sql);
		$this->arrOts = $this->objWfm->datos;
		$cantidad = count($this->arrOts);
		imprimir( $this->arrOts);
		$this->ejecutar = true;
		echo  'Registros: '.$cantidad.PHP_EOL;
		
		
		
		
		
	}
	
	function iniciaSoap(){
	
	$sql = "select url from webservices where idws = 272";
	$this->objGestion->consultaArray($sql);
	//imprimir($this->objGestion->datos[0]['URL']);
	$this->clientews = new SoapClient ( $this->objGestion->datos[0]['URL'], array('style'    =>  SOAP_RPC,'use' =>  SOAP_ENCODED));
	$WebService = traerWS('LIST LLAMADAS');
	$this->clientewsLls = new SoapClient ( $WebService['WEBSERVICES'], array('style'    =>  SOAP_RPC,'use' =>  SOAP_ENCODED));
	$sql = "select url from webservices where idws = 2";
	$this->objGestion->consultaArray($sql);
	$this->clientewsPCMl = new SoapClient($this->objGestion->datos[0]['URL'], array('style'    =>  SOAP_RPC,'use' =>  SOAP_ENCODED));
	//$WebService2 = traerWS('UPD NOTA CLIENT');
	//$this->WsSubscriber = new Client_SubscriberManagament($WebService2['WEBSERVICES']) ;
	
	}
	
	function consultaNotas($ot,$cuenta,$tipo,$diaagenda,$id_orden,$idaliado,$notas=0,$id_tt,$actvityid){
		
		try{ 
			/*$this->orden = $ot;
			if($tipo=='L'){
				$ot_4digitos=$ot.'_L_CO_';
			}else{
				$ot_4digitos=$ot.'_O_CO_';
			}
			$ot_4digitos=$ot_4digitos.$id_tt;
			imprimir($ot_4digitos);
			//$this->consultaOrden();		
			$bandera_N=false;
			echo "Procesando $ot ". PHP_EOL;
			$bandera=false;
			$bandera2=false;		
			$fecha=date('Y/m/d');
		  	//$nuevafecha_eta = strtotime ( '-19 day' , strtotime ( $fecha ) ) ;		
		    // $nuevafecha_eta = date ( 'Y-m-d' , $nuevafecha_eta );
		    $nuevafecha_eta=$diaagenda;
			$fecha_eta=date('Y-m-d');
			*/
			
			 $parametrosRestApi = array('date_from' =>'',
                                       'date_to'   =>'',
                                       'apptNumber'=>''
                                 );
			
			
			// llamado REST API search for activities
			 $data = $this->searchForActivities($parametrosRestApi,$ot,$id_orden,$idaliado,$id_tt,$cuenta,$actvityid);
           
            /*
			//imprimir($data->activity_list);//exit;	
			if(isset($data->activity_list->activities->activity->properties)){		
				$data2 = obj2Array($data->activity_list->activities->activity->properties);
				if($data->activity_list->activities->activity->properties[array_search('status',array_column($data2,'name'))]->value == 'cancelled'){
					$actualizaAgenda="UPDATE MGW_AGENDA SET ID_ESTADO_AGENDA=3 WHERE ID_AGENDA =".$this->idAgenda;
					$this->objWfm->Consulta($actualizaAgenda);
				}
				if($tipo=='L'){	
					if(isset($data->activity_list->activities->activity->properties[array_search('status',array_column($data2,'name'))]->value) && 
						$data->activity_list->activities->activity->properties[array_search('status',array_column($data2,'name'))]->value == 'completed' && 
						isset($data->activity_list->activities->activity->properties[array_search('XA_CodigoCausa3',array_column($data2,'name'))]->value) &&
						isset($data->activity_list->activities->activity->properties[array_search('XA_ActividadesAsociadasReportadas_Manage',array_column($data2,'name'))]->value)
						&&
						($data->activity_list->activities->activity->properties[array_search('worktype',array_column($data2,'name'))]->value<>'SP' &&
						$data->activity_list->activities->activity->properties[array_search('worktype',array_column($data2,'name'))]->value<>'SUP' &&
						$data->activity_list->activities->activity->properties[array_search('worktype',array_column($data2,'name'))]->value<>'BL')
						){
						echo "<br> opcion 1 para LLAMADAS: <br>";
						$notasCierre=$data->activity_list->activities->activity->properties[array_search('closure_notes',array_column($data2,'name'))]->value;
						$Movil = $data->activity_list->activities->activity->properties[array_search('resource_id',array_column($data2,'name'))]->value;
						$Aliado_ACTI = $data->activity_list->activities->activity->properties[array_search('A_IDAliado',array_column($data2,'name'))]->value;
						$Razon = $data->activity_list->activities->activity->properties[array_search('XA_CodigoCausa3',array_column($data2,'name'))]->value;								
						$this->formateaActividades($data->activity_list->activities->activity->properties[array_search('XA_ActividadesAsociadasReportadas_Manage',array_column($data2,'name'))]->value,$ot,$tipo,$Razon);					
						$this->horaIni = $data->activity_list->activities->activity->properties[array_search('start_time',array_column($data2,'name'))]->value;
						$this->horaFin = $data->activity_list->activities->activity->properties[array_search('end_time',array_column($data2,'name'))]->value;			
						$Movil = $this->getDatosBasicos($Movil,$idaliado,$id_orden,$Aliado_ACTI);
						$this->cerrarLlamada($ot,ltrim($Movil,'00'),$Razon,$cuenta,$notasCierre,$tipo);
						
					}
				}
				if($tipo=='O'){				
					if(isset($data->activity_list->activities->activity->properties[array_search('status',array_column($data2,'name'))]->value) && 
						$data->activity_list->activities->activity->properties[array_search('status',array_column($data2,'name'))]->value == 'completed' &&
						isset($data->activity_list->activities->activity->properties[array_search('XA_ActividadesAsociadasReportadas_Manage',array_column($data2,'name'))]->value)
						&&
						($data->activity_list->activities->activity->properties[array_search('worktype',array_column($data2,'name'))]->value<>'SP' &&
						$data->activity_list->activities->activity->properties[array_search('worktype',array_column($data2,'name'))]->value<>'SUP' &&
						$data->activity_list->activities->activity->properties[array_search('worktype',array_column($data2,'name'))]->value<>'BL')
						){	
						echo "<br> opcion 2 para ORDENES: <br>";
						$Movil = $data->activity_list->activities->activity->properties[array_search('resource_id',array_column($data2,'name'))]->value;
						$Aliado_ACTI = $data->activity_list->activities->activity->properties[array_search('A_IDAliado',array_column($data2,'name'))]->value;
						$Razon = 'N/A';	
						$notasCierre=$data->activity_list->activities->activity->properties[array_search('closure_notes',array_column($data2,'name'))]->value;
						$this->formateaActividades($data->activity_list->activities->activity->properties[array_search('XA_ActividadesAsociadasReportadas_Manage',array_column($data2,'name'))]->value,$ot,$tipo,$Razon);					
						$this->horaIni = $data->activity_list->activities->activity->properties[array_search('start_time',array_column($data2,'name'))]->value;
						$this->horaFin = $data->activity_list->activities->activity->properties[array_search('end_time',array_column($data2,'name'))]->value;			
						$Movil = $this->getDatosBasicos($Movil,$idaliado,$id_orden,$Aliado_ACTI);
						$this->cerrarLlamada($ot,ltrim($Movil,'00'),$Razon,$cuenta,$notasCierre,$tipo);
					
					}
				}
			}
			if(!isset($data->activity_list->activities->activity->properties) ){
				echo 'NO SE ENCONTRO'.PHP_EOL;
			}
			*/
		}catch (Exception $e) {
			/*if($notas==0){
				$this->consultaNotas($ot,$cuenta,$tipo,$diaagenda,$id_orden,$idaliado,1);
			}else{			
				echo 'Error LLamando eta => '.$e->getMessage();
			}*/
		    echo 'Error LLamando eta => '.$e->getMessage();
		}	
			
			
	}
	
	
	function getTecnico($tecnico){
		$sql = "select codigo_sap from MGC_DATOS_MOVIL WHERE cedula = ".$tecnico ;
		$this->objGestion->consultaArray($sql);
		return $this->objGestion->datos[0]['CODIGO_SAP'];
	}
	
	function cerrarLlamada($OT,$Movil,$Razon,$cuenta,$notasCierre,$tipo){	
			$fecha=date('Y/m/d'); 
			$this->tipoOrden = $tipo;
		try{
			switch ($this->tipoOrden ) {
				 case 'L':
					$token= $this->generarTokenConsumoWs("queryServiceCallOp");					
					$responseObject	 = array();				
					$aParametros = array("request" =>
							array(
								'aplicacion' => 'WS', // Esto se debe migrar a constante
								'proceso' => 'QUERY', // Esto se debe migrar a constante
								'rolUsuario' => 'sistemas', // Esto se debe migrar a constante
								'serviceCallNumber' => $OT,
								'sesionUserId' => 123456788, // Esto se debe migrar a constante
								'usuario' => 'movilidad' // Esto se debe migrar a constante
								 ), "verificacion"=>$token
						   );
					$responseObject = $this->clientewsLls->queryServiceCallOp($aParametros);	
					
					if($responseObject->return->statDispatch=='C'){						
						echo "Completada ".$OT.PHP_EOL;
						$this->setFacturacion();
						echo "<br> Facturada: ".$OT.'<br>';	
						
					}elseif($responseObject->return->statDispatch=='X'){
						echo "<br> CANCELADA EN RR: ".$OT.'<br>';	
						$actualizaAgenda="UPDATE MGW_AGENDA SET ID_ESTADO_AGENDA=3 WHERE ID_AGENDA =".$this->idAgenda;
						try{							
							$this->objWfm->Consulta($actualizaAgenda);
						}catch (Exception $e) {
							echo 'Error ejecutando facturaciÃ³n => '.$e->getMessage();
						}
						echo "<br> SE CANCELA EN RR: ".$OT.'<br>';	
						
					}elseif($responseObject->return->statDispatch=='N'){
						
						$token= $this->generarTokenConsumoWs("completeServiceCall");
						$fecha_actual = date('Ymd');
						$hora = getdate(time());
						$horaSys = ($hora["hours"].$hora["minutes"]); 
						$responseObject	 = array();
						$cortarObs = substr($notasCierre,0,150);
						$comments = str_pad($cortarObs,150,' ',STR_PAD_RIGHT);			
						
						$aParametros = array("request" =>
													array(
														 "aplicacion"=> "AGENDAMIENTO",
														 "comments"=> mb_convert_encoding($comments, 'UTF-8', 'ISO-8859-1'),
														 "dateCompletedCancelled"=> $fecha_actual,
														 "rolUsuario"=> "",
														 "serviceCallNumber"=> $OT,
														 //"sesionUserId"=> $usuario,
														 "sesionUserId"=> "",
														 "technician"=> $Movil,
														 "timeCompletedCancelled"=> $horaSys,
														 "usuario"=> 'TOAUSER',
														 "worksPerformedCodes"=> $Razon,
														 // "verificacion"=>$token
														 ), "verificacion"=>$token
												   );
												 //  imprimir($aParametros);
						$responseObject = $this->clientewsLls->completeServiceCall($aParametros);
						//imprimir($responseObject);exit;6632,
						if($responseObject->return->messageType == 'I'){							
							echo "Completada ".$OT.PHP_EOL;
							$this->setFacturacion();
							echo "<br> Facturada: ".$OT.'<br>';
							
						}elseif($responseObject->return->messageType == 'E'){								
							$aParametros = array("request" =>
													array(
														 "aplicacion"=> "AGENDAMIENTO",
														 "comments"=> mb_convert_encoding($comments, 'UTF-8', 'ISO-8859-1'),
														 "dateCompletedCancelled"=> $fecha_actual,
														 "rolUsuario"=> "",
														 "serviceCallNumber"=> $OT,
														 //"sesionUserId"=> $usuario,
														 "sesionUserId"=> "",
														 "technician"=> 'DEFAULT',
														 "timeCompletedCancelled"=> $horaSys,
														 "usuario"=> 'TOAUSER',
														 "worksPerformedCodes"=> $Razon,
														 // "verificacion"=>$token
														 ), "verificacion"=>$token
												   );
												   imprimir($aParametros);
							$responseObject = $this->clientewsLls->completeServiceCall($aParametros);
							if($responseObject->return->messageType == 'E'){
								imprimir($responseObject);
								ECHO PHP_EOL;					
								fwrite($this->file, "ABIERTA EN RR: $OT |");
								fwrite($this->file, $responseObject->return->messageText . PHP_EOL);
								$this->setFacturacion();
								echo "<br> Error Facturada: ".$OT.'<br>'.PHP_EOL;
							}
							if($responseObject->return->messageType == 'I'){							
								echo "Completada ".$OT.PHP_EOL;
								$this->setFacturacion();
								echo "<br> Facturada: ".$OT.'<br>';
								
							}		
						}
					}
					
					echo 'nota cierre';
					
					imprimir(($notasCierre));
					echo PHP_EOL;
					echo PHP_EOL;
					$notasCierre=$this->limpiarCaracteresEspeciales($notasCierre); 
					try{	
						$Resultado = $this->WsSubscriber->actualziarNota($cuenta,$notasCierre,'Modulo OT: '.$OT,'AG','TOAUSER');
						if($Resultado=='0'){
							$actualizaAgenda="UPDATE MGW_AGENDA SET OBSERVACION='".$notasCierre."' WHERE ID_AGENDA =".$this->idAgenda;													
							$this->objWfm->Consulta($actualizaAgenda);							
						}
					}catch (Exception $e) {
						$Resultado = $this->WsSubscriber->actualziarNota($cuenta,$notasCierre,'Modulo OT: '.$OT,'AG','TOAUSER');
						if($Resultado=='0'){
							$actualizaAgenda="UPDATE MGW_AGENDA SET OBSERVACION='".$notasCierre."' WHERE ID_AGENDA =".$this->idAgenda;													
							$this->objWfm->Consulta($actualizaAgenda);							
						}
					}
					
				break;
				case 'O':		
					$responseObject	 = array();		
					$responseObject = $this->clientewsPCMl->getWorkOrderInformation(array("workOrder"=>$OT));
					imprimir($responseObject->return->workOrder->estadoOT);					
					if($responseObject->return->workOrder->estadoOT=='C'){					
						echo "Completada ".$OT.PHP_EOL;
						$this->setFacturacion();
						echo "<br> Facturada: ".$OT.'<br>'.PHP_EOL;	
						
					}elseif($responseObject->return->workOrder->estadoOT=='X'){
						echo "<br> CANCELADA EN RR: ".$OT.'<br>';	
						$actualizaAgenda="UPDATE MGW_AGENDA SET ID_ESTADO_AGENDA=3 WHERE ID_AGENDA =".$this->idAgenda;
						try{							
							$this->objWfm->Consulta($actualizaAgenda);
						}catch (Exception $e) {
							echo 'Error ejecutando facturaciÃ³n => '.$e->getMessage();
						}
						
					}elseif($responseObject->return->workOrder->estadoOT=='A'){	
						echo "<br> ABIERTA EN RR: ".$OT.'<br>'.PHP_EOL;	
						$WebService = traerWS('CERRAR ORDEN');
						$WsOrdenes = new Client_OrderManagament($WebService['WEBSERVICES'],1) ;
						$ResultadoWOT = $WsOrdenes->CerrarOT($OT);											
						if($ResultadoWOT=='0'){	
							echo "Completada ".$OT.PHP_EOL;
							$this->setFacturacion();
							echo "<br> Facturada: ".$OT.'<br>'.PHP_EOL;	
							
						}else{
							imprimir($ResultadoWOT );
							ECHO PHP_EOL;					
							fwrite($this->file, "ABIERTA EN RR: $OT |");
							fwrite($this->file, $ResultadoWOT . PHP_EOL);
							$this->setFacturacion();
							echo "<br> Facturada: ".$OT.'<br>'.PHP_EOL;	


						}
							
					}
					echo 'nota cierre';
					
					imprimir(($notasCierre));
					echo PHP_EOL;
					echo PHP_EOL;
					$notasCierre=$this->limpiarCaracteresEspeciales($notasCierre); 
					try{	
						$Resultado = $this->WsSubscriber->actualziarNota($cuenta,$notasCierre,'Modulo OT: '.$OT,'AG','TOAUSER');
						if($Resultado=='0'){
							$actualizaAgenda="UPDATE MGW_AGENDA SET OBSERVACION='".$notasCierre."' WHERE ID_AGENDA =".$this->idAgenda;													
							$this->objWfm->Consulta($actualizaAgenda);							
						}
					}catch (Exception $e) {
						$Resultado = $this->WsSubscriber->actualziarNota($cuenta,$notasCierre,'Modulo OT: '.$OT,'AG','TOAUSER');
						if($Resultado=='0'){
							$actualizaAgenda="UPDATE MGW_AGENDA SET OBSERVACION='".$notasCierre."' WHERE ID_AGENDA =".$this->idAgenda;													
							$this->objWfm->Consulta($actualizaAgenda);							
						}
					}
								
				break;				
			}
			
		}catch (Exception $e) {
			echo 'Debug ==> ' . __line__;
			echo 'Error en el cierre de  llamada ==>' . $e->getMessage().'<br>';
			echo 'Parametros enviados';
			imprimir($aParametros);
		}		
	}
	function limpiarCaracteresEspeciales($string ){
	// $string = htmlentities($string);
	 $string =  preg_replace('([^A-Za-z0-9])',' ', $string);
	 return $string;
	}

	function setFacturacion(){
	//ECHO 'agenda'.$this->idAgenda;
		$this->queryFacturas = '
		DECLARE

				/*------------------------------------------------
				DescripciÃ³n: Proceso facturaciÃ³n WFM
				Fecha: 22/08/2016
				Autor: Oscar Moya / Javier Ardila
				-------------------------------------------------*/

				V_ID_FACTURA MGF_PRE_FACTURA.ID_FACTURA%TYPE;
				V_ERROR NUMBER:=SQLCODE;
				V_ID_FAO_FACTURA MGF_FAO_FACTURA.ID_FACTURA%TYPE;
				V_ID_ACTIVIDAD MGF_PRE_ACTIVIDAD.ID_ACTIVIDAD%TYPE;

				V_ID_AGENDA MGF_PRE_FACTURA.ID_AGENDA%TYPE:='.$this->idAgenda.';
				V_EXISTE_PRE NUMBER :=0;
				V_EXISTE_FAO NUMBER :=0;
				V_EXISTE_PRE_ACTI NUMBER :=0;
				BEGIN
		';
		$this->actualizaAgenda();
		$this->setEstadosAgenda();
		$this->ejecutarFactura();
		/*$this->setPreFactura();
		$this->setPreActividad();
		$this->setFaoFactura();
		$this->setFaoActividad();
		//**/
	}
	
function ejecutarFactura(){
	try{
		//imprimir($this->queryFacturas);
		$fp = fopen('data.txt', 'w');
		fwrite($fp, $this->queryFacturas);
		fclose($fp);
				
		//exit;
		$this->objWfm->Consulta($this->queryFacturas);
	}catch (Exception $e) {
		echo 'Error ejecutando facturaciÃ³n => '.$e->getMessage();
	}
} 
	
	function consultaOrden(){
	 	$sql = "SELECT A.ID_AGENDA FROM MGW_AGENDA A
				INNER JOIN MGW_ORDEN O ON O.ID_ORDEN = A.ID_ORDEN
				WHERE O.ORDEN = $this->orden";
				
				
		$this->objWfm->consultaArray($sql);	
		if(!isset($this->objWfm->datos)){
			$this->idAgenda = 0;
		}else{
			$this->idAgenda = $this->objWfm->datos[0]['ID_AGENDA'];	
		}
		//echo $this->idAgenda ;
				
	}
	function consultaActividad($codigo,$cantidad=1,$actividad='',$bandera=0,$bandera2=0){
		echo $codigo=explode('-',$codigo);
		if(isset($codigo[1])){
			$cantidad=$codigo[1];
		}		
		
		
		$sql = "SELECT ACT.CANTIDAD,TT.ID_ACTIVIDAD AS ID_TTACTIVIDAD,TT.CODIGO FROM MGW_ACT_FACT ACT
				INNER JOIN  OPS.OPS_ACTIVIDAD TT ON (ACT.CODIGO = TT.CODIGO  OR ACT.CODIGO = TT.CODIGO)
				AND (ACT.CODIGO = '{$codigo[0]}' OR TT.CODIGO='{$codigo[0]}')  AND ACT.ID_AGENDA = '{$this->idAgenda}'";		
		$this->objWfm->consultaArray($sql);	

		if(count($this->objWfm->datos)==0 ){
			$sql = "SELECT NOMBRE_ACTIVIDAD FROM OPS.OPS_ACTIVIDAD WHERE CODIGO='{$codigo[0]}' ";		
			$this->objWfm->consultaArray($sql);	
			
			$sql = "INSERT INTO MGW_ACT_FACT (ID_ACTIVIDAD,ACTIVIDAD,CANTIDAD,MINUTOS,ID_AGENDA,ESTADO,FEC_MOD,CODIGO) 
			VALUES (MGW_ACT_FACT_SEQ.NEXTVAL ,'{$this->objWfm->datos[0]['NOMBRE_ACTIVIDAD']}','1','0','{$this->idAgenda}','1',SYSDATE,'{$codigo[0]}')";
			$this->objWfm->consulta($sql);	
			
			
		}elseif(count($this->objWfm->datos)>=1 ){
			$sql = "UPDATE MGW_ACT_FACT SET CANTIDAD='{$cantidad}' WHERE ID_AGENDA= '{$this->idAgenda}' AND CODIGO='{$codigo[0]}'";
			$this->objWfm->consulta($sql);	
		}
		
		$sql = "SELECT ACT.CANTIDAD,TT.ID_ACTIVIDAD AS ID_TTACTIVIDAD,TT.CODIGO FROM MGW_ACT_FACT ACT
				INNER JOIN  OPS.OPS_ACTIVIDAD TT ON (ACT.CODIGO = TT.CODIGO  OR ACT.CODIGO = TT.CODIGO)
				AND (ACT.CODIGO = '{$codigo[0]}' OR TT.CODIGO='{$codigo[0]}')  AND ACT.ID_AGENDA = '{$this->idAgenda}'";		
		$this->objWfm->consultaArray($sql);	

		return current($this->objWfm->datos);		
	}
	/*
		Parsea datos recibidos del servicio y consulta la data de la actividad
	*/
	function formateaActividades($xmlActividades,$OT='', $tipo='',$razon=''){
		$this->actividadesAso = array();
		$facturar=0;
		fwrite($this->file3, "ACTIVIDADES :$OT :  ". $xmlActividades." | ".date('d/m/Y').PHP_EOL.PHP_EOL);	
		echo $razon;
		if($tipo=='L'){
			$this->objOps = new GestionBD('OPS');	
			$sql_r="SELECT COUNT(1) AS FACTURAR FROM OPS.OPS_COD_LLS WHERE CODIGO='".$razon."'";
			$this->objOps->consultaArray($sql_r);
			if($this->objOps->datos[0]['FACTURAR']==0){
				$facturar=1;
			}
		}
		if($facturar){
			echo 'Entro a Facturar Razon Valida'. PHP_EOL;
			try{
				
				$actividades = simplexml_load_string($xmlActividades,null,true);	
				$cantidad_activa=count($actividades);
				if(count($actividades)>1){
					for($i=0;$i<=count($actividades);$i++){
						$actividades2['BillingActivity'][]=$actividades->BillingActivity[$i];					
						$json = json_encode($actividades->BillingActivity[$i]);	
						$array = json_decode($json,true);
						$codigo ='';
						if (is_array($array) || is_object($array)){
							foreach ($array as $actividades3){
								if(isset($actividades3['must_be_executed'])){					
									$codigo = $this->consultaActividad($actividades3['activity_code'],1,'',0,1);								
									if(!empty($codigo)){
										$this->actividadesAso[]=$codigo;
									}					
								}
							}		
						}
					}			
				}
				
				$json = json_encode($actividades->BillingActivity);
				$array = json_decode($json,true);
			
				$codigo ='';
				foreach ($array as $actividades){
					if(isset($actividades['must_be_executed'])&&$actividades['must_be_executed']){					
						$codigo = $this->consultaActividad($actividades['activity_code']);			
						if(!empty($codigo)){
							$this->actividadesAso[]=$codigo;
						}					
					}
				}	
				
				$this->actividadesAso=array_map("unserialize", array_unique(array_map("serialize", $this->actividadesAso)));
				$cantidad=array();
				for($i=0;$i<count($this->actividadesAso);$i++){
					for($y=0;$y<count($this->actividadesAso);$y++){
						if($this->actividadesAso[$i]['CODIGO']==$this->actividadesAso[$y]['CODIGO']){
							$cantidad[]=$this->actividadesAso[$y]['CANTIDAD'];
						}
					}
					$this->actividadesAso[$i]['CANTIDAD']=max($cantidad);
					$cantidad=array();
				}
				
				$this->actividadesAso=unique_multidim_array(array_map("unserialize", array_unique(array_map("serialize", $this->actividadesAso))),'CODIGO');
				imprimir($this->actividadesAso);
				//Insert OPS_ACT_ACTIVIDAD//
				$ops = new Ops($OT,$tipo, '9999');
				$valida = $ops->guardaActividades($this->actividadesAso,true,false);
				
			}catch (Exception $e) {
				
					echo 'Error formateando Actividades => '.$e->getMessage();			
					
					/*Validador de reglas*/
					$db_r = new ValidadorReglas();
					$actividades=array();
					$data = $db_r->ejecuta_validacion($OT, $tipo);					
					foreach ($data['actividad_aprobada'] as $key => $value) {
						array_push($this->actividadesAso, array(
							'CANTIDAD' => $data['actividad_aprobada'][$key]['CANTIDAD'],
							'ID_TTACTIVIDAD' => $data['actividad_aprobada'][$key]['ID_ACTIVIDAD'],
							'CODIGO' => $data['actividad_aprobada'][$key]['CODIGO']
						));
					}									
					echo 'RR -cantidad de RR';
					imprimir($this->actividadesAso);			
					//Insert OPS_ACT_ACTIVIDAD//
					fwrite($this->file3, "ACTIVIDADES :$OT :  Error formateando Actividades | ".date('d/m/Y').PHP_EOL.PHP_EOL);	
		
					$ops = new Ops($OT,$tipo, '9999');
					$valida = $ops->guardaActividades($this->actividadesAso,true,false);
			}	
		}else{
			
			if($tipo=='L'){
				echo 'NO Facturar Razon NO Valida = '.$razon .PHP_EOL;
				fwrite($this->file2, "Razon NO Valida: $OT-$razon |". PHP_EOL);
				$fecha2=date('Y/m/d'); 
				$nuevafecha = strtotime ( '0 day' , strtotime ( $fecha2 ) ) ;
				$nuevafecha = date ( 'Y/m/d' , $nuevafecha );
				$fecha=$nuevafecha;
				//$fecha='2017/11/08';
				$SQL="INSERT INTO SAP_BAJAR_SOPORT_FAC (ID,FECHA,ORDEN,CLASE) VALUES 
							(SAP_BAJAR_SOPORT_FAC_SQ.NEXTVAL,TO_DATE('$fecha','YYYY/MM/DD'),'$OT','INCONSISTENCIA')";
				$this->objGestion->Consulta($SQL);
			}elseif($tipo=='O'){
				try{
				$actividades2=array();
				$actividades = simplexml_load_string($xmlActividades,null,true);	
			//	imprimir($actividades);
				//exit;
				$cantidad_activa=count($actividades);
				if(count($actividades)>1){
					for($i=0;$i<=count($actividades);$i++){
						$actividades2['BillingActivity'][]=$actividades->BillingActivity[$i];
						$json = json_encode($actividades->BillingActivity[$i]);
						$array = json_decode($json,true);
				        $codigo ='';
						if (is_array($array) || is_object($array)){
							foreach ($array as $actividades3){
								if(isset($actividades3['must_be_executed'])){					
									$codigo = $this->consultaActividad($actividades3['activity_code'],1,'',0,1);		
									if(!empty($codigo)){
										$this->actividadesAso[]=$codigo;
									}					
								}
							}	
						}
					}
				}
				
				$json = json_encode($actividades->BillingActivity);
				
				$array = json_decode($json,true);
				$codigo ='';
				
				$cantidad=array();
				foreach ($array as $actividades3){
					if(isset($actividades3['must_be_executed'])){					
						$codigo = $this->consultaActividad($actividades3['activity_code']);			
						if(!empty($codigo)){
							$this->actividadesAso[]=$codigo;
						}					
					}
				}	
				$this->actividadesAso=array_map("unserialize", array_unique(array_map("serialize", $this->actividadesAso)));
				//imprimir($this->actividadesAso);exit;
				for($i=0;$i<count($this->actividadesAso);$i++){
					for($y=0;$y<count($this->actividadesAso);$y++){
						if($this->actividadesAso[$i]['CODIGO']==$this->actividadesAso[$y]['CODIGO']){
							$cantidad[]=$this->actividadesAso[$y]['CANTIDAD'];
						}
					}
					$this->actividadesAso[$i]['CANTIDAD']=max($cantidad);
					$cantidad=array();
				}
				$this->actividadesAso=unique_multidim_array(array_map("unserialize", array_unique(array_map("serialize", $this->actividadesAso))),'CODIGO');
				
				imprimir($this->actividadesAso);
				//Insert OPS_ACT_ACTIVIDAD//
				$ops = new Ops($OT,$tipo, '9999');
				$valida = $ops->guardaActividades($this->actividadesAso,true,false);
				
			}catch (Exception $e) {
							
					$xmlError = libxml_get_last_error(); // returns object of class LibXMLError or FALSE
					if ($xmlError) {
						echo $xmlError->message; // this is more helpful: Start tag expected, '<' not found
					}
					echo 'Error formateando Actividades => '.$e->getMessage();			
					
					/*Validador de reglas*/
					$db_r = new ValidadorReglas();
					$actividades=array();
					$data = $db_r->ejecuta_validacion($OT, $tipo);					
					foreach ($data['actividad_aprobada'] as $key => $value) {
						array_push($this->actividadesAso, array(
							'CANTIDAD' => $data['actividad_aprobada'][$key]['CANTIDAD'],
							'ID_TTACTIVIDAD' => $data['actividad_aprobada'][$key]['ID_ACTIVIDAD'],
							'CODIGO' => $data['actividad_aprobada'][$key]['CODIGO']
						));
					}									
					echo 'RR -cantidad de RR';
					imprimir($this->actividadesAso);			
					//Insert OPS_ACT_ACTIVIDAD//
					$ops = new Ops($OT,$tipo, '9999');
					fwrite($this->file3, "ACTIVIDADES :$OT :  Error formateando Actividades | ".date('d/m/Y').PHP_EOL.PHP_EOL);	
		
					$valida = $ops->guardaActividades($this->actividadesAso,true,false);
					
				}	
			}
		}
	}
	
	/*
	Actualiza la tabla MGW_AGENDA
	*/


function actualizaAgenda(){
	//$this->notasCierre= preg_replace("'", '', $this->notasCierre);
		$this->queryFacturas  .= "
BEGIN

    UPDATE MGW_AGENDA
       SET ID_ESTADO_AGENDA = 44,
           
           HORA_LLEGADA     = TO_DATE('".$this->horaIni."','YYYY-MM-DD HH24:MI:SS'),
           HORA_SALIDA      = TO_DATE('".$this->horaFin."','YYYY-MM-DD HH24:MI:SS')
     WHERE ID_AGENDA = V_ID_AGENDA;
 
   EXCEPTION
       WHEN OTHERS THEN
       DBMS_OUTPUT.put_line('Error Actualizando en MGW_AGENDA,V_ID_AGENDA: '|| V_ID_AGENDA||'-'||V_ERROR||SQLERRM);
       ROLLBACK;
 END;";

}

function setEstadosAgenda(){
	try{
	$this->queryFacturas  .= "
	 BEGIN
   
    INSERT INTO
     MGW_AGENDA_ESTADOS(ID_AGENDA_ESTADOS,
                        ID_AGENDA,
                        DIAAGENDA,
                        ID_ESTADO_AGENDA,
                        IDTECNICO,
                        ID_TT,
                        IDALIADO,
                        IDUSUARIO,
                        FECHA_CREACION,
                        OBSERVACION,
                        ID_CODRESULTADO,
                        ID_CAPACIDAD,
                        HORA_LLEGADA,
                        HORA_SALIDA
                        )                            
      SELECT MGW_AGENDA_ESTADOS_SEQ.NEXTVAL,
             ID_AGENDA,
             DIAAGENDA,
             ID_ESTADO_AGENDA,
             IDTECNICO,
             ID_TT,
             IDALIADO,
             IDUSUARIO,
             FECHA_CREACION,
             OBSERVACION,
             ID_CODRESULTADO,
             ID_CAPACIDAD,
             HORA_LLEGADA,
             HORA_SALIDA
     FROM MGW_AGENDA
     WHERE ID_AGENDA = V_ID_AGENDA;
             
   EXCEPTION
       WHEN OTHERS THEN
       DBMS_OUTPUT.put_line('Error insertando en MGW_AGENDA_ESTADOS,V_ID_AGENDA: '||V_ID_AGENDA ||'-'||V_ERROR||SQLERRM);
       ROLLBACK;
END;

EXCEPTION
  WHEN OTHERS THEN
    ROLLBACK;
 
END;";
		
		//$this->objWfm->Consulta($sql);
	}catch (Exception $e) {
		echo 'Error insertando en MGW_AGENDA_ESTADOS => '.$e->getMessage();
	}
}	
	/*
	Alista los datos para llenar las tablas de PRE facturacion
	*/
	function setPreFactura(){
		
		
		try{
			$this->queryFacturas  .= "
			
			BEGIN
     
			  SELECT ID_FACTURA
				INTO V_ID_FACTURA
				FROM MGF_PRE_FACTURA M
			   WHERE M.ID_AGENDA = V_ID_AGENDA;
			   
			   EXCEPTION
				 WHEN NO_DATA_FOUND  THEN
					  V_EXISTE_PRE  := 1; 
			END; 
			IF  V_EXISTE_PRE  = 1 THEN
			 BEGIN
      INSERT INTO MGF_PRE_FACTURA
        (
         ID_FACTURA, 
         id_agenda, 
         fec_registro, 
         estado
         )
      VALUES
        (
        MGF_PRE_FACTURA_SEQ.NEXTVAL,
        V_ID_AGENDA, 
        SYSDATE, 
        1
        );
        
       EXCEPTION
         WHEN OTHERS THEN
         DBMS_OUTPUT.put_line('Error insertando en MGF_PRE_FACTURA, V_ID_AGENDA: '||V_ID_AGENDA||'-' ||V_ERROR||SQLERRM);
         ROLLBACK;
    END;";
			//$j= $this->objWfm->Consulta($sql);
		}catch (Exception $e) {
			echo 'Error insertando en MGF_PRE_FACTURA => '.$e->getMessage();
		}
	}
	
	function setPreActividad(){
		imprimir($this->actividadesAso);
		if( count($this->actividadesAso) ){
		$this->queryFacturas .= " BEGIN
  
  SELECT ID_FACTURA
    INTO V_ID_FACTURA
    FROM MGF_PRE_FACTURA M
   WHERE M.ID_AGENDA = V_ID_AGENDA;
   
   EXCEPTION
     WHEN OTHERS THEN
       DBMS_OUTPUT.put_line('ERROR consultando MGF_PRE_FACTURA, ID_FACTURA: '||V_ID_FACTURA||'-'||sqlcode||SQLERRM);
       ROLLBACK;
END;";
		
		
			foreach($this->actividadesAso as $actividades){
				try{
					$this->queryFacturas  .= "
		BEGIN
     
			  SELECT ID_ACTIVIDAD INTO V_ID_ACTIVIDAD FROM MGF_PRE_ACTIVIDAD WHERE ID_FACTURA=V_ID_FACTURA;
			   
			   EXCEPTION
				 WHEN NO_DATA_FOUND  THEN
					  V_EXISTE_PRE_ACTI  := 1; 
		END; 
		IF  V_EXISTE_PRE_ACTI  = 1 THEN
			BEGIN
				INSERT INTO MGF_PRE_ACTIVIDAD
				  (ID_ACTIVIDAD,
				   ID_FACTURA,
				   ID_TTACTIVIDAD,
				   CANTIDAD,
				   FEC_REGISTRO,
				   ESTADO)
				VALUES
				  (
				  MGF_PRE_ACTIVIDAD_SEQ.NEXTVAL, 
				  V_ID_FACTURA, 
				  '".$actividades['ID_TTACTIVIDAD']."', 
				  '".$actividades['CANTIDAD']."' ,
				  SYSDATE, 
				  1);
				 
				 EXCEPTION
					 WHEN OTHERS THEN
					 DBMS_OUTPUT.put_line('Error insertando en MGF_PRE_ACTIVIDAD,ID_FACTURA: '||V_ID_FACTURA||' ID_AGENDA: '||V_ID_AGENDA ||'-' || V_ERROR||SQLERRM);
					 ROLLBACK;
			END;
		 END IF; ";
					//imprimir($sql);
					//$this->objWfm->Consulta($sql);
				}catch (Exception $e) {
					echo 'Error insertando en MGF_PRE_ACTIVIDAD => '.$e->getMessage();
				}				
			}

		}
				$this->queryFacturas .= "
									END IF;  ";	
	}
	
	
	/*
	Alista los datos para llenar las tablas de FAO facturacion
	*/
	function setFaoFactura(){
		try{
			$this->queryFacturas  .= "
			BEGIN
     
			  SELECT ID_FACTURA
				INTO V_ID_FACTURA
				FROM MGF_FAO_FACTURA M
			   WHERE M.ID_AGENDA = V_ID_AGENDA AND ROWNUM <=1;
			   
			   EXCEPTION
				 WHEN NO_DATA_FOUND  THEN
					  V_EXISTE_FAO  := 1; 
			END; 
			IF  V_EXISTE_FAO  = 1 THEN
BEGIN

    INSERT INTO MGF_FAO_FACTURA
      (
      ID_FACTURA, 
      id_agenda, 
      fec_registro, 
      estado
      )
    VALUES
      (
      MGF_FAO_FACTURA_SEQ.NEXTVAL, 
      V_ID_AGENDA, 
      SYSDATE, 
      1
      );

     EXCEPTION
         WHEN OTHERS THEN
         DBMS_OUTPUT.put_line('Error insertando en MGF_FAO_FACTURA,V_ID_AGENDA: '|| V_ID_AGENDA ||'-' || V_ERROR||SQLERRM);
         ROLLBACK;
END; END IF;";
			//imprimir($sql);
			//$this->objWfm->Consulta($sql);
		}catch (Exception $e) {
			echo 'Error insertando en MGF_FAO_FACTURA => '.$e->getMessage();
		}
	}
	
	function setFaoActividad(){
		if( count($this->actividadesAso) ){
			
			$this->queryFacturas .= " BEGIN
  SELECT FAO.ID_FACTURA
    INTO V_ID_FAO_FACTURA
    FROM MGF_FAO_FACTURA FAO
   WHERE FAO.ID_AGENDA = V_ID_AGENDA AND ROWNUM <=1;
   
EXCEPTION
     WHEN OTHERS THEN
       DBMS_OUTPUT.put_line('ERROR consultando MGF_FAO_FACTURA, ID_FACTURA: '||V_ID_FACTURA||'-'||sqlcode||SQLERRM);
       ROLLBACK;
END;";
			
			foreach($this->actividadesAso as $actividades){
				try{
					$this->queryFacturas  .= "
	BEGIN
     
    INSERT INTO MGF_FAO_ACTIVIDAD
    (
     ID_ACTIVIDAD,
     ID_FACTURA,
     ID_TTACTIVIDAD,
     CANTIDAD,
     FEC_REGISTRO,
     ESTADO
     )
    SELECT MGF_FAO_ACTIVIDAD_SEQ.NEXTVAL, V_ID_FACTURA ,PA.ID_TTACTIVIDAD,PA.CANTIDAD,PA.FEC_REGISTRO,PA.ESTADO FROM MGF_PRE_ACTIVIDAD PA
    INNER JOIN MGF_PRE_FACTURA PF ON PF.ID_FACTURA=PA.ID_FACTURA AND PF.ID_AGENDA=V_ID_AGENDA; 
    
    
   EXCEPTION
       WHEN OTHERS THEN
       DBMS_OUTPUT.put_line('Error insertando en MGF_FAO_ACTIVIDAD,V_ID_FAO_FACTURA: '|| V_ID_FAO_FACTURA ||'AGENDA: '||V_ID_AGENDA ||'-'||V_ERROR||SQLERRM);
       ROLLBACK;
END;";
					
					//$this->objWfm->Consulta($sql);
				}catch (Exception $e) {
					echo 'Error insertando en MGF_FAO_ACTIVIDAD => '.$e->getMessage();
				}				
			}
		}
	}
	
	function generarTokenConsumoWs($funcionalidad=""){
		$token="";
		$key = date("Y/m/d").$funcionalidad;
		$hashed=hash('sha256',$key,false);
		for($i=0; $i<strlen($hashed);$i+=2){
			$token.= ($hashed[$i]=="0"?$hashed[$i+1]:$hashed[$i].$hashed[$i+1]);
		}
		return $token;
	}



public function getDatosBasicos($identificacion,$idaliado,$id_orden,$Aliado_ACTI) {
	 $identificacion = ( strpos($identificacion,'-') ) ? substr($identificacion,0,strpos($identificacion,'-')) : $identificacion;
	 $identificacion = ( strpos($identificacion,'_') ) ? substr($identificacion,0,-2) : $identificacion;
	 $identificacion= preg_replace('/[^0-9]+/', '', $identificacion);
	//  imprimir($Aliado_ACTI);exit;
	 echo 'identificacion => '. $identificacion . PHP_EOL;				
		 	
		$sql = "SELECT IDALIADO, ID_DATO_MOVIL FROM MGC_DATOS_MOVIL WHERE cedula = '".$identificacion."'" ;
		$this->objGestion->consultaArray($sql);					
		if(count($this->objGestion->datos)>=1){	
			$Aliado_ETA=$this->objGestion->datos[0]['IDALIADO'];
			
				$logueo = array(
					'user' => array(
						'now' => date('c'),
						'login' => 'a2744b78301d7584e9dc79b33c3c83557',
						'company' => 'amx-res-co',
						'auth_string' =>  hash('sha256',date('c').hash('sha256', '7ad3489425f2b7027ee156e57d036a86d8424c79d30a5941c825b81c1e815d11'.hash('sha256','a2744b78301d7584e9dc79b33c3c83557')))
					),
					'id'=>$identificacion
				);
				//imprimir($logueo);
				$client = new SoapClient ('http://10.244.143.120:8014/TOA_CO/ProxyServices/ResourceManagement/ResourceManagement_PS?wsdl', array('style'    =>  SOAP_RPC,'use' =>  SOAP_ENCODED));
				$respuesta =$client->get_resource($logueo);	
				//imprimir($respuesta);exit;
				$data2 = obj2Array($respuesta->properties->property);
				$Aliado_ETA = $respuesta->properties->property[array_search('XR_IdAliado',array_column($data2,'name'))]->value;						
			
				echo 'TECNICO ETA '.$Aliado_ETA.' - MODULO '.$idaliado . PHP_EOL;
				$sql="UPDATE MGW_AGENDA SET IDALIADO=".trim($Aliado_ETA).",IDTECNICO=".$this->objGestion->datos[0]['ID_DATO_MOVIL']." WHERE ID_ORDEN=".$id_orden;
				$this->objGestion->consulta($sql);
			
				 $sql="UPDATE MGC_DATOS_MOVIL SET IDALIADO = ".trim($Aliado_ETA)." WHERE cedula=".$identificacion;
				$this->objGestion->consulta($sql);
			
		}else{
			echo 'No enncontro cedula PRIMERA:  '.$identificacion. PHP_EOL;
			$_class = new ActualizacionDatosWFM;
			$res_getDatosBasicos = $_class->getDatosBasicos('CC', $identificacion);
			
			#Procedimento para incertar tecnico en MGC_DATOS_MOVIL
			$respuesta  = $_class->insertData_workarround($res_getDatosBasicos);
			if($respuesta == 1){
				$this->getDatosBasicos($identificacion,$idaliado,$id_orden);
			}else{
				echo 'No enncontro cedula SEGUNDA:  '.$identificacion. PHP_EOL;
			}	
		}

		echo 'enncontro cedula:  '. PHP_EOL; 
	}	
    		
}

function unique_multidim_array($array, $key) {
    $temp_array = array();
    $i = 0;
    $key_array = array();
   
    foreach($array as $val) {
        if (!in_array($val[$key], $key_array)) {
            $key_array[$i] = $val[$key];
            $temp_array[$i] = $val;
        }
        $i++;
    }
    return $temp_array;
} 
?>