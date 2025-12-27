//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7110SR = 폐기매각조서(관리부서용))
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7110TR;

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
   Buttons,
   ExtCtrls,
   ComCtrls,
   Db,
   DBCtrls,
   ADODB;

type
   TGC7110SR = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      BitBtn1 : TBitBtn;
      Bbt_Preview : TBitBtn;
      Bbt_Print : TBitBtn;
      rg1 : TRadioGroup;
      Panel5 : TPanel;
      dtp_f : TDateTimePicker;
      dtp_t : TDateTimePicker;
      Label3 : TLabel;
      Label4 : TLabel;
      rg2 : TRadioGroup;
      Label1 : TLabel;
      ed_dept : TEdit;
      DBLCBoxCU : TDBLookupComboBox;
      Label2 : TLabel;
      ed_mgtdept : TEdit;
      st_mgtdeptnm : TStaticText;
      Label5 : TLabel;
      Edit1 : TEdit;
      Edit2 : TEdit;
      Label6 : TLabel;
      CDS : TADOQuery;
      CDSMGTNO : TStringField;
      CDSACCT_CD : TStringField;
      CDSACCT_NM : TStringField;
      CDSMODEL_NM : TStringField;
      CDSSZ : TStringField;
      CDSUNT : TStringField;
      CDSACQ_DTE : TStringField;
      CDSACQ_PRC : TFloatField;
      CDSASSET_OPER_DEPT : TStringField;
      CDSDEPT_NM : TStringField;
      CDSENDUYR : TStringField;
      CDSDEAL_DTE : TStringField;
      CDSDEAL_MONY : TFloatField;
      CDSPRE_DPRC_SUM : TFloatField;
      CDSDPRC01 : TFloatField;
      CDSDPRC02 : TFloatField;
      CDSDPRC03 : TFloatField;
      CDSDPRC04 : TFloatField;
      CDSDPRC05 : TFloatField;
      CDSDPRC06 : TFloatField;
      CDSDPRC07 : TFloatField;
      CDSDPRC08 : TFloatField;
      CDSDPRC09 : TFloatField;
      CDSDPRC10 : TFloatField;
      CDSDPRC11 : TFloatField;
      CDSDPRC12 : TFloatField;
      CDSQTY : TFloatField;
      CDSREMAIN : TFloatField;
      CDSSSUM : TFloatField;
      CDSBENEFIT : TFloatField;
      CDSca_remain : TFloatField;
      CDSca_ssum : TFloatField;
      CDSca_benefit : TFloatField;
      Label7 : TLabel;
      st_fisyr : TEdit;
      UpDown2 : TUpDown;
      CDSJUNK_NO : TStringField;
      CDSREASON : TStringField;
      CDSDEAL_RQ_DTE : TStringField;
      bbtnDateSelector : TBitBtn;
      bbt_GWApprove : TBitBtn;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure BitBtn1Click(Sender : TObject);
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure rg1Click(Sender : TObject);
      procedure ed_deptKeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxCUClick(Sender : TObject);
      procedure DBLCBoxCUKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure DBLCBoxCUKeyPress(Sender : TObject; var Key : Char);
      procedure FormShow(Sender : TObject);
      procedure CDSCalcFields(DataSet : TDataSet);
      procedure ed_deptExit(Sender : TObject);
      procedure FormDestroy(Sender : TObject);
      procedure bbtnDateSelectorClick(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
      FFList, FTList, FMList : TStringList;       // 결재라인용, 합의라인용
   end;

var
   GC7110SR : TGC7110SR;

implementation

uses
   GC7110T1,
   GC7DMT,
   GC7110T3,
   GC7110TM,
   GCCommon,
   GWFuncs,
   GC8099T;

{$R *.DFM}

procedure TGC7110SR.FormShow(Sender : TObject);
begin
   dtp_f.Date := Date;
   dtp_t.Date := Date;
   // 부서코드설정
   GC7DMS.pc_CDSetCU_pro;
   st_fisyr.text := Copy(FormatDateTime('YYYYMMDD', Date), 1, 4);
end;

procedure TGC7110SR.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := caFree;
end;

procedure TGC7110SR.BitBtn1Click(Sender : TObject);
begin
   Close;
end;

procedure TGC7110SR.Bbt_PreviewClick(Sender : TObject);
begin
   Screen.Cursor := crHourGlass;

   FFList := TStringList.Create;
   FTList := TStringList.Create;
   FMList := TStringList.Create;

   try

      GC7110S3 := TGC7110S3.Create(Application);
      Application.CreateForm(TGC7110S3, GC7110S3);

      CDS.Active := False;
      with CDS do
      begin
         Close;
         Sql.Clear;
         Sql.Add(' SELECT                                                                        ');
         Sql.Add('      A.MGTNO             MGTNO,                                               ');
         Sql.Add('      A.ACCT_CD           ACCT_CD,                                             ');
         Sql.Add('      A.ACCT_NM           ACCT_NM,                                             ');
         Sql.Add('      A.MODEL_NM          MODEL_NM,                                            ');
         Sql.Add('      A.SZ                SZ,                                                  ');
         Sql.Add('      A.UNT               UNT,                                                 ');
         Sql.Add('      A.ACQ_DTE           ACQ_DTE,                                             ');
         Sql.Add('      SUM(B.ACQ_PRC)      ACQ_PRC,                                             ');
         Sql.Add('      A.ASSET_OPER_DEPT   ASSET_OPER_DEPT,                                     ');
         Sql.Add('      A.DEPT_NM           DEPT_NM,                                             ');
         Sql.Add('      CONVERT(VARCHAR(4), A.ENDUYR)            ENDUYR,                         ');
         Sql.Add('      A.DEAL_DTE          DEAL_DTE,                                            ');
         Sql.Add('      MAX(A.DEAL_RQ_DTE)  DEAL_RQ_DTE,                                         ');
         Sql.Add('      SUM(B.DEAL_MONY)    DEAL_MONY,                                           ');
         Sql.Add('      SUM(C.PRE_DPRC_SUM) PRE_DPRC_SUM,                                        ');
         Sql.Add('      SUM(C.DPRC01)       DPRC01,                                              ');
         Sql.Add('      SUM(C.DPRC02)       DPRC02,                                              ');
         Sql.Add('      SUM(C.DPRC03)       DPRC03,                                              ');
         Sql.Add('      SUM(C.DPRC04)       DPRC04,                                              ');
         Sql.Add('      SUM(C.DPRC05)       DPRC05,                                              ');
         Sql.Add('      SUM(C.DPRC06)       DPRC06,                                              ');
         Sql.Add('      SUM(C.DPRC07)       DPRC07,                                              ');
         Sql.Add('      SUM(C.DPRC08)       DPRC08,                                              ');
         Sql.Add('      SUM(C.DPRC09)       DPRC09,                                              ');
         Sql.Add('      SUM(C.DPRC10)       DPRC10,                                              ');
         Sql.Add('      SUM(C.DPRC11)       DPRC11,                                              ');
         Sql.Add('      SUM(C.DPRC12)       DPRC12,                                              ');
         Sql.Add('      1.0                 QTY,                                                 ');
         Sql.Add('      0.0                 REMAIN,                                              ');
         Sql.Add('      0.0                 SSUM,                                                ');
         Sql.Add('      0.0                 BENEFIT,                                             ');
         Sql.Add('      B.JUNK_NO           JUNK_NO,                                             ');
         Sql.Add('      (SELECT REASON FROM GCJUNKRT WHERE JUNK_NO = B.JUNK_NO) REASON           ');
         Sql.Add(' FROM                                                                          ');
         Sql.Add('      (SELECT                                                                  ');
         Sql.Add('         A.MGTNO, A.ACCT_CD, A.MODEL_NM, A.SZ, A.UNT, A.ACQ_DTE, A.DEAL_DTE,   ');
         Sql.Add('         A.DEAL_RQ_DTE, B.ASSET_OPER_DEPT, B.ENDUYR, C.ACCT_NM, D.DEPT_NM                     ');
         Sql.Add('       FROM GCFXASDT A, GCFXASTT B, GCCACCTT C, CCDEPART D                     ');
         Sql.Add('       WHERE A.MGTNO           = B.MGTNO                                       ');
         Sql.Add('         AND A.SEQNO           = 1                                             ');
         Sql.Add('         AND A.ACCT_CD IN (SELECT ACCT_CD                              ');
         Sql.Add('                   	       FROM GCFXMGDT                             ');
         Sql.Add(' 	     	                  WHERE COST_UNT = ' + QuotedStr(Trim(ed_mgtdept.Text)) + ' )                       ');

         if not (SameText(Trim(edit1.Text), EmptyStr) or (SameText(Trim(edit2.Text), EmptyStr))) then
         begin
            Sql.Add('         AND A.ACCT_CD BETWEEN ' + QuotedStr(Trim(edit1.Text)) + '                   ');
            Sql.Add('                           AND ' + QuotedStr(Trim(edit2.Text)) + '                  ');
         end;

         if rg1.ItemIndex = 0 then
         begin
            // 처분예정처리할때 'Y'로 업데이트 하는 필드의 'Y' 여부검사를 추가한다.
            Sql.Add('         AND ISNULL(A.DEAL_YN2, ''N'') = ''Y''       ');
            Sql.Add('         AND ISNULL(A.DEAL_YN3, ''N'') <> ''Y''       ');
         end
         else
         begin
            Sql.Add('         AND ISNULL(A.DEAL_DTE, ''99991231'')                                  ');
            Sql.Add('             BETWEEN ' + QuotedStr(FormatDateTime('yyyyMMdd', dtp_f.DateTime)) + '  ');
            Sql.Add('                 AND ' + QuotedStr(FormatDateTime('yyyyMMdd', dtp_t.DateTime)) + '  ');
         end;

         if not SameText(Trim(ed_dept.Text), EmptyStr) then
            Sql.Add('         AND B.ASSET_OPER_DEPT = ' + QuotedStr(Trim(ed_dept.Text)) + ' ');

         Sql.Add('         AND A.ACCT_CD         = C.ACCT_CD                                     ');
         Sql.Add('         AND B.ASSET_OPER_DEPT = D.DEPT_CD                                     ');
         Sql.Add('      ) A,                                                                     ');
         Sql.Add('      GCFXASDT B,                                                              ');
         Sql.Add('      GCFADYDT C                                                               ');
         Sql.Add(' WHERE A.MGTNO  = B.MGTNO                                                      ');
         Sql.Add('  AND B.MGTNO  = C.MGTNO                                                       ');
         Sql.Add('  AND B.SEQNO  = C.SEQNO                                                       ');
         Sql.Add('  AND C.FIS_YR = ' + QuotedStr(Trim(st_fisyr.Text)) + '                                                     ');
         Sql.Add(' GROUP BY A.MGTNO, A.ACCT_CD, A.ACCT_NM, A.MODEL_NM, A.SZ, A.UNT, A.ACQ_DTE,   ');
         Sql.Add('          A.ASSET_OPER_DEPT, A.DEPT_NM, A.DEAL_DTE, A.ENDUYR, B.JUNK_NO        ');
         //    Sql.Add(' ORDER BY A.ASSET_OPER_DEPT, A.ACCT_CD, A.MGTNO');

         if rg2.ItemIndex = 0 then                // 운영부서별
            Sql.Add(' ORDER BY A.ASSET_OPER_DEPT, A.ACCT_CD, A.MGTNO ')
         else
            Sql.Add(' ORDER BY A.ACCT_CD, A.ASSET_OPER_DEPT, A.MGTNO');

         SQLWriter(CDS);

         Open;
      end;
      CDS.Active := True;

      if CDS.RecordCount = 0 then
      begin
         {  with CDS do
           begin
             First;
             while not CDS.Eof do
             begin
               Edit;
               FieldByName('BENEFIT').Value := FieldByName('ca_benefit').AsFloat;
               FieldByName('SSUM').Value    := FieldByName('ca_ssum').AsFloat;
               FieldByName('REMAIN').Value  := FieldByName('ca_remain').AsFloat;
               Next;
             end;
           end;
         end
         else
         begin}
         MessageDlgTimer('자료가 없습니다.');
         Screen.Cursor := crDefault;
         GC7110S3.Close;
         Exit;
      end;

      if Sender <> bbt_GWApprove then
      begin
         // 걸재라인을 세팅한다.
         GC8099S := TGC8099S.Create(Self);
         try
            GC8099S.lbl_title1.Caption := '신 청 부 서';
            GC8099S.pl_approve2.Visible := false;
            GC8099S.pl_approve3.Visible := false;

            GC8099S.ShowModal;

            if GC8099S.ModalResult <> mrOk then
               Exit;
         finally
            GC8099S.Free;
         end;
      end;

      GC7110S3.CDS.Clone(CDS);

      with GC7110S3 do
      begin
         QRLabel39.Caption := st_mgtdeptnm.Caption;
         if rg2.ItemIndex = 0 then
         begin                                    // 운영부서별
            //      CDS.IndexFieldNames  := 'ASSET_OPER_DEPT;ACCT_CD;MGTNO';
            QRGroup1.Expression := 'CDS.ASSET_OPER_DEPT';
            QRGroup2.Expression := 'CDS.ACCT_CD';
            QRLabel8.Caption := '신청부서 :';
            QRLabel43.Caption := '계정과목 :';
            QRLabel40.Caption := '계정소계 :';
            QRLabel41.Caption := '부서합계 :';
            QRDBText11.DataField := 'ASSET_OPER_DEPT';
            QRDBText15.DataField := 'DEPT_NM';
            QRDBText16.DataField := 'ACCT_CD';
            QRDBText17.DataField := 'ACCT_NM';
         end
         else
         begin                                    // 계정별
            //      CDS.IndexFieldNames  := 'ACCT_CD;ASSET_OPER_DEPT;MGTNO';
            QRGroup1.Expression := 'CDS.ACCT_CD';
            QRGroup2.Expression := 'CDS.ASSET_OPER_DEPT';
            QRLabel8.Caption := '계정과목 :';
            QRLabel43.Caption := '신청부서 :';
            QRLabel40.Caption := '부서소계 :';
            QRLabel41.Caption := '계정합계 :';
            QRDBText8.DataField := 'ACCT_CD';
            QRDBText15.DataField := 'ACCT_NM';
            QRDBText16.DataField := 'ASSET_OPER_DEPT';
            QRDBText17.DataField := 'DEPT_NM';
         end;
      end;

      if Sender = Bbt_Preview then
         GC7110S3.QuickRep1.Preview
      else
         if Sender = Bbt_Print then
         GC7110S3.QuickRep1.Print
      else
         if Sender = bbt_GWApprove then
      begin
         if not CDS.Active or (CDS.RecordCount = 0) then
         begin
            MessageDlgTimer('그룹웨어 결재를 요청할 자료가 없습니다.');
            Exit;
         end;

         // 연동문서 구분문자, 데이터셋, 테이블명, 전체레코드에 gw_step update문장 생성
         GWFuncs.ReportSend2GW_2('THROW', CDS, 'GCFXASDT', True);
         Exit;
      end;

      GC7110S3.Close

   finally
      Screen.Cursor := crDefault;

      FFList.Free;
      FTList.Free;
      FMList.Free;
   end;
end;

procedure TGC7110SR.rg1Click(Sender : TObject);
begin
   Panel5.Visible := (rg1.ItemIndex = 1);
end;

procedure TGC7110SR.ed_deptKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_dept then
      begin
         ed_deptExit(Sender);
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7110SR.DBLCBoxCUClick(Sender : TObject);
begin
   ed_dept.Text := DBLCBoxCU.KeyValue;
end;

procedure TGC7110SR.DBLCBoxCUKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if (Key = Vk_Back) or (Key = Vk_Delete) then
   begin
      TDBLookupComboBox(Sender).KeyValue := '';
      if TDBLookupComboBox(Sender) = DBLCBoxCU then
         Ed_dept.Text := '';
   end;
end;

procedure TGC7110SR.DBLCBoxCUKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_dept then
      begin
         DBLCBoxCU.KeyValue := Ed_dept.Text;
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7110SR.CDSCalcFields(DataSet : TDataSet);
var
   i, a : integer;
   acqprc, bsum : double;
   arrValue : array[1..12] of Double;
   sPeriod : string;
begin
   with DataSet do
   begin
      //a      := StrToInt(Copy(FormatDateTime('YYYYMMDD', Date), 5, 2));
      if Trim(FieldByName('DEAL_DTE').AsString) <> '' then
         a := StrToInt(Copy(FieldByName('DEAL_DTE').AsString, 5, 2))
      else
         a := 0;

      acqprc := FieldByName('ACQ_PRC').AsFloat;
      bsum := FieldByName('PRE_DPRC_SUM').AsFloat;

      //월별 값 할당
      for i := 1 to 12 do
      begin
         sPeriod := 'DPRC' + FormatFloat('00', i);
         arrValue[i] := FieldByName(sPeriod).AsFloat;
      end;

      //현재 월까지 값 누적
      if Trim(FieldByName('DEAL_DTE').AsString) <> '' then
         for i := 1 to a do
         begin
            bsum := bsum + arrValue[i];
         end
      else
         bsum := 0;
      FieldByName('ca_ssum').Value := bsum;
      FieldByName('ca_remain').Value := acqprc - bsum;
      // 처분손익 = 처분금액 - 잔존가액
      FieldByName('ca_benefit').Value := FieldByName('DEAL_MONY').AsFloat - (acqprc - bsum);
      FieldByName('SSUM').Value := bsum;
      FieldByName('REMAIN').Value := acqprc - bsum;
      FieldByName('BENEFIT').Value := FieldByName('DEAL_MONY').AsFloat - (acqprc - bsum);

      //MessageDlgTimer(FieldByName('SSUM').AsString );
      //MessageDlgTimer(FieldByName('REMAIN').AsString);
      //MessageDlgTimer(FieldByName('BENEFIT').AsString);
   end;
end;

procedure TGC7110SR.ed_deptExit(Sender : TObject);
begin
   DBLCBoxCU.KeyValue := Ed_dept.Text;
end;

procedure TGC7110SR.FormDestroy(Sender : TObject);
begin
   GC7110SR := nil;
end;

procedure TGC7110SR.bbtnDateSelectorClick(Sender : TObject);
begin
   getSearchDateRange(dtp_f, dtp_t);
end;

end.
