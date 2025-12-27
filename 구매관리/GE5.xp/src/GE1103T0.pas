//--------------------------------------------------------------------------------//
//  Form Id     : GE1103S0
//  Description : 물품청구현황 조회
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999,6,23
//  AUTHOR      : 최 희 동 (수정)
//--------------------------------------------------------------------------------//
unit GE1103T0;

interface

uses
     Windows,
     Messages,
     SysUtils,
     Classes,
     Graphics,
     Controls,
     Forms,
     Db,
     Grids,
     DBGrids,
     ComCtrls,
     StdCtrls,
     Dialogs,
     ExtCtrls,
     Buttons,
     ShellAPI,
     ADODB;

type
     TGE1103S0 = class (TForm)
          Panel1: TPanel;
          BitBtn9: TBitBtn;
          Bbt_Print: TBitBtn;
          Bbt_Preview: TBitBtn;
          DS_Prd: TDataSource;
          DS_Cd: TDataSource;
          Panel2: TPanel;
          Label2: TLabel;
          gbox_Rqno: TGroupBox;
          Label7: TLabel;
          Label10: TLabel;
          Label12: TLabel;
          Label13: TLabel;
          Label14: TLabel;
          gbox_RqPrd: TGroupBox;
          Label4: TLabel;
          Label5: TLabel;
          DTP_F: TDateTimePicker;
          DTP_T: TDateTimePicker;
          RGp_work: TRadioGroup;
          Bbt_Query: TBitBtn;
          StaticText1: TStaticText;
          ed_dept: TEdit;
          n: TDBGrid;
          DBGrid1: TDBGrid;
          RGp_as: TRadioGroup;
          Splitter1: TSplitter;
          Bbt_Excel: TBitBtn;
          CDSet_Cd: TADOQuery;
          CDSet_Prd: TADOQuery;
          cbDMD_CLS: TComboBox;
          stc_dept: TStaticText;
          stc_sys: TEdit;
          Edit_seq_f: TEdit;
          Edit_seq_t: TEdit;
          CDSet_PrdDMD_CLS: TStringField;
          CDSet_PrdDEPT_CD: TStringField;
          CDSet_PrdASSET_CLS: TStringField;
          CDSet_PrdYR: TStringField;
          CDSet_PrdSEQ: TIntegerField;
          CDSet_PrdMTR_CD: TStringField;
          CDSet_PrdMTR_SUBCD: TStringField;
          CDSet_PrdMTR_NM_KOR: TStringField;
          CDSet_PrdSZ: TStringField;
          CDSet_PrdUNT: TStringField;
          CDSet_PrdDMD_QTY: TBCDField;
          CDSet_PrdTOUT_ACCU_QTY: TBCDField;
          procedure FormClose (Sender: TObject; var Action: TCloseAction);
          procedure Bbt_PreviewClick (Sender: TObject);
          procedure RGp_workClick (Sender: TObject);
          procedure BitBtn9Click (Sender: TObject);
          procedure Bbt_QueryClick (Sender: TObject);
          procedure FormShow (Sender: TObject);
          procedure FormCreate (Sender: TObject);
          procedure ed_deptKeyDown (Sender: TObject; var Key: Word;
               Shift: TShiftState);
          procedure ed_deptExit (Sender: TObject);
          procedure FormKeyDown (Sender: TObject; var Key: Word;
               Shift: TShiftState);
          procedure ed_deptChange (Sender: TObject);
          procedure DS_CdDataChange (Sender: TObject; Field: TField);
          procedure CDSet_Prd_backupAfterOpen (DataSet: TDataSet);
          procedure FormDestroy (Sender: TObject);
     private
          { Private declarations }
     public
          { Public declarations }
     end;

var
     GE1103S0: TGE1103S0;

implementation

uses
     GE1103B0,
     GEFunc,
     DBT0,
     DBT3,
     DBT1,
     GEWait;

{$R *.DFM}

procedure TGE1103S0.FormClose (Sender: TObject; var Action: TCloseAction);
begin
     Action := caFree;

end;

procedure TGE1103S0.Bbt_PreviewClick (Sender: TObject);
var
     sXLS: string;
