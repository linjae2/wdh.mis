//------------------------------------------------------------------------------
// 프로그램명 : 직원조회결과(GA9731S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------
unit GA9731T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, Spin, CheckLst, DBCtrls,
  Excels, ComCtrls, BaseGrid, AdvGrid;

type
  TGA9731S = class(TForm)
    SaveDialog1: TSaveDialog;
    DBNavigator1: TDBNavigator;
    pl_Item: TPanel;
    CListBox1: TCheckListBox;
    Panel3: TPanel;
    Panel4: TPanel;
    bbt_SelectAll: TBitBtn;
    bbt_CancelAll: TBitBtn;
    BitBtn4: TBitBtn;
    pl_Order: TPanel;
    Panel17: TPanel;
    BitBtn5: TBitBtn;
    SpinButton1: TSpinButton;
    cklbx_Order: TCheckListBox;
    Panel1: TPanel;
    Bevel4: TBevel;
    Bevel1: TBevel;
    Label1: TLabel;
    Bevel3: TBevel;
    lbl_Order: TLabel;
    bbt_close: TBitBtn;
    mm_Result: TMemo;
    bbt_print: TBitBtn;
    bbt_find: TBitBtn;
    bbt_Text: TBitBtn;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    btn_EXCEL: TBitBtn;
    AdvExcel1: TAdvExcel;
    pl_Wait2: TPanel;
    Label10: TLabel;
    Animate1: TAnimate;
    stgd_Data: TAdvStringGrid;
    dbgrd_List: TDBGrid;
    Memo1: TMemo;

    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_printClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure bbt_TextClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure bbt_SelectAllClick(Sender: TObject);
    procedure bbt_CancelAllClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbgrd_ListDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure dbgrd_ListTitleClick(Column: TColumn);
    procedure dbgrd_ListDblClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure cklbx_OrderClickCheck(Sender: TObject);
    procedure SpinButton1DownClick(Sender: TObject);
    procedure SpinButton1UpClick(Sender: TObject);
    procedure btn_EXCELClick(Sender: TObject);
  private
     arrField : array[0..10] of String;
     arrName : array[0..10] of String;
    { Private declarations }
  public
    { Public declarations }
          procedure StringGrid_Data_Setting;

  end;

var
  GA9731S: TGA9731S;

implementation

uses
    GA8100B,
    mUtils,
    GA1000T,
    GADMCOT,
    GA9730T
    ;

{$R *.DFM}

procedure TGA9731S.bbt_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGA9731S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA9731S := nil;
   Action := caFree;
end;

procedure TGA9731S.bbt_printClick(Sender: TObject);
begin
  if GA9730S.CDSet1.IsEmpty then
  begin
    ShowMessage('출력할 내용이 없습니다 !');
    Exit;
  end;

  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GA8100R := TGA8100R.create(Application);

    GA8100R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                              +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                              +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

    GA8100R.CDSet1.Clone(GA9730S.CDSet1);
    Screen.Cursor := crDefault ;//모래시계끝
    GA8100R.QuickRep1.preview;
    GA8100R.Close;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9731S.bbt_findClick(Sender: TObject);
var
  sOrder : String;
  arr_Order : array[0..4] of String;
  i : Integer;
