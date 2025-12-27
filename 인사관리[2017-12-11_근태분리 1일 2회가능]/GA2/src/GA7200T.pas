//------------------------------------------------------------------------------
// 프로그램명 : 전공의파견관리(GA7200S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA7200T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Spin, Buttons, ExtCtrls, Grids, DBGridEH, Db, DBClient,
  DBGrids, ComCtrls, ADODB, Excels;

type
  TGA7200S = class(TForm)
    gbx_3401B: TGroupBox;
    Label9: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    cbx_Jobtype_Cd: TCheckBox;
    cbx_Nm: TCheckBox;
    cbx_Id: TCheckBox;
    pn_Seq1: TPanel;
    pn_Seq3: TPanel;
    cbx_Dept_cd: TCheckBox;
    cbx_Posrk_cd: TCheckBox;
    pn_Seq4: TPanel;
    pn_Seq2: TPanel;
    bbt_close: TBitBtn;
    bbt_find: TBitBtn;
    DSsrch: TDataSource;
    DBGrid1: TDBGrid;
    SaveDialog1: TSaveDialog;
    Panel5: TPanel;
    StatusBar1: TStatusBar;
    CDSetsrch: TADOQuery;
    CDSetsrchID: TStringField;
    CDSetsrchNM: TStringField;
    CDSetsrchLu_DEPT_CD: TStringField;
    CDSetsrchDEPT_CD: TStringField;
    CDSetsrchLu_JOBTYPE_CD: TStringField;
    CDSetsrchJOBTYPE_CD: TStringField;
    CDSetsrchLu_POSRK_CD: TStringField;
    CDSetsrchPOSRK_CD: TStringField;
    CDSetsrchCOST_UNT_CD: TStringField;
    CDSetsrchLu_COST_UNT_CD: TStringField;
    btn_EXCEL: TBitBtn;
    AdvExcel1: TAdvExcel;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure cbx_Dept_cdClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure CDSetsrchCalcFields(DataSet: TDataSet);
    procedure BitBtnExcel1Click(Sender: TObject);
    procedure btn_EXCELClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
    SeqCaption, SeqName,Index_String :  String;  {출력순서를 받기위한 변수}
  public
    { Public declarations }
  end;

var
  GA7200S: TGA7200S;

implementation

uses
    GA1000T,
    GADMCOT,
    mUtils
    ;

{$R *.DFM}

procedure TGA7200S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA7200S := nil;
   Action := caFree;
end;

procedure TGA7200S.bbt_closeClick(Sender: TObject);
begin
   GA7200S.Close;
end;

procedure TGA7200S.cbx_Dept_cdClick(Sender: TObject);
var
  i,j : Shortint;
  arr_Pn : Array[1..4, 1..2] of String; {출력순서를 저장하는 배열}
begin
  SeqCaption := (Sender as TCheckBox).Caption;
  SeqName    := (Sender as TCheckBox).Hint;

  arr_Pn[1,1]:=pn_Seq1.Caption;
  arr_Pn[1,2]:=pn_Seq1.Hint;
  arr_Pn[2,1]:=pn_Seq2.Caption;
  arr_Pn[2,2]:=pn_Seq2.Hint;
  arr_Pn[3,1]:=pn_Seq3.Caption;
  arr_Pn[3,2]:=pn_Seq3.Hint;
  arr_Pn[4,1]:=pn_Seq4.Caption;
  arr_Pn[4,2]:=pn_Seq4.Hint;

  if ( (Sender as TCheckBox).Checked ) then
  begin
    {선택된 출력순서를 배열에 저장}
    for i:=1 to 4 do
      if arr_Pn[i,1]='' then
      begin
        arr_Pn[i,1]:=SeqCaption;
        arr_Pn[i,2]:=SeqName;

        break;
      end;

      if i=5 then
        (Sender as TCheckBox).Checked := False;
  end
  else
  begin
    {선택 취소된 출력순서를 배열에서 제거 및 중간의 공백 제거(뒤의 순서를 앞으로 당김)}
    for i:=1 to 4 do
      if arr_Pn[i,1]= SeqCaption then
      begin
        for j := i to 3 do
        begin
          arr_Pn[j,1]:= arr_Pn[j+1,1];
          arr_Pn[j,2]:= arr_Pn[j+1,2];
        end;

        arr_Pn[4,1]:='';
        arr_Pn[4,2]:='';

        break;
      end;
  end;

  pn_Seq1.Caption := arr_Pn[1,1];
  pn_Seq1.Hint    := arr_Pn[1,2];
  pn_Seq2.Caption := arr_Pn[2,1];
  pn_Seq2.Hint    := arr_Pn[2,2];
  pn_Seq3.Caption := arr_Pn[3,1];
  pn_Seq3.Hint    := arr_Pn[3,2];
  pn_Seq4.Caption := arr_Pn[4,1];
  pn_Seq4.Hint    := arr_Pn[4,2];

    Index_String := '';
    for i :=1 to 4 do
    begin
          if  (i < 4 ) and (arr_Pn[i + 1 ,2] <> '') then
               Index_String := Index_String + arr_Pn[i ,2] + ','
          else
               Index_String := Index_String + arr_Pn[i ,2];
    end;
end;

