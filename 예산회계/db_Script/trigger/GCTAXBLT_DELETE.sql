/*****************************************************************************/
/*  TRIGGER 명   :   계산서및 세금계산서 삭제값 백업 트리거                  */
/*  DB 명        :   mis                                                     */
/*  Procedure ID :   GCTAXBLT_DELETE                                         */
/*  내    용     :   데이터 삭제시 삭제되는 자료를 백업하기위함.             */
/*  개발일자     :   2005.10                                                 */
/*  개 발 자     :                                                           */
/*****************************************************************************/

/* 이미 존재하는 트리거이면 삭제한다. */
IF EXISTS 
  ( select 1 
     from sysobjects 
    where type = 'TR'
      and name = 'GCTAXBLT_DELETE')
BEGIN
    DROP TRIGGER GCTAXBLT_DELETE
END
GO

CREATE TRIGGER GCTAXBLT_DELETE ON GCTAXBLT FOR DELETE
AS
BEGIN
    INSERT INTO GCTAXBLT_HT
    SELECT * FROM deleted

    RETURN
END
GO