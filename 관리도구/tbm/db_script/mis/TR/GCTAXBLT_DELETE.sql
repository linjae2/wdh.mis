/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : GCTAXBLT_DELETE                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Oct 25 2005  4:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : GCTAXBLT_DELETE                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'TR'
               and name = 'GCTAXBLT_DELETE')
begin
    DROP procedure GCTAXBLT_DELETE
end
go
CREATE TRIGGER GCTAXBLT_DELETE ON GCTAXBLT FOR DELETE
AS
BEGIN
    INSERT INTO GCTAXBLT_HT
    SELECT deleted.HOSPI, deleted.FIS_YR, deleted.QUARTER, deleted.SEQ, deleted.BOOK_NO, deleted.ISSUE_DTE, deleted.REGDTE, deleted.REG_USR, deleted.VALID, deleted.BOOK_NO2, deleted.SEQNO, deleted.MTR_CLS_CD, deleted.TAXBIL_CD, deleted.BUY_YN, deleted.VENDOR_CD, deleted.SUP_MONY, deleted.TAX, deleted.SLPNO, deleted.ROWNO, deleted.MONY, deleted.TEXT, deleted.COST_UNT, deleted.PUTIN_NO, deleted.BIL_GUBUN, delete
d.MAGAM_YN, deleted.SLIPFT_NO, deleted.PSLPFT_NO FROM deleted

    RETURN
END

