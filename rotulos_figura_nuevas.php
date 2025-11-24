<?php 
session_start();
include('clases/sql.php');
include('clases/crearHtml.class.php');

if(isset($_POST["id_lubricantes"])){
$dbgestion = new crearHtml();
$arr = $dbgestion->rotulo_figuras_nuevas(0,0,$_POST["id_lubricantes"]);
//print_r($arr);
if(!empty($arr)){
?>
<script type="text/javascript"> 

       
        function radianes(grados){
        	 var radianes = (Math.PI/180)*grados;
        	 return radianes;
        }
		function dibujarCanvas(){
		
<?php

$directorio_empresa = $dbgestion->sacar_empresa();
//$directorio_empresa='SMURFIT';
for($i=0;$i<count($arr);$i++){
    
    $texto=explode(' ', $arr[$i]['Texto_Fig_Interna']);
    if(strlen($texto[0])>=4){
        $texto[0]=' '.$texto[0];
    }
    if(strlen($texto[1])==4){
        $texto[1]=' '.$texto[1];
    }
    if(strlen($texto[1])==1){
        $texto[1]='    '.$texto[1];
    }
    if(strlen($texto[1])==2){
        $texto[1]='   '.$texto[1];
    }
    if(strlen($texto[1])==3){
        $texto[1]='  '.$texto[1];
    }
    //imprimir($texto);
    $colorborde='';
    if($arr[$i]['Color_Borde']=='Azul'){
        $colorborde='#39388a';
    }elseif($arr[$i]['Color_Borde']=='Amarillo'){
        $colorborde='#f0e027';
    }elseif($arr[$i]['Color_Borde']=='Verde'){
        $colorborde='#0e6133';
    }    

    switch ($arr[$i]['Figura']){
        case 'Rombo': ?>
       		 //MENSUAL FIGURA CUADRADA CON CIRCULO  -> HEAVY MEDIUM
       		 var canvas<?php echo $i?> = document.getElementById('miCanvas<?php echo $i?>');
       		 var contexto<?php echo $i?> = canvas<?php echo $i?>.getContext('2d');
    		 //Primer Cuadrado
     	 	 contexto<?php echo $i?>.fillStyle = "<?php echo $arr[$i]['hexa_color_ext']?>";
           	 contexto<?php echo $i?>.fillRect (0, 0, 350, 350);
            
			<?php if($arr[$i]['Fig_Interna']=='Circulo'){?>
       	   //CIRUCLO 3 SOBRE PUESTO
            contexto<?php echo $i?>.beginPath();	
            contexto<?php echo $i?>.arc(165,175,90, radianes(0),radianes(360),false);
            contexto<?php echo $i?>.fillStyle = '<?php echo $arr[$i]['hexa_color_int']?>';
            contexto<?php echo $i?>.fill();
            contexto<?php echo $i?>.lineWidth = 2;
            contexto<?php echo $i?>.strokeStyle='<?php echo ($arr[$i]['hexa_color_ext']=='#ffffff' || $arr[$i]['hexa_color_ext']=='#91cfd0' || $arr[$i]['hexa_color_ext']=='#86cfe9' || $arr[$i]['hexa_color_ext']=='#00b4dd')? '#000000':'#ffffff'?>'; 
            contexto<?php echo $i?>.stroke();
			 <?php }if($arr[$i]['Fig_Interna']=='Cuadrado'){?>
        	 //Tercer Cuadrado
         	 contexto<?php echo $i?>.fillStyle = '<?php echo $arr[$i]['hexa_color_int']?>';
        	 contexto<?php echo $i?>.fillRect (85,100, 170, 170); 
        	 <?php }if($arr[$i]['Fig_Interna']=='Triangulo'){?>              
          	//TERCER TRIANGULO
               contexto<?php echo $i?>.beginPath();
               contexto<?php echo $i?>.moveTo(175,60);
               contexto<?php echo $i?>.lineTo(60,260);
               contexto<?php echo $i?>.lineTo(140,260); 
               contexto<?php echo $i?>.lineTo(280,260); 
               contexto<?php echo $i?>.fillStyle = '<?php echo $arr[$i]['hexa_color_int']?>';
               contexto<?php echo $i?>.fill();          		
       		 <?php } ?> 
    		
				 //texto	
             contexto<?php echo $i?>.fillStyle = '<?php echo ($arr[$i]['hexa_color_ext']=='#ffffff' || $arr[$i]['hexa_color_ext']=='#91cfd0' || $arr[$i]['hexa_color_ext']=='#86cfe9' || $arr[$i]['hexa_color_ext']=='#00b4dd')? '#000000':'#ffffff'?>';
             contexto<?php echo $i?>.font = "bold 40px sans-serif"; 
            // contexto<?php echo $i?>.fillText("<?php echo $arr[$i]['Texto_Fig_Interna']?>",100,200);
             <?php if(strlen($texto[0])<=3){ ?>
             contexto<?php echo $i?>.fillText("<?php echo $texto[0]?>",140,170);
             contexto<?php echo $i?>.textAlign="start"; 
             <?php }else{ ?>
             contexto<?php echo $i?>.fillText("<?php echo $texto[0]?>",110,170);
             contexto<?php echo $i?>.textAlign='start'; 
             <?php }
             if(strlen($texto[1])<=3){ ?>
             contexto<?php echo $i?>.fillText("<?php echo $texto[1]?>",140,220); 
             contexto<?php echo $i?>.textAlign='start';            
             <?php }else{ ?>   
             contexto<?php echo $i?>.fillText("<?php echo $texto[1]?>",110,220);
             contexto<?php echo $i?>.textAlign='start'; 
             <?php } ?>   
			 
             var data = canvas<?php echo $i?>.toDataURL('image/png');
			var params = 'imageData=' + encodeURIComponent(data); // Codifica la data URL
            var xhr = new XMLHttpRequest(); 
            xhr.onreadystatechange = function() { 
              // request complete  
              if (xhr.readyState == 4) { 
               // window.open('http://<?php echo $_SERVER['HTTP_HOST'] ?>/<?php echo $directorio_empresa?>/imagenes/rotulos/'+xhr.responseText,'_blank');
              }   
            }   
            xhr.open('POST','/snapshot.php?archivo=<?php echo $arr[$i]['Archivo']?>',true);
            xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded'); 
            xhr.send(params);  
    	
        <?php 
			$rotulo=$directorio_empresa.'/imagenes/rotulos/'.$arr[$i]['Archivo'];
			//if (file_exists($rotulo)) {
				$insertar = $dbgestion->insertar_rotulo_figuras_nuevas($arr[$i]['id_frecuencias'],$arr[$i]['id_aplicacion'],
				$arr[$i]['cod_lubricante'],$arr[$i]['Archivo'],$directorio_empresa.'/imagenes/rotulos/',$_SESSION['id_usuario']);
			//}
            break;
		  
		case 'Rectangulo': ?>
			 //MENSUAL FIGURA CUADRADA CON CIRCULO  -> PM 220
			 var canvas<?php echo $i?> = document.getElementById('miCanvas<?php echo $i?>');
			 var contexto<?php echo $i?> = canvas<?php echo $i?>.getContext('2d');
			 //Primer Cuadrado
			 contexto<?php echo $i?>.fillStyle = "<?php echo $arr[$i]['hexa_color_ext']?>";
			 contexto<?php echo $i?>.fillRect (0, 20, 350, 200);
			
			<?php if($arr[$i]['Fig_Interna']=='Circulo'){?>
       	   //CIRUCLO 3 SOBRE PUESTO
            contexto<?php echo $i?>.beginPath();	
            contexto<?php echo $i?>.arc(175,125,90, radianes(0),radianes(360),false);
            contexto<?php echo $i?>.fillStyle = '<?php echo $arr[$i]['hexa_color_int']?>';
            contexto<?php echo $i?>.fill();
            contexto<?php echo $i?>.lineWidth = 2;
            contexto<?php echo $i?>.strokeStyle='<?php echo ($arr[$i]['hexa_color_ext']=='#ffffff' || $arr[$i]['hexa_color_ext']=='#91cfd0' || $arr[$i]['hexa_color_ext']=='#86cfe9' || $arr[$i]['hexa_color_ext']=='#00b4dd')? '#000000':'#ffffff'?>'; 
            contexto<?php echo $i?>.stroke();
			 <?php }if($arr[$i]['Fig_Interna']=='Cuadrado'){?>
        	 //Tercer Cuadrado
			 
			 	  contexto<?php echo $i?>.fillStyle = "<?php echo $arr[$i]['hexa_color_ext']?>";
				contexto<?php echo $i?>.fillRect(85,100, 170, 170);
				contexto<?php echo $i?>.strokeStyle = "<?php echo ($arr[$i]['hexa_color_ext']=='#ffffff' || $arr[$i]['hexa_color_ext']=='#91cfd0' || $arr[$i]['hexa_color_ext']=='#86cfe9' || $arr[$i]['hexa_color_ext']=='#00b4dd')? '#000000':'#ffffff'?>";
				contexto<?php echo $i?>.lineWidth   = 5;
				contexto<?php echo $i?>.strokeRect(85,100, 170, 170);
        	 <?php }if($arr[$i]['Fig_Interna']=='Triangulo'){?>              
          	//TERCER TRIANGULO
               contexto<?php echo $i?>.beginPath();
               contexto<?php echo $i?>.moveTo(175,60);
               contexto<?php echo $i?>.lineTo(60,260);
               contexto<?php echo $i?>.lineTo(140,260); 
               contexto<?php echo $i?>.lineTo(280,260); 
               contexto<?php echo $i?>.fillStyle = '<?php echo $arr[$i]['hexa_color_int']?>';
               contexto<?php echo $i?>.fill();          		
       		 <?php } ?> 
			
			
				 //texto	
             contexto<?php echo $i?>.fillStyle = '<?php echo ($arr[$i]['hexa_color_ext']=='#ffffff' || $arr[$i]['hexa_color_ext']=='#91cfd0' || $arr[$i]['hexa_color_ext']=='#86cfe9' || $arr[$i]['hexa_color_ext']=='#00b4dd')? '#000000':'#ffffff'?>';
             contexto<?php echo $i?>.font = "bold 40px sans-serif"; 
            // contexto<?php echo $i?>.fillText("<?php echo $arr[$i]['Texto_Fig_Interna']?>",100,200);
             <?php if(strlen($texto[0])<=3){ ?>
             contexto<?php echo $i?>.fillText("<?php echo $texto[0]?>",140,120);
             contexto<?php echo $i?>.textAlign="start"; 
             <?php }else{ ?>
             contexto<?php echo $i?>.fillText("<?php echo $texto[0]?>",110,120);
             contexto<?php echo $i?>.textAlign='start'; 
             <?php }
             if(strlen($texto[1])<=3){ ?>
             contexto<?php echo $i?>.fillText("<?php echo $texto[1]?>",140,170); 
             contexto<?php echo $i?>.textAlign='start';            
             <?php }else{ ?>   
             contexto<?php echo $i?>.fillText("<?php echo $texto[1]?>",110,170);
             contexto<?php echo $i?>.textAlign='start'; 
             <?php } ?>   
			 
			 var data = canvas<?php echo $i?>.toDataURL('image/png');
			var params = 'imageData=' + encodeURIComponent(data); // Codifica la data URL
            var xhr = new XMLHttpRequest(); 
            xhr.onreadystatechange = function() { 
              // request complete  
              if (xhr.readyState == 4) { 
               // window.open('http://<?php echo $_SERVER['HTTP_HOST'] ?>/<?php echo $directorio_empresa?>/imagenes/rotulos/'+xhr.responseText,'_blank');
              }   
            }   
            xhr.open('POST','/snapshot.php?archivo=<?php echo $arr[$i]['Archivo']?>',true);
            xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded'); 
            xhr.send(params);  
		
			<?php 
			$rotulo=$directorio_empresa.'/imagenes/rotulos/'.$arr[$i]['Archivo'];
			//if (file_exists($rotulo)) {
				$insertar = $dbgestion->insertar_rotulo_figuras_nuevas($arr[$i]['id_frecuencias'],$arr[$i]['id_aplicacion'],
				$arr[$i]['cod_lubricante'],$arr[$i]['Archivo'],$directorio_empresa.'/imagenes/rotulos/',$_SESSION['id_usuario']);
			//}
			break;
		case 'Cruz': ?>
			 //MENSUAL FIGURA CUADRADA CON CIRCULO  -> 27
			 var canvas<?php echo $i?> = document.getElementById('miCanvas<?php echo $i?>');
			 var contexto<?php echo $i?> = canvas<?php echo $i?>.getContext('2d');
			 //Primer Cuadrado
			 contexto<?php echo $i?>.fillStyle = "<?php echo $arr[$i]['hexa_color_ext']?>";
			 contexto<?php echo $i?>.fillRect (87, 0, 175, 350);
			 contexto<?php echo $i?>.fillRect (0, 87, 350, 175);
			
			  <?php if($arr[$i]['Fig_Interna']=='Circulo'){?>
       	   //CIRUCLO 3 SOBRE PUESTO
            contexto<?php echo $i?>.beginPath();	
            contexto<?php echo $i?>.arc(165,175,90, radianes(0),radianes(360),false);
            contexto<?php echo $i?>.fillStyle = '<?php echo $arr[$i]['hexa_color_int']?>';
            contexto<?php echo $i?>.fill();
            contexto<?php echo $i?>.lineWidth = 2;
            contexto<?php echo $i?>.strokeStyle='<?php echo ($arr[$i]['hexa_color_ext']=='#ffffff' || $arr[$i]['hexa_color_ext']=='#91cfd0' || $arr[$i]['hexa_color_ext']=='#86cfe9' || $arr[$i]['hexa_color_ext']=='#00b4dd')? '#000000':'#ffffff'?>'; 
            contexto<?php echo $i?>.stroke();
			 <?php }if($arr[$i]['Fig_Interna']=='Cuadrado'){?>
        	 //Tercer Cuadrado
			 
			 	  contexto<?php echo $i?>.fillStyle = "<?php echo $arr[$i]['hexa_color_ext']?>";
				contexto<?php echo $i?>.fillRect(50,-50, 170, 170);
				contexto<?php echo $i?>.strokeStyle = "<?php echo ($arr[$i]['hexa_color_ext']=='#ffffff' || $arr[$i]['hexa_color_ext']=='#91cfd0' || $arr[$i]['hexa_color_ext']=='#86cfe9' || $arr[$i]['hexa_color_ext']=='#00b4dd')? '#000000':'#ffffff'?>";
				contexto<?php echo $i?>.lineWidth   = 5;
				contexto<?php echo $i?>.strokeRect(50,-50, 170, 170);
        	 <?php }if($arr[$i]['Fig_Interna']=='Triangulo'){?>              
          	//TERCER TRIANGULO
               contexto<?php echo $i?>.beginPath();
               contexto<?php echo $i?>.moveTo(175,60);
               contexto<?php echo $i?>.lineTo(60,260);
               contexto<?php echo $i?>.lineTo(140,260); 
               contexto<?php echo $i?>.lineTo(280,260); 
               contexto<?php echo $i?>.fillStyle = '<?php echo $arr[$i]['hexa_color_int']?>';
               contexto<?php echo $i?>.fill();          		
       		 <?php } ?> 
    		
			
				 //texto	
             contexto<?php echo $i?>.fillStyle = '<?php echo ($arr[$i]['hexa_color_ext']=='#ffffff' || $arr[$i]['hexa_color_ext']=='#91cfd0' || $arr[$i]['hexa_color_ext']=='#86cfe9' || $arr[$i]['hexa_color_ext']=='#00b4dd')? '#000000':'#ffffff'?>';
             contexto<?php echo $i?>.font = "bold 40px sans-serif"; 
            // contexto<?php echo $i?>.fillText("<?php echo $arr[$i]['Texto_Fig_Interna']?>",100,200);
             <?php if(strlen($texto[0])<=3){ ?>
             contexto<?php echo $i?>.fillText("<?php echo $texto[0]?>",140,170);
             contexto<?php echo $i?>.textAlign="start"; 
             <?php }else{ ?>
             contexto<?php echo $i?>.fillText("<?php echo $texto[0]?>",110,170);
             contexto<?php echo $i?>.textAlign='start'; 
             <?php }
             if(strlen($texto[1])<=3){ ?>
             contexto<?php echo $i?>.fillText("<?php echo $texto[1]?>",140,220); 
             contexto<?php echo $i?>.textAlign='start';            
             <?php }else{ ?>   
             contexto<?php echo $i?>.fillText("<?php echo $texto[1]?>",110,220);
             contexto<?php echo $i?>.textAlign='start'; 
             <?php } ?>   
			 
			  var data = canvas<?php echo $i?>.toDataURL('image/png');
			var params = 'imageData=' + encodeURIComponent(data); // Codifica la data URL
            var xhr = new XMLHttpRequest(); 
            xhr.onreadystatechange = function() { 
              // request complete  
              if (xhr.readyState == 4) { 
               // window.open('http://<?php echo $_SERVER['HTTP_HOST'] ?>/<?php echo $directorio_empresa?>/imagenes/rotulos/'+xhr.responseText,'_blank');
              }   
            }   
            xhr.open('POST','/snapshot.php?archivo=<?php echo $arr[$i]['Archivo']?>',true);
            xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded'); 
            xhr.send(params);  
		
			<?php 
			$rotulo=$directorio_empresa.'/imagenes/rotulos/'.$arr[$i]['Archivo'];
			//if (file_exists($rotulo)) {
				$insertar = $dbgestion->insertar_rotulo_figuras_nuevas($arr[$i]['id_frecuencias'],$arr[$i]['id_aplicacion'],
				$arr[$i]['cod_lubricante'],$arr[$i]['Archivo'],$directorio_empresa.'/imagenes/rotulos/',$_SESSION['id_usuario']);
			//}
			break;
		case 'Estrella': ?>
			 //MENSUAL FIGURA CUADRADA CON CIRCULO  -> estrella 26
			 var canvas<?php echo $i?> = document.getElementById('miCanvas<?php echo $i?>');
			 var contexto<?php echo $i?> = canvas<?php echo $i?>.getContext('2d');
			
			//Dibujar la estrella, blanca: 
			contexto<?php echo $i?>.fillStyle = "<?php echo $arr[$i]['hexa_color_ext']?>"; 
			// Coordenadas del centro de la estrella:
			var centroX=200;
			// Radio de la circunferencia de circunscribe a la estrella:
			var radio=50;                     
			 var PP = 25/radio; //Proporcion 
			//Traslación: se toma como referencia el centro
			//y la coordenda del primer vertice (100/p).		 
			var dif = (centroX-(100/PP));		 
			// Dibujo de la estrella... al ojo.
			contexto<?php echo $i?>.beginPath();
			contexto<?php echo $i?>.moveTo((100/PP)+dif,(20/PP)+dif);//1
			contexto<?php echo $i?>.lineTo((118/PP)+dif,(73/PP)+dif);//2
			contexto<?php echo $i?>.lineTo((175/PP)+dif,73/PP+dif);//3
			contexto<?php echo $i?>.lineTo((132/PP)+dif,110/PP+dif);//4
			contexto<?php echo $i?>.lineTo((149/PP)+dif,164/PP+dif);//5
			contexto<?php echo $i?>.lineTo((100/PP)+dif,132/PP+dif);//6
			contexto<?php echo $i?>.lineTo((52/PP)+dif,164/PP+dif);//7
			contexto<?php echo $i?>.lineTo((69/PP)+dif,110/PP+dif);//8
			contexto<?php echo $i?>.lineTo((25/PP)+dif,73/PP+dif);//9
			contexto<?php echo $i?>.lineTo((81/PP)+dif,73/PP+dif);//10
			contexto<?php echo $i?>.closePath();
			contexto<?php echo $i?>.fill();

			
			 <?php if($arr[$i]['Fig_Interna']=='Circulo'){?>
       	   //CIRUCLO 3 SOBRE PUESTO
            contexto<?php echo $i?>.beginPath();	
            contexto<?php echo $i?>.arc(195,195,60, radianes(0),radianes(360),false);
            contexto<?php echo $i?>.fillStyle = '<?php echo $arr[$i]['hexa_color_int']?>';
            contexto<?php echo $i?>.fill();
			contexto<?php echo $i?>.lineWidth = 2;
            contexto<?php echo $i?>.strokeStyle='<?php echo ($arr[$i]['hexa_color_ext']=='#ffffff' || $arr[$i]['hexa_color_ext']=='#91cfd0' || $arr[$i]['hexa_color_ext']=='#86cfe9' || $arr[$i]['hexa_color_ext']=='#00b4dd')? '#000000':'#ffffff'?>'; 
            contexto<?php echo $i?>.stroke();
			 <?php }?>
			 	 //texto	
             contexto<?php echo $i?>.fillStyle = '<?php echo ($arr[$i]['hexa_color_ext']=='#ffffff' || $arr[$i]['hexa_color_ext']=='#91cfd0' || $arr[$i]['hexa_color_ext']=='#86cfe9' || $arr[$i]['hexa_color_ext']=='#00b4dd')? '#000000':'#ffffff'?>';
             contexto<?php echo $i?>.font = "bold 40px sans-serif"; 
            // contexto<?php echo $i?>.fillText("<?php echo $arr[$i]['Texto_Fig_Interna']?>",100,200);
             <?php if(strlen($texto[0])<=3){ ?>
             contexto<?php echo $i?>.fillText("<?php echo $texto[0]?>",160,180);
             contexto<?php echo $i?>.textAlign="start"; 
             <?php }else{ ?>
             contexto<?php echo $i?>.fillText("<?php echo $texto[0]?>",140,180);
             contexto<?php echo $i?>.textAlign='start'; 
             <?php }
             if(strlen($texto[1])<=3){ ?>
             contexto<?php echo $i?>.fillText("<?php echo $texto[1]?>",160,220); 
             contexto<?php echo $i?>.textAlign='start';            
             <?php }else{ ?>   
             contexto<?php echo $i?>.fillText("<?php echo $texto[1]?>",140,220);
             contexto<?php echo $i?>.textAlign='start'; 
             <?php } ?>   
			 
			  var data = canvas<?php echo $i?>.toDataURL('image/png');
			var params = 'imageData=' + encodeURIComponent(data); // Codifica la data URL
            var xhr = new XMLHttpRequest(); 
            xhr.onreadystatechange = function() { 
              // request complete  
              if (xhr.readyState == 4) { 
               // window.open('http://<?php echo $_SERVER['HTTP_HOST'] ?>/<?php echo $directorio_empresa?>/imagenes/rotulos/'+xhr.responseText,'_blank');
              }   
            }   
            xhr.open('POST','/snapshot.php?archivo=<?php echo $arr[$i]['Archivo']?>',true);
            xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded'); 
            xhr.send(params);  
		
			<?php 
			$rotulo=$directorio_empresa.'/imagenes/rotulos/'.$arr[$i]['Archivo'];
			//if (file_exists($rotulo)) {
				$insertar = $dbgestion->insertar_rotulo_figuras_nuevas($arr[$i]['id_frecuencias'],$arr[$i]['id_aplicacion'],
				$arr[$i]['cod_lubricante'],$arr[$i]['Archivo'],$directorio_empresa.'/imagenes/rotulos/',$_SESSION['id_usuario']);
			//}
			break;
        case 'Cuadrado': ?>
             //MENSUAL FIGURA CUADRADA CON CIRCULO  -> PM 220
			 var canvas<?php echo $i?> = document.getElementById('miCanvas<?php echo $i?>');
			 var contexto<?php echo $i?> = canvas<?php echo $i?>.getContext('2d');
			 //Primer Cuadrado
			 contexto<?php echo $i?>.fillStyle = "<?php echo $arr[$i]['hexa_color_ext']?>";
			 contexto<?php echo $i?>.fillRect (0, 20, 300, 300);
			
			<?php if($arr[$i]['Fig_Interna']=='Circulo'){?>
       	   //CIRUCLO 3 SOBRE PUESTO
            contexto<?php echo $i?>.beginPath();	
            contexto<?php echo $i?>.arc(155,175,90, radianes(0),radianes(360),false);
            contexto<?php echo $i?>.fillStyle = '<?php echo $arr[$i]['hexa_color_int']?>';
            contexto<?php echo $i?>.fill();
            contexto<?php echo $i?>.lineWidth = 2;
            contexto<?php echo $i?>.strokeStyle='<?php echo ($arr[$i]['hexa_color_ext']=='#ffffff' || $arr[$i]['hexa_color_ext']=='#91cfd0' || $arr[$i]['hexa_color_ext']=='#86cfe9' || $arr[$i]['hexa_color_ext']=='#00b4dd')? '#000000':'#ffffff'?>'; 
            contexto<?php echo $i?>.stroke();
			 <?php }if($arr[$i]['Fig_Interna']=='Cuadrado'){?>
        	 //Tercer Cuadrado			 
			  contexto<?php echo $i?>.fillStyle = "<?php echo $arr[$i]['hexa_color_ext']?>";
				contexto<?php echo $i?>.fillRect(85,100, 170, 170);
				contexto<?php echo $i?>.strokeStyle = "<?php echo ($arr[$i]['hexa_color_ext']=='#ffffff' || $arr[$i]['hexa_color_ext']=='#91cfd0' || $arr[$i]['hexa_color_ext']=='#86cfe9' || $arr[$i]['hexa_color_ext']=='#00b4dd')? '#000000':'#ffffff'?>";
				contexto<?php echo $i?>.lineWidth   = 5;
				contexto<?php echo $i?>.strokeRect(85,100, 170, 170);
			 
			 
        	 <?php }if($arr[$i]['Fig_Interna']=='Triangulo'){?>              
          	//TERCER TRIANGULO
               contexto<?php echo $i?>.beginPath();
               contexto<?php echo $i?>.moveTo(175,60);
               contexto<?php echo $i?>.lineTo(60,260);
               contexto<?php echo $i?>.lineTo(140,260); 
               contexto<?php echo $i?>.lineTo(280,260); 
               contexto<?php echo $i?>.fillStyle = '<?php echo $arr[$i]['hexa_color_int']?>';
               contexto<?php echo $i?>.fill();          		
       		 <?php } ?> 
			
				 //texto	
             contexto<?php echo $i?>.fillStyle = '<?php echo ($arr[$i]['hexa_color_ext']=='#ffffff' || $arr[$i]['hexa_color_ext']=='#91cfd0' || $arr[$i]['hexa_color_ext']=='#86cfe9' || $arr[$i]['hexa_color_ext']=='#00b4dd')? '#000000':'#ffffff'?>';
             contexto<?php echo $i?>.font = "bold 40px sans-serif"; 
            // contexto<?php echo $i?>.fillText("<?php echo $arr[$i]['Texto_Fig_Interna']?>",100,200);
             <?php if(strlen($texto[0])<=3){ ?>
             contexto<?php echo $i?>.fillText("<?php echo $texto[0]?>",120,170);
             contexto<?php echo $i?>.textAlign="start"; 
             <?php }else{ ?>
             contexto<?php echo $i?>.fillText("<?php echo $texto[0]?>",90,170);
             contexto<?php echo $i?>.textAlign='start'; 
             <?php }
             if(strlen($texto[1])<=3){ ?>
             contexto<?php echo $i?>.fillText("<?php echo $texto[1]?>",120,220); 
             contexto<?php echo $i?>.textAlign='start';            
             <?php }else{ ?>   
             contexto<?php echo $i?>.fillText("<?php echo $texto[1]?>",90,220);
             contexto<?php echo $i?>.textAlign='start'; 
             <?php } ?>   
			 
			  var data = canvas<?php echo $i?>.toDataURL('image/png');
			var params = 'imageData=' + encodeURIComponent(data); // Codifica la data URL
            var xhr = new XMLHttpRequest(); 
            xhr.onreadystatechange = function() { 
              // request complete  
              if (xhr.readyState == 4) { 
               // window.open('http://<?php echo $_SERVER['HTTP_HOST'] ?>/<?php echo $directorio_empresa?>/imagenes/rotulos/'+xhr.responseText,'_blank');
              }   
            }   
            xhr.open('POST','/snapshot.php?archivo=<?php echo $arr[$i]['Archivo']?>',true);
            xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded'); 
            xhr.send(params);  
		
			<?php 
			$rotulo=$directorio_empresa.'/imagenes/rotulos/'.$arr[$i]['Archivo'];
			//if (file_exists($rotulo)) {
				$insertar = $dbgestion->insertar_rotulo_figuras_nuevas($arr[$i]['id_frecuencias'],$arr[$i]['id_aplicacion'],
				$arr[$i]['cod_lubricante'],$arr[$i]['Archivo'],$directorio_empresa.'/imagenes/rotulos/',$_SESSION['id_usuario']);
			//}
			break;
        case 'Pentagono'; ?> 
       		 //BIMESTRAL FIGURA PENTAGONO 	CON CIRCULO		-> MEDIUM empezar hacer
       		 var canvas<?php echo $i?> = document.getElementById('miCanvas<?php echo $i?>');	
       		 var contexto<?php echo $i?> = canvas<?php echo $i?>.getContext('2d');
			   // PRIMER PENTAGONO - CUADRADO INFERIOR
             contexto<?php echo $i?>.fillStyle = "<?php echo $arr[$i]['hexa_color_ext']?>";
         	 contexto<?php echo $i?>.fillRect (3, 0, 348, 176);
			  contexto<?php echo $i?>.fillRect (3, 0, 50, 183);
			//PRIMER DIAMANTE
    	    contexto<?php echo $i?>.beginPath();    
            contexto<?php echo $i?>.translate(175,177);
            contexto<?php echo $i?>.moveTo(175,0);
            contexto<?php echo $i?>.lineTo(175*Math.cos((Math.PI/180)*88),175*Math.sin((Math.PI/180)*80));
            contexto<?php echo $i?>.lineTo(175*Math.cos((Math.PI/180)*(80+90)),175*Math.sin((Math.PI/180)*(80+98)));
            contexto<?php echo $i?>.lineTo(175*Math.cos((Math.PI/180)*(80+90+100)),175*Math.sin((Math.PI/180)*(80+90+100)));
            contexto<?php echo $i?>.lineTo(175*Math.cos((Math.PI/180)*(80+90+100+30)),175*Math.sin((Math.PI/180)*(80+90+100+60)));
            contexto<?php echo $i?>.fillStyle = "<?php echo $arr[$i]['hexa_color_ext']?>";
            contexto<?php echo $i?>.fill();
            contexto<?php echo $i?>.closePath();
			
			  <?php if($arr[$i]['Fig_Interna']=='Circulo'){?>
       	   //CIRUCLO 3 SOBRE PUESTO
            contexto<?php echo $i?>.beginPath();	
            contexto<?php echo $i?>.arc(0,-50,90, radianes(0),radianes(360),false);
            contexto<?php echo $i?>.fillStyle = '<?php echo $arr[$i]['hexa_color_int']?>';
            contexto<?php echo $i?>.fill();
            contexto<?php echo $i?>.lineWidth = 2;
            contexto<?php echo $i?>.strokeStyle='<?php echo ($arr[$i]['hexa_color_ext']=='#ffffff' || $arr[$i]['hexa_color_ext']=='#91cfd0' || $arr[$i]['hexa_color_ext']=='#86cfe9' || $arr[$i]['hexa_color_ext']=='#00b4dd')? '#000000':'#ffffff'?>'; 
            contexto<?php echo $i?>.stroke();
			 <?php }if($arr[$i]['Fig_Interna']=='Cuadrado'){?>
        	 //Tercer Cuadrado
         	  contexto<?php echo $i?>.fillStyle = "<?php echo $arr[$i]['hexa_color_ext']?>";
				contexto<?php echo $i?>.fillRect(50,-50, 170, 170);
				contexto<?php echo $i?>.strokeStyle = "<?php echo ($arr[$i]['hexa_color_ext']=='#ffffff' || $arr[$i]['hexa_color_ext']=='#91cfd0' || $arr[$i]['hexa_color_ext']=='#86cfe9' || $arr[$i]['hexa_color_ext']=='#00b4dd')? '#000000':'#ffffff'?>";
				contexto<?php echo $i?>.lineWidth   = 5;
				contexto<?php echo $i?>.strokeRect(50,-50, 170, 170);
			 
        	 <?php }if($arr[$i]['Fig_Interna']=='Triangulo'){?>              
          	//TERCER TRIANGULO
               contexto<?php echo $i?>.beginPath();
               contexto<?php echo $i?>.moveTo(175,60);
               contexto<?php echo $i?>.lineTo(60,260);
               contexto<?php echo $i?>.lineTo(140,260); 
               contexto<?php echo $i?>.lineTo(280,260); 
               contexto<?php echo $i?>.fillStyle = '<?php echo $arr[$i]['hexa_color_int']?>';
               contexto<?php echo $i?>.fill();          		
       		 <?php } ?> 
    		   //TEXTO
			   
			
				 //texto	
             contexto<?php echo $i?>.fillStyle = '<?php echo ($arr[$i]['hexa_color_ext']=='#ffffff' || $arr[$i]['hexa_color_ext']=='#91cfd0' || $arr[$i]['hexa_color_ext']=='#86cfe9' || $arr[$i]['hexa_color_ext']=='#00b4dd')? '#000000':'#ffffff'?>';
             contexto<?php echo $i?>.font = "bold 40px sans-serif"; 
            // contexto<?php echo $i?>.fillText("<?php echo $arr[$i]['Texto_Fig_Interna']?>",100,200);
             <?php if(strlen($texto[0])<=3){ ?>
             contexto<?php echo $i?>.fillText("<?php echo $texto[0]?>",-30,-50);
             contexto<?php echo $i?>.textAlign="start"; 
             <?php }else{ ?>
             contexto<?php echo $i?>.fillText("<?php echo $texto[0]?>",-50,-10);
             contexto<?php echo $i?>.textAlign='start'; 
             <?php }
             if(strlen($texto[1])<=3){ ?>
             contexto<?php echo $i?>.fillText("<?php echo $texto[1]?>",-30,-70); 
             contexto<?php echo $i?>.textAlign='start';            
             <?php }else{ ?>   
             contexto<?php echo $i?>.fillText("<?php echo $texto[1]?>",-50,-10);
             contexto<?php echo $i?>.textAlign='start'; 
             <?php } ?>   
			 
             var data = canvas<?php echo $i?>.toDataURL('image/png');
			var params = 'imageData=' + encodeURIComponent(data); // Codifica la data URL
            var xhr = new XMLHttpRequest(); 
            xhr.onreadystatechange = function() { 
              // request complete  
              if (xhr.readyState == 4) { 
               // window.open('http://<?php echo $_SERVER['HTTP_HOST'] ?>/<?php echo $directorio_empresa?>/imagenes/rotulos/'+xhr.responseText,'_blank');
              }   
            }   
            xhr.open('POST','/snapshot.php?archivo=<?php echo $arr[$i]['Archivo']?>',true);
            xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded'); 
            xhr.send(params);  
        <?php
			$rotulo=$directorio_empresa.'/imagenes/rotulos/'.$arr[$i]['Archivo'];
			//if (file_exists($rotulo)) {
				$insertar = $dbgestion->insertar_rotulo_figuras_nuevas($arr[$i]['id_frecuencias'],$arr[$i]['id_aplicacion'],
				$arr[$i]['cod_lubricante'],$arr[$i]['Archivo'],$directorio_empresa.'/imagenes/rotulos/',$_SESSION['id_usuario']);
			//}
            break;
        case 'Hexagono': ?>
            //SEMESTRAL FIGURA HEXAGONO CON CIRCULO  -> 25
            var canvas<?php echo $i?> = document.getElementById('miCanvas<?php echo $i?>');	
            var contexto<?php echo $i?> = canvas<?php echo $i?>.getContext("2d");
           	  //PRIMER HEXAGONO
        	  var R = 175;
        	  var X = canvas<?php echo $i?>.width/2;
        	  var Y = canvas<?php echo $i?>.height/2;
        	  contexto<?php echo $i?>.fillStyle = "<?php echo $arr[$i]['hexa_color_ext']?>";
        	  // un angulo de 60deg.
        	  var rad = ( Math.PI / 180 ) * 60;
        	  contexto<?php echo $i?>.beginPath();
        	  for( var i = 0; i<6; i++ ){
        	  	x = X + R * Math.cos( rad*i );
        	  	y = Y + R * Math.sin( rad*i );
        	  	contexto<?php echo $i?>.lineTo(x, y);
        	  }
        	  contexto<?php echo $i?>.closePath();
        	  contexto<?php echo $i?>.fill();
			
				 //texto	
             contexto<?php echo $i?>.fillStyle = '<?php echo ($arr[$i]['hexa_color_ext']=='#ffffff' || $arr[$i]['hexa_color_ext']=='#91cfd0' || $arr[$i]['hexa_color_ext']=='#86cfe9' || $arr[$i]['hexa_color_ext']=='#00b4dd')? '#000000':'#ffffff'?>';
             contexto<?php echo $i?>.font = "bold 40px sans-serif"; 
            // contexto<?php echo $i?>.fillText("<?php echo $arr[$i]['Texto_Fig_Interna']?>",100,200);
             <?php if(strlen($texto[0])<=3){ ?>
             contexto<?php echo $i?>.fillText("<?php echo $texto[0]?>",140,170);
             contexto<?php echo $i?>.textAlign="start"; 
             <?php }else{ ?>
             contexto<?php echo $i?>.fillText("<?php echo $texto[0]?>",110,170);
             contexto<?php echo $i?>.textAlign='start'; 
             <?php }
             if(strlen($texto[1])<=3){ ?>
             contexto<?php echo $i?>.fillText("<?php echo $texto[1]?>",140,220); 
             contexto<?php echo $i?>.textAlign='start';            
             <?php }else{ ?>   
             contexto<?php echo $i?>.fillText("<?php echo $texto[1]?>",110,220);
             contexto<?php echo $i?>.textAlign='start'; 
             <?php } ?>   
			 
             var data = canvas<?php echo $i?>.toDataURL('image/png');
			var params = 'imageData=' + encodeURIComponent(data); // Codifica la data URL
            var xhr = new XMLHttpRequest(); 
            xhr.onreadystatechange = function() { 
              // request complete  
              if (xhr.readyState == 4) { 
               // window.open('http://<?php echo $_SERVER['HTTP_HOST'] ?>/<?php echo $directorio_empresa?>/imagenes/rotulos/'+xhr.responseText,'_blank');
              }   
            }   
            xhr.open('POST','/snapshot.php?archivo=<?php echo $arr[$i]['Archivo']?>',true);
            xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded'); 
            xhr.send(params);  
        <?php 
			$rotulo=$directorio_empresa.'/imagenes/rotulos/'.$arr[$i]['Archivo'];
			//if (file_exists($rotulo)) {
				$insertar = $dbgestion->insertar_rotulo_figuras_nuevas($arr[$i]['id_frecuencias'],$arr[$i]['id_aplicacion'],
				$arr[$i]['cod_lubricante'],$arr[$i]['Archivo'],$directorio_empresa.'/imagenes/rotulos/',$_SESSION['id_usuario']);
			//}
            break;
        case 'Circulo':?>
            //PREDICTIVA FIGURA CIRCULO CON CIRCULO  -> LIGHT
            var canvas<?php echo $i?> = document.getElementById('miCanvas<?php echo $i?>');	
            var contexto<?php echo $i?> = canvas<?php echo $i?>.getContext('2d');
    		  //SEGUNDO CIRCULO           
            contexto<?php echo $i?>.beginPath();	
            contexto<?php echo $i?>.arc(175,175,160, radianes(0),radianes(360),false);
            contexto<?php echo $i?>.lineWidth = 30;
            contexto<?php echo $i?>.fillStyle = "<?php echo $arr[$i]['hexa_color_ext']?>"; //circulo 2 sobre puesto
            contexto<?php echo $i?>.fill();
          
			 <?php if($arr[$i]['Fig_Interna']=='Circulo'){?>
        		  //CIRCULO 3 SOBRE PUESTO
                contexto<?php echo $i?>.beginPath();	
                contexto<?php echo $i?>.arc(175,175,90, radianes(0),radianes(360),false);
				 contexto<?php echo $i?>.lineWidth = 1;
                contexto<?php echo $i?>.fillStyle = '<?php echo $arr[$i]['hexa_color_int']?>';
                contexto<?php echo $i?>.fill();
                contexto<?php echo $i?>.lineWidth = 2;
                contexto<?php echo $i?>.strokeStyle='<?php echo ($arr[$i]['hexa_color_ext']=='#ffffff' || $arr[$i]['hexa_color_ext']=='#91cfd0' || $arr[$i]['hexa_color_ext']=='#86cfe9' || $arr[$i]['hexa_color_ext']=='#00b4dd')? '#000000':'#ffffff'?>'; 
                contexto<?php echo $i?>.stroke();   
            <?php }if($arr[$i]['Fig_Interna']=='Cuadrado'){?>
			 // 4. Draw grahpics.
				contexto<?php echo $i?>.fillStyle = "<?php echo $arr[$i]['hexa_color_ext']?>";
				contexto<?php echo $i?>.fillRect(85,85, 180,180);
				contexto<?php echo $i?>.strokeStyle = "<?php echo ($arr[$i]['hexa_color_ext']=='#ffffff' || $arr[$i]['hexa_color_ext']=='#91cfd0' || $arr[$i]['hexa_color_ext']=='#86cfe9' || $arr[$i]['hexa_color_ext']=='#00b4dd')? '#000000':'#ffffff'?>";
				contexto<?php echo $i?>.lineWidth   = 5;
				contexto<?php echo $i?>.strokeRect(85,85, 180,180);
         	<?php }if($arr[$i]['Fig_Interna']=='Triangulo'){?>              
            	//TERCER TRIANGULO
                 contexto<?php echo $i?>.beginPath();
                 contexto<?php echo $i?>.moveTo(175,70);
                 contexto<?php echo $i?>.lineTo(80,240);
                 contexto<?php echo $i?>.lineTo(120,240); 
                 contexto<?php echo $i?>.lineTo(270,240);
                 contexto<?php echo $i?>.fillStyle = '<?php echo $arr[$i]['hexa_color_int']?>';
                 contexto<?php echo $i?>.fill(); 
            <?php } ?>           
		   
				 //texto	
             contexto<?php echo $i?>.fillStyle = '<?php echo ($arr[$i]['hexa_color_ext']=='#ffffff' || $arr[$i]['hexa_color_ext']=='#91cfd0' || $arr[$i]['hexa_color_ext']=='#86cfe9' || $arr[$i]['hexa_color_ext']=='#00b4dd')? '#000000':'#ffffff'?>';
             contexto<?php echo $i?>.font = "bold 40px sans-serif"; 
            // contexto<?php echo $i?>.fillText("<?php echo $arr[$i]['Texto_Fig_Interna']?>",100,200);
             <?php if(strlen($texto[0])<=3){ ?>
             contexto<?php echo $i?>.fillText("<?php echo $texto[0]?>",140,170);
             contexto<?php echo $i?>.textAlign="start"; 
             <?php }else{ ?>
             contexto<?php echo $i?>.fillText("<?php echo $texto[0]?>",110,170);
             contexto<?php echo $i?>.textAlign='start'; 
             <?php }
             if(strlen($texto[1])<=3){ ?>
             contexto<?php echo $i?>.fillText("<?php echo $texto[1]?>",140,220); 
             contexto<?php echo $i?>.textAlign='start';            
             <?php }else{ ?>   
             contexto<?php echo $i?>.fillText("<?php echo $texto[1]?>",110,220);
             contexto<?php echo $i?>.textAlign='start'; 
             <?php } ?>   
			 
             var data = canvas<?php echo $i?>.toDataURL('image/png');
			var params = 'imageData=' + encodeURIComponent(data); // Codifica la data URL
            var xhr = new XMLHttpRequest(); 
            xhr.onreadystatechange = function() { 
              // request complete  
              if (xhr.readyState == 4) { 
               // window.open('http://<?php echo $_SERVER['HTTP_HOST'] ?>/<?php echo $directorio_empresa?>/imagenes/rotulos/'+xhr.responseText,'_blank');
              }   
            }   
            xhr.open('POST','/snapshot.php?archivo=<?php echo $arr[$i]['Archivo']?>',true);
            xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded'); 
            xhr.send(params);  
        <?php 
			$rotulo=$directorio_empresa.'/imagenes/rotulos/'.$arr[$i]['Archivo'];
			//if (file_exists($rotulo)) {
				$insertar = $dbgestion->insertar_rotulo_figuras_nuevas($arr[$i]['id_frecuencias'],$arr[$i]['id_aplicacion'],
					$arr[$i]['cod_lubricante'],$arr[$i]['Archivo'],$directorio_empresa.'/imagenes/rotulos/',$_SESSION['id_usuario']);
			//}
            break;
        case 'Triangulo': ?>
             //TRIMESTRAL FIGURA TRIANGULO CON CIRCULO  -> 846
             var canvas<?php echo $i?> = document.getElementById('miCanvas<?php echo $i?>');	
             var contexto<?php echo $i?> = canvas<?php echo $i?>.getContext('2d');
    		 //PRIMER TRIANGULO
    		 contexto<?php echo $i?>.beginPath();
    		 contexto<?php echo $i?>.moveTo(175,0);
      	     contexto<?php echo $i?>.lineTo(0,350);
    		 contexto<?php echo $i?>.lineTo(200,350);
    		 contexto<?php echo $i?>.lineTo(350,350);	
      	     contexto<?php echo $i?>.fillStyle = "<?php echo $arr[$i]['hexa_color_ext']?>";
       	     contexto<?php echo $i?>.fill();
    		
			  <?php if($arr[$i]['Fig_Interna']=='Circulo'){?>
       	   //CIRUCLO 3 SOBRE PUESTO
            contexto<?php echo $i?>.beginPath();	
            contexto<?php echo $i?>.arc(175,240,85, radianes(0),radianes(360),false);
            contexto<?php echo $i?>.fillStyle = '<?php echo $arr[$i]['hexa_color_int']?>';
            contexto<?php echo $i?>.fill();
            contexto<?php echo $i?>.lineWidth = 2;
            contexto<?php echo $i?>.strokeStyle='<?php echo ($arr[$i]['hexa_color_ext']=='#ffffff' || $arr[$i]['hexa_color_ext']=='#91cfd0' || $arr[$i]['hexa_color_ext']=='#86cfe9' || $arr[$i]['hexa_color_ext']=='#00b4dd')? '#000000':'#ffffff'?>'; 
           contexto<?php echo $i?>.stroke();
			 <?php }if($arr[$i]['Fig_Interna']=='Cuadrado'){?>
        	 //Tercer Cuadrado
         	
			 
			 contexto<?php echo $i?>.fillStyle = "<?php echo $arr[$i]['hexa_color_ext']?>";
				contexto<?php echo $i?>.fillRect(50,-50, 170, 170);
				contexto<?php echo $i?>.strokeStyle = "<?php echo ($arr[$i]['hexa_color_ext']=='#ffffff' || $arr[$i]['hexa_color_ext']=='#91cfd0' || $arr[$i]['hexa_color_ext']=='#86cfe9' || $arr[$i]['hexa_color_ext']=='#00b4dd')? '#000000':'#ffffff'?>";
				contexto<?php echo $i?>.lineWidth   = 5;
				contexto<?php echo $i?>.strokeRect(50,-50, 170, 170);
        	 <?php }if($arr[$i]['Fig_Interna']=='Triangulo'){?>              
          	//TERCER TRIANGULO
               contexto<?php echo $i?>.beginPath();
               contexto<?php echo $i?>.moveTo(175,60);
               contexto<?php echo $i?>.lineTo(60,260);
               contexto<?php echo $i?>.lineTo(140,260); 
               contexto<?php echo $i?>.lineTo(280,260); 
               contexto<?php echo $i?>.fillStyle = '<?php echo $arr[$i]['hexa_color_int']?>';
               contexto<?php echo $i?>.fill();          		
       		 <?php } ?> 
    		
			
				 //texto	
             contexto<?php echo $i?>.fillStyle = '<?php echo ($arr[$i]['hexa_color_ext']=='#ffffff' || $arr[$i]['hexa_color_ext']=='#91cfd0' || $arr[$i]['hexa_color_ext']=='#86cfe9' || $arr[$i]['hexa_color_ext']=='#00b4dd')? '#000000':'#ffffff'?>';
             contexto<?php echo $i?>.font = "bold 40px sans-serif"; 
            // contexto<?php echo $i?>.fillText("<?php echo $arr[$i]['Texto_Fig_Interna']?>",100,200);
             <?php if(strlen($texto[0])<=3){ ?>
             contexto<?php echo $i?>.fillText("<?php echo $texto[0]?>",140,220);
             contexto<?php echo $i?>.textAlign="start"; 
             <?php }else{ ?>
             contexto<?php echo $i?>.fillText("<?php echo $texto[0]?>",110,220);
             contexto<?php echo $i?>.textAlign='start'; 
             <?php }
             if(strlen($texto[1])<=3){ ?>
             contexto<?php echo $i?>.fillText("<?php echo $texto[1]?>",140,270); 
             contexto<?php echo $i?>.textAlign='start';            
             <?php }else{ ?>   
             contexto<?php echo $i?>.fillText("<?php echo $texto[1]?>",110,270);
             contexto<?php echo $i?>.textAlign='start'; 
             <?php } ?>   
			 
             var data = canvas<?php echo $i?>.toDataURL('image/png');
			var params = 'imageData=' + encodeURIComponent(data); // Codifica la data URL
            var xhr = new XMLHttpRequest(); 
            xhr.onreadystatechange = function() { 
              // request complete  
              if (xhr.readyState == 4) { 
               // window.open('http://<?php echo $_SERVER['HTTP_HOST'] ?>/<?php echo $directorio_empresa?>/imagenes/rotulos/'+xhr.responseText,'_blank');
              }   
            }   
            xhr.open('POST','/snapshot.php?archivo=<?php echo $arr[$i]['Archivo']?>',true);
            xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded'); 
            xhr.send(params);  
                 	
        <?php 
			 $rotulo=$directorio_empresa.'/imagenes/rotulos/'.$arr[$i]['Archivo'];
			//if (file_exists($rotulo)) {
				$insertar = $dbgestion->insertar_rotulo_figuras_nuevas($arr[$i]['id_frecuencias'],$arr[$i]['id_aplicacion'],
					$arr[$i]['cod_lubricante'],$arr[$i]['Archivo'],$directorio_empresa.'/imagenes/rotulos/',$_SESSION['id_usuario']);
			//}	
			break;
			
        }  
    } ?> 
}
</script>
 <body onLoad="dibujarCanvas();"> 
<?php 
for($i=0;$i<count($arr);$i++){ 
    ?>
	<canvas id="miCanvas<?php echo $i?>" width="350" height="350"></canvas> 
<?php } ?>   
</body> 


      <link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
      <link rel="stylesheet" href="/resources/demos/style.css">
      <script src="https://code.jquery.com/jquery-1.12.4.js"></script>
      <script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
      <script>
      $( function() {
        $( "#dialog-message" ).dialog({
          modal: true,
          buttons: {
            Ok: function() {
              $( this ).dialog( "close" );
              window.location = "rotulos.php";
            }
          }
        });
      } );
      </script>
    <div id="dialog-message" title="Download complete">
      <p>
        <span class="ui-icon ui-icon-circle-check" style="float:left; margin:0 7px 50px 0;" >Generar Rotulos Automaticos</span>
       </p> 
    </div>    

<?php } 
}
?>