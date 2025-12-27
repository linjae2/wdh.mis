unit GA1251T;

interface

uses
   Windows , Messages, SysUtils, Classes, Graphics, Controls, Forms   , Dialogs,
   StdCtrls, Buttons , ExtCtrls, Grids  , DBGrids , Spin    , CheckLst,
   DBCtrls , ComCtrls, BaseGrid, AdvGrid, ComObj  , DB      , ADODB   , Variants,
  AdvObj ;

type
   TGA1251S = class(TForm)
      Panel1: TPanel;
      Label1: TLabel;
      Bevel1: TBevel;
      bbt_close: TBitBtn;
      mm_Result: TMemo;
      bbt_print: TBitBtn;
      bbt_find: TBitBtn;
      Bevel3: TBevel;
      bbt_Text: TBitBtn;
      SaveDialog1: TSaveDialog;
      BitBtn1: TBitBtn;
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
      cklbx_Order: TCheckListBox;
      lbl_Order: TLabel;
      Bevel4: TBevel;
      SpinButton1: TSpinButton;
      BitBtn3: TBitBtn;
      DBNavigator1: TDBNavigator;
      dbgrd_List: TDBGrid;
      BitBtn2: TBitBtn;
      BitBtn6: TBitBtn;
      pl_Wait2: TPanel;
      Label17: TLabel;
      Animate1: TAnimate;
      Memo1: TMemo;
      stgd_Data: TAdvStringGrid;
      BitBtn7: TBitBtn;
      Svdlg_File: TSaveDialog;
    CDSet1: TADOQuery;
    CDSet1Ca_NO: TIntegerField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1ENG_NM: TStringField;
    CDSet1HANMUN_NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1BRTH: TStringField;
    CDSet1BRTH_CLS: TStringField;
    CDSet1PYSTEP: TStringField;
    CDSet1PYSTEP_DTE: TStringField;
    CDSet1IN_DTE: TStringField;
    CDSet1BLN_DTE: TStringField;
    CDSet1POSRK_DTE: TStringField;
    CDSet1EDTE: TStringField;
    CDSet1Lu_BOHUN_CD: TStringField;
    CDSet1BOHUN_NO: TStringField;
    CDSet1BOHUN_ORG: TStringField;
    CDSet1RET_DTE: TStringField;
    CDSet1SCOOL_NM: TStringField;
    CDSet1SUBJECT: TStringField;
    CDSet1DUTY_CD1: TStringField;
    CDSet1Lu_DUTY_CD1: TStringField;
    CDSet1POS_DTE1: TStringField;
    CDSet1POS_EDTE1: TStringField;
    CDSet1DUTY_CD2: TStringField;
    CDSet1Lu_DUTY_CD2: TStringField;
    CDSet1POS_DTE2: TStringField;
    CDSet1POS_EDTE2: TStringField;
    CDSet1DUTY_CD3: TStringField;
    CDSet1Lu_DUTY_CD3: TStringField;
    CDSet1POS_DTE3: TStringField;
    CDSet1POS_EDTE3: TStringField;
    CDSet1DUTY_CD4: TStringField;
    CDSet1Lu_DUTY_CD4: TStringField;
    CDSet1POS_DTE4: TStringField;
    CDSet1POS_EDTE4: TStringField;
    CDSet1DUTY_CD5: TStringField;
    CDSet1Lu_DUTY_CD5: TStringField;
    CDSet1POS_DTE5: TStringField;
    CDSet1POS_EDTE5: TStringField;
    CDSet1Lu_JOB_CD: TStringField;
    CDSet1Lu_BRANCH_CD: TStringField;
    CDSet1Lu_COST_UNT_CD: TStringField;
    CDSet1Lu_ENTR_CLS_CD: TStringField;
    CDSet1Lu_HDC_CD: TStringField;
    CDSet1Lu_HDC_TYPE: TStringField;
    CDSet1Lu_ADDR1_CD: TStringField;
    CDSet1HOUSE_HNM: TStringField;
    CDSet1Lu_RELA_HCD: TStringField;
    CDSet1HOUSEH_NAM: TStringField;
    CDSet1BONKWAN: TStringField;
    CDSet1Lu_RLIGN_NM: TStringField;
    CDSet1Lu_HOBBY_CD: TStringField;
    CDSet1HOUSING_YN: TStringField;
    CDSet1MRY: TStringField;
    CDSet1ABO: TStringField;
    CDSet1ADDR: TStringField;
    CDSet1Lu_ADDR_ZIP: TStringField;
    CDSet1HOUSE_TEL: TStringField;
    CDSet1PA_DUTY_YN: TStringField;
    CDSet1Lu_PA_PLACE_CD: TStringField;
    CDSet1PA_FROM: TStringField;
    CDSet1PA_TO: TStringField;
    CDSet1SUSPN_YN: TStringField;
    CDSet1SUSPN_FROM: TStringField;
    CDSet1SUSPN_TO: TStringField;
    CDSet1PPTIME_FROM: TStringField;
    CDSet1PPTIME_TO: TStringField;
    CDSet1INTEL: TStringField;
    CDSet1PAGER_NO: TStringField;
    CDSet1HPHONE_NO: TStringField;
    CDSet1ADDR2: TStringField;
    CDSet1PREV_ID: TStringField;
    CDSet1UNION_YN: TStringField;
    CDSet1LICNO: TStringField;
    CDSet1REGIT_NO: TStringField;
    CDSet1EMAIL_ADDR: TStringField;
    CDSet1JOB_CD: TStringField;
    CDSet1BRANCH_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1ENTR_CLS_CD: TStringField;
    CDSet1BOHUN_CD: TStringField;
    CDSet1HDC_CD: TStringField;
    CDSet1HDC_TYPE: TStringField;
    CDSet1ADDR1_CD: TStringField;
    CDSet1RELA_HCD: TStringField;
    CDSet1RLIGN_NM: TStringField;
    CDSet1HOBBY_CD: TStringField;
    CDSet1HGHT: TBCDField;
    CDSet1DEPT_CD: TStringField;
    CDSet1JIK_CD: TStringField;
    CDSet1ADDR_ZIP: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1PA_PLACE_CD: TStringField;
    CDSet1Ca_DUTY: TStringField;
    CDSet1SEX_CLS: TStringField;
    CDSet1BWT: TBCDField;
    CDSet1PTM_WKTM: TBCDField;
    CDSet1JUSO1: TStringField;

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
      procedure BitBtn3Click(Sender: TObject);
      procedure BitBtn6Click(Sender: TObject);
      procedure BitBtn7Click(Sender: TObject);
   private
      { Private declarations }
      arrField: array[0..10] of string;
      arrName: array[0..10] of string;
   public
      { Public declarations }
      procedure StringGrid_Data_Setting;
   end;