procedure TGA7200S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
//#+------------------------------------------------------------------------------+
//#|	RPC Name	: gaa_sel_GAINSAMT7200					|
//#|	Description	: 전공의파견자현황을 조회한다.				|
//#|	Relational Table: GAINSAMT						|
//#+------------------------------------------------------------------------------+
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작
    with CDSetsrch do
    begin
      Sql.Clear;
      sString := ' SELECT  ID, NM, JOBTYPE_CD, POSRK_CD, '
                +'    DEPT_CD, COST_UNT_CD '
                +' FROM GAINSAMT '
                +' WHERE ENTR_CLS_CD = ''22'' '
                +' AND RET_DTE IS NULL '
                +' AND JOBTYPE_CD IN (''14'',''15'',''16'',''80'',''91'',''92'',''95'',''96'',''97'') ';
      //Sql.Add('  AND JOBTYPE_CD	=  ISNULL($iJOBTYPE_CD[CHAR], JOBTYPE_CD)  ');
      //Sql.Add('  AND POSRK_CD	=  ISNULL($iPOSRK_CD[CHAR], POSRK_CD)           ');
      //Sql.Add('  AND DEPT_CD	=  ISNULL($iDEPT_CD[CHAR], DEPT_CD)             ');
      //Sql.Add('  AND COST_UNT_CD	=  ISNULL($iCOST_UNT_CD[CHAR], COST_UNT_CD)');
      if Index_String <> '' then
        sString := sString + ' ORDER BY ' + Index_String;

      Sql.Text := sString;
      Open;
    end;

  Finally
    Screen.Cursor := crDefault ;//모래시계끝
  End;
end;

procedure TGA7200S.CDSetsrchCalcFields(DataSet: TDataSet);
begin
   //그리드에 번호를 매긴다
   DataSet.FieldByName('Ca_NO').AsInteger := DataSet.RecNo;
end;

procedure TGA7200S.BitBtnExcel1Click(Sender: TObject);
var
  sFileName : String;
begin
  try
    if CDSetsrch.IsEmpty then
    begin
      ShowMessage('변환할 내용이 없습니다 !');
      Exit;
    end;

    if SaveDialog1.Execute then { Display Save dialog box}
    begin
      CDSetsrch.DisableControls;
      pl_Wait2.Visible := True;
      Label17.Caption := '자료변환 중 입니다 !';
      sysDelay(1);

      sFileName := SaveDialog1.FileName;
      ShowMessage(sFileName);
      //if Pos('.XLS',UpperCase(sFileName)) <= 0 then
      //  sFileName := sFileName+'.xls';
      //BitBtnExcel1.SaveFileName := sFileName;
      //BitBtnExcel1.SheetName := '인턴전형';
      //BitBtnExcel1.SheetCount := 1;
    end;
  finally
    CDSetsrch.EnableControls;
    pl_Wait2.Visible := False;
  end;
end;

procedure TGA7200S.btn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSetsrch.IsEmpty then
    exit;

  AdvExcel1.Connect;
  if not AdvExcel1.Connected  then
  begin
    MessageDlg('Excel을 찾을수 없습니다.',mtError,[mbOk],0);
    Exit;
  end;

  try
    Screen.Cursor := crHourGlass;
    pl_Wait2.Visible := True;
    Label17.Caption := '자료변환 중 입니다 !';
    Application.ProcessMessages;

    AdvExcel1.StartTable;

    with CDSetsrch do
    begin
      First;
      DisableControls;
      iRow := 1;
      Cnt := 1;

      for iCol := 0 to FieldCount-1 do
      begin  //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
        if (Fields[iCol].tag = 1) or (Fields[iCol].tag = 2) then
        begin
        // Title
          AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayName);
          Inc(Cnt);
        end;
      end;
      iRow := 2;

      First ;
      while not EOF do
      begin
        Cnt := 1;
        for iCol := 0 to FieldCount-1 do
        begin
          if (Fields[iCol].tag <> 1) and (Fields[iCol].tag <> 2) then
          begin
            Continue;
          end;

          if (Fields[iCol].tag = 2) then
            AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
          else
            AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].AsString);
          Inc(Cnt);
        end;
        Next;
        iRow := iRow + 1;  //다음 row로 이동
      end;
    end;

  finally
    pl_Wait2.Visible := False;
    CDSetsrch.EnableControls;
    AdvExcel1.EndTable;
    AdvExcel1.Disconnect;
    Screen.Cursor := crDefault;
  end;
end;


procedure TGA7200S.DBGrid1DblClick(Sender: TObject);
begin
  if CDSetsrch.IsEmpty then
    Exit;

  Try
    Screen.Cursor := crHourGlass;

    if GA1000S = nil then
    begin
      GA1000S := TGA1000S.create(Application); //인사기본정보화면을 활성화

      GA1000S.ed_ID.Text := CDSetsrch.FieldByName('ID').AsString;
      GA1000S.bbt_findClick(Sender);
      GA1000S.show;
    end
    else
    begin
      GA1000S.WindowState := wsNormal;

      GA1000S.CDSetnm.Active:= False;
      GA1000S.ed_ID.Text := CDSetsrch.FieldByName('ID').AsString;
      GA1000S.bbt_findClick(Sender);
      GA1000S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;


end.
