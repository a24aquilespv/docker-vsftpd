Instala o paquete vsftpd e configurao da seguinte maneira:

    A mensaxe de benvida debe ser un ASCII Art da personaxe "Gandalf o Gris"
    Habilita o permiso de escritura aos usuarios locais. Cando suban ficheiros, deben perder o permiso de execución para o grupo e para outros.
    Impide o acceso de todos os usuarios locais fora do seu diectorio home permitindo que poidan escribir so no directorio public_html do seu directorio home.
    Habilita o acceso anónimo no directorio /sauron, permitindo subir ficheiros e crear directorios. O propietario de tales ficheiros debe ser o usuario saruman
    Instala un certificado dixital, para poder encriptar as transferencias. Probao instalando o paquete ftp-ssl nun cliente.
    Habilita as cuotas de disco dos usuarios, limitandoas a 10 Mb por usuario.
    Establece como tempo de inactividade máximo 60 segundos, e de tempo de inactividade nas transferencias 90 segundos.
    Non poderán conectarse máis de 4 sesións simultaneas nin máis de 2 por enderezo IP do cliente.
    Establece o ficheiro de log, en /var/log/ftp.log

Autocorrección

    Pode verse a mensaxe de benvida, cando se conecta un usuario.
    Os usuarios poden subir ficheiros. Os ficheiros perden o permiso de execución pero conservan o de escritura.
    Os usuairos locais aparecen aillados, e no poden subir ficheiros ao seu directorio home, pero si ao directorio public_html
    O usuario anonymous pode entrar e ver o contido do directorio /sauron. O usuario anonymous pode subir ficheiros e crear directorios, e o seu propietario e o usuario saruman.
    O cliente, ten as conexións encriptadas.
    Despoois de 60 segundos as conexións deberían estar pechadas
    Se se fan 5 conexións simultaneas (necesitas 3 equipos), a 5ª non pode conectar. A 3ª desde un mesmo equipo, tampouco consigue conectar.
    Aparece un log de conexións en /var/log/ftp.log
