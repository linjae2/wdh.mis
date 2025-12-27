{==============================================================================
   화일이름 : GE3306T0.PAS
   작 성 일 :
   작 성 자 :
   화일설명 : 구매/재고 구매 외자관리 구매요구 진행 현황 조회
      수정이력 :
      수정일자 :
  P    수 정 자 :
      수정내역 :
 ==============================================================================}
unit GE3306T0;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   StdCtrls,
   ComCtrls,
   DBCtrls,
   Numedit,
   Db,
   Spin,
   Grids,
   DBGrids,
   Buttons,
   ExtCtrls,
   Dialogs,
   ADODB,
   Mask,
   dbcgrids;

type
   TGE3306S0 = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      Label8: TLabel;
      Label6: TLabel;
      Label22: TLabel;
      btnClose: TBitBtn;
      Panel3: TPanel;
      Panel4: TPanel;
      Label5: TLabel;
      Label10: TLabel;
      Label12: TLabel;
      spnYear: TSpinEdit;
      StaticText3: TStaticText;
      btnSearch: TBitBtn;
      DS1: TDataSource;
      edtSeq: TNumEdit;
      Panel5: TPanel;
      Label18: TLabel;
      dtpFrom: TDateTimePicker;
      dtpTo: TDateTimePicker;
      rdoNum: TRadioButton;
      rdoDate: TRadioButton;
      ed1: TEdit;
      gbx1: TGroupBox;
      Label3: TLabel;
      spb1: TSpeedButton;
      combx_Dept: TComboBox;
      stx_DeptNm: TStaticText;
      Combx_Deptnm: TComboBox;
      CDSet1: TADOQuery;
      CDSet1ASSET_CLS: TStringField;
      CDSet1BUY_NO: TStringField;
      CDSet1BUY_REQ_NO: TStringField;
      CDSet1DTE: TStringField;
      CDSet1MTR_NM_KOR: TStringField;
      CDSet1TOT_MONY: TBCDField;
      CDSet1BUD_AGRE_NO: TStringField;
      CDSet1ACPTNO: TStringField;
      CDSet1CNSLT_NO: TStringField;
      CDSet1CONT_NO: TStringField;
      CDSet1CONT_TOT_MONY: TBCDField;
      CDSet1ACCT_CD: TStringField;
      Memo1: TMemo;
      DBGrid1: TDBGrid;
      Bbt_Excel: TBitBtn;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure btnCloseClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure btnSearchClick(Sender: TObject);
      procedure rdoNumClick(Sender: TObject);
      procedure spb1Click(Sender: TObject);
      procedure combx_DeptChange(Sender: TObject);
      procedure combx_DeptKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure edtSeqKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormShow(Sender: TObject);
      procedure Combx_DeptnmClick(Sender: TObject);
      procedure combx_DeptKeyPress(Sender: TObject; var Key: Char);
      procedure combx_DeptExit(Sender: TObject);
      procedure FormActivate(Sender: TObject);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure Bbt_ExcelClick(Sender: TObject);
      procedure DBGrid1TitleClick(Column: TColumn);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE3306S0: TGE3306S0;

implementation

uses GE8206T0,
   GeFunc,
   DBT1,
   DBT0,
   GeWait,
   DBT2,
   GE8207T0;

{$R *.DFM}

procedure TGE3306S0.FormCreate(Sender: TObject);
begin
   dtpFrom.Date := Date;
   dtpTo.Date := Date;
   spnYear.Value := StrToInt(FormatDateTime('YYYY', Date));

   with DM2.CDS_Dept do
   begin
      if not (Active) then
         Open;

      First;
      while not EOF do
      begin
         combx_Dept.Items.Add(FieldbyName('DEPT_CD').AsString);
         combx_Deptnm.Items.Add(FieldbyName('DEPT_NM').AsString);
         Next;
      end;
   end;
end;

procedure TGE3306S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM2.CDS_Dept.Close;

   Action := caFree;
   GE3306S0 := nil;
end;

procedure TGE3306S0.btnCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE3306S0.btnSearchClick(Sender: TObject);
var
   ls_Seq: string;
