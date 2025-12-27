unit GC9025T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Grids, BaseGrid, AdvGrid, AdvCGrid, ExtCtrls, Buttons,
  DB, ADODB, TFlatTabControlUnit, NumEdit, ComObj, AdvObj;

type
  TGC9025S = class(TForm)
    Panel3: TPanel;
    Splitter1: TSplitter;
    Panel1: TPanel;
    Panel5: TPanel;
    advcGroup: TAdvColumnGrid;
    Panel4: TPanel;
    Label1: TLabel;
    edtSerchStr: TEdit;
    Button1: TButton;
    Panel8: TPanel;
    advcCodeList: TAdvColumnGrid;
    bbt_ToExcel: TBitBtn;
    CDSet: TADOQuery;
    bbt_close: TBitBtn;
    Panel7: TPanel;
    FlatTabControl1: TFlatTabControl;
    bbt_delete: TBitBtn;
    BitBtnSav: TBitBtn;
    bbt_input: TBitBtn;
    Label2: TLabel;
    lblCD: TLabel;
    Label4: TLabel;
    lblCDNM: TLabel;
    lblSortSeq: TLabel;
    lblUseYN: TLabel;
    edtGroupCD: TEdit;
    edtCD: TEdit;
    edtGroupNM: TEdit;
    edtCDNM: TEdit;
    lblEtc: TLabel;
    edtEtc: TEdit;
    lblClippedWord: TLabel;
    edtClippedWord: TEdit;
    Panel2: TPanel;
    Panel6: TPanel;
    lbl_GroupCnt: TLabel;
    lbl_CodeCnt: TLabel;
    chbUseYN: TCheckBox;
    nedtSortSeq: TNumEdit;
    bbtnDeleteAll: TBitBtn;
    chbToExcelAll: TCheckBox;
    BitBtn1: TBitBtn;
    pnlImportxls: TPanel;
    pnlImportxlsin: TPanel;
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtSerchStrChange(Sender: TObject);
    procedure advcGroupSelectionChanged(Sender: TObject; ALeft, ATop,
      ARight, ABottom: Integer);
    procedure advcGroupRowChanging(Sender: TObject; OldRow,
      NewRow: Integer; var Allow: Boolean);
    procedure bbt_ToExcelClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure FlatTabControl1TabChanged(Sender: TObject);
    procedure advcCodeListRowChanging(Sender: TObject; OldRow,
      NewRow: Integer; var Allow: Boolean);
    procedure advcCodeListSelectionChanged(Sender: TObject; ALeft, ATop,
      ARight, ABottom: Integer);
    procedure bbt_inputClick(Sender: TObject);
    procedure BitBtnSavClick(Sender: TObject);
    procedure bbtnDeleteAllClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }

    sGridCell: TPoint;

    procedure InitControl;
    procedure InitInputControl;
    procedure EnableControl(IsGroup: Boolean);
    procedure InitGrid(aGrid: TAdvColumnGrid);

    procedure SearchGroupList;
    procedure SearchCodeList(aGroupCD: String = '');
    procedure SetGroupListQry(aQry: TADOQuery);
    procedure SetCodeListQry(aQry: TADOQuery; aGroupCD: String='');
    procedure DispGroupList(aQry: TAdOQuery; aGrid: TAdvColumnGrid);
    procedure DispCodeList(aQry: TAdOQuery; aGrid: TAdvColumnGrid);

    function  IsExistCodeinGroup(aGroupCD: String): Boolean;
    function  IsExistGroup(aGroupCD: String): Boolean;
    function  IsExistCode(aGroupCD, aCode: String): Boolean;

    procedure DispCodeInfo(GroupIdx, CodeIdx: Integer);

    procedure DeleteGroup(aGroupCD, aGroupNM: String; aQry: TADOQuery);
    procedure DeleteCode(aGroupCD: String; aCode, aCodeNM: String; aQry: TADOQuery);
    procedure DeleteCodeinGroup(aGroupCD, aGroupNM: String; aQry: TADOQuery);

    procedure SaveGroup;
    procedure SaveCode;

    procedure OnCloseSub(Sender: TObject; IsChanged: Boolean = False);
  public
    { Public declarations }
  end;

procedure CDSetToExcel(ACDS : TADOQuery);  

