//------------------------------------------------------------------------------
// 프로그램명 : 부서별초과근무일일명령서입력(GA5400S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------
unit GA5401T;

interface

uses
     Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
     Grids, DBGrids, StdCtrls, ComCtrls, Spin, Buttons, ExtCtrls, Mask,
     DBGridEH, DBCtrls, Db, Inifiles, ADODB, Excels, AdvCombo, ColCombo,
     BaseGrid, AdvGrid, AdvObj;

type
     TGA5401S = class(TForm)
          DS1: TDataSource;
          DSnm: TDataSource;
          Panel3: TPanel;
          GroupBox2: TGroupBox;
          Label13: TLabel;
          Label3: TLabel;
          DTP1: TDateTimePicker;
          Panel2: TPanel;
          Label1: TLabel;
          DTP2: TDateTimePicker;
          DS2: TDataSource;
          Label6: TLabel;
          RG1: TRadioGroup;
          DS3: TDataSource;
          Panel5: TPanel;
          pl_Wait2: TPanel;
          Label17: TLabel;
          Animate1: TAnimate;
          Panel4: TPanel;
          Label2: TLabel;
          Label4: TLabel;
          Label5: TLabel;
          Memo1: TMemo;
          Edit1: TEdit;
          Edit2: TEdit;
          Panel8: TPanel;
          Panel11: TPanel;
          StatusBar1: TStatusBar;
          CDSet3: TADOQuery;
          CDSet3DEPT_CD: TStringField;
          CDSet3DEPT_NM: TStringField;
          CDSet1: TADOQuery;
          CDSet1NM: TStringField;
          CDSet1DEPT_CD: TStringField;
          CDSet1ID: TStringField;
          CDSet1DTE: TStringField;
          CDSet1REAPP_CLS: TStringField;
          CDSet1OT_NM: TStringField;
          CDSet1OT_WORKAT: TStringField;
          CDSet1OT_STM: TStringField;
          CDSet1OT_ETM: TStringField;
          CDSet1HOLI_STM: TStringField;
          CDSet1HOLI_ETM: TStringField;
          CDSet1NGT_STM: TStringField;
          CDSet1NGT_ETM: TStringField;
          CDSet1REM: TStringField;
          CDSet1JOBTYPE_CD: TStringField;
          CDSet1POSRK_CD: TStringField;
          CDSet1APPR_YN: TStringField;
          CDSet1APPR_ID: TStringField;
          CDSet1COST_UNT_CD: TStringField;
          CDSet1EDIT_ID: TStringField;
          CDSetnm: TADOQuery;
          CDSetnmID: TStringField;
          CDSetnmNM: TStringField;
          CDSetnmDEPT_CD: TStringField;
          CDSetnmLu_DEPT_CD: TStringField;
          CDSetnmRET_DTE: TStringField;
          CDSetnmJOBTYPE_CD: TStringField;
          CDSetnmPOSRK_CD: TStringField;
          CDSetnmCOST_UNT_CD: TStringField;
          CDSet2: TADOQuery;
          CDSet1OT_AMT: TStringField;
          CDSet1EDIT_DTE: TStringField;
          CDSet1IN_FLAG: TStringField;
          CDSet1N_EVENING: TBCDField;
          CDSet1N_NIGTH: TBCDField;
          CDSet1N_BB: TBCDField;
          CDSet1N_CC: TBCDField;
          CDSet1N_CARRYOVER: TBCDField;
          CDSet1HOLI: TBCDField;
          CDSet1NGT: TBCDField;
          CDSet1NNGT: TBCDField;
          CDSet1TVAC: TBCDField;
          CDSet1OT: TBCDField;
          CDSet2OT: TBCDField;
          bbt_find: TBitBtn;
          bbt_input: TBitBtn;
          bbt_delete: TBitBtn;
          bbt_save: TBitBtn;
          bbt_Preview: TBitBtn;
          bbt_print: TBitBtn;
          bbt_close: TBitBtn;
          Label7: TLabel;
          ed_NAME: TEdit;
          ed_ID: TEdit;
          BitBtn1: TBitBtn;
          AdvExcel1: TAdvExcel;
          Memo2: TMemo;
          cb_deptcd: TColumnComboBox;
          StaticText1: TStaticText;
          CDSet1BB_STRING: TStringField;
          SG_Grid: TAdvStringGrid;
          Search_Query: TADOQuery;
          procedure FormClose(Sender: TObject; var Action: TCloseAction);
          procedure bbt_closeClick(Sender: TObject);
          procedure bbt_printClick(Sender: TObject);
          procedure bbt_findClick(Sender: TObject);
          procedure bbt_deleteClick(Sender: TObject);
          procedure bbt_saveClick(Sender: TObject);
          procedure bbt_inputClick(Sender: TObject);
          procedure FormShow(Sender: TObject);
          procedure DTP1Change(Sender: TObject);
          procedure DTP2Change(Sender: TObject);
          procedure CDSet1DTEChange(Sender: TField);
          procedure CDSet1HOLI_STMChange(Sender: TField);
          procedure CDSet1HOLI_ETMChange(Sender: TField);
          procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
          procedure CDSet1NGTChange(Sender: TField);
          procedure CDSet1BeforeClose(DataSet: TDataSet);
          procedure CDSet1AfterEdit(DataSet: TDataSet);
          procedure RG1Click(Sender: TObject);
          procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
               DataCol: Integer; Column: TColumn; State: TGridDrawState);
          procedure FormKeyDown(Sender: TObject; var Key: Word;
               Shift: TShiftState);
          procedure CDSet1BeforePost(DataSet: TDataSet);
          procedure CDSet1BeforeDelete(DataSet: TDataSet);
          procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word;
               Shift: TShiftState);
          procedure BitBtn1Click(Sender: TObject);
          procedure ed_NAMEChange(Sender: TObject);
          procedure cb_deptcdChange(Sender: TObject);
          procedure CDSet1OT_ETMChange(Sender: TField);
          procedure cb_deptcdKeyDown(Sender: TObject; var Key: Word;
               Shift: TShiftState);
          procedure CDSet1CalcFields(DataSet: TDataSet);
          procedure SG_GridClickCell(Sender: TObject; ARow, ACol: Integer);
          procedure SG_GridCellValidate(Sender: TObject; ACol, ARow: Integer;
               var Value: string; var Valid: Boolean);
          procedure SG_GridCanEditCell(Sender: TObject; ARow, ACol: Integer;
               var CanEdit: Boolean);
          procedure SG_GridGetCellColor(Sender: TObject; ARow, ACol: Integer;
               AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
          procedure SG_GridGetAlignment(Sender: TObject; ARow, ACol: Integer;
               var HAlign: TAlignment; var VAlign: TVAlignment);
          procedure SG_GridKeyPress(Sender: TObject; var Key: Char);
          procedure SG_GridSelectCell(Sender: TObject; ACol, ARow: Integer;
               var CanSelect: Boolean);
     private
          { Private declarations }
          gb_CurrDate, iResult: string;
          rc: integer;
          DS_Insert, DS_Edit: Boolean;
          SelectCol, SelectRow: Integer;
          procedure CDDataSet_CDSetnm_Open_Procedure(ID: string);
          procedure CDDataSet_CDSet1_Open_Procedure(m_ID, m_DEPTCD, m_DTE1, m_DTE2: string);
          procedure CDDataSet_GA8890R_CDSet1_Open_Procedure(ID, DEPTCD, DTE1, DTE2: string);
          procedure CDDataSet_CDSet2_Open_Procedure(m_ID, m_DTE: string);
          procedure SG_Grid_Clear_String;
          procedure Set_SG_Grid_Data;
          procedure SG_Grid_InsertDataBase_Table;
          procedure Search_ID_Data(ID: string);
          function Search_Input_Data(ID, DTE: string): Integer;
     public
          { Public declarations }
     end;

var
     GA5401S: TGA5401S;

implementation

uses
     GA1000T,
     GA1001T,
     GA8890B,
     GADMCOT,
     PCLASS1,
     PCLASS2,
     mUtils;
{$R *.DFM}


procedure TGA5401S.FormShow(Sender: TObject);
var
     GAINI: TIniFile;
     sString, sString1: string;
begin
     //st_DeptCd := TStringList.Create;

     //----------------------------------------------------------------------------+
     //	RPC Name	: gaa_sel_deptbranch1				      |
     //	Description	: 소속부서의 하위부서를 조회한다.		      |
     //	Relational Table: CCDEPART					      |
     //----------------------------------------------------------------------------+
     with CDSet3 do
     begin
          Sql.Clear;
          Sql.Add('  SELECT DEPT_CD, DEPT_NM FROM  CCDEPART  ');
          //Sql.Add('  where DEPT_LEVEL IN (1,2) ');
          if Trim(s_UserDept) <> '' then
               Sql.Add('  WHERE SUP_DEPT_CD = ' + '''' + s_UserDept + ''' OR DEPT_CD = ' + '''' + s_UserDept + ''' ');
          Sql.Add('  ORDER BY DEPT_NM ');
          //Memo1.Text := Sql.Text;
          Open;

          cb_deptcd.ComboItems.Clear;
          First;
          while not Eof do
          begin
               with cb_deptcd.ComboItems.Add do
               begin
                    Strings.Add(FieldByName('DEPT_NM').AsString);
                    Strings.Add(FieldByName('DEPT_CD').AsString);
               end;
               Next;
          end;
     end;

     cb_deptcd.ItemIndex := cb_deptcd.ComboItems.IndexInColumnOf(1, s_UserDept);

     GADMCOS.CDSet_Sysdate.Active := False;
     GADMCOS.CDSet_Sysdate.Active := True;

     gb_CurrDate := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
     DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
     DTP2.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);

     //클라이언트 데이터셋을 활성화한다.
     try
          GAINI := TIniFile.Create('..\cfg\GA.INI');

          if GAINI.SectionExists('GA5400') then
          begin
               sString := GAINI.ReadString('GA5400', '업무내역', '');

               while Pos('★', sString) > 0 do
               begin
                    sString1 := Copy(sString, 1, Pos('★', sString) - 1);
                    sString := Copy(sString, Pos('★', sString) + 2, Length(sString));
                    Memo1.Lines.Add(sString1);
               end;

               Edit1.Text := GaIni.ReadString('GA5400', '근무장소', '');
               Edit2.Text := GaIni.ReadString('GA5400', '전화번호', '');
          end;
          SG_Grid_Clear_String;

     finally
          GAINI.Free;
     end;
end;

procedure TGA5401S.CDDataSet_CDSetnm_Open_Procedure(ID: string);
var
     sString: string;
begin
     try
          Screen.Cursor := crHourGlass;

          with CDSetnm do
          begin
               Close;
               Sql.Clear;
               sString := ' SELECT * FROM GAINSAMT '
                    + ' WHERE ID = ''' + ID + ''' ';

               Sql.Text := sString;
               Open;
          end;

     finally
          Screen.Cursor := crDefault;
     end;
end;


//#+------------------------------------------------------------------------------+
//#|	RPC Name	: gaa_sel_GASPWRKT5401:					|
//#|	Description	: 월 48 시간 체크					|
//#|	AUTHOR		: 야정호					        |
//#|	Relational Table: GASPWRKT						|
//#+------------------------------------------------------------------------------+

procedure TGA5401S.CDDataSet_CDSet2_Open_Procedure(m_ID, m_DTE: string);
var
     sString: string;
begin
     try
          Screen.Cursor := crHourGlass;

          with CDSet2 do
          begin
               Close;
               Sql.Clear;
               sString := ' SELECT SUM(OT)	 OT  FROM GASPWRKT  '
                    + ' WHERE ID = ''' + m_ID + ''' '
                    + ' AND SUBSTRING(GASPWRKT.DTE,1,6) = ''' + Trim(m_DTE) + ''' ';

               Sql.Text := sString;
               Open;
          end;

     finally
          Screen.Cursor := crDefault;
     end;
end;

//#+------------------------------------------------------------------------------+
//#|	RPC Name	: gaa_sel_GASPWRKT5400:					|
//#|	Description	: 특근사항테이블을 조회한다.				|
//#|	Relational Table: GASPWRKT, GAINSAMT					|
//#+------------------------------------------------------------------------------+

procedure TGA5401S.CDDataSet_CDSet1_Open_Procedure(m_ID, m_DEPTCD, m_DTE1, m_DTE2: string);
var
     sString: string;
begin
     try
          Screen.Cursor := crSqlWait;

          with CDSet1 do
          begin
               Sql.Clear;
               sString := ' SELECT  A.*, B.NM NM '
                    + ' FROM GASPWRKT A, GAINSAMT B, GBSALBCT C '
                    + ' WHERE A.ID = B.ID '
                    + '   AND A.ID = C.ID '
                    + '   AND C.JOBTYPE1_CD = ''1'' ';

               if Trim(m_ID) <> '' then
                    sString := sString + ' AND A.ID = ''' + Trim(m_ID) + ''' ';

               if Trim(m_DEPTCD) <> '' then
                    sString := sString + ' AND A.DEPT_CD = ''' + Trim(m_DEPTCD) + ''' ';

               if Trim(m_DTE1) <> '' then
               begin
                    sString := sString + ' AND (A.DTE >= ''' + Trim(m_DTE1) + ''' AND A.DTE <= ''' + Trim(m_DTE2) + ''' )';
                    //sString := sString + ' AND A.DTE BETWEEN ''' + Trim(m_DTE1) + ''' AND ''' + Trim(m_DTE2) + ''' ';
               end;
               case RG1.ItemIndex of
                    1: // 미확인
                         begin
                              sString := sString + ' AND APPR_YN <> ''Y''';
                         end;
                    2: // 확인
                         begin
                              sString := sString + 'AND APPR_YN = ''Y''';
                         end;
               end;

               sString := sString + ' AND ( A.IN_FLAG IS NULL OR IN_FLAG != ''Y'' ) ';
               sString := sString + ' ORDER BY A.DTE, A.DEPT_CD,A.ID';

               Sql.Text := sString;
               Memo2.Text := Sql.Text;
               Open;
          end;

     finally
          Screen.Cursor := crDefault;
     end;
end;


procedure TGA5401S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     GA5401S := nil;
     Action := caFree;
end;

procedure TGA5401S.bbt_closeClick(Sender: TObject);
begin
     Close;
end;

procedure TGA5401S.bbt_printClick(Sender: TObject);
var
     i: Integer;
begin
     if (CDSet1.Active = False) or (CDSet1.IsEmpty) then
     begin
          ShowMessage('데이터가 존재하지 않습니다.' + #13
               + '데이터를 조회하신후 인쇄버튼을 누르세요!');
          Exit;
     end;

     if CDSet1.State in [dsEdit, dsInsert] then
     begin
          ShowMessage('변경사항이 있습니다 !+'#13 + '먼저, 저장을 하십시요...');
          Exit;
     end;

     try
          Screen.Cursor := crHourGlass; //모래시계시작

          GA8890R := TGA8890R.create(Application);
          GA8890R.QuickRep1.PreviewInitialState := wsMaximized;

          for i := st_Approval.Count - 1 downto 0 do
          begin
               if i = st_Approval.Count - 1 then
                    GA8890R.QRlbl_5.Caption := st_Approval[i]
               else if i = st_Approval.Count - 2 then
                    GA8890R.QRlbl_4.Caption := st_Approval[i]
               else if i = st_Approval.Count - 3 then
                    GA8890R.QRlbl_3.Caption := st_Approval[i]
               else if i = st_Approval.Count - 4 then
                    GA8890R.QRlbl_2.Caption := st_Approval[i]
               else if i = st_Approval.Count - 5 then
                    GA8890R.QRlbl_1.Caption := st_Approval[i];
          end;

          if st_Approval.Count <> 5 then
          begin
               if st_Approval.Count = 4 then
               begin
                    GA8890R.QRShp_1.Width := 0;
                    GA8890R.QRlbl_1.Caption := '';
                    GA8890R.QRlbl_1.Width := 0;
                    GA8890R.QRLbl_6.Left := GA8890R.QRLbl_6.Left + 60;
                    GA8890R.QRShp_6.Left := GA8890R.QRShp_6.Left + 60;
                    GA8890R.QRShp_7.Left := GA8890R.QRShp_7.Left + 60;
                    GA8890R.QRShp_7.Width := GA8890R.QRShp_7.Width - 60;
               end
               else if st_Approval.Count = 3 then
               begin
                    GA8890R.QRShp_1.Width := 0;
                    GA8890R.QRlbl_1.Caption := '';
                    GA8890R.QRlbl_1.Width := 0;
                    GA8890R.QRShp_2.Width := 0;
                    GA8890R.QRlbl_2.Caption := '';
                    GA8890R.QRlbl_2.Width := 0;

                    GA8890R.QRLbl_6.Left := GA8890R.QRLbl_6.Left + 120;
                    GA8890R.QRShp_6.Left := GA8890R.QRShp_6.Left + 120;
                    GA8890R.QRShp_7.Left := GA8890R.QRShp_7.Left + 120;
                    GA8890R.QRShp_7.Width := GA8890R.QRShp_7.Width - 120;
               end
               else if st_Approval.Count = 2 then
               begin
                    GA8890R.QRShp_1.Width := 0;
                    GA8890R.QRlbl_1.Caption := '';
                    GA8890R.QRlbl_1.Width := 0;
                    GA8890R.QRShp_2.Width := 0;
                    GA8890R.QRlbl_2.Caption := '';
                    GA8890R.QRlbl_2.Width := 0;
                    GA8890R.QRShp_3.Width := 0;
                    GA8890R.QRlbl_3.Caption := '';
                    GA8890R.QRlbl_3.Width := 0;

                    GA8890R.QRLbl_6.Left := GA8890R.QRLbl_6.Left + 180;
                    GA8890R.QRShp_6.Left := GA8890R.QRShp_6.Left + 180;
                    GA8890R.QRShp_7.Left := GA8890R.QRShp_7.Left + 180;
                    GA8890R.QRShp_7.Width := GA8890R.QRShp_7.Width - 180;
               end;
          end;

          CDSet1.First;
          GA8890R.QRlbl_dept.Caption := cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 0];

          for i := 0 to Memo1.Lines.Count - 1 do
               GA8890R.QRMemo1.Lines.Add(Memo1.Lines[i]);

          GA8890R.QRLabel4.Caption := Edit1.Text;
          GA8890R.QRLabel5.Caption := Edit2.Text;

          if (Sender as TBitBtn).Tag = 1 then
          begin
               Screen.Cursor := crDefault; //모래시계끝
               GA8890R.QuickRep1.Preview;
               GA8890R.Close;
          end
          else if (Sender as TBitBtn).Tag = 2 then
          begin
               GA8890R.QuickRep1.Print;
               GA8890R.Close;
          end;

     finally
          Screen.Cursor := crDefault;
     end;
end;

procedure TGA5401S.bbt_findClick(Sender: TObject);
begin
     with CDSet1 do
     begin
          if (State in [dsEdit, dsInsert]) then
               case MessageDlg('변경된 내용이 있습니다. 저장하시겠습니까?', mtConfirmation,
                    [mbYes, mbNo], 0) of
                    mrYes:
                         begin
                              CDSet1.Post;

                              if iResult = 'OK' then ShowMessage('저장 되었습니다 !');
                         end;
               end;
     end;

     try
          pl_Wait2.Visible := True;
          Application.ProcessMessages;

          SG_Grid_Clear_String;

          Screen.Cursor := crSqlWait;

          CDDataSet_CDSet1_Open_Procedure('',
               cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1],
               DateToStr2(DTP1.Date),
               DateToStr2(DTP2.Date));
          //결재구분별조회
          CDSet1.Filter := '';
          case RG1.ItemIndex of
               0: // 전체
                    begin
                         CDSet1.Filtered := False;
                    end;
               1: // 미확인
                    begin
                         CDSet1.Filter := 'APPR_YN <> ''Y''';
                         CDSet1.Filtered := True;
                    end;
               2: // 확인
                    begin
                         CDSet1.Filter := 'APPR_YN = ''Y''';
                         CDSet1.Filtered := True;
                    end;
          end;

          if Sender = bbt_find then
          begin
               if CDSet1.IsEmpty then
               begin
                    pl_Wait2.Visible := False;
                    ShowMessage('자료가 없습니다 !');
                    SG_Grid.SelectRange(1, 1, 1, 1);
                    Exit;
               end;
          end;
          Set_SG_Grid_Data;

          SG_Grid.SelectRange(1, 1, 1, 1);
          SG_Grid.SetFocus;

     finally
          pl_Wait2.Visible := False;
          Screen.Cursor := crDefault;
     end;
