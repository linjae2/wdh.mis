unit GB9220T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  AxCtrls, OleCtrls, vcf1, StdCtrls, FileCtrl, Mask, ComCtrls, Buttons,
  ExtCtrls, Grids, DBGridEH, Db, DBClient, DBGrids,DBSumLst, DBCtrls,
  ADODB;

type
  TGB9220S = class(TForm)
    bbt_Insert: TBitBtn;
    bbt_Delete: TBitBtn;
    bbt_Save: TBitBtn;
    Panel1: TPanel;
    Panel2: TPanel;
    bbt_Query: TBitBtn;
    Label3: TLabel;
    ed_Nm: TEdit;
    DS1: TDataSource;
    DBGridEH1: TDBGridEH;
    Label2: TLabel;
    ed_Id: TEdit;
    lb_yesu_mn: TLabel;
    st_yesu_mn: TStaticText;
    DBSL_Result: TDBSumList;
    lb_credit_fs: TLabel;
    st_credit_fs: TStaticText;
    lb_give_mn: TLabel;
    st_give_mn: TStaticText;
    Label1: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    st_yesu_jan: TStaticText;
    Label6: TLabel;
    st_gong_mn: TStaticText;
    st_total_jigub: TStaticText;
    DS2: TDataSource;
    dbed_Tot_Debt_Mony: TDBEdit;
    Svdlg_File: TSaveDialog;
    spbt_SaveFile: TSpeedButton;
    Label12: TLabel;
    ed_SaveFile: TEdit;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1PY_DT: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1Lu_JikJong: TStringField;
    CDSet1Lu_CostUntNm: TStringField;
    CDSet1PY_T_SUM: TFloatField;
    CDSet1PY_GATAX_C: TFloatField;
    CDSet1PY_RES_TAX: TFloatField;
    CDSet1PY_FUND_MN: TFloatField;
    CDSet1NPEN_MONY: TFloatField;
    CDSet1CAREINS_MN: TFloatField;
    CDSet1EMP_INS: TFloatField;
    CDSet1CREDIT_FS: TFloatField;
    CDSet1YESU_MN: TFloatField;
    CDSet1GIVE_MN: TFloatField;
    CDSet1GIVE_DT: TStringField;
    CDSet1GIVE_PART: TStringField;
    CDSet1GONG_MN: TFloatField;
    CDSet1GONG_PART: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1GONG_DT: TStringField;
    CDSet1RMK: TStringField;
    CDSet1GONG_NO: TStringField;
    CDSet2: TADOQuery;
    CDSet2COUNT: TIntegerField;
    CDSet2TOT_DEBT_MONY: TFloatField;
    Memo1: TMemo;
    CDSet1ID_NAME: TStringField;
    CDSet1EDIT_DT: TStringField;
    CDSet1CNT_CLS: TStringField;
    bbt_Exit: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure bbt_InsertClick(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure bbt_SaveClick(Sender: TObject);
    procedure ed_NmKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEH1TitleClick(Column: TColumnEH);
    procedure DBSL_ResultSumListChanged(Sender: TObject);
    procedure DBGridEH1ColExit(Sender: TObject);
    procedure DBGridEH1KeyPress(Sender: TObject; var Key: Char);
    procedure CDSet1BeforeInsert(DataSet: TDataSet);
    procedure spbt_SaveFileClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure CDSet1IDChange(Sender: TField);
  private
    { Private declarations }
    iResult : String;
  public
    { Public declarations }
  end;

var
  GB9220S: TGB9220S;

implementation

uses GBDMT, mUtils, GASPLHT, PCLASS2;

{$R *.DFM}

procedure TGB9220S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
    if  ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : begin
                     Post;
                end;
        mrCancel : Cancel;
    end;
     if GBDMS.Lockup_Query.Active = true then GBDMS.Lockup_Query.Active := false;    
end;

procedure TGB9220S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB9220S := nil;
  Action := caFree;
end;

procedure TGB9220S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB9220S.Close;
end;

procedure TGB9220S.ed_NmKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then
    bbt_QueryClick(Sender);
end;

procedure TGB9220S.bbt_QueryClick(Sender: TObject);
var
  f_Total_Jigub : Real;
  f_Jan : Real;
begin
     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_sel_GBDEBTMT9201                                |
//#|      Description     : 채무자 정보테이블에서 개인별 채무건수와 채무금액을  |
//#|                        조회한다.     (GB9200T에서 필요함-건수와 합계금 )   |
//#|                            ★건수와 합계금을 구할 때 진행구분으로 판단함★ |
//#|      진행구분이 'B'-본압류로 전이,'H'-해제,'U'-취하,'P'-포기,'M'-결정경정  |
//#|      Relational Table: GBDEBTMT                                            |
//#+----------------------------------------------------------------------------+
          with CDSet2 do
          begin
                memo1.Text := '';
                Sql.Clear;
                Sql.Add('  SELECT SUM(ACOUNT) ACOUNT,SUM(TOT_DEBT_MONY) TOT_DEBT_MONY FROM ( ');
                Sql.Add('  SELECT  A.ID,   CASE  A.DEBT_CLS WHEN ''B'' THEN -1                   ');
                Sql.Add('                                   WHEN ''H'' THEN -1                   ');
                Sql.Add('                                   WHEN ''U'' THEN -1                   ');
                Sql.Add('                                   WHEN ''P'' THEN -1                   ');
                Sql.Add('                                   WHEN ''T'' THEN -1                   ');
                Sql.Add('                                   WHEN ''M'' THEN 0 ELSE 1 END  ACOUNT, ');
                Sql.Add('                (CASE  A.DEBT_CLS  WHEN ''B'' THEN -1                     ');
                Sql.Add('                                   WHEN ''H'' THEN -1                     ');
                Sql.Add('                                   WHEN ''U'' THEN -1                     ');
                Sql.Add('                                   WHEN ''P'' THEN -1                     ');
                Sql.Add('                                   WHEN ''T'' THEN -1                     ');
                Sql.Add('                                   WHEN ''M'' THEN  0 ELSE 1 END) * A.DEBT_MONY   TOT_DEBT_MONY');
                Sql.Add('    FROM GBDEBTMT A, GBSALBCT B                                                ');
                Sql.Add('   WHERE  1   =   1  ');
                if Trim(ed_Nm.Text) <> '' then
                   Sql.Add('     AND  B.NM  LIKE ISNULL(' + '''' + Trim(ed_Nm.Text) + ''' ,B.NM)||''%''     ');
                if Trim(ed_Id.Text) <> '' then
                  Sql.Add('     AND  B.ID  LIKE ISNULL(' + '''' + Trim(ed_Id.Text) + ''', B.ID)||''%''    ');
                Sql.Add('     AND  A.ID  =  B.ID                             ');
                Sql.Add('   GROUP BY A.ID  )  A ');
                memo1.Text := Sql.Text;
                Open;
          end;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_sel_GBDEBPYT9220                                |
//#|      Description     : 채무금액 지불내역테이블,채무자 정보테이블과         |
//#|                        급여기본정보테이블,월별급여테이블을 JOIN하여        |
//#|                        조회한다.     (GB9220T에서 필요함)                  |
//#|      Relational Table: GBDEBPYT, GBMOSALT, GBSALBCT                        |
//#+----------------------------------------------------------------------------+
          with CDSet1 do
          begin
               Sql.Clear;
               Sql.Add('  SELECT    A.* , ');
               Sql.Add('            /*성명            */   C.NM             NM,           ');
               Sql.Add('            /*주민번호        */   C.SSN            SSN,          ');
               Sql.Add('            /*소속            */   C.COST_UNT_CD    COST_UNT_CD,  ');
               Sql.Add('            /*직종구분        */   C.JOBTYPE_CD     JOBTYPE_CD,   ');
               Sql.Add('            /*급여총액        */   B.PY_T_SUM       PY_T_SUM,     ');
               Sql.Add('            /*갑근세징수액    */   B.PY_GATAX_C     PY_GATAX_C,   ');
               Sql.Add('            /*급여주민세      */   B.PY_RES_TAX     PY_RES_TAX,   ');
               Sql.Add('            /*급여기금출연금  */   B.PY_FUND_MN     PY_FUND_MN,   ');
               Sql.Add('            /*국민연금        */   B.NPEN_MONY      NPEN_MONY,    ');
               Sql.Add('            /*의료보험료      */   B.CAREINS_MN     CAREINS_MN,   ');
               Sql.Add('            /*고용보험        */   B.EMP_INS        EMP_INS,      ');
               Sql.Add('            /*채권가압류      */   B.CREDIT_FS      CREDIT_FS     ');

{               Sql.Add('  SELECT    /* Y */ /*개인번호*/   A.ID             ID,           ');
               Sql.Add('            /*급여지급일      */   A.PY_DT          PY_DT,        ');
               Sql.Add('            /*성명            */   C.NM             NM,           ');
               Sql.Add('            /*주민번호        */   C.SSN            SSN,          ');
               Sql.Add('            /*소속            */   C.COST_UNT_CD    COST_UNT_CD,  ');
               Sql.Add('            /*직종구분        */   C.JOBTYPE_CD     JOBTYPE_CD,   ');
               Sql.Add('            /*급여총액        */   B.PY_T_SUM       PY_T_SUM,     ');
               Sql.Add('            /*갑근세징수액    */   B.PY_GATAX_C     PY_GATAX_C,   ');
               Sql.Add('            /*급여주민세      */   B.PY_RES_TAX     PY_RES_TAX,   ');
               Sql.Add('            /*급여기금출연금  */   B.PY_FUND_MN     PY_FUND_MN,   ');
               Sql.Add('            /*국민연금        */   B.NPEN_MONY      NPEN_MONY,    ');
               Sql.Add('            /*의료보험료      */   B.CAREINS_MN     CAREINS_MN,   ');
               Sql.Add('            /*고용보험        */   B.EMP_INS        EMP_INS,      ');
               Sql.Add('            /*채권가압류      */   B.CREDIT_FS      CREDIT_FS,    ');
               Sql.Add('            /*예수액          */   A.YESU_MN        YESU_MN,      ');
               Sql.Add('            /*지급액          */   A.GIVE_MN        GIVE_MN,      ');
               Sql.Add('            /*지급일자        */   A.GIVE_DT        GIVE_DT,      ');
               Sql.Add('            /*지급처          */   A.GIVE_PART      GIVE_PART,    ');
               Sql.Add('            /*공탁액          */   A.GONG_MN        GONG_MN,      ');
               Sql.Add('            /*공탁처          */   A.GONG_PART      GONG_PART,    ');
               Sql.Add('            /*공탁일          */   A.GONG_DT        GONG_DT,      ');
               Sql.Add('            /*공탁번호        */   A.GONG_NO        GONG_NO,      ');
               Sql.Add('            /*비고            */   A.RMK            RMK,          ');
               Sql.Add('                                   A.EDIT_ID        EDIT_ID       ');
}
               Sql.Add('    FROM  GBDEBPYT A, GBMOSALT B, GBSALBCT C                      ');
               Sql.Add('   WHERE  1   =   1  ');
               if Trim(ed_Nm.Text) <> '' then
               Sql.Add('     AND  C.NM  LIKE ISNULL(' + '''' + Trim(ed_Nm.Text) + ''' ,C.NM)||''%''     ');
               if Trim(ed_Id.Text) <> '' then
               Sql.Add('     AND  C.ID  LIKE ISNULL(' + '''' + Trim(ed_Id.Text) + ''', C.ID)||''%''    ');
               Sql.Add('     AND  A.ID = C.ID                                             ');
               Sql.Add('     AND  A.ID *=  B.ID                                            ');
               Sql.Add('     AND  A.PY_DT *= B.PY_DT                                      ');
               memo1.Text := Sql.Text;
               Open;
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
     {1999.12.15 수정 권혁준&최혜순  begin}
     // 합계건수             format('%16.0n',[DBSL_Result.SumCollection.items[0].SumValue]);
     //st_credit_fs.Caption := CDSet3CREDIT_FS.DisplayText ;
     //st_yesu_mn.Caption   := CDSet3YESU_MN.DisplayText ;
     //st_give_mn.Caption   := CDSet3GIVE_MN.DisplayText ;
     //st_gong_mn.Caption   := CDSet3GONG_MN.DisplayText ;

     {총지급액은 지급액+공탁액 1999.09.06 김성철}
     f_Total_Jigub := StrToFloat( DeleteComma(st_give_mn.Caption) )
                    + StrToFloat( DeleteComma(st_gong_mn.Caption) ) ;
     if f_Total_Jigub < 0 then
          st_total_jigub.Caption := '-'+InsertComma( FloatToStr(-f_Total_Jigub) )
     else
          st_total_jigub.Caption :=     InsertComma( FloatToStr( f_Total_Jigub) );

     {예수잔액 = 예수액 - (지급액 + 공탁액) 1999.09.06 김성철}
     f_Jan := StrToFloat( DeleteComma(st_yesu_mn.Caption ) )
              - StrToFloat( DeleteComma(st_total_jigub.Caption) ) ;
     if f_Jan < 0 then
          st_yesu_jan.Caption := '-'+InsertComma( FloatToStr(-f_Jan) )
     else
          st_yesu_jan.Caption :=     InsertComma( FloatToStr( f_Jan) );
     {1999.12.15 수정 권혁준&최혜순  end}
     if CDSet1.RecordCount < 1 then
     begin
          ShowMessage('해당 자료가 없습니다');
     end
     else
     begin
          bbt_Delete.Enabled := True;
          bbt_Save.Enabled := True;
     end;
end;

procedure TGB9220S.bbt_InsertClick(Sender: TObject);
begin
  if CDSet1.Active = False then
  begin
    ShowMessage('먼저 조회를 하시기 바랍니다.');
    Exit;
  end;
  bbt_Delete.Enabled := True;
  bbt_Save.Enabled := True;

  CDSet1.Append;
  DBGridEH1.FrozenCols := 0;
  DBGridEH1.SelectedField := CDSet1ID ;
  DBGridEH1.SetFocus;
end;

procedure TGB9220S.bbt_DeleteClick(Sender: TObject);
begin
     if MessageDlg('정말 삭제하시겠습니까?',mtWarning,[mbYES,mbNO],0) = mrYes then
     begin
          iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GBDEBPYT');
          if iResult = 'OK' then
               CDSet1.Delete;

          if CDSet1.RecordCount < 1 then
          begin
               bbt_Delete.Enabled := False;
               bbt_Save.Enabled := False;
          end
     end;
end;

procedure TGB9220S.bbt_SaveClick(Sender: TObject);
begin
  case MessageDlg('현재 내용을 저장하시겠습니까?',mtConfirmation,
                 [mbYes,mbNo],0) of
      mrYes : begin
                    CDSet1.Post;
              end;
    mrNo : CDSet1.Cancel;
  end;
  DBGridEH1.FrozenCols := 4;
end;

procedure TGB9220S.DBGridEH1TitleClick(Column: TColumnEH);
begin
(*  {calculated 또는 Lookup된 column은 정렬이 안된다.}
  if not ( Column.Field.Calculated or Column.Field.Lookup ) then
  begin
    prProgressAct( GB9220S, pn_Progress, ani_Sort, lb_Sort );
    CDSet1.IndexFieldNames := Column.Field.FieldName;
    DBGridEH1.ShowHint := False;
    prProgressStop( pn_Progress, ani_Sort, lb_Sort );
  end
  else
  begin
    DBGridEH1.ShowHint := True;
    DBGridEH1.Hint := '정렬이 안됩니다.';
  end;*)
  {calculated 또는 Lookup된 column은 정렬이 안된다.}
  if not Column.Field.Calculated then
  begin
    DBGridEH1.ShowHint := False;
    if not Column.Field.Lookup then
      CDSet1.IndexName := Column.Field.FieldName
    else {LookUp filed일 경우 key-field를 가지고 정렬한다.}
      CDSet1.IndexName := Column.Field.KeyFields;
  end
  else
  begin
    DBGridEH1.ShowHint := True;
    DBGridEH1.Hint := '정렬이 안됩니다.';
  end;
end;

procedure TGB9220S.DBSL_ResultSumListChanged(Sender: TObject);
var
  f_Total_Jigub : Real;
  f_Jan : Real;
begin
  if CDSet1.Active then
   begin
     // 합계건수
     st_credit_fs.Caption := format('%16.0n',[DBSL_Result.SumCollection.items[0].SumValue]);
     st_yesu_mn.Caption   := format('%16.0n',[DBSL_Result.SumCollection.items[1].SumValue]);
     st_give_mn.Caption   := format('%16.0n',[DBSL_Result.SumCollection.items[2].SumValue]);
     st_gong_mn.Caption   := format('%16.0n',[DBSL_Result.SumCollection.items[3].SumValue]);

(*     {총지급액은 예수액,지급액,공탁액을 합한 것}
     f_Total_Jigub := StrToFloat( DeleteComma(st_yesu_mn.Caption) )
                    + StrToFloat( DeleteComma(st_give_mn.Caption) )
                    + StrToFloat( DeleteComma(st_gong_mn.Caption) ) ;*)
     {총지급액은 지급액+공탁액 1999.09.06 김성철}
     f_Total_Jigub := StrToFloat( DeleteComma(st_give_mn.Caption) )
                    + StrToFloat( DeleteComma(st_gong_mn.Caption) ) ;
     if f_Total_Jigub < 0 then
         st_total_jigub.Caption := '-'+InsertComma( FloatToStr(-f_Total_Jigub) )
     else
         st_total_jigub.Caption :=     InsertComma( FloatToStr( f_Total_Jigub) );

(*     {에수잔액은 채무금액에서 총지급액을 뺀 것}
     f_Jan := StrToFloat( DeleteComma( dbed_Tot_Debt_Mony.Text ) )
            - StrToFloat( DeleteComma(st_total_jigub.Caption) ) ;*)
     {예수잔액 = 예수액 - (지급액 + 공탁액) 1999.09.06 김성철}
     f_Jan := StrToFloat( DeleteComma(st_yesu_mn.Caption ) )
            - StrToFloat( DeleteComma(st_total_jigub.Caption) ) ;
     if f_Jan < 0 then
        st_yesu_jan.Caption := '-'+InsertComma( FloatToStr(-f_Jan) )
     else
        st_yesu_jan.Caption :=     InsertComma( FloatToStr( f_Jan) );
   end;
end;

procedure TGB9220S.DBGridEH1ColExit(Sender: TObject);
var d_tmp : TDate;
    i_tmp : Integer;
begin
  if ( DBGridEH1.SelectedField = CDSet1GIVE_DT ) and
     ( Length(CDSet1GIVE_DT.Value ) > 0 ) then
  begin
    i_tmp := DBGridEH1.SelectedIndex;

    try
       d_tmp := StrToDate2( CDSet1GIVE_DT.Value );
    except
       MessageDlg( '날짜 형식을 확인하십시요!', mtWarning,
                  [mbOK],0 );
       Abort;
    end; { try end }
    DBGridEH1.SelectedIndex := i_tmp;
  end; { if end }

  if ( DBGridEH1.SelectedField = CDSet1GONG_DT ) and
     ( Length(CDSet1GONG_DT.Value ) > 0 ) then
  begin
    i_tmp := DBGridEH1.SelectedIndex;

    try
       d_tmp := StrToDate2( CDSet1GONG_DT.Value );
    except
       MessageDlg( '날짜 형식을 확인하십시요!', mtWarning,
                  [mbOK],0 );
       Abort;
    end; { try end }
    DBGridEH1.SelectedIndex := i_tmp;
  end; { if end }

end;

procedure TGB9220S.DBGridEH1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if DBGridEH1.SelectedIndex = 1 then
    begin
      DBGridEH1.SelectedIndex := 14;
    end
    else
      SendMessage(DBGridEH1.Handle, WM_KEYDOWN, VK_TAB, 0 );
  end;
end;

procedure TGB9220S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
(*  MessageDlg('죄송합니다. 조회만 하실 수 있습니다.', mtInformation,[mbOK],0);
  Abort;*)
end;

procedure TGB9220S.spbt_SaveFileClick(Sender: TObject);
var
  i_col, i_row : integer;
  outfile : TextFile;
  s_writeln, s_FileName : String;
begin
  if not CDSet1.Active then
  begin
    MessageDlg('조회 후 저장할 수 있습니다.',mtWarning,[mbOK],0);
    Exit;
  end;

  Try
       Svdlg_File.Options := [ofAllowMultiSelect, ofFileMustExist];
       Svdlg_File.Filter := 'Text files (*.txt)|*.txt';
       Svdlg_File.FilterIndex := 1;
       
       GASPLHS := TGASPLHS.create(Application);
       GASPLHS.Lbl_Message.Caption := '자료 저장 중입니다...';
       GASPLHS.Show;
       GASPLHS.Refresh;

       if Svdlg_File.Execute then
       begin
         if (pos('.txt', Svdlg_File.FileName ) > 0 ) or
            (pos('.TXT', Svdlg_File.FileName ) > 0 ) then
         begin
           s_FileName := Svdlg_File.FileName;
         end
         else
         begin
           s_FileName := Svdlg_File.FileName+'.txt';
         end;

         ed_SaveFile.Text := s_FileName ;

         {작업 중 패널을 보여주고 animate 실행하는 프로시져 실행 - mUtils.pas 참조}

         AssignFile( outfile, s_FileName );
         rewrite(outfile);

         {DBGridEH1의 타이틀을 저장주기 위해}
         for i_col := 1 to DBGridEH1.Columns.Count do
         begin
           s_writeln := s_writeln +
                        DBGridEH1.Columns.Items[i_col-1].Title.Caption+ ';';
                             {각 title들의 구분자는 세미콜론이다.}
         end;
         writeln(outfile, s_writeln );

         {ClientDataSet의 첫번째 Row로 이동}
         CDSet1.First;
         for i_row := 1 to CDSet1.RecordCount  do
         begin
           s_writeln := ''; {행 내용의 초기화}
           for i_col := 1 to DBGridEH1.Columns.Count do
           begin
             s_writeln := s_writeln +
                          DBGridEH1.Fields[i_col-1].AsString + ';';
                             {각 field들의 구분자는 세미콜론이다.}
           end;
           writeln(outfile, s_writeln );
           {ClientDataSet의 Row를 증가}
           CDSet1.Next;
         end;
         CloseFile(outfile);

         {작업 중 패널과 animate 실행을 종료시키는 프로시져 실행 - mUtils.pas 참조}
         MessageDlg('조회내용의 PC저장을 완료하였습니다.',mtInformation,[mbOK],0);
         CDSet1.First;
       end;
  Finally
          GASPLHS.Hide;
          GASPLHS.Free;
  end;
end;

procedure TGB9220S.FormShow(Sender: TObject);
begin
     if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
end;

procedure TGB9220S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB9220S.CDSet1BeforePost(DataSet: TDataSet);
begin
     if CDSet1.State in [dsEdit,dsInsert] then
     begin
          CDSet1.FieldByName('EDIT_ID').AsString := Trim(s_UserId);
          GBDMS.CDSet_Sysdate.Active := True;
          CDSet1.FieldByName('EDIT_DT').Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
          GBDMS.CDSet_Sysdate.Active := False;
          if CDSet1.State in [dsInsert] then
               iResult := FAllTableFieldInsertQuery_I(CDSet1,'GBDEBPYT')
          else if CDSet1.State in [dsEdit] then
               iResult := FAllTableFieldUpDateQuery_I(CDSet1,'GBDEBPYT');
          if iResult <> 'OK' then  CDSet1.Cancel;
     end;
end;

procedure TGB9220S.CDSet1IDChange(Sender: TField);
begin
  Screen.Cursor := crSqlWait;
  GBDMS.CDSet_Comm_Open_Procedure(CDSet1ID.Value);
  Screen.Cursor := crArrow;

  if GBDMS.CDSet_Comm.RecordCount < 1 then  {급여마스터에 해당직원이 없다면}
  begin
    ShowMessage('해당 개인번호의 직원이 급여마스터에 없습니다');
    Abort;
    DBGridEH1.SelectedIndex := 1;
    DBGridEH1.EditorMode := True;
    DBGridEH1.Setfocus;
    Exit;
  end
  else  {급여마스터에 해당 직원이 있을 경우}
  begin
    CDSet1NM.ReadOnly         := False;
    CDSet1NM.Value := GBDMS.CDSet_CommNM.Value;
    CDSet1NM.ReadOnly         := True;

    CDSet1SSN.ReadOnly         := False;
    CDSet1SSN.Value := GBDMS.CDSet_CommSSN.Value;
    CDSet1SSN.ReadOnly         := True;

    CDSet1JOBTYPE_CD.ReadOnly := False;
    CDSet1JOBTYPE_CD.Value := GBDMS.CDSet_CommJOBTYPE_CD.Value;
    CDSet1JOBTYPE_CD.ReadOnly := True;

    CDSet1COST_UNT_CD.ReadOnly:= False;
    CDSet1COST_UNT_CD.Value := GBDMS.CDSet_CommCOST_UNT_CD.Value;
    CDSet1COST_UNT_CD.ReadOnly:= True;
  end;
end;

end.