var
  GC9025S: TGC9025S;

implementation

uses GCCMNDMT, GC9025T1;

{$R *.dfm}

{ TForm1 }

procedure TGC9025S.DeleteCode(aGroupCD: String; aCode, aCodeNM: String; aQry: TADOQuery);
begin
   if MessageDlg(Format('[%s-%s][%s] 코드를 삭제하시겠습니까?', [aCode, aCodeNM, aGroupCD]),
              mtInformation, [mbYes, mbNo], 0) = mrNo then exit;

   if (Trim(aGroupCD) = '') or (Trim(aCode) = '') then
   begin
      MessageDlg('삭제할 코드가 존재하지 않습니다. 확인하시기 바랍니다.', mtWarning, [mbOK], 0);
      exit;
   end;
   try
      with aQry do
      begin
         Close;
         SQL.Text := 'DELETE FROM CCCODEST WHERE CODEGUBN = :CODEGUBN AND CCD = :CCD';
         Parameters.ParamByName('CODEGUBN').Value := aGroupCD;
         Parameters.ParamByName('CCD').Value := aCode;
         ExecSQL;
      end;
   except
      MessageDlg('코드 삭제중 오류가 발생했습니다.', mtError, [mbOK], 0);
      exit;
   end;
   MessageDlg(Format('[%s-%s][%s] 코드가 삭제되었습니다.', [aCode, aCodeNM, aGroupCD]), mtInformation, [mbOK], 0);
   SearchCodeList(aGroupCD);
   DispCodeInfo(advcGroup.Row, advcCodeList.Row);
end;

procedure TGC9025S.DeleteCodeinGroup(aGroupCD, aGroupNM: String; aQry: TADOQuery);
begin
   if MessageDlg(Format('[%s-%s]그룹에 속한 코드를 모두 삭제하시겠습니까?', [aGroupCD, aGroupNM]),
                 mtInformation, [mbYes, mbNo], 0) = mrNo then exit;

   try
      with aQry do
      begin
         Close;
         SQL.Text := 'DELETE FROM CCCODEST WHERE CODEGUBN = :CODEGUBN';
         Parameters.ParamByName('CODEGUBN').Value := aGroupCD;
         ExecSQL;
      end;
   except
      MessageDlg('코드 삭제중 오류가 발생했습니다.', mtError, [mbOK], 0);
      exit;
   end;
   MessageDlg(Format('[%s-%s] 그룹에 속한 코드가 모두 삭제되었습니다.', [aGroupCD, aGroupNM]), mtInformation, [mbOK], 0);
   SearchCodeList(aGroupCD);
   DispCodeInfo(advcGroup.Row, advcCodeList.Row);

end;

procedure TGC9025S.DeleteGroup(aGroupCD, aGroupNM: String; aQry: TADOQuery);
begin
   if MessageDlg(Format('[%s-%s] 그룹을 삭제하시겠습니까?', [aGroupCD, aGroupNM]),
              mtInformation, [mbYes, mbNo], 0) = mrNo then exit;

   if not IsExistGroup(aGroupCD) then
   begin
      MessageDlg('해당그룹 정보가 존재하지 않습니다.', mtWarning, [mbOK], 0);
      exit;
   end;

   if IsExistCodeinGroup(aGroupCD) then
   begin
      MessageDlg('해당그룹에 코드가 존재합니다. ' + #13#10 +
                 '먼저 해당되는 코드를 삭제하신 후, 삭제하시기 바랍니다.', mtWarning, [mbOK], 0);
      exit;
   end;

   if (Trim(aGroupCD) = '') then
   begin
      MessageDlg('삭제할 그룹이 존재하지 않습니다. 확인하시기 바랍니다.', mtWarning, [mbOK], 0);
      exit;
   end;
   try
      with aQry do
      begin
         Close;
         SQL.Text := 'DELETE FROM CCCODELT WHERE CODEGUBN = :CODEGUBN';
         Parameters.ParamByName('CODEGUBN').Value := aGroupCD;
         ExecSQL;
      end;
   except
      MessageDlg('그룹 삭제중 오류가 발생했습니다.', mtError, [mbOK], 0);
      exit;
   end;
   MessageDlg(Format('[%s-%s] 그룹이 삭제되었습니다.', [aGroupCD, aGroupNM]), mtInformation, [mbOK], 0);
   SearchGroupList;