begin
   ShowWait(1);
   try
      Application.ProcessMessages;

      ls_Seq := Trim(edtSeq.Text);
      if SameText(ls_Seq, '0') then
         ls_Seq := EmptyStr;

      with CDSet1 do
      begin
         Close;
         SQL.Clear;
         SQL.Text := SQL.Text
            + #13#10 +
            '  select C.ASSET_CLS                                                                                ASSET_CLS                     '
            + #13#10 +
            '        ,B.ACCT_CD                                                                                  ACCT_CD                       '
            + #13#10 +
            '        ,substring(A.BUY_NO,1,1)||''-''||rtrim(Str_replace(substring(A.BUY_NO,2,5),''-'',''''))                                   '
            + #13#10 +
            '                  ||''-''||substring(A.BUY_NO,7,4)||''-''||substring(A.BUY_NO,11,5)                 BUY_NO                        '
            + #13#10 +
            '        ,A.BUY_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ)                    BUY_REQ_NO                    '
            + #13#10 +
            '        ,A.DTE                                                                                      DTE                           '
            + #13#10 +
            '        ,C.MTR_NM_KOR || (case when A.MTR_CNT = 1 then null else ''외''||convert(varchar,A.MTR_CNT-1)||''건''  end)  MTR_NM_KOR   '
            + #13#10 +
            '        ,A.TOT_MONY                                                                                 TOT_MONY                      '
            + #13#10 +
            '        ,A.BUD_AGRE_NO                                                                              BUD_AGRE_NO                   '
            + #13#10 +
            '        ,A.ACPTNO                                                                                   ACPTNO                        '
            + #13#10 +
            '        ,A.CNSLT_NO                                                                                 CNSLT_NO                      '
            + #13#10 +
            '        ,A.CONT_NO                                                                                  CONT_NO                       '
            + #13#10 +
            '        ,A.CONT_TOT_MONY                                                                            CONT_TOT_MONY                 '
            + #13#10 +
            '   from GEBRDEST B                                                                                                                '
            + #13#10 +
            '      , GEMTCDIT C                                                                                                                '
            + #13#10 +
            '      ,  (select                                                                                                                  '
            + #13#10 +
            '                  A.DTE                                                                            DTE                            '
            + #13#10 +
            '                , A.BUY_CLS                                                                        BUY_CLS                        '
            + #13#10 +
            '                , A.DEPT_CD                                                                        DEPT_CD                        '
            + #13#10 +
            '                , A.YR                                                                             YR                             '
            + #13#10 +
            '                , A.SEQ                                                                            SEQ                            '
            + #13#10 +
            '                , A.BUY_NO                                                                         BUY_NO                         '
            + #13#10 +
            '                , A.ACPTNO                                                                         ACPTNO                         '
            + #13#10 +
            '                , A.BUD_AGRE_NO                                                                    BUD_AGRE_NO                    '
            + #13#10 +
            '                , B.ACCT_CD                                                                        ACCT_CD                        '
            + #13#10 +
            '                , B.CNSLT_NO                                                                       CNSLT_NO                       '
            + #13#10 +
            '                , B.BID_NO                                                                         BID_NO                         '
            + #13#10 +
            '                , C.CONT_SEND_CD||''-''||C.DEPT_CD||''-''||C.YR||''-''||convert(varchar,C.SEQ)           CONT_NO                  '
            + #13#10 +
            '                , min(B.LINE_NO)                                                                   LINE_NO                        '
            + #13#10 +
            '                , sum(B.MONY)                                                                      TOT_MONY                       '
            + #13#10 +
            '                , sum(C.MONY)                                                                      CONT_TOT_MONY                  '
            + #13#10 +
            '                , count(1)                                                                         MTR_CNT                        '
            + #13#10 +
            '              from GEBRCMST A,                                                                                                    '
            + #13#10 +
            '                   GEBRDEST B,                                                                                                    '
            + #13#10 +
            '                   GECDDETT C                                                                                                     '
            + #13#10 +
            '             where B.BUY_CLS    = A.BUY_CLS                                                                                       '
            + #13#10 +
            '               and B.DEPT_CD    = A.DEPT_CD                                                                                       '
            + #13#10 +
            '               and B.YR         = A.YR                                                                                            '
            + #13#10 +
            '               and B.SEQ        = A.SEQ                                                                                           ';

         if rdoDate.Checked then
         begin
            SQL.Text := SQL.Text
               + #13#10 +
               '               and ( rtrim(Str_replace(substring(A.BUY_NO,2,5),''-'','''')) = isnull(rtrim( ''' +
               combx_Dept.Text + ''' ),A.DEPT_CD)         '
               + #13#10 + '                    or  A.DEPT_CD  = isnull(rtrim( ''' + combx_Dept.Text +
               '''),A.DEPT_CD))                                                  '
               + #13#10 + '               and A.DTE between ''' + FormatDateTime('YYYY-MM-DD', dtpFrom.Date) +
               ''' and  ''' + FormatDateTime('YYYY-MM-DD', dtpTo.Date) + '''  ';
         end
         else
         begin
            SQL.Text := SQL.Text
               + #13#10 + '              and (  A.BUY_NO LIKE ''' + StaticText3.Caption + ConCatDept(ed1.Text) +
               IntToStr(spnYear.Value) + ls_Seq + '%''    '
               + #13#10 +
               '                   or                                                                                                             '
               + #13#10 +
               '                     A.BUY_CLS||A.DEPT_CD||Replicate(''-'', 5-Len(A.DEPT_CD))||A.YR||convert(varchar,A.SEQ) LIKE                     '
               + #13#10 + '                     ''' + StaticText3.Caption + ConCatDept(ed1.Text) +
               IntToStr(spnYear.Value) + ls_Seq + '%'')              ';
         end;

         SQL.Text := SQL.Text
            + #13#10 +
            '               and C.ACPTNO     =* A.ACPTNO                                                                                       '
            + #13#10 +
            '               and C.ASSET_CLS  =* B.ASSET_CLS                                                                                    '
            + #13#10 +
            '               and C.MTR_CD     =* B.MTR_CD                                                                                       '
            + #13#10 +
            '               and C.MTR_SUBCD  =* B.MTR_SUBCD                                                                                    '
            + #13#10 +
            '          group by    A.DTE                                                                                                       '
            + #13#10 +
            '                    , A.BUY_CLS                                                                                                   '
            + #13#10 +
            '                    , A.DEPT_CD                                                                                                   '
            + #13#10 +
            '                    , A.YR                                                                                                        '
            + #13#10 +
            '                    , A.SEQ                                                                                                       '
            + #13#10 +
            '                    , A.BUY_NO                                                                                                    '
            + #13#10 +
            '                    , A.ACPTNO                                                                                                    '
            + #13#10 +
            '                    , A.BUD_AGRE_NO                                                                                               '
            + #13#10 +
            '                    , B.ACCT_CD                                                                                                   '
            + #13#10 +
            '                    , B.CNSLT_NO                                                                                                  '
            + #13#10 +
            '                    , B.BID_NO                                                                                                    '
            + #13#10 +
            '                    , C.CONT_SEND_CD||''-''||C.DEPT_CD||''-''||C.YR||''-''||convert(varchar,C.SEQ)                                '
            + #13#10 +
            '          ) A                                                                                                                     '
            + #13#10 +
            ' where B.BUY_CLS = A.BUY_CLS                                                                                                      '
            + #13#10 +
            '   and B.DEPT_CD = A.DEPT_CD                                                                                                      '
            + #13#10 +
            '   and B.YR      = A.YR                                                                                                           '
            + #13#10 +
            '   and B.SEQ     = A.SEQ                                                                                                          '
            + #13#10 +
            '   and B.LINE_NO = A.LINE_NO                                                                                                      '
            + #13#10 +
            '   and C.ASSET_CLS = B.ASSET_CLS                                                                                                  '
            + #13#10 +
            '   and C.MTR_CD    = B.MTR_CD                                                                                                     '
            + #13#10 +
            '   and C.MTR_SUBCD = B.MTR_SUBCD                                                                                                  '
            + #13#10 +
            ' union all                                                                                                                        '
            + #13#10 +
            ' select C.ASSET_CLS                                                                                 ASSET_CLS                     '
            + #13#10 +
            '        ,B.ACCT_CD                                                                                  ACCT_CD                       '
            + #13#10 +
            '        ,A.BUY_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ)                    BUY_NO                        '
            + #13#10 +
            '        ,''''                                                                                       BUY_REQ_NO                    '
            + #13#10 +
            '        ,A.DTE                                                                                      DTE                           '
            + #13#10 +
            '        ,C.MTR_NM_KOR || (case when A.MTR_CNT = 1 then null else ''외''||convert(varchar,A.MTR_CNT-1)||''건''  end)  MTR_NM_KOR   '
            + #13#10 +
            '        ,A.TOT_MONY                                                                                 TOT_MONY                      '
            + #13#10 +
            '        ,A.BUD_AGRE_NO                                                                              BUD_AGRE_NO                   '
            + #13#10 +
            '        ,A.ACPTNO                                                                                   ACPTNO                        '
            + #13#10 +
            '        ,A.CNSLT_NO                                                                                 CNSLT_NO                      '
            + #13#10 +
            '        ,A.CONT_NO                                                                                  CONT_NO                       '
            + #13#10 +
            '        ,A.CONT_TOT_MONY                                                                            CONT_TOT_MONY                 '
            + #13#10 +
            '   from GEBRDEOT B                                                                                                                '
            + #13#10 +
            '      , GEMTCDIT C                                                                                                                '
            + #13#10 +
            '      ,  (select                                                                                                                  '
            + #13#10 +
            '                  A.DTE                                                                            DTE                            '
            + #13#10 +
            '                , A.BUY_CLS                                                                        BUY_CLS                        '
            + #13#10 +
            '                , A.DEPT_CD                                                                        DEPT_CD                        '
            + #13#10 +
            '                , A.YR                                                                             YR                             '
            + #13#10 +
            '                , A.SEQ                                                                            SEQ                            '
            + #13#10 +
            '                , ''''                                                                             ACPTNO                         '
            + #13#10 +
            '                , A.BUD_AGRE_NO                                                                    BUD_AGRE_NO                    '
            + #13#10 +
            '                , B.ACCT_CD                                                                        ACCT_CD                        '
            + #13#10 +
            '                , ''''                                                                             CNSLT_NO                       '
            + #13#10 +
            '                , ''''                                                                             BID_NO                         '
            + #13#10 +
            '                , ''''                                                                             CONT_NO                        '
            + #13#10 +
            '                , min(B.LINE_NO)                                                                   LINE_NO                        '
            + #13#10 +
            '                , sum(B.BUY_REQ_MONY)                                                              TOT_MONY                       '
            + #13#10 +
            '                , 0                                                                                CONT_TOT_MONY                  '
            + #13#10 +
            '                , count(1)                                                                         MTR_CNT                        '
            + #13#10 +
            '              from GEBRCMOT A,                                                                                                    '
            + #13#10 +
            '                   GEBRDEOT B                                                                                                     '
            + #13#10 +
            '             where B.BUY_CLS    = A.BUY_CLS                                                                                       '
            + #13#10 +
            '               and B.DEPT_CD    = A.DEPT_CD                                                                                       '
            + #13#10 +
            '               and B.YR         = A.YR                                                                                            '
            + #13#10 +
            '               and B.SEQ        = A.SEQ                                                                                           ';
         if rdoDate.Checked then
         begin
            SQL.Text := SQL.Text
               + #13#10 + '               and A.DEPT_CD  = isnull(rtrim( ''' + combx_Dept.Text +
               '''),A.DEPT_CD)                                                  '
               + #13#10 + '               and A.DTE between ''' + FormatDateTime('YYYY-MM-DD', dtpFrom.Date) +
               ''' and  ''' + FormatDateTime('YYYY-MM-DD', dtpTo.Date) + '''  ';
         end
         else
         begin
            SQL.Text := SQL.Text
               + #13#10 +
               '              and  A.BUY_CLS||A.DEPT_CD||Replicate(''-'', 5-Len(A.DEPT_CD))||A.YR||convert(varchar,A.SEQ) LIKE                      '
               + #13#10 + '                   ''' + StaticText3.Caption + ConCatDept(ed1.Text) + IntToStr(spnYear.Value)
               + ls_Seq + '%''                ';
         end;

         SQL.Text := SQL.Text
            + #13#10 +
            '               and A.SUM_BUY_NO  is null                                                                                          '
            + #13#10 +
            '          group by    A.DTE                                                                                                       '
            + #13#10 +
            '                    , A.BUY_CLS                                                                                                   '
            + #13#10 +
            '                    , A.DEPT_CD                                                                                                   '
            + #13#10 +
            '                    , A.YR                                                                                                        '
            + #13#10 +
            '                    , A.SEQ                                                                                                       '
            + #13#10 +
            '                    , A.BUD_AGRE_NO                                                                                               '
            + #13#10 +
            '                    , B.ACCT_CD                                                                                                   '
            + #13#10 +
            '          ) A                                                                                                                     '
            + #13#10 +
            ' where B.BUY_CLS = A.BUY_CLS                                                                                                      '
            + #13#10 +
            '   and B.DEPT_CD = A.DEPT_CD                                                                                                      '
            + #13#10 +
            '   and B.YR      = A.YR                                                                                                           '
            + #13#10 +
            '   and B.SEQ     = A.SEQ                                                                                                          '
            + #13#10 +
            '   and B.LINE_NO = A.LINE_NO                                                                                                      '
            + #13#10 +
            '   and C.ASSET_CLS = B.ASSET_CLS                                                                                                  '
            + #13#10 +
            '   and C.MTR_CD    = B.MTR_CD                                                                                                     '
            + #13#10 +
            '   and C.MTR_SUBCD = B.MTR_SUBCD                                                                                                  '
            + #13#10 +
            ' order by DTE, BUY_NO, BUY_REQ_NO                                                                                                 ';

         SQLWriter(CDSet1);
         Open;
      end;
   finally
      HideWait();
   end;