begin
  sOrder := '';
  
  for i := 0 to cklbx_Order.Items.Count-1 do
  begin
    if cklbx_Order.State[i] = cbChecked then
    begin
      arrName[i] := Copy(cklbx_Order.Items[i],1,110)+'TRUE';
      sOrder := sOrder+Trim(Copy(cklbx_Order.Items[i],101,10))+',';
    end
    else
      arrName[i] := Copy(cklbx_Order.Items[i],1,110)+'FALSE';
  end;

  if Pos(',',sOrder) > 0 then
  begin
    sOrder := Copy(sOrder,1,Length(sOrder)-1);
  end;

  if Length(sOrder) = 0 then
  begin
    sOrder := GA9730S.gb_Where;
  end
  else
  begin
    sOrder := GA9730S.gb_Where+' order by '+sOrder;
  end;

  try
    pl_Wait2.Visible := True;
    Label10.Caption := '자료조회 중 입니다 !';
    sysDelay(1);
{    With GA9730S.CDSet1 do
    begin
      Close;
      SQL.Clear;
      SQL.Text := ' SELECT *, NULL CHK_YN FROM GAINSAMT WHERE '
                + sOrder ;
}
    with GA9730S.CDSet1 do
      begin
         Close;
         SQL.Clear;
         SQL.Add(' SELECT A.*,SCHOOL_NM_CD SCOOL_NM,E.CODNAME SUBJECT, H.EDTE FROM ( ');
          SQL.Add(' SELECT *, NULL CHK_YN FROM GAINSAMT  ');
          SQL.Add(' WHERE '  + GA9730S.gb_Where + ' ) A,');
          SQL.Add(' (SELECT A.ID,A.SCHOOL_NM_CD,SUBJECT_CD FROM GASCHOLT A,   ');
          SQL.Add('   (SELECT  ID,MAX(SCHOLAR_SDTE) SCHOLAR_SDTE FROM GASCHOLT ');
          SQL.Add('     GROUP BY ID) B ');
          SQL.Add('   WHERE A.ID =  B.ID  ');
          SQL.Add('     AND A.SCHOLAR_SDTE = B.SCHOLAR_SDTE ');
          SQL.Add('  ) C ,/*(SELECT	CCD,	CODNAME FROM CCCODEST  WHERE CODEGUBN = ''001'' ) D,*/');
          SQL.Add('  (SELECT	CCD,	CODNAME FROM CCCODEST  WHERE CODEGUBN = ''023'' ) E,( ');
          SQL.Add('      SELECT F.ID, F.EDTE FROM GAAPOINT F,( ');
          SQL.Add('   SELECT ID, MAX(DTE) DTE, MAX(SEQ) SEQ FROM GAAPOINT ');
          SQL.Add('  WHERE 1=1 ');
          SQL.Add('  GROUP BY ID ) G ');
          SQL.Add('  WHERE F.ID = G.ID ');
          SQL.Add('    AND F.DTE = G.DTE ');
          SQL.Add('    AND F.SEQ = G.SEQ ) H ');
          SQL.Add(' WHERE A.ID *= C.ID ');
          SQL.Add('   /*AND C.SCHOOL_NM_CD *= D.CCD*/ ');
          SQL.Add('   AND C.SUBJECT_CD   *= E.CCD ');
          SQL.Add('   AND A.ID *= H.ID ');
          SQL.Add('   AND  A.JOBTYPE_CD in (''16'',''21'',''22'',''23'',''24'',''93'',''94'',''95'',''96'',''97'', ');
          SQL.Add('         ''Z01'',''Z06'',''Z07'',''Z10'',''Z24'',''Z26'',''Z27'',''Z29'',''Z30'')  ');

         if Trim(sOrder) <> '' then
         SQL.Add(' AND ' + (sOrder) + ' ');
         memo1.Text := Sql.Text;


      Open;
    end;

  finally
    pl_Wait2.Visible := False;
  end;
end;

procedure TGA9731S.FormCreate(Sender: TObject);
begin
  arrField[0] := 'ID';

  arrName[0] := Format('%-100s',['개인번호'])+Format('%-10s',['ID'])+'TRUE';
  arrName[1] := Format('%-100s',['직종'])+Format('%-10s',['JOBTYPE_CD'])+'FALSE';
  arrName[2] := Format('%-100s',['직급'])+Format('%-10s',['POSRK_CD'])+'FALSE';
  arrName[3] := Format('%-100s',['직무'])+Format('%-10s',['JOB_CD'])+'FALSE';
  arrName[4] := Format('%-100s',['소속'])+Format('%-10s',['DEPT_CD'])+'FALSE';
  arrName[5] := Format('%-100s',['입사일'])+Format('%-10s',['IN_DTE'])+'FALSE';
  arrName[6] := Format('%-100s',['현직급발령일'])+Format('%-10s',['POSRK_DTE'])+'FALSE';
  arrName[7] := Format('%-100s',['현소속발령일'])+Format('%-10s',['BLN_DTE'])+'FALSE';
  arrName[8] := Format('%-100s',['퇴직일'])+Format('%-10s',['RET_DTE'])+'FALSE';
  arrName[9] := Format('%-100s',['주민등록번호'])+Format('%-10s',['SSN'])+'FALSE';

  cklbx_Order.Items.Add(Format('%-100s',['개인번호'])+Format('%-10s',['ID'])+'TRUE');
  cklbx_Order.Items.Add(Format('%-100s',['직종'])+Format('%-10s',['JOBTYPE_CD'])+'FALSE');
  cklbx_Order.Items.Add(Format('%-100s',['직급'])+Format('%-10s',['POSRK_CD'])+'FALSE');
  cklbx_Order.Items.Add(Format('%-100s',['직무'])+Format('%-10s',['JOB_CD'])+'FALSE');
  cklbx_Order.Items.Add(Format('%-100s',['소속'])+Format('%-10s',['DEPT_CD'])+'FALSE');
  cklbx_Order.Items.Add(Format('%-100s',['입사일'])+Format('%-10s',['IN_DTE'])+'FALSE');
  cklbx_Order.Items.Add(Format('%-100s',['현직급발령일'])+Format('%-10s',['POSRK_DTE'])+'FALSE');
  cklbx_Order.Items.Add(Format('%-100s',['현소속발령일'])+Format('%-10s',['BLN_DTE'])+'FALSE');
  cklbx_Order.Items.Add(Format('%-100s',['퇴직일'])+Format('%-10s',['RET_DTE'])+'FALSE');
  cklbx_Order.Items.Add(Format('%-100s',['주민등록번호'])+Format('%-10s',['SSN'])+'FALSE');