end;

procedure TGA5401S.bbt_deleteClick(Sender: TObject);
var
     nResult: Integer;
begin
     if SelectRow <= 0 then exit;
     if Trim(SG_Grid.Cells[12, SelectRow]) = 'Y' then
     begin
          ShowMessage('확인된 초과근무는 삭제가 않됩니다 !');
          Exit;
     end;

     if MessageDlg('삭제하시겠습니까 ?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
          Exit;

     nResult := FGASPWRKT_D1(Trim(SG_Grid.Cells[1, SelectRow]), Trim(SG_Grid.Cells[3, SelectRow]));
     if nResult > 0 then
     begin
          SG_Grid.RemoveSelectedRows;
          ShowMessage('삭제되었습니다 !');
     end;
     if SG_Grid.RowCount = 1 then SG_Grid.RowCount := 2;
     SG_Grid_Clear_String;
     bbt_findClick(nil);
end;

procedure TGA5401S.bbt_saveClick(Sender: TObject);
begin
     try
          Screen.Cursor := crHourGlass;

          SG_Grid_InsertDataBase_Table;
          bbt_findClick(nil);
     finally
          Screen.Cursor := crDefault;
     end;
end;

procedure TGA5401S.bbt_inputClick(Sender: TObject);
var
     nRow: Integer;
begin
     if Trim(ed_NAME.Text) = '' then
     begin
          ShowMessage('성명을 입력한 후 Enter 키를 누르십시오. !');
          ed_NAME.SetFocus;
          Exit;
     end;

     try
          Screen.Cursor := crHourGlass;

          if Trim(ed_ID.Text) = '' then exit;

          for nRow := 1 to SG_Grid.RowCount - 1 do
          begin
               if Trim(SG_Grid.Cells[0, nRow]) = 'V' then
               begin
                    ShowMessage('현재 저장되지 않은 정보가 있습니다.');
                    Exit;
               end;
          end;

          CDDataSet_CDSetnm_Open_Procedure(Trim(ed_ID.Text));

          if CDSetnm.IsEmpty then
          begin
               ShowMessage('인사정보에 등록되지 않은 사번입니다 !');
               ed_ID.SetFocus;
               Exit;
          end;

          //    if CDSetnm.FieldByName('DEPT_CD').AsString <>  s_UserDept then
          //    begin
          //      if MessageDlg('소속부서가 틀립니다 !'+#13+'계속 입력하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
          //      begin
          //        DBGrid1.SelectedIndex := 0;
          //        DBGrid1.SetFocus;
          //        Exit;
          //      end;
              //end;

          if Length(Trim(CDSetnm.FieldByName('RET_DTE').AsString)) > 0 then
          begin
               ShowMessage('퇴직처리된 사원입니다 !');
               Exit;
          end;
          if Search_Input_Data(Trim(Ed_ID.Text), gb_CurrDate) > 0 then
          begin
               ShowMessage('이미 입력된 사항입니다 !');
               ed_NAME.Clear;
               ed_NAME.SetFocus;
               exit;
          end;

          //bbt_findClick(NIL);
          if Trim(SG_Grid.Cells[1, 1]) = '' then SG_Grid.RowCount := 1; //CDSet1.RecordCount;
          SG_Grid.AddRow;
          SG_Grid.Cells[1, SG_Grid.RowCount - 1] := CDSetnm.FieldByName('ID').Value;
          SG_Grid.Cells[2, SG_Grid.RowCount - 1] := CDSetnm.FieldByName('NM').Value;
          SG_Grid.Cells[3, SG_Grid.RowCount - 1] := gb_CurrDate;
          SG_Grid.Cells[0, SG_Grid.RowCount - 1] := 'V';
     finally
          Screen.Cursor := crDefault;
     end;

     SG_Grid.SelectRange(4, 4, SG_Grid.RowCount - 1, SG_Grid.RowCount - 1);
     SG_Grid.SetFocus;
end;

procedure TGA5401S.DTP1Change(Sender: TObject);
begin
     if CDSet1.Active then
          CDSet1.Active := False;

     if DTP1.Date > DTP2.Date then
     begin
          DTP2.Date := DTP1.Date;
     end;
end;

procedure TGA5401S.DTP2Change(Sender: TObject);
begin
     if CDSet1.Active then
          CDSet1.Active := False;

     if DTP1.Date > DTP2.Date then
     begin
          DTP1.Date := DTP2.Date;
     end;
end;

procedure TGA5401S.CDSet1DTEChange(Sender: TField);
var
     dDate, dSDate, dEDate: TDate;
begin
     if Length(CDSet1.FieldByName('DTE').AsString) >= 6 then
     begin
          CDDataSet_CDSet2_Open_Procedure(CDSet1.FieldByName('ID').Value,
               Copy(CDSet1.FieldByName('DTE').Value, 1, 6));
     end;

     if Length(CDSet1.FieldByName('DTE').AsString) = 8 then
     begin
          try
               dDate := StrToDate(InsertBar(CDSet1.FieldByName('DTE').AsString));

               {if (dDate < DTP1.Date) or (dDate > DTP2.Date) then
               begin
                    ShowMessage('조회조건의 특근일자범위를 벗어났습니다 !');
                    CDSet1.FieldByName('DTE').AsString := DateToStr2(DTP1.Date);
                    Exit;
               end;
               }
          except
               ShowMessage('올바른 날짜형식이 아닙니다 !');
               CDSet1.FieldByName('DTE').AsString := '';
               Exit;
          end;
     end;
end;

procedure TGA5401S.CDSet1HOLI_STMChange(Sender: TField);
var
     tSTime, tETime: TTime;
begin
     if (Length(Trim(CDSet1.FieldByName('HOLI_STM').AsString)) = 0) or
          (Length(Trim(CDSet1.FieldByName('HOLI_ETM').AsString)) = 0) then
     begin
          CDSet1.FieldByName('HOLI').AsString := '';
          Exit;
     end
     else
          CDSet1.FieldByName('HOLI').AsString := '1';

     if (Length(Trim(CDSet1.FieldByName('HOLI_STM').AsString)) = 4) and
          (Length(Trim(CDSet1.FieldByName('HOLI_ETM').AsString)) = 4) then
     begin
          tSTime := StrToTime(Copy(CDSet1.FieldByName('HOLI_STM').AsString, 1, 2) + ':' +
               Copy(CDSet1.FieldByName('HOLI_STM').AsString, 3, 2));
          tETime := StrToTime(Copy(CDSet1.FieldByName('HOLI_ETM').AsString, 1, 2) + ':' +
               Copy(CDSet1.FieldByName('HOLI_ETM').AsString, 3, 2));
          if tSTime + StrToTime('08:00') > tETime then
          begin
               tETime := tSTime + StrToTime('08:00');
               CDSet1.FieldByName('HOLI_ETM').AsString := FormatDateTime('hhmm', tETime);
          end;
     end;
end;

procedure TGA5401S.CDSet1HOLI_ETMChange(Sender: TField);
var
     tSTime, tETime: TTime;
begin
     if (Length(Trim(CDSet1.FieldByName('HOLI_STM').AsString)) = 0) or
          (Length(Trim(CDSet1.FieldByName('HOLI_ETM').AsString)) = 0) then
     begin
          CDSet1.FieldByName('HOLI').AsString := '';
          Exit;
     end
     else
          CDSet1.FieldByName('HOLI').AsString := '1';

     if (Length(Trim(CDSet1.FieldByName('HOLI_STM').AsString)) = 4) and
          (Length(Trim(CDSet1.FieldByName('HOLI_ETM').AsString)) = 4) then
     begin
          tETime := StrToTime(Copy(CDSet1.FieldByName('HOLI_ETM').AsString, 1, 2) + ':' +
               Copy(CDSet1.FieldByName('HOLI_ETM').AsString, 3, 2));
          tSTime := StrToTime(Copy(CDSet1.FieldByName('HOLI_STM').AsString, 1, 2) + ':' +
               Copy(CDSet1.FieldByName('HOLI_STM').AsString, 3, 2));
          if tETime - StrToTime('08:00') < tSTime then
          begin
               tSTime := tETime - StrToTime('08:00');
               CDSet1.FieldByName('HOLI_STM').AsString := FormatDateTime('hhmm', tSTime);
          end;
     end;
end;

procedure TGA5401S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
     with CDSet1 do
          if (State in [dsEdit, dsInsert]) then
               case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                    [mbYes, mbNo, mbCancel], 0) of
                    mrYes: bbt_saveClick(Sender);
                    mrCancel: CanClose := False;
               end;