end;

procedure TGE3306S0.rdoNumClick(Sender: TObject);
var
   bSelect: Boolean;
begin
   bSelect := (TRadioButton(Sender).Name = 'rdoNum') and (TRadioButton(Sender).Checked);
   Panel4.Visible := bSelect;
   Panel5.Visible := not (bSelect);

   CDSet1.Close;

end;

procedure TGE3306S0.spb1Click(Sender: TObject);
begin
   Application.CreateForm(TGE8206S0, GE8206S0);
   //GE8206S0.ShowModal;
   GE8206S0.Show;
   combx_Dept.Text := sDeptCd;
   ed1.Text := sDeptCd;
   stx_DeptNm.Caption := sDeptNm;
end;

procedure TGE3306S0.combx_DeptChange(Sender: TObject);
begin
   ed1.Text := combx_Dept.Text;
end;

procedure TGE3306S0.combx_DeptKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      stx_DeptNm.Caption := GetDeptNm(combx_Dept.Text);

end;

procedure TGE3306S0.edtSeqKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      btnSearchClick(Sender);
end;

procedure TGE3306S0.FormShow(Sender: TObject);
begin
   if sDeptCd <> '' then
   begin
      combx_Dept.text := sDeptCd;
      ed1.Text := sDeptCd;
   end
   else
   begin
      combx_Dept.text := s_DeptCD;
      ed1.Text := s_DeptCd;
   end;
   combx_DeptExit(Sender);
   combx_Dept.SetFocus;
