unit GB2810T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   ComCtrls, StdCtrls, Mask, ExtCtrls, Grids, DBGridEH, Buttons, Spin,
   DBCtrls, Db, DBClient, DBGrids, DBSumLst, ADODB, Qrctrls;

type
   TGB2810S = class(TForm)
      Panel2: TPanel;
      bbt_Query: TBitBtn;
      gbx_Display: TGroupBox;
      Label15: TLabel;
      gbx_Input: TGroupBox;
      Label2: TLabel;
      sped_Year: TSpinEdit;
      sped_Number: TSpinEdit;
      ed_Address: TEdit;
      ed_Object: TEdit;
      Label1: TLabel;
      Label6: TLabel;
      Label17: TLabel;
      Label7: TLabel;
      Label9: TLabel;
      dbed_Nm: TDBEdit;
      dbed_JobNm: TDBEdit;
      dbed_CostUntNm: TDBEdit;
      dbed_PosrkNm: TDBEdit;
      Label10: TLabel;
      dbed_Ssn: TDBEdit;
      dbed_Newpystep: TDBEdit;
      dbed_Inhospidt: TDBEdit;
      Label4: TLabel;
      Label5: TLabel;
      Label8: TLabel;
      Label13: TLabel;
      bbt_Exit: TBitBtn;
      DS_Comm: TDataSource;
      lb_Id: TLabel;
      ed_Id: TEdit;
      ed_Nm: TEdit;
      bbt_Preview: TBitBtn;
      rg_Sel_Print: TRadioGroup;
      DBGridEH1: TDBGridEH;
      DS1: TDataSource;
      Label11: TLabel;
      lb_tot_pay: TLabel;
      lb_tot_tax: TLabel;
      DBSL_Result: TDBSumList;
      dbed_EngNm: TDBEdit;
      Label12: TLabel;
      CDSet_Comm: TADOQuery;
      CDSet_CommID: TStringField;
      CDSet_CommJOBTYPE_CD: TStringField;
      CDSet_CommNM: TStringField;
      CDSet_CommENG_NM: TStringField;
      CDSet_CommSSN: TStringField;
      CDSet_CommJOBTYPE1_CD: TStringField;
      CDSet_CommPOSRK_CD: TStringField;
      CDSet_CommNEW_PYSTEP: TStringField;
      CDSet_CommCOST_UNT_CD: TStringField;
      CDSet_CommIN_HOSPI_DT: TStringField;
      CDSet_CommPY_BNK_CD1: TStringField;
      CDSet_CommPY_BOOK_1: TStringField;
      CDSet_CommLu_JobNm: TStringField;
      CDSet_CommLu_CostUntNm: TStringField;
      CDSet_CommLu_PosrkNm: TStringField;
      CDSet1: TADOQuery;
      Memo1: TMemo;
    CDSet1RecNo: TStringField;
      CDSet1ID: TStringField;
      CDSet1NM: TStringField;
      CDSet1PY_DT: TStringField;
      CDSet1NAP_DT: TStringField;
      CDSet1PAY: TFloatField;
      CDSet1TAX: TFloatField;
      StatusBar1: TStatusBar;
    Label3: TLabel;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_ExitClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure bbt_QueryClick(Sender: TObject);
      procedure ed_NmKeyPress(Sender: TObject; var Key: Char);
      procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure ed_IdKeyPress(Sender: TObject; var Key: Char);
      procedure bbt_PreviewClick(Sender: TObject);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure DBSL_ResultSumListChanged(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
   private
      { Private declarations }
      procedure CDDataSet_CDSet1_Open_Procedure(PY_YR, ID: string);
      procedure CDDataSet_CDSet_Comm_Open_Procedure(ID: string);
   public
      { Public declarations }
   end;

var
   GB2810S: TGB2810S;

implementation

uses GBDMT, mUtils, comfunc, GB1112T, GB2810B, GB2811B;

{$R *.DFM}

procedure TGB2810S.FormShow(Sender: TObject);
begin
   GBDMS.CDSet_Sysdate.Active := True;
   sped_Year.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value);
   GBDMS.CDSet_Sysdate.Active := False;
   if GBDMS.Lockup_Query.Active = False then
      GBDMS.Lockup_Query.Active := True;
