
alter session set current_schema = axis;
/************************************************************* 27/02/2026*******************************************************************
     Aranda         226337
     Version       	02.
     Desarrollador  Aljadit Toro Coronado (Fabrica Software INFORCOL)
     Fecha          27/02/2026
     Descripcion    00226337: Error cargue de asegurados en calculo de prima póliza 3100032458 
*******************************************************************************************************************************************/
set serveroutput on;
--
BEGIN
--
    DELETE FROM LOG_INSTALACION
        WHERE CODIGO = 'AR226337_V2';
    --
    INSERT INTO LOG_INSTALACION(FECHA  , 
                                USUARIO,
                                ERROR  , 
                                CODIGO ,
                                TITULO ,
                                MODULOS)
                        VALUES (F_sysdate, 
                                F_USER, 
                                NULL, 
                                'AR226337_V2',
                                '00226337: Error cargue de asegurados en calculo de prima póliza 3100032458 ',
                                'GARANSEG,PREGUNGARANSEG');
	--							
    DBMS_OUTPUT.put_line('LOG_INSTALACION: LOG DE SCRIPT REGISTRADO CORRECTAMENTE');
	DBMS_OUTPUT.put_line('------------------------------------------------------------------------------------------------------------'); 
	--
EXCEPTION
  WHEN OTHERS 
  THEN
	ROLLBACK;
    DBMS_OUTPUT.put_line('LOG_INSTALACION : '||SQLERRM);
	DBMS_OUTPUT.put_line('------------------------------------------------------------------------------------------------------------');   
--
END;
/
 ------------------------------------------------------------------------------------------------------------------------------------
 -------------------------------------------------------Actualización de tabla garanseg-----------------------------------
	BEGIN
    --
     UPDATE GARANSEG
    SET IPRIANU = 13000,IPRITOT=13000,IPRICOM =13000,IPRITAR=13000
    WHERE SSEGURO = 7933868
    and nmovimi =1
    and cgarant =402;
    --
	 UPDATE AXIS.pregungaranseg
    SET CRESPUE = 13000
    WHERE SSEGURO = 7933868
    and nmovimi =1
    and cgarant =402
    and cpregun =9855;
	--
    

    DBMS_OUTPUT.put_line('UPDATE EN LA TABLA GARANSEG  Y PREGUNGARANSEG, 3100032458   CORRECTO: ' 
                         || SQLERRM || ' . ' || SQL%ROWCOUNT || ' FILAS ACTUALIZADAS');

    COMMIT;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.put_line('ERROR EN ACTUALIZACION 27/02/2026_01_SCRIPT_AR_226337_V1 SCRIPT: '||SQLERRM);
--
END;
/
