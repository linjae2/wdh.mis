//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7161S - 건별주요자산조회)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7161T;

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
   StdCtrls,
   DBCtrls,
   ExtCtrls,
   Db,
   ADODB,
   Buttons,
   ComCtrls,
   Mask,
   Variants,
   Numedit,
   ShellAPI,
   ComObj;

type
   TGC7161S = class(TForm)
      Panel1 : TPanel;
      Panel3 : TPanel;
      BitBtnEnd : TBitBtn;
      Bbt_Preview : TBitBtn;
      Bbt_Print : TBitBtn;
      Label4 : TLabel;
      Label3 : TLabel;
      Label5 : TLabel;
      Label7 : TLabel;
      DBLCBoxCUFA : TDBLookupComboBox;
      cbo_acct : TComboBox;
      med_mdte_f : TMaskEdit;
      dtp_f : TDateTimePicker;
      med_mdte_t : TMaskEdit;
      dtp_t : TDateTimePicker;
      rg_GroupCondition : TRadioGroup;
      bbtnDateSelector : TBitBtn;
      procedure BitBtnEndClick(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure dtp_fChange(Sender : TObject);
      procedure dtp_tChange(Sender : TObject);
      procedure bbtnDateSelectorClick(Sender : TObject);
   private
      { Private declarations }
      TempStringLst : TStringList;
      procedure pc_AddTitle(DataSet : TADOQuery);
      procedure pc_PutData(DataSet : TADOQuery);
   public
      { Public declarations }
   end;

var
   GC7161S : TGC7161S;

implementation

uses GC7DMT,
   mUtils,
   GCCommon,
   GC7161T1;                                      //GC7340T1,

{$R *.DFM}

//------------------------------------------------------------------------------

procedure TGC7161S.pc_AddTitle(DataSet : TADOQuery);
var
   i : Integer;
   sAdd : string;
begin
   TempStringLst := TStringList.Create;
   with DataSet do
   begin
      sAdd := '';
      for i := 0 to (FieldCount - 1) do
      begin
         sAdd := sAdd + (Fields[i].DisplayLabel) + #9;
      end;
      TempStringLst.Add(sAdd);
   end;
end;

//------------------------------------------------------------------------------

procedure TGC7161S.pc_PutData(DataSet : TADOQuery);
var
   i, j : Integer;
   sData : string;
   index : Integer;
begin
   with DataSet do
   begin
      First;

      for j := 0 to (RecordCount - 1) do
      begin
         sData := '';
         for i := 0 to (FieldCount - 1) do
         begin
            if Fields[i].Size = 0 then
               sData := sData + (Fields[i].AsString) + #9
            else
            begin
               index := pos('"', Fields[i].AsString);
               if index > 0 then
                  sData := sData + (Fields[i].AsString) + #9
               else
                  sData := sData + '="' + (Fields[i].AsString) + '"' + #9;
            end;
         end;
         TempStringLst.Add(SData);
         Next;
      end;
   end;

   try
      TempStringLst.SaveToFile('자산분류작업' + '.xls');
      MessageDlg('엑셀파일로 저장하였습니다.!!', mtInformation, [mbOK], 0);
   except
      MessageDlg('저장중 에러가 발생했습니다.!!', mtError, [mbOK], 0);
      Exit;
   end;
end;

procedure TGC7161S.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7161S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7161S := nil;
end;

procedure TGC7161S.Bbt_PreviewClick(Sender : TObject);
var
   sAcctcd, sAcqdte1, sAcqdte2 : string;
   //  sAcqPrc1, sAcqPrc2 : Double;

begin
   // 관리부서
   if Length(DBLCBoxCUFA.Text) = 0 then
   begin
      exit;
   end;
   try
      // 취득일자
      if med_mdte_f.Text = '    -  -  ' then
         sAcqdte1 := '00000000'
      else
         sAcqdte1 := copy(med_mdte_f.Text, 1, 4) + copy(med_mdte_f.Text, 6, 2) + copy(med_mdte_f.Text, 9, 2);
      if med_mdte_t.Text = '    -  -  ' then
         sAcqdte2 := '99991231'
      else
         sAcqdte2 := copy(med_mdte_t.Text, 1, 4) + copy(med_mdte_t.Text, 6, 2) + copy(med_mdte_t.Text, 9, 2);
      // 계정코드
      sAcctcd := Trim(cbo_acct.Text);
      Screen.Cursor := crHourGlass;
      GC7161S1 := TGC7161S1.Create(Application);
      with GC7161S1 do
      begin
         CDSet1.Active := False;
         with CDSet1 do
         begin
            (*계약 건별고정자산명세  GC7161S0, GC7161S1*)
            SQL.Clear;
            SQL.Text := ' select ';

            if rg_GroupCondition.ItemIndex = 1 then
               SQL.Text := SQL.Text + ' A.MGTNO MGTNO, ';

            SQL.Text := SQL.Text
               + ' substring(B.CONT_NO,1,1) || ''-'' || rtrim(Str_Replace(substring(B.CONT_NO,2,5),''-'','''')) || ''-'' || substring(B.CONT_NO,7,4) || ''-'' || convert(varchar,convert(int,substring(B.CONT_NO,11,5))) CONT_NO ' + #13
               + ' ,B.ACCT_CD    ACCT_CD       ' + #13
               + ' ,D.ACCT_NM    ACCT_NM       ' + #13
               + ' , max(distinct(case when B.SEQNO=1 or B.CAPITALNO > 0 then B.MODEL_NM else null end)) MODEL_NM      ' + #13
               + ' ,count(distinct(case when B.SEQNO=1 or B.CAPITALNO > 0 then B.MODEL_NM else null end)) MODEL_COUNT     ' + #13
               + ' ,count(1)  ACQ_QTY    ' + #13
               + ' ,B.ACQ_DTE ACQ_DTE    ' + #13
               + ' ,sum(B.ACQ_PRC)  ACQ_PRC    ' + #13
               + ' ,B.VENDOR_CD   VENDOR_CD  ' + #13
               + ' ,C.VENDOR_NM   VENDOR_NM  ' + #13
               + '  from GCFXASDT B, GCFXASTT A, GEVNDIFT C, GCCACCTT D  ' + #13
               + ' where B.ACCT_CD = isnull(rtrim( ''' + sAcctcd + ''' ), B.ACCT_CD ) ' + #13
               + '  and B.ACQ_DTE between isnull(rtrim( ''' + sAcqdte1 + ''' ), B.ACQ_DTE) ' + #13
               + ' and isnull(rtrim( ''' + sAcqdte2 + ''' ), B.ACQ_DTE) ' + #13
               + '  and A.MGTNO = B.MGTNO ' + #13
               + '  and A.ASSET_SENTA_DEPT = ''' + VarToStr(DBLCBoxCUFA.KeyValue) + '''       ' + #13
               + '  and C.VENDOR_CD =* B.VENDOR_CD    ' + #13
               + '  and D.ACCT_CD  = B.ACCT_CD ' + #13
               + '  and ISNULL(RTRIM(B.DEAL_YN),''N'') = ''N'' ' + #13
               + '  and RTRIM(B.DEAL_DTE) IS NULL ' + #13
               + ' group by B.ACCT_CD    ' + #13
               + '  ,D.ACCT_NM    ' + #13
               + '  ,B.ACQ_DTE    ' + #13
               + '  ,substring(B.CONT_NO,1,1) || ''-'' || rtrim(Str_Replace(substring(B.CONT_NO,2,5),''-'','''')) || ''-'' || substring(B.CONT_NO,7,4) || ''-'' || convert(varchar,convert(int,substring(B.CONT_NO,11,5)))  ' + #13
               + '  ,B.VENDOR_CD   ' + #13
               + '  ,C.VENDOR_NM   ' + #13;

            if rg_GroupCondition.ItemIndex = 1 then
               SQL.Text := SQL.Text + ' ,A.MGTNO ';

            SQLWriter(CDSet1);

            Open;
         end;

         Screen.Cursor := crDefault;
         if CDSet1.RecordCount < 1 then
         begin
            MessageDlgTimer('자료가 없습니다.');
            Exit;
         end;

         QRLabel9.Caption := GC7161S.DBLCBoxCUFA.Text;
      end;
      if TBitBtn(Sender).Name = 'Bbt_Preview' then
         GC7161S1.QuickRep1.Preview
      else
         GC7161S1.QuickRep1.Print;

   finally
      if GC7161S1 <> nil then
         GC7161S1.Free;
   end;
end;
//------------------------------------------------------------------------------

procedure TGC7161S.DBLCBoxCUFAClick(Sender : TObject);
begin
   with GC7DMS.CDSET_ACC do
   begin
      Active := False;
      Close;
      Sql.Clear;
      Sql.Add(' Select	ACCT_CD ');
      Sql.Add(' From  GCFXMGDT ');
      Sql.Add(' where (VALID is null OR VALID = ''Y'')  ');
      Sql.Add('   And (COST_UNT like :ICOST_UNT) ');
      Sql.Add(' Order by ACCT_CD ');
      Parameters.ParamByName('ICOST_UNT').Value := DBLCBoxCUFA.KeyValue + '%';
      Active := True;
      First;
      cbo_acct.Clear;
      while not EOF do
      begin
         cbo_acct.Items.Add(FieldbyName('ACCT_CD').AsString);
         Next;
      end;
   end;
end;

procedure TGC7161S.FormShow(Sender : TObject);
begin
   dtp_f.Date := Date;
   dtp_t.Date := Date;
   //  DBLCBoxCUFA.KeyValue := gUserDept;
   //  DBLCBoxCUFAClick(Sender);

     // 부서설정
   GC7DMS.pc_CDSetCU_pro;
   // lookup 필드설정
   GC7DMS.pc_CDSet_pro('119', GC7DMS.CDSet19);
   //  자산관리부서 설정
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;

   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);

   // 자산관리 부서해당 계정코드 설정
   DBLCBoxCUFAClick(Sender);
end;

procedure TGC7161S.dtp_fChange(Sender : TObject);
begin
   med_mdte_f.Text := DateToStr(dtp_f.Date);
end;

procedure TGC7161S.dtp_tChange(Sender : TObject);
begin
   med_mdte_t.Text := DateToStr(dtp_t.Date);
end;

procedure TGC7161S.bbtnDateSelectorClick(Sender : TObject);
begin
   getSearchDateRange(self.dtp_F, self.dtp_T);

   med_mdte_f.Text := DateToStr(dtp_f.Date);
   med_mdte_t.Text := DateToStr(dtp_t.Date);
end;

end.
