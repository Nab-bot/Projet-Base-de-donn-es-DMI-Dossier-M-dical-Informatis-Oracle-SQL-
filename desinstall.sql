SPOOL desinstall.txt

PROMPT'>> Connexion au schéma système '

connect system/oracle

SHOW USER 

PROMPT'>> Suppression des tablespaces  '


DROP TABLESPACE DATA_DMI INCLUDING CONTENTS AND DATAFILES ;

DROP TABLESPACE INDEX_DMI INCLUDING CONTENTS AND DATAFILES ;

PROMPT'>> Suppression du schéma '

DROP USER DMI CASCADE;

PROMPT'>> Déconnexion au schéma système '

DISCONNECT

SPOOL off