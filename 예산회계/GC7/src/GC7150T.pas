//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7150S - 고정자산변동현황조회(운영부서용))
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7150T;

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
   ExtCtrls,
   Grids,
   DBGridEH,
   StdCtrls,
   DBCtrls,
   ComCtrls,
   Db,
   Buttons,
   DBGrids,
   DBTables,
   ADODB;

type
   TGC7150S = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      Panel3 : TPanel;
      Label1 : TLabel;
      Chk1 : TCheckBox;
      Chk3 : TCheckBox;
      Chk4 : TCheckBox;
      Chk2 : TCheckBox;
      Label3 : TLabel;
      DTP1 : TDateTimePicker;
      DTP2 : TDateTimePicker;
      Label4 : TLabel;
      BitBtnEnd : TBitBtn;
      BitBtnSel : TBitBtn;
      DBLCBoxCUFA : TDBLookupComboBox;
      Bbt_Preview : TBitBtn;
      BtnPrint : TBitBtn;
      Label6 : TLabel;
      ed_dept1 : TEdit;
      DBLCBoxCU1 : TDBLookupComboBox;
      DBGrid1 : TDBGrid;
      DS_1 : TDataSource;
      ed_dept : TEdit;
      Label2 : TLabel;
      CDSET_1 : TADOQuery;
      CDSET_1mgtno : TStringField;
      CDSET_1model_nm : TStringField;
      CDSET_1sz : TStringField;
      CDSET_1enduyr : TIntegerField;
      CDSET_1asset_oper_dept : TStringField;
      CDSET_1acq_dte : TStringField;
      CDSET_1acq_prc : TFloatField;
      CDSET_1mv_dte : TStringField;
      CDSET_1old_cost_unt : TStringField;
      CDSET_1new_cost_unt : TStringField;
      CDSET_1chk : TStringField;
      CDSET_1seqno : TIntegerField;
      CDSET_1acct_cd : TStringField;
      Memo1 : TMemo;
      procedure Button2Click(Sender : TObject);
      procedure BitBtnSelClick(Sender : TObject);
      procedure BitBtnEndClick(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure ed_dept1KeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxCU1Click(Sender : TObject);
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure ed_deptKeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure ed_deptExit(Sender : TObject);
      procedure ed_dept1Exit(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7150S : TGC7150S;

implementation

uses GC7DMT,
   mUtils,
   GC7150T1;

{$R *.DFM}

procedure TGC7150S.Button2Click(Sender : TObject);
begin
   Close;
end;

procedure TGC7150S.BitBtnSelClick(Sender : TObject);
var
   st_Yn1, st_Yn2, st_Yn3, st_Yn4 : string;
begin

   if Trim(ed_dept1.Text) = '' then
   begin
      MessageDlgTimer('운영부서를 입력하세요');
      Exit;
   end;

   Screen.Cursor := crHourGlass;
   //  CDSet_1.Active := False;
       {인계}
   if Chk4.Checked = True then
      st_Yn1 := 'Y'
   else
      st_Yn1 := 'N';
   {인수}
   if chk2.Checked = True then
      st_Yn2 := 'Y'
   else
      st_Yn2 := 'N';
   {취득}
   if Chk1.Checked = True then
      st_Yn3 := 'Y'
   else
      st_Yn3 := 'N';
   {처분}
   if Chk3.Checked = True then
      st_Yn4 := 'Y'
   else
      st_Yn4 := 'N';

   with CDSet_1 do
   begin
      sql.Clear;
      sql.Add('        SELECT A.MGTNO             MGTNO,                                                     ');
      sql.Add('               B.SEQNO             SEQNO,                                                     ');
      sql.Add('               B.MODEL_NM          MODEL_NM,                                                  ');
      sql.Add('               B.SZ                SZ,                                                        ');
      sql.Add('               C.ACCT_CD           ACCT_CD,                                                   ');
      sql.Add('               C.ENDUYR            ENDUYR,                                                    ');
      sql.Add('               C.ASSET_OPER_DEPT   ASSET_OPER_DEPT,                                           ');
      sql.Add('               B.ACQ_DTE           ACQ_DTE,                                                   ');
      sql.Add('               B.ACQ_PRC           ACQ_PRC,                                                   ');
      sql.Add('               A.MV_DTE            MV_DTE,                                                    ');
      sql.Add('               A.OLD_COST_UNT      OLD_COST_UNT ,                                             ');
      sql.Add('               A.NEW_COST_UNT      NEW_COST_UNT,                                              ');
      sql.Add('               ''인계''              CHK                                                        ');
      sql.Add('       FROM GCFXMVDT A, GCFXASDT B, GCFXASTT C                                                ');
      sql.Add('       WHERE A.MGTNO = B.MGTNO                                                                ');
      sql.Add('         AND A.MGTNO = C.MGTNO                                                                ');
      sql.Add('         AND A.MV_DTE BETWEEN ''' + FormatDateTime('yyyymmdd', DTP1.Date) + ''' AND ''' + FormatDateTime('yyyymmdd', DTP2.Date) + '''      ');
      sql.Add('         AND A.OLD_COST_UNT = CASE LEN(''' + ed_dept1.Text + ''') WHEN 0 THEN A.OLD_COST_UNT                       ');
      sql.Add('                                                       ELSE ''' + ed_dept1.Text + ''' END                          ');
      sql.Add('         AND ''Y'' = ''' + st_Yn1 + '''                                                                 ');
      sql.Add('         AND C.ACCT_CD IN (SELECT ACCT_CD                                                     ');
      sql.Add('                                  FROM  GCFXMGDT                                              ');
      sql.Add('                                  WHERE COST_UNT = CASE LEN(''' + ed_dept.Text + ''') WHEN 0 THEN COST_UNT        ');
      sql.Add('                                                                             ELSE ''' + ed_dept.Text + ''' END)   ');
      sql.Add('          UNION                                                                               ');
      sql.Add('          SELECT  A.MGTNO              MGTNO,                                                 ');
      sql.Add('                  B.SEQNO              SEQNO,                                                 ');
      sql.Add('                  B.MODEL_NM           MODEL_NM,                                              ');
      sql.Add('                  B.SZ                 SZ,                                                    ');
      sql.Add('                  C.ACCT_CD            ACCT_CD,                                               ');
      sql.Add('                  C.ENDUYR             ENDUYR,                                                ');
      sql.Add('                  C.ASSET_OPER_DEPT   ASSET_OPER_DEPT,                                        ');
      sql.Add('                  B.ACQ_DTE            ACQ_DTE,                                               ');
      sql.Add('                  B.ACQ_PRC            ACQ_PRC,                                               ');
      sql.Add('                  A.MV_DTE             MV_DTE,                                                ');
      sql.Add('                  A.OLD_COST_UNT       OLD_COST_UNT ,                                         ');
      sql.Add('                  A.NEW_COST_UNT       NEW_COST_UNT,                                          ');
      sql.Add('                  ''인수''               CHK                                                  ');
      sql.Add('          FROM GCFXMVDT A, GCFXASDT B, GCFXASTT C                                             ');
      sql.Add('          WHERE A.MGTNO = B.MGTNO                                                             ');
      sql.Add('          AND A.MGTNO = C.MGTNO                                                               ');
      sql.Add('         AND A.MV_DTE BETWEEN ''' + FormatDateTime('yyyymmdd', DTP1.Date) + ''' AND ''' + FormatDateTime('yyyymmdd', DTP2.Date) + '''   ');
      sql.Add('         AND A.NEW_COST_UNT = CASE LEN(''' + ed_dept1.Text + ''') WHEN 0 THEN A.OLD_COST_UNT                       ');
      sql.Add('                                                       ELSE ''' + ed_dept1.Text + ''' END                          ');
      sql.Add('         AND ''Y'' = ''' + st_Yn2 + '''                                                                      ');
      sql.Add('         AND C.ACCT_CD IN (SELECT ACCT_CD                                                     ');
      sql.Add('                                  FROM  GCFXMGDT                                              ');
      sql.Add('                                  WHERE COST_UNT = CASE LEN(''' + ed_dept.Text + ''') WHEN 0 THEN COST_UNT        ');
      sql.Add('                                                                             ELSE ''' + ed_dept.Text + ''' END)   ');
      sql.Add('          UNION                                                                               ');
      sql.Add('          SELECT   A.MGTNO                      MGTNO,                                        ');
      sql.Add('                   B.SEQNO                      SEQNO,                                        ');
      sql.Add('                   B.MODEL_NM                   MODEL_NM,                                     ');
      sql.Add('                   B.SZ                         SZ,                                           ');
      sql.Add('                   A.ACCT_CD                    ACCT_CD,                                      ');
      sql.Add('                   A.ENDUYR                     ENDUYR,                                       ');
      sql.Add('                   A.ASSET_OPER_DEPT   ASSET_OPER_DEPT,                                       ');
      sql.Add('                   B.ACQ_DTE                    ACQ_DTE,                                      ');
      sql.Add('                   B.ACQ_PRC                    ACQ_PRC,                                      ');
      sql.Add('                   '' ''                           MV_DTE,                                    ');
      sql.Add('                   '' ''                           OLD_COST_UNT,                              ');
      sql.Add('                   A.ASSET_OPER_DEPT            NEW_COST_UNT,                                 ');
      sql.Add('                  ''취득''                        CHK                                         ');
      sql.Add('           FROM                                                                               ');
      sql.Add('          GCFXASTT A, GCFXASDT B                                                              ');
      sql.Add('          WHERE                                                                               ');
      sql.Add('          A.MGTNO = B.MGTNO                                                                   ');
      sql.Add('         AND B.ACQ_DTE BETWEEN ''' + FormatDateTime('yyyymmdd', DTP1.Date) + ''' AND ''' + FormatDateTime('yyyymmdd', DTP2.Date) + '''   ');
      if Length(ed_dept1.Text) > 0 then
         sql.Add('         AND A.ASSET_OPER_DEPT = ''' + ed_dept1.Text + '''    ');
      sql.Add('         AND ''Y'' = ''' + st_Yn3 + '''     ');
      if Length(ed_dept.Text) > 0 then
         sql.Add('         AND A.ACCT_CD IN (SELECT ACCT_CD FROM  GCFXMGDT WHERE COST_UNT = ''' + ed_dept.Text + ''')   ');
      sql.Add('          UNION                                                                               ');
      sql.Add('          SELECT   A.MGTNO                 MGTNO,                                             ');
      sql.Add('                   B.SEQNO                 SEQNO,                                             ');
      sql.Add('                   B.MODEL_NM              MODEL_NM,                                          ');
      sql.Add('                   B.SZ                    SZ,                                                ');
      sql.Add('                   A.ACCT_CD               ACCT_CD,                                           ');
      sql.Add('                   A.ENDUYR                ENDUYR,                                            ');
      sql.Add('                   A.ASSET_OPER_DEPT   ASSET_OPER_DEPT,                                       ');
      sql.Add('                   B.ACQ_DTE               ACQ_DTE,                                           ');
      sql.Add('                   B.ACQ_PRC               ACQ_PRC,                                           ');
      sql.Add('                   '' ''                   MV_DTE,                                            ');
      sql.Add('                   A.ASSET_OPER_DEPT       OLD_COST_UNT,                                      ');
      sql.Add('                   '' ''                   NEW_COST_UNT,                                      ');
      sql.Add('                   ''처분''                CHK                                                ');
      sql.Add('           FROM                                                                               ');
      sql.Add('          GCFXASTT A, GCFXASDT B                                                              ');
      sql.Add('          WHERE                                                                               ');
      sql.Add('          A.MGTNO = B.MGTNO                                                                   ');
      sql.Add('         AND B.DEAL_DTE BETWEEN ''' + FormatDateTime('yyyymmdd', DTP1.Date) + ''' AND ''' + FormatDateTime('yyyymmdd', DTP2.Date) + '''   ');
      if Length(ed_dept1.Text) > 0 then
         sql.Add('         AND A.ASSET_OPER_DEPT = ''' + ed_dept1.Text + '''               ');
      sql.Add('         AND ''Y'' = ''' + st_Yn4 + '''                                                                      ');
      if Length(ed_dept.Text) > 0 then
         sql.Add('         AND A.ACCT_CD IN (SELECT ACCT_CD FROM  GCFXMGDT   WHERE COST_UNT = ''' + ed_dept.Text + ''')    ');
      sql.Add(' ORDER BY 7,  1, 2                                                                            ');
      MEMO1.TEXT := SQL.TEXT;
      open;
   end;
   //  CDSet_1.Active := True;
   Screen.Cursor := crDefault;
end;

procedure TGC7150S.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7150S.FormShow(Sender : TObject);
begin
   DTP1.Date := Date;
   DTP2.Date := Date;
   // 부서설정
   GC7DMS.pc_CDSetCU_pro;

   ed_dept.Text := gUserDept;
   DBLCBoxCUFA.KeyValue := gUserDept;
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;

end;

procedure TGC7150S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC7150S.ed_dept1KeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_dept1 then
      begin
         ed_Dept1Exit(Sender);
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7150S.DBLCBoxCU1Click(Sender : TObject);
begin
   ed_dept1.Text := DBLCBoxCU1.KeyValue;
end;

procedure TGC7150S.Bbt_PreviewClick(Sender : TObject);
begin
   if (CDSet_1.Active = False) or (CDSet_1.RecordCount < 1) then
   begin
      MessageDlgTimer('자료가 없습니다.');
      Exit;
   end;

   GC7150S1 := TGC7150S1.Create(Application);
   GC7150S1.CDSet_1.Clone(CDSet_1);

   if TBitBtn(Sender).Name = 'Bbt_Preview' then
      GC7150S1.QuickRep1.Preview
   else
      GC7150S1.QuickRep1.Print;

   GC7150S1.Close;
end;

procedure TGC7150S.ed_deptKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_dept then
      begin
         ed_DeptExit(Sender);
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7150S.DBLCBoxCUFAClick(Sender : TObject);
begin
   ed_dept.Text := DBLCBoxCUFA.KeyValue;
end;

procedure TGC7150S.ed_deptExit(Sender : TObject);
begin
   DBLCBoxCUFA.KeyValue := Ed_dept.Text;
end;

procedure TGC7150S.ed_dept1Exit(Sender : TObject);
begin
   DBLCBoxCU1.KeyValue := Ed_dept1.Text;
end;

end.
