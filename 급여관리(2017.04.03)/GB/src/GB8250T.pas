unit GB8250T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Mask, ExtCtrls, Grids, DBGridEH, Buttons, Spin,
  DBGrids, Db;

type
  TGB8250S = class(TForm)
    bbt_Exit: TBitBtn;
    bbt_Print: TBitBtn;
    rg_Jobtype: TRadioGroup;
    Panel1: TPanel;
    gbx_1310B: TGroupBox;
    lb_PrintSort: TLabel;
    lb_Temp1: TLabel;
    lb_Temp2: TLabel;
    cbx_Jobtype_Cd: TCheckBox;
    cbx_Id: TCheckBox;
    pn_Seq1: TPanel;
    pn_Seq3: TPanel;
    pn_Seq2: TPanel;
    cbx_Nm: TCheckBox;
    cbx_Cost_Unt_Cd: TCheckBox;
    cbx_Ssn: TCheckBox;
    bbt_Cancel: TBitBtn;
    bbt_Preview: TBitBtn;
    StatusBar1: TStatusBar;
    Label1: TLabel;
    Label5: TLabel;
    ed_Id: TEdit;
    sped_Year: TSpinEdit;
    Memo1: TMemo;
    RG2: TRadioGroup;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbx_Jobtype_CdClick(Sender: TObject);
    procedure bbt_CancelClick(Sender: TObject);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    SeqCaption, SeqName,Index_String : String;  {출력순서를 받기위한 변수}
    gJobtype : String;  {처리 직종을 위한 변수}
    procedure CDSetData_Open_Procedure(COND_YEAR,JOBTYPE1_CD,ID : String);
    procedure GB8251R_CDSetData_Open_Procedure(COND_YEAR,JOBTYPE1_CD,ID : String);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB8250S: TGB8250S;

implementation

uses GBDMT, mUtils, GB8250B, GASPLHT, GB8251B;

{$R *.DFM}

procedure TGB8250S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  sped_Year.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value);
  GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB8250S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB8250S := nil;
  Action := caFree;
end;

procedure TGB8250S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB8250S.Close;
end;

procedure TGB8250S.cbx_Jobtype_CdClick(Sender: TObject);
var
  i,j : Shortint;
  arr_Pn : Array[1..3, 1..2] of String; {출력순서를 저장하는 배열}
begin
  SeqCaption := (Sender as TCheckBox).Caption;
  SeqName    := (Sender as TCheckBox).Hint;
  arr_Pn[1,1]:=pn_Seq1.Caption;
  arr_Pn[1,2]:=pn_Seq1.Hint;
  arr_Pn[2,1]:=pn_Seq2.Caption;
  arr_Pn[2,2]:=pn_Seq2.Hint;
  arr_Pn[3,1]:=pn_Seq3.Caption;
  arr_Pn[3,2]:=pn_Seq3.Hint;

  if ( (Sender as TCheckBox).Checked ) then
  begin
    {선택된 출력순서를 배열에 저장}
    for i:=1 to 3 do
      if arr_Pn[i,1]='' then
      begin
        arr_Pn[i,1]:=SeqCaption;
        arr_Pn[i,2]:=SeqName;

        break;
      end;

      if i=4 then
        (Sender as TCheckBox).Checked := False;
  end
  else
  begin
    {선택 취소된 출력순서를 배열에서 제거 및 중간의 공백 제거(뒤의 순서를 앞으로 당김)}
    for i:=1 to 3 do
      if arr_Pn[i,1]=SeqCaption then
      begin
        for j:=i to 2 do
        begin
          arr_Pn[j,1]:=arr_Pn[j+1,1];
          arr_Pn[j,2]:=arr_Pn[j+1,2];
        end;

        arr_Pn[3,1]:='';
        arr_Pn[3,2]:='';

        break;
      end;
  end;

  pn_Seq1.Caption := arr_Pn[1,1];
  pn_Seq1.Hint    := arr_Pn[1,2];
  pn_Seq2.Caption := arr_Pn[2,1];
  pn_Seq2.Hint    := arr_Pn[2,2];
  pn_Seq3.Caption := arr_Pn[3,1];
  pn_Seq3.Hint    := arr_Pn[3,2];
  Index_String := '';
  for i :=1 to 3 do
  begin
          if  (i < 3 ) and (arr_Pn[i + 1 ,2] <> '') then
               Index_String := Index_String + arr_Pn[i ,2] + ','
          else
               Index_String := Index_String + arr_Pn[i ,2];
  end;
end;

procedure TGB8250S.bbt_CancelClick(Sender: TObject);
begin
  cbx_Jobtype_Cd.Checked  := False;  {직    종 Clear}
  cbx_Jobtype_Cd.State    := cbUnchecked;
  cbx_Ssn.Checked         := False;  {주민번호 Clear}
  cbx_Ssn.State           := cbUnchecked;
  cbx_Id.Checked          := False;  {개인번호 Clear}
  cbx_Id.State            := cbUnchecked;
  cbx_Cost_Unt_Cd.Checked := False;  {회계단위 Clear}
  cbx_Cost_Unt_Cd.State   := cbUnchecked;
  cbx_Nm.Checked          := False;  {성    명 Clear}
  cbx_Nm.State            := cbUnchecked;
  pn_Seq1.Caption := '';
  pn_Seq1.Hint    := '';
  pn_Seq2.Caption := '';
  pn_Seq2.Hint    := '';
  pn_Seq3.Caption := '';
  pn_Seq3.Hint    := '';
end;

procedure TGB8250S.bbt_PreviewClick(Sender: TObject);
var
  sYear : String;
begin
  sYear := IntToStr( sped_Year.Value );
  gJobtype := JobType1Check( rg_Jobtype.ItemIndex );


  if RG2.ItemIndex = 0 then
  begin
        GB8250R := TGB8250R.Create(Application);
        GB8250R.QuickRep1.PreviewInitialState := wsMaximized;

        with GB8250R do
        begin
           CDSetData_Open_Procedure(sYear,gJobtype,ed_Id.Text);
          {출력순서를 지정함}
          //CDSet1.IndexFieldNames := pn_Seq1.Hint+pn_Seq2.Hint+pn_Seq3.Hint;

          if CDSet1.RecordCount < 1 then
          begin
            ShowMessage('자료가 없습니다.');
            GB8250R.Close;
            GB8250R.Free;
            Exit;
          end;

       end;
        if TBitBtn(Sender).Name = 'bbt_Preview' then
          GB8250R.QuickRep1.Preview
        else
          GB8250R.QuickRep1.Print;

        GB8250R.Close;
  end
  else
  begin
        GB8251R := TGB8251R.Create(Application);
        GB8251R.QuickRep1.PreviewInitialState := wsMaximized;

        with GB8251R do
        begin
           GB8251R_CDSetData_Open_Procedure(sYear,gJobtype,ed_Id.Text);
           GB8251R.QRLabel82.Caption := sYear + '년';
          {출력순서를 지정함}
          //CDSet1.IndexFieldNames := pn_Seq1.Hint+pn_Seq2.Hint+pn_Seq3.Hint;

          if CDSet1.RecordCount < 1 then
          begin
            ShowMessage('자료가 없습니다.');
            GB8251R.Close;
            GB8251R.Free;
            Exit;
          end;

       end;
        if TBitBtn(Sender).Name = 'bbt_Preview' then
          GB8251R.QuickRep1.Preview
        else
          GB8251R.QuickRep1.Print;

        GB8251R.Close;
  end;
end;

procedure TGB8250S.GB8251R_CDSetData_Open_Procedure(COND_YEAR,JOBTYPE1_CD,ID : String);
var
  i : integer;
  NMonth : String;
