unit GE4417T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db,
      Grids, DBGrids, StdCtrls, Buttons, ComCtrls,
  DBCtrls, ExtCtrls,     ADODB{, OffBtn};

type
  TGE4417S0 = class(TForm)
    Panel1: TPanel;
    DBGrid1: TDBGrid;
    gbx_QueryCondition: TGroupBox;
    Label1: TLabel;
    Label3: TLabel;
    Label2: TLabel;
    DTP_F: TDateTimePicker;
    DTP_T: TDateTimePicker;
    bbt_Exit: TBitBtn;
    DS_Out: TDataSource;
    bbt_Query: TBitBtn;
    stxDept: TStaticText;
    edtDept: TEdit;
    CDSet_Out: TADOQuery;
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_QueryClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure DBGrid1TitleClick(Column: TColumn);
  private
    { Private declarations }
    pMsgTitle : PChar;
  public
    { Public declarations }
  end;

var
  GE4417S0: TGE4417S0;

implementation

uses
   DBT3, GEFunc, DBT0;

{$R *.DFM}

procedure TGE4417S0.FormCreate(Sender: TObject);
begin
   edtDept.Text    := uInfo.s_DeptCd;
   stxDept.Caption := uInfo.s_DeptNm;
   DTP_F.Date      := date;
   DTP_T.Date      := date;

   pMsgTitle       := StrAlloc(256);
   StrPCopy(pMsgTitle, '생산번호조회');
end;

procedure TGE4417S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   StrDispose(pMsgTitle);
   CDSet_Out.Close;
   Action := caFree;
   GE4417S0 := nil;
end;

procedure TGE4417S0.bbt_ExitClick(Sender: TObject);
begin
  Close;
end;

procedure TGE4417S0.bbt_QueryClick(Sender: TObject);
begin
   if (edtDept.Text = '') then begin
      MessageBox(Self.Handle, '부서코드를 입력하세요!!', pMsgTitle, MB_ICONINFORMATION);
      Exit;
   end;

   CDSet_Out.Close;
   with CDSet_Out.SQL do begin
   	Clear;
      ADD('select	PROD_CLS,       	             ');
      ADD('	DEPT_CD,                             ');
      ADD('	YR,                                  ');
      ADD(' SEQ,                                 ');
      ADD('	PROD_DTE,                            ');
      ADD(' PLAN_STCK,	                         ');
      ADD('	ID,                                  ');
      ADD('	USER_DATE                            ');
      ADD('  from                                ');
      ADD('GEPDTORT                              ');
      ADD(' where                                ');
      ADD('       DEPT_CD = '''+edtDept.Text+'''          ');
      ADD('   And PROD_DTE between '''+FormatDateTime('yyyy-mm-dd', DTP_F.Date)+''' and '''+FormatDateTime('yyyy-mm-dd', DTP_T.Date)+''' ');
			ADD(' order by SEQ       									 ');      
//      ParamByName('DEPTCD').Value := edtDept.Text;
//      ParamByName('DTE_F').Value  := FormatDateTime('yyyy-mm-dd', DTP_F.Date);
//      ParamByName('DTE_T').Value  := FormatDateTime('yyyy-mm-dd', DTP_T.Date);
   end;
   CDSet_Out.Open;
//   CDSet_Out.IndexFieldNames := 'SEQ';
end;

procedure TGE4417S0.DBGrid1TitleClick(Column: TColumn);
begin
//   if CDSet_Out.Active then
//      CDSet_Out.IndexFieldNames := Column.FieldName;
end;

end.