end;

procedure TGA5401S.CDSet1NGTChange(Sender: TField);
begin
     if CDSet1NGT.Value = 0 then
     begin
          CDSet1NGT_STM.Value := '';
          CDSet1NGT_ETM.Value := '';
     end
     else
     begin
          CDSet1NGT_STM.Value := '2200';
          CDSet1NGT_ETM.Value := '0700';
     end;
end;

procedure TGA5401S.CDSet1BeforeClose(DataSet: TDataSet);
begin
     with CDSet1 do
          if (State in [dsEdit, dsInsert]) then
               case MessageDlg('변경된 내용이 있습니다. 저장하시겠습니까?', mtConfirmation,
                    [mbYes, mbNo], 0) of
                    mrYes:
                         begin
                              with CDSet1 do
                              begin
                                   Post;
                              end;
                              if iResult = 'OK' then
                                   ShowMessage('저장 되었습니다 !');
                         end;
               end;
end;

procedure TGA5401S.CDSet1AfterEdit(DataSet: TDataSet);
begin
     DS_Edit := True;
     DataSet.FieldByName('EDIT_ID').AsString := s_UserID;
end;

procedure TGA5401S.RG1Click(Sender: TObject);
begin
     if CDSet1.Active then CDSet1.Active := False;
end;

procedure TGA5401S.DBGrid1DrawColumnCell(Sender: TObject;
     const Rect: TRect; DataCol: Integer; Column: TColumn;
     State: TGridDrawState);