begin
     with GB8251R.CDSet1 do
     begin
          Try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
               Sql.Clear;
               Sql.Add('  SELECT A.*,CONVERT(INT,B.SPSE) + CONVERT(INT,B.DTAX_SPRT) SPRT FROM ( ');
               Sql.Add('  SELECT ID,NM,SSN');
               for i := 1 to 12 do
               begin
                  if Length(IntToStr(i)) = 1 then NMonth := '0' + IntToStr(i)
                  else NMonth := IntToStr(i);
                  Sql.Add(', SUM( PY_T_SUM' + (nMonth) + ' ) PY_T_SUM' + (nMonth) + ' ');
                  Sql.Add(', SUM( BNS' + Trim(nMonth) + ' )  BNS' + Trim(nMonth) + '');
                  Sql.Add(', SUM( MEAL_SPRT_M' +Trim(nMonth) + ' ) MEAL_SPRT_M' +Trim(nMonth) + ' ');
                  Sql.Add(', SUM( PY_RES'+ Trim(nMonth) + ' ) PY_RES'+ Trim(nMonth) + ' ');
                  Sql.Add(', SUM( PY_GATAX' + Trim(nMonth) + ' ) PY_GATAX' + Trim(nMonth) + ' ');
               end;
               Sql.Add(' FROM ( SELECT ID,NM,SSN,SUBSTRING( PY_DT, 5, 2 ) PY_DT ');
               for i := 1 to 12 do
               begin
                  if Length(IntToStr(i)) = 1 then NMonth := '0' + IntToStr(i)
                  else NMonth := IntToStr(i);
//                  Sql.Add(', CASE SUBSTRING(PY_DT,5,2) WHEN ' + '''' + Trim(nMonth) + ''' THEN  SUM( ISNULL(PY_T_SUM,0) - (ISNULL(MEAL_SPRT_M,0) + ISNULL(BNS,0) + ISNULL(SPC_BNS,0)   +  ISNULL(PTRAIN_MN,0) + ISNULL(OTH1_ALW,0)  + ISNULL(TVAC_BON,0)) ) ELSE 0 END  PY_T_SUM' + (nMonth) + ' ');
                  Sql.Add(', CASE WHEN (SUBSTRING(PY_DT,5,2) = ' + '''' + Trim(nMonth) + ''') AND (SUM(ISNULL(MEAL_SPRT_M,0)) >= 100000) AND (SUM(ISNULL(HEALTH_ALW,0)) >= 100000) THEN ');
                  Sql.Add('SUM(ISNULL(PY_T_SUM,0) - ( ISNULL(BNS, 0) + ISNULL(SPC_BNS, 0) + ISNULL(ATT_ALW, 0) + ISNULL(INCNTIV, 0) + ISNULL(PTRAIN_MN, 0) + ISNULL(TVAC_BON, 0) + ISNULL(OTH1_ALW, 0) + ISNULL(SP_C_ALW, 0))) - (200000 + SUM(ISNULL(ONWTCH_MN,0))) ');
                  Sql.Add('       WHEN (SUBSTRING(PY_DT,5,2) = ' + '''' + Trim(nMonth) + ''') AND (SUM(ISNULL(MEAL_SPRT_M,0)) >= 100000) AND (SUM(ISNULL(HEALTH_ALW,0)) <  100000) THEN ');
                  Sql.Add('SUM(ISNULL(PY_T_SUM,0) - ( ISNULL(BNS, 0) + ISNULL(SPC_BNS, 0) + ISNULL(ATT_ALW, 0) + ISNULL(INCNTIV, 0) + ISNULL(PTRAIN_MN, 0) + ISNULL(TVAC_BON, 0) + ISNULL(OTH1_ALW, 0) ');
                  Sql.Add(' + ISNULL(SP_C_ALW, 0))) - (100000 + SUM(ISNULL(HEALTH_ALW,0)) + SUM(ISNULL(ONWTCH_MN,0))) ');
                  Sql.Add('       WHEN (SUBSTRING(PY_DT,5,2) = ' + '''' + Trim(nMonth) + ''') AND (SUM(ISNULL(MEAL_SPRT_M,0)) < 100000) AND (SUM(ISNULL(HEALTH_ALW,0)) >= 100000) THEN  ');
                  Sql.Add('SUM(ISNULL(PY_T_SUM,0) - ( ISNULL(BNS, 0) + ISNULL(SPC_BNS, 0) + ISNULL(ATT_ALW, 0) + ISNULL(INCNTIV, 0) + ISNULL(PTRAIN_MN, 0) + ISNULL(TVAC_BON, 0) + ISNULL(OTH1_ALW, 0) ');
                  Sql.Add(' + ISNULL(SP_C_ALW, 0))) - (200000 + SUM(ISNULL(MEAL_SPRT_M,0)) + SUM(ISNULL(ONWTCH_MN,0))) ');
                  Sql.Add('       WHEN (SUBSTRING(PY_DT,5,2) = ' + '''' + Trim(nMonth) + ''') AND (SUM(ISNULL(MEAL_SPRT_M,0)) < 100000) AND (SUM(ISNULL(HEALTH_ALW,0)) < 100000) THEN   ');
                  Sql.Add('SUM(ISNULL(PY_T_SUM,0) - ( ISNULL(BNS, 0) + ');
                  Sql.Add(' ISNULL(SPC_BNS, 0) + ISNULL(ATT_ALW, 0) + ISNULL(INCNTIV, 0) + ISNULL(PTRAIN_MN, 0) + ISNULL(TVAC_BON, 0) + ISNULL(OTH1_ALW, 0) + ISNULL(SP_C_ALW, 0))) - (SUM(ISNULL(HEALTH_ALW,0)) + SUM(ISNULL(MEAL_SPRT_M,0)) + SUM(ISNULL(ONWTCH_MN,0)))');
                  Sql.Add('       END  PY_T_SUM' + (nMonth) + ' ');
