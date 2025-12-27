unit GA8310B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, GA5900T;

type
  TGA8310R = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabelDate: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData3: TQRSysData;
    QRLabel9: TQRLabel;
    QRLabel19: TQRLabel;
    qrlb_Sequence: TQRLabel;
    qrl_Condition: TQRLabel;
    QRBand2: TQRBand;
    QRLabel11: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel34: TQRLabel;
    QRShape47: TQRShape;
    QRShape48: TQRShape;
    QRShape49: TQRShape;
    QRShape50: TQRShape;
    QRShape55: TQRShape;
    QRLabel54: TQRLabel;
    QRLabel55: TQRLabel;
    QRShape58: TQRShape;
    QRShape6: TQRShape;
    QRShape12: TQRShape;
    QRLabel10: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel27: TQRLabel;
    QRShape51: TQRShape;
    QRLabel31: TQRLabel;
    QRLabel39: TQRLabel;
    QRShape11: TQRShape;
    QRLabel57: TQRLabel;
    QRLabel58: TQRLabel;
    QRLabel59: TQRLabel;
    QRLabel60: TQRLabel;
    QRLabel61: TQRLabel;
    QRShape13: TQRShape;
    QRLabel62: TQRLabel;
    QRShape14: TQRShape;
    QRShape1: TQRShape;
    QRBand3: TQRBand;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel56: TQRLabel;
    QRLabel49: TQRLabel;
    QRShape10: TQRShape;
    QRShape15: TQRShape;
    QRBand4: TQRBand;
    QRLabel12: TQRLabel;
    procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    cnt1,cnt,nCol : Integer;
    cmp_str : String;
    n7,n13,n14,n15,n16,n43,n44,n45,n46,n47,n51,n52,n53,n56,n49 : Integer;
    n7t,n13t,n14t,n15t,n16t,n43t,n44t,n45t,n46t,n47t,n51t,n52t,n53t,n56t,n49t : Integer;

    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8310R: TGA8310R;

implementation

{$R *.DFM}

