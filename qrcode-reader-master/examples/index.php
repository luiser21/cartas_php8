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
  
  <label for="single"></label> 
  <input id="single2" type="hidden" size="50"> 
  <button type="button" id="openreader-single2" 
    data-qrr-target="#single2" 
    data-qrr-audio-feedback="true"></button>
  <br>
  <br>
  

</form>


<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
<script src="../dist/js/qrcode-reader.min.js?v=20190604"></script>

<script>
  
  $(function(){

    // overriding path of JS script and audio 
    $.qrCodeReader.jsQRpath = "../dist/js/jsQR/jsQR.min.js";
    $.qrCodeReader.beepPath = "../dist/audio/beep.mp3";

    // helper: detectar prefijo y construir destino
    function detectTarget(code){
      var c = String(code || '').trim();
      var m = c.match(/^([MESCmesc])[-_]?(.+)$/);
      var prefix = m ? m[1].toUpperCase() : '';
      var idPart = m ? (m[2] || '') : c;
      if(!idPart) idPart = c;

      // leer valor exacto de ot_detalle (si viene como ot_detalle=1 -> redirigir a editarOt)
      var params = new URLSearchParams(window.location.search);
      var otDetalleVal = params.has('ot_detalle') ? params.get('ot_detalle') : null;

      // función auxiliar: intenta completar parámetros faltantes desde opener/referrer
      function buildCombinedQuery(keysToKeep){
        // start from current location
        var combined = new URLSearchParams(window.location.search);

        // helper to copy keys from a query string into combined when missing
        function copyFromQueryString(qs){
          if(!qs) return;
          try{
            var tmp = new URLSearchParams(qs.replace(/^\?/, ''));
            keysToKeep.forEach(function(k){
              if(!combined.has(k) && tmp.has(k)){
                combined.set(k, tmp.get(k));
              }
            });
          }catch(e){}
        }

        // try opener (if page was opened via window.open)
        try{ if(window.opener && window.opener.location && window.opener.location.search) copyFromQueryString(window.opener.location.search); }catch(e){}
        // try document.referrer
        try{
          if(document.referrer){
            var refUrl = new URL(document.referrer, window.location.origin);
            copyFromQueryString(refUrl.search);
          }
        }catch(e){}

        return combined.toString();
      }

      if (otDetalleVal === '1') {
        // reconstruir query: si faltan filtro_ot o id_ot intentar recuperarlos desde opener/referrer
        var neededKeys = ['ot_detalle','filtro_ot','id_ot'];
        var currentQuery = buildCombinedQuery(neededKeys);
        return "../../editarOt.php?" + (currentQuery ? currentQuery + "&" : "") + "mecanismo=" + encodeURIComponent(idPart);
      }

      // si ot_detalle está presente pero vacío (ot_detalle=) o con otro valor, seguir comportamiento por prefijo
      switch(prefix){
        case 'S': return "../../secciones_qr.php?seccion=" + encodeURIComponent(idPart);
        case 'E': return "../../equipos_qr.php?equipo=" + encodeURIComponent(idPart);
        case 'C': return "../../componentes_qr.php?componente=" + encodeURIComponent(idPart);
        case 'M':
        default:  return "../../mecanismo_qr.php?mecanismo=" + encodeURIComponent(idPart);
      }
    }

    // bind all elements of a given class
    $(".qrcode-reader").qrCodeReader();

    // bind elements by ID with specific options
    $("#openreader-multi2").qrCodeReader({multiple: true, target: "#multiple2", skipDuplicates: false});
    $("#openreader-multi3").qrCodeReader({multiple: true, target: "#multiple3"});

    // read or follow qrcode depending on the content of the target input
    $("#openreader-single2").qrCodeReader({
      callback: function(code) {
        if (code) {
          var target = detectTarget(code);
          var params = new URLSearchParams(window.location.search);
          if (params.get('ot_detalle') === '1') {
            alert('Redireccionando Mostrar Informacion de la Programacion: ' + code);
          }
          // permitir que el lector finalice (beep / UI) antes de redirigir — mejora compatibilidad iPhone
          setTimeout(function(){ window.location.href = target; }, 150);
        }
      }
    }).off("click.qrCodeReader").on("click", function(){
      var qrcode = $("#single2").val().trim();
      if (qrcode) {
        var target = detectTarget(qrcode);
        var paramsClick = new URLSearchParams(window.location.search);
        if (paramsClick.get('ot_detalle') === '1') {
          alert('Redireccionando Mostrar Informacion de la Programacion: ' + qrcode);
        }
        window.location.href = target;
      } else {
        $.qrCodeReader.instance.open.call(this);
      }
    });


  });

  // abrir cámara automáticamente si existe el parámetro ot_detalle en la URL
  (function(){
    var params = new URLSearchParams(window.location.search);
    if (!params.has('ot_detalle')) return;

    // intenta abrir el lector de varias formas
    function tryOpenReader(){
      var btn = document.getElementById('openreader-single2');

      // 1) si el plugin expuso instancia globalmente (usa en tu proyecto)
      try {
        if (window.$ && $.qrCodeReader && $.qrCodeReader.instance && typeof $.qrCodeReader.instance.open === 'function') {
          $.qrCodeReader.instance.open();
          return Promise.resolve();
        }
      } catch(e){}

      // 2) simula click en el botón (funciona si el handler no requiere gesto real)
      try {
        if (btn) {
          btn.click();
          return Promise.resolve();
        }
      } catch(e){}

      // 3) pedir permiso con getUserMedia para "desbloquear" la cámara en navegadores que lo permitan
      if (navigator.mediaDevices && navigator.mediaDevices.getUserMedia) {
        return navigator.mediaDevices.getUserMedia({ video: true })
          .then(function(stream){
            // detener inmediatamente para no dejar cámara ocupada
            stream.getTracks().forEach(function(t){ t.stop(); });
            // luego intentar abrir el plugin de nuevo (si existe)
            try {
              if (window.$ && $.qrCodeReader && $.qrCodeReader.instance && typeof $.qrCodeReader.instance.open === 'function') {
                $.qrCodeReader.instance.open();
              } else if (btn) {
                btn.click();
              }
            } catch(e){}
          });
      }

      return Promise.reject(new Error('No se pudo abrir automáticamente'));
    }

    // Ejecutar intento con pequeño retraso para asegurar inicialización
    setTimeout(function(){
      tryOpenReader().catch(function(){
        // Mostrar mensaje informando que es necesario permitir acceso o pulsar el botón
        if (!document.getElementById('autoOpenNotice')) {
          var div = document.createElement('div');
          div.id = 'autoOpenNotice';
          div.style = 'position:fixed;left:0;right:0;bottom:12px;margin:auto;max-width:520px;padding:12px;background:#fff8c4;border:1px solid #e0b400;border-radius:4px;z-index:9999;text-align:center;font-size:14px;';
          div.innerHTML = '<strong>Para escanear:</strong> Permita acceso a la cámara o pulse "Leer QRCode". <button id="openReaderManual" style="margin-left:10px;padding:6px 10px;">Abrir cámara</button>';
          document.body.appendChild(div);
          document.getElementById('openReaderManual').addEventListener('click', function(){
            // reintentar al clicar el botón del aviso
            tryOpenReader();
          });
        }
      });
    }, 350);
  })();

  // helper: make iOS use inline video and avoid fullscreen
  function ensureVideoInline(){
    var v = document.querySelector('video');
    if(!v) return;
    try{
      v.setAttribute('playsinline', '');
      v.setAttribute('webkit-playsinline', '');
      v.playsInline = true;
      // algunos navegadores requieren que el video esté silenciado para autoplay
      v.muted = true;
    }catch(e){}
  }

  // en el callback de apertura / tras abrir la instancia, llamar a ensureVideoInline
  // por ejemplo dentro de tryOpenReader().then(...)
  tryOpenReader().then(function(){
    setTimeout(ensureVideoInline, 150); // dar tiempo a que el plugin cree el <video>
  }).catch(function(){
    // fallback ya presente
  });

  // aumentar un poco el timeout antes de redirigir (mejor para iPhone)
  $("#openreader-single2").qrCodeReader({
    callback: function(code) {
      if (code) {
        var target = detectTarget(code);
        var params = new URLSearchParams(window.location.search);
        if (params.get('ot_detalle') === '1') {
          alert('Redireccionando Mostrar Informacion de la Programacion: ' + code);
        }
        // aumentar a 300 ms para iPhone
        setTimeout(function(){
          ensureVideoInline();
          window.location.href = target;
        }, 300);
      }
    }
  });
</script>


</body>
</html>