begin
     if (Sender as TDBGrid).DataSource.DataSet.FieldByName('APPR_YN').AsString = 'Y' then
     begin
          if (DataCol = 1) or (DataCol = 0) then
          begin
               with (Sender as TDBGrid).Canvas do
               begin
                    Brush.Color := $0080FF00;
                    FillRect(Rect);
                    TextOut(Rect.Left, Rect.Top, Column.Field.Text);
                    //if (Column.Field.Tag = 1) and (Length(Column.Field.Text) > 0) then
                    //     TextOut(Rect.Left,Rect.Top,InsertBar(Column.Field.Text))
               end;
          end;
     end;
end;

procedure TGA5401S.FormKeyDown(Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo2.Visible = True then Memo2.Visible := False
          else Memo2.Visible := True;
     end;
end;

procedure TGA5401S.CDSet1BeforePost(DataSet: TDataSet);
begin
     try
          Screen.Cursor := crHourGlass;

          GADMCOS.CDSet_Sysdate.Active := True;
          CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
          CDSet1.FieldByName('EDIT_ID').Value := s_UserId;

          GADMCOS.CDSet_Sysdate.Active := False;
          case CDSet1.FieldByName('N_BB').AsInteger of
               1:
                    begin
                         CDSet1.FieldByName('OT').AsInteger := CDSet1.FieldByName('N_CC').AsInteger;
                    end;
               2:
                    begin
                         CDSet1.FieldByName('HOLI').AsInteger := CDSet1.FieldByName('N_CC').AsInteger;
                    end;
               3:
                    begin
                         CDSet1.FieldByName('NGT').AsInteger := CDSet1.FieldByName('N_CC').AsInteger;
                    end;
               4:
                    begin
                         CDSet1.FieldByName('NNGT').AsInteger := CDSet1.FieldByName('N_CC').AsInteger;
                    end;
               5:
                    begin
                         CDSet1.FieldByName('TVAC').AsInteger := CDSet1.FieldByName('N_CC').AsInteger;
                    end;
               6:
                    begin
                         CDSet1.FieldByName('N_CARRYOVER').AsInteger := CDSet1.FieldByName('N_CC').AsInteger;
                    end;
          end;
          CDSet1.Post;
          if DS_Insert = True then
               iResult := FAllTableFieldInsertQuery_I(CDSet1, 'GASPWRKT')
          else if DS_Edit = True then
               iResult := FAllTableFieldUpdateQuery_I(CDSet1, 'GASPWRKT');

          if iResult <> 'OK' then CDSet1.Cancel;

     finally
          Screen.Cursor := crDefault;
          DS_Insert := False;
          DS_Edit := False;
     end;
end;

procedure TGA5401S.CDSet1BeforeDelete(DataSet: TDataSet);
begin
     try
          Screen.Cursor := crHourGlass;

          iResult := FAllTableFieldDeleteQuery_I(CDSet1, 'GASPWRKT');
          if iResult <> 'OK' then CDSet1.Cancel;

     finally
          Screen.Cursor := crDefault;
     end;
end;

procedure TGA5401S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
     Shift: TShiftState);
