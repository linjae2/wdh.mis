unit GA9700B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QuickRpt, Qrctrls, ExtCtrls;

type
  TGA9700R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRSysData1: TQRSysData;
    QRSysData2: TQRSysData;
    QRShape13: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRShape14: TQRShape;
    QRLabel9: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel16: TQRLabel;
    QRShape31: TQRShape;
    QRShape41: TQRShape;
    QRShape45: TQRShape;
    QRLabel39: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel37: TQRLabel;
    QRShape48: TQRShape;
    QRLabel48: TQRLabel;
    QRLabel57: TQRLabel;
    QRLabelDate3: TQRLabel;
    QRLabel59: TQRLabel;
    QRLabel60: TQRLabel;
    QRLabelDept: TQRLabel;
    QRLabelNMK: TQRLabel;
    QRLabelIDK: TQRLabel;
    QRLabelTelK: TQRLabel;
    QRLabelDateK: TQRLabel;
    QRLabelRSNK: TQRLabel;
    QRLabelNM3: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabelJobtype2: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabelPosrk2: TQRLabel;
    QRShp_5: TQRShape;
    QRShp_4: TQRShape;
    QRShp_3: TQRShape;
    QRShp_2: TQRShape;
    QRShp_1: TQRShape;
    QRShp_7: TQRShape;
    QRlbl_1: TQRLabel;
    QRlbl_2: TQRLabel;
    QRlbl_3: TQRLabel;
    QRlbl_4: TQRLabel;
    QRlbl_5: TQRLabel;
    QRShape1: TQRShape;
    QRShape4: TQRShape;
    QRLabel2: TQRLabel;
    QRLabelBank: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel10: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    Cnt : Integer;
  public
    { Public declarations }
  end;

var
  GA9700R: TGA9700R;

implementation

uses mUtils;

{$R *.DFM}

procedure TGA9700R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA9700R := nil;
   Action := caFree;
end;

procedure TGA9700R.QuickRep1NeedData(Sender: TObject;
  var MoreData: Boolean);
begin
(*
  with GA5100S.DBgrid2.SelectedRows do
  begin
    if Cnt <= Count-1 then
    begin
      if IndexOf(Items[Cnt]) > -1 then
      begin
        GA5100S.DBGrid2.Datasource.Dataset.Bookmark:= Items[Cnt];

        QRLabelTel.Caption := GA5100S.CDSetnmINTEL.Text;
        QRLabelNM.Caption := GA5100S.CDSet2NM.Text;
        QRLabelNM2.Caption := GA5100S.CDSet2NM.Text;
        QRLabelDate1.Caption
                :=  FormatDateTime('yyyy"년"  m"월"  d"일" 부터',StrToDate2(GA5100S.CDSet2SDTE.Text));
        QRLabelDate2.Caption
                :=  FormatDateTime('yyyy"년"  m"월"  d"일" 까지',StrToDate2(GA5100S.CDSet2EDTE.Text));
        QRLabelDateCount.Caption := '( '
                                         + GA5100S.CDSet2DTE_CNT.Text
                                         + ' ) 일간';
        QRLabelDept.Caption :=  GA5100S.CDSet2Lu_DEPT_CD.Text;
        QRLabelJobtype.Caption := GA5100S.CDSet2Lu_JOBTYPE_CD.Text;
        QRLabelPosrk.Caption := GA5100S.CDSet2Lu_POSRK_CD.Text;

        QRLabelID.Caption := GA5100S.CDSet2ID.Text;
        QRLabelRSN.Caption := GA5100S.CDSet2Lu_RSN_CD.Text;
        QRLabelRem.Caption := GA5100S.CDSet2REM.Text;

        QRLabelCLS.Caption := '위와 같이 휴가 ( '+GA5100S.CDSet2Lu_CLS_CD.Text+
                                      ' )를 신청하오니 허락하여 주시기 바랍니다.';
        QRLabelDate.Caption
                :=  FormatDateTime('yyyy"년"  m"월"  d"일" ',GA5100S.DTP1.Date);

        QRLabelDTE_CNT.Caption := '접수번호 : '
                                       + GA5100S.CDSet2ACPTNO.Text;

        //경조비신청용
        if Trim(GA5100S.CDSet2OCC_DTE.Text) <> '' then
        begin
           QRLabelNMK.Caption := GA5100S.CDSet2NM.Text;
           QRLabelTelK.Caption := GA5100S.CDSetnmINTEL.Text;
           if Length(GA5100S.CDSet2OCC_DTE.Text) > 0 then
             QRLabelDateK.Caption := FormatDateTime('yyyy"년" m"월" d"일"',StrToDate2(GA5100S.CDSet2OCC_DTE.Text));
           QRLabelDate1K.Caption
                   :=  FormatDateTime('yyyy"년" m"월" d"일"',StrToDate2(GA5100S.CDSet2SDTE.Text));
           QRLabelDate2K.Caption
                   :=  FormatDateTime('yyyy"년" m"월" d"일"',StrToDate2(GA5100S.CDSet2EDTE.Text));
           QRLabelDeptK.Caption :=  GA5100S.CDSet2Lu_DEPT_CD.Text;
           QRLabelJobtype2.Caption := GA5100S.CDSet2Lu_JOBTYPE_CD.Text;
           QRLabelPosrk2.Caption := GA5100S.CDSet2Lu_POSRK_CD.Text;
           QRLabelIDK.Caption := GA5100S.CDSet2ID.Text;
           QRLabelRSNK.Caption := GA5100S.CDSet2Lu_RSN_CD.Text;
           QRLabelDate3.Caption
                  :=  FormatDateTime('yyyy"년"  m"월"  d"일" ',GA5100S.DTP1.Date);
           QRLabelNM3.Caption := GA5100S.CDSet2NM.Text;
           QRLabelBank.Caption := GA5100S.CDSet2PY_BOOK_1.Text;
        end
        else  //경조사항이 없을때
        begin
           QRLabelNMK.Caption := '';
           QRLabelTelK.Caption := '';
           QRLabelDateK.Caption := '';
           QRLabelDate1K.Caption := '';
           QRLabelDate2K.Caption := '';
           QRLabelDeptK.Caption := '';
           QRLabelIDK.Caption := '';
           QRLabelRSNK.Caption := '';
           QRLabelJobtype2.Caption := '';
           QRLabelPosrk2.Caption := '';
           QRLabelNM3.Caption := '';
           QRLabelBank.Caption := '';
        end;
      end;
      Inc(Cnt);
      MoreData := True;
    end
    else
      MoreData := False;
      //Cnt := 0;
  end;
*)
end;

procedure TGA9700R.FormCreate(Sender: TObject);
begin
//  Cnt := 0;
end;

end.
