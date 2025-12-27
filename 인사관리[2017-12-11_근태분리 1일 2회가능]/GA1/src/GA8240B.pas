unit GA8240B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls;

type
  TGA8240R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel18: TQRLabel;
    QRSysData3: TQRSysData;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabelCondition: TQRLabel;
    ColumnHeaderBand1: TQRBand;
    QRLabel6: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel7: TQRLabel;
    QRL_18: TQRLabel;
    QRL_19: TQRLabel;
    QRL_20: TQRLabel;
    QRL_21: TQRLabel;
    QRL_22: TQRLabel;
    QRL_23: TQRLabel;
    QRL_24: TQRLabel;
    QRL_25: TQRLabel;
    QRL_26: TQRLabel;
    QRL_27: TQRLabel;
    QRL_28: TQRLabel;
    QRL_29: TQRLabel;
    QRL_30: TQRLabel;
    QRL_31: TQRLabel;
    QRL_32: TQRLabel;
    QRL_33: TQRLabel;
    QRL_34: TQRLabel;
    QRL_35: TQRLabel;
    QRL_36: TQRLabel;
    QRL_37: TQRLabel;
    QRL_38: TQRLabel;
    QRL_39: TQRLabel;
    QRL_40: TQRLabel;
    QRL_41: TQRLabel;
    QRL_42: TQRLabel;
    QRL_43: TQRLabel;
    QRL_44: TQRLabel;
    QRL_45: TQRLabel;
    QRL_46: TQRLabel;
    QRL_47: TQRLabel;
    QRL_48: TQRLabel;
    QRL_49: TQRLabel;
    QRL_50: TQRLabel;
    QRL_51: TQRLabel;
    QRL_52: TQRLabel;
    QRL_53: TQRLabel;
    QRL_54: TQRLabel;
    QRL_55: TQRLabel;
    QRL_56: TQRLabel;
    QRL_57: TQRLabel;
    QRL_58: TQRLabel;
    QRL_59: TQRLabel;
    QRL_60: TQRLabel;
    QRL_61: TQRLabel;
    QRL_62: TQRLabel;
    QRL_63: TQRLabel;
    QRL_64: TQRLabel;
    QRL_65: TQRLabel;
    QRLabel57: TQRLabel;
    QRShape1: TQRShape;
    QRBand1: TQRBand;
    QRSysData1: TQRSysData;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBL_18: TQRDBText;
    QRDBL_19: TQRDBText;
    QRDBL_20: TQRDBText;
    QRDBL_21: TQRDBText;
    QRDBL_22: TQRDBText;
    QRDBL_23: TQRDBText;
    QRDBL_24: TQRDBText;
    QRDBL_25: TQRDBText;
    QRDBL_26: TQRDBText;
    QRDBL_27: TQRDBText;
    QRDBL_28: TQRDBText;
    QRDBL_29: TQRDBText;
    QRDBL_30: TQRDBText;
    QRDBL_31: TQRDBText;
    QRDBL_32: TQRDBText;
    QRDBL_33: TQRDBText;
    QRDBL_34: TQRDBText;
    QRDBL_35: TQRDBText;
    QRDBL_36: TQRDBText;
    QRDBL_37: TQRDBText;
    QRDBL_38: TQRDBText;
    QRDBL_39: TQRDBText;
    QRDBL_40: TQRDBText;
    QRDBL_41: TQRDBText;
    QRDBL_42: TQRDBText;
    QRDBL_43: TQRDBText;
    QRDBL_44: TQRDBText;
    QRDBL_45: TQRDBText;
    QRDBL_46: TQRDBText;
    QRDBL_47: TQRDBText;
    QRDBL_48: TQRDBText;
    QRDBL_49: TQRDBText;
    QRDBL_50: TQRDBText;
    QRDBL_51: TQRDBText;
    QRDBL_52: TQRDBText;
    QRDBL_53: TQRDBText;
    QRDBL_54: TQRDBText;
    QRDBL_55: TQRDBText;
    QRDBL_56: TQRDBText;
    QRDBL_57: TQRDBText;
    QRDBL_58: TQRDBText;
    QRDBL_59: TQRDBText;
    QRDBL_60: TQRDBText;
    QRDBL_61: TQRDBText;
    QRDBL_62: TQRDBText;
    QRDBL_63: TQRDBText;
    QRDBL_64: TQRDBText;
    QRDBL_65: TQRDBText;
    QRDBText52: TQRDBText;
    QRGroup1: TQRGroup;
    QRBand2: TQRBand;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRExpr17: TQRExpr;
    QRExpr18: TQRExpr;
    QRExpr19: TQRExpr;
    QRExpr20: TQRExpr;
    QRExpr21: TQRExpr;
    QRExpr22: TQRExpr;
    QRExpr23: TQRExpr;
    QRExpr24: TQRExpr;
    QRExpr25: TQRExpr;
    QRExpr26: TQRExpr;
    QRExpr27: TQRExpr;
    QRExpr28: TQRExpr;
    QRExpr29: TQRExpr;
    QRExpr30: TQRExpr;
    QRExpr31: TQRExpr;
    QRExpr32: TQRExpr;
    QRExpr33: TQRExpr;
    QRExpr34: TQRExpr;
    QRExpr35: TQRExpr;
    QRExpr36: TQRExpr;
    QRExpr37: TQRExpr;
    QRExpr38: TQRExpr;
    QRExpr39: TQRExpr;
    QRExpr40: TQRExpr;
    QRExpr41: TQRExpr;
    QRExpr42: TQRExpr;
    QRExpr43: TQRExpr;
    QRExpr44: TQRExpr;
    QRExpr45: TQRExpr;
    QRExpr46: TQRExpr;
    QRExpr47: TQRExpr;
    QRExpr48: TQRExpr;
    QRLabel2: TQRLabel;
    QRBand3: TQRBand;
    QRExpr49: TQRExpr;
    QRExpr50: TQRExpr;
    QRExpr51: TQRExpr;
    QRExpr52: TQRExpr;
    QRExpr53: TQRExpr;
    QRExpr54: TQRExpr;
    QRExpr55: TQRExpr;
    QRExpr56: TQRExpr;
    QRExpr57: TQRExpr;
    QRExpr58: TQRExpr;
    QRExpr59: TQRExpr;
    QRExpr60: TQRExpr;
    QRExpr61: TQRExpr;
    QRExpr62: TQRExpr;
    QRExpr63: TQRExpr;
    QRExpr64: TQRExpr;
    QRExpr65: TQRExpr;
    QRExpr66: TQRExpr;
    QRExpr67: TQRExpr;
    QRExpr68: TQRExpr;
    QRExpr69: TQRExpr;
    QRExpr70: TQRExpr;
    QRExpr71: TQRExpr;
    QRExpr72: TQRExpr;
    QRExpr73: TQRExpr;
    QRExpr74: TQRExpr;
    QRExpr75: TQRExpr;
    QRExpr76: TQRExpr;
    QRExpr77: TQRExpr;
    QRExpr78: TQRExpr;
    QRExpr79: TQRExpr;
    QRExpr80: TQRExpr;
    QRExpr81: TQRExpr;
    QRExpr82: TQRExpr;
    QRExpr83: TQRExpr;
    QRExpr84: TQRExpr;
    QRExpr85: TQRExpr;
    QRExpr86: TQRExpr;
    QRExpr87: TQRExpr;
    QRExpr88: TQRExpr;
    QRExpr89: TQRExpr;
    QRExpr90: TQRExpr;
    QRExpr91: TQRExpr;
    QRExpr92: TQRExpr;
    QRExpr93: TQRExpr;
    QRExpr94: TQRExpr;
    QRExpr95: TQRExpr;
    QRExpr96: TQRExpr;
    QRLabel5: TQRLabel;
    QRShape2: TQRShape;
    QRExpr97: TQRExpr;
    QRExpr98: TQRExpr;
    QRLabel8: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
  private
    arr_QRLabel : array[18..65] of TQRLabel;
    arr_QRDBLabel : array[18..65] of TQRDBText;
    arr_QRExpr1 : array[1..48] of TQRExpr;
    arr_QRExpr2 : array[49..96] of TQRExpr;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8240R: TGA8240R;