procedure TGA8310R.QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
begin

  if cnt < GA5900S.stgrid1.RowCount then
  begin
    QRShape10.Enabled := False;
    QRShape15.Enabled := False;

    if ( nCol <> 0 ) and ( cmp_str <> GA5900S.stgrid1.Cells[nCol,cnt] ) then
    begin
      With GA5900S.stgrid1 do
      begin
        QRShape10.Enabled := True;
        QRShape15.Enabled := True;
        QRLabel18.Caption := '';
        QRLabel2.Caption := '';
        QRLabel4.Caption := '소  계';
        QRLabel5.Caption := IntToStr(cnt1-1)+' 명';
        QRLabel6.Caption := '';
        QRLabel7.Caption := IntToStr(n7);
        QRLabel13.Caption := IntToStr(n13);
        QRLabel14.Caption := IntToStr(n14);
        QRLabel15.Caption := IntToStr(n15);
        //QRLabel16.Caption := IntToStr(n16);
        //QRLabel43.Caption := IntToStr(n43);
        //QRLabel44.Caption := IntToStr(n44);
        QRLabel45.Caption := IntToStr(n45);
        //QRLabel46.Caption := IntToStr(n46);
        //QRLabel47.Caption := IntToStr(n47);
        //QRLabel51.Caption := IntToStr(n51);
        QRLabel52.Caption := IntToStr(n52);
        QRLabel56.Caption := IntToStr(n56);
        QRLabel49.Caption := IntToStr(n49);
        QRLabel17.Caption := '';

        cmp_str := Cells[nCol,cnt];
      end;

      cnt1 := 1;
      n7 := 0;
      n13 := 0;
      n14 := 0;
      n15 := 0;
      n16 := 0;
      n43 := 0;
      n44 := 0;
      n45 := 0;
      n46 := 0;
      n47 := 0;
      n51 := 0;
      n52 := 0;
      n53 := 0;
      n56 := 0;
      n49 := 0;
    end
    else
    begin
      With GA5900S.stgrid1 do
      begin
        QRLabel18.Caption := Cells[0,cnt];
        QRLabel2.Caption := Cells[1,cnt];
        QRLabel4.Caption := Cells[2,cnt];
        QRLabel5.Caption := Cells[3,cnt];
        QRLabel6.Caption := Cells[4,cnt];
        QRLabel7.Caption := Cells[5,cnt];
        QRLabel13.Caption := Cells[6,cnt];
        QRLabel14.Caption := Cells[7,cnt];
        QRLabel15.Caption := Cells[8,cnt];
        //QRLabel16.Caption := Cells[9,cnt];
        //QRLabel43.Caption := Cells[10,cnt];
        //QRLabel44.Caption := Cells[11,cnt];
        QRLabel45.Caption := Cells[12,cnt];
        //QRLabel46.Caption := Cells[13,cnt];
        //QRLabel47.Caption := Cells[14,cnt];
        //QRLabel51.Caption := Cells[15,cnt];
        QRLabel52.Caption := Cells[16,cnt];
        QRLabel56.Caption := Cells[18,cnt];
        QRLabel49.Caption := Cells[19,cnt];
        QRLabel17.Caption := Cells[20,cnt];

        n7 := StrToInt(Cells[5,cnt])+n7;
        n13 := StrToInt(Cells[6,cnt])+n13;
        n14 := StrToInt(Cells[7,cnt])+n14;
        n15 := StrToInt(Cells[8,cnt])+n15;
        n16 := StrToInt(Cells[9,cnt])+n16;
        n43 := StrToInt(Cells[10,cnt])+n43;
        n44 := StrToInt(Cells[11,cnt])+n44;
        n45 := StrToInt(Cells[12,cnt])+n45;
        n46 := StrToInt(Cells[13,cnt])+n46;
        n47 := StrToInt(Cells[14,cnt])+n47;
        n51 := StrToInt(Cells[15,cnt])+n51;
        n52 := StrToInt(Cells[16,cnt])+n52;
        n53 := StrToInt(Cells[17,cnt])+n53;
        n56 := StrToInt(Cells[18,cnt])+n56;
        n49 := StrToInt(Cells[19,cnt])+n49;

        n7t := StrToInt(Cells[5,cnt])+n7t;
        n13t := StrToInt(Cells[6,cnt])+n13t;
        n14t := StrToInt(Cells[7,cnt])+n14t;
        n15t := StrToInt(Cells[8,cnt])+n15t;
        n16t := StrToInt(Cells[9,cnt])+n16t;
        n43t := StrToInt(Cells[10,cnt])+n43t;
        n44t := StrToInt(Cells[11,cnt])+n44t;
        n45t := StrToInt(Cells[12,cnt])+n45t;
        n46t := StrToInt(Cells[13,cnt])+n46t;
        n47t := StrToInt(Cells[14,cnt])+n47t;
        n51t := StrToInt(Cells[15,cnt])+n51t;
        n52t := StrToInt(Cells[16,cnt])+n52t;
        n53t := StrToInt(Cells[17,cnt])+n53t;
        n56t := StrToInt(Cells[18,cnt])+n56t;
        n49t := StrToInt(Cells[19,cnt])+n49t;

        Inc(cnt);
        Inc(cnt1);
      end;
    end;
    MoreData := True;
  end
  else
  begin
    if cnt = GA5900S.stgrid1.RowCount then
    begin
      QRShape10.Enabled := True;
      QRShape15.Enabled := True;

      With GA5900S.stgrid1 do
      begin
        QRLabel18.Caption := '';
        QRLabel2.Caption := '';
        QRLabel4.Caption := '소  계';
        QRLabel5.Caption := IntToStr(cnt1-1)+' 명';
        QRLabel6.Caption := '';
        QRLabel7.Caption := IntToStr(n7);
        QRLabel13.Caption := IntToStr(n13);
        QRLabel14.Caption := IntToStr(n14);
        QRLabel15.Caption := IntToStr(n15);
        //QRLabel16.Caption := IntToStr(n16);
        //QRLabel43.Caption := IntToStr(n43);
        //QRLabel44.Caption := IntToStr(n44);
        QRLabel45.Caption := IntToStr(n45);
        //QRLabel46.Caption := IntToStr(n46);
        //QRLabel47.Caption := IntToStr(n47);
        //QRLabel51.Caption := IntToStr(n51);
        QRLabel52.Caption := IntToStr(n52);
        QRLabel56.Caption := IntToStr(n56);
        QRLabel49.Caption := IntToStr(n49);
        QRLabel17.Caption := '';
        Inc(cnt);
        MoreData := True;
      end
    end
    else if cnt = GA5900S.stgrid1.RowCount+1 then
    begin
      QRShape10.Enabled := False;
      QRShape15.Enabled := True;

      With GA5900S.stgrid1 do
      begin
        QRLabel18.Caption := '';
        QRLabel2.Caption := '';
        QRLabel4.Caption := '총  계';
        QRLabel5.Caption := IntToStr(cnt-2)+' 명';
        QRLabel6.Caption := '';

        QRLabel7.Caption := IntToStr(n7t);
        QRLabel13.Caption := IntToStr(n13t);
        QRLabel14.Caption := IntToStr(n14t);
        QRLabel15.Caption := IntToStr(n15t);
        //QRLabel16.Caption := IntToStr(n16t);
        //QRLabel43.Caption := IntToStr(n43t);
        //QRLabel44.Caption := IntToStr(n44t);
        QRLabel45.Caption := IntToStr(n45t);
        //QRLabel46.Caption := IntToStr(n46t);
        //QRLabel47.Caption := IntToStr(n47t);
        //QRLabel51.Caption := IntToStr(n51t);
        QRLabel52.Caption := IntToStr(n52t);
        QRLabel56.Caption := IntToStr(n56t);
        QRLabel49.Caption := IntToStr(n49t);
        QRLabel17.Caption := '';
        Inc(cnt);
        MoreData := True;
      end
    end
    else
      MoreData := False;
  end;
end;

procedure TGA8310R.FormCreate(Sender: TObject);
begin
  cnt := 1;
  cnt1 := 1;
  nCol := 0;
  if GA5900S.pn_Seq1.Caption = '부서명' then
    nCol := 4
  else if GA5900S.pn_Seq1.Caption = '직 종' then
    nCol := 21
  else if GA5900S.pn_Seq1.Caption = '직 급' then
    nCol := 22;

  n7 := 0;
  n13 := 0;
  n14 := 0;
  n15 := 0;
  n16 := 0;
  n43 := 0;
  n44 := 0;
  n45 := 0;
  n46 := 0;
  n47 := 0;
  n51 := 0;
  n52 := 0;
  n53 := 0;
  n56 := 0;
  n49 := 0;
  n7t := 0;
  n13t := 0;
  n14t := 0;
  n15t := 0;
  n16t := 0;
  n43t := 0;
  n44t := 0;
  n45t := 0;
  n46t := 0;
  n47t := 0;
  n51t := 0;
  n52t := 0;
  n53t := 0;
  n56t := 0;
  n49t := 0;

  cmp_str := GA5900S.stgrid1.Cells[nCol,1];
end;

procedure TGA8310R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GA8310R := nil;
  Action := CaFree;
end;

end.
