CREATE TABLE dbo.tabcomments(
    tableid              int NOT NULL PRIMARY KEY,
    comment              varchar(500),
    remarks              varchar(500),
    isrepoting           varchar(1)
)
GO


CREATE UNIQUE INDEX tabcomment_tablei_5002979112 ON dbo.tabcomments(tableid)
GO

/****** 개체: 테이블 dbo.tabcomments.    스크립트 날짜: 2006-06-26 16:51:37 ******/
if not exists (select * from dbo.sysobjects where id = object_id('dbo.tabcomments') and sysstat & 0xf = 3)
 BEGIN
CREATE TABLE tabcomments (
	tableid int NOT NULL ,
	comment varchar (500) COLLATE Korean_Wansung_CI_AS NULL ,
	remarks varchar (500) COLLATE Korean_Wansung_CI_AS NULL ,
	isrepoting varchar (1) COLLATE Korean_Wansung_CI_AS NULL ,
	 PRIMARY KEY  CLUSTERED 
	(
		tableid
	)  ON PRIMARY 
) ON PRIMARY
END

GO





CREATE TABLE dbo.colcomments(
    tableid              int NOT NULL,
    columnid             int NOT NULL,
    comment              varchar(500),
    remarks              varchar(500),
    flag                 varchar(1)
)
GO


CREATE UNIQUE INDEX colcomment_2463409611 ON dbo.colcomments(tableid, columnid)
GO


/****** 개체: 테이블 dbo.colcomments.    스크립트 날짜: 2006-06-26 16:52:05 ******/
if not exists (select * from dbo.sysobjects where id = object_id('dbo.colcomments') and sysstat & 0xf = 3)
 BEGIN
CREATE TABLE colcomments (
	tableid int NOT NULL ,
	columnid int NOT NULL ,
	comment varchar (500) COLLATE Korean_Wansung_CI_AS NULL ,
	remarks varchar (500) COLLATE Korean_Wansung_CI_AS NULL ,
	flag varchar (1) COLLATE Korean_Wansung_CI_AS NULL 
) ON PRIMARY
END

GO