implementation

uses GA1800T;

{$R *.DFM}

procedure TGA8240R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA8240R := nil;
   Action := caFree;
end;

procedure TGA8240R.FormCreate(Sender: TObject);
var
  nLast,i,j,Cnt : Integer;
  sTerm : Integer;
  sField,sField1 : String;
  Temp : TComponent;
begin

  for i := ComponentCount - 1 downto 0 do
  begin
    Temp := Components[i];
    if (Temp is TQRLabel) and (Temp.Tag = 1) then
    begin
      Cnt := StrToInt(Copy(Temp.Name,5,Length(Temp.Name)));
      arr_QRLabel[Cnt] := (Temp as TQRLabel);
    end;
  end;

  for i := ComponentCount - 1 downto 0 do
  begin
    Temp := Components[i];
    if (Temp is TQRDBText) and (Temp.Tag = 2) then
    begin
      Cnt := StrToInt(Copy(Temp.Name,7,Length(Temp.Name)));
      arr_QRDBLabel[Cnt] := (Temp as TQRDBText);
    end;

    if (Temp is TQRExpr) and (Temp.Tag = 3) then
    begin
      Cnt := StrToInt(Copy(Temp.Name,7,Length(Temp.Name)));
      arr_QRExpr1[Cnt] := (Temp as TQRExpr);
    end;

    if (Temp is TQRExpr) and (Temp.Tag = 4) then
    begin
      Cnt := StrToInt(Copy(Temp.Name,7,Length(Temp.Name)));
      arr_QRExpr2[Cnt] := (Temp as TQRExpr);
    end;

  end;

  sTerm := StrToInt(GA1800S.SpinEdit7.Text);

  i := 18;
  while i < 66 do
  begin
    for j := i to (sTerm+i-1) do
    begin
      if j > 65 then
        break;

      if j <> i then
      begin
        arr_QRLabel[j].Enabled := False;
        arr_QRDBLabel[j].Enabled := False;

        arr_QRExpr1[j-17].Enabled := False;
        arr_QRExpr2[j+31].Enabled := False;
      end;
    end;
    if i+sTerm > 65 then
      nLast := i;
    i := i+sTerm;
  end;
  if sTerm <> 1 then
  begin
    arr_QRLabel[nLast].Caption := arr_QRLabel[nLast].Caption+'~65';
  end;
end;

end.