var
   GA1251S: TGA1251S;

implementation

uses
   GA1000T, GA8100B, GADMCOT, GA1250T, mUtils ;

{$R *.DFM}

procedure TGA1251S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA1251S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA1251S := nil;
   Action  := caFree;
end;

procedure TGA1251S.bbt_printClick(Sender: TObject);
begin
   if GA1250S.CDSet1.IsEmpty then
   begin
      ShowMessage('출력할 내용이 없습니다 !');
      Exit;
   end;

   try
      Screen.Cursor := crHourGlass; //모래시계시작

      GA8100R := TGA8100R.create(Application);

      GA8100R.QRLabelDate.Caption :=  GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                              + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                              + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

      GA8100R.CDSet1.Clone(GA1250S.CDSet1);
      Screen.Cursor := crDefault; //모래시계끝
      GA8100R.QuickRep1.preview;
      GA8100R.Close;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA1251S.bbt_findClick(Sender: TObject);
var
   sOrder: string;
   arr_Order: array[0..4] of string;
   i: Integer;
begin
   sOrder := '';
   for i := 0 to cklbx_Order.Items.Count - 1 do
   begin
      if cklbx_Order.State[i] = cbChecked then
      begin
         arrName[i] := Copy(cklbx_Order.Items[i], 1, 110) + 'TRUE';
         if Trim(Copy(cklbx_Order.Items[i], 101, 10)) = 'ID' then
            sOrder := sOrder + 'A.' + Trim(Copy(cklbx_Order.Items[i], 101, 10)) + ','
         else
            sOrder := sOrder + Trim(Copy(cklbx_Order.Items[i], 101, 10)) + ',';
      end
      else
         arrName[i] := Copy(cklbx_Order.Items[i], 1, 110) + 'FALSE';
   end;

   if Pos(',', sOrder) > 0 then
   begin
      sOrder := Copy(sOrder, 1, Length(sOrder) - 1);
   end;

   try
      pl_Wait2.Visible := True;
      Label17.Caption := '자료조회 중 입니다 !';
      sysDelay(1);

      with GA1250S.CDSet1 do
      begin
         Close;
         SQL.Clear;
         {
          SQL.Add(' SELECT A.*,SCHOOL_NM_CD SCOOL_NM,E.CODNAME SUBJECT, H.EDTE FROM ( ');
          SQL.Add(' SELECT *, NULL CHK_YN FROM GAINSAMT  ');
          SQL.Add(' WHERE '  + GA1250S.gb_Where + ' ) A,');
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
        }

          SQL.Add(' SELECT A.*                                                                                                       ');
          SQL.Add('      ,case when isnull(A.SEX_CLS,'''') ='''' and  substring(A.SSN,7,1) in (''1'',''3'',''5'',''7'') then ''M''   ');
          SQL.Add('            when isnull(A.SEX_CLS,'''') ='''' and  substring(A.SSN,7,1) in (''2'',''4'',''6'',''8'') then ''F''   ');
          SQL.Add('            when A.SEX_CLS =''1'' then ''M'' else ''F'' end  SEX                                                  ');
          SQL.Add('      ,case when isnull(K.UNFEE_DEDCD,'''') =''T'' then ''Y'' else ''N'' end UNIONY                               ');
          SQL.Add('      ,case when isnull(A.MRY,''0'') = ''1'' then ''Y'' else ''N'' end  MRYYN                                     ');
          SQL.Add('      ,case when isnull(A.HOUSING_YN,''0'') = ''1'' then ''Y'' else ''N'' end  HOUSING                            ');
          SQL.Add('      ,SCHOOL_NM_CD SCOOL_NM,E.CODNAME SUBJECT, H.EDTE                                                            ');
          SQL.Add('      ,case when len(A.ADDR_ZIP) =6 then Y.ZIPNM                                                                  ');
          SQL.Add('            when len(A.ADDR_ZIP) =5 then A.JUSO else '''' end  JUSO1                                              ');
          SQL.Add('      ,(SELECT SORT FROM CCCODEST AB where A.JOBTYPE_CD = AB.CCD AND AB.CODEGUBN = ''005'') SORT                  ');
          SQL.Add('      ,(SELECT SORT FROM CCCODEST AC where A.POSRK_CD   = AC.CCD AND AC.CODEGUBN = ''007'') SSORT                 ');
          SQL.Add('      ,NULL CHK_YN                                                                                                ');
          SQL.Add(' FROM  GAINSAMT A,                                                                                                ');
          SQL.Add(' ( SELECT A.ID,A.SCHOOL_NM_CD,SUBJECT_CD FROM GASCHOLT A,   ');
          SQL.Add('   (select  ID,MAX(SCHOLAR_SDTE) SCHOLAR_SDTE from GASCHOLT ');
          SQL.Add('     group by ID) B  ');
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
          SQL.Add('    ,GBSALBCT K  ');
          SQL.Add('   , (select ZIPCODE ,ZIPNM from GAZIPNOT group by ZIPCODE ,ZIPNM ) Y ');
          SQL.Add(' WHERE '  + GA1250S.gb_Where + ' ) A,');
          SQL.Add('   AND A.ID *= C.ID ');
          SQL.Add('   /*AND C.SCHOOL_NM_CD *= D.CCD*/ ');
          SQL.Add('   AND C.SUBJECT_CD   *= E.CCD ');
          SQL.Add('   AND A.ID *= H.ID ');
          SQL.Add('   AND A.ID *= K.ID ');
          SQL.Add('   AND A.ADDR_ZIP *= Y.ZIPCODE ');
          SQL.Add('   AND substring(A.ID,1,1) not in (''T'',''Y'',''U'') ');
          SQL.Add('   AND isnull(A.CLNC_ACT_YN,'''') <> ''출근관리용''');

         if Trim(sOrder) <> '' then
         SQL.Add(' AND ' + (sOrder) + ' ');
         memo1.Text := Sql.Text;
         Open;
         StringGrid_Data_Setting;
         First;
      end;

   finally
      pl_Wait2.Visible := False;
   end;