end;

procedure TGB2810S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB2810S := nil;
   Action := caFree;
end;

procedure TGB2810S.bbt_ExitClick(Sender: TObject);
begin
   // 폼을 닫는다.
   GB2810S.Close;
end;

procedure TGB2810S.ed_IdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (key = vk_Return) and (Length(ed_Id.Text) = 7) then
   begin
      GB2810S.bbt_QueryClick(Sender); {5자리이면서 Enter키를 치면 bbt_Query call}
   end;
end;

procedure TGB2810S.ed_IdKeyPress(Sender: TObject; var Key: Char);
begin

   if (Key = #13) and (Length(Trim(ed_Id.Text)) > 0) then
   begin

      GB1112S := TGB1112S.Create(Application);
      with GB1112S.CDSetnm do
      begin
         Sql.Clear;
         Sql.Add(' SELECT * FROM GAINSAMT ');
         Sql.Add(' WHERE ((ID =  ''' + Trim(ed_Id.Text) +''') or ');
         Sql.Add('        (NM =  ''' + Trim(ed_Id.Text) +''') )  ');
         Open;
      end;

      if GB1112S.CDSetnm.IsEmpty then
      begin
         ShowMessage('조회하고자 하는 직원명과 같은 이름의 자료가 ' + #13 +
            '인사마스터에 없습니다 !');
         GB1112S.Free;
         Exit;
      end;

      if (GB1112S.CDSetnm.RecordCount = 1) then
      begin
         ed_ID.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
         ed_Nm.Text := GB1112S.CDSetnmNM.Value;
         bbt_QueryClick(Sender);
         GB1112S.Free;
         Exit;
      end;

      //동명이인이 있을 경우 화면을 띄운다
      if GB1112S.ShowModal = mrOk then
      begin
         ed_ID.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
         ed_Nm.Text := GB1112S.CDSetnmNM.Value;
         bbt_QueryClick(Sender);
      end;
      GB1112S.Free;
   end;

      
end;

procedure TGB2810S.ed_NmKeyPress(Sender: TObject; var Key: Char);
begin
{
   if not (key = #13) then
      ed_Id.Clear;

   if (Key = #13) and (Length(Trim(ed_Id.Text)) > 0) then
   begin

      GB1112S := TGB1112S.Create(Application);
      with GB1112S.CDSetnm do
      begin
         Sql.Clear;
         Sql.Add(' SELECT * FROM GAINSAMT ');
         Sql.Add(' WHERE ((ID =  ''' + Trim(ed_Id.Text) +''') or ');
         Sql.Add('   AND  (NM =  ''' + Trim(ed_Id.Text) +''') )  ');
         Open;
      end;

      if GB1112S.CDSetnm.IsEmpty then
      begin
         ShowMessage('조회하고자 하는 직원명과 같은 이름의 자료가 ' + #13 +
            '인사마스터에 없습니다 !');
         GB1112S.Free;
         Exit;
      end;

      if (GB1112S.CDSetnm.RecordCount = 1) then
      begin
         ed_ID.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
         ed_Nm.Text := GB1112S.CDSetnmNM.Value;
         bbt_QueryClick(Sender);
         GB1112S.Free;
         Exit;
      end;

      //동명이인이 있을 경우 화면을 띄운다
      if GB1112S.ShowModal = mrOk then
      begin
         ed_ID.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
         ed_Nm.Text := GB1112S.CDSetnmNM.Value;
         bbt_QueryClick(Sender);
      end;
      GB1112S.Free;
   end;
}
end;

procedure TGB2810S.bbt_QueryClick(Sender: TObject);
var
i : integer;
begin
   if (Length(ed_Id.Text) < 7) then
   begin
      ShowMessage('개인번호를 확인하십시요!');
      ed_ID.SelectAll;
      ed_ID.SetFocus;
      exit;
   end;

   CDDataSet_CDSet_Comm_Open_Procedure(trim(ed_Id.Text));

   if CDSet_Comm.RecordCount < 1 then
   begin
      ShowMessage('급여기본정보에 해당 직원의 자료가 없습니다');
      CDSet_Comm.Active := False;
      CDSet1.Active := False;
      ed_Id.SetFocus;
      Exit;
   end
   else
   begin
      ed_Nm.Text := CDSet_CommNm.Value;

      CDDataSet_CDSet1_Open_Procedure(sped_Year.Text, CDSet_Comm.FieldByName('ID').AsString);


      if CDSet1.RecordCount <= 0 then
      begin
         MessageDlg('해당 직원의 자료가 없습니다.' + #13 +
            '확인하십시요.', mtWarning, [mbOK], 0);
         CDSet1.Active := False;
      end;

   end;
end;

procedure TGB2810S.CDSet1CalcFields(DataSet: TDataSet);
begin
   with DataSet do
   begin
      if RecNo > 0 then
         FieldByName('Ca_Serial').Value := RecNo
      else
         FieldByName('Ca_Serial').Value := RecordCount + 1;
   end;

end;

procedure TGB2810S.bbt_PreviewClick(Sender: TObject);
var
   i, Cnt: Integer;
   sNm: string;
   s_Recno,Lb_yymm,Lb_Pymt,Lb_Pymtx,Lb_Padt: string;
   cTmp: TQRLabel;
begin
   if (not CDSet1.Active) then
   begin
      MessageDlg('먼저 개인별 정보를 조회하시고' + #13 +
         '증명서를 출력하십시요.', mtWarning, [mbOK], 0);
      Exit;
   end;
   Lb_yymm := 'LBPYM';
   Lb_Pymt :=  'LBPYMT';
   Lb_Pymtx := 'LBPYMTX';
   Lb_Padt :=  'LBPYDT';

   if rg_Sel_Print.ItemIndex = 0 then {한글}
   begin
      GB2810R := TGB2810R.Create(Self);
      GB2810R.QuickRep1.PreviewInitialState := wsMaximized;

      {system-date를 가져와서 레포트에 찍는 루틴}
      GBDMS.CDSet_Sysdate.Active := True;
      GB2810R.QRLabel54.Caption := sped_Year.Text + '   년    ' +
         GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value + '   월  ' +
         GBDMS.CDSet_Sysdate.FieldByName('SYS_D').Value + '   일 ';
      GB2810R.QRLabel59.Caption := sped_Year.Text + '   년    ' +
         GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value + '   월  ' +
         GBDMS.CDSet_Sysdate.FieldByName('SYS_D').Value + '   일 ';
      GBDMS.CDSet_Sysdate.Active := False;

      {성명,주민번호,주소,증명서사용목적,소요수량 등을 보여줌}
      with GB2810R do
      begin
         qrlb_Nm1.Caption := GB2810S.dbed_Nm.Text;
         qrlb_Nm2.Caption := qrlb_Nm1.Caption;
         qrlb_Ssn.Caption := GB2810S.dbed_Ssn.EditText;
         qrlb_Address.Caption := ed_Address.Text;
         qrlb_Object.Caption := ed_Object.Text;
         qrlb_Number.Caption := sped_Number.Text;

         Cnt := 1;
         for i := 0 to ComponentCount - 1 do
         begin
            if Components[i] is TQRLabel then
            begin
               cTmp := (Components[i] as TQRLabel);
               if cTmp.Tag = 100 then
               begin
                  cTmp.Caption := '';
               end;
            end;
         end;
         with CDSet1 do
         begin
            First;
            Cnt := 1;
            while not Eof do
            begin
               with GB2810R do
               begin
                     with TQRLabel(FindComponent(Lb_Padt + IntToStr(Cnt))) do
                     begin
                      Caption := Get_Pay_Next_Month(FieldByName('NAP_DT').AsString);
                     end;
                     with TQRLabel(FindComponent(Lb_Pymt + IntToStr(Cnt))) do
                     begin
                      Caption := FormatFloat('###,###',FieldByName('PAY').AsFloat);
                     end;
                     with TQRLabel(FindComponent(Lb_Pymtx + IntToStr(Cnt))) do
                     begin
                      Caption := FormatFloat('###,###',FieldByName('TAX').AsFloat);
                     end;
                     with TQRLabel(FindComponent(Lb_yymm + IntToStr(Cnt))) do
                     begin
                      Caption := FieldByName('PY_DT').AsString;
                     end;
               end;
               INC(Cnt);
               Next;
            end;
            GB2810R.QRLabel116.Caption := Trim(lb_tot_pay.Caption);
            GB2810R.QRLabel117.Caption := Trim(lb_tot_tax.Caption);
         end;
      end;

      if TBitBtn(Sender).Name = 'bbt_Preview' then // 미리보기 버튼 클릭...
         GB2810R.QuickRep1.Preview
      else
         GB2810R.QuickRep1.Print;

      GB2810R.Close;
   end
   else if rg_Sel_Print.ItemIndex = 1 then {영문}
   begin
      GB2811R := TGB2811R.Create(Application);
      GB2811R.QuickRep1.PreviewInitialState := wsMaximized;

      {system-date를 가져와서 레포트에 찍는 루틴}
      GBDMS.CDSet_Sysdate.Active := True;
      GB2811R.QRLabel54.Caption := sped_Year.Text + '   Year    ' +
         GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value + '   Month  ' +
         GBDMS.CDSet_Sysdate.FieldByName('SYS_D').Value + '   Day ';
      GB2811R.QRLabel59.Caption := sped_Year.Text + '   Year    ' +
         GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value + '   Month  ' +
         GBDMS.CDSet_Sysdate.FieldByName('SYS_D').Value + '   Day ';
      GBDMS.CDSet_Sysdate.Active := False;

      {성명,주민번호,주소,증명서사용목적,소요수량 등을 보여줌}
      with GB2811R do
      begin
         qrlb_Nm1.Caption := GB2810S.dbed_EngNm.Text;
         qrlb_Nm2.Caption := qrlb_Nm1.Caption;
         qrlb_Ssn.Caption := GB2810S.dbed_Ssn.EditText;
         qrlb_Address.Caption := ed_Address.Text;
         qrlb_Object.Caption := ed_Object.Text;
         qrlb_Number.Caption := sped_Number.Text;

         Cnt := 1;
         for i := 0 to ComponentCount - 1 do
         begin
            if Components[i] is TQRLabel then
            begin
               cTmp := (Components[i] as TQRLabel);
               if cTmp.Tag = 100 then
               begin
                  cTmp.Caption := '';
               end;
            end;
         end;
         with CDSet1 do
         begin
            First;
            Cnt := 1;
            while not Eof do
            begin
               with GB2811R do
               begin
                     with TQRLabel(FindComponent(Lb_Padt + IntToStr(Cnt))) do
                     begin
                      Caption := Get_Pay_Next_Month(FieldByName('NAP_DT').AsString);
                     end;
                     with TQRLabel(FindComponent(Lb_Pymt + IntToStr(Cnt))) do
                     begin
                      Caption := FormatFloat('###,###',FieldByName('PAY').AsFloat);
                     end;
                     with TQRLabel(FindComponent(Lb_Pymtx + IntToStr(Cnt))) do
                     begin
                      Caption := FormatFloat('###,###',FieldByName('TAX').AsFloat);
                     end;
                     with TQRLabel(FindComponent(Lb_yymm + IntToStr(Cnt))) do
                     begin
                      Caption := FieldByName('PY_DT').AsString;
                     end;
               end;
               INC(Cnt);
               Next;
            end;
            GB2811R.QRLabel116.Caption := Trim(lb_tot_pay.Caption);
            GB2811R.QRLabel117.Caption := Trim(lb_tot_tax.Caption);
         end;
      end;

      if TBitBtn(Sender).Name = 'bbt_Preview' then // 미리보기 버튼 클릭...
         GB2811R.QuickRep1.Preview
      else
         GB2811R.QuickRep1.Print;

      GB2811R.Close;
   end;
end;

procedure TGB2810S.DBSL_ResultSumListChanged(Sender: TObject);
begin
   if CDSet1.Active then
   begin
      // 합계건수
      lb_tot_pay.Caption := format('%16.0n', [DBSL_Result.SumCollection.items[0].SumValue]);
      lb_tot_tax.Caption := format('%16.0n', [DBSL_Result.SumCollection.items[1].SumValue]);
   end;
end;

{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBMOSALT2810                                |
#|      Description     : 월별급여 테이블을 조회한다. (GB2810T에서 필요함 )   |
#|                        ★갑종근로소득에 대한 소득세원천징수영수증 출력용★ |
#|                         1.납부연월일이 공휴일과 겹치면 그 익일로 함.       |
#|                         1.최종급여일로부터 1년간의 급여지급정보를 읽어온다.|
#|      Relational Table: GBMOSALT, GBSALBCT, CCHOLDYT                        |
#+----------------------------------------------------------------------------+}

procedure TGB2810S.CDDataSet_CDSet1_Open_Procedure(PY_YR, ID: string);
begin
   with CDSet1 do
   begin
      try
         Sql.Clear;
         Sql.Add('  SELECT   /*개인번호  */    K.ID       ID,  ');
         Sql.Add('           /*성명      */    K.NM       NM,  ');
         Sql.Add('           /*급여연월  */    SUBSTRING(K.NAP_DT,1,6)   PY_DT, ');
         Sql.Add('            K.NAP_DT                    NAP_DT,  ');
         Sql.Add('           /*급여액      */ K.PAY      PAY,      ');
         Sql.Add('           /*세액(갑근세)*/ K.TAX      TAX       ');
         Sql.Add('    FROM  ( SELECT C.ID                                ID,      ');
         Sql.Add('                   C.NM                                NM,      ');
         Sql.Add('                   CASE  /* 급여지급월  다음월10일이 일요일이면 */     ');
         Sql.Add('                         DATENAME( DW, CONVERT(CHAR(6),DATEADD(YY, 0,CONVERT(DATE, B.PY_DT) ),112)||''10'')  ');
         Sql.Add('                   WHEN ''Sunday'' THEN  CONVERT(CHAR(6), DATEADD(YY, 0,CONVERT(DATE, B.PY_DT)),112)||''11'' ');
         Sql.Add('                   ELSE CONVERT(CHAR(6), DATEADD(YY,0, CONVERT(DATE, B.PY_DT)),112)||''10'' END  NAP_DT ,   /* 납부연월일      */ ');
         Sql.Add('                   SUM(B.PY_T_SUM)                     PAY,   ');
         Sql.Add('                   SUM(B.PY_GATAX_C + B.BNS_GATAX_C )  TAX    ');
         Sql.Add('              FROM                                            ');
         Sql.Add('                  ( SELECT ID,                                ');
         Sql.Add('                           CONVERT(CHAR(6), DATEADD( MM,-11,CONVERT(DATETIME, PY_DT)),112)||''01''  PY_DT_F,  ');
         Sql.Add('                           /* 1년전 급여일자    */                                                          ');
         Sql.Add('                           PY_DT                                                                  PY_DT_T   ');
         Sql.Add('                           /* 최근급여일자    */                      ');
         Sql.Add('                      FROM                                           ');
         Sql.Add('                         ( /*조회년도중 최신의 급여일자를 찾는다.*/   ');
         Sql.Add('                          SELECT  ID              ID,                 ');
         Sql.Add('                                  MAX(PY_DT)      PY_DT               ');
         Sql.Add('                            FROM  GBMOSALT                            ');
         Sql.Add('                           WHERE  PY_DT  LIKE  ' + '''' + Trim(PY_YR) +
            '%''    ');
         Sql.Add('                             AND  ID = ' + '''' + Trim(ID) + '''      ');
         Sql.Add('                           GROUP BY ID ) A                   ');
         Sql.Add('                  ) A, GBMOSALT  B, GBSALBCT  C              ');
         Sql.Add('             WHERE C.ID = A.ID                               ');
         Sql.Add('               AND (B.PY_DT BETWEEN A.PY_DT_F  AND A.PY_DT_T)');
         Sql.Add('               AND B.HOSPI_CLS = ''1'' /*본원자료만*/');
         Sql.Add('               AND B.PY_T_SUM  <> 0                      ');
         Sql.Add('               AND B.ID = A.ID                       ');
         Sql.Add('             GROUP BY C.ID, C.NM, B.PY_DT            ');
         Sql.Add('    ) K ');
         Sql.Add(' ORDER BY  K.NAP_DT DESC ');
         Memo1.Text := '';
         Memo1.Text := Sql.Text;
         Open;
      finally
      end;
   end;
end;

{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBSALBCTCOMM                                |
#|      Description     : 급여기본정보테이블과 인사기본정보 테이블을 조회한다.|
#|                        (공통으로 사용)                                     |
#|      Relational Table: GBSALBCT, GAINSAMT, GAZIPNOT                        |
#+----------------------------------------------------------------------------+}

procedure TGB2810S.CDDataSet_CDSet_Comm_Open_Procedure(ID: string);
begin
   with CDSet_Comm do
   begin
      try
         Sql.Clear;
         Sql.Add('  SELECT   /*개인번호        */	A.ID		     ID,          ');
         Sql.Add('  		     /*직종코드        */	A.JOBTYPE_CD	JOBTYPE_CD,  ');
         Sql.Add('  		     /*성명            */	A.NM		     NM,          ');
         Sql.Add('  		     /*성명(영문)      */	B.ENG_NM	     ENG_NM,      ');
         Sql.Add('  		     /*주민등록번호    */	A.SSN		SSN,         ');
         Sql.Add('  		     /*직종구분        */	A.JOBTYPE1_CD	JOBTYPE1_CD, ');
         Sql.Add('  		     /*직급코드        */	A.POSRK_CD	POSRK_CD,    ');
         Sql.Add('  		     /*최신호봉        */	A.NEW_PYSTEP	NEW_PYSTEP,  ');
         Sql.Add('  		     /*구호봉          */	A.OLD_PYSTEP	OLD_PYSTEP,  ');
         Sql.Add('  		     /*현재직책코드    */	A.CU_DUTY_CD	CU_DUTY_CD,  ');
         Sql.Add('  		     /*책임회계단위코드*/	A.COST_UNT_CD	COST_UNT_CD, ');
         Sql.Add('  		     /*입사일자        */	A.IN_HOSPI_DT	IN_HOSPI_DT, ');
         Sql.Add('  		     /*퇴직일자        */	A.RET_DT	     RET_DT,      ');
         Sql.Add('  		     /*배우자          */	A.SPSE		SPSE,        ');
         Sql.Add('  		     /*세공제부양가족  */	A.DTAX_SPRT	DTAX_SPRT,   ');
         Sql.Add('  		     /*부양가족        */	A.SPRT		SPRT,        ');
         Sql.Add('  		     /*경로부양        */	A.ROLD_SPRT	ROLD_SPRT,   ');
         Sql.Add('  		     /*장애자          */	A.CRIPPLE	     CRIPPLE,     ');
         Sql.Add('  		     /*여자세대주      */	A.F_HUSEH	     F_HUSEH,     ');
         Sql.Add('  		     /*무주택          */	A.NO_HOUSE	NO_HOUSE,    ');
         Sql.Add('  		     /*맞벌이          */	A.DINCME_D	DINCME_D,    ');
         Sql.Add('  		     /*은행코드1       */	A.PY_BNK_CD1	PY_BNK_CD1,  ');
         Sql.Add('  		     /*통장번호1       */	A.PY_BOOK_1	PY_BOOK_1,   ');
         Sql.Add('  		     /*우편번호        */	B.ADDR_ZIP	ADDR_ZIP,    ');
         Sql.Add('  		     /*주소(시구동)    */	C.ZIPNM		ADDR2,       ');
         Sql.Add('  		     /*주소(번지)      */	B.ADDR		ADDR         ');
         Sql.Add('   FROM GBSALBCT A, GAINSAMT B, GAZIPNOT C   ');
         Sql.Add('  WHERE A.ID       = ' + '''' + Trim(ID) + '''   ');
         Sql.Add('    AND A.ID       *= B.ID                 ');
         Sql.Add('    AND B.ADDR_ZIP *= C.ZIPCODE            ');
         Memo1.Text := '';
         Memo1.Text := Sql.Text;
         Open;
      finally
      end;
   end;
end;

procedure TGB2810S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_F12) then
   begin
      if Memo1.Visible = True then
         Memo1.Visible := False
      else
         Memo1.Visible := True;
   end;
end;

procedure TGB2810S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if GBDMS.Lockup_Query.Active = True then
      GBDMS.Lockup_Query.Active := False;
end;

end.