end;

procedure TGA9731S.StringGrid_Data_Setting;
var
   i_Col, i_Row, i: Integer;
begin

   try
      Screen.Cursor := crHourGlass;
      GA9730S.CDSet1.DisableControls;
      stgd_Data.ColCount := GA9730S.CDSet1.FieldCount + 1;
      stgd_Data.RowCount := GA9730S.CDSet1.RecordCount;

      for i_Col := 0 to GA9730S.CDSet1.FieldCount - 1 do
      begin
         stgd_Data.Cells[i_Col + 1, 0] := GA9730S.CDSet1.Fields.Fields[i_Col].DisplayName;
         //stgd_Data.Cells[i_Col + 1,0] := DBGridEH1.Columns.Items[i_Col].Title.Caption;
      end;

      with GA9730S.CDSet1 do
      begin
         i_Row := 1;
         First;
         while not Eof do
         begin
            stgd_Data.Cells[0, i_Row] := IntToStr(i_Row);
            for i := 0 to FieldCount - 1 do
            begin
               stgd_Data.Cells[i + 1, i_Row] := Trim(Fields[i].AsString)
            end;
            INC(i_Row);
            stgd_Data.RowCount := i_Row;
            Next;
         end;
      end;
      for i := 0 to stgd_Data.ColCount - 1 do
      begin
         AutoSizeGridColumnSync(stgd_Data, i)
      end;
   finally
      GA9730S.CDSet1.EnableControls;
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA9731S.bbt_TextClick(Sender: TObject);
var
  sString : String;
  i,nLen : Integer;
  fTextFile : TextFile;
  Chk : Boolean;
