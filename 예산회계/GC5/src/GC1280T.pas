unit GC1280T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  Db,    Grids, DBGrids, ComCtrls, StdCtrls, Buttons, Spin, ExtCtrls, ADODB;

type
  TGC1280S = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Spe_Mon: TSpinEdit;
    Spe_Year: TSpinEdit;
    BitBtnSel: TBitBtn;
    Panel3: TPanel;
    BitBtnEnd: TBitBtn;
    BitBtnPri: TBitBtn;
    BitBtnAllPri: TBitBtn;
    bbt_Excel: TBitBtn;
    bbt_ExcelNot: TBitBtn;
    Panel2: TPanel;
    DBGrid1: TDBGrid;
    DS1: TDataSource;
    cbx_GUBUN: TComboBox;
    DBGrid2: TDBGrid;
    RadioGroup1: TRadioGroup;
    DS2: TDataSource;
    CDSet1: TADOQuery;
    CDSet1DEPT_CD: TStringField;
    CDSet1DEPT_NM: TStringField;
    CDSet1ACCT_CD: TStringField;
    CDSet1ACCT_NM: TStringField;
    CDSet1JEGO_CNT: TIntegerField;
    CDSet1JEGO_MONY: TBCDField;
    CDSet1RPLC_CNT: TIntegerField;
    CDSet1RPLC_MONY: TBCDField;
    CDSet1OG_CNT: TIntegerField;
    CDSet1OG_MONY: TBCDField;
    CDSet1NON_CNT: TIntegerField;
    CDSet1NON_MONY: TBCDField;
    CDSet1Cadept_cd: TStringField;
    CDSet1Cadept_nm: TStringField;
    CDSet2: TADOQuery;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    IntegerField1: TIntegerField;
    BCDField1: TBCDField;
    IntegerField2: TIntegerField;
    BCDField2: TBCDField;
    IntegerField3: TIntegerField;
    BCDField3: TBCDField;
    BCDField4: TBCDField;
    IntegerField4: TIntegerField;
    StringField5: TStringField;
    StringField6: TStringField;
    procedure FormShow(Sender: TObject);
    procedure BitBtnSelClick(Sender: TObject);
    procedure BitBtnPriClick(Sender: TObject);
    procedure bbt_ExcelClick(Sender: TObject);
    procedure BitBtnAllPriClick(Sender: TObject);
    procedure BitBtnEndClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure CDSet2CalcFields(DataSet: TDataSet);

  private
    { Private declarations }
    fDEPT_CD : String;
    fACCT_CD : String;
  public
    { Public declarations }
  end;

var
  GC1280S: TGC1280S;

implementation

uses mUtils, GCCommon, GCCmnDMT, GC7DMT, GC1280B0, GC1280B1, GC1280B2;

{$R *.DFM}

procedure TGC1280S.FormShow(Sender: TObject);
var yyyy, mm, dd : Word;
begin
  DecodeDate(Now, yyyy, mm, dd);
 

  Spe_Year.Value := yyyy;
  Spe_Mon.Value  := mm;
  cbx_GUBUN.ItemIndex := 2;  //미지출내역이 기본으로 한다.
  RadioGroup1.ItemIndex := 1;
end;