end;

procedure TGA1251S.FormCreate(Sender: TObject);
begin
   arrField[0] := 'ID';
   arrName[0] := Format('%-100s', ['개인번호'])     + Format('%-10s', ['ID'])         + 'TRUE';
   arrName[1] := Format('%-100s', ['직종'])         + Format('%-10s', ['JOBTYPE_CD']) + 'FALSE';
   arrName[2] := Format('%-100s', ['직급'])         + Format('%-10s', ['POSRK_CD'])   + 'FALSE';
   arrName[3] := Format('%-100s', ['직무'])         + Format('%-10s', ['JOB_CD'])     + 'FALSE';
   arrName[4] := Format('%-100s', ['소속'])         + Format('%-10s', ['DEPT_CD'])    + 'FALSE';
   arrName[5] := Format('%-100s', ['입사일'])       + Format('%-10s', ['IN_DTE'])     + 'FALSE';
   arrName[6] := Format('%-100s', ['현직급발령일']) + Format('%-10s', ['POSRK_DTE'])  + 'FALSE';
   arrName[7] := Format('%-100s', ['현소속발령일']) + Format('%-10s', ['BLN_DTE'])    + 'FALSE';
   arrName[8] := Format('%-100s', ['퇴직일'])       + Format('%-10s', ['RET_DTE'])    + 'FALSE';
   arrName[9] := Format('%-100s', ['주민등록번호']) + Format('%-10s', ['SSN'])        + 'FALSE';

   cklbx_Order.Items.Add(Format('%-100s', ['개인번호'])    + Format('%-10s', ['ID'])         + 'TRUE');
   cklbx_Order.Items.Add(Format('%-100s', ['직종'])        + Format('%-10s', ['JOBTYPE_CD']) + 'FALSE');
   cklbx_Order.Items.Add(Format('%-100s', ['직급'])        + Format('%-10s', ['POSRK_CD'])   + 'FALSE');
   cklbx_Order.Items.Add(Format('%-100s', ['직무'])        + Format('%-10s', ['JOB_CD'])     + 'FALSE');
   cklbx_Order.Items.Add(Format('%-100s', ['소속'])        + Format('%-10s', ['DEPT_CD'])    + 'FALSE');
   cklbx_Order.Items.Add(Format('%-100s', ['입사일'])      + Format('%-10s', ['IN_DTE'])     + 'FALSE');
   cklbx_Order.Items.Add(Format('%-100s', ['현직급발령일'])+ Format('%-10s', ['POSRK_DTE'])  + 'FALSE');
   cklbx_Order.Items.Add(Format('%-100s', ['현소속발령일'])+ Format('%-10s', ['BLN_DTE'])    + 'FALSE');
   cklbx_Order.Items.Add(Format('%-100s', ['퇴직일'])      + Format('%-10s', ['RET_DTE'])    + 'FALSE');
   cklbx_Order.Items.Add(Format('%-100s', ['주민등록번호'])+ Format('%-10s', ['SSN'])        + 'FALSE');
