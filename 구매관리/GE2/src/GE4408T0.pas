unit GE4408T0;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Db,
   Grids,
   DBGrids,
   StdCtrls,
   ComCtrls,
   Buttons,
   DBCtrls,
   ExtCtrls,
   ADODB;

type
   TGE4408S0 = class(TForm)
      Panel1: TPanel;
      bbt_Exit: TBitBtn;
      DBGrid1: TDBGrid;
      DS_Out: TDataSource;
      bbt_Query: TBitBtn;
      Label1: TLabel;
      Label3: TLabel;
      DPT_F: TDateTimePicker;
      DPT_T: TDateTimePicker;
      Label2: TLabel;
      lupDept: TDBLookupComboBox;
      CDSet_Out: TADOQuery;
      CDSet_OutTOUT_CLS: TStringField;
      CDSet_OutDEPT_CD: TStringField;
      CDSet_OutYR: TStringField;
      CDSet_OutRECE_DEPT_CD: TStringField;
      CDSet_OutTOUT_DTE: TStringField;
      CDSet_OutMTR_CNT: TIntegerField;
      CDSet_OutID: TStringField;
      CDSet_OutUSER_DATE: TStringField;
      CDSet_OutcalNum: TStringField;
      CDSet_OutSUB_DOC_NO: TStringField;
      CDSet_OutSEQ: TStringField;
      procedure bbt_ExitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_QueryClick(Sender: TObject);
      procedure CDSet_OutCalcFields(DataSet: TDataSet);
      procedure FormCreate(Sender: TObject);
      procedure lupDeptClick(Sender: TObject);
      procedure FormActivate(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE4408S0: TGE4408S0;

implementation

uses DBT0,
   DBT3;

{$R *.DFM}

procedure TGE4408S0.FormCreate(Sender: TObject);
begin
   DPT_F.Date := date;
   DPT_T.Date := date;
end;

procedure TGE4408S0.FormActivate(Sender: TObject);
begin
   DM3.CDCCDept.Active := True;
   DM3.CDCCDept.Open;
   //   with DM3.CDDept do
   //      if not(Active) then Open;
end;

procedure TGE4408S0.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE4408S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM3.CDDept.Close;
   Action := caFree;
   GE4408S0 := nil;
end;

procedure TGE4408S0.bbt_QueryClick(Sender: TObject);
begin
   CDSet_Out.Active := False;

   with CDSet_Out do
      begin
         SQL.Clear;
         SQL.Text := ' Select TOUT_CLS,     ' +
            '        DEPT_CD,      ' +
            '        YR,           ' +
            '        CONVERT(VARCHAR, SEQ) SEQ, ' +
            '        RECE_DEPT_CD, ' +
            '        TOUT_DTE,     ' +
            '        SUB_DOC_NO,   ' +
            '        MTR_CNT,      ' +
            '        ID,USER_DATE  ' +
            ' from	GEMDPOCT        ' +
            ' where TOUT_CLS = ''D''' +
            '  and DEPT_CD  = :DEPTCD ' +
            '  and TOUT_DTE between :TOUT_DTE_F and :TOUT_DTE_T ';
         Parameters.ParamByName('DEPTCD').Value := lupDept.Hint;
         Parameters.ParamByName('TOUT_DTE_F').Value := DateToStr(DPT_F.Date);
         Parameters.ParamByName('TOUT_DTE_T').Value := DateToStr(DPT_T.Date);

      end;
   CDSet_Out.Active := True;
end;

procedure TGE4408S0.CDSet_OutCalcFields(DataSet: TDataSet);
begin
   with DataSet do
      FieldByName('calNum').Value := FieldByName('TOUT_CLS').Value +
         FieldByName('DEPT_CD').Value +
         FieldByName('YR').Value +
         FieldByName('SEQ').Value;
end;

procedure TGE4408S0.lupDeptClick(Sender: TObject);
begin
   with TDBLookupComboBox(Sender) do
      Hint := ListSource.DataSet.FieldByName(KeyField).AsString;
end;

end.