begin
  Chk := False;
  for i := 0 to CListBox1.Items.Count-1 do
  begin
    if CListBox1.State[i] = cbChecked then
    begin
      Chk := True;
      Break;
    end;
  end;

  if Chk = False then
  begin
    ShowMessage('항목이 선택되지 않았습니다.'+#13+'항목을 선택하세요 !');
    Exit;
  end;

  try
    if GA9730S.CDSet1.IsEmpty then
    begin
      ShowMessage('변환할 내용이 없습니다 !');
      Exit;
    end;

    if SaveDialog1.Execute then                              { Display Save dialog box}
    begin
      pl_Wait2.Visible := True;
      Label10.Caption := '자료변환 중 입니다 !';
      sysDelay(1);

      AssignFile(fTextFile, SaveDialog1.FileName);
      Rewrite(fTextFile);

      //GA9730S.CDSet1.FindField(lb_Field.Items[i])
      With GA9730S.CDSet1 do
      begin
        try
          First;
          DisableControls;
          for i := 0 to CListBox1.Items.Count-1 do
          begin
            if CListBox1.State[i] = cbChecked then
            begin
              //nLen := Fields[i].DisplayWidth;
              //sString := sString+Format('%-'+IntToStr(nLen)+'s',[Fields[i].DisplayLabel+'*']);
              sString := sString+Fields[i].DisplayLabel+'*';
            end;
          end;
          WriteLn(fTextFile, sString);

          While not eof do
          begin
            sString := '';

            for i := 0 to CListBox1.Items.Count-1 do
            begin
              if CListBox1.State[i] = cbChecked then
              begin
                nLen := Fields[i].DisplayWidth;
                if (Pos('HOUSING_YN',UpperCase(Fields[i].Name)) > 0) or
                   (Pos('MRY',UpperCase(Fields[i].Name)) > 0) or
                   (Pos('PA_DUTY_YN',UpperCase(Fields[i].Name)) > 0) or
                   (Pos('SUSPN_YN',UpperCase(Fields[i].Name)) > 0) or
                   (Pos('UNION_YN',UpperCase(Fields[i].Name)) > 0) then
                begin
                  if Fields[i].Text = '1' then
                    //sString := sString+Format('%-'+IntToStr(nLen)+'s',['Y'+'*'])
                    sString := sString+'Y'+'*'
                  else
                    //sString := sString+Format('%-'+IntToStr(nLen)+'s',[''+'*']);
                    sString := sString+''+'*';
                end
                else
                begin
                  if (Pos('SSN',UpperCase(Fields[i].Name)) > 0) then
                    sString := sString+Copy(Fields[i].Text,1,6)+'-'+Copy(Fields[i].Text,7,7)+'*'
                  else if (Pos('BRTH',UpperCase(Fields[i].Name)) > 0) or
                          (Pos('POS_DTE1',UpperCase(Fields[i].Name)) > 0) or
                          (Pos('POS_EDTE1',UpperCase(Fields[i].Name)) > 0) or
                          (Pos('POS_SDTE1',UpperCase(Fields[i].Name)) > 0) or
                          (Pos('POS_SDTE2',UpperCase(Fields[i].Name)) > 0) or
                          (Pos('POS_DTE2',UpperCase(Fields[i].Name)) > 0) or
                          (Pos('POS_EDTE2',UpperCase(Fields[i].Name)) > 0) or
                          (Pos('POS_SDTE3',UpperCase(Fields[i].Name)) > 0) or
                          (Pos('POS_DTE3',UpperCase(Fields[i].Name)) > 0) or
                          (Pos('POS_EDTE3',UpperCase(Fields[i].Name)) > 0) or
                          (Pos('POS_SDTE4',UpperCase(Fields[i].Name)) > 0) or
                          (Pos('POS_DTE4',UpperCase(Fields[i].Name)) > 0) or
                          (Pos('POS_EDTE4',UpperCase(Fields[i].Name)) > 0) or
                          (Pos('POS_SDTE5',UpperCase(Fields[i].Name)) > 0) or
                          (Pos('POS_DTE5',UpperCase(Fields[i].Name)) > 0) or
                          (Pos('POS_EDTE5',UpperCase(Fields[i].Name)) > 0) or
                          (Pos('PYSTEP_DTE',UpperCase(Fields[i].Name)) > 0) or
                          (Pos('IN_DTE',UpperCase(Fields[i].Name)) > 0) or
                          (Pos('BLN_DTE',UpperCase(Fields[i].Name)) > 0) or
                          (Pos('POSRK_DTE',UpperCase(Fields[i].Name)) > 0) or
                          (Pos('RET_DTE',UpperCase(Fields[i].Name)) > 0) or
                          (Pos('PA_FROM',UpperCase(Fields[i].Name)) > 0) or
                          (Pos('PA_TO',UpperCase(Fields[i].Name)) > 0) or
                          (Pos('SUSPN_FROM',UpperCase(Fields[i].Name)) > 0) or
                          (Pos('SUSPN_TO',UpperCase(Fields[i].Name)) > 0) or
                          (Pos('PPTIME_FROM',UpperCase(Fields[i].Name)) > 0) or
                          (Pos('PPTIME_TO',UpperCase(Fields[i].Name)) > 0) then
                  begin
                    if Length(Fields[i].Text) > 0 then
                      sString := sString+Copy(Fields[i].Text,1,4)+'.'+Copy(Fields[i].Text,5,2)+'.'+
                                         Copy(Fields[i].Text,7,2)+'*'
                    else
                      sString := sString+Fields[i].Text+'*';
                  end
                  else
                    sString := sString+Fields[i].Text+'*';
                end;
              end;
            end;
            WriteLn(fTextFile, sString);
            Next;
          end;
          
        finally
          GA9730S.CDSet1.EnableControls;
          GA9730S.CDSet1.First;
          pl_Wait2.Visible := False;
        end;

        CloseFile(fTextFile);
      end;

      ShowMessage('변환 되었습니다 !');
    end;
    
  finally
    pl_Wait2.Visible := False;
  end;
end;

procedure TGA9731S.BitBtn1Click(Sender: TObject);
begin
  pl_Item.Visible := True; 
end;

procedure TGA9731S.BitBtn4Click(Sender: TObject);
begin
  pl_Item.Visible := False;
end;

procedure TGA9731S.bbt_SelectAllClick(Sender: TObject);
var
   i : integer ;
begin
   for i := 0 to CListBox1.Items.Count-1 do
   begin
     CListBox1.State[i] := cbChecked;
   end;
end;

procedure TGA9731S.bbt_CancelAllClick(Sender: TObject);
var
   i : integer ;
begin
   for i := 0 to CListBox1.Items.Count-1 do
   begin
     CListBox1.State[i] := cbUnChecked;
   end;
end;

procedure TGA9731S.FormShow(Sender: TObject);
begin
  bbt_SelectAllClick(Sender);
end;

procedure TGA9731S.dbgrd_ListDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if Length((Sender as TDBGrid).DataSource.DataSet.FieldByName('RET_DTE').AsString) > 0 then
  begin
    with (Sender as TDBGrid).Canvas do
    begin
       Brush.Color := $00FF8686;
       FillRect(Rect);
       TextOut(Rect.Left,Rect.Top,Column.Field.Text);
    end;
  end;
end;

procedure TGA9731S.dbgrd_ListTitleClick(Column: TColumn);
begin
  try
    pl_Wait2.Visible := True;
    sysDelay(1);
{
    GA9730S.CDSet1.DisableControls;
    if UpperCase(Column.FieldName) = 'LU_JOBTYPE_CD' then
      GA9730S.CDSet1.IndexFieldNames := 'JOBTYPE_CD'
    else if UpperCase(Column.FieldName) = 'LU_DEPT_CD' then
      GA9730S.CDSet1.IndexFieldNames := 'DEPT_CD'
    else if UpperCase(Column.FieldName) = 'LU_POSRK_CD' then
      GA9730S.CDSet1.IndexFieldNames := 'POSRK_CD'
    else if UpperCase(Column.FieldName) = 'LU_JOB_CD' then
      GA9730S.CDSet1.IndexFieldNames := 'JOB_CD'
    else
      GA9730S.CDSet1.IndexFieldNames := Column.FieldName;
}      
  finally
    pl_Wait2.Visible := False;
    GA9730S.CDSet1.EnableControls;
  end;
end;

procedure TGA9731S.dbgrd_ListDblClick(Sender: TObject);
begin
   if GA9730S.CDSet1.IsEmpty then
   begin
     ShowMessage('조회된 자료가 없습니다 !');
     Exit;
   end;

   if GA1000S = nil then
   begin
     GA1000S := TGA1000S.create(Application); //인사기본정보화면을 활성화

     GA1000S.ed_ID.Text := GA9730S.CDSet1.FieldByName('ID').AsString;
     GA1000S.bbt_findClick(Sender);
     GA1000S.show;
   end
   else
   begin
     GA1000S.WindowState := wsNormal;

     GA1000S.CDSetnm.Active:= False;
     GA1000S.ed_ID.Text := GA9730S.CDSet1.FieldByName('ID').AsString;
     GA1000S.bbt_findClick(Sender);
     GA1000S.Show;
   end;
   
end;

procedure TGA9731S.BitBtn2Click(Sender: TObject);
var
  i : Integer;
begin

  cklbx_Order.Clear;
  for i := 0 to 9 do
  begin
    cklbx_Order.Items.Add(arrName[i]);
    if Pos('TRUE',arrName[i]) > 0 then
      cklbx_Order.State[i] := cbChecked
    else
      cklbx_Order.State[i] := cbUnChecked;
  end;
  
  pl_Order.Visible := True;
end;

procedure TGA9731S.BitBtn5Click(Sender: TObject);
var
  i : Integer;
begin
  for i := 0 to cklbx_Order.Items.Count-1 do
  begin
    if cklbx_Order.State[i] = cbChecked then
      arrName[i] := Copy(cklbx_Order.Items[i],1,110)+'TRUE'
    else
      arrName[i] := Copy(cklbx_Order.Items[i],1,110)+'FALSE';
  end;
  pl_Order.Visible := False;
end;


procedure TGA9731S.cklbx_OrderClickCheck(Sender: TObject);
var
  i : Integer;
begin
  lbl_Order.Caption := '';
  for i := 0 to cklbx_Order.Items.Count-1 do
  begin
    if cklbx_Order.State[i] = cbChecked then
      lbl_Order.Caption := lbl_Order.Caption+Trim(Copy(cklbx_Order.Items[i],1,100))+'▶';
  end;

  if Pos('▶',lbl_Order.Caption) > 0 then
  begin
    lbl_Order.Caption := Copy(lbl_Order.Caption,1,Length(lbl_Order.Caption)-2);
  end;
end;

procedure TGA9731S.SpinButton1DownClick(Sender: TObject);
var
  i : Integer;
  sString : String;
  chk1,chk2 : Boolean;
begin
  if cklbx_Order.ItemIndex < 0 then
  begin
    ShowMessage('대상을 선택하세요 !');
    Exit;
  end;

  if cklbx_Order.ItemIndex =  cklbx_Order.Items.Count-1 then
    Exit;

  i := cklbx_Order.ItemIndex;

  if cklbx_Order.State[cklbx_Order.ItemIndex] = cbChecked then
    Chk1 := True
  else
    Chk1 := False;

  if cklbx_Order.State[cklbx_Order.ItemIndex+1] = cbChecked then
    Chk2 := True
  else
    Chk2 := False;

  sString := cklbx_Order.Items[cklbx_Order.ItemIndex+1];
  cklbx_Order.Items[cklbx_Order.ItemIndex+1] := cklbx_Order.Items[cklbx_Order.ItemIndex];
  cklbx_Order.Items[cklbx_Order.ItemIndex] := sString;

  if Chk1 then
    cklbx_Order.State[cklbx_Order.ItemIndex+1] := cbChecked
  else
    cklbx_Order.State[cklbx_Order.ItemIndex+1] := cbUnChecked;

  if Chk2 then
    cklbx_Order.State[cklbx_Order.ItemIndex] := cbChecked
  else
    cklbx_Order.State[cklbx_Order.ItemIndex] := cbUnChecked;

  cklbx_OrderClickCheck(Sender);

  cklbx_Order.ItemIndex := i+1;
end;

procedure TGA9731S.SpinButton1UpClick(Sender: TObject);
var
  i : Integer;
  sString : String;
  Chk1,Chk2 : Boolean;
begin
  if cklbx_Order.ItemIndex < 0 then
  begin
    ShowMessage('대상을 선택하세요 !');
    Exit;
  end;

  if cklbx_Order.ItemIndex =  0 then
    Exit;

  i := cklbx_Order.ItemIndex;

  if cklbx_Order.State[cklbx_Order.ItemIndex] = cbChecked then
    Chk1 := True
  else
    Chk1 := False;

  if cklbx_Order.State[cklbx_Order.ItemIndex-1] = cbChecked then
    Chk2 := True
  else
    Chk2 := False;

  sString := cklbx_Order.Items[cklbx_Order.ItemIndex-1];
  cklbx_Order.Items[cklbx_Order.ItemIndex-1] := cklbx_Order.Items[cklbx_Order.ItemIndex];
  cklbx_Order.Items[cklbx_Order.ItemIndex] := sString;

  if Chk1 then
    cklbx_Order.State[cklbx_Order.ItemIndex-1] := cbChecked
  else
    cklbx_Order.State[cklbx_Order.ItemIndex-1] := cbUnChecked;

  if Chk2 then
    cklbx_Order.State[cklbx_Order.ItemIndex] := cbChecked
  else
    cklbx_Order.State[cklbx_Order.ItemIndex] := cbUnChecked;

  cklbx_OrderClickCheck(Sender);
  cklbx_Order.ItemIndex := i-1;
end;

procedure TGA9731S.btn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if GA9730S.CDSet1.IsEmpty then
    exit;

  AdvExcel1.Connect;
  if not AdvExcel1.Connected  then
  begin
    MessageDlg('Excel을 찾을수 없습니다.',mtError,[mbOk],0);
    Exit;
  end;

  try
    Screen.Cursor := crHourGlass;
    Application.ProcessMessages;

    pl_Wait2.Visible := True;
    Label10.Caption := '자료변환 중 입니다 !';
    sysDelay(1);

    AdvExcel1.StartTable;

    with GA9730S.CDSet1 do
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

          if (Pos('DTE',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
            AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
          else if (Pos('SSN',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
            AdvExcel1.PutStrAt(iRow, Cnt,Copy(Fields[iCol].AsString,1,6)+'-'+Copy(Fields[iCol].AsString,7,7))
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
    GA9730S.CDSet1.EnableControls;
    AdvExcel1.EndTable;
    AdvExcel1.Disconnect;
    Screen.Cursor := crDefault;
  end;
end;



end.