procedure TGC1280S.BitBtnSelClick(Sender: TObject);
begin
  try
    ShowWait(001);
    Application.ProcessMessages;

    case RadioGroup1.ItemIndex of
    0 : begin
          DBGrid1.Visible := False;
          DBGrid2.Visible := True;
          with CDSet2 do begin
            DisableControls;
            Close;
            Parameters.ParamByName('iFIS_DTE1').Value   := Format('%4.4d', [Spe_Year.Value]) +
                                                           Format('%2.2d', [Spe_Mon.Value])  + '01';
            Parameters.ParamByName('iFIS_DTE2').Value   := Format('%4.4d', [Spe_Year.Value]) +
                                                           Format('%2.2d', [Spe_Mon.Value])  + GetLastDay(IntToStr(Spe_Year.Value),IntToStr(Spe_Mon.Value));
            Parameters.ParamByName('iPUTIN_DTE1').Value := Format('%4.4d', [Spe_Year.Value]) +
                                                           Format('%2.2d', [Spe_Mon.Value])  + '01';
            Parameters.ParamByName('iPUTIN_DTE2').Value := Format('%4.4d', [Spe_Year.Value]) +
                                                           Format('%2.2d', [Spe_Mon.Value])  + GetLastDay(IntToStr(Spe_Year.Value),IntToStr(Spe_Mon.Value));
            Open;
            EnableControls;
          end;
        end;
    1 : begin
          DBGrid1.Visible := True;
          DBGrid2.Visible := False;
          with CDSet1 do begin
            DisableControls;
            Close;
            Parameters.ParamByName('iFIS_DTE1').Value   := Format('%4.4d', [Spe_Year.Value]) +
                                                           Format('%2.2d', [Spe_Mon.Value])  + '01';
            Parameters.ParamByName('iFIS_DTE2').Value   := Format('%4.4d', [Spe_Year.Value]) +
                                                           Format('%2.2d', [Spe_Mon.Value])  + GetLastDay(IntToStr(Spe_Year.Value),IntToStr(Spe_Mon.Value));
            Parameters.ParamByName('iPUTIN_DTE1').Value := Format('%4.4d', [Spe_Year.Value]) +
                                                           Format('%2.2d', [Spe_Mon.Value])  + '01';
            Parameters.ParamByName('iPUTIN_DTE2').Value := Format('%4.4d', [Spe_Year.Value]) +
                                                           Format('%2.2d', [Spe_Mon.Value])  + GetLastDay(IntToStr(Spe_Year.Value),IntToStr(Spe_Mon.Value));
            Open;
            EnableControls;
          end;
        end;
    end;

    fDEPT_CD      := '';
    fACCT_CD      := '';

  finally
    HideWait;
  end;
end;

procedure TGC1280S.BitBtnPriClick(Sender: TObject);
begin
  case RadioGroup1.ItemIndex of
    0 : begin
          try
            ShowWait(005);
            Application.ProcessMessages;

            Application.CreateForm(TGC1280R2,GC1280R2);
            GC1280R2.CDSet2.Clone(CDSet2);
            GC1280R2.Qrl_Title.Caption := IntToStr(Spe_Year.Value) + '년 ' +
                                          IntToStr(Spe_Mon.Value)  + '월 검수입고내역 계정별 집계표';
            GC1280R2.QuickRep1.Preview;
          finally
            GC1280R2 := nil;
            GC1280R2.Free;
          end;
        end;
    1 : begin
          try
            ShowWait(005);
            Application.ProcessMessages;

            Application.CreateForm(TGC1280R0,GC1280R0);
            GC1280R0.CDSet1.Clone(CDSet1);
            GC1280R0.Qrl_Title.Caption := IntToStr(Spe_Year.Value) + '년 ' +
                                          IntToStr(Spe_Mon.Value)  + '월 검수입고내역 부서별 집계표';
            GC1280R0.QuickRep1.Preview;

          finally
            GC1280R0 := nil;
            GC1280R0.Free;
          end;
        end;
  end;
end;

procedure TGC1280S.bbt_ExcelClick(Sender: TObject);
begin
   case RadioGroup1.ItemIndex of
      0 : begin
            if (not CDSet2.Active) and (CDSet2.RecordCount = 0) then exit;
            CDSToExcel(CDSet2);
          end;
      1 : begin
            if (not CDSet1.Active) and (CDSet1.RecordCount = 0) then exit;
            CDSToExcel(CDSet1);
          end;
   end;         
end;

procedure TGC1280S.BitBtnAllPriClick(Sender: TObject);
var
   sFrom_dte, sTo_dte, sFilter : String;
