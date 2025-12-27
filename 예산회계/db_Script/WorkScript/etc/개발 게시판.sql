
DROP TABLE  DEVBOARD
GO
CREATE TABLE  DEVBOARD(
     BD_SEQ   numeric(5,0) NOT  NULL , 
     BD_ID    varchar  (30)   NULL ,
     BD_NAME    varchar  (30)   NULL ,
     BD_DEVLOPER  varchar  (30)   NULL ,
     BD_PHONE   varchar  (50)   NULL ,
     BD_SUBJECT   varchar  (255)   NULL ,
     BD_REQUEST   text    NULL ,
     BD_RESPONSE   text    NULL ,
     BD_INPUTDATE   varchar(8) DEFAULT CONVERT(VARCHAR(8),GETDATE(),112)  NULL ,
     BD_DEVDATE    varchar(8) NULL ,
     BD_CHECKDATE    varchar(8) NULL,
     BD_STATE   numeric(1,0) DEFAULT 0 NULL
)
GO
ALTER TABLE DEVBOARD ADD PRIMARY KEY (BD_SEQ)
GO
CREATE UNIQUE INDEX DEVBOARD_IDX ON DEVBOARD(BD_SEQ)
GO

--sp_help DEVBOARD

