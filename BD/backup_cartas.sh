#!/bin/bash

USER="cartas_db"
PASSWORD="c0ntr4s3n42018*"
DATABASE="polygraph"

FINAL_OUTPUT=/var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_arclad.sql
mysqldump -u cartas_db -p'c0ntr4s3n42018*' cartas_arclad > /var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_arclad.sql

FINAL_OUTPUT=/var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_bioenergy.sql
mysqldump -u cartas_db -p'c0ntr4s3n42018*' cartas_bioenergy > /var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_bioenergy.sql

FINAL_OUTPUT=/var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_casaluker.sql
mysqldump -u cartas_db -p'c0ntr4s3n42018*' cartas_casaluker > /var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_casaluker.sql

FINAL_OUTPUT=/var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_epm.sql
mysqldump -u cartas_db -p'c0ntr4s3n42018*' cartas_epm > /var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_epm.sql

FINAL_OUTPUT=/var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_familia.sql
mysqldump -u cartas_db -p'c0ntr4s3n42018*' cartas_familia > /var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_familia.sql

FINAL_OUTPUT=/var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_groupeseb.sql
mysqldump -u cartas_db -p'c0ntr4s3n42018*' cartas_groupeseb > /var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_groupeseb.sql

FINAL_OUTPUT=/var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_harineradelvalle.sql
mysqldump -u cartas_db -p'c0ntr4s3n42018*' cartas_harineradelvalle > /var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_harineradelvalle.sql

FINAL_OUTPUT=/var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_inicio.sql
mysqldump -u cartas_db -p'c0ntr4s3n42018*' cartas_inicio > /var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_inicio.sql

FINAL_OUTPUT=/var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_johnson.sql
mysqldump -u cartas_db -p'c0ntr4s3n42018*' cartas_johnson > /var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_johnson.sql

FINAL_OUTPUT=/var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_lajoya.sql
mysqldump -u cartas_db -p'c0ntr4s3n42018*' cartas_lajoya > /var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_lajoya.sql

FINAL_OUTPUT=/var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_lamitech.sql
mysqldump -u cartas_db -p'c0ntr4s3n42018*' cartas_lamitech > /var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_lamitech.sql

FINAL_OUTPUT=/var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_papelsa.sql
mysqldump -u cartas_db -p'c0ntr4s3n42018*' cartas_papelsa > /var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_papelsa.sql

FINAL_OUTPUT=/var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_pintuco.sql
mysqldump -u cartas_db -p'c0ntr4s3n42018*' cartas_pintuco > /var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_pintuco.sql

FINAL_OUTPUT=/var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_plastiquimica.sql
mysqldump -u cartas_db -p'c0ntr4s3n42018*' cartas_plastiquimica > /var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_plastiquimica.sql

FINAL_OUTPUT=/var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_postobon.sql
mysqldump -u cartas_db -p'c0ntr4s3n42018*' cartas_postobon > /var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_postobon.sql

FINAL_OUTPUT=/var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_prebel.sql
mysqldump -u cartas_db -p'c0ntr4s3n42018*' cartas_prebel > /var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_prebel.sql

FINAL_OUTPUT=/var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_primadera.sql
mysqldump -u cartas_db -p'c0ntr4s3n42018*' cartas_primadera > /var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_primadera.sql

FINAL_OUTPUT=/var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_protec.sql
mysqldump -u cartas_db -p'c0ntr4s3n42018*' cartas_protec > /var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_protec.sql

FINAL_OUTPUT=/var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_vidrioandino.sql
mysqldump -u cartas_db -p'c0ntr4s3n42018*' cartas_vidrioandino > /var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_vidrioandino.sql

FINAL_OUTPUT=/var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_umo.sql
mysqldump -u cartas_db -p'c0ntr4s3n42018*' cartas_umo > /var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_umo.sql

FINAL_OUTPUT=/var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_pruebas.sql
mysqldump -u cartas_db -p'c0ntr4s3n42018*' cartas_pruebas > /var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_pruebas.sql

FINAL_OUTPUT=/var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_smurfit.sql
mysqldump -u cartas_db -p'c0ntr4s3n42018*' cartas_smurfit > /var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_smurfit.sql

FINAL_OUTPUT=/var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_solenis.sql
mysqldump -u cartas_db -p'c0ntr4s3n42018*' cartas_solenis > /var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_solenis.sql

FINAL_OUTPUT=/var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_teamfoods.sql
mysqldump -u cartas_db -p'c0ntr4s3n42018*' cartas_teamfoods > /var/www/html/BD/`date +%Y%m%d`_`date +%H%M`_cartas_teamfoods.sql
