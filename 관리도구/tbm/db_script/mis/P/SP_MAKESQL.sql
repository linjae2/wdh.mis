/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : SP_MAKESQL                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : May 29 2006  2:02PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : SP_MAKESQL                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'SP_MAKESQL')
begin
    DROP procedure SP_MAKESQL
end
goCREATE PROCEDURE SP_MAKESQL(@TABNAME VARCHAR(50))AS
BEGIN

    CREATE TABLE #TEMP_SQL(ID INT PRIMARY KEY , SQLSTMT VARCHAR(9000))

    DECLARE @COLNAME VARCHAR(50),
            @COLTYPE VARCHAR(20),
            @COLCNT  INT,
            @keycnt smallint,
            @indexid smallint,
            @i smallint

    DECLARE CUR_COLINFO CURSOR FOR
        SELECT c.name, t.name + '('+case when isnull(c.prec,0) > 0 then convert(varchar,c.prec)+','+convert(varchar,c.scale) else convert(varchar, c.length) end+')'
          FROM syscolumns c, systypes t
         WHERE c.id = object_id(@TABNAME)
           AND c.usertype = t.usertype
         ORDER BY c.colid

    OPEN  CUR_COLINFO

    FETCH CUR_COLINFO INTO @COLNAME, @COLTYPE
    --SET @SQLSTMT = @COLNAME
    --INSERT INTO #TEMP_SQL(ID, SQLSTMT) VALUES (1, @COLNAME + ' /* ' + @COLTYPE + ' */ ')
    INSERT INTO #TEMP_SQL(ID, SQLSTMT) VALUES (1, @COLNAME)
    INSERT INTO #TEMP_SQL(ID, SQLSTMT) VALUES (2, @COLNAME + ' = @' + @COLNAME)
    INSERT INTO #TEMP_SQL(ID, SQLSTMT) VALUES (3, '')
    INSERT INTO #TEMP_SQL(ID, SQLSTMT) VALUES (4, @COLNAME )
    INSERT INTO #TEMP_SQL(ID, SQLSTMT) VALUES (5, '@'+@COLNAME )

    SET @COLCNT = 0

    WHILE @@SQLSTATUS = 0 BEGIN

        --SET @SQLSTMT = @SQLSTMT + ','+CHAR(9) + @COLNAME
        UPDATE #TEMP_SQL SET SQLSTMT = SQLSTMT + ', '+ @COLNAME WHERE ID = 1
        UPDATE #TEMP_SQL SET SQLSTMT = SQLSTMT +CHAR(10)+ ',' +CHAR(9)+ @COLNAME + ' = @' + @COLNAME WHERE ID = 2

        UPDATE #TEMP_SQL SET SQLSTMT = SQLSTMT + ', '+ @COLNAME WHERE ID = 4
        UPDATE #TEMP_SQL SET SQLSTMT = SQLSTMT + ', '+ '@' + @COLNAME WHERE ID = 5

        IF (@COLCNT > 0) AND (@COLCNT - (@COLCNT / 5 * 5)) = 0 BEGIN
            --SET @SQLSTMT = @SQLSTMT+ CHAR(13)
            UPDATE #TEMP_SQL SET SQLSTMT = SQLSTMT + CHAR(10) WHERE ID = 1
            UPDATE #TEMP_SQL SET SQLSTMT = SQLSTMT + CHAR(10) WHERE ID = 4
            UPDATE #TEMP_SQL SET SQLSTMT = SQLSTMT + CHAR(10) WHERE ID = 5
        END

        FETCH CUR_COLINFO INTO @COLNAME, @COLTYPE

        SET @COLCNT = @COLCNT + 1

    END -- WHILE

    CLOSE CUR_COLINFO
    DEALLOCATE CURSOR CUR_COLINFO

    UPDATE #TEMP_SQL SET SQLSTMT = 'SELECT ' + SQLSTMT + CHAR(10) + 'FROM '+ @TABNAME + CHAR(10) + 'WHERE 1=1' WHERE ID = 1
    UPDATE #TEMP_SQL SET SQLSTMT = 'UPDATE ' + SQLSTMT + CHAR(10) + 'FROM '+ @TABNAME + CHAR(10) + 'WHERE 1=1' WHERE ID = 2
    UPDATE #TEMP_SQL SET SQLSTMT = 'DELETE ' + SQLSTMT + CHAR(10) + 'FROM '+ @TABNAME + CHAR(10) + 'WHERE 1=1' WHERE ID = 3

    UPDATE #TEMP_SQL SET SQLSTMT = 'INSERT INTO ' + @TABNAME + ' (' + SQLSTMT + ')' WHERE ID = 4
    UPDATE #TEMP_SQL SET SQLSTMT = 'VALUES (' + SQLSTMT + ')' WHERE ID = 5

    select @keycnt=keycnt, @indexid=indid
         from sysindexes
        where id = object_id(@TABNAME)
         and indid > 0 /* make sure it is an index */
          and status2 & 2 = 2 /* make sure it is a declarative constr */
          and status & 2048 = 2048

    SET @i = 1

 while @i <= @keycnt begin
        UPDATE #TEMP_SQL SET SQLSTMT = SQLSTMT + CHAR(10) + ' AND '+ index_col(@TABNAME, @indexid, @i, user_id()) + ' = @' + index_col(@TABNAME, @indexid, @i, user_id()) WHERE ID = 1
        UPDATE #TEMP_SQL SET SQLSTMT = SQLSTMT + CHAR(10) + ' AND '+ index_col(@TABNAME, @indexid, @i, user_id()) + ' = @' + index_col(@TABNAME, @indexid, @i, user_id()) WHERE ID = 2        UPDATE #TEMP_SQL SET SQLSTMT = SQLSTMT + CHAR(10) + ' AND '+ index_col(@TABNAME, @indexid, @i, user_id())
+ ' = @' + index_col(@TABNAME, @indexid, @i, user_id()) WHERE ID = 3

        SET @i = @i + 1
    End

    SELECT #TEMP_SQL.ID, #TEMP_SQL.SQLSTMT FROM #TEMP_SQL

    DROP TABLE #TEMP_SQL

END

