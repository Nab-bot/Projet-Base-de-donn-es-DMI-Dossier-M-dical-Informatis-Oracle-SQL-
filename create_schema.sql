SPOOL create_schema.txt

connect system/oracle

SHOW USER 


PROMPT'>> Création du schéma  '

CREATE USER DMI IDENTIFIED BY oracle ;

GRANT connect TO DMI ;

GRANT create table TO DMI ;

GRANT create view TO DMI ;

GRANT create any index TO DMI ;

GRANT create synonym TO DMI ;

GRANT create sequence TO DMI ;



SPOOL off