begin
     GE1103R0 := TGE1103R0.Create (Self);
     if RGP_as.ItemIndex = 1 then
          GE1103R0.QuickRep1.DataSet := CDSet_Cd;
     if cbDMD_CLS.ItemIndex = 1 then
     begin
          GE1103R0.qrlblTITLE.Caption := '물품반품현황';
          GE1103R0.qrlblOUT_TITLE.Caption := '인수수량';
     end;

     if (TBitBtn (Sender).Name = 'Bbt_Excel') then
     begin //엑셀저장버튼클릭시...
          //AddTitle(CDSet_Prd);
          //sXLS := '물품청구현황';
          //PutData(CDSet_Prd, sXLS);
          CDSToExcel (CDSet_Prd);
     end
     else if (TBitBtn (Sender).Name = 'Bbt_Preview') then
          GE1103R0.QuickRep1.PreviewModal
     else
          GE1103R0.QuickRep1.Print;
     // 장승률
     //  if (TBitBtn(Sender).Name = 'Bbt_Preview') then GE1103R0.QuickRep1.PreviewModal
     //                                                 else GE1103R0.QuickRep1.Print;
     GE1103R0.Free;
end;

procedure TGE1103S0.RGp_workClick (Sender: TObject);
begin
     gbox_RqPrd.Visible := false;
     gbox_Rqno.Visible := false;

     case RGp_work.ItemIndex of
          0: gbox_RqPrd.Visible := true; {기간 별}
          1: gbox_Rqno.Visible := true; {번호 별}
     end;
end;

procedure TGE1103S0.BitBtn9Click (Sender: TObject);
begin
     //  GE1103R0.Free;

     //  release;
     //  GE1103S0 := nil;
     Close;
end;

