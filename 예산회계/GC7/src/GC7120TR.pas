//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7120SR - 이동보고서(관리부서용))
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7120TR;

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
   StdCtrls,
   ExtCtrls,
   Buttons,
   Db,
   ComCtrls,
   DBCtrls,
   ADODB;

type
   TGC7120SR = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      BtnClose : TBitBtn;
      Bbt_Preview : TBitBtn;
      Bbt_Print : TBitBtn;
      rg1 : TRadioGroup;
      Panel3 : TPanel;
      Panel4 : TPanel;
      Label4 : TLabel;
      Label5 : TLabel;
      Label6 : TLabel;
      Label1 : TLabel;
      Label2 : TLabel;
      Label3 : TLabel;
      dtp1 : TDateTimePicker;
      dtp2 : TDateTimePicker;
      Edit1 : TEdit;
      Edit2 : TEdit;
      Edit3 : TEdit;
      Edit4 : TEdit;
      DBLCBoxCU1 : TDBLookupComboBox;
      DBLCBoxCU2 : TDBLookupComboBox;
      DBLCBoxCU3 : TDBLookupComboBox;
      DBLCBoxCU4 : TDBLookupComboBox;
      CDSET1 : TADOQuery;
      CDSET1MGTNO : TStringField;
      CDSET1SEQNO : TIntegerField;
      CDSET1MODEL_NM : TStringField;
      CDSET1SZ : TStringField;
      CDSET1OLD_COST_UNT : TStringField;
      CDSET1NEW_COST_UNT : TStringField;
      CDSET1DEPT_NM : TStringField;
      CDSET2 : TADOQuery;
      CDSET2MGTNO : TStringField;
      CDSET2SEQNO : TIntegerField;
      CDSET2MODEL_NM : TStringField;
      CDSET2SZ : TStringField;
      CDSET2OLD_COST_UNT : TStringField;
      CDSET2NEW_COST_UNT : TStringField;
      CDSET2DEPT_NM : TStringField;
      CDSET1OLD_DEPT_NM : TStringField;
      CDSET1MV_DTE : TStringField;
      CDSET1MV_REASON : TStringField;
      CDSET2OLD_DEPT_NM : TStringField;
      CDSET2MV_DTE : TStringField;
      CDSET2MV_REASON : TStringField;
      CDSET1ACQ_PRC : TBCDField;
      CDSET2ACQ_PRC : TBCDField;
      BitBtn8 : TBitBtn;
      BitBtn1 : TBitBtn;
      BitBtn2 : TBitBtn;
      BitBtn3 : TBitBtn;
      dtp2_2 : TDateTimePicker;
      Label7 : TLabel;
      bbtnDateSelector : TBitBtn;
      bbt_GWApprove : TBitBtn;
      CDSET1REGDTE : TStringField;
      CDSET2REGDTE : TStringField;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure BtnCloseClick(Sender : TObject);
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure rg1Click(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure Edit2KeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxCU1Click(Sender : TObject);
      procedure Edit4KeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxCU3Click(Sender : TObject);
      procedure Edit1KeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxCU2Click(Sender : TObject);
      procedure DBLCBoxCU4Click(Sender : TObject);
      procedure Edit3KeyPress(Sender : TObject; var Key : Char);
      procedure Edit3Exit(Sender : TObject);
      procedure Edit4Exit(Sender : TObject);
      procedure Edit1Exit(Sender : TObject);
      procedure Edit2Exit(Sender : TObject);
      procedure DeptSearch(Sender : TObject);
      procedure bbtnDateSelectorClick(Sender : TObject);
   private
      { Private declarations }
////// 2007-07-10(+)
      function SetQuery(ADOQry: TADOQuery; ItemIndex: Integer): Integer;
//////
   public
      { Public declarations }
////// 2007-07-10(+)
      FFList, FTList, FMList : TStringList;       // 결재라인용, 합의라인용
//////
   end;

var
   GC7120SR : TGC7120SR;

implementation

uses
   GC7DMT,
   GC7120TM,
   GC7120T11,
   GC7103T,
   GCCommon,
   GWFuncs, GC8099T;

{$R *.DFM}

procedure TGC7120SR.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   GC7120SR := nil;
   Action := CaFree;

end;

procedure TGC7120SR.BtnCloseClick(Sender : TObject);
begin
   Close;
end;

/////// 2007-07-10 (*)
{
procedure TGC7120SR.Bbt_PreviewClick(Sender : TObject);
begin
   Screen.Cursor := crHourGlass;
   //  MEMO1.Visible := True;
   try
      case rg1.ItemIndex of
         0 :
            begin
               CDSet1.Active := False;
               with CDSet1 do
               begin
                  Close;
                  Sql.Clear;

                  sql.Add('        A.MGTNO                                  MGTNO,                 ');
                  sql.Add('        MAX(B.MV_DTE)                                  MV_DTE,                 ');
                  sql.Add('        MAX(C.REASON)                                  MV_REASON,                 ');
                  sql.Add('        MAX(CASE D.SEQNO WHEN 1 THEN D.MODEL_NM ELSE '' '' END)  MODEL_NM, ');
                  sql.Add('        MAX(CASE D.SEQNO WHEN 1 THEN D.SZ       ELSE '' '' END)        SZ, ');
                  sql.Add('        MAX(CASE D.SEQNO WHEN 1 THEN D.ACQ_DTE  ELSE '''' END)   ACQ_DTE, ');
                  sql.Add('        MAX(A.ACCT_CD)                           ACCT_CD,               ');
                  sql.Add('        SUM(D.ACQ_PRC)                         ACQ_PRC,                 ');
                  sql.Add('        MAX(A.ASSET_USE_DEPT)                    ASSET_USE_DEPT,        ');
                  sql.Add('        MAX(A.ASSET_OPER_DEPT)                   ASSET_OPER_DEPT,       ');
                  sql.Add('        MAX(B.OLD_COST_UNT)                      OLD_COST_UNT,          ');
                  sql.Add('        MAX(B.NEW_COST_UNT)                      NEW_COST_UNT,          ');
                  sql.Add('        MAX(B.OLD_DEPT_CD)                       OLD_DEPT_CD,           ');
                  sql.Add('        MAX(B.NEW_DEPT_CD)                       NEW_DEPT_CD,           ');
                  sql.Add('        MAX(B.NEW_POS)                           NEW_POS,               ');
                  sql.Add('        MAX(B.REGDTE)                            REGDTE,                ');
                  sql.Add('        MAX(R.COST_UNT)                          COST_UNT               ');
                  sql.Add('   FROM                                                                 ');
                  sql.Add('        GCFXASTT A, GCFXMVDT B, GCFXMVRT C, GCFXASDT D,                             ');

                  Sql.Add('SELECT A.MGTNO                          MGTNO,        ');
                  Sql.Add('       A.SEQNO                          SEQNO,        ');
                  Sql.Add('       A.MODEL_NM                       MODEL_NM,     ');
                  Sql.Add('       A.SZ                             SZ,           ');
                  Sql.Add('       A.ACQ_PRC                        ACQ_PRC,      ');
                  Sql.Add('       ''     ''                        OLD_COST_UNT, ');
                  Sql.Add('       ''     ''                        OLD_DEPT_NM , ');
                  Sql.Add('       B.ASSET_OPER_DEPT                NEW_COST_UNT, ');
                  Sql.Add('       C.DEPT_NM                        DEPT_NM,      ');
                  Sql.Add('       ''''                             MV_DTE,       ');
                  Sql.Add('       ''''                             REGDTE,       ');
                  Sql.Add('       ''''                             MV_REASON     ');
                  Sql.Add('  FROM GCFXASDT A, GCFXASTT B, CCDEPART C             ');
                  Sql.Add(' WHERE                                                ');
                  Sql.Add('       A.MGTNO = B.MGTNO                              ');
                  Sql.Add('  AND  B.ASSET_OPER_DEPT *= C.DEPT_CD                 ');
                  Sql.Add('  AND  A.SEQNO  = 1                                   ');
                  Sql.Add('  AND  A.ACQ_DTE = ''' + FormatDateTime('yyyymmdd', dtp1.Date) + ''' ');
                  Sql.Add('  AND  B.ASSET_OPER_DEPT = isnull(rtrim(''' + edit2.Text + '''),B.ASSET_OPER_DEPT)         ');
                  Sql.Add('  AND  B.ACCT_CD IN  (SELECT ACCT_CD FROM GCFXMGDT WHERE COST_UNT = ISNULL(rtrim(''' + GC7120SR.Edit1.Text + '''), COST_UNT))');
                  Sql.Add(' ORDER BY B.ASSET_OPER_DEPT, A.MGTNO ');

                  SQLWriter(CDSet1);

                  Open;
               end;
               CDSet1.Active := True;
               if CDSet1.RecordCount = 0 then
               begin
                  MessageDlgTimer('자료가 없습니다.');
                  Screen.Cursor := crDefault;
                  //GC7120S1.Close;
                  exit;
               end;
               GC7120S11 := TGC7120S11.Create(Application);
               Application.CreateForm(TGC7120S11, GC7120S11);
               GC7120S11.CDSet1.Clone(CDSet1);
            end;

         1 :
            begin
               CDSet2.Active := False;
               with CDSet2 do
               begin
                  Close;
                  Sql.Clear;

                  Sql.Add('SELECT A.MGTNO         MGTNO,         ');
                  Sql.Add('       A.SEQNO         SEQNO,         ');
                  Sql.Add('       A.MODEL_NM      MODEL_NM,      ');
                  Sql.Add('       A.SZ            SZ,            ');
                  Sql.Add('       A.ACQ_PRC       ACQ_PRC,       ');
                  Sql.Add('       B.OLD_COST_UNT  OLD_COST_UNT,  ');
                  Sql.Add('       D.DEPT_NM       OLD_DEPT_NM,   ');
                  Sql.Add('       B.NEW_COST_UNT  NEW_COST_UNT,  ');
                  Sql.Add('       C.DEPT_NM       DEPT_NM,       ');
                  Sql.Add('       B.MV_DTE        MV_DTE,        ');
                  Sql.Add('       B.REGDTE        REGDTE,        ');
                  Sql.Add('       BB.REASON       MV_REASON      ');
                  Sql.Add('  FROM GCFXASDT A, GCFXMVDT B, GCFXMVRT BB, CCDEPART C, CCDEPART D  ');
                  Sql.Add('WHERE  ');
                  Sql.Add('    A.MGTNO  = B.MGTNO ');
                  Sql.Add('AND B.NEW_COST_UNT *= C.DEPT_CD ');
                  Sql.Add('AND B.OLD_COST_UNT *= D.DEPT_CD ');
                  Sql.Add('AND B.MGTNO  *= BB.MGTNO ');
                  Sql.Add('AND B.REGDTE *= BB.REGDTE ');
                  Sql.Add('AND B.MV_DTE *= BB.MV_DTE ');
                  Sql.Add('AND A.SEQNO  = 1 ');
                  //               Sql.Add('AND B.MV_DTE = ''' + FormatDateTime('yyyymmdd', dtp2.Date) + '''   ');
                  Sql.Add('AND B.MV_DTE BETWEEN ''' + FormatDateTime('yyyymmdd', dtp2.Date) + ''' AND ''' + FormatDateTime('yyyymmdd', dtp2_2.Date) + '''   ');
                  Sql.Add('AND B.OLD_COST_UNT = ISNULL(rtrim(''' + Edit3.Text + '''), B.OLD_COST_UNT) ');
                  Sql.Add('AND B.NEW_COST_UNT = ISNULL(rtrim(''' + Edit4.Text + '''), B.NEW_COST_UNT) ');
                  Sql.Add('AND A.ACCT_CD IN  (SELECT ACCT_CD FROM GCFXMGDT WHERE COST_UNT = ISNULL(rtrim(''' + GC7120SM.Edit3.Text + '''), COST_UNT))');
                  Sql.Add('AND B.CHK_YN       = ''Y'' ');
                  Sql.Add(' ORDER BY B.MV_DTE, B.NEW_COST_UNT, A.MGTNO ');

                  SQLWriter(CDSet2);

                  Open;
               end;
               CDSet2.Active := True;
               if CDSet2.RecordCount = 0 then
               begin
                  MessageDlgTimer('자료가 없습니다.');
                  Screen.Cursor := crDefault;
                  //GC7120S1.Close;
                  Exit;
               end;
               GC7120S11 := TGC7120S11.Create(Application);
               Application.CreateForm(TGC7120S11, GC7120S11);
               GC7120S11.CDSet1.Clone(CDSet2);
            end;
      end;

      Screen.Cursor := crDefault;
      //CDSet1.IndexFieldNames := 'NEW_COST_UNT;MGTNO';

      if Sender = Bbt_Preview then                // 미리보기 버튼 클릭...
         GC7120S11.QuickRep1.Preview
      else
         if Sender = Bbt_Print then
         GC7120S11.QuickRep1.Print
      else
         if Sender = bbt_GWApprove then
      begin
         if not GC7120S11.CDSet1.Active or (GC7120S11.CDSet1.RecordCount = 0) then
         begin
            MessageDlgTimer('그룹웨어 결재를 요청할 자료가 없습니다.');
            Exit;
         end;

         // 연동문서 구분문자, 데이터셋, 테이블명, 전체레코드에 gw_step update문장 생성
         case rg1.ItemIndex of
            0 : GWFuncs.ReportSend2GW_2('MOVE', GC7120S11.CDSet1, 'GCFXASDT', True);
            1 : GWFuncs.ReportSend2GW_2('MOVE', GC7120S11.CDSet1, 'GCFXMVDT', True);
         end;

         Exit;
      end;
   finally
      GC7120S11.Close;
   end;
end;
}
procedure TGC7120SR.Bbt_PreviewClick(Sender : TObject);
begin
   Screen.Cursor := crHourGlass;
   if SetQuery(CDSet1, rg1.ItemIndex) <= 0 then
   begin
      MessageDlgTimer('자료가 없습니다.');
      Screen.Cursor := crDefault;
      Exit;
   end;

   FFList := TStringList.Create;
   FTList := TStringList.Create;
   FMList := TStringList.Create;

   if Sender <> bbt_GWApprove then
   begin
      // 걸재라인을 세팅한다.
      GC8099S := TGC8099S.Create(Self);
      try
         // 관리부서 결재라인만 선택가능하도록 한다.
         GC8099S.pl_approve1.Visible := false;
         GC8099S.pl_approve2.Visible := false;
         GC8099S.ShowModal;
      finally
         if Assigned(GC8099S) then GC8099S.Free;
      end;
   end;

   try
      GC7120S11 := TGC7120S11.Create(Application);
      GC7120S11.SetTitle(FMList);
      GC7120S11.CDSet1.Clone(CDSet1);

      if Sender = Bbt_Preview then                // 미리보기 버튼 클릭...
         GC7120S11.QuickRep1.Preview
      else
         if Sender = Bbt_Print then
         GC7120S11.QuickRep1.Print
      else
         if Sender = bbt_GWApprove then
      begin
         if not GC7120S11.CDSet1.Active or (GC7120S11.CDSet1.RecordCount = 0) then
         begin
            MessageDlgTimer('그룹웨어 결재를 요청할 자료가 없습니다.');
            Exit;
         end;

         // 연동문서 구분문자, 데이터셋, 테이블명, 전체레코드에 gw_step update문장 생성
         case rg1.ItemIndex of
            0 : GWFuncs.ReportSend2GW_2('MOVE', GC7120S11.CDSet1, 'GCFXASDT', True);
            1 : GWFuncs.ReportSend2GW_2('MOVE', GC7120S11.CDSet1, 'GCFXMVDT', True);
         end;

         Exit;
      end;
   finally
      if Assigned(GC7120S11) then GC7120S11.Close;
      if Assigned(FFList) then FFList.Free;
      if Assigned(FTList) then FTList.Free;
      if Assigned(FMList) then FMList.Free;
   end;
end;
////////////////////////////////////////////////////////

procedure TGC7120SR.rg1Click(Sender : TObject);
begin
   Panel3.Visible := (rg1.ItemIndex = 0);
   Panel4.Visible := not (rg1.ItemIndex = 0);
end;

procedure TGC7120SR.FormShow(Sender : TObject);
begin
   DTP1.Date := Date;
   DTP2.Date := Date;
   DTP2_2.Date := Date;
   GC7DMS.pc_CDSetCU_pro;
end;

procedure TGC7120SR.Edit2KeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Edit2 then
      begin
         Edit2Exit(Sender);
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7120SR.DBLCBoxCU1Click(Sender : TObject);
begin
   edit1.Text := DBLCBoxCU1.KeyValue;
end;

procedure TGC7120SR.Edit4KeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Edit4 then
      begin
         Edit4Exit(Sender);
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7120SR.DBLCBoxCU3Click(Sender : TObject);
begin
   edit3.Text := DBLCBoxCU3.KeyValue;
end;

procedure TGC7120SR.Edit1KeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Edit1 then
      begin
         Edit1Exit(Sender);
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7120SR.DBLCBoxCU2Click(Sender : TObject);
begin
   edit2.Text := DBLCBoxCU2.KeyValue;
end;

procedure TGC7120SR.DBLCBoxCU4Click(Sender : TObject);
begin
   edit4.Text := DBLCBoxCU4.KeyValue;
end;

procedure TGC7120SR.Edit3KeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Edit3 then
      begin
         Edit3Exit(Sender);
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7120SR.Edit3Exit(Sender : TObject);
begin
   DBLCBoxCU3.KeyValue := Edit3.Text;
end;

procedure TGC7120SR.Edit4Exit(Sender : TObject);
begin
   DBLCBoxCU4.KeyValue := Edit4.Text;
end;

procedure TGC7120SR.Edit1Exit(Sender : TObject);
begin
   DBLCBoxCU1.KeyValue := Edit1.Text;
end;

procedure TGC7120SR.Edit2Exit(Sender : TObject);
begin
   DBLCBoxCU2.KeyValue := Edit2.Text;
end;

procedure TGC7120SR.DeptSearch(Sender : TObject);
begin
   if not Assigned(GC7103S) then
      GC7103S := TGC7103S.Create(Application);
   try
      GC7103S.WindowState := wsNormal;
      GC7103S.ShowModal;

      if GC7103S.ModalResult = mrOk then
      begin
         case TBitBtn(Sender).Tag of
            1 :
               begin
                  Edit1.Text := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
                  DBLCBoxCU1.KeyValue := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
               end;
            2 :
               begin
                  Edit2.Text := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
                  DBLCBoxCU2.KeyValue := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
               end;
            3 :
               begin
                  Edit3.Text := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
                  DBLCBoxCU3.KeyValue := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
               end;
            4 :
               begin
                  Edit4.Text := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
                  DBLCBoxCU4.KeyValue := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
               end;
         end;
      end;

   finally
      GC7103S.Close;
   end;
end;

procedure TGC7120SR.bbtnDateSelectorClick(Sender : TObject);
begin
   getSearchDateRange(dtp2, dtp2_2);
end;

////// 2007-07-10(+)
function TGC7120SR.SetQuery(ADOQry: TADOQuery; ItemIndex: Integer): Integer;
begin
   result := -1;
   with ADOQry do
   begin
      Close;
      Sql.Clear;

      case ItemIndex of
         0: begin
//               sql.Add('        A.MGTNO                                        MGTNO,                  ');
//               sql.Add('        MAX(B.MV_DTE)                                  MV_DTE,                 ');
//               sql.Add('        MAX(C.REASON)                                  MV_REASON,              ');
//               sql.Add('        MAX(CASE D.SEQNO WHEN 1 THEN D.MODEL_NM ELSE '' '' END)  MODEL_NM,     ');
//               sql.Add('        MAX(CASE D.SEQNO WHEN 1 THEN D.SZ       ELSE '' '' END)        SZ,     ');
//               sql.Add('        MAX(CASE D.SEQNO WHEN 1 THEN D.ACQ_DTE  ELSE '''' END)   ACQ_DTE,      ');
//               sql.Add('        MAX(A.ACCT_CD)                           ACCT_CD,                      ');
//               sql.Add('        SUM(D.ACQ_PRC)                         ACQ_PRC,                        ');
//               sql.Add('        MAX(A.ASSET_USE_DEPT)                    ASSET_USE_DEPT,               ');
//               sql.Add('        MAX(A.ASSET_OPER_DEPT)                   ASSET_OPER_DEPT,              ');
//               sql.Add('        MAX(B.OLD_COST_UNT)                      OLD_COST_UNT,                 ');
//               sql.Add('        MAX(B.NEW_COST_UNT)                      NEW_COST_UNT,                 ');
//               sql.Add('        MAX(B.OLD_DEPT_CD)                       OLD_DEPT_CD,                  ');
//               sql.Add('        MAX(B.NEW_DEPT_CD)                       NEW_DEPT_CD,                  ');
//               sql.Add('        MAX(B.NEW_POS)                           NEW_POS,                      ');
//               sql.Add('        MAX(B.REGDTE)                            REGDTE,                       ');
//               sql.Add('        MAX(R.COST_UNT)                          COST_UNT                      ');
//               sql.Add('   FROM                                                                        ');
//               sql.Add('        GCFXASTT A, GCFXMVDT B, GCFXMVRT C, GCFXASDT D,                        ');
               Sql.Add('SELECT A.MGTNO                          MGTNO,        ');
               Sql.Add('       A.SEQNO                          SEQNO,        ');
               Sql.Add('       A.MODEL_NM                       MODEL_NM,     ');
               Sql.Add('       A.SZ                             SZ,           ');
               Sql.Add('       A.ACQ_PRC                        ACQ_PRC,      ');
               Sql.Add('       ''     ''                        OLD_COST_UNT, ');
               Sql.Add('       ''     ''                        OLD_DEPT_NM , ');
               Sql.Add('       B.ASSET_OPER_DEPT                NEW_COST_UNT, ');
               Sql.Add('       C.DEPT_NM                        DEPT_NM,      ');
               Sql.Add('       ''''                             MV_DTE,       ');
               Sql.Add('       ''''                             REGDTE,       ');
               Sql.Add('       ''''                             MV_REASON     ');
               Sql.Add('  FROM GCFXASDT A, GCFXASTT B, CCDEPART C             ');
               Sql.Add(' WHERE                                                ');
               Sql.Add('       A.MGTNO = B.MGTNO                              ');
               Sql.Add('  AND  B.ASSET_OPER_DEPT *= C.DEPT_CD                 ');
               Sql.Add('  AND  A.SEQNO  = 1                                   ');
               Sql.Add('  AND  A.ACQ_DTE = ''' + FormatDateTime('yyyymmdd', dtp1.Date) + ''' ');
               Sql.Add('  AND  B.ASSET_OPER_DEPT = isnull(rtrim(''' + edit2.Text + '''),B.ASSET_OPER_DEPT)         ');
               Sql.Add('  AND  B.ACCT_CD IN  (SELECT ACCT_CD FROM GCFXMGDT WHERE COST_UNT = ISNULL(rtrim(''' + GC7120SR.Edit1.Text + '''), COST_UNT))');
               Sql.Add(' ORDER BY B.ASSET_OPER_DEPT, A.MGTNO ');
            end;
         1: begin
               Sql.Add('SELECT A.MGTNO         MGTNO,         ');
               Sql.Add('       A.SEQNO         SEQNO,         ');
               Sql.Add('       A.MODEL_NM      MODEL_NM,      ');
               Sql.Add('       A.SZ            SZ,            ');
               Sql.Add('       A.ACQ_PRC       ACQ_PRC,       ');
               Sql.Add('       B.OLD_COST_UNT  OLD_COST_UNT,  ');
               Sql.Add('       D.DEPT_NM       OLD_DEPT_NM,   ');
               Sql.Add('       B.NEW_COST_UNT  NEW_COST_UNT,  ');
               Sql.Add('       C.DEPT_NM       DEPT_NM,       ');
               Sql.Add('       B.MV_DTE        MV_DTE,        ');
               Sql.Add('       B.REGDTE        REGDTE,        ');
               Sql.Add('       BB.REASON       MV_REASON      ');
               Sql.Add('  FROM GCFXASDT A, GCFXMVDT B, GCFXMVRT BB, CCDEPART C, CCDEPART D  ');
               Sql.Add('WHERE  ');
               Sql.Add('    A.MGTNO  = B.MGTNO ');
               Sql.Add('AND B.NEW_COST_UNT *= C.DEPT_CD ');
               Sql.Add('AND B.OLD_COST_UNT *= D.DEPT_CD ');
               Sql.Add('AND B.MGTNO  *= BB.MGTNO ');
               Sql.Add('AND B.REGDTE *= BB.REGDTE ');
               Sql.Add('AND B.MV_DTE *= BB.MV_DTE ');
               Sql.Add('AND A.SEQNO  = 1 ');
               //               Sql.Add('AND B.MV_DTE = ''' + FormatDateTime('yyyymmdd', dtp2.Date) + '''   ');
                  Sql.Add('AND B.MV_DTE BETWEEN ''' + FormatDateTime('yyyymmdd', dtp2.Date) + ''' AND ''' + FormatDateTime('yyyymmdd', dtp2_2.Date) + '''   ');
               Sql.Add('AND B.OLD_COST_UNT = ISNULL(rtrim(''' + Edit3.Text + '''), B.OLD_COST_UNT) ');
               Sql.Add('AND B.NEW_COST_UNT = ISNULL(rtrim(''' + Edit4.Text + '''), B.NEW_COST_UNT) ');
               Sql.Add('AND A.ACCT_CD IN  (SELECT ACCT_CD FROM GCFXMGDT WHERE COST_UNT = ISNULL(rtrim(''' + GC7120SM.Edit3.Text + '''), COST_UNT))');
               Sql.Add('AND B.CHK_YN       = ''Y'' ');
               Sql.Add(' ORDER BY B.MV_DTE, B.NEW_COST_UNT, A.MGTNO ');
            end;
      end;

      SQLWriter(ADOQry);
      Open;
      Result :=  RecordCount;
   end;

////
end;
//////

end.
