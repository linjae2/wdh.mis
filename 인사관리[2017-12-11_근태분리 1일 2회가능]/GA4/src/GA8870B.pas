unit GA8870B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QuickRpt, Qrctrls, ExtCtrls, GA5100T;

type
  TGA8870R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape29: TQRShape;
    QRShape27: TQRShape;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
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
    QRShape20: TQRShape;
    QRShape26: TQRShape;
    QRShape28: TQRShape;
    QRLabelDate: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRShape30: TQRShape;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRShape31: TQRShape;
    QRShape41: TQRShape;
    QRShape45: TQRShape;
    QRLabel39: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel46: TQRLabel;
    QRShape46: TQRShape;
    QRLabel37: TQRLabel;
    QRShape48: TQRShape;
    QRLabel38: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel48: TQRLabel;
    QRLabel47: TQRLabel;
    QRShape49: TQRShape;
    QRShape52: TQRShape;
    QRShape53: TQRShape;
    QRLabel49: TQRLabel;
    QRLabel50: TQRLabel;
    QRLabel51: TQRLabel;
    QRShape54: TQRShape;
    QRShape55: TQRShape;
    QRShape56: TQRShape;
    QRShape57: TQRShape;
    QRLabel53: TQRLabel;
    QRLabel54: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel55: TQRLabel;
    QRLabel57: TQRLabel;
    QRLabelDate3: TQRLabel;
    QRLabel59: TQRLabel;
    QRLabel60: TQRLabel;
    QRLabelNM: TQRLabel;
    QRLabelDept: TQRLabel;
    QRLabelRSN: TQRLabel;
    QRLabelDate1: TQRLabel;
    QRLabelDate2: TQRLabel;
    QRLabelID: TQRLabel;
    QRLabelTel: TQRLabel;
    QRLabelDateCount: TQRLabel;
    QRLabelDTE_CNT: TQRLabel;
    QRLabelCLS: TQRLabel;
    QRLabelDeptK: TQRLabel;
    QRLabelNMK: TQRLabel;
    QRLabelIDK: TQRLabel;
    QRLabelTelK: TQRLabel;
    QRLabelDate1K: TQRLabel;
    QRLabelDate2K: TQRLabel;
    QRLabelDateK: TQRLabel;
    QRLabelRSNK: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabelJobType: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabelPosrk: TQRLabel;
    QRLabelNM2: TQRLabel;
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
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRLabel: TQRLabel;
    QRLabelRem: TQRLabel;
    QRShape4: TQRShape;
    QRLabel2: TQRLabel;
    QRLabelBank: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
    procedure FormCreate(Sender: TObject);
  private
    Cnt : Integer;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8870R: TGA8870R;

implementation
uses mUtils, GA5110T;

{$R *.DFM}

procedure TGA8870R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA8870R := nil;
   Action := caFree;
end;

procedure TGA8870R.QuickRep1NeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  with GA5110S.SG_Grid do
  begin
        QRLabelTel.Caption := GA5110S.dbed_INTEL.Text;
        QRLabelNM.Caption := GA5110S.dbeb_NM.Text;
        QRLabelNM2.Caption := GA5110S.dbeb_NM.Text;
        QRLabelDate1.Caption
                :=  FormatDateTime('yyyy"년"  m"월"  d"일" 부터',GA5110S.dbed_SDTE.Date);
        QRLabelDate2.Caption
                :=  FormatDateTime('yyyy"년"  m"월"  d"일" 까지',GA5110S.dbed_EDTE.Date);
        QRLabelDateCount.Caption := '( ' + GA5110S.Edt_Dte_Cnt.Text   + ' ) 일간';
        QRLabelDept.Caption :=  GA5110S.dbed_DEPT.Text;
        QRLabelJobtype.Caption := GA5110S.CDSet2Lu_JOBTYPE_CD.Text;
        QRLabelPosrk.Caption := GA5110S.CDSet2Lu_POSRK_CD.Text;

        QRLabelID.Caption := GA5110S.dbed_ID.Text;
        QRLabelRSN.Caption := Trim(GA5110S.cb_Remcd.ColumnItems[GA5110S.cb_Remcd.ItemIndex,0]);
        QRLabelRem.Caption := GA5110S.dbed_REM.Text;

        QRLabelCLS.Caption := '위와 같이 휴가 ( '+Trim(GA5110S.cb_Clscd.ColumnItems[GA5110S.cb_Clscd.ItemIndex,0])+
                                      ' )를 신청하오니 허락하여 주시기 바랍니다.';
        QRLabelDate.Caption
                :=  FormatDateTime('yyyy"년"  m"월"  d"일" ',Now);

        QRLabelDTE_CNT.Caption := '접수번호 : ' + GA5110S.CDSet2ACPTNO.Text;

        //경조비신청용
        if Trim(GA5110S.Occ_Date.Text) <> '' then
        begin
           QRLabelNMK.Caption := GA5110S.dbeb_NM.Text;
           QRLabelTelK.Caption := GA5110S.dbed_INTEL.Text;
           if Length(GA5110S.Occ_Date.Text) > 0 then
             QRLabelDateK.Caption := FormatDateTime('yyyy"년" m"월" d"일"',StrToDate2(GA5110S.Occ_Date.Text));
           QRLabelDate1K.Caption :=  FormatDateTime('yyyy"년" m"월" d"일"',GA5110S.dbed_SDTE.Date);
           QRLabelDate2K.Caption :=  FormatDateTime('yyyy"년" m"월" d"일"',GA5110S.dbed_EDTE.Date);
{
      SG_Grid.Cells[1, 0] := '개인번호';
      SG_Grid.Cells[2, 0] := '성    명';
      SG_Grid.Cells[3, 0] := '근태시작일';
      SG_Grid.Cells[4, 0] := '근태종료일';
      SG_Grid.Cells[5, 0] := '근태일수';
      SG_Grid.Cells[6, 0] := '접수번호';
      SG_Grid.Cells[7, 0] := '경조발생일자';
      SG_Grid.Cells[8, 0] := '적        요';
      SG_Grid.Cells[9, 0] := '부서명';
      SG_Grid.Cells[10, 0] := '근태구분';
      SG_Grid.Cells[11, 0] := '근 태 사 유';
      SG_Grid.Cells[12, 0] := '직  종';
      SG_Grid.Cells[13, 0] := '직  급';
}

           QRLabelDeptK.Caption :=  Trim(GA5110S.sg_Grid.Cells[9,GA5110S.sg_Grid.Row]);
           QRLabelJobtype2.Caption := Trim(GA5110S.sg_Grid.Cells[12,GA5110S.sg_Grid.Row]);
           QRLabelPosrk2.Caption := Trim(GA5110S.sg_Grid.Cells[13,GA5110S.sg_Grid.Row]);
           QRLabelIDK.Caption := GA5110S.dbed_ID.Text;
           QRLabelRSNK.Caption := Trim(GA5110S.cb_Remcd.ColumnItems[GA5110S.cb_Remcd.ItemIndex,0]);
           QRLabelDate3.Caption
                  :=  FormatDateTime('yyyy"년"  m"월"  d"일" ',Now);
           QRLabelNM3.Caption := GA5110S.dbeb_NM.Text;
           QRLabelBank.Caption := GA5110S.CDSet2PY_BOOK_1.Text;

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
end;

procedure TGA8870R.FormCreate(Sender: TObject);
begin
//  Cnt := 0;
end;

end.