var
     sString: string;
begin
     if (Key = VK_Return) then
     begin
          if (Length(Trim(ed_NAME.Text)) = 0) then
          begin
               ShowMessage('성명을 입력후 Enter키를 누르십시오.!');
               ed_NAME.SetFocus;
               exit;
          end;

          try
               Screen.Cursor := crHourGlass;

               GA1001S := TGA1001S.Create(Application);
               GA1001S.CDSetnm.Close;
               GA1001S.CDSetnm.SQL.Clear;

               sString := ' SELECT  ID ,'
                    + '    NM,	' //*성명*/
               + '    SSN,	' //*주민등록번호*/
               + '    JOBTYPE_CD,' //*현재직종코드*/
               + '    POSRK_CD,	' //*현재직급코드*/
               + '    DEPT_CD,   '
                    + '    RET_DTE    '
                    + ' FROM GAINSAMT '
                    + ' WHERE (NM = ''' + Trim(ed_NAME.Text) + ''' '
                    + '    OR  ID = ''' + Trim(ed_NAME.Text) + ''') ';
               if Trim(cb_deptcd.text) <> '' then
                    sString := sString + ' AND DEPT_CD = ''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) + ''' ';

               GA1001S.CDSetnm.SQL.Text := sString;
               memo2.Text := '';
               Memo2.Text := sString;
               GA1001S.CDSetnm.Open;

               if GA1001S.CDSetnm.IsEmpty then
               begin
                    ShowMessage('동일명이 없습니다 !');
                    GA1001S.Destroy;
                    Exit;
               end;

               //동명이인이 없을경우 조회한다
               if (GA1001S.CDSetnm.RecordCount = 1) then
               begin
                    ed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
                    ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
                    GA1001S.Destroy;
               end
               else
               begin
                    //동명이인이 있을 경우 화면을 띄운다
                    if GA1001S.ShowModal = mrOk then
                    begin
                         ed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
                         ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
                         GA1001S.Destroy;
                    end;
               end;
               //bbt_findClick(NIL);
               bbt_inputClick(nil);
          finally
               Screen.Cursor := crDefault;
          end;
     end;
end;

procedure TGA5401S.BitBtn1Click(Sender: TObject);
var
     i: LongInt;
     iRow, iCol: integer;
     Cnt: Integer;
