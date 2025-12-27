unit GC5011T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  Grids, DBGrids, Db,    StdCtrls, Buttons,
  ExtCtrls, Mask, DBCtrls, ADODB;

type
  TGC5011S = class(TForm)
    DSzip: TDataSource;
    Label1: TLabel;
    bbt_close: TBitBtn;
    bbt_find: TBitBtn;
    DBGrid1: TDBGrid;
    Label12: TLabel;
    ed_EMPLNO: TEdit;
    Label2: TLabel;
    ed_EMPKNM: TEdit;
    Label7: TLabel;
    Label5: TLabel;
    ed_DEPTCD: TEdit;
    ed_DEPTCDNM: TEdit;
    Panel1: TPanel;
    RadioGroup1: TRadioGroup;
    CDSetSerch: TADOQuery;
    CDSetSerchluDEPTCD: TStringField;
    CDSetSerchID: TStringField;
    CDSetSerchNM: TStringField;
    CDSetSerchSSN: TStringField;
    CDSetSerchDEPTCD: TStringField;
    procedure FormShow(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure ed_srchKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure ed_DEPTCDChange(Sender: TObject);
    procedure ed_DEPTCDDblClick(Sender: TObject);
  private
    { Private declarations }
    strl_EMPGBN, strl_WRSTAT : TStringList;
  public
    { Public declarations }
    sEMPLNO, sEMPKNM : string;
    procedure proc_ItemClear;
  end;

var
  GC5011S: TGC5011S;

implementation

uses GC7DMT, GCCommon, mUtils, GC5010T ;

{$R *.DFM}

procedure TGC5011S.proc_ItemClear;
begin
  ed_EMPLNO.Text := '';
  ed_EMPKNM.Text := '';
  ed_DEPTCD.Text := '';
end;

procedure TGC5011S.FormShow(Sender: TObject);
begin
  //2002.4.17수정
  //dataset에 값이 존재하면 grid로 focus set
  if cdsetserch.IsEmpty then
     ed_EMPKNM.SetFocus
  else
     dbgrid1.SetFocus;
end;

procedure TGC5011S.DBGrid1DblClick(Sender: TObject);
begin
  sEMPLNO := CDSetSerch.FieldByName('ID').AsString;
  sEMPKNM := CDSetSerch.FieldByName('NM').AsString;
  GC5010S.dbedit8.Text := sEMPLNO;
  GC5010S.dbedit5.Text := sEMPKNM;
  ModalResult := mrOk;
  Close;
end;

procedure TGC5011S.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   //enter 키 눌렀을때
   if ( key = vk_return )  then
      DBGrid1DblClick(Sender);
end;

procedure TGC5011S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGC5011S.bbt_findClick(Sender: TObject);
var
  st_Id, st_Nm, st_Deptcd : String;
begin
{
  if ed_srch.Text = '' then begin
    MessageDlgTimer('조회 내용을 입력하십시요');
    Exit;
  end;
}
  st_Id     := Trim(ed_EMPLNO.Text + '%');
  st_Nm     := Trim(ed_EMPKNM.Text + '%');
  st_Deptcd := Trim(ed_DEPTCD.Text + '%');
  with CDSetSerch do begin
    sql.Clear;
    sql.Add(' SELECT                          ');
    sql.Add('        A.ID       ID ,          ');
    sql.Add('        A.NM       NM,           ');
    sql.Add('        A.SSN      SSN,          ');
    sql.Add('        A.DEPT_CD  DEPTCD,       ');
    sql.Add('        B.DEPT_NM  luDEPTCD      ');
    sql.Add('   FROM GAINSAMT A, CCDEPART B   ');
    sql.Add('  WHERE A.DEPT_CD *= B.DEPT_CD   ');
    sql.Add('    AND A.ID LIKE ''' + st_Id + '''  ');
    sql.Add('    AND A.NM LIKE ''' + st_Nm + '''  ');
    sql.Add('    AND A.DEPT_CD LIKE ''' + st_Deptcd + '''     ');
    case RadioGroup1.ItemIndex of
      0 : sql.Add(' ORDER BY NM ');
      1 : sql.Add(' ORDER BY ID ');
    end;
    open;
  end;

  try
    Screen.Cursor := crHourGlass ;
    dbgrid1.setfocus;
    Screen.Cursor := crDefault ;

  finally
    Screen.Cursor := crDefault ;
  end;
end;

procedure TGC5011S.ed_srchKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      bbt_find.Click;
   end;
end;

procedure TGC5011S.FormCreate(Sender: TObject);
begin
  strl_EMPGBN := TStringList.Create;
  strl_WRSTAT := TStringList.Create;

//  fn_SetCommonCodeToCombo(cb_EMPGBN, GADMCOS.CDSetCode057, strl_EMPGBN);
//  fn_SetCommonCodeToCombo(cb_WRSTAT, GADMCOS.CDSetCode058, strl_WRSTAT);
end;

procedure TGC5011S.FormDestroy(Sender: TObject);
begin
  strl_EMPGBN.Free;
  strl_WRSTAT.Free;
end;

procedure TGC5011S.ed_DEPTCDChange(Sender: TObject);
begin
{  if Length(ed_DEPTCD.Text) > 1 then
    ed_DEPTCDNM.Text := fn_GetPartName(GADMCOS.EPNMCCDEPAT, GADMCOS.CDSetTmp, ed_DEPTCD.Text)
  else
    ed_DEPTCDNM.Text := '';
    }
end;

procedure TGC5011S.ed_DEPTCDDblClick(Sender: TObject);
begin
{  if FGetPART.showModal = mrOk then begin
    ed_DEPTCD.Text := FGetPART.sDEPT_CD;
  end;}
end;

end.