end;

procedure TGC9025S.DispGroupList(aQry: TAdOQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   if aQry.RecordCount < 1 then
   begin
      lbl_GroupCnt.Caption := Format('그룹 건수: %d 건', [0]);
      exit;
   end;

   lbl_GroupCnt.Caption := Format('그룹 건수: %d 건', [aQry.RecordCount]);
   aGrid.RowCount := aQry.RecordCount+1;
   aQry.First;
   for i:=0 to aQry.RecordCount-1 do
   begin
      aGrid.Cells[0, i+1] := Trim(aQry.FieldByName('CODEGUBN').AsString);
      aGrid.Cells[1, i+1] := Trim(aQry.FieldByName('CODNAME').AsString);
      aGrid.Cells[2, i+1] := '';
      aQry.Next;
   end;
end;

procedure TGC9025S.DispCodeList(aQry: TAdOQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin

   if aQry.RecordCount < 1 then
   begin
      lbl_CodeCnt.Caption := Format('코드 건수: %d 건', [0]);
      exit;
   end;

   lbl_CodeCnt.Caption := Format('코드 건수: %d 건', [aQry.RecordCount]);
   aGrid.RowCount := aQry.RecordCount+1;
   aQry.First;
   for i:=0 to aQry.RecordCount-1 do
   begin

      aGrid.Cells[0, i+1] := Trim(aQry.FieldByName('CCD').AsString);
      aGrid.Cells[1, i+1] := Trim(aQry.FieldByName('CODNAME').AsString);
      aGrid.Cells[2, i+1] := Trim(aQry.FieldByName('ETC').AsString);
      aGrid.Cells[3, i+1] := Trim(aQry.FieldByName('SORT').AsString);
      aGrid.Cells[4, i+1] := Trim(aQry.FieldByName('YN').AsString);
      aGrid.Cells[5, i+1] := Trim(aQry.FieldByName('CODNM2').AsString);
      aGrid.Cells[6, i+1] := Trim(aQry.FieldByName('CODEGUBN').AsString);
      aGrid.Cells[7, i+1] := '';
      aQry.Next;
   end;
end;

procedure TGC9025S.InitControl;
begin
   InitGrid(advcGroup);
   InitGrid(advcCodeList);
   edtSerchStr.Text := '';
   InitInputControl;
   FlatTabControl1.ActiveTab := 0;
   EnableControl(FlatTabControl1.ActiveTab = 0);
   if edtSerchStr.CanFocus then edtSerchStr.SetFocus;

end;

procedure TGC9025S.InitInputControl;
begin
   edtGroupCD.Text     := '';
   edtGroupNM.Text     := '';
   edtCD.Text          := '';
   edtCDNM.Text        := '';
   nedtSortSeq.Text     := '';
   chbUseYN.Checked    := True;
   edtClippedWord.Text := '';
   edtEtc.Text         := '';
end;

procedure TGC9025S.EnableControl(IsGroup: Boolean);
   function GetColor(IsReadOnly: Boolean): TColor;
   begin
      if IsReadOnly then
         Result := clCream
      else
         Result := clWindow;
   end;

begin
   edtCD.Visible          := not IsGroup;
   edtCDNM.Visible        := not IsGroup;
   nedtSortSeq.Visible    := not IsGroup;
   chbUseYN.Visible       := not IsGroup;

   edtClippedWord.Visible := not IsGroup;
   edtEtc.Visible         := not IsGroup;

   lblCD.Visible          := not IsGroup;
   lblCDNM.Visible        := not IsGroup;
   lblSortSeq.Visible     := not IsGroup;
   lblUseYN.Visible       := not IsGroup;
   lblClippedWord.Visible := not IsGroup;
   lblEtc.Visible         := not IsGroup;
   bbtnDeleteAll.Visible  := IsGroup;

   edtGroupCD.ReadOnly    := True;
   edtGroupNM.ReadOnly    := not IsGroup;
   edtCD.ReadOnly         := not IsGroup;

   edtGroupCD.Color := GetColor(edtGroupCD.ReadOnly);
   edtGroupNM.Color := GetColor(edtGroupNM.ReadOnly);
   edtCD.Color      := GetColor(edtCD.ReadOnly);
end;

procedure TGC9025S.InitGrid(aGrid: TAdvColumnGrid);
begin
   aGrid.ClearRows(aGrid.FixedRows, aGrid.RowCount-1);
end;

function TGC9025S.IsExistCodeinGroup(aGroupCD: String): Boolean;
begin
   Result := False;
   with CDSet do
   begin
      Close;
      SQL.Clear;
      SQL.Text := ' SELECT COUNT(*) GRCNT       ' + #13#10
                + '   FROM CCCODEST             ' + #13#10
                + '  WHERE CODEGUBN = :CODEGUBN ' ;
      Parameters.ParamByName('CODEGUBN').Value := aGroupCD;
      Open;

      if (RecordCount < 0) or (FieldByName('GRCNT').AsInteger > 0) then
         Result := True;
   end;
end;

function TGC9025S.IsExistGroup(aGroupCD: String): Boolean;
begin
   Result := False;
   with CDSet do
   begin
      Close;
      SQL.Clear;
      SQL.Text := ' SELECT COUNT(*) GRCNT       ' + #13#10
                + '   FROM CCCODELT             ' + #13#10
                + '  WHERE CODEGUBN = :CODEGUBN ' ;
      Parameters.ParamByName('CODEGUBN').Value := aGroupCD;
      Open;

      if (RecordCount < 0) or (FieldByName('GRCNT').AsInteger > 0) then
         Result := True;
   end;
end;

function  TGC9025S.IsExistCode(aGroupCD, aCode: String): Boolean;
begin
   Result := False;
   with CDSet do
   begin
      Close;
      SQL.Clear;
      SQL.Text := ' SELECT COUNT(*) CNT         ' + #13#10
                + '   FROM CCCODEST             ' + #13#10
                + '  WHERE CODEGUBN = :CODEGUBN ' + #13#10
                + '    AND CCD      = :CCD      ' ;

      Parameters.ParamByName('CODEGUBN').Value := aGroupCD;
      Parameters.ParamByName('CCD').Value := aCode;
      Open;

      if (RecordCount < 0) or (FieldByName('CNT').AsInteger > 0) then
         Result := True;
   end;
end;

procedure TGC9025S.DispCodeInfo(GroupIdx, CodeIdx: Integer);
begin
   EnableControl(FlatTabControl1.ActiveTab = 0);
   edtGroupCD.Text     := Trim(advcGroup.Cells[0, GroupIdx]);
   edtGroupNM.Text     := Trim(advcGroup.Cells[1, GroupIdx]);
   edtCD.Text          := Trim(advcCodeList.Cells[0, CodeIdx]);
   edtCDNM.Text        := Trim(advcCodeList.Cells[1, CodeIdx]);
   nedtSortSeq.Text     := Trim(advcCodeList.Cells[3, CodeIdx]);
   chbUseYN.Checked    := (AnsiCompareText(Trim(advcCodeList.Cells[4, CodeIdx]), 'Y') = 0);
   edtClippedWord.Text := Trim(advcCodeList.Cells[5, CodeIdx]);
   edtEtc.Text         := Trim(advcCodeList.Cells[2, CodeIdx]);
end;

procedure TGC9025S.SearchCodeList(aGroupCD: String);
begin
   try
     Screen.Cursor := crHourGlass;
     InitGrid(advcCodeList);
     SetCodeListQry(CDSet, aGroupCD);
     DispCodeList(CDSet, advcCodeList);
   except
      Screen.Cursor := crDefault;
      exit;
   end;
   Screen.Cursor := crDefault;
end;

procedure TGC9025S.SearchGroupList;
begin
   InitGrid(advcGroup);
   SetGroupListQry(CDSet);
   DispGroupList(CDSet, advcGroup);
   advcGroup.Row := 1;
   SearchCodeList(advcGroup.Cells[0, advcGroup.Row]);
   FlatTabControl1.ActiveTab := 0;
   sGridCell := Point(-1, -1);
end;

procedure TGC9025S.SetCodeListQry(aQry: TADOQuery; aGroupCD: String='');
begin
   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Text := ' SELECT CODEGUBN, CCD, CODNAME, ETC, SORT, YN, CODNM2 ' + #13#10
                + '   FROM CCCODEST                                      ' + #13#10
                + '  WHERE CODEGUBN LIKE ISNULL(:CODEGUBN, ''%'')        ' + #13#10
                + ' ORDER BY CODEGUBN, CCD                               ' ;
      Parameters.ParamByName('CODEGUBN').Value := aGroupCD;
      Open;
   end;
end;

procedure TGC9025S.SetGroupListQry(aQry: TADOQuery);
begin
   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Text := ' SELECT CODEGUBN, CODNAME FROM CCCODELT                                    ' + #13#10
                + 'UNION                                                                      ' + #13#10
                + '     SELECT CASE WHEN a.CODEGUBN IS NOT NULL THEN a.CODEGUBN               ' + #13#10
                + '                                             ELSE b.CODEGUBN END CODEGUBN, ' + #13#10
                + '            a.CODNAME                                                      ' + #13#10
                + '       FROM CCCODELT a,                                                    ' + #13#10
                + '            (SELECT CODEGUBN                                               ' + #13#10
                + '               FROM CCCODEST                                               ' + #13#10
                + '              WHERE CODEGUBN NOT IN (''%'', '' '')                         ' + #13#10
                + '             GROUP BY CODEGUBN) b                                          ' + #13#10
                + '      WHERE a.CODEGUBN =* b.CODEGUBN                                       ' + #13#10
                + '      ORDER BY CODEGUBN                                                    ';
      Open;
   end;
end;

procedure TGC9025S.FormShow(Sender: TObject);
begin
   InitControl;
   SearchGroupList;
end;

procedure TGC9025S.Button1Click(Sender: TObject);
var
  IsFirstSearch: Boolean;
begin
   IsFirstSearch := (sGridCell.x = -1) and (sGridCell.y = -1);
   sGridCell := advcGroup.Find(sGridCell, Trim(edtSerchStr.Text), [fnAutoGoto]);
   if (sGridCell.x = -1) and (sGridCell.y = -1) then
   begin
      if IsFirstSearch then
         MessageDlg('찾으시는 정보가 없습니다. ', mtInformation, [mbOk], 0)
      else
         MessageDlg('더 이상 찾을 정보가 없습니다. ', mtInformation, [mbOk], 0)
   end
end;

procedure TGC9025S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGC9025S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GC9025S := nil;
   Action := caFree;
end;

procedure TGC9025S.edtSerchStrChange(Sender: TObject);
begin
   sGridCell := Point(-1, -1);
end;

procedure TGC9025S.advcGroupSelectionChanged(Sender: TObject; ALeft, ATop,
  ARight, ABottom: Integer);
begin
   if (advcGroup.Row > 0) and (Trim(advcGroup.Cells[0, advcGroup.Row]) = '') then exit;

   SearchCodeList(Trim(advcGroup.Cells[0, advcGroup.Row]));
   FlatTabControl1.ActiveTab := 0;
   DispCodeInfo(advcGroup.Row, advcCodeList.Row);
end;

procedure TGC9025S.advcGroupRowChanging(Sender: TObject; OldRow,
  NewRow: Integer; var Allow: Boolean);
begin
   if (NewRow > 0) and (Trim(advcGroup.Cells[0, NewRow]) = '') then exit;

   SearchCodeList(Trim(advcGroup.Cells[0, NewRow]));
   FlatTabControl1.ActiveTab := 0;
   DispCodeInfo(NewRow, advcCodeList.Row);
end;

procedure TGC9025S.bbt_ToExcelClick(Sender: TObject);
begin
   with CDSet do
   begin
      Close;
      SQL.Clear;
      SQL.Text := ' SELECT CASE WHEN a.CODEGUBN IS NOT NULL THEN a.CODEGUBN                   ' + #13#10
                + '                                         ELSE b.CODEGUBN END  CODEGUBN,    ' + #13#10
                + '        a.CODNAME                                             CODEGUBNNM,  ' + #13#10
                + '        b.CCD                                                 CCD,         ' + #13#10
                + '        b.CODNAME                                             CODNAME,     ' + #13#10
                + '        b.ETC                                                 ETC,         ' + #13#10
                + '        CONVERT(VARCHAR(6), b.SORT)                           SORT,        ' + #13#10
                + '        b.YN                                                  YN,          ' + #13#10
                + '        b.CODNM2                                              CODNM2       ' + #13#10
                + '   FROM CCCODELT a,                                                        ' + #13#10
                + '        (SELECT *                                                          ' + #13#10
                + '           FROM CCCODEST                                                   ' + #13#10
                + '          WHERE CODEGUBN NOT IN (''%'', '' '')                             ' + #13#10
                + '                          ) b                                              ' + #13#10
                + '  WHERE a.CODEGUBN =* b.CODEGUBN                                           ' + #13#10 ;

      if not chbToExcelAll.Checked then
         SQL.Text := SQL.Text + '  AND b.CODEGUBN = :CODEGUBN                                 ' + #13#10 ;

      SQL.Text := SQL.Text + '  ORDER BY CODEGUBN, CCD                                        ';

      if not chbToExcelAll.Checked then
         Parameters.ParamByName('CODEGUBN').Value := Trim(advcGroup.Cells[0, advcGroup.Row]);

      Open;
      if RecordCount < 1 then exit;
   end;

   try
      Screen.Cursor := crHourGlass;
      CDSetToExcel(CDSet);
   except
      Screen.Cursor := crDefault;
      exit;
   end;
   Screen.Cursor := crDefault;   
end;

procedure TGC9025S.bbt_deleteClick(Sender: TObject);
begin
   if FlatTabControl1.ActiveTab = 0 then
   begin
      DeleteGroup(Trim(advcGroup.Cells[0, advcGroup.Row]),
                  Trim(advcGroup.Cells[1, advcGroup.Row]),
                  CDSet);
   end
   else begin
      DeleteCode(Trim(advcCodeList.Cells[6, advcCodeList.Row]),
                 Trim(advcCodeList.Cells[0, advcCodeList.Row]),
                 Trim(advcCodeList.Cells[1, advcCodeList.Row]),
                 CDSet);
   end;
end;

procedure TGC9025S.FlatTabControl1TabChanged(Sender: TObject);
begin
   DispCodeInfo(advcGroup.Row, advcCodeList.Row);
end;

procedure TGC9025S.advcCodeListRowChanging(Sender: TObject; OldRow,
  NewRow: Integer; var Allow: Boolean);
begin
   FlatTabControl1.ActiveTab := 1;
   DispCodeInfo(advcGroup.Row, NewRow);
end;

procedure TGC9025S.advcCodeListSelectionChanged(Sender: TObject; ALeft, ATop,
  ARight, ABottom: Integer);
begin
   FlatTabControl1.ActiveTab := 1;
   DispCodeInfo(advcGroup.Row, advcCodeList.Row);
end;

procedure TGC9025S.bbt_inputClick(Sender: TObject);
begin
   if FlatTabControl1.ActiveTab = 0 then
   begin
      edtGroupCD.ReadOnly := False;
      edtGroupCD.Color    := clWhite;
      edtGroupCD.Text     := '';
      edtGroupNM.Text     := '';
      if edtGroupCD.CanFocus then edtGroupCD.SetFocus;
   end
   else begin
      edtCD.ReadOnly   := False;
      edtCD.Color      := clWhite;
      edtCD.Text       := '';
      edtCDNM.Text     := '';
      nedtSortSeq.Text  := '0';
      chbUseYN.Checked := True;
      edtClippedWord.Text := '';
      edtEtc.Text      := '';
      if edtCD.CanFocus then edtCD.SetFocus;
   end;

end;

procedure TGC9025S.SaveGroup;
   function IsValidGroup: Boolean;
   begin
      Result := False;

      if Trim(edtGroupCD.Text) = '' then
      begin
         MessageDlg('분류코드를 입력하세요', mtInformation, [mbOk], 0);
         if edtGroupCD.CanFocus then edtGroupCD.SetFocus;
         exit;
      end;

      if Trim(edtGroupNM.Text) = '' then
      begin
         MessageDlg('분류명을 입력하세요', mtInformation, [mbOk], 0);
         if edtGroupNM.CanFocus then edtGroupNM.SetFocus;
         exit;
      end;

      Result := True;
   end;

begin
   if not IsValidGroup then exit;
   CDSet.Close;
   CDSet.SQL.Clear;
   try
      if IsExistGroup(Trim(edtGroupCD.Text)) then
      begin
         if not edtGroupCD.ReadOnly then
         begin
            MessageDlg('중복된 그룹 코드가 존재합니다. ', mtInformation, [mbOK], 0);
            exit;
         end;

         CDSet.SQL.Text := 'UPDATE CCCODELT SET          ' + #13#10
                         + '  CODNAME = :CODNAME         ' + #13#10
                         + 'WHERE CODEGUBN = :CODEGUBN   ' ;
      end
      else begin
         CDSet.SQL.Text := 'INSERT INTO CCCODELT                                 ' + #13#10
                         + '            ( CODEGUBN,  CODNAME,  CLASS,  JOBID )   ' + #13#10
                         + 'VALUES      (:CODEGUBN, :CODNAME,  ''G'',   NULL )   ' ;
      end;
      CDSet.Parameters.ParamByName('CODNAME').Value   := Trim(edtGroupNM.Text);
      CDSet.Parameters.ParamByName('CODEGUBN').Value  := Trim(edtGroupCD.Text);

      CDSet.ExecSQL;
   except
      MessageDlg('저장에 실패했습니다.', mtError, [mbOK], 0);
      exit;
   end;
   MessageDlg('저장되었습니다', mtInformation, [mbOK], 0);
   SearchGroupList;
end;

procedure TGC9025S.SaveCode;
   function IsValidCode: Boolean;
   begin
      Result := False;

      if Trim(edtCD.Text) = '' then
      begin
         MessageDlg('코드를 입력하세요', mtInformation, [mbOk], 0);
         if edtCD.CanFocus then edtCD.SetFocus;
         exit;
      end;

      if Trim(edtCDNM.Text) = '' then
      begin
         MessageDlg('코드명을 입력하세요', mtInformation, [mbOk], 0);
         if edtCDNM.CanFocus then edtCDNM.SetFocus;
         exit;
      end;

      Result := True;
   end;

   function BoolToStr(aBool: Boolean): String;
   begin
      if aBool then
         Result := 'Y'
      else
         Result := 'N';
   end;

begin
   if not IsValidCode then exit;

   CDSet.Close;
   CDSet.SQL.Clear;
   try
      if IsExistCode(Trim(edtGroupCD.Text), Trim(edtCD.Text)) then
      begin
         if not edtCD.ReadOnly then
         begin
            MessageDlg('해당 그룹에 중복된 코드가 존재합니다. ', mtInformation, [mbOK], 0);
            exit;
         end;

         CDSet.SQL.Text := 'UPDATE CCCODEST SET          ' + #13#10
                         + '  CODNAME = :CODNAME,        ' + #13#10
                         + '  ETC     = :ETC,            ' + #13#10
                         + '  SORT    = :SORT,           ' + #13#10
                         + '  YN      = :YN,             ' + #13#10
                         + '  CODNM2  = :CODNM2          ' + #13#10
                         + 'WHERE CODEGUBN = :CODEGUBN   ' + #13#10
                         + '  AND CCD = :CCD             ' ;

      end
      else begin
         CDSet.SQL.Text := 'INSERT INTO CCCODEST                                     ' + #13#10
                         + '  ( CODEGUBN,  CCD,  CODNAME,  ETC,  SORT,  YN,  CODNM2) ' + #13#10
                         + 'VALUES                                                   ' + #13#10
                         + '  (:CODEGUBN, :CCD, :CODNAME, :ETC, :SORT, :YN, :CODNM2) ';
      end;
      CDSet.Parameters.ParamByName('CODEGUBN').Value := Trim(edtGroupCD.Text);
      CDSet.Parameters.ParamByName('CCD').Value      := Trim(edtCD.Text);
      CDSet.Parameters.ParamByName('CODNAME').Value  := Trim(edtCDNM.Text);
      CDSet.Parameters.ParamByName('ETC').Value      := Trim(edtEtc.Text);
      CDSet.Parameters.ParamByName('SORT').Value     := nedtSortSeq.Value;
      CDSet.Parameters.ParamByName('YN').Value       := BoolToStr(chbUseYN.Checked);
      CDSet.Parameters.ParamByName('CODNM2').Value   := Trim(edtClippedWord.Text);

      CDSet.ExecSQL;
   except
      MessageDlg('저장에 실패했습니다.', mtError, [mbOK], 0);
      exit;
   end;
   MessageDlg('저장되었습니다', mtInformation, [mbOK], 0);
   SearchCodeList(Trim(edtGroupCD.Text));
   DispCodeInfo(advcGroup.Row, advcCodeList.Row);
//   EnableControl(False);
end;

procedure TGC9025S.BitBtnSavClick(Sender: TObject);
begin
   if FlatTabControl1.ActiveTab = 0 then
      SaveGroup
   else
      SaveCode;
end;

procedure TGC9025S.bbtnDeleteAllClick(Sender: TObject);
begin
   DeleteCodeinGroup(Trim(advcGroup.Cells[0, advcGroup.Row]),
                     Trim(advcGroup.Cells[1, advcGroup.Row]),
                     CDSet);
end;

procedure TGC9025S.BitBtn1Click(Sender: TObject);
begin
   try
      Panel1.Enabled := False;
      Panel3.Enabled := False;
      Panel7.Enabled := False;

      Application.ProcessMessages;

      if GC9025S1 = nil then
      begin
         GC9025S1 := TGC9025S1.Create(pnlImportxlsin);
         GC9025S1.Parent := pnlImportxlsin;
         GC9025S1.Top    := 0;
         GC9025S1.Left   := 0;
         GC9025S1.Height := pnlImportxlsin.Height;
         GC9025S1.Width  := pnlImportxlsin.Width;
         GC9025S1.BorderStyle  := bsNone;
         GC9025S1.OnCloseSub   := OnCloseSub;
         GC9025S1.SetGroup(Trim(advcGroup.Cells[0, advcGroup.Row]),
                           Trim(advcGroup.Cells[1, advcGroup.Row]));
         GC9025S1.Show;
      end
      else begin
         GC9025S1.SetGroup(Trim(advcGroup.Cells[0, advcGroup.Row]),
                           Trim(advcGroup.Cells[1, advcGroup.Row]));
      end;

      pnlImportxls.BringToFront;
      pnlImportxls.Visible := True;
   finally
   end;
end;

procedure TGC9025S.OnCloseSub(Sender: TObject; IsChanged: Boolean = False);
begin
   Panel1.Enabled := True;
   Panel3.Enabled := True;
   Panel7.Enabled := True;

   pnlImportxls.Visible := False;

   if IsChanged then
   begin
      Application.ProcessMessages;
      SearchCodeList(Trim(advcGroup.Cells[0, advcGroup.Row]));
   end;
end;


procedure TGC9025S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if GC9025S1 <> nil then
   begin
      GC9025S1 := nil;
      GC9025S1.Free;
   end;
end;

procedure CDSetToExcel(ACDS : TADOQuery);
var
  Excel: OleVariant;
  Row, i : integer;
begin
   //엑셀을 실행
   try
      Excel := CreateOLEObject('Excel.Application');
      Excel.Visible := False; // Hide Excel
      Excel.Workbooks.Add;
   except
   end;

   if VarIsEmpty(Excel) then                         {현재 Excel이 실행되어 있지 않을경우 생성 }
   begin
      try
         Excel := CreateOLEObject('Excel.Application');
      except
         MessageDlg('Excel이 설치되어 있지 않습니다.', MtWarning, [mbok], 0);
         Exit;
      end;
   end;

   with ACDS do
   begin
      Row := 1;

      for i:=0 to FieldCount-1 do
         Excel.Cells[Row, i+1].Value := Fields[i].DisplayName;

      Excel.Range[Excel.Cells.Item[1,1], Excel.Cells.Item[1,FieldCount]].Interior.ColorIndex := 36;
      Excel.Range[Excel.Cells.Item[1,1], Excel.Cells.Item[1,FieldCount]].Font.Bold := True;

      First;
      while not Eof do begin
         inc(Row);
         for i := 0 to (FieldCount - 1) do
            Excel.Cells[Row, i + 1].Value := Fields[i].Value;
         Next;
      end;
      Excel.Range[Excel.Cells.Item[1,1], Excel.Cells.Item[RecordCount+1,FieldCount]].Select;
      Excel.Selection.Columns.AutoFit;
      Excel.Visible := true;
   end;

end;

end.