begin
  try
    sFilter   := '';
    sFrom_dte := Format('%4.4d', [Spe_Year.Value]) + Format('%2.2d', [Spe_Mon.Value]) +'01';
    sTo_dte   := GetLastDate(StrToDate2(sFrom_dte));

    GC1280R1  := TGC1280R1.Create(Application);

    with GC1280R1.CDSet_gcslnpyt do begin
      Close;
      
      Parameters.ParamByName('iFIS_DTE1').Value   := sFrom_dte;
      Parameters.ParamByName('iFIS_DTE2').Value   := sTo_dte;
      Parameters.ParamByName('iPUTIN_DTE1').Value := sFrom_dte;
      Parameters.ParamByName('iPUTIN_DTE2').Value := sTo_dte;

      case RadioGroup1.ItemIndex of
        0 : begin
              Parameters.ParamByName('iCOST_UNT' ).Value := CDSet2.FieldByName('DEPT_CD').AsString;
              Parameters.ParamByName('iDEPT_CD' ).Value  := CDSet2.FieldByName('DEPT_CD').AsString;
              Parameters.ParamByName('iACCT_CD1').Value  := CDSet2.FieldByName('ACCT_CD').AsString;
              Parameters.ParamByName('iACCT_CD2').Value  := CDSet2.FieldByName('ACCT_CD').AsString;
              Parameters.ParamByName('iACCT_CD3').Value  := CDSet2.FieldByName('ACCT_CD').AsString;
              Parameters.ParamByName('iACCT_CD4').Value  := CDSet2.FieldByName('ACCT_CD').AsString;
            end;
        1 : begin
              Parameters.ParamByName('iCOST_UNT' ).Value := CDSet1.FieldByName('DEPT_CD').AsString;
              Parameters.ParamByName('iDEPT_CD' ).Value  := CDSet1.FieldByName('DEPT_CD').AsString;
              Parameters.ParamByName('iACCT_CD1').Value  := CDSet1.FieldByName('ACCT_CD').AsString;
              Parameters.ParamByName('iACCT_CD2').Value  := CDSet1.FieldByName('ACCT_CD').AsString;
              Parameters.ParamByName('iACCT_CD3').Value  := CDSet1.FieldByName('ACCT_CD').AsString;
              Parameters.ParamByName('iACCT_CD4').Value  := CDSet1.FieldByName('ACCT_CD').AsString;
            end;
      end;

      Open;
    end;

(*
    case cbx_GUBUN.ItemIndex of
      1 : sFilter := 'OG_DTE <> '''' ';
      2 : sFilter := 'OG_DTE  = '''' ';
    end;
    GC1280R1.CDSet_gcslnpyt.Filtered := False;
    GC1280R1.CDSet_gcslnpyt.Filter   := sFilter;
    GC1280R1.CDSet_gcslnpyt.Filtered := True;
*)

    if TBitBtn(Sender).Name = 'BitBtnAllPri' then begin
       GC1280R1.qrlbl_Term.Caption  := Format('%4.4d', [Spe_Year.Value]) + '-'+ Format('%2.2d', [Spe_Mon.Value] ) + '월';
       GC1280R1.QuickRep1.Preview;
    end
    else
      CDSToExcel(GC1280R1.CDSet_gcslnpyt);

  finally
    GC1280R1.Close;
    Application.Processmessages;
  end;
end;

procedure TGC1280S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

procedure TGC1280S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC1280S := NIL;
end;

procedure TGC1280S.CDSet1CalcFields(DataSet: TDataSet);
begin
  // 같은 부서코드,코드명은 지운다.
  if fDEPT_CD <> CDSet1.FieldByName('DEPT_CD').AsString then begin
    CDSet1.FieldByName('CaDEPT_CD').AsString := CDSet1.FieldByName('DEPT_CD').AsString;
    CDSet1.FieldByName('CaDEPT_NM').AsString := CDSet1.FieldByName('DEPT_NM').AsString;
    fDEPT_CD := CDSet1.FieldByName('DEPT_CD').AsString;
  end
  else begin
    CDSet1.FieldByName('CaDEPT_CD').AsString := '';
    CDSet1.FieldByName('CaDEPT_NM').AsString := '';
  end;
end;

procedure TGC1280S.CDSet2CalcFields(DataSet: TDataSet);
begin
  // 같은 계정코드,코드명은 지운다.
  if fACCT_CD <> CDSet2.FieldByName('ACCT_CD').AsString then begin
    CDSet2.FieldByName('CaACCT_CD').AsString := CDSet2.FieldByName('ACCT_CD').AsString;
    CDSet2.FieldByName('CaACCT_NM').AsString := CDSet2.FieldByName('ACCT_NM').AsString;
    fACCT_CD := CDSet2.FieldByName('ACCT_CD').AsString;
  end
  else begin
    CDSet2.FieldByName('CaACCT_CD').AsString := '';
    CDSet2.FieldByName('CaACCT_NM').AsString := '';
  end;
end;

end.