//                  Sql.Add(', CASE SUBSTRING(PY_DT,5,2) WHEN ' + '''' + Trim(nMonth) + ''' THEN  SUM( ISNULL(PY_T_SUM,0) - (ISNULL(MEAL_SPRT_M,0) + ISNULL(BNS,0) + ISNULL(SPC_BNS,0)   +  ISNULL(PTRAIN_MN,0) + ISNULL(OTH1_ALW,0)  + ISNULL(TVAC_BON,0)) ) ELSE 0 END  PY_T_SUM' + (nMonth) + ' ');
//                  Sql.Add(', CASE SUBSTRING(PY_DT,5,2) WHEN ' + '''' + Trim(nMonth) + ''' THEN  SUM( ISNULL(BNS,0) + ISNULL(SPC_BNS,0)   +  ISNULL(PTRAIN_MN,0) + ISNULL(OTH1_ALW,0)  + ISNULL(TVAC_BON,0)) ELSE 0 END  BNS' + Trim(nMonth) + ' ');
                  Sql.Add(', CASE SUBSTRING(PY_DT,5,2) WHEN ' + '''' + Trim(nMonth) + ''' THEN  SUM(ISNULL(BNS, 0) + ISNULL(SPC_BNS, 0) + ISNULL(ATT_ALW, 0) + ISNULL(INCNTIV, 0) + ISNULL(PTRAIN_MN, 0) + ISNULL(TVAC_BON, 0) + ISNULL(OTH1_ALW, 0) + ISNULL(SP_C_ALW, 0)) ELSE 0 END  BNS' + Trim(nMonth) + ' ');
//                  Sql.Add(', CASE SUBSTRING(PY_DT,5,2) WHEN ' + '''' + Trim(nMonth) + ''' THEN  SUM( ISNULL(MEAL_SPRT_M,0) ) ELSE 0 END  MEAL_SPRT_M' +Trim(nMonth) + ' ');
                  Sql.Add(', CASE WHEN (SUBSTRING(PY_DT,5,2) = ' + '''' + Trim(nMonth) + ''') AND (SUM(ISNULL(MEAL_SPRT_M,0)) >= 100000) AND (SUM(ISNULL(HEALTH_ALW,0)) >= 100000) THEN 200000 + SUM(ISNULL(ONWTCH_MN,0)) ');
                  Sql.Add('       WHEN (SUBSTRING(PY_DT,5,2) = ' + '''' + Trim(nMonth) + ''') AND (SUM(ISNULL(MEAL_SPRT_M,0)) >= 100000) AND (SUM(ISNULL(HEALTH_ALW,0)) <  100000) THEN 100000 + SUM(ISNULL(HEALTH_ALW,0)) + SUM(ISNULL(ONWTCH_MN,0)) ');
                  Sql.Add('       WHEN (SUBSTRING(PY_DT,5,2) = ' + '''' + Trim(nMonth) + ''') AND (SUM(ISNULL(MEAL_SPRT_M,0)) < 100000) AND (SUM(ISNULL(HEALTH_ALW,0)) >= 100000) THEN 200000 + SUM(ISNULL(MEAL_SPRT_M,0)) + SUM(ISNULL(ONWTCH_MN,0)) ');
                  Sql.Add('       WHEN (SUBSTRING(PY_DT,5,2) = ' + '''' + Trim(nMonth) + ''') AND (SUM(ISNULL(MEAL_SPRT_M,0)) < 100000) AND (SUM(ISNULL(HEALTH_ALW,0)) < 100000) THEN SUM(ISNULL(HEALTH_ALW,0)) + SUM(ISNULL(MEAL_SPRT_M,0)) + SUM(ISNULL(ONWTCH_MN,0)) ');
                  Sql.Add('       END MEAL_SPRT_M' +Trim(nMonth) + ' ');
                  Sql.Add(', CASE SUBSTRING(PY_DT,5,2) WHEN ' + '''' + Trim(nMonth) + ''' THEN  SUM( ISNULL(PY_RES_TAX,0)  +  ISNULL(BNS_RES_TAX,0) ) ELSE 0 END  PY_RES'+ Trim(nMonth) + ' ');
                  Sql.Add(', CASE SUBSTRING(PY_DT,5,2) WHEN ' + '''' + Trim(nMonth) + ''' THEN  SUM( ISNULL(PY_GATAX_C,0)  +  ISNULL(BNS_GATAX_C,0) ) ELSE 0 END  PY_GATAX' + Trim(nMonth) + ' ');
               end;
               Sql.Add(' FROM GBMOSALT ');
               Sql.Add(' WHERE   1    =   1   ');
               if Trim(COND_YEAR) <> '' then
               Sql.Add(' AND PY_DT LIKE ' + '''' + Trim(COND_YEAR) + '%''          ');
               Sql.Add(' AND (PY_CD = ''1'' OR PY_CD = ''3'')');
               // Modify by 김준열 2006-09-07 : 소급분에 대한 급여지급코드 추가적용(신정선 요구)
               Sql.Add(' AND HOSPI_CLS = ''1''                         ');
               if Trim(JOBTYPE1_CD) <> '' then
               Sql.Add(' AND JOBTYPE1_CD = ' + '''' + Trim(JOBTYPE1_CD) + ''' ');
               if Trim(ID) <> '' then
               Sql.Add(' AND ID = ' + '''' + Trim(ID) + ''' ');
               Sql.Add(' GROUP BY ID,NM,SSN, SUBSTRING( PY_DT, 5, 2 )                 ');
               Sql.Add(' ) A GROUP BY ID,NM,SSN  ) A, GBSALBCT B          ');
               Sql.Add(' WHERE A.ID *= B.ID ');
               memo1.Text := '';
               memo1.Text := Sql.Text;
               Open;
          finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;
end;



procedure TGB8250S.CDSetData_Open_Procedure(COND_YEAR,JOBTYPE1_CD,ID : String);
begin
     with GB8250R.CDSet1 do
     begin
          Try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;

               Sql.Clear;
               Sql.Add('   SELECT   /*개인번호 */    A.ID                   ID         ,         ');
               Sql.Add('            /*성명     */    C.NM                   NM         ,         ');
               Sql.Add('            /*주민번호 */    C.SSN                  SSN        ,         ');
               Sql.Add('            /*입사일   */    C.IN_HOSPI_DT          IN_HOSPI_DT,         ');
               Sql.Add('            /*퇴직일   */    C.RET_DT               RET_DT     ,         ');
               Sql.Add('            /*직급-호봉*/    C.POSRK_CD||''-''||C.NEW_PYSTEP             ');
               Sql.Add('                                                    JIK_HO     ,         ');
               Sql.Add('            /*직종(세부)*/   C.JOBTYPE_CD           JOBTYPE_CD ,         ');
               Sql.Add('            /*회계단위 */    C.COST_UNT_CD          COST_UNT_CD ,        ');
               Sql.Add('            /*의료보험료*/   A.CAREINS_MN           CAREINS_MN ,         ');
               Sql.Add('            /*고용보험료*/   A.EMP_INS              EMP_INS    ,         ');
               Sql.Add('            /*비과세01   */  A.NO_TAX01                   NO_TAX01   ,   ');
               Sql.Add('            /*상여액01   */  A.BONUS01                     BONUS01   ,   ');
               Sql.Add('            /*급여액01   */  (A.PY_T_SUM01 - A.BONUS01)      PAY01   ,   ');
               Sql.Add('            /*갑근세01   */  A.SO_TAX01                   SO_TAX01   ,   ');
               Sql.Add('            /*주민세01   */  A.RES_TAX01                 RES_TAX01   ,   ');
               Sql.Add('            /*비과세02   */  A.NO_TAX02                   NO_TAX02   ,   ');
               Sql.Add('            /*상여액02   */  A.BONUS02                     BONUS02   ,   ');
               Sql.Add('            /*급여액02   */  (A.PY_T_SUM02 - A.BONUS02)      PAY02   ,   ');
               Sql.Add('            /*갑근세02   */  A.SO_TAX02                   SO_TAX02   ,   ');
               Sql.Add('            /*주민세02   */  A.RES_TAX02                 RES_TAX02   ,   ');
               Sql.Add('            /*비과세03   */  A.NO_TAX03                   NO_TAX03   ,   ');
               Sql.Add('            /*상여액03   */  A.BONUS03                     BONUS03   ,   ');
               Sql.Add('            /*급여액03   */  (A.PY_T_SUM03 - A.BONUS03)      PAY03   ,   ');
               Sql.Add('            /*갑근세03   */  A.SO_TAX03                   SO_TAX03   ,   ');
               Sql.Add('            /*주민세03   */  A.RES_TAX03                 RES_TAX03   ,   ');
               Sql.Add('            /*비과세04   */  A.NO_TAX04                   NO_TAX04   ,   ');
               Sql.Add('            /*상여액04   */  A.BONUS04                     BONUS04   ,   ');
               Sql.Add('            /*급여액04   */  (A.PY_T_SUM04 - A.BONUS04)      PAY04   ,   ');
               Sql.Add('            /*갑근세04   */  A.SO_TAX04                   SO_TAX04   ,   ');
               Sql.Add('            /*주민세04   */  A.RES_TAX04                 RES_TAX04   ,   ');
               Sql.Add('            /*비과세05   */  A.NO_TAX05                   NO_TAX05   ,   ');
               Sql.Add('            /*상여액05   */  A.BONUS05                     BONUS05   ,   ');
               Sql.Add('            /*급여액05   */  (A.PY_T_SUM05 - A.BONUS05)      PAY05   ,   ');
               Sql.Add('            /*갑근세05   */  A.SO_TAX05                   SO_TAX05   ,   ');
               Sql.Add('            /*주민세05   */  A.RES_TAX05                 RES_TAX05   ,   ');
               Sql.Add('            /*비과세06   */  A.NO_TAX06                   NO_TAX06   ,   ');
               Sql.Add('            /*상여액06   */  A.BONUS06                     BONUS06   ,   ');
               Sql.Add('            /*급여액06   */  (A.PY_T_SUM06 - A.BONUS06)      PAY06   ,   ');
               Sql.Add('            /*갑근세06   */  A.SO_TAX06                   SO_TAX06   ,   ');
               Sql.Add('            /*주민세06   */  A.RES_TAX06                 RES_TAX06   ,   ');
               Sql.Add('            /*비과세07   */  A.NO_TAX07                   NO_TAX07   ,   ');
               Sql.Add('            /*상여액07   */  A.BONUS07                     BONUS07   ,   ');
               Sql.Add('            /*급여액07   */  (A.PY_T_SUM07 - A.BONUS07)      PAY07   ,   ');
               Sql.Add('            /*갑근세07   */  A.SO_TAX07                   SO_TAX07   ,   ');
               Sql.Add('            /*주민세07   */  A.RES_TAX07                 RES_TAX07   ,   ');
               Sql.Add('            /*비과세08   */  A.NO_TAX08                   NO_TAX08   ,   ');
               Sql.Add('            /*상여액08   */  A.BONUS08                     BONUS08   ,   ');
               Sql.Add('            /*급여액08   */  (A.PY_T_SUM08 - A.BONUS08)      PAY08   ,   ');
               Sql.Add('            /*갑근세08   */  A.SO_TAX08                   SO_TAX08   ,   ');
               Sql.Add('            /*주민세08   */  A.RES_TAX08                 RES_TAX08   ,   ');
               Sql.Add('            /*비과세09   */  A.NO_TAX09                   NO_TAX09   ,   ');
               Sql.Add('            /*상여액09   */  A.BONUS09                     BONUS09   ,   ');
               Sql.Add('            /*급여액09   */  (A.PY_T_SUM09 - A.BONUS09)      PAY09   ,   ');
               Sql.Add('            /*갑근세09   */  A.SO_TAX09                   SO_TAX09   ,   ');
               Sql.Add('            /*주민세09   */  A.RES_TAX09                 RES_TAX09   ,   ');
               Sql.Add('            /*비과세10   */  A.NO_TAX10                   NO_TAX10   ,   ');
               Sql.Add('            /*상여액10   */  A.BONUS10                     BONUS10   ,   ');
               Sql.Add('            /*급여액10   */  (A.PY_T_SUM10 - A.BONUS10)      PAY10   ,   ');
               Sql.Add('            /*갑근세10   */  A.SO_TAX10                   SO_TAX10   ,   ');
               Sql.Add('            /*주민세10   */  A.RES_TAX10                 RES_TAX10   ,   ');
               Sql.Add('            /*비과세11   */  A.NO_TAX11                   NO_TAX11   ,   ');
               Sql.Add('            /*상여액11   */  A.BONUS11                     BONUS11   ,   ');
               Sql.Add('            /*급여액11   */  (A.PY_T_SUM11 - A.BONUS11)      PAY11   ,   ');
               Sql.Add('            /*갑근세11   */  A.SO_TAX11                   SO_TAX11   ,   ');
               Sql.Add('            /*주민세11   */  A.RES_TAX11                 RES_TAX11   ,   ');
               Sql.Add('            /*비과세12   */  A.NO_TAX12                   NO_TAX12   ,   ');
               Sql.Add('            /*상여액12   */  A.BONUS12                     BONUS12   ,   ');
               Sql.Add('            /*급여액12   */  (A.PY_T_SUM12 - A.BONUS12)      PAY12   ,   ');
               Sql.Add('            /*갑근세12   */  A.SO_TAX12                   SO_TAX12   ,   ');
               Sql.Add('            /*주민세12   */  A.RES_TAX12                 RES_TAX12   ,   ');
               Sql.Add('            /* 주소      */  LTRIM(RTRIM(B.ADDR2))||'' ''||LTRIM(RTRIM(B.ADDR))     ADDR  , ');
               Sql.Add('            /*배우자                  */  B.SPSE            SPSE         ,    ');
               Sql.Add('            /*부양가족                */  B.SPRT            SPRT         ,    ');
               Sql.Add('            /*경로부양                */  B.ROLD_SPRT       ROLD_SPRT    ,    ');
               Sql.Add('            /*장애자                  */  B.CRIPPLE         CRIPPLE      ,    ');
               Sql.Add('            /*여자세대주              */  B.F_HUSEH         F_HUSEH      ,    ');
               Sql.Add('            /*자녀양육                */  B.BRNGUP          BRNGUP       ,    ');
               Sql.Add('            /*부녀자공제              */  B.WOMAN_D_CLS     WOMAN_D_CLS  ,    ');
               Sql.Add('            /*현근무지급여총액        */  B.NOW_PY_SUM      NOW_PY_SUM   ,    ');
               Sql.Add('            /*현근무지상여총액        */  B.NOW_B_SUM       NOW_B_SUM    ,    ');
               Sql.Add('            /*전근무지급여총액        */  B.PRE_PY_SUM      PRE_PY_SUM   ,    ');
               Sql.Add('            /*전근무지상여총액        */  B.PRE_B_SUM       PRE_B_SUM    ,    ');
               Sql.Add('            /*전근무지급여총액        */  B.PRE_PY_SUM1     PRE_PY_SUM1  ,    ');
               Sql.Add('            /*전근무지상여총액        */  B.PRE_B_SUM2      PRE_B_SUM2   ,    ');
               Sql.Add('            /*년월차및휴일수당        */  B.YMVAC_ALW       YMVAC_ALW    ,    ');
               Sql.Add('            /*정근수당                */  B.ATT_ALW         ATT_ALW      ,    ');
               Sql.Add('            /*기타비과세              */  B.OTH_NTAX        OTH_NTAX     ,    ');
               Sql.Add('            /*근로소득                */  B.WKINCM          WKINCM       ,    ');
               Sql.Add('            /*보험료공제액            */  B.INSMONY_D       INSMONY_D    ,    ');
               Sql.Add('            /*의료비공제액            */  B.MEDMONY_D       MEDMONY_D    ,    ');
               Sql.Add('            /*교육비공제액            */  B.EDUMONY_D       EDUMONY_D    ,    ');
               Sql.Add('            /*주택자금                */  B.HOUSE_FUND      HOUSE_FUND   ,    ');
               Sql.Add('            /*근로소득공제            */  B.WKINCM_D        WKINCM_D     ,    ');
               Sql.Add('            /*기부금                  */  B.OUTGO_D         OUTGO_D      ,    ');
               Sql.Add('            /*경비예비2               */  B.SPARE2_D        SPARE2_D     ,    ');
               Sql.Add('            /*근로소득금액            */  B.WKINCM_MN       WKINCM_MN    ,    ');
               Sql.Add('            /*계표준공제              */  B.SUM_ST_D        SUM_ST_D     ,    ');
               Sql.Add('            /*기초공제                */  B.BASE_D          BASE_D       ,    ');
               Sql.Add('            /*배우자공제              */  B.SPSE_D          SPSE_D       ,    ');
               Sql.Add('            /*부양가족공제            */  B.FAMILY_D        FAMILY_D     ,    ');
               Sql.Add('            /*장애자공제              */  B.HDC_D           HDC_D        ,    ');
               Sql.Add('            /*공란2                   */  B.SPACE2          SPACE2       ,    ');
               Sql.Add('            /*공란3                   */  B.SPACE3          SPACE3       ,    ');
               Sql.Add('            /*경로우대공제            */  B.ROLD_D          ROLD_D       ,    ');
               Sql.Add('            /*부녀자공제              */  B.WOMAN_D         WOMAN_D      ,    ');
               Sql.Add('            /*자녀양육공제            */  B.BRNGUP_D        BRNGUP_D     ,    ');
               Sql.Add('            /*소수공제                */  B.RARE_D          RARE_D       ,    ');
               Sql.Add('            /*연금저축소득공제        */  B.PEN_SVG_D       PEN_SVG_D    ,    ');
               Sql.Add('            /*차감소득금액            */  B.GAP_IC_MN       GAP_IC_MN    ,    ');
               Sql.Add('            /*과세표준금액            */  B.TAXST_MN        TAXST_MN     ,    ');
               Sql.Add('            /*산출세액                */  B.COMPUT_TAX      COMPUT_TAX   ,    ');
               Sql.Add('            /*외국납부세액            */  B.FR_PY_TAX       FR_PY_TAX    ,    ');
               Sql.Add('            /*근로소득세액공제        */  B.WK_TAX_D        WK_TAX_D     ,    ');
               Sql.Add('            /*저축세액공제기금        */  B.SVG_TAX_DM      SVG_TAX_DM   ,    ');
               Sql.Add('            /*주택차입금미분양        */  B.HOUSE_LOAN      HOUSE_LOAN   ,    ');
               Sql.Add('            /*국외근로소득공제        */  B.FR_WK_D         FR_WK_D      ,    ');
               Sql.Add('            /*주식저축공제            */  B.STOSVG_D        STOSVG_D     ,    ');
               Sql.Add('            /*세액감면                */  B.TAX_DCNT        TAX_DCNT     ,    ');
               Sql.Add('            /*세액공제예비１          */  B.TAX_S1          TAX_S1       ,    ');
               Sql.Add('            /*세액공제예비２          */  B.TAX_S2          TAX_S2       ,    ');
               Sql.Add('            /*기타세액공제            */  B.OTH_TAX_D       OTH_TAX_D    ,    ');
               Sql.Add('            /*세액공제및감면계        */  B.TAX_D_SUM       TAX_D_SUM    ,    ');
               Sql.Add('            /*소득결정세액            */  B.INCM_DCSN       INCM_DCSN    ,    ');
               Sql.Add('            /*결정농어촌특별세        */  B.DC_SPC_TAX      DC_SPC_TAX   ,    ');
               Sql.Add('            /*결정주민세              */  B.DC_R_TAX        DC_R_TAX     ,    ');
               Sql.Add('            /*현근무지징수소득세      */  B.NOW_JITAX       NOW_JITAX    ,    ');
               Sql.Add('            /*현근무지징수농어촌특별세*/  B.NOW_JSTAX       NOW_JSTAX    ,    ');
               Sql.Add('            /*현근무지징수주민세      */  B.NOW_JRTAX       NOW_JRTAX    ,    ');
               Sql.Add('            /*전근무지징수소득세      */  B.PRE_JITAX       PRE_JITAX    ,    ');
               Sql.Add('            /*전근무지징수농어촌특별세*/  B.PRE_JSTAX       PRE_JSTAX    ,    ');
               Sql.Add('            /*전근무지징수주민세      */  B.PRE_JRTAX       PRE_JRTAX    ,    ');
               Sql.Add('            /*차감징수소득세          */  B.GAP_JITAX       GAP_JITAX    ,    ');
               Sql.Add('            /*차감징수농어촌특별세    */  B.GAP_JSTAX       GAP_JSTAX    ,    ');
               Sql.Add('            /*차감징수주민세          */  B.GAP_JRTAX       GAP_JRTAX    ,    ');
               Sql.Add('            /*최종월정급여　          */  B.LST_SAL         LST_SAL           ');
               Sql.Add('     FROM  (                                                                  ');
               Sql.Add('             SELECT A.ID                          ID,                         ');
               Sql.Add('                    SUM( A.CAREINS_MN01 +                                     ');
               Sql.Add('                         A.CAREINS_MN02 +                                     ');
               Sql.Add('                         A.CAREINS_MN03 +                                     ');
               Sql.Add('                         A.CAREINS_MN04 +                                     ');
               Sql.Add('                         A.CAREINS_MN05 +                                     ');
               Sql.Add('                         A.CAREINS_MN06 +                                     ');
               Sql.Add('                         A.CAREINS_MN07 +                                     ');
               Sql.Add('                         A.CAREINS_MN08 +                                     ');
               Sql.Add('                         A.CAREINS_MN09 +                                     ');
               Sql.Add('                         A.CAREINS_MN10 +                                     ');
               Sql.Add('                         A.CAREINS_MN11 +                                     ');
               Sql.Add('                         A.CAREINS_MN12 )         CAREINS_MN,                 ');
               Sql.Add('                    SUM( A.EMP_INS01 +                                        ');
               Sql.Add('                         A.EMP_INS02 +                                        ');
               Sql.Add('                         A.EMP_INS03 +                                        ');
               Sql.Add('                         A.EMP_INS04 +                                        ');
               Sql.Add('                         A.EMP_INS05 +                                        ');
               Sql.Add('                         A.EMP_INS06 +                                        ');
               Sql.Add('                         A.EMP_INS07 +                                        ');
               Sql.Add('                         A.EMP_INS08 +                                        ');
               Sql.Add('                         A.EMP_INS09 +                                        ');
               Sql.Add('                         A.EMP_INS10 +                                        ');
               Sql.Add('                         A.EMP_INS11 +                                        ');
               Sql.Add('                         A.EMP_INS12 )            EMP_INS,                    ');
               Sql.Add('                    SUM( A.NO_TAX01  )            NO_TAX01,                   ');
               Sql.Add('                    SUM( A.NO_TAX02  )            NO_TAX02,                   ');
               Sql.Add('                    SUM( A.NO_TAX03  )            NO_TAX03,                   ');
               Sql.Add('                    SUM( A.NO_TAX04  )            NO_TAX04,                   ');
               Sql.Add('                    SUM( A.NO_TAX05  )            NO_TAX05,                   ');
               Sql.Add('                    SUM( A.NO_TAX06  )            NO_TAX06,                   ');
               Sql.Add('                    SUM( A.NO_TAX07  )            NO_TAX07,                   ');
               Sql.Add('                    SUM( A.NO_TAX08  )            NO_TAX08,                   ');
               Sql.Add('                    SUM( A.NO_TAX09  )            NO_TAX09,                   ');
               Sql.Add('                    SUM( A.NO_TAX10  )            NO_TAX10,                   ');
               Sql.Add('                    SUM( A.NO_TAX11  )            NO_TAX11,                   ');
               Sql.Add('                    SUM( A.NO_TAX12  )            NO_TAX12,                   ');
               Sql.Add('                    SUM( A.PY_T_SUM01 )           PY_T_SUM01,                 ');
               Sql.Add('                    SUM( A.PY_T_SUM02 )           PY_T_SUM02,                 ');
               Sql.Add('                    SUM( A.PY_T_SUM03 )           PY_T_SUM03,                 ');
               Sql.Add('                    SUM( A.PY_T_SUM04 )           PY_T_SUM04,                 ');
               Sql.Add('                    SUM( A.PY_T_SUM05 )           PY_T_SUM05,                 ');
               Sql.Add('                    SUM( A.PY_T_SUM06 )           PY_T_SUM06,                 ');
               Sql.Add('                    SUM( A.PY_T_SUM07 )           PY_T_SUM07,                 ');
               Sql.Add('                    SUM( A.PY_T_SUM08 )           PY_T_SUM08,                 ');
               Sql.Add('                    SUM( A.PY_T_SUM09 )           PY_T_SUM09,                 ');
               Sql.Add('                    SUM( A.PY_T_SUM10 )           PY_T_SUM10,                 ');
               Sql.Add('                    SUM( A.PY_T_SUM11 )           PY_T_SUM11,                 ');
               Sql.Add('                    SUM( A.PY_T_SUM12 )           PY_T_SUM12,                 ');
               Sql.Add('                    SUM( A.BONUS01    )           BONUS01,                    ');
               Sql.Add('                    SUM( A.BONUS02    )           BONUS02,                    ');
               Sql.Add('                    SUM( A.BONUS03    )           BONUS03,                    ');
               Sql.Add('                    SUM( A.BONUS04    )           BONUS04,                    ');
               Sql.Add('                    SUM( A.BONUS05    )           BONUS05,                    ');
               Sql.Add('                    SUM( A.BONUS06    )           BONUS06,                    ');
               Sql.Add('                    SUM( A.BONUS07    )           BONUS07,                    ');
               Sql.Add('                    SUM( A.BONUS08    )           BONUS08,                    ');
               Sql.Add('                    SUM( A.BONUS09    )           BONUS09,                    ');
               Sql.Add('                    SUM( A.BONUS10    )           BONUS10,                    ');
               Sql.Add('                    SUM( A.BONUS11    )           BONUS11,                    ');
               Sql.Add('                    SUM( A.BONUS12    )           BONUS12,                    ');
               Sql.Add('                    SUM( A.SO_TAX01   )           SO_TAX01,                   ');
               Sql.Add('                    SUM( A.SO_TAX02   )           SO_TAX02,                   ');
               Sql.Add('                    SUM( A.SO_TAX03   )           SO_TAX03,                   ');
               Sql.Add('                    SUM( A.SO_TAX04   )           SO_TAX04,                   ');
               Sql.Add('                    SUM( A.SO_TAX05   )           SO_TAX05,                   ');
               Sql.Add('                    SUM( A.SO_TAX06   )           SO_TAX06,                   ');
               Sql.Add('                    SUM( A.SO_TAX07   )           SO_TAX07,                   ');
               Sql.Add('                    SUM( A.SO_TAX08   )           SO_TAX08,                   ');
               Sql.Add('                    SUM( A.SO_TAX09   )           SO_TAX09,                   ');
               Sql.Add('                    SUM( A.SO_TAX10   )           SO_TAX10,                   ');
               Sql.Add('                    SUM( A.SO_TAX11   )           SO_TAX11,                   ');
               Sql.Add('                    SUM( A.SO_TAX12   )           SO_TAX12,                   ');
               Sql.Add('                    SUM( A.RES_TAX01  )           RES_TAX01,                  ');
               Sql.Add('                    SUM( A.RES_TAX02  )           RES_TAX02,                  ');
               Sql.Add('                    SUM( A.RES_TAX03  )           RES_TAX03,                  ');
               Sql.Add('                    SUM( A.RES_TAX04  )           RES_TAX04,                  ');
               Sql.Add('                    SUM( A.RES_TAX05  )           RES_TAX05,                  ');
               Sql.Add('                    SUM( A.RES_TAX06  )           RES_TAX06,                  ');
               Sql.Add('                    SUM( A.RES_TAX07  )           RES_TAX07,                  ');
               Sql.Add('                    SUM( A.RES_TAX08  )           RES_TAX08,                  ');
               Sql.Add('                    SUM( A.RES_TAX09  )           RES_TAX09,                  ');
               Sql.Add('                    SUM( A.RES_TAX10  )           RES_TAX10,                  ');
               Sql.Add('                    SUM( A.RES_TAX11  )           RES_TAX11,                  ');
               Sql.Add('                    SUM( A.RES_TAX12  )           RES_TAX12                   ');
               Sql.Add('               FROM (                                                         ');
               Sql.Add('                 SELECT ID                                        ID,       ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 ) WHEN  ''01''         ');
               Sql.Add('                                          THEN SUM( CAREINS_MN ) ELSE 0 END  CAREINS_MN01 ,   ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 ) WHEN  ''02''                ');
               Sql.Add('                                          THEN SUM( CAREINS_MN ) ELSE 0 END  CAREINS_MN02 ,   ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 ) WHEN  ''03''                ');
               Sql.Add('                                          THEN SUM( CAREINS_MN ) ELSE 0 END  CAREINS_MN03 ,   ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 ) WHEN  ''04''                ');
               Sql.Add('                                          THEN SUM( CAREINS_MN ) ELSE 0 END  CAREINS_MN04 ,   ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 ) WHEN  ''05''                ');
               Sql.Add('                                          THEN SUM( CAREINS_MN ) ELSE 0 END  CAREINS_MN05 ,   ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 ) WHEN  ''06''                ');
               Sql.Add('                                          THEN SUM( CAREINS_MN ) ELSE 0 END  CAREINS_MN06 ,   ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 ) WHEN  ''07''                ');
               Sql.Add('                                          THEN SUM( CAREINS_MN ) ELSE 0 END  CAREINS_MN07 ,   ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 ) WHEN  ''08''                ');
               Sql.Add('                                          THEN SUM( CAREINS_MN ) ELSE 0 END  CAREINS_MN08 ,   ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 ) WHEN  ''09''                ');
               Sql.Add('                                          THEN SUM( CAREINS_MN ) ELSE 0 END  CAREINS_MN09 ,   ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 ) WHEN  ''10''                ');
               Sql.Add('                                          THEN SUM( CAREINS_MN ) ELSE 0 END  CAREINS_MN10 ,   ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 ) WHEN  ''11''                ');
               Sql.Add('                                          THEN SUM( CAREINS_MN ) ELSE 0 END  CAREINS_MN11 ,   ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 ) WHEN  ''12''                ');
               Sql.Add('                                          THEN SUM( CAREINS_MN ) ELSE 0 END  CAREINS_MN12 ,   ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 ) WHEN  ''01''         ');
               Sql.Add('                                          THEN SUM( EMP_INS ) ELSE 0 END  EMP_INS01 ,  ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 ) WHEN  ''02''         ');
               Sql.Add('                                          THEN SUM( EMP_INS ) ELSE 0 END  EMP_INS02 ,  ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 ) WHEN  ''03''         ');
               Sql.Add('                                          THEN SUM( EMP_INS ) ELSE 0 END  EMP_INS03 ,  ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 ) WHEN  ''04''         ');
               Sql.Add('                                          THEN SUM( EMP_INS ) ELSE 0 END  EMP_INS04 ,  ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 ) WHEN  ''05''         ');
               Sql.Add('                                          THEN SUM( EMP_INS ) ELSE 0 END  EMP_INS05 ,  ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 ) WHEN  ''06''         ');
               Sql.Add('                                          THEN SUM( EMP_INS ) ELSE 0 END  EMP_INS06 ,  ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 ) WHEN  ''07''         ');
               Sql.Add('                                          THEN SUM( EMP_INS ) ELSE 0 END  EMP_INS07 ,  ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 ) WHEN  ''08''         ');
               Sql.Add('                                          THEN SUM( EMP_INS ) ELSE 0 END  EMP_INS08 ,  ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 ) WHEN  ''09''         ');
               Sql.Add('                                          THEN SUM( EMP_INS ) ELSE 0 END  EMP_INS09 ,  ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 ) WHEN  ''10''         ');
               Sql.Add('                                          THEN SUM( EMP_INS ) ELSE 0 END  EMP_INS10 ,  ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 ) WHEN  ''11''         ');
               Sql.Add('                                          THEN SUM( EMP_INS ) ELSE 0 END  EMP_INS11 ,  ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 ) WHEN  ''12''         ');
               Sql.Add('                                          THEN SUM( EMP_INS ) ELSE 0 END  EMP_INS12 ,  ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 ) WHEN  ''01''  THEN       ');
               Sql.Add('                        SUM( CASE  JOBTYPE_CD WHEN ''03'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''04'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''10'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''20'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                              ELSE TRAF_SPRT_M END +                                                            ');
               Sql.Add('                             (CASE  SIGN( 50000 - MEAL_SPRT_M ) WHEN -1 THEN MEAL_SPRT_M ELSE 50000 END)                                  ');
               Sql.Add('                           ) ELSE 0 END                                NO_TAX01     ,                                                 ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 ) WHEN ''02'' THEN                                                             ');
               Sql.Add('                        SUM( CASE  JOBTYPE_CD WHEN ''03'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''04'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''10'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''20'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                              ELSE TRAF_SPRT_M END +                                                            ');
               Sql.Add('                             (CASE  SIGN( 50000 - MEAL_SPRT_M ) WHEN -1 THEN MEAL_SPRT_M ELSE 50000 END)                                  ');
               Sql.Add('                           ) ELSE 0 END                                NO_TAX02     ,                                                 ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN ''03'' THEN                                                            ');
               Sql.Add('                        SUM( CASE  JOBTYPE_CD WHEN ''03'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''04'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''10'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''20'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                              ELSE TRAF_SPRT_M END +                                                            ');
               Sql.Add('                             (CASE  SIGN( 50000 - MEAL_SPRT_M ) WHEN -1 THEN MEAL_SPRT_M ELSE 50000 END)                                  ');
               Sql.Add('                          ) ELSE 0 END                                NO_TAX03     ,                                                 ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN ''04'' THEN                                                            ');
               Sql.Add('                        SUM( CASE  JOBTYPE_CD WHEN ''03'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''04'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''10'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''20'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                              ELSE TRAF_SPRT_M END +                                                            ');
               Sql.Add('                             (CASE  SIGN( 50000 - MEAL_SPRT_M ) WHEN -1 THEN MEAL_SPRT_M ELSE 50000 END)                                  ');
               Sql.Add('                           ) ELSE 0 END                                NO_TAX04     ,                                                 ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN ''05'' THEN                                                            ');
               Sql.Add('                        SUM( CASE  JOBTYPE_CD WHEN ''03'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''04'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''10'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''20'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                              ELSE TRAF_SPRT_M END +                                                            ');
               Sql.Add('                             (CASE  SIGN( 50000 - MEAL_SPRT_M ) WHEN -1 THEN MEAL_SPRT_M ELSE 50000 END)                                  ');
               Sql.Add('                           ) ELSE 0 END                                NO_TAX05     ,                                                 ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN ''06'' THEN                                                            ');
               Sql.Add('                        SUM( CASE  JOBTYPE_CD WHEN ''03'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''04'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''10'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''20'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                              ELSE TRAF_SPRT_M END +                                                            ');
               Sql.Add('                             (CASE  SIGN( 50000 - MEAL_SPRT_M ) WHEN -1 THEN MEAL_SPRT_M ELSE 50000 END)                                  ');
               Sql.Add('                           ) ELSE 0 END                                NO_TAX06     ,                                                 ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN ''07'' THEN                                                            ');
               Sql.Add('                        SUM( CASE  JOBTYPE_CD WHEN ''03'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''04'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''10'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''20'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                              ELSE TRAF_SPRT_M END +                                                            ');
               Sql.Add('                             (CASE  SIGN( 50000 - MEAL_SPRT_M ) WHEN -1 THEN MEAL_SPRT_M ELSE 50000 END)                                  ');
               Sql.Add('                          ) ELSE 0 END                                NO_TAX07     ,                                                 ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN ''08'' THEN                                                            ');
               Sql.Add('                        SUM( CASE  JOBTYPE_CD WHEN ''03'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''04'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''10'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''20'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                              ELSE TRAF_SPRT_M END +                                                            ');
               Sql.Add('                             (CASE  SIGN( 50000 - MEAL_SPRT_M ) WHEN -1 THEN MEAL_SPRT_M ELSE 50000 END)                                  ');
               Sql.Add('                          ) ELSE 0 END                                NO_TAX08     ,                                                 ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN ''09'' THEN                                                            ');
               Sql.Add('                        SUM( CASE  JOBTYPE_CD WHEN ''03'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''04'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''10'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''20'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                              ELSE TRAF_SPRT_M END +                                                            ');
               Sql.Add('                             (CASE  SIGN( 50000 - MEAL_SPRT_M ) WHEN -1 THEN MEAL_SPRT_M ELSE 50000 END)                                  ');
               Sql.Add('                           ) ELSE 0 END                                NO_TAX09     ,                                                 ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN ''10'' THEN                                                            ');
               Sql.Add('                        SUM( CASE  JOBTYPE_CD WHEN ''03'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''04'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''10'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''20'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                              ELSE TRAF_SPRT_M END +                                                            ');
               Sql.Add('                             (CASE  SIGN( 50000 - MEAL_SPRT_M ) WHEN -1 THEN MEAL_SPRT_M ELSE 50000 END)                                  ');
               Sql.Add('                           ) ELSE 0 END                                NO_TAX10     ,                                                 ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN ''11'' THEN                                                             ');
               Sql.Add('                        SUM( CASE  JOBTYPE_CD WHEN ''03'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''04'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''10'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''20'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                              ELSE TRAF_SPRT_M END +                                                            ');
               Sql.Add('                             (CASE  SIGN( 50000 - MEAL_SPRT_M ) WHEN -1 THEN MEAL_SPRT_M ELSE 50000 END)                                  ');
               Sql.Add('                           ) ELSE 0 END                                NO_TAX11     ,                                                 ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN ''12'' THEN                                                             ');
               Sql.Add('                        SUM( CASE  JOBTYPE_CD WHEN ''03'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''04'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''10'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                                              WHEN ''20'' THEN (CASE  SIGN( 200000 - TRAF_SPRT_M ) WHEN -1 THEN TRAF_SPRT_M ELSE 200000 END) ');
               Sql.Add('                              ELSE TRAF_SPRT_M END +                                                            ');
               Sql.Add('                             (CASE  SIGN( 50000 - MEAL_SPRT_M ) WHEN -1 THEN MEAL_SPRT_M ELSE 50000 END)                                  ');
               Sql.Add('                           ) ELSE 0 END                                NO_TAX12     ,   ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''01''   ');
               Sql.Add('                        THEN SUM(PY_T_SUM ) ELSE  0 END                PY_T_SUM01   ,   ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''02''   ');
               Sql.Add('                        THEN SUM(PY_T_SUM ) ELSE  0 END                PY_T_SUM02   ,   ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''03''   ');
               Sql.Add('                        THEN SUM(PY_T_SUM ) ELSE  0 END                PY_T_SUM03   ,   ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''04''   ');
               Sql.Add('                        THEN SUM(PY_T_SUM ) ELSE  0 END                PY_T_SUM04   ,   ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''05''   ');
               Sql.Add('                        THEN SUM(PY_T_SUM ) ELSE  0 END                PY_T_SUM05   ,   ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''06''   ');
               Sql.Add('                        THEN SUM(PY_T_SUM ) ELSE  0 END                PY_T_SUM06   ,   ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''07''   ');
               Sql.Add('                        THEN SUM(PY_T_SUM ) ELSE  0 END                PY_T_SUM07   ,   ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''08''   ');
               Sql.Add('                        THEN SUM(PY_T_SUM ) ELSE  0 END                PY_T_SUM08   ,   ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''09''   ');
               Sql.Add('                        THEN SUM(PY_T_SUM ) ELSE  0 END                PY_T_SUM09   ,   ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''10''   ');
               Sql.Add('                        THEN SUM(PY_T_SUM ) ELSE  0 END                PY_T_SUM10   ,   ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''11''   ');
               Sql.Add('                        THEN SUM(PY_T_SUM ) ELSE  0 END                PY_T_SUM11   ,   ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''12''   ');
               Sql.Add('                        THEN SUM(PY_T_SUM ) ELSE  0 END                PY_T_SUM12   ,   ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''01''   ');
               Sql.Add('                        THEN SUM(BNS       + SPC_BNS   +  PTRAIN_MN + INCNTIV) ');
               Sql.Add('                            ELSE 0 END                               BONUS01,  ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''02''           ');
               Sql.Add('                        THEN SUM(BNS       + SPC_BNS   +  PTRAIN_MN + INCNTIV) ');
               Sql.Add('                            ELSE 0 END                               BONUS02,  ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''03''           ');
               Sql.Add('                        THEN SUM(BNS       + SPC_BNS   +  PTRAIN_MN + INCNTIV )');
               Sql.Add('                            ELSE 0 END                               BONUS03,  ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''04''           ');
               Sql.Add('                        THEN SUM(BNS       + SPC_BNS   +  PTRAIN_MN + INCNTIV )');
               Sql.Add('                            ELSE 0 END                               BONUS04,  ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''05''           ');
               Sql.Add('                        THEN SUM(BNS       + SPC_BNS   +  PTRAIN_MN + INCNTIV )');
               Sql.Add('                            ELSE 0 END                               BONUS05,  ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''06''           ');
               Sql.Add('                        THEN SUM(BNS       + SPC_BNS   +  PTRAIN_MN + INCNTIV )');
               Sql.Add('                            ELSE 0 END                               BONUS06,  ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''07''           ');
               Sql.Add('                        THEN SUM(BNS       + SPC_BNS   +  PTRAIN_MN + INCNTIV )');
               Sql.Add('                            ELSE 0 END                               BONUS07,  ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''08''           ');
               Sql.Add('                        THEN SUM(BNS       + SPC_BNS   +  PTRAIN_MN + INCNTIV )');
               Sql.Add('                            ELSE 0 END                               BONUS08,  ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''09''           ');
               Sql.Add('                        THEN SUM(BNS       + SPC_BNS   +  PTRAIN_MN + INCNTIV )');
               Sql.Add('                            ELSE 0 END                               BONUS09,  ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''10''           ');
               Sql.Add('                        THEN SUM(BNS       + SPC_BNS   +  PTRAIN_MN + INCNTIV )');
               Sql.Add('                            ELSE 0 END                               BONUS10,  ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''11''           ');
               Sql.Add('                        THEN SUM(BNS       + SPC_BNS   +  PTRAIN_MN + INCNTIV )');
               Sql.Add('                            ELSE 0 END                               BONUS11,  ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''12''           ');
               Sql.Add('                        THEN SUM(BNS       + SPC_BNS   +  PTRAIN_MN + INCNTIV )');
               Sql.Add('                            ELSE 0 END                               BONUS12,  ');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''01''           ');
               Sql.Add('                        THEN SUM(PY_GATAX_C  +  BNS_GATAX_C ) ELSE 0 END        SO_TAX01,');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''02''                     ');
               Sql.Add('                        THEN SUM(PY_GATAX_C  +  BNS_GATAX_C ) ELSE 0 END        SO_TAX02,');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''03''                     ');
               Sql.Add('                        THEN SUM(PY_GATAX_C  +  BNS_GATAX_C ) ELSE 0 END        SO_TAX03,');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''04''                     ');
               Sql.Add('                        THEN SUM(PY_GATAX_C  +  BNS_GATAX_C ) ELSE 0 END        SO_TAX04,');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''05''                     ');
               Sql.Add('                        THEN SUM(PY_GATAX_C  +  BNS_GATAX_C ) ELSE 0 END        SO_TAX05,');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''06''                     ');
               Sql.Add('                        THEN SUM(PY_GATAX_C  +  BNS_GATAX_C ) ELSE 0 END        SO_TAX06,');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''07''                     ');
               Sql.Add('                        THEN SUM(PY_GATAX_C  +  BNS_GATAX_C ) ELSE 0 END        SO_TAX07,');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''08''                     ');
               Sql.Add('                        THEN SUM(PY_GATAX_C  +  BNS_GATAX_C ) ELSE 0 END        SO_TAX08,');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''09''                     ');
               Sql.Add('                        THEN SUM(PY_GATAX_C  +  BNS_GATAX_C ) ELSE 0 END        SO_TAX09,');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''10''                     ');
               Sql.Add('                        THEN SUM(PY_GATAX_C  +  BNS_GATAX_C ) ELSE 0 END        SO_TAX10,');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''11''                     ');
               Sql.Add('                        THEN SUM(PY_GATAX_C  +  BNS_GATAX_C ) ELSE 0 END        SO_TAX11,');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''12''                     ');
               Sql.Add('                        THEN SUM(PY_GATAX_C  +  BNS_GATAX_C ) ELSE 0 END        SO_TAX12,');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''01''                     ');
               Sql.Add('                        THEN SUM(PY_RES_TAX  +  BNS_RES_TAX ) ELSE 0 END        RES_TAX01,');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''02''                     ');
               Sql.Add('                        THEN SUM(PY_RES_TAX  +  BNS_RES_TAX ) ELSE 0 END        RES_TAX02,');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''03''                     ');
               Sql.Add('                        THEN SUM(PY_RES_TAX  +  BNS_RES_TAX ) ELSE 0 END        RES_TAX03,');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''04''                     ');
               Sql.Add('                        THEN SUM(PY_RES_TAX  +  BNS_RES_TAX ) ELSE 0 END        RES_TAX04,');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''05''                     ');
               Sql.Add('                        THEN SUM(PY_RES_TAX  +  BNS_RES_TAX ) ELSE 0 END        RES_TAX05,');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''06''                     ');
               Sql.Add('                        THEN SUM(PY_RES_TAX  +  BNS_RES_TAX ) ELSE 0 END        RES_TAX06,');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''07''                     ');
               Sql.Add('                        THEN SUM(PY_RES_TAX  +  BNS_RES_TAX ) ELSE 0 END        RES_TAX07,');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''08''                     ');
               Sql.Add('                        THEN SUM(PY_RES_TAX  +  BNS_RES_TAX ) ELSE 0 END        RES_TAX08,');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''09''                     ');
               Sql.Add('                        THEN SUM(PY_RES_TAX  +  BNS_RES_TAX ) ELSE 0 END        RES_TAX09,');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''01''                     ');
               Sql.Add('                        THEN SUM(PY_RES_TAX  +  BNS_RES_TAX ) ELSE 0 END        RES_TAX10,');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''11''                     ');
               Sql.Add('                        THEN SUM(PY_RES_TAX  +  BNS_RES_TAX ) ELSE 0 END        RES_TAX11,');
               Sql.Add('                        CASE  SUBSTRING( PY_DT, 5, 2 )  WHEN  ''12''                     ');
               Sql.Add('                        THEN SUM(PY_RES_TAX  +  BNS_RES_TAX ) ELSE 0 END        RES_TAX12');
               Sql.Add('                   FROM GBMOSALT                                                      ');
               Sql.Add('                   WHERE   1    =   1   ');
               if Trim(COND_YEAR) <> '' then
               Sql.Add('                    AND SUBSTRING(PY_DT,1,4) = ' + '''' + Trim(COND_YEAR) + '''          ');
               Sql.Add('                    AND PY_CD = ''1''     /* 특별급여를 테스트용으로 만들었기 때문에. 추후 특별급여를 포함해야하면 제거 */ ');
               Sql.Add('                    AND HOSPI_CLS = ''1'' /*본원자료만*/                              ');
               if Trim(JOBTYPE1_CD) <> '' then
               Sql.Add('                    AND JOBTYPE1_CD = ISNULL( ' + '''' + Trim(JOBTYPE1_CD) + ''', JOBTYPE1_CD )   ');
               if Trim(ID) <> '' then
               Sql.Add('                    AND ID = ISNULL(' + '''' + Trim(ID) + ''', ID )     ');
               Sql.Add('                  GROUP BY ID, SUBSTRING( PY_DT, 5, 2 )                 ');
               Sql.Add('                  ) A                                                       ');
               Sql.Add('               GROUP BY A.ID        ) A , GBYRADJT B, GBSALBCT C            ');
               Sql.Add('    WHERE   1    =   1   ');
               if Trim(COND_YEAR) <> '' then
               Sql.Add('      AND  SUBSTRING(B.ADJMT_DT,1,4) = ' + '''' + Trim(COND_YEAR) + '''    ');
               Sql.Add('      AND  B.ID = A.ID                                                     ');
               Sql.Add('      AND  C.ID = A.ID                                                      ');
               if Trim(Index_String) <> '' then
               Sql.Add('   ORDER BY ' + Index_String);
               memo1.Text := '';
               memo1.Text := Sql.Text;
               Open;
          finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;

end;


procedure TGB8250S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

end.
