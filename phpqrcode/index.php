<?php    
    //set it to writable location, a place for temp generated PNG files
    $PNG_TEMP_DIR = dirname(__FILE__).DIRECTORY_SEPARATOR.'temp'.DIRECTORY_SEPARATOR;
    
    //html PNG location prefix
    $PNG_WEB_DIR = 'temp/';

    include "qrlib.php";     
    //ofcourse we need rights to create temp dir
    if (!file_exists($PNG_TEMP_DIR))
        mkdir($PNG_TEMP_DIR);   
    
    $matrixPointSize = min(max((int)7, 1), 10);

	$_REQUEST['data']='MECANISMO';
    $filename = $PNG_TEMP_DIR.md5($_REQUEST['data'].'|L|'.$matrixPointSize).'.png';
    QRcode::png($_REQUEST['data'], $filename, 'L', $matrixPointSize, 2);    
        
             
    //display generated file
    echo '<img src="'.$PNG_WEB_DIR.basename($filename).'" />';  
 
 ?>  

    