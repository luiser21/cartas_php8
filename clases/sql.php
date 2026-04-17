<?php
class sql {

    public $error = ['Codigo' => 0, 'Mensaje' => 'Error en la aplicación'];
    public $ok;
    public $selector;
    public $resultado;
    public $lastInsertId = false;
    public $mysqli;
    public $debug;

    function __construct($host = 'localhost', $user = 'ingenigs_cartas_db', $pass = 'c0ntr4s3n42018*', $db = 'ingenigs_cartas_pruebas') {
        if (isset($_SESSION['bdatos'])) {
            if ($_SERVER['PHP_SELF'] == '/carlub/usuarios.php' || $_SERVER['PHP_SELF'] == '/carlub/parametros.php') {
                $db = 'ingenigs_carlub_usuarios';
            } else {
                $db = $_SESSION['bdatos'];
            }
        }
        $this->mysqli = new mysqli($host, $user, $pass, $db);
        if ($this->mysqli->errno)
            echo 'Error numero: ' . $this->mysqli->errno . ' <hr> Verificar:' . $this->mysqli->error . '<hr>';
    }

    function InsertSql($Tabla, $Campos, $Valores, $error = '') {
        $query = "INSERT INTO " . $Tabla . "(" . $Campos . ") VALUES (" . $Valores . ")";
        $req = $this->mysqli->query($query);
        if ($error == 1)
            echo "<hr> " . $query . " <hr>";
        if (!$req)
            echo $query . "<hr><B>Error " . $this->mysqli->errno . " :</B> " . $this->mysqli->error;
        return $this->mysqli->insert_id;
    }

    function SelSql($Campos, $Tabla, $Condicion, $error = '') {
        $query = "SELECT " . $Campos . " FROM " . $Tabla . " WHERE " . $Condicion;
        $req = $this->mysqli->query($query);
        if ($error == 1)
            echo "<hr> " . $query . " <hr>";
        if (!$req) {
            echo "<B>Error " . $this->mysqli->errno . " :</B> " . $this->mysqli->error . "<br><hr>" . $query;
            exit;
        }
        if ($req->num_rows == 0) {
            echo $error;
            return $req;
        }
        return $req;
    }

    function DelSql($Tabla, $Condicion, $error = '') {
        $query = "DELETE FROM " . $Tabla . " WHERE " . $Condicion;
        $req = $this->mysqli->query($query);
        if ($error == 1)
            echo "<hr> " . $query . " <hr>";
        if (!$req) {
            echo "<B>Error " . $this->mysqli->errno . " :</B> " . $this->mysqli->error;
            exit;
        }
    }

    function ActSql($Tabla, $Parametros, $Condicion, $error = '') {
        $query = "UPDATE " . $Tabla . " SET " . $Parametros . " WHERE " . $Condicion;
        if ($error == 1)
            echo "<br><hr> " . $query . " <hr>";
        $req = $this->mysqli->query($query);
        if (!$req)
            echo "<B>Error " . $this->mysqli->errno . " :</B> " . $this->mysqli->error;
    }

    function Query($query) {
        $this->mysqli->query($query);
    }

    public function QuerySql($query, $mostrar = false) {
        if ($mostrar) {
            echo '<pre>' . $mostrar . '</pre>';
        }
        $this->mysqli->query($query);
        if ($this->mysqli->errno) {
            if ($this->mysqli->errno == 1062) {
                throw new Exception('Ya existe un registro con el valor <strong>' . strstr(strstr($this->mysqli->error, "'"), 'for', true) . '</strong>');
            }
            throw new Exception('Error numero: ' . $this->mysqli->errno . ' <hr> Verificar:' . $this->mysqli->error . '<hr> Consulta:' . $query, 99);
        }
        $this->lastInsertId = $this->mysqli->insert_id;
        return str_contains($query, 'UPDATE') ? $this->mysqli->affected_rows : $this->mysqli->insert_id;
    }

    function updateMasivo($table = '', $data = [], $identificator = '') {
        if ($table === '')
            throw new Exception('Tabla es obligatoria', 99);
        if (!is_array($data))
            throw new Exception('Data debe ser un array()', 99);
        if (empty($data))
            throw new Exception('Data es vacio', 1);
        if ($identificator === '')
            throw new Exception('Identificator no es valido', 99);
        if (!$this->array_key_exists_r($identificator, $data))
            throw new Exception('No existe identificador para clausula Where', 99);

        $sql  = "UPDATE $table SET ";
        $keys = array_keys($data[0]);
        $i    = 1;
        $identificators = [];

        foreach ($keys as $key) {
            if ($key != $identificator) {
                $sql .= "$key = CASE";
                foreach ($data as $value) {
                    array_push($identificators, $value[$identificator]);
                    if ($key != $identificator) {
                        $val  = is_numeric($value[$identificator]) ? $value[$identificator] : "'" . $value[$identificator] . "'";
                        $sql .= " WHEN {$identificator} = {$val} THEN '{$value[$key]}' ";
                    }
                }
                $sql .= " ELSE {$key}";
                $sql .= ($i === count($keys) - 1) ? ' END' : ' END,';
                $i++;
            }
        }
        $sql .= ' WHERE ' . $identificator . ' IN (' . implode(',', array_unique($identificators)) . ')';
        return $this->QuerySql($sql);
    }

    function array_key_exists_r($needle, $haystack) {
        $result = array_key_exists($needle, $haystack);
        if ($result) return $result;
        foreach ($haystack as $v) {
            if (is_array($v))
                $result = $this->array_key_exists_r($needle, $v);
            if ($result) return $result;
        }
        return $result;
    }

    public function Consulta($Consulta, $showQuery = false) {
        $result = $this->mysqli->query($Consulta);
        if ($this->mysqli->errno) {
            echo 'Error en db numero: ' . $this->mysqli->errno . ' <hr> Verificar:' . $this->mysqli->error . '<hr> Consulta:' . $Consulta . ' <hr>';
            return [];
        }
        $counter = 0;
        $r = [];
        while ($data = $result->fetch_assoc()) {
            foreach ($data as $field => $value)
                $r[$counter][$field] = $value;
            $counter++;
        }
        return $r;
    }

    function Make_Table($IdTabla, $CampoNuevo) {
        $query = "CREATE TABLE `Frm_$IdTabla` (
          `id` int(11) NOT NULL auto_increment,
          $CampoNuevo
          PRIMARY KEY (`id`)
        ) ENGINE=MyISAM";
        $req = $this->mysqli->query($query);
        if (!$req)
            echo $this->mysqli->error;
    }

    function eliminar_Tabla($Tabla) {
        $query = "DROP TABLE $Tabla";
        $req   = $this->mysqli->query($query);
        if (!$req)
            echo "<B>Error " . $this->mysqli->errno . " :</B> " . $this->mysqli->error;
    }

    public function Consulta2($Consulta, $showQuery = false) {
        $sentencias = explode(';', $Consulta);
        foreach ($sentencias as $sentencia) {
            $sentencia = trim($sentencia);
            if ($sentencia !== '')
                $this->mysqli->query($sentencia);
        }
        return '<div class="success-response sql-import-response">SQL file imported exitosamente..</div>';
    }
}
?>