end;

procedure TGE3306S0.Combx_DeptnmClick(Sender: TObject);
begin
   Combx_Dept.itemindex := Combx_Deptnm.itemindex;
   stx_deptnm.caption := Combx_Deptnm.Text;
   ed1.Text := Combx_Dept.Text;
end;

procedure TGE3306S0.combx_DeptKeyPress(Sender: TObject; var Key: Char);
begin
   combx_DeptExit(Sender);
end;

procedure TGE3306S0.combx_DeptExit(Sender: TObject);
begin
   stx_DeptNm.Caption := GetDeptNm(Combx_Dept.Text);
end;

procedure TGE3306S0.FormActivate(Sender: TObject);
begin
   if sDeptCd <> '' then
   begin
      combx_Dept.text := sDeptCd;
      ed1.Text := sDeptCd;
   end
   else
   begin
      combx_Dept.text := s_DeptCD;
      ed1.Text := s_DeptCd;
   end;
   stx_DeptNm.Caption := sDeptNm;
end;

procedure TGE3306S0.CDSet1CalcFields(DataSet: TDataSet);
begin
   //2005-01-04 해당계약건의 자산구분으로 표시되지 않고 첫번째 행것으로 표시되던 오류 수정
   if CDSet1.FieldByName('B_ASSET_CLS').AsString = '1' then
      CDSet1.FieldByName('ASSET_CLS').AsString := '재고자산'
   else if CDSet1.FieldByName('B_ASSET_CLS').AsString = '2' then
      CDSet1.FieldByName('ASSET_CLS').AsString := '유형자산'
   else if CDSet1.FieldByName('B_ASSET_CLS').AsString = '3' then
      CDSet1.FieldByName('ASSET_CLS').AsString := '부외자산'
   else if CDSet1.FieldByName('B_ASSET_CLS').AsString = '4' then
      CDSet1.FieldByName('ASSET_CLS').AsString := '직접비용';
end;

procedure TGE3306S0.Bbt_ExcelClick(Sender: TObject);
begin
   if CDSet1.RecordCount > 0 then
      CDSToExcel(CDSet1)
         ///QryToExcel(CDSet1, 1, '');
end;

procedure TGE3306S0.DBGrid1TitleClick(Column: TColumn);
begin
   DBGridSort(Column);
end;

end.

