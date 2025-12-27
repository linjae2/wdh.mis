unit GC5310T;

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
   DBGrids,
   StdCtrls,
   Buttons,
   DBCtrls,
   ExtCtrls,
   Db,
   Variants,
   ComCtrls,
   Mask,
   ADODB;

type
   TGC5310S = class(TForm)
      DS1: TDataSource;
      pn_cond: TPanel;
      Label2: TLabel;
      Label3: TLabel;
      pn_job: TPanel;
      bbt_print1: TBitBtn;
      bbt_Exit: TBitBtn;
      DBGrid1: TDBGrid;
      UpDown1: TUpDown;
      Label4: TLabel;
      bbt_Excel: TBitBtn;
      Panel1: TPanel;
      Label16: TLabel;
      dbme_Reason: TDBMemo;
      dbme_Purpose: TDBMemo;
      Label14: TLabel;
      Label15: TLabel;
      dbed_Comments: TDBEdit;
      ed_YR: TEdit;
      ed_Dept: TEdit;
      dblcombx_dept: TDBLookupComboBox;
      combx_kbn: TComboBox;
      bbt_select: TBitBtn;
      Label27: TLabel;
      sttxt_TotReq: TStaticText;
      Label28: TLabel;
      CDSet1: TADOQuery;
      CDSet1HOSPI: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1SEQNO: TIntegerField;
      CDSet1PRIOR_SEQ: TIntegerField;
      CDSet1RQDTE: TStringField;
      CDSet1VALID: TStringField;
      CDSet1REGDTE: TStringField;
      CDSet1REG_USR: TStringField;
      CDSet1BUD_IN_YN: TStringField;
      CDSet1CHK_YN: TStringField;
      CDSet1EQUIP_FRCT_CD: TStringField;
      CDSet1MED_EQUIP_NM: TStringField;
      CDSet1QTY: TBCDField;
      CDSet1ALLO_MONY: TBCDField;
      CDSet1CUR_CD: TStringField;
      CDSet1REQ_MONY: TBCDField;
      CDSet1REQ_CD: TStringField;
      CDSet1FUNDS_KND_CD: TStringField;
      CDSet1CONT_CD: TStringField;
      CDSet1PURPOSE: TStringField;
      CDSet1BUD_AGRE_NO: TStringField;
      CDSet1CONT_NO: TStringField;
      CDSet1FXASSET_MGTNO: TStringField;
      CDSet1CONT_KND_CD: TIntegerField;
      CDSet1RNK: TStringField;
      CDSet1COMMENTS: TStringField;
      CDSet1REASON: TStringField;
      CDSet1SINGLE_YN: TStringField;
      CDSet1RPLC_FXASSET_NO: TStringField;
      CDSet1COST_NM: TStringField;
      CDSet1HOSPI_NM: TStringField;
      CDSet1BUY_REQ_NO: TStringField;
      CDSet1StringField: TStringField;
      CDSet1StringField2: TStringField;
      CDSet1StringField3: TStringField;
      CDSet1StringField4: TStringField;
      CDSet1StringField5: TStringField;
      CDSet1StringField6: TStringField;
      CDSet1FIS_YR: TStringField;
      CDSet1FORIN_AMT: TBCDField;
      BitBtn1: TBitBtn;
      procedure bbt_selectClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure bbt_ExitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_print1Click(Sender: TObject);
      procedure dblcombx_deptClick(Sender: TObject);
      procedure ed_DeptChange(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet1AfterOpen(DataSet: TDataSet);
      procedure ed_YRChange(Sender: TObject);
      procedure combx_kbnChange(Sender: TObject);
      procedure DBGrid1TitleClick(Column: TColumn);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure BitBtn1Click(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
      procedure pc_Cdset_pro(CDSet: TADOQuery; st_costunt: string);
      //    procedure pc_DisplayTotReq;
   end;

var
   GC5310S: TGC5310S;

implementation

uses GCCommon,
   GC7DMT,
   mUtils,
   GC5310T3,
   GC9003T1;

{$R *.DFM}

procedure TGC5310S.pc_Cdset_pro(CDSet: TADOQuery; st_costunt: string);
begin
   st_costunt := Trim(ed_Dept.Text) + '%';
   with CDSet do
   begin
      DisableControls;
      Close;
      Sql.Clear;
      Sql.Add(' SELECT  A.FIS_YR                                            FIS_YR,       ');
      Sql.Add('  	      A.HOSPI                                             HOSPI,        ');
      Sql.Add(' 	      A.COST_UNT                                          COST_UNT,     ');
      Sql.Add(' 	      A.SEQNO                                             SEQNO,        ');
      Sql.Add(' 	      A.PRIOR_SEQ                                         PRIOR_SEQ,    ');
      Sql.Add(' 	      A.RQDTE                                             RQDTE,        ');
      Sql.Add('      	  A.VALID                                             VALID,        ');
      Sql.Add('      	  A.REGDTE                                            REGDTE,       ');
      Sql.Add('      	  A.REG_USR                                           REG_USR,      ');
      Sql.Add(' 	      A.BUD_IN_YN                                         BUD_IN_YN,    ');
      Sql.Add(' 	      A.CHK_YN                                            CHK_YN,       ');
      Sql.Add(' 	      A.EQUIP_FRCT_CD                                     EQUIP_FRCT_CD,');
      Sql.Add(' 	      A.MED_EQUIP_NM                                      MED_EQUIP_NM ,');
      Sql.Add(' 	      CONVERT(NUMERIC(10), ISNULL(A.QTY,0))               QTY,          ');
      Sql.Add('         ISNULL(A.ALLO_MONY, 0)                              ALLO_MONY,    ');
      Sql.Add(' 	      A.CUR_CD                                            CUR_CD	,     ');
      Sql.Add('         A.REQ_MONY/1000                                     REQ_MONY,        ');
      Sql.Add('         A.FORIN_AMT                                         FORIN_AMT,       ');
      Sql.Add(' 	      A.REQ_CD                                            REQ_CD,           ');
      Sql.Add(' 	      A.FUNDS_KND_CD                                      FUNDS_KND_CD,     ');
      Sql.Add(' 	      A.CONT_CD                                           CONT_CD ,         ');
      Sql.Add('     	  A.PURPOSE                                           PURPOSE ,         ');
      Sql.Add(' 	      A.BUD_AGRE_NO                                       BUD_AGRE_NO ,     ');
      Sql.Add('     	  A.CONT_NO                                           CONT_NO ,         ');
      Sql.Add(' 	      A.FXASSET_MGTNO                                     FXASSET_MGTNO,    ');
      Sql.Add('     	  A.CONT_KND_CD                                       CONT_KND_CD  ,    ');
      Sql.Add(' 	      A.RNK                                               RNK	   ,    ');
      Sql.Add(' 	      A.COMMENTS                                          COMMENTS     ,    ');
      Sql.Add(' 	      A.REASON                                            REASON       ,    ');
      Sql.Add('      	  A.SINGLE_YN                                         SINGLE_YN    ,    ');
      Sql.Add('      	  A.RPLC_FXASSET_NO                                   RPLC_FXASSET_NO,  ');
      Sql.Add(' 	      B.DEPT_NM                                           COST_NM      ,    ');
      Sql.Add(' 	      C.CODNAME                                           HOSPI_NM      ,    ');
      Sql.Add(' 	      A.BUY_REQ_NO                                        BUY_REQ_NO        ');
      Sql.Add('    FROM GCBMBADT A, CCDEPART B, CCCODEST C, CCDEPART_CON D   ');
      Sql.Add('   WHERE A.FIS_YR = ''' + ed_YR.Text + '''  ');
      Sql.Add('     AND A.COST_UNT = D.DEPT_CD ');
      Sql.Add('     AND ( A.COST_UNT LIKE ''' + st_costunt + ''' OR ');
      Sql.Add('           ''' + st_costunt + ''' IN (D.DEPT1, D.DEPT2, D.DEPT3, D.DEPT4, D.DEPT5, D.DEPT6) )');
      Sql.Add('     AND B.DEPT_CD  = A.COST_UNT              ');
      Sql.Add('     AND C.CODEGUBN = ''101''                   ');
      Sql.Add('     AND C.CCD      = A.HOSPI ');
      if combx_kbn.ItemIndex = 1 then
         Sql.Add('        AND A.CHK_YN = ''Y'' ');
      Sql.Add('     ORDER BY A.COST_UNT, A.PRIOR_SEQ	');

      SQLWriter(CDSet);

      Open;
      EnableControls;
   end;
end;

procedure TGC5310S.bbt_selectClick(Sender: TObject);
begin

   try
      ShowWait(001);
      Application.ProcessMessages;
      //조획조건의 세팅.신청년도,책임회계단위,신청일자FROM-TO
      CDSet1.DisableControls;
      pc_Cdset_pro(CDSet1, ed_Dept.Text);

      if CDSet1.Eof then
      begin
         MessageDlg('조회자료가 존재하지 않습니다', mtInformation, [mbOK], 0);
         ed_Dept.SetFocus;
         Exit;
      end
      else
      begin
         CDSet1.EnableControls;
         //      DisplayTotReq;  //총신청금액 보여주기
      end;
      bbt_Print1.Enabled := True;
      bbt_Excel.Enabled := True;
      CDSet1.EnableControls;
   finally
      CDSet1.EnableControls;
      HideWait;
   end;

end;

procedure TGC5310S.FormShow(Sender: TObject);
begin

   GC7DMS.pc_CDSet_pro('106', GC7DMS.CDSet01);
   GC7DMS.pc_CDSet_pro('157', GC7DMS.CDSet02);    // 예산구분
   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);    // 예산구분
   GC7DMS.pc_CDSet_pro('117', GC7DMS.CDSet12);
   GC7DMS.pc_CDSet_pro('121', GC7DMS.CDSet21);
   GC7DMS.pc_CDSetCU_pro;                         // 부서코드 조회

   (* 의공등급은 기획예산과, 의공학과만 표시함 *)
   DBGrid1.Columns.Items[7].Visible := ((gUserDept = gsPL) or (gUserDept = gsBE));
   ed_YR.Text := Copy(gSysDate, 1, 4);
   combx_Kbn.ItemIndex := 0;                      (* Default := 전체 *)

   (* 사용자 LogIn 부서 Default 보여줌. *)
   ed_Dept.Text := gUserDept;
   if (gUserDept = gsPL) or (gUserDept = gsBE) or (gUserID = gsAdmin) then
      Exit;

   (* 일반 사용부서 - 확인배정 권한 없음.    *)
   (*               - 자기부서만 볼수 있음.. *)
   (* 예산과가 아닐 경우 조건에 부서 수정불가능 *)
   dblcombx_Dept.ReadOnly := True;
   ed_Dept.ReadOnly := True;
   ed_Dept.TabStop := False;
   dblcombx_Dept.TabStop := False;
   ed_Dept.Color := $00DADADA;
   dblcombx_Dept.Color := $00DADADA;

end;

procedure TGC5310S.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC5310S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC5310S := nil;
end;

procedure TGC5310S.bbt_Print1Click(Sender: TObject);
begin
   GC5310S3 := TGC5310S3.Create(Application);
   GC5310S3.qrlbl_title.Caption := '의료기기 예산 신청내역';
   GC5310S3.qrlbl_YR.Caption := ed_YR.Text;

   if combx_kbn.ItemIndex = 1 then
   begin
      GC5310S3.qrlbl_title.Caption := '의료기기 우선 검토대상';
   end;

   GC5310S3.CDSet1.Clone(CDSet1);
   GC5310S3.QuickRep1.Preview;
   Application.ProcessMessages;
   GC5310S3.Free;
   GC5310S3 := nil;
end;

procedure TGC5310S.dblcombx_deptClick(Sender: TObject);
begin
   ed_Dept.Text := dblcombx_Dept.KeyValue;
end;

procedure TGC5310S.ed_DeptChange(Sender: TObject);
begin
   dblcombx_Dept.KeyValue := ed_Dept.Text;
   CDSet1.Close;
end;

procedure TGC5310S.bbt_ExcelClick(Sender: TObject);
begin
   CDSToExcel(CDSet1);
end;

procedure TGC5310S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC5310S.CDSet1AfterOpen(DataSet: TDataSet);
var
   totReq: Double;
begin
   totReq := 0;
   if CDSet1.Eof then
      Exit;
   CDSet1.DisableControls;
   try
      CDSet1.First;
      while not (CDSet1.Eof) do
      begin
         totReq := totReq + CDSet1.FieldByName('REQ_MONY').AsFloat;
         CDSet1.Next;
      end;

      sttxt_totReq.Caption := FormatFloat('#,##0', (totReq));
   finally
      CDSet1.First;
      CDSet1.EnableControls;
   end;

end;

procedure TGC5310S.ed_YRChange(Sender: TObject);
begin
   CDSet1.Close;
end;

procedure TGC5310S.combx_kbnChange(Sender: TObject);
begin
   CDSet1.Close;
end;

procedure TGC5310S.DBGrid1TitleClick(Column: TColumn);
begin
   //  CDSet1.IndexFieldNames := Column.FieldName;
end;

procedure TGC5310S.CDSet1CalcFields(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('CUR_CD').AsString = '0' then
      CDSet1.FieldByName('CaALLO_MONY').AsFloat := CDSet1.FieldByName('REQ_MONY').AsFloat
   else
      (* 1.2금액은 부대비용 *)
      CDSet1.FieldByName('CaALLO_MONY').AsFloat :=
         Round((CDSet1.FieldByName('REQ_MONY').AsFloat * (1.2) * To_Number(CDSet1.FieldByName('LuCUR_EXCRAT').AsString)) / 1000);
end;

procedure TGC5310S.BitBtn1Click(Sender: TObject);
begin
   GC9003S1 := TGC9003S1.Create(Application);
   GC9003S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9003S1.sDeptCd) > 0 then
      ed_Dept.Text := GC9003S1.sDeptCd;
   GC9003S1.Free;
end;

end.
