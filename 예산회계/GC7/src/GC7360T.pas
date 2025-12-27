//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7360S - 연말고정자산 감가상각명세)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================
unit GC7360T;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   Grids,
   DBGridEH,
   ComCtrls,
   StdCtrls,
   ExtCtrls,
   DBCtrls,
   Buttons,
   Db,
   Variants,
   DBGrids,
   ShellAPI,
   ADODB,
   CheckLst;
type
   TGC7360S = class(TForm)
      Panel1 : TPanel;
      Panel3 : TPanel;
      Label1 : TLabel;
      BitBtnEnd : TBitBtn;
      Bbt_Preview : TBitBtn;
      Bbt_Print : TBitBtn;
      Label3 : TLabel;
      Panel2 : TPanel;
      Label2 : TLabel;
      ed_year : TEdit;
      UpDown1 : TUpDown;
      Panel4 : TPanel;
      Label4 : TLabel;
      UpDown2 : TUpDown;
      ed_acqdte : TEdit;
      BtnExcel : TBitBtn;
      Label22 : TLabel;
      Label19 : TLabel;
      DBLCBoxCUFA : TDBLookupComboBox;
      DBLCBox101 : TDBLookupComboBox;
      cbo_acct : TComboBox;
      cbx_asset_kbn : TComboBox;
      rg1 : TRadioGroup;
      GroupBox1 : TGroupBox;
      CheckListBox1 : TCheckListBox;
      Label5 : TLabel;
      CheckBox1 : TCheckBox;
      procedure BitBtnEndClick(Sender : TObject);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure rg1Click(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure DBLCBoxCUFAKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure ed_acqdteChange(Sender : TObject);
      procedure DBLCBox101KeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure CheckBox1Click(Sender : TObject);
   private

      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7360S : TGC7360S;

implementation

uses
   GC7DMT,
   GC7360T2,
   mUtils,
   GCCommon;

{$R *.DFM}

procedure TGC7360S.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7360S.DBLCBoxCUFAClick(Sender : TObject);
begin
   GC7DMS.pc_CDSET_ACC_pro(DBLCBoxCUFA.KeyValue); //DBLCBoxCUFA.KeyValue);
   with GC7DMS.CDSET_ACC do
   begin
      First;
      cbo_acct.Clear;
      while not EOF do
      begin
         cbo_acct.Items.Add(FieldbyName('acct_cd').AsString); // 계정과목코드
         Next;
      end;
   end;

end;

procedure TGC7360S.Bbt_PreviewClick(Sender : TObject);
var
   st_Acqdte, st_FisYr, st_Acctcd : string;
   AcctCDList : TStringList;
   idx : integer;
begin

   Screen.Cursor := crHourGlass;
   GC7360S2 := TGC7360S2.Create(Application);
   if rg1.ItemIndex = 2 then
   begin
      st_Acqdte := ed_acqdte.Text;
      st_FisYr := ed_year.Text;
   end
   else
   begin
      st_Acqdte := '';
      st_FisYr := ed_year.Text;
   end;

   with GC7360S2.CDSet1 do
   begin
      Sql.Clear;
      (*연말고정자산감가상각명세*)
      SQL.Clear;
      SQL.Text :=
           ' SELECT A.MGTNO                              MGTNO,                                                                    '
         + '        A.SEQNO                              SEQNO,                                                                    '
         + '        A.MODEL_NM                           MODEL_NM,                                                                 '
         + '        A.ACQ_DTE                            ACQ_DTE,                                                                  '
         + '        A.ACQ_PRC                            ACQ_PRC,                                                                  '
         + '        D.ACQ_PRC                            SACQ_PRC,                                                                 '
         + '        B.ACCT_CD                            ACCT_CD,                                                                  '
         + '        E.ACCT_NM                            ACCT_NM,                                                                  '
         + '        B.ASSET_USE_DEPT                     ASSET_USE_DEPT,                                                           '
         + '        B.ASSET_OPER_DEPT                    ASSET_OPER_DEPT,                                                          '
         + '        B.ENDUYR                             ENDUYR,                                                                   '
         + '        A.REMAIN_MM                          REMAIN_MM,                                                                ' //2004-08-23
         + '        B.HOSPI                              HOSPI,                                                                    '
         + '        F.CODNAME                            CODANME,                                                                  '
         + '        C.PRE_DPRC_SUM                       PRE_DPRC_SUM,                                                             '
         + '        C.YR_DPRC_SUM                        YR_DPRC_SUM                                                               '
         + ' FROM  GCFXASDT A, GCFXASTT B,                                                                                         '
         + '       (SELECT FIS_YR, MGTNO, SEQNO, PRE_DPRC_SUM,                                                                     '
         + '               DPRC01 + DPRC02 + DPRC03 +                                                                              '
         + '               DPRC04 + DPRC05 + DPRC06 +                                                                              '
         + '               DPRC07 + DPRC08 + DPRC09 +                                                                              '
         + '               DPRC10 + DPRC11 + DPRC12       YR_DPRC_SUM                                                              '
         + '          FROM GCFADYDT                                                                                                '
         + '         WHERE FIS_YR = ''' + st_FisYr + '''                                                                           '
         + '       )C,                                                                                                             '
         + '       (SELECT Q.MGTNO    MGTNO,                                                                                       '
         + '               Q.ACQ_PRC  ACQ_PRC                                                                                      '
         + '         FROM GCFXASTT P, GCFXASDT Q                                                                                   '
         + '        WHERE P.MGTNO   = Q.MGTNO                                                                                      '
         + '          AND P.ACCT_CD = isnull(rtrim( ''' + cbo_acct.Text + ''' ) , P.ACCT_CD)                                       '
         + '          AND Q.SEQNO = 1                                                                                              '
         + '          AND P.ACCT_CD IN (SELECT ACCT_CD                                                                             '
         + '                              FROM GCFXMGDT                                                                            '
         + '                             WHERE COST_UNT = isnull(rtrim( ''' + VarToStr(DBLCBoxCUFA.KeyValue) + ''' ), COST_UNT) )  '
         + '       ) D,                                                                                                            '
         + '       GCCACCTT E, CCCODEST F                                                                                          '
         + ' WHERE A.MGTNO   = B.MGTNO                                                                                             '
         + ' AND   B.MGTNO   = D.MGTNO                                                                                             '
         + ' AND   B.HOSPI  *= F.CCD                                                                                               '
         + ' AND   F.CODEGUBN = ''101''                                                                                            '
         + ' AND   A.ACQ_DTE LIKE rtrim( ''' + st_Acqdte + ''' ) || ''%''                                                          '
         + ' AND   A.ACQ_DTE <= rtrim( ''' + st_FisYr + ''' ) || ''1231''                                                          '
         + ' AND   (rtrim(A.DEAL_DTE) IS NULL OR A.DEAL_DTE > ''' + st_FisYr + ''' || ''1231'' )                                   '
         + ' AND   C.MGTNO     =* A.MGTNO                                                                                          '
         + ' AND   C.SEQNO     =* A.SEQNO                                                                                          '
         + ' AND   B.ACCT_CD   *= E.ACCT_CD                                                                                        '
         + ' AND   B.ACCT_CD   = isnull( rtrim( ''' + cbo_acct.Text + ''' ), B.ACCT_CD)                                            '
         + ' AND   B.ACCT_CD IN (SELECT ACCT_CD                                                                                    '
         + '                       FROM GCFXMGDT                                                                                   '
         + '                      WHERE COST_UNT = isnull( rtrim( ''' + VarToStr(DBLCBoxCUFA.KeyValue) + ''' ),COST_UNT)   )       ';
      (*의료소모비품(의공학과) , 사무용비품,관상용동.식물,토지,미술품및골동품 제외*)

      AcctCDList := TStringList.Create;
      try
         AcctCDList.Clear;

         for idx := 0 to CheckListBox1.Items.Count - 1 do
            if CheckListBox1.Checked[idx] then
               AcctCDList.Add('''' + Trim(Copy(CheckListBox1.Items[idx], 1, 7)) + '''');
         st_Acctcd := AcctCDList.CommaText;

         if AcctCDList.Count > 0 then
            Sql.Add(' AND   B.ACCT_CD NOT IN (' + st_Acctcd + ')');

      finally
         AcctCDList.Clear;
         AcctCDList.Free;
      end;

      case rg1.ItemIndex of
         0 : Sql.Add(' ORDER BY  B.ACCT_CD, D.ACQ_PRC desc, A.MGTNO, A.SEQNO ');
         1 : Sql.Add(' ORDER BY  B.ACCT_CD, B.ENDUYR  desc, D.ACQ_PRC desc, A.MGTNO, A.SEQNO');
         2 : Sql.Add(' ORDER BY  B.ACCT_CD, D.ACQ_PRC desc, A.MGTNO, A.SEQNO');
      end;

      SQLWriter(GC7360S2.CDSet1);

      open;
   end;

   Screen.Cursor := crDefault;
   if GC7360S2.CDSet1.RecordCount < 1 then
   begin
      MessageDlgTimer('자료가 없습니다.');

      Exit;
   end;

   case rg1.ItemIndex of
      0 : GC7360S2.QRLabel1.Caption := '연말고정자산 감가상각명세';
      1 : GC7360S2.QRLabel1.Caption := '재무보고용 감가상각명세';
      2 : GC7360S2.QRLabel1.Caption := ed_acqdte.Text + '년도 취득분 감가상각명세';
   end;

   if Sender = BtnExcel then                      //EXCEL저장일경우
   begin
      { //2020.01.15까지 사용본
      //AddTitle(GC7360S2.CDSet1);
      //PutData(GC7360S2.CDSet1, GC7360S2.QRLabel1.Caption);
      } //PutDataN(GC7360S2.CDSet1, GC7360S2.QRLabel1.Caption);
       CDSToExcel(GC7360S2.CDSet1);
       Screen.Cursor := crDefault;

     // if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
     //    ShellExecute(handle, PChar('OPEN'), PChar(GC7360S2.QRLabel1.Caption + '.xls'), '', '', SW_SHOW);
   end
   else
   begin                                          //출력,미리보기일경우

      if TBitBtn(Sender).Name = 'Bbt_Preview' then
         GC7360S2.QuickRep1.Preview
      else
         GC7360S2.QuickRep1.Print;
   end;

   GC7360S2.Close;

end;

procedure TGC7360S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC7360S.rg1Click(Sender : TObject);
begin
   if rg1.ItemIndex = 2 then
   begin
      Panel4.Visible := True;
      ed_acqdte.Text := syy;
   end
   else
   begin
      Panel4.Visible := False;
   end;
end;

procedure TGC7360S.FormShow(Sender : TObject);
begin
   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;
   DBLCBoxCUFAClick(Sender);
   ed_year.Text := syy;
   ed_acqdte.Text := syy;

end;

procedure TGC7360S.DBLCBoxCUFAKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if (Key = VK_Back) or (Key = VK_Delete) then
   begin
      TDBLookupComboBox(Sender).KeyValue := '';
   end;
end;

procedure TGC7360S.ed_acqdteChange(Sender : TObject);
begin
   ed_year.text := ed_acqdte.text;
end;

procedure TGC7360S.DBLCBox101KeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if (key = vk_Back) or (key = vk_Delete) then
   begin
      DBLCbox101.KeyValue := '';
   end;
end;

procedure TGC7360S.CheckBox1Click(Sender : TObject);
var
   idx : integer;
begin
   for idx := 0 to CheckListBox1.Items.Count - 1 do
      CheckListBox1.Checked[idx] := CheckBox1.Checked;
end;

end.
