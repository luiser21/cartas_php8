<?php
session_start();
if(!$_SESSION['id_usuario'])
    header('Location: ../../login.php');
include '../../clases/packege.php';


?>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">

  <link rel="stylesheet" href="../dist/css/qrcode-reader.css">
  <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Lato">
  <style>
    body {
      font-family: 'Lato', sans-serif;
    }
  </style>
</head>

<body>

<form>
  
  <label for="single">Entrada unica (clic de rebote, segun el contenido de las entradas de destino):</label> 
  <input id="single2" type="text" size="50"> 
  <button type="button" id="openreader-single2" 
    data-qrr-target="#single2" 
    data-qrr-audio-feedback="true">Leer QRCode</button>
  <br>
  <br>
  

</form>


<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
<script src="../dist/js/qrcode-reader.min.js?v=20190604"></script>
<?php if(isset($_GET['ot_detalle']) && empty($_GET['ot_detalle'])){?>
<script>
  
  $(function(){

    // overriding path of JS script and audio 
    $.qrCodeReader.jsQRpath = "../dist/js/jsQR/jsQR.min.js";
    $.qrCodeReader.beepPath = "../dist/audio/beep.mp3";

    // bind all elements of a given class
    $(".qrcode-reader").qrCodeReader();

    // bind elements by ID with specific options
    $("#openreader-multi2").qrCodeReader({multiple: true, target: "#multiple2", skipDuplicates: false});
    $("#openreader-multi3").qrCodeReader({multiple: true, target: "#multiple3"});

    // read or follow qrcode depending on the content of the target input
    $("#openreader-single2").qrCodeReader({callback: function(code) {
      if (code) {
		  alert('Redireccionando Mostrar Informacion del Mecanismo: '+code);
          window.location.href = "../../mecanismo_qr.php?mecanismo="+code;
      }  
    }}).off("click.qrCodeReader").on("click", function(){
      var qrcode = $("#single2").val().trim();
      if (qrcode) {
		  alert('Redireccionando Mostrar Informacion del Mecanismo: '+code);
		window.location.href = "../../mecanismo_qr.php?mecanismo="+code;
      } else {
        $.qrCodeReader.instance.open.call(this);
      }
    });


  });

</script>
<?php }elseif(isset($_GET['ot_detalle']) && !empty($_GET['ot_detalle'])){?>
<script>
  
  $(function(){

    // overriding path of JS script and audio 
    $.qrCodeReader.jsQRpath = "../dist/js/jsQR/jsQR.min.js";
    $.qrCodeReader.beepPath = "../dist/audio/beep.mp3";

    // bind all elements of a given class
    $(".qrcode-reader").qrCodeReader();

    // bind elements by ID with specific options
    $("#openreader-multi2").qrCodeReader({multiple: true, target: "#multiple2", skipDuplicates: false});
    $("#openreader-multi3").qrCodeReader({multiple: true, target: "#multiple3"});

    // read or follow qrcode depending on the content of the target input
    $("#openreader-single2").qrCodeReader({callback: function(code) {
      if (code) {
		  alert('Redireccionando Mostrar Informacion de la Programacion: '+code);
          window.location.href = "../../editarOt.php?mecanismo="+code;
      }  
    }}).off("click.qrCodeReader").on("click", function(){
      var qrcode = $("#single2").val().trim();
      if (qrcode) {
		  alert('Redireccionando Mostrar Informacion de la Programacion: '+code);
          window.location.href = "../../editarOt.php?mecanismo="+code;
      } else {
        $.qrCodeReader.instance.open.call(this);
      }
    });


  });

</script>
<?php }?>

</body>
</html>