begin
     if CDSet1.IsEmpty then
          exit;

     AdvExcel1.Connect;
     if not AdvExcel1.Connected then
     begin
          MessageDlg('Excel을 찾을수 없습니다.', mtError, [mbOk], 0);
          Exit;
     end;

     try
          Screen.Cursor := crHourGlass;
          pl_Wait2.Visible := True;
          Label17.Caption := '자료변환 중 입니다 !';
          Application.ProcessMessages;

          AdvExcel1.StartTable;

          with CDSet1 do
          begin
               First;
               DisableControls;
               iRow := 1;
               Cnt := 1;

               for iCol := 0 to FieldCount - 1 do
               begin //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
                    if (Fields[iCol].tag = 1) or (Fields[iCol].tag = 2) then
                    begin
                         // Title
                         AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].DisplayName);
                         Inc(Cnt);
                    end;
               end;
               iRow := 2;

               First;
               while not EOF do
               begin
                    Cnt := 1;
                    for iCol := 0 to FieldCount - 1 do
                    begin
                         if (Fields[iCol].tag <> 1) and (Fields[iCol].tag <> 2) then
                         begin
                              Continue;
                         end;

                         if (Pos('DTE', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                              AdvExcel1.PutStrAt(iRow, Cnt, InsertBar(Fields[iCol].AsString))
                         else if (Pos('SSN', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                              AdvExcel1.PutStrAt(iRow, Cnt, Copy(Fields[iCol].AsString, 1, 6) + '-' + Copy(Fields[iCol].AsString, 7, 7))
                         else
                              AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].AsString);

                         Inc(Cnt);
                    end;
                    Next;
                    iRow := iRow + 1; //다음 row로 이동
               end;
          end;

     finally
          pl_Wait2.Visible := False;
          CDSet1.EnableControls;
          AdvExcel1.EndTable;
          AdvExcel1.Disconnect;
          Screen.Cursor := crDefault;
     end;
end;


procedure TGA5401S.ed_NAMEChange(Sender: TObject);
begin
     if Length(Trim(ed_NAME.Text)) = 0 then
          ed_ID.Clear;
end;

procedure TGA5401S.cb_deptcdChange(Sender: TObject);
begin
     if CDSet1.Active then CDSet1.Active := False;
end;

procedure TGA5401S.CDSet1OT_ETMChange(Sender: TField);
begin
     if StrToInt(CDSet1OT_STM.Value) < StrToInt(CDSet1OT_ETM.Value) then
     begin
          CDSet1.FieldByName('N_CC').AsFloat := StrToInt(Copy(CDSet1OT_ETM.Value, 1, 2)) - StrToInt(Copy(CDSet1OT_STM.Value, 1, 2));
     end;
end;

procedure TGA5401S.cb_deptcdKeyDown(Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     if Key = vk_delete then
          cb_deptcd.ItemIndex := -1;
end;

procedure TGA5401S.CDSet1CalcFields(DataSet: TDataSet);
begin
     case CDSet1.FieldByName('N_BB').AsInteger of
          1: CDSet1.FieldByName('BB_STRING').AsString := '시 간 외 근 무';
          2: CDSet1.FieldByName('BB_STRING').AsString := '휴 일 근 무';
          3: CDSet1.FieldByName('BB_STRING').AsString := '야 간 근 무';
          4: CDSet1.FieldByName('BB_STRING').AsString := '통 상 야 근';
          5: CDSet1.FieldByName('BB_STRING').AsString := '명 절 근 무';
          6: CDSet1.FieldByName('BB_STRING').AsString := '야간가산일(간호부)';
     else
          CDSet1.FieldByName('BB_STRING').AsString := '';
     end;
end;

procedure TGA5401S.Set_SG_Grid_Data;
var
     nRow, nCol: Integer;
begin
     nRow := 1;
     with SG_Grid do
     begin
          with CDSet1 do
          begin
               First;
               while not Eof do
               begin
                    Cells[0, nRow] := '';
                    Cells[1, nRow] := FieldByName('ID').AsString;
                    Cells[2, nRow] := FieldByName('NM').AsString;
                    Cells[3, nRow] := FieldByName('DTE').AsString;
                    Cells[4, nRow] := FieldByName('N_BB').AsString;
                    if Trim(FieldByName('OT_STM').AsString) <> '' then
                         Cells[5, nRow] := FormatFloat('##:##', StrToFloat(FieldByName('OT_STM').AsString));
                    if Trim(FieldByName('OT_ETM').AsString) <> '' then
                         Cells[6, nRow] := FormatFloat('##:##', StrToFloat(FieldByName('OT_ETM').AsString));
                    Cells[7, nRow] := IntToStr(FieldByName('N_CC').AsInteger);
                    Cells[8, nRow] := FieldByName('OT_NM').AsString;
                    Cells[9, nRow] := FieldByName('OT_AMT').AsString;
                    Cells[10, nRow] := FieldByName('OT_WORKAT').AsString;
                    Cells[11, nRow] := FieldByName('REM').AsString;
                    Cells[12, nRow] := FieldByName('APPR_YN').AsString;
                    Inc(nRow);
                    RowCount := nRow;
                    Next;
               end;
               if RecordCount <= 0 then
               begin
                    SG_Grid.FixedRows := 1;
                    SG_Grid.RowCount := 5;
               end;
          end;
     end;
     for nCol := 1 to SG_Grid.ColCount - 1 do
     begin
          AutoSizeGridColumnSync(SG_Grid, nCol);
     end;
     SG_Grid.ColWidths[12] := 0;
end;



procedure TGA5401S.SG_Grid_Clear_String;
var
     nCol, nRow: Integer;
begin
     SG_Grid.Clear;
     with SG_Grid do
     begin
          SG_Grid.Cells[1, 0] := '개인번호';
          SG_Grid.Cells[2, 0] := '성    명';
          SG_Grid.Cells[3, 0] := '특근일자';
          SG_Grid.Cells[4, 0] := '근태구분';
          SG_Grid.Cells[5, 0] := '근무시간(FROM~)';
          SG_Grid.Cells[6, 0] := '근무시간(TO)';
          SG_Grid.Cells[7, 0] := '총근무시간';
          SG_Grid.Cells[8, 0] := '시간외업무명';
          SG_Grid.Cells[9, 0] := '시간외업무량';
          SG_Grid.Cells[10, 0] := '근무장소';
          SG_Grid.Cells[11, 0] := '전화번호';
          SG_Grid.Cells[12, 0] := '확인여부';
     end;
     for nCol := 1 to SG_Grid.ColCount - 1 do
     begin
          AutoSizeGridColumnSync(SG_Grid, nCol);
     end;
     SG_Grid.ColWidths[12] := 0;
end;

procedure TGA5401S.SG_GridClickCell(Sender: TObject; ARow, ACol: Integer);
begin
     SelectCol := ACol;
     SelectRow := ARow;
     if ACol = 0 then
     begin
          if Trim(SG_Grid.Cells[0, ARow]) <> 'V' then SG_Grid.Cells[0, ARow] := 'V'
          else SG_Grid.Cells[0, ARow] := '';
     end;
end;

procedure TGA5401S.SG_GridCellValidate(Sender: TObject; ACol,
     ARow: Integer; var Value: string; var Valid: Boolean);
var
     nValue: Integer;
     FValue, LValue: Integer;
     sString: string;
begin
     if Trim(SG_Grid.Cells[12, ARow]) = 'Y' then
     begin
          ShowMessage('결재확인된 자료입니다.');
          exit;
     end;
     if ACol > 0 then
     begin
          if Valid then
          begin
               SG_Grid.Cells[0, Arow] := 'V';
          end;
     end;
     if ACol = 6 then
     begin
          if Copy(SG_Grid.Cells[5, ARow], 2, 1) <> ':' then
               FValue := StrToInt(Copy(SG_Grid.Cells[5, ARow], 1, 2))
          else
               FValue := StrToInt(Copy(SG_Grid.Cells[5, ARow], 1, 1));

          LValue := StrToInt(Copy(Value, 1, 2));

          if FValue < LValue then
          begin
               nValue := LValue - FValue;

               if ((Trim(SG_Grid.Cells[4, ARow]) = '2') and (nValue < 8)) then // 휴일이고 8시간이 못되는경우
               begin
                    ShowMessage('근무시간을 확인하시기 바랍니다.' + #13#13 + '휴일기본시간은 8시간입니다.');
                    exit;
               end
               else if ((Trim(SG_Grid.Cells[4, ARow]) = '2') and (nValue >= 8)) then // 휴일이고 8시간이 못되는경우
               begin
                    SG_Grid.Cells[7, ARow] := '1';
               end
               else if ((Trim(SG_Grid.Cells[4, ARow]) = '3') and (nValue < 8)) then // 야간이고 8시간이 못되는경우
               begin
                    ShowMessage('근무시간을 확인하시기 바랍니다.' + #13#13 + '야간 기본시간은 8시간입니다.' + #13#13
                         + '기본시간이 안되는경우 시간외로 처리됩니다.');
                    SG_Grid.Cells[4, ARow] := '1';
                    SG_Grid.Cells[7, ARow] := IntToStr(nValue);
               end
               else if ((Trim(SG_Grid.Cells[4, ARow]) = '3') and (nValue >= 8)) then // 야간이고 8시간이 못되는경우
                    SG_Grid.Cells[7, ARow] := IntToStr(nValue)
               else
                    SG_Grid.Cells[7, ARow] := IntToStr(nValue);
          end;
          SG_Grid.Cells[ACol, ARow] := FormatFloat('##:##', StrToFloat(Value));
          SG_Grid.RepaintCell(ACol, ARow);
     end
     else if ACol = 1 then //개인번호...
     begin
          GA1001S := TGA1001S.Create(Application);
          GA1001S.CDSetnm.Close;
          GA1001S.CDSetnm.SQL.Clear;

          sString := ' SELECT  ID ,'
               + '    NM,	' //*성명*/
          + '    SSN,	' //*주민등록번호*/
          + '    JOBTYPE_CD,' //*현재직종코드*/
          + '    POSRK_CD,	' //*현재직급코드*/
          + '    DEPT_CD,   '
               + '    RET_DTE    '
               + ' FROM GAINSAMT '
               + ' WHERE (NM = ''' + Trim(Value) + ''' '
               + '    OR  ID = ''' + Trim(Value) + ''') ';
          if Trim(cb_deptcd.text) <> '' then
               sString := sString + ' AND DEPT_CD = ''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) + ''' ';

          GA1001S.CDSetnm.SQL.Text := sString;
          memo2.Text := '';
          Memo2.Text := sString;
          GA1001S.CDSetnm.Open;

          if GA1001S.CDSetnm.IsEmpty then
          begin
               ShowMessage('동일명이 없습니다 !');
               GA1001S.Destroy;
               Exit;
          end;

          //동명이인이 없을경우 조회한다
          if (GA1001S.CDSetnm.RecordCount = 1) then
          begin
               SG_Grid.Cells[1, ARow] := GA1001S.CDSetnm.FieldByName('ID').AsString;
               SG_Grid.Cells[2, ARow] := GA1001S.CDSetnm.FieldByName('NM').AsString;
               GA1001S.Destroy;
          end
          else
          begin
               //동명이인이 있을 경우 화면을 띄운다
               if GA1001S.ShowModal = mrOk then
               begin
                    SG_Grid.Cells[1, ARow] := GA1001S.CDSetnm.FieldByName('ID').AsString;
                    SG_Grid.Cells[2, ARow] := GA1001S.CDSetnm.FieldByName('NM').AsString;
                    GA1001S.Destroy;
               end;
          end;
     end
     else if ACol = 3 then //근태일자
     begin
          //if (s_UserId <> '02146') then
          if (s_UserId <> 'D0006') then
          begin
               if Copy(Value, 1, 6) <> Copy(gb_CurrDate, 1, 6) then
               begin
                    ShowMessage('근태일자 입력범위를 초과하였습니다.    ' + #13#13 +
                                '해당월의 일자만 입력하실 수 있습니다.  ' + #13#13 +
                                '입력한 정보가 저장되지 않을수 있습니다.' + #13#13 +
                                '근태일자를 확인하시기 바랍니다.');
                    SG_Grid.SelectRange(3, 3, Arow, ARow);
                    SG_Grid.SetFocus;
                    Exit;
               end;
          end;
     end
     else if ACol = 4 then //근태구분
     begin
          if (StrToInt(Value) > 0) and (StrToInt(Value) <= 6) then
          begin
          end
          else
          begin
               ShowMessage('근태구분을 확인하시기 바랍니다.');
               SG_Grid.SelectRange(4, 4, Arow, ARow);
               SG_Grid.SetFocus;
               Exit;
          end;
     end;
     AutoSizeGridColumnSync(SG_Grid, ACol);
end;

procedure TGA5401S.SG_GridCanEditCell(Sender: TObject; ARow, ACol: Integer;
     var CanEdit: Boolean);
begin
     if ARow > 0 then
     begin
          CanEdit := True;
     end;
end;

procedure TGA5401S.SG_GridGetCellColor(Sender: TObject; ARow,
     ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
     if ACol = 1 then
     begin
          AFont.Name := 'Tahoma';
          AFont.Style := [fsBold];
     end;

     if ACol = 2 then
     begin
          AFont.Name := 'Tahoma';
          AFont.Style := [];
     end
     else if ACol = 0 then
     begin
          AFont.Color := clRed;
     end;

     if ARow > 0 then
     begin
          if ACol > 0 then
          begin
               if Trim(SG_Grid.Cells[12, ARow]) = 'Y' then
               begin
                    ABrush.Color := clMoneyGreen;
                    AFont.Color := clRed;
               end
               else
               begin
                    ABrush.Color := clWhite;
                    AFont.Color := clBlack;
               end;
          end;
     end;
end;

procedure TGA5401S.SG_GridGetAlignment(Sender: TObject; ARow,
     ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
     if ACol >= 0 then HAlign := taCenter;
end;

procedure TGA5401S.SG_GridKeyPress(Sender: TObject; var Key: Char);
begin
     (*
       if Key = #13 then
         SendMessage(SG_Grid.Handle, WM_KEYDOWN, VK_TAB, 0 );
     *)
     if Key = #13 then
     begin
          if ((SelectCol = SG_Grid.ColCount - 1) and
               (SelectRow = SG_Grid.RowCount - 1)) then
          begin
               if Trim(SG_Grid.Cells[1, SelectRow]) <> '' then
               begin
                    SG_Grid.AddRow;
                    SendMessage(SG_Grid.Handle, WM_KEYDOWN, VK_TAB, 0);
               end;
          end;
     end;
end;

procedure TGA5401S.SG_GridSelectCell(Sender: TObject; ACol, ARow: Integer;
     var CanSelect: Boolean);
begin
     SelectCol := ACol;
     SelectRow := ARow;
end;

procedure TGA5401S.SG_Grid_InsertDataBase_Table;
var
     nCheck, nRow, nCol, nCnt: Integer;
     nNOT, nHOLI, nNGT, nNNGT, nTVAC, nN_CARRYOVER: Integer;
begin
     nRow := 0; nCol := 0; nCnt := 0;
     nNOT := 0; nHOLI := 0; nNGT := 0; nNNGT := 0; nTVAC := 0; nN_CARRYOVER := 0;
     for nRow := 1 to SG_Grid.RowCount - 1 do
     begin
          if ((Trim(SG_Grid.Cells[0, nRow]) = 'V') and (Copy(Trim(SG_Grid.Cells[3, nRow]), 1, 6) = Copy(gb_CurrDate, 1, 6))) then
          begin
               if Trim(SG_Grid.Cells[4, nRow]) = '1' then nNOT := StrToInt(Trim(SG_Grid.Cells[7, nRow]))
               else if Trim(SG_Grid.Cells[4, nRow]) = '2' then nHOLI := StrToInt(Trim(SG_Grid.Cells[7, nRow]))
               else if Trim(SG_Grid.Cells[4, nRow]) = '3' then nNGT := StrToInt(Trim(SG_Grid.Cells[7, nRow]))
               else if Trim(SG_Grid.Cells[4, nRow]) = '4' then nNNGT := StrToInt(Trim(SG_Grid.Cells[7, nRow]))
               else if Trim(SG_Grid.Cells[4, nRow]) = '5' then nTVAC := StrToInt(Trim(SG_Grid.Cells[7, nRow]))
               else if Trim(SG_Grid.Cells[4, nRow]) = '6' then nN_CARRYOVER := StrToInt(Trim(SG_Grid.Cells[7, nRow]));

               Search_ID_Data(Trim(SG_Grid.Cells[1, nRow]));
               nCheck := FGASPWRKT_I01( Trim(SG_Grid.Cells[1, nRow]), //ID
                                        Trim(SG_Grid.Cells[3, nRow]), //DTE
                                        IntToStr(nNOT),
                                        IntToStr(nHOLI),
                                        IntToStr(nNGT),
                                        IntToStr(nNNGT),
                                        IntToStr(nTVAC),
                                        Trim(SG_Grid.Cells[8, nRow]), //OT_NM
                                        Trim(SG_Grid.Cells[9, nRow]), //OT_AMT
                                        Trim(SG_Grid.Cells[10, nRow]), //OT_WORKAT
                                        Replace(Trim(SG_Grid.Cells[5, nRow]), ':', ''), //OT_STM
                                        Replace(Trim(SG_Grid.Cells[6, nRow]), ':', ''), //OT_ETM
                                        Trim(SG_Grid.Cells[11, nRow]), //REM
                                        Trim(SG_Grid.Cells[4, nRow]), //N_BB
                                        Trim(SG_Grid.Cells[7, nRow]), //N_CC
                                        IntToStr(nN_CARRYOVER),
                                        Search_Query.FieldByName('JOBTYPE_CD').AsString,
                                        Search_Query.FieldByName('POSRK_CD').AsString,
                                        Search_Query.FieldByName('DEPT_CD').AsString,
                                        Search_Query.FieldByName('COST_UNT_CD').AsString);
               if nCheck < 0 then
               begin
                    nCheck := FGASPWRKT_U01( Trim(SG_Grid.Cells[1, nRow]), //ID
                                             Trim(SG_Grid.Cells[3, nRow]), //DTE
                                             IntToStr(nNOT),
                                             IntToStr(nHOLI),
                                             IntToStr(nNGT),
                                             IntToStr(nNNGT),
                                             IntToStr(nTVAC),
                                             Trim(SG_Grid.Cells[8, nRow]), //OT_NM
                                             Trim(SG_Grid.Cells[9, nRow]), //OT_WORKAT
                                             Trim(SG_Grid.Cells[10, nRow]), //OT_WORKAT
                                             Replace(Trim(SG_Grid.Cells[5, nRow]), ':', ''), //OT_STM
                                             Replace(Trim(SG_Grid.Cells[6, nRow]), ':', ''), //OT_ETM
                                             Trim(SG_Grid.Cells[11, nRow]), //REM
                                             Trim(SG_Grid.Cells[4, nRow]), //N_BB
                                             Trim(SG_Grid.Cells[7, nRow]), //N_CC
                                             IntToStr(nN_CARRYOVER),
                                             Search_Query.FieldByName('JOBTYPE_CD').AsString,
                                             Search_Query.FieldByName('POSRK_CD').AsString,
                                             Search_Query.FieldByName('DEPT_CD').AsString,
                                             Search_Query.FieldByName('COST_UNT_CD').AsString);
               end;
          end;
     end;
end;

procedure TGA5401S.Search_ID_Data(ID: string);
begin
     with Search_Query do
     begin
          Sql.Clear;
          Sql.Add('SELECT JOBTYPE_CD,POSRK_CD,DEPT_CD,COST_UNT_CD FROM GAINSAMT');
          Sql.Add(' WHERE ID = ' + '''' + Trim(ID) + ''' ');
          Open;
     end;
end;

function TGA5401S.Search_Input_Data(ID, DTE: string): Integer;
var
     iResult: Integer;
begin
     iResult := 0;
     with Search_Query do
     begin
          Sql.Clear;
          Sql.Add('SELECT ID,DTE FROM GASPWRKT');
          Sql.Add(' WHERE ID  = ' + '''' + Trim(ID) + ''' ');
          Sql.Add('   AND DTE = ' + '''' + Trim(DTE) + ''' ');
          Open;
          if Trim(Fields[0].AsString) <> '' then iResult := 1;
     end;
     Result := iResult;
end;


//#+------------------------------------------------------------------------------+
//#|	RPC Name	: gaa_sel_GASPWRKT5400:					|
//#|	Description	: 특근사항테이블을 조회한다.				|
//#|	Relational Table: GASPWRKT, GAINSAMT					|
//#+------------------------------------------------------------------------------+

procedure TGA5401S.CDDataSet_GA8890R_CDSet1_Open_Procedure(ID, DEPTCD, DTE1, DTE2: string);
var
     sString: string;
begin
     try
          Screen.Cursor := crSqlWait;

          with GA8890R.CDSet1 do
          begin
               Sql.Clear;
               sString := ' SELECT  A.*, B.NM NM '
                    + ' FROM GASPWRKT A, GAINSAMT B, GBSALBCT C '
                    + ' WHERE A.ID = B.ID '
                    + '   AND A.ID = C.ID '
                    + '   AND C.JOBTYPE1_CD = ''1'' ';

               if Trim(ID) <> '' then
                    sString := sString + ' AND A.ID = ''' + Trim(ID) + ''' ';

               if Trim(DEPTCD) <> '' then
                    sString := sString + ' AND A.DEPT_CD = ''' + Trim(DEPTCD) + ''' ';

               if Trim(DTE1) <> '' then
               begin
                    sString := sString + ' AND (A.DTE >= ''' + Trim(DTE1) + ''' AND A.DTE <= ''' + Trim(DTE2) + ''' )';
                    //sString := sString + ' AND A.DTE BETWEEN ''' + Trim(m_DTE1) + ''' AND ''' + Trim(m_DTE2) + ''' ';
               end;

               sString := sString + ' AND ( A.IN_FLAG IS NULL OR IN_FLAG != ''Y'' ) ';
               sString := sString + ' ORDER BY A.DTE, A.DEPT_CD,A.ID';

               Sql.Text := sString;
               Open;
          end;

     finally
          Screen.Cursor := crDefault;
     end;
end;

end.

