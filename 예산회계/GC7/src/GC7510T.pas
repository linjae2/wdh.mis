unit GC7510T;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Variants,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   StdCtrls,
   Buttons,
   ExtCtrls,
   ComCtrls,
   DBCtrls;

type
   TGC7510S = class(TForm)
      Panel3 : TPanel;
      BitBtnEnd : TBitBtn;
      Bbt_Preview : TBitBtn;
      Bbt_Print : TBitBtn;
      Panel1 : TPanel;
      Label5 : TLabel;
      dtp_f : TDateTimePicker;
      Label7 : TLabel;
      dtp_t : TDateTimePicker;
      rgASSET_CLS : TRadioGroup;
      rgDEAL_CTNT_CD : TRadioGroup;
      bbtnDateSelector : TBitBtn;
      rgPaperKind : TRadioGroup;
      Label4 : TLabel;
      DBLCBoxCUFA : TDBLookupComboBox;
      Label1 : TLabel;
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure BitBtnEndClick(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure FormCreate(Sender : TObject);
      procedure bbtnDateSelectorClick(Sender : TObject);
      procedure FormShow(Sender : TObject);
   private
      { Private declarations }
      procedure ReportOfA4(Sender : TObject);
      procedure ReportOfB4(Sender : TObject);
   public
      { Public declarations }
   end;

var
   GC7510S : TGC7510S;

implementation

uses
   mUtils,
   GC7510T1,
   GCCommon,
   GC7510T2,
   GC7DMT;

{$R *.dfm}

procedure TGC7510S.ReportOfB4(Sender : TObject);
var
   ls_MgDeptCD : string;
begin
   GC7510S1 := TGC7510S1.Create(Application);
   try
      with GC7510S1 do
      begin
         CDSet1.SQL.Clear;
         CDSet1.Close;

         // A.DEAL_CTNT_CD = 1          ' (*폐기*)

         ls_MgDeptCD := Trim(DBLCBoxCUFA.ListSource.DataSet.FieldByName('COST_UNT').AsString);

         CDSet1.SQL.Text := ' select ASSET_OPER_DEPT                                                                 ' + #13
            + '       ,DEPT_NM                                                                         ' + #13
            + '       ,max(case when ACCT_CD = ''11325'' then CNT     else 0 end)   CNT_11325          ' + #13
            + '       ,max(case when ACCT_CD = ''11325'' then ACQ_PRC else 0 end)   ACQ_PRC_11325      ' + #13
            + '       ,max(case when ACCT_CD = ''11341'' then CNT     else 0 end)   CNT_11341          ' + #13
            + '       ,max(case when ACCT_CD = ''11341'' then ACQ_PRC else 0 end)   ACQ_PRC_11341      ' + #13
            + '       ,max(case when ACCT_CD = ''12322'' then CNT     else 0 end)   CNT_12322          ' + #13
            + '       ,max(case when ACCT_CD = ''12322'' then ACQ_PRC else 0 end)   ACQ_PRC_12322      ' + #13
            + '       ,max(case when ACCT_CD = ''12330'' then CNT     else 0 end)   CNT_12330          ' + #13
            + '       ,max(case when ACCT_CD = ''12330'' then ACQ_PRC else 0 end)   ACQ_PRC_12330      ' + #13
            + '       ,max(case when ACCT_CD = ''12340'' then CNT     else 0 end)   CNT_12340          ' + #13
            + '       ,max(case when ACCT_CD = ''12340'' then ACQ_PRC else 0 end)   ACQ_PRC_12340      ' + #13
            + '       ,max(case when ACCT_CD = ''12350'' then CNT     else 0 end)   CNT_12350          ' + #13
            + '       ,max(case when ACCT_CD = ''12350'' then ACQ_PRC else 0 end)   ACQ_PRC_12350      ' + #13
            + '       ,max(case when ACCT_CD = ''12380'' then CNT     else 0 end)   CNT_12380          ' + #13
            + '       ,max(case when ACCT_CD = ''12380'' then ACQ_PRC else 0 end)   ACQ_PRC_12380      ' + #13
            + '       ,max(case when ACCT_CD = ''12390'' then CNT     else 0 end)   CNT_12390          ' + #13
            + '       ,max(case when ACCT_CD = ''12390'' then ACQ_PRC else 0 end)   ACQ_PRC_12390      ' + #13
            + '       ,max(case when ACCT_CD = ''12410'' then CNT     else 0 end)   CNT_12410          ' + #13
            + '       ,max(case when ACCT_CD = ''12410'' then ACQ_PRC else 0 end)   ACQ_PRC_12410      ' + #13
            + '       ,max(case when ACCT_CD = ''12370'' then CNT     else 0 end)   CNT_12370          ' + #13
            + '       ,max(case when ACCT_CD = ''12370'' then ACQ_PRC else 0 end)   ACQ_PRC_12370      ' + #13
            + '       ,max(case when ACCT_CD = ''12360'' then CNT     else 0 end)   CNT_12360          ' + #13
            + '       ,max(case when ACCT_CD = ''12360'' then ACQ_PRC else 0 end)   ACQ_PRC_12360      ' + #13
            + ' from (                                                                                 ' + #13
            + ' select B.ASSET_OPER_DEPT            ASSET_OPER_DEPT                                    ' + #13
            + '       ,C.DEPT_NM                    DEPT_NM                                            ' + #13
            + '       ,A.ACCT_CD                    ACCT_CD                                            ' + #13
            + '       ,count( distinct B.MGTNO)     CNT                                                ' + #13
            + '       ,sum(A.ACQ_PRC)               ACQ_PRC                                            ' + #13
            + '   from GCFXASDT A, GCFXASTT B, CCDEPART C                                              ' + #13
            + '  where A.DEAL_DTE between ''' + FormatDateTime('YYYYMMDD', dtp_f.Date) + '''           ' + #13
            + '                       and ''' + FormatDateTime('YYYYMMDD', dtp_t.Date) + '''           ' + #13
            + '    and A.DEAL_CTNT_CD > ''0''                                                          ' + #13
            + '    and B.MGTNO    = A.MGTNO                                                            ' + #13
            + '    and C.DEPT_CD  = B.ASSET_OPER_DEPT                                                  ' + #13
            + '    AND A.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT  WHERE COST_UNT LIKE ''' + ls_MgDeptCD + '%'') ' + #13;

         if SameText(ls_MgDeptCD, EmptyStr) then
            qrlbl_mgdept.Caption := '관리부서 : 전체'
         else
            qrlbl_mgdept.Caption := '관리부서 : ' + DBLCBoxCUFA.Text;

         if rgDEAL_CTNT_CD.ItemIndex = 1 then     //폐기예정이면 DEAL_YN3이 'Y'가 아닌자료만...
         begin
            CDSet1.SQL.Text := CDSet1.SQL.Text
               + '    and A.DEAL_YN3 <> ''Y''                                                              ' + #13;
         end;

         CDSet1.SQL.Text := CDSet1.SQL.Text
            + ' group by B.ASSET_OPER_DEPT, C.DEPT_NM, A.ACCT_CD ) KK                                  ' + #13
            + ' group by ASSET_OPER_DEPT,DEPT_NM                                                       ' + #13;

         SQLWriter(CDSet1);

         CDSet1.Open;
         if CDSet1.RecordCount = 0 then
         begin
            MessageDlgTimer('자료가 없습니다.');
            Exit;
         end;

         qrlbl_ASSET_CLS.Caption := rgASSET_CLS.Items.Text;
         if rgASSET_CLS.ItemIndex = 0 then        //고정자산
         begin
            qrTitle2.Enabled := False;
            qrDetail2.Enabled := False;
            qrSummary2.Enabled := False;
         end
         else
         begin                                    //부외자산
            qrTitle1.Enabled := False;
            qrDetail1.Enabled := False;
            qrSummary1.Enabled := False;
         end;
         qrlbl_Title.Caption := FormatDateTime('YYYY', dtp_t.Date) + qrlbl_Title.Caption;

         if Sender = Bbt_Preview then
            QuickRep1.Preview
         else
            QuickRep1.Print;
      end;
   finally
      GC7510S1.Free;
   end;
end;

procedure TGC7510S.ReportOfA4(Sender : TObject);
var
   ls_MgDeptCD : string;
begin
   GC7510S2 := TGC7510S2.Create(Application);
   try
      with GC7510S2 do
      begin
         CDSet1.SQL.Clear;
         CDSet1.Close;

         // A.DEAL_CTNT_CD = 1          ' (*폐기*)

         ls_MgDeptCD := Trim(DBLCBoxCUFA.ListSource.DataSet.FieldByName('COST_UNT').AsString);

         CDSet1.SQL.Text := ' select ASSET_OPER_DEPT                                                   ' + #13
            + '       ,DEPT_NM                                                                         ' + #13
            + '       ,max(case when ACCT_CD = ''11325'' then CNT     else 0 end)   CNT_11325          ' + #13
            + '       ,max(case when ACCT_CD = ''11325'' then ACQ_PRC else 0 end)   ACQ_PRC_11325      ' + #13
            + '       ,max(case when ACCT_CD = ''11341'' then CNT     else 0 end)   CNT_11341          ' + #13
            + '       ,max(case when ACCT_CD = ''11341'' then ACQ_PRC else 0 end)   ACQ_PRC_11341      ' + #13
            + '       ,max(case when ACCT_CD = ''12322'' then CNT     else 0 end)   CNT_12322          ' + #13
            + '       ,max(case when ACCT_CD = ''12322'' then ACQ_PRC else 0 end)   ACQ_PRC_12322      ' + #13
            + '       ,max(case when ACCT_CD = ''12330'' then CNT     else 0 end)   CNT_12330          ' + #13
            + '       ,max(case when ACCT_CD = ''12330'' then ACQ_PRC else 0 end)   ACQ_PRC_12330      ' + #13
            + '       ,max(case when ACCT_CD = ''12340'' then CNT     else 0 end)   CNT_12340          ' + #13
            + '       ,max(case when ACCT_CD = ''12340'' then ACQ_PRC else 0 end)   ACQ_PRC_12340      ' + #13
            + '       ,max(case when ACCT_CD = ''12350'' then CNT     else 0 end)   CNT_12350          ' + #13
            + '       ,max(case when ACCT_CD = ''12350'' then ACQ_PRC else 0 end)   ACQ_PRC_12350      ' + #13
            + '       ,max(case when ACCT_CD = ''12380'' then CNT     else 0 end)   CNT_12380          ' + #13
            + '       ,max(case when ACCT_CD = ''12380'' then ACQ_PRC else 0 end)   ACQ_PRC_12380      ' + #13
            + '       ,max(case when ACCT_CD = ''12390'' then CNT     else 0 end)   CNT_12390          ' + #13
            + '       ,max(case when ACCT_CD = ''12390'' then ACQ_PRC else 0 end)   ACQ_PRC_12390      ' + #13
            + '       ,max(case when ACCT_CD = ''12410'' then CNT     else 0 end)   CNT_12410          ' + #13
            + '       ,max(case when ACCT_CD = ''12410'' then ACQ_PRC else 0 end)   ACQ_PRC_12410      ' + #13
            + '       ,max(case when ACCT_CD = ''12370'' then CNT     else 0 end)   CNT_12370          ' + #13
            + '       ,max(case when ACCT_CD = ''12370'' then ACQ_PRC else 0 end)   ACQ_PRC_12370      ' + #13
            + '       ,max(case when ACCT_CD = ''12360'' then CNT     else 0 end)   CNT_12360          ' + #13
            + '       ,max(case when ACCT_CD = ''12360'' then ACQ_PRC else 0 end)   ACQ_PRC_12360      ' + #13
            + ' from (                                                                                 ' + #13
            + ' select B.ASSET_OPER_DEPT            ASSET_OPER_DEPT                                    ' + #13
            + '       ,C.DEPT_NM                    DEPT_NM                                            ' + #13
            + '       ,A.ACCT_CD                    ACCT_CD                                            ' + #13
            + '       ,count( distinct B.MGTNO)     CNT                                                ' + #13
            + '       ,sum(A.ACQ_PRC)               ACQ_PRC                                            ' + #13
            + '   from GCFXASDT A, GCFXASTT B, CCDEPART C                                              ' + #13
            + '  where A.DEAL_DTE between ''' + FormatDateTime('YYYYMMDD', dtp_f.Date) + '''           ' + #13
            + '                       and ''' + FormatDateTime('YYYYMMDD', dtp_t.Date) + '''           ' + #13
            + '    and A.DEAL_CTNT_CD > ''0''                                                          ' + #13
            + '    and B.MGTNO    = A.MGTNO                                                            ' + #13
            + '    and C.DEPT_CD  = B.ASSET_OPER_DEPT                                                  ' + #13
            + '    AND A.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT  WHERE COST_UNT LIKE ''' + ls_MgDeptCD + '%'') ' + #13;

         {
         + '    and A.DEAL_CTNT_CD = ''1''                                                          ' + #13
         // 처분내역 필드에 대한 구분코드와 의미.
         113	1	폐기
         113	2	매각
         113	3	망실
         113	4	자폐
         113	5	양여
         113	6	착오
         113	7	취소
         113	9	기타
         }

         if SameText(ls_MgDeptCD, EmptyStr) then
            qrlbl_mgdept.Caption := '관리부서 : 전체'
         else
            qrlbl_mgdept.Caption := '관리부서 : ' + DBLCBoxCUFA.Text;

         if rgDEAL_CTNT_CD.ItemIndex = 1 then     //폐기예정이면 DEAL_YN3이 'Y'가 아닌자료만...
         begin
            CDSet1.SQL.Text := CDSet1.SQL.Text
               + '    and A.DEAL_YN3 <> ''Y''                                                              ' + #13;
         end;

         CDSet1.SQL.Text := CDSet1.SQL.Text
            + ' group by B.ASSET_OPER_DEPT, C.DEPT_NM, A.ACCT_CD ) KK                                  ' + #13
            + ' group by ASSET_OPER_DEPT,DEPT_NM                                                       ' + #13;

         SQLWriter(CDSet1);

         CDSet1.Open;
         if CDSet1.RecordCount = 0 then
         begin
            MessageDlgTimer('자료가 없습니다.');
            Exit;
         end;

         qrlbl_ASSET_CLS.Caption := rgASSET_CLS.Items.Text;
         if rgASSET_CLS.ItemIndex = 0 then        //고정자산
         begin
            qrTitle2.Enabled := False;
            qrDetail2.Enabled := False;
            qrSummary2.Enabled := False;
         end
         else
         begin                                    //부외자산
            qrTitle1.Enabled := False;
            qrDetail1.Enabled := False;
            qrSummary1.Enabled := False;
         end;
         qrlbl_Title.Caption := FormatDateTime('YYYY', dtp_t.Date) + qrlbl_Title.Caption;

         if Sender = Bbt_Preview then
            QuickRep1.Preview
         else
            QuickRep1.Print;
      end;
   finally
      GC7510S2.Free;
   end;
end;

procedure TGC7510S.Bbt_PreviewClick(Sender : TObject);
begin
   if rgPaperKind.ItemIndex = 0 then
      ReportOfA4(Sender)
   else
      ReportOfB4(Sender);
end;

procedure TGC7510S.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7510S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := caFree;
end;

procedure TGC7510S.FormCreate(Sender : TObject);
begin
   dtp_f.Date := Date;
   dtp_t.Date := Date;
end;

procedure TGC7510S.bbtnDateSelectorClick(Sender : TObject);
begin
   getSearchDateRange(dtp_f, dtp_t);
end;

procedure TGC7510S.FormShow(Sender : TObject);
begin

   //  자산관리부서 설정
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;

end;

end.