procedure TGE1103S0.Bbt_QueryClick (Sender: TObject);
begin
     ShowWait (1);
     Application.ProcessMessages;

     with CDSet_cd do
     begin
          Close;
          with SQL do
          begin
               Clear;
               case RGp_work.ItemIndex of
                    0:
                         begin //기간 별
                              ADD ('SELECT                                                     ');
                              ADD ('   DMD_CLS,                                                 ');
                              ADD ('   DEPT_CD,                                                ');
                              ADD ('   YR,                                                      ');
                              ADD ('   SEQ,                                    ');
                              ADD ('   DMD_CLS||''-''||DEPT_CD||''-''||YR||''-''||convert(char, SEQ) DMD_NUM,        ');
                              ADD ('   RECE_DEPT_CD,                                            ');
                              ADD ('   DMD_DTE,                                                  ');
                              ADD ('   MTR_CNT                                           ');
                              ADD ('FROM GEREQCMT                                              ');
                              ADD ('WHERE DEPT_CD = ''' + ed_dept.Text + '''                       ');
                              ADD ('  AND DMD_DTE BETWEEN ''' + FormatDatetime ('yyyy-mm-dd', DTP_F.Date) + ''' AND ''' + FormatDatetime ('yyyy-mm-dd', DTP_T.Date) + ''' ');
                              ADD (' ORDER BY DMD_DTE,DMD_CLS,YR, SEQ                               ');
                         end;
                    1:
                         begin // 번호 별
                              ADD ('SELECT                                                     ');
                              ADD ('   DMD_CLS,                                                 ');
                              ADD ('   DEPT_CD,                                                ');
                              ADD ('   YR,                                                      ');
                              ADD ('   SEQ,                                               ');
                              ADD ('   DMD_CLS||''-''||DEPT_CD||''-''||YR||''-''||convert(char, SEQ) DMD_NUM,        ');
                              ADD ('   RECE_DEPT_CD,                                            ');
                              ADD ('   DMD_DTE,                                                  ');
                              ADD ('   MTR_CNT                                           ');
                              ADD ('FROM GEREQCMT                                              ');
                              ADD ('WHERE DMD_CLS = ''' + cbDMD_CLS.Text + '''                 ');
                              ADD ('  AND DEPT_CD = ''' + ed_dept.Text + '''                       ');
                              ADD ('  AND YR      = ''' + stc_sys.Text + '''                           ');
                              ADD ('  AND SEQ     BETWEEN convert(integer, ''' + Edit_seq_f.Text + ''') AND convert(integer, ''' + Edit_seq_t.Text + ''')         ');
                              //            ADD('  AND DMD_DTE BETWEEN '''+FormatDatetime(yyyy-mm-dd, DTP_F.Date)+''' AND FormatDatetime(yyyy-mm-dd, DTP_T.Date) ');
                              ADD (' ORDER BY DMD_DTE                                ');
                         end; //1 end;
               end; // case end
          end; // SQL end
          Open;
     end; // CDSET_cd end
     HideWait;
end;

procedure TGE1103S0.FormShow (Sender: TObject);
begin
     gbox_RqPrd.Visible := True;
     gbox_Rqno.Visible := False;
     DTP_F.Date := date;
     DTP_T.Date := date;
     ed_dept.SetFocus;

     RGp_work.SetFocus;
     StaticText1.Caption := GetDeptNm (ed_dept.Text);
end;

procedure TGE1103S0.FormCreate (Sender: TObject);
begin
  ed_dept.Text := s_WDeptCD;
  StaticText1.Caption := GetDeptNm(ed_dept.Text);

     //	s_DeptCD := GetDept(s_UserId);

     //  Bbt_Excel.Visible := false;
     //  ed_dept.Text        := '11';
     //  StaticText1.Caption := '성은정보';
end;

procedure TGE1103S0.ed_deptKeyDown (Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     if key = vk_return then
          StaticText1.Caption := GetDeptNm (ed_dept.Text);
end;

procedure TGE1103S0.ed_deptExit (Sender: TObject);
begin
     StaticText1.Caption := GetDeptNm (ed_dept.Text);
     stc_dept.Caption := ed_dept.Text;
     stc_sys.Text := FormatDateTime ('yyyy', Date);
end;

procedure TGE1103S0.FormKeyDown (Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     if key = vk_return then
          PostMessage (ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGE1103S0.ed_deptChange (Sender: TObject);
begin
     stc_dept.Caption := '';
     stc_sys.Text := '';
end;

procedure TGE1103S0.DS_CdDataChange (Sender: TObject; Field: TField);
begin
     with CDSet_Prd do
     begin
          Close;
          with SQL do
          begin
               Clear;
               ADD ('SELECT   A.DMD_CLS           DMD_CLS,            ');
               ADD ('         A.DEPT_CD           DEPT_CD,            ');
               ADD ('         A.ASSET_CLS         ASSET_CLS,            ');
               ADD ('         A.YR                YR,                 ');
               ADD ('         A.SEQ               SEQ,          ');
               ADD ('         A.MTR_CD            MTR_CD,             ');
               ADD ('         A.MTR_SUBCD         MTR_SUBCD,          ');
               ADD ('         B.MTR_NM_KOR        MTR_NM_KOR,         ');
               ADD ('         B.SZ                SZ,                 ');
               ADD ('         B.UNT               UNT,                ');
               ADD ('        A.DMD_QTY           DMD_QTY,      ');
               ADD ('         A.TOUT_ACCU_QTY     TOUT_ACCU_QTY ');
               ADD ('  FROM GEREQDET A, GEMTCDIT B                    ');
               ADD (' WHERE A.ASSET_CLS    = B.ASSET_CLS              ');
               ADD ('   AND A.MTR_CD       = B.MTR_CD                 ');
               ADD ('   AND A.MTR_SUBCD    = B.MTR_SUBCD              ');
               ADD ('   AND A.DMD_CLS      = ''' + CDSet_cd.FieldByName ('DMD_CLS').AsString + '''                ');
               ADD ('   AND A.DEPT_CD      = ''' + CDSet_cd.FieldByName ('DEPT_CD').AsString + '''                ');
               ADD ('   AND A.YR           = ''' + CDSet_cd.FieldByName ('YR').AsString + '''                    ');
               ADD ('   AND A.SEQ          = convert(integer, ''' + CDSet_cd.FieldByName ('SEQ').AsString + ''')         ');
          end;
          Open;
          DBGrid1.Columns[6].Title.Caption := '불출량';
          if CDSet_cd.FieldByname ('DMD_CLS').AsString = 'C' then
               DBGrid1.Columns[6].Title.Caption := '인수량';
     end;
end;

procedure TGE1103S0.CDSet_Prd_backupAfterOpen (DataSet: TDataSet);
begin

     with DM3 do
     begin
          CDDept.Open;
          if not CDDept.Locate ('DEPT_CD',
               CDSet_cd.FieldByName ('RECE_DEPT_CD').AsString, []) then
          begin
               CDSet_Prd.First;
               while not (CDSet_Prd.EOF) do
               begin
                    CDS_Unit.Close;
                    CDS_Unit.Parameters.ParamByName ('USE_DEPT_CD').Value
                         := CDSet_cd.FieldByName ('RECE_DEPT_CD').AsString;
                    CDS_Unit.Parameters.ParamByName ('ASSET_CLS').Value
                         := CDSet_Prd.FieldByName ('ASSET_CLS').AsString;
                    CDS_Unit.Parameters.ParamByName ('MTR_CD').Value
                         := CDSet_Prd.FieldByName ('MTR_CD').AsString;
                    CDS_Unit.Parameters.ParamByName ('MTR_SUBCD').Value
                         := CDSet_Prd.FieldByName ('MTR_SUBCD').AsString;
                    CDS_Unit.Open;

                    CDSet_Prd.Edit;
                    CDSet_Prd.FieldByName ('UNT').Value := CDS_Unit.FieldByName ('UNT').AsString;
                    //        CDSet_Prd.Post;
                    CDSet_Prd.Next;
               end;
          end;
          CDDept.Close;
     end;

end;

procedure TGE1103S0.FormDestroy (Sender: TObject);
begin
     GE1103S0 := nil;
end;

end.