end;

procedure TGA1251S.bbt_TextClick(Sender: TObject);
var
   sString: string;
   i, nLen: Integer;
   fTextFile: TextFile;
   Chk: Boolean;
begin
   Chk := False;

   for i := 0 to CListBox1.Items.Count - 1 do
   begin
      if CListBox1.State[i] = cbChecked then
      begin
         Chk := True;
         Break;
      end;
   end;

   if Chk = False then
   begin
      ShowMessage('항목이 선택되지 않았습니다.' + #13 + '항목을 선택하세요 !');
      Exit;
   end;

   try
      if GA1250S.CDSet1.IsEmpty then
      begin
         ShowMessage('변환할 내용이 없습니다 !');
         Exit;
      end;

      if SaveDialog1.Execute then { Display Save dialog box}
      begin
         pl_Wait2.Visible := True;
         Label17.Caption := '자료변환 중 입니다 !';
         sysDelay(1);

         AssignFile(fTextFile, SaveDialog1.FileName);
         Rewrite(fTextFile);

         with GA1250S.CDSet1 do
         begin
            try
               First;
               DisableControls;
               for i := 0 to CListBox1.Items.Count - 1 do
               begin
                  if CListBox1.State[i] = cbChecked then
                  begin
                     sString := sString + Fields[i].DisplayLabel + '*';
                  end;
               end;
               WriteLn(fTextFile, sString);

               while not eof do
               begin
                  sString := '';

                  for i := 0 to CListBox1.Items.Count - 1 do
                  begin
                     if CListBox1.State[i] = cbChecked then
                     begin
                        nLen := Fields[i].DisplayWidth;
                        if (Pos('HOUSING_YN', UpperCase(Fields[i].Name)) > 0) or
                           (Pos('MRY', UpperCase(Fields[i].Name)) > 0) or
                           (Pos('PA_DUTY_YN', UpperCase(Fields[i].Name)) > 0) or
                           (Pos('SUSPN_YN', UpperCase(Fields[i].Name)) > 0) or
                           (Pos('UNION_YN', UpperCase(Fields[i].Name)) > 0) then
                        begin
                           if Fields[i].Text = '1' then
                              sString := sString + 'Y' + '*'
                           else
                              sString := sString + '' + '*';
                        end
                        else
                        begin
                           if (Pos('SSN', UpperCase(Fields[i].Name)) > 0) then
                              sString := sString + Copy(Fields[i].Text, 1, 6) + '-' + Copy(Fields[i].Text, 7, 7) + '*'
                           else if (Pos('BRTH'       , UpperCase(Fields[i].Name)) > 0) or
                                   (Pos('POS_DTE1'   , UpperCase(Fields[i].Name)) > 0) or
                                   (Pos('POS_EDTE1'  , UpperCase(Fields[i].Name)) > 0) or
                                   (Pos('POS_SDTE1'  , UpperCase(Fields[i].Name)) > 0) or
                                   (Pos('POS_SDTE2'  , UpperCase(Fields[i].Name)) > 0) or
                                   (Pos('POS_DTE2'   , UpperCase(Fields[i].Name)) > 0) or
                                   (Pos('POS_EDTE2'  , UpperCase(Fields[i].Name)) > 0) or
                                   (Pos('POS_SDTE3'  , UpperCase(Fields[i].Name)) > 0) or
                                   (Pos('POS_DTE3'   , UpperCase(Fields[i].Name)) > 0) or
                                   (Pos('POS_EDTE3'  , UpperCase(Fields[i].Name)) > 0) or
                                   (Pos('POS_SDTE4'  , UpperCase(Fields[i].Name)) > 0) or
                                   (Pos('POS_DTE4'   , UpperCase(Fields[i].Name)) > 0) or
                                   (Pos('POS_EDTE4'  , UpperCase(Fields[i].Name)) > 0) or
                                   (Pos('POS_SDTE5'  , UpperCase(Fields[i].Name)) > 0) or
                                   (Pos('POS_DTE5'   , UpperCase(Fields[i].Name)) > 0) or
                                   (Pos('POS_EDTE5'  , UpperCase(Fields[i].Name)) > 0) or
                                   (Pos('PYSTEP_DTE' , UpperCase(Fields[i].Name)) > 0) or
                                   (Pos('IN_DTE'     , UpperCase(Fields[i].Name)) > 0) or
                                   (Pos('BLN_DTE'    , UpperCase(Fields[i].Name)) > 0) or
                                   (Pos('POSRK_DTE'  , UpperCase(Fields[i].Name)) > 0) or
                                   (Pos('RET_DTE'    , UpperCase(Fields[i].Name)) > 0) or
                                   (Pos('PA_FROM'    , UpperCase(Fields[i].Name)) > 0) or
                                   (Pos('PA_TO'      , UpperCase(Fields[i].Name)) > 0) or
                                   (Pos('SUSPN_FROM' , UpperCase(Fields[i].Name)) > 0) or
                                   (Pos('SUSPN_TO'   , UpperCase(Fields[i].Name)) > 0) or
                                   (Pos('PPTIME_FROM', UpperCase(Fields[i].Name)) > 0) or
                                   (Pos('PPTIME_TO'  , UpperCase(Fields[i].Name)) > 0) then
                           begin
                              if Length(Fields[i].Text) > 0 then
                                 sString := sString + Copy(Fields[i].Text, 1, 4) + '.' + Copy(Fields[i].Text, 5, 2) +
                                    '.' +
                                    Copy(Fields[i].Text, 7, 2) + '*'
                              else
                                 sString := sString + Fields[i].Text + '*';
                           end
                           else
                              sString := sString + Fields[i].Text + '*';
                        end;
                     end;
                  end;
                  WriteLn(fTextFile, sString);
                  Next;
               end;

            finally
               GA1250S.CDSet1.EnableControls;
               GA1250S.CDSet1.First;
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

procedure TGA1251S.BitBtn1Click(Sender: TObject);
begin
   pl_Item.Visible := True;
end;

procedure TGA1251S.BitBtn4Click(Sender: TObject);
begin
   pl_Item.Visible := False;
end;

procedure TGA1251S.bbt_SelectAllClick(Sender: TObject);
var
   i: integer;
begin
   for i := 0 to CListBox1.Items.Count - 1 do
   begin
      CListBox1.State[i] := cbChecked;
   end;
end;

procedure TGA1251S.bbt_CancelAllClick(Sender: TObject);
var
   i: integer;
begin
   for i := 0 to CListBox1.Items.Count - 1 do
   begin
      CListBox1.State[i] := cbUnChecked;
   end;
end;

procedure TGA1251S.FormShow(Sender: TObject);
begin
   bbt_SelectAllClick(Sender);
end;

procedure TGA1251S.dbgrd_ListDrawColumnCell(Sender: TObject;
   const Rect: TRect; DataCol: Integer; Column: TColumn;
   State: TGridDrawState);
begin
   if Length((Sender as TDBGrid).DataSource.DataSet.FieldByName('RET_DTE').AsString) > 0 then
   begin
      with (Sender as TDBGrid).Canvas do
      begin
         Brush.Color := $00FF8686;
         FillRect(Rect);
         TextOut(Rect.Left, Rect.Top, Column.Field.Text);
      end;
   end;
end;

procedure TGA1251S.dbgrd_ListTitleClick(Column: TColumn);
begin
   try
      pl_Wait2.Visible := True;
      sysDelay(1);
   finally
      pl_Wait2.Visible := False;
      GA1250S.CDSet1.EnableControls;
   end;
end;

procedure TGA1251S.dbgrd_ListDblClick(Sender: TObject);
begin
   if GA1250S.CDSet1.IsEmpty then
   begin
      ShowMessage('조회된 자료가 없습니다 !');
      Exit;
   end;

   if GA1000S = nil then
   begin
      GA1000S := TGA1000S.create(Application); //인사기본정보화면을 활성화
      if GA1000S.dbed_ID.Visible then
      begin
         GA1000S.CDSetnm.Active := False;
         GA1000S.CDSetnm.Parameters.ParamByName('IN_ID').Value := GA1250S.CDSet1.FieldByName('ID').AsString;
         GA1000S.CDSetnm.Active := True;
      end
      else
      begin
         GA1000S.ed_ID.Text := GA1250S.CDSet1.FieldByName('ID').AsString;
      end;
      GA1000S.bbt_findClick(Sender);
      GA1000S.show;
   end
   else
   begin
      GA1000S.WindowState := wsNormal;
      if GA1000S.dbed_ID.Visible then
      begin
         GA1000S.CDSetnm.Active := False;
         GA1000S.CDSetnm.Parameters.ParamByName('iID').Value := GA1250S.CDSet1.FieldByName('ID').AsString;
         GA1000S.CDSetnm.Active := True;
      end
      else
      begin
         GA1000S.ed_ID.Text := GA1250S.CDSet1.FieldByName('ID').AsString;
      end;

      GA1000S.bbt_findClick(Sender);
      GA1000S.Show;
   end;
end;

procedure TGA1251S.BitBtn2Click(Sender: TObject);
var
   i: Integer;
begin
   cklbx_Order.Clear;
   for i := 0 to 9 do
   begin
      cklbx_Order.Items.Add(arrName[i]);
      if Pos('TRUE', arrName[i]) > 0 then
         cklbx_Order.State[i] := cbChecked
      else
         cklbx_Order.State[i] := cbUnChecked;
   end;

   pl_Order.Visible := True;
end;

procedure TGA1251S.BitBtn5Click(Sender: TObject);
var
   i: Integer;
begin
   for i := 0 to cklbx_Order.Items.Count - 1 do
   begin
      if cklbx_Order.State[i] = cbChecked then
         arrName[i] := Copy(cklbx_Order.Items[i], 1, 110) + 'TRUE'
      else
         arrName[i] := Copy(cklbx_Order.Items[i], 1, 110) + 'FALSE';
   end;
   pl_Order.Visible := False;
end;

procedure TGA1251S.cklbx_OrderClickCheck(Sender: TObject);
var
   i: Integer;
begin
   lbl_Order.Caption := '';
   for i := 0 to cklbx_Order.Items.Count - 1 do
   begin
      if cklbx_Order.State[i] = cbChecked then
         lbl_Order.Caption := lbl_Order.Caption + Trim(Copy(cklbx_Order.Items[i], 1, 100)) + '▶';
   end;

   if Pos('▶', lbl_Order.Caption) > 0 then
   begin
      lbl_Order.Caption := Copy(lbl_Order.Caption, 1, Length(lbl_Order.Caption) - 2);
   end;
end;

procedure TGA1251S.SpinButton1DownClick(Sender: TObject);
var
   i: Integer;
   sString: string;
   chk1, chk2: Boolean;
begin
   if cklbx_Order.ItemIndex < 0 then
   begin
      ShowMessage('대상을 선택하세요 !');
      Exit;
   end;

   if cklbx_Order.ItemIndex = cklbx_Order.Items.Count - 1 then
      Exit;

   i := cklbx_Order.ItemIndex;

   if cklbx_Order.State[cklbx_Order.ItemIndex] = cbChecked then
      Chk1 := True
   else
      Chk1 := False;

   if cklbx_Order.State[cklbx_Order.ItemIndex + 1] = cbChecked then
      Chk2 := True
   else
      Chk2 := False;

   sString := cklbx_Order.Items[cklbx_Order.ItemIndex + 1];
   cklbx_Order.Items[cklbx_Order.ItemIndex + 1] := cklbx_Order.Items[cklbx_Order.ItemIndex];
   cklbx_Order.Items[cklbx_Order.ItemIndex] := sString;

   if Chk1 then
      cklbx_Order.State[cklbx_Order.ItemIndex + 1] := cbChecked
   else
      cklbx_Order.State[cklbx_Order.ItemIndex + 1] := cbUnChecked;

   if Chk2 then
      cklbx_Order.State[cklbx_Order.ItemIndex] := cbChecked
   else
      cklbx_Order.State[cklbx_Order.ItemIndex] := cbUnChecked;

   cklbx_OrderClickCheck(Sender);

   cklbx_Order.ItemIndex := i + 1;
end;

procedure TGA1251S.SpinButton1UpClick(Sender: TObject);
var
   i: Integer;
   sString: string;
   Chk1, Chk2: Boolean;
begin
   if cklbx_Order.ItemIndex < 0 then
   begin
      ShowMessage('대상을 선택하세요 !');
      Exit;
   end;

   if cklbx_Order.ItemIndex = 0 then
      Exit;

   i := cklbx_Order.ItemIndex;

   if cklbx_Order.State[cklbx_Order.ItemIndex] = cbChecked then
      Chk1 := True
   else
      Chk1 := False;

   if cklbx_Order.State[cklbx_Order.ItemIndex - 1] = cbChecked then
      Chk2 := True
   else
      Chk2 := False;

   sString := cklbx_Order.Items[cklbx_Order.ItemIndex - 1];
   cklbx_Order.Items[cklbx_Order.ItemIndex - 1] := cklbx_Order.Items[cklbx_Order.ItemIndex];
   cklbx_Order.Items[cklbx_Order.ItemIndex] := sString;

   if Chk1 then
      cklbx_Order.State[cklbx_Order.ItemIndex - 1] := cbChecked
   else
      cklbx_Order.State[cklbx_Order.ItemIndex - 1] := cbUnChecked;

   if Chk2 then
      cklbx_Order.State[cklbx_Order.ItemIndex] := cbChecked
   else
      cklbx_Order.State[cklbx_Order.ItemIndex] := cbUnChecked;

   cklbx_OrderClickCheck(Sender);
   cklbx_Order.ItemIndex := i - 1;
end;

procedure TGA1251S.BitBtn3Click(Sender: TObject);
var
   i: integer;
begin
   for i := 0 to CListBox1.Items.Count - 1 do
   begin
      CListBox1.State[i] := cbUnChecked;
   end;

   CListBox1.State[0]  := cbChecked;
   CListBox1.State[1]  := cbChecked;
   CListBox1.State[4]  := cbChecked;
   CListBox1.State[7]  := cbChecked;
   CListBox1.State[8]  := cbChecked;
   CListBox1.State[9]  := cbChecked;
   CListBox1.State[10] := cbChecked;
   CListBox1.State[25] := cbChecked;
   CListBox1.State[30] := cbChecked;
   CListBox1.State[31] := cbChecked;
   CListBox1.State[32] := cbChecked;
   CListBox1.State[38] := cbChecked;
   CListBox1.State[54] := cbChecked;
end;

procedure TGA1251S.BitBtn6Click(Sender: TObject);
 var
    XL, XArr, XTitle: Variant;
    i, j, k: Integer;
    ii, jj: Integer;
    oldExist: Boolean;
    ACDS: TADOQuery;
begin
    oldExist := True;
    ACDS := GA1250S.CDSet1;


   //엑셀을 실행
    try
        XL := GetActiveOLEObject('Excel.Application'); //기존의 Excel instance 인터페이스를 받는다
    except
    end;
    if VarIsEmpty(XL) then //현재 Excel이 실행되어 있지 않을경우 생성
    begin
        try
            XL := CreateOLEObject('Excel.Application');

            oldExist := False;
        except
            MessageDlg('Excel이 설치되어 있지 않습니다.', MtWarning, [mbok], 0);
            Exit;
        end;
    end;

    try
        with ACDS do
        begin
            DisableControls;

            i := 1;
            ii := 1;
            while i <= FieldCount do
            begin
                if Hangul_Check_Return(Fields[i - 1].DisplayLabel) then
                    inc(ii)
                else if Fields[i - 1].Visible then
                    Fields[i - 1].Visible := False;

                inc(i);
            end;

         //타이틀 처리변수
            XTitle := VarArrayCreate([1, ii], VarVariant);
         //데이타 처리변수
            XArr := VarArrayCreate([1, ii], VarVariant);

            Application.ProcessMessages;

            XL.Visible := False;
            XL.WorkBooks.Add;
            i := 1;
            ii := 1;
            k := 1;

            while i <= FieldCount do
            begin
            // 그리드에 보이는 컬럼만 추출
                if Fields[i - 1].Visible then
                begin
                    XTitle[ii] := Fields[i - 1].DisplayLabel;
                    Inc(ii);
                end;
                Inc(i);
            end;


         //타이틀처리
            // 2008-03-11 ASKII 값을 엑셀컬럼 값으로 받아서 처리...A~Z, AA~AZ, BA~BZ, CA~CZ, DA~DZ 까지 처리 되도록 변경         
            try
              case trunc(ii / 26) of
                0: XL.Range['A1', CHR(64 + ii) + '1'].Value := XTitle;
                1: XL.Range['A1', 'A' + CHR(64 + ii mod 26) + '1'].Value := XTitle;
                2: XL.Range['A1', 'B' + CHR(64 + ii mod 26) + '1'].Value := XTitle;
                3: XL.Range['A1', 'C' + CHR(64 + ii mod 26) + '1'].Value := XTitle;
                4: XL.Range['A1', 'D' + CHR(64 + ii mod 26) + '1'].Value := XTitle;
                else raise Exception.Create('Error 참조');
              end;
            except
            end;

            First;
            while not EOF do
            begin
                j := 1;
                jj := 1;
                while j <= FieldCount do
                begin
               // 그리드에 보이는 컬럼만 추출
                    try
                        if Fields[j - 1].Visible then begin
                           if  jj = 8 then
                               XArr[jj] := copy(Fields[j - 1].Value,1,6)+'-'+copy(Fields[j - 1].Value,7,7)
                           else if ((jj = 9) or  (jj = 11) or  (jj = 12) or (jj = 13) or (jj = 14) or (jj = 18) or  (jj = 23) or
                                    (jj = 24) or (jj = 27) or  (jj = 28) or  (jj = 31) or  (jj = 32) or (jj = 35) or  (jj = 36) or
                                    (jj = 39) or (jj = 40)  or  (jj = 65) or  (jj = 66) or  (jj = 67) or  (jj = 68)) then
                                    begin
                                ////2008.07.07 날짜값 처리 2009-12-31이런식으로 하기 위해서
                                //// varIsNull은 null일때 처리하기 위해서 찾은 함수
                                    if not VarIsNull(Fields[j - 1].Value) then
                                         XArr[jj] := copy(Fields[j - 1].Value,1,4)+'-'+copy(Fields[j - 1].Value,5,2)  +'-'+copy(Fields[j - 1].Value,7,2)
                                    else
                                        XArr[jj] := Fields[j - 1].AsString;
                                    end
                                ////2008.07.07 날짜값 처리 2009-12-31이런식으로 하기 위해서

                           else if jj in [3, 21] then
                                  XArr[jj] := '''' +Fields[j - 1].AsString

                           else
                                XArr[jj] := Fields[j - 1].AsString;

                            inc(jj);
                        end;
                    except
                  // 행단위 처리시 오류가 발생했을때의 예외사황처리로직...
                    end;
                    Inc(j);
                end;

          // 2008-03-11 ASKII 값을 엑셀컬럼 값으로 받아서 처리...A~Z, AA~AZ, BA~BZ, CA~CZ, DA~DZ 까지 처리 되도록 변경
            try
              case trunc(ii / 26) of
                0: XL.Range['A' + IntToStr(k + 1), CHR(64 + ii) + IntToStr(k + 1)].Value := XArr;
                1: XL.Range['A' + IntToStr(k + 1), 'A' + CHR(64 + ii mod 26) + IntToStr(k + 1)].Value := XArr;
                2: XL.Range['A' + IntToStr(k + 1), 'B' + CHR(64 + ii mod 26) + IntToStr(k + 1)].Value := XArr;
                3: XL.Range['A' + IntToStr(k + 1), 'C' + CHR(64 + ii mod 26) + IntToStr(k + 1)].Value := XArr;
                4: XL.Range['A' + IntToStr(k + 1), 'D' + CHR(64 + ii mod 26) + IntToStr(k + 1)].Value := XArr;
                else raise Exception.Create('Error 참조');
              end;
            except
            end;


                Next;
                Inc(k);
            end;
        end;

    finally
        try
         //셀 크기 조정
             if (64 + ii) <= 89 then
                XL.Range['A1', CHR(64 + ii) + IntToStr(k)].Select
            else
                XL.Range['A1', CHR(64 + ii mod 26) + IntToStr(k)].Select;

            XL.Selection.Columns.AutoFit;
            XL.Range['A1', 'A1'].Select;
        except
        end;

        ACDS.EnableControls;
        ACDS.First;

        XL.Visible := True;
    end;
end;

procedure TGA1251S.StringGrid_Data_Setting;
var
   i_Col, i_Row, i: Integer;
begin

   try
      Screen.Cursor := crHourGlass;
      GA1250S.CDSet1.DisableControls;
      stgd_Data.ColCount := GA1250S.CDSet1.FieldCount + 1;
      stgd_Data.RowCount := GA1250S.CDSet1.RecordCount;

      for i_Col := 0 to GA1250S.CDSet1.FieldCount - 1 do
      begin
         stgd_Data.Cells[i_Col + 1, 0] := GA1250S.CDSet1.Fields.Fields[i_Col].DisplayName;
      end;

      with GA1250S.CDSet1 do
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
      GA1250S.CDSet1.EnableControls;
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA1251S.BitBtn7Click(Sender: TObject);
var
   i_col, i_row, i: integer;
   outfile: TextFile;
   s_writeln, s_FileName: string;
begin
   if not GA1250S.CDSet1.Active then
   begin
      MessageDlg('조회 후 저장할 수 있습니다.', mtWarning, [mbOK], 0);
      Exit;
   end;

   Svdlg_File.Options := [ofAllowMultiSelect, ofFileMustExist];
   Svdlg_File.Filter := 'CSV files (*.csv)|*.csv';
   Svdlg_File.FilterIndex := 1;

   if Svdlg_File.Execute then
   begin
      s_FileName := Svdlg_File.FileName;
      stgd_Data.SaveToCSV(s_FileName + '.csv');
      MessageDlg('조회내용의 PC저장을 완료하였습니다.', mtInformation, [mbOK], 0);
      GA1250S.CDSet1.First;
   end;
end;

end.

