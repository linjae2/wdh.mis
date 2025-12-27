unit GB2102T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, DBSumLst, StdCtrls, ComCtrls, Spin, DBGridEH,
  GradRoundBtn, Grids, DBGrids, Buttons, NumEdit, //sButtonControl, sCustomButton,
  ExtCtrls, DBCtrls, RzCmboBx, Mask, RzEdit, RzPanel,
  BaseGrid, AdvGrid, DBAdvGrid, RzSpnEdt, RzTabs, RzRadGrp, AdvCGrid,
  RzButton, RzRadChk, AdvObj;

type
  TGB2102S = class(TForm)
    StatusBar1: TStatusBar;
    Memo1: TMemo;
    ListBox1: TListBox;
    DBSL_Y_Result: TDBSumList;
    DBSL_Result: TDBSumList;
    DS_Y_Result: TDataSource;
    CDSetY_Result: TADOQuery;
    CDSetY_ResultPY_DT: TStringField;
    CDSetY_ResultJOBTYPE1_CD: TStringField;
    CDSetY_ResultEND_CLS: TStringField;
    CDSetY_ResultMAN: TIntegerField;
    CDSetY_ResultWOMAN: TIntegerField;
    CDSetY_ResultACOUNT: TIntegerField;
    CDSetY_ResultJOBNAME: TStringField;
    CDSet_Result: TADOQuery;
    CDSet_ResultJOBTYPE_CD: TStringField;
    CDSet_ResultEND_CLS: TStringField;
    CDSet_ResultMAN: TIntegerField;
    CDSet_ResultWOMAN: TIntegerField;
    CDSet_ResultACOUNT: TIntegerField;
    CDSet_ResultJOBNAME: TStringField;
    DS_Result: TDataSource;
    CDSet_End: TADOQuery;
    CDSet_EndEND_COUNT: TIntegerField;
    DS_End: TDataSource;
    CDSet_id: TADOQuery;
    CDSet_idID: TStringField;
    CDSet_idNM: TStringField;
    CDSet_idLu_JikJong: TStringField;
    CDSet_idLu_JikGub: TStringField;
    CDSet_idNEW_PYSTEP: TStringField;
    CDSet_idIN_HOSPI_DT: TStringField;
    CDSet_idLu_CostUntCd: TStringField;
    CDSet_idLu_Lg_Jobtype: TStringField;
    CDSet_idJOBTYPE_CD: TStringField;
    CDSet_idJOBTYPE1_CD: TStringField;
    CDSet_idPOSRK_CD: TStringField;
    CDSet_idCOST_UNT_CD: TStringField;
    CDSet2: TADOQuery;
    CDSet2ID: TStringField;
    CDSet2NM: TStringField;
    CDSet2Lu_JikJong: TStringField;
    CDSet2Lu_JikGub: TStringField;
    CDSet2NEW_PYSTEP: TStringField;
    CDSet2IN_HOSPI_DT: TStringField;
    CDSet2Lu_CostUntCd: TStringField;
    CDSet2Lu_Lg_Jobtype: TStringField;
    CDSet2JOBTYPE_CD: TStringField;
    CDSet2JOBTYPE1_CD: TStringField;
    CDSet2POSRK_CD: TStringField;
    CDSet2COST_UNT_CD: TStringField;
    DS2: TDataSource;
    DS_Id: TDataSource;
    CDSet_Minus: TADOQuery;
    CDSet_MinusID: TStringField;
    CDSet_MinusNM: TStringField;
    CDSet_MinusLu_JikJong: TStringField;
    CDSet_MinusLu_JikGub: TStringField;
    CDSet_MinusNEW_PYSTEP: TStringField;
    CDSet_MinusLu_CostUntCd: TStringField;
    CDSet_MinusPY_T_SUM: TFloatField;
    CDSet_MinusD_MONY_SUM: TFloatField;
    CDSet_MinusCREDIT_FS: TFloatField;
    CDSet_MinusNETINCOM: TFloatField;
    CDSet_MinusJOBTYPE_CD: TStringField;
    CDSet_MinusCOST_UNT_CD: TStringField;
    CDSet_MinusPOSRK_CD: TStringField;
    DS_Minus: TDataSource;
    AQuery: TADOQuery;
    pn_1: TPanel;
    dtp_Pay_Dt: TDateTimePicker;
    dblcbx_Pycd: TDBLookupComboBox;
    pn_2: TPanel;
    pn_JobCls: TPanel;
    pn_Bonus: TPanel;
    pn_3: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Label10: TLabel;
    Label12: TLabel;
    Animate1: TAnimate;
    GradRoundBtn1: TGradRoundBtn;
    GradRoundBtn2: TGradRoundBtn;
    GradRoundBtn3: TGradRoundBtn;
    GradRoundBtn4: TGradRoundBtn;
    GradRoundBtn5: TGradRoundBtn;
    GradRoundBtn6: TGradRoundBtn;
    RzPanel1: TRzPanel;
    RzPanel2: TRzPanel;
    rg_JobType: TRzRadioGroup;
    RzPanel3: TRzPanel;
    rg_Kita1: TRzRadioGroup;
    rg_Kita2: TRzRadioGroup;
    RzPanel4: TRzPanel;
    RzPanel5: TRzPanel;
    RzPageControl1: TRzPageControl;
    TabSheet3: TRzTabSheet;
    TabSheet4: TRzTabSheet;
    Label11: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    st_Result: TStaticText;
    st_Result_W: TStaticText;
    st_Result_M: TStaticText;
    bbt_Result: TGradRoundBtn;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    bbt_Y_Result: TGradRoundBtn;
    st_Y_Result: TStaticText;
    st_Y_Result_W: TStaticText;
    st_Y_Result_M: TStaticText;
    sped_Year: TRzSpinEdit;
    PageControl1: TRzPageControl;
    RzTabSheet1: TRzTabSheet;
    RzTabSheet2: TRzTabSheet;
    pn_PersonAct: TPanel;
    bbt_Id_Insert: TGradRoundBtn;
    bbt_Id_Delete: TGradRoundBtn;
    bbt_Clear: TGradRoundBtn;
    ed_Id: TEdit;
    RzPanel6: TRzPanel;
    pn_MinusView: TPanel;
    bbt_Result_Minus: TGradRoundBtn;
    DBGrid1: TDBGrid;
    DBGridEH2: TDBGridEH;
    DBGEH_Mon: TDBGridEH;
    DBGEH_Year: TDBGridEH;
    DBAdvGrid1: TDBAdvGrid;
    DBAdvGrid2: TDBAdvGrid;
    ed_Pay_Dt: TEdit;
    Memo2: TMemo;
    pnlSEmp: TPanel;
    AdvColumnGrid1: TAdvColumnGrid;
    ed_Nm: TEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_2310Click(Sender: TObject);
    procedure bbt_GBA_P_01Click(Sender: TObject);
    procedure bbt_GBX_P_01Click(Sender: TObject);
    procedure ed_IdExit(Sender: TObject);
    procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_Id_InsertClick(Sender: TObject);
    procedure bbt_Id_DeleteClick(Sender: TObject);
    procedure bbt_ClearClick(Sender: TObject);
    procedure ed_Pay_DtEnter(Sender: TObject);
    procedure dtp_Pay_DtExit(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure bbt_ResultClick(Sender: TObject);
    procedure bbt_Result_MinusClick(Sender: TObject);
    procedure bbt_Y_ResultClick(Sender: TObject);
    procedure rg_JobType1Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Panel1Click(Sender: TObject);
    procedure CheckBox3Click(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
    procedure bbt_End_ClsClick(Sender: TObject);
    procedure DBSL_ResultSumListChanged(Sender: TObject);
    procedure DBSL_Y_ResultSumListChanged(Sender: TObject);
    procedure dtp_Pay_DtChange(Sender: TObject);
    procedure AdvColumnGrid1CanEditCell(Sender: TObject; ARow,
      ACol: Integer; var CanEdit: Boolean);
  private
    { Private declarations }
    NowDate:    TDateTime;
    ROW_CNT:    String;
    ITEM_LIST:  Variant;
    gJobtype:   String;    {급여지급처리 직종을 위한 변수}
    s_Bns_Kind: String;    {교수직 상여구분을 위한 변수}

    function GetSalDay(JobType: String): String;
    procedure DispSEmpList;
    procedure InitGrid(aGrid: TAdvColumnGrid);
  public
    { Public declarations }
  end;

var
  GB2102S: TGB2102S;

implementation

uses GBDMT,
     mUtils,
     comfunc,
     GASPLHT,
     GB2310T,
     gba_pay_ja_01,
     gba_pay_ja_06,
     gba_pay_ja_04,
     gba_pay_ja_05,
     gba_pay_ja_07,
//     gba_pay_01,
//     gba_pay_02,
//     gba_pay_03,
//     gba_pay_04,
//     gba_pay_05,
     gbx_p_ja_01,
     gbx_p_ja_04,
     gbx_p_ja_07,
//     gbx_p_01,
     gbe_p_01,
     gba_p_05_ja,
//     gbx_ps_01,
     DateUtils, GB1112T;


{$R *.dfm}

procedure TGB2102S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB2102S := nil;
   Action := caFree;
end;

procedure TGB2102S.FormShow(Sender: TObject);
begin
  {system time을 급여지급일자에 현재일을 보여주기 위한 작업임}
   with GBDMS do
   begin
      CDSet_Sysdate.Active := True;
      dtp_Pay_Dt.Date := StrToDate2(CDSet_Sysdate.FieldValues['SYS_DATE']); // 급여일자
      sped_Year.Value := CDSet_Sysdate.FieldValues['SYS_Y'];                // 급여지금년도
      NowDate := CDSet_Sysdate.FieldValues['SYS_DATE'];
      CDSet_Sysdate.Active := False;

  {   지급코드는 '일반급여'가 기본적으로 나타나게}
      dblcbx_Pycd.KeyValue := '1';

      gJobtype := ''; {급여지급처리 직종을 초기화 시킴}
      if not Lockup_Query.Active then
          Lockup_Query.Active := True;
      if not CDSet_Py_Kind.Active then
          CDSet_Py_Kind.Active := True;
      if not CDSet_Lg_Job.Active then
          CDSet_Lg_Job.Active  := True;
      if not CDSet_JobNm.Active then
          CDSet_JobNm.Active   := True;
   end;
   rg_JobType1Click(rg_JobType)
end;

procedure TGB2102S.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGB2102S.bbt_2310Click(Sender: TObject);             // 금액변경
begin
   if GB2310S = nil then
   begin
      GB2310S := TGB2310S.Create(Application);
      GB2310S.dtp_Pydt.Date := dtp_Pay_Dt.Date;
      GB2310S.dblcbx_Pycd.KeyValue := dblcbx_Pycd.KeyValue;   // 지급코드
      GB2310S.rg_JobType.ItemIndex := rg_Jobtype.ItemIndex;   // 급여처리대상
      GB2310S.ed_Id.Text := ed_Id.Text;
      GB2310S.Show;
   end
   else
   begin
      GB2310S.WindowState := wsNormal;
      GB2310S.Show;
   end;
end;

procedure TGB2102S.bbt_GBA_P_01Click(Sender: TObject);        // 금액계산
var
   rc: longint;
   oerrmsg: string;
   ipay_dt, ipay_cd, ispc_rate, ibns_kind, ikita1, ikita2, iid_wk: string;
   Cnt, iid_unfee, iid_text: Integer;
   msg_str1: string;
   msg_str2: string;
   msg_str3: string;
   {교수직용 변수}
   msg_str4: string;
   ijobtype1_cd, ijiyul: string;
   sMsg: String;
   RCV_LIST:   Variant;
   i: Integer;
begin
     if MessageDlg(ed_Pay_Dt.Text + '  ' + rg_JobType.Items[rg_JobType.ItemIndex] +
                   ' 급여계산시 ' + #13 +
                   '  급여기초자료(기타공제2,기타지급2)에  '  + #13 +
                   '  해당하는 금액을 초기화 작업을 하신 후 ' + #13 +
                   '  급여 계산 작업을 진행하시겠습니까? ',
                   mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
        gJobtype := JobType1_3_NCheck(rg_JobType.ItemIndex);
        ijobtype1_cd := gJobtype;

        Delete_GBSALBCT_Other_JeaSuDang(gJobtype);   // OTH_D_MN1(기타공제2), OTH_PY2(기타지급2)
     end;

     {급여지급일자에 값이 입력되지 않았으면 급여가 계산되지 않도록}
     if Length(ed_Pay_Dt.Text) = 0 then begin
        MessageDlg('급여지급일자를 입력하십시요', mtWarning, [mbOK], 0);
        ed_Pay_DtEnter(Sender);
        Exit;
     end;

     //#+----------------------------------------------------------------------------+
     //#|      RPC Name        :                             |
     //#|      Description     : 월별급여테이블을 조회한다.- GB2100T에서 필요        |
     //#|                        급여 마감처리 확인 작업                             |
     //#|      Relational Table: GBMOSALT                                            |
     //#+----------------------------------------------------------------------------+
     try
        with CDSet_End do begin
             try
                Sql.Clear;
                Sql.BeginUpdate;
                Sql.Add('  SELECT  COUNT(*)   END_COUNT    FROM GBMOSALT  ');
                Sql.Add('   WHERE PY_DT =' + '''' + Trim(DateToStr2(dtp_Pay_Dt.Date)) + ''' ');
                Sql.Add('     AND PY_CD =' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''  ');
                Sql.Add('     AND ISNULL(RTRIM(END_CLS),''N'') = ''Y''           ');
                Sql.EndUpdate;
                Memo1.Text := Sql.Text;
                Open;
             finally
             end;
        end;

        if CDSet_EndEnd_count.Value > 0 then begin
           MessageDlg('이미 마감처리된 자료입니다.', mtWarning, [mbOK], 0);
           Exit;
        end;

        Cnt := 0;
        ITEM_LIST := VarArrayCreate([0, 0], VarOleStr);

        if not CDSet2.IsEmpty then begin
           CDSet2.First;
           ITEM_LIST := VarArrayCreate([0, CDSet2.RecordCount - 1], VarOleStr);

           while not CDSet2.EOF do begin
                 ITEM_LIST[Cnt] := CDSet2ID.Value;
                 Inc(Cnt);
                 CDSet2.Next;
           end;
        end;

        ROW_CNT := IntToStr(Cnt);

        if rg_Jobtype.ItemIndex < 0 then begin
           MessageDlg('직종을 선택하십시요', mtWarning, [mbOK], 0);
           Exit;
        end;

        {직종판단함수 Call}
        gJobtype := JobType1_3_NCheck(rg_JobType.ItemIndex);
        ijobtype1_cd := gJobtype;
        ispc_rate := '0';

        ipay_dt := DateToStr2(dtp_Pay_Dt.Date);
        ipay_cd := dblcbx_Pycd.KeyValue;

        ikita1 := IntToStr(rg_Kita1.ItemIndex + 1);
        ikita2 := IntToStr(rg_Kita2.ItemIndex + 1);
        iid_wk := s_UserId; //작업자

        msg_str2 := fnRadioValue_n(rg_Kita1);             {기타처리1 구분 명칭}
        msg_str3 := fnRadioValue_n(rg_Kita2);             {기타처리2 구분 명칭}


        if CDSet2.Active then begin
           if MessageDlg(ed_Pay_Dt.Text + ' ' + rg_JobType.Items[rg_JobType.ItemIndex] + ' ' +
                         dblcbx_Pycd.Text + '조건으로 ' + #13 +
                         '기타처리1  → ' + msg_str2    + #13 +
                         '기타처리2  → ' + msg_str3    + #13 +
                         ROW_CNT + '명의 개인별 급여를 계산하시겠습니까?',
                         mtConfirmation, [mbYes, mbNo], 0) = mrNo then
              Exit;
        end

        else begin
             if MessageDlg(ed_Pay_Dt.Text + ' ' + rg_JobType.Items[rg_JobType.ItemIndex] + ' ' +
                           dblcbx_Pycd.Text + '조건으로 ' + #13 +
                           '전체 급여를 계산하시겠습니까?',
                           mtConfirmation, [mbYes, mbNo], 0) = mrNo then
                Exit;
        end;

        Panel2.Visible  := True;
        Animate1.Active := True;
        Label12.Caption := '급여 계산 중입니다.!!!';
        Label12.Repaint;
        Panel3.Repaint;

        {일반직, 전공의을 선택한 경우}
        if gJobtype = '1' then begin
           sMsg := '일반직';
           rc := gba_pay_calc01_proc_ja(oerrmsg, //var oerrmsg: String;
                                        ipay_dt,
                                        ipay_cd,
                                        gJobtype,
                                        ROW_CNT, // 처리할 개인번호 갯수
                                        ITEM_LIST, // 처리할 개인번호 배열
                                        ikita1,
                                        ikita2,
                                        iid_wk,
                                        ListBox1, memo2);



        end

        {특수치료직 }
        else if (gJobtype = '6') then begin
             sMsg := '특수촉탁직';

             if pnlSEmp.Visible then begin
                RCV_LIST := VarArrayCreate([0, AdvColumnGrid1.RowCount - 2], varVariant);

                for i:=0 to AdvColumnGrid1.RowCount - 2 do begin
                    RCV_LIST[i]    := VarArrayOf([AdvColumnGrid1.Cells[0,i+1],
                                                  AdvColumnGrid1.Cells[2,i+1]]);
                end;


                rc := gba_pay_calc06_proc_tmp_ja(oerrmsg,   //var oerrmsg: String;
                                                 ipay_dt,
                                                 ipay_cd,
                                                 gJobtype,
                                                 ROW_CNT,   // 처리할 개인번호 갯수
                                                 ITEM_LIST, // 처리할 개인번호 배열
                                                 ikita1,
                                                 ikita2,
                                                 iid_wk,
                                                 ListBox1,
                                                 pnlSEmp.Visible,
                                                 RCV_LIST,
                                                 AdvColumnGrid1.RowCount-1,
                                                 memo2);
             end

             else begin
                  rc := gba_pay_calc06_proc_ja(oerrmsg, //var oerrmsg: String;
                                               ipay_dt,
                                               ipay_cd,
                                               gJobtype,
                                               ROW_CNT, // 처리할 개인번호 갯수
                                               ITEM_LIST, // 처리할 개인번호 배열
                                               ikita1,
                                               ikita2,
                                               iid_wk,
                                               ListBox1,
                                               memo2);
             end;
        end


        {마취과}
        else if (gJobtype = '4') then begin
             sMsg := '단시간I(마취과)';
             rc := gba_pay_calc04_proc_ja(oerrmsg, //var oerrmsg: String;
                                          ipay_dt,
                                          ipay_cd,
                                          gJobtype,
                                          ROW_CNT, // 처리할 개인번호 갯수
                                          ITEM_LIST, // 처리할 개인번호 배열
                                          iid_wk,
                                          ListBox1);
        end

        {단시간II}
        else if (gJobtype = '5') then begin
             sMsg := '단시간II';
             rc := gba_pay_calc05_proc_ja(oerrmsg, //var oerrmsg: String;
                                          ipay_dt,
                                          ipay_cd,
                                          gJobtype,
                                          ROW_CNT, // 처리할 개인번호 갯수
                                          ITEM_LIST, // 처리할 개인번호 배열
                                          iid_wk,
                                          ListBox1);
        end

        {희망근로}
        else begin
             sMsg := '희망근로';
             rc := gba_pay_calc07_proc_ja(oerrmsg, //var oerrmsg: String;
                                          ipay_dt,
                                          ipay_cd,
                                          gJobtype,
                                          ROW_CNT, // 처리할 개인번호 갯수
                                          ITEM_LIST, // 처리할 개인번호 배열
                                          iid_wk,
                                          ListBox1);
        end;

        if rc <> 0 then
           MessageDlg(oerrmsg, mtError,[mbOk], 0)
        else
            MessageDlg(Format('%s 급여계산이 완료되었습니다.', [sMsg]), mtInformation, [mbOK], 0);
     finally
            Panel2.Visible := False;
            Animate1.Active := False;
     end;

     { 작업 후 월별급여인원을 확인하기 위해 }
     bbt_ResultClick(Sender);
end;

procedure TGB2102S.bbt_GBX_P_01Click(Sender: TObject);       // 세금계산
var
   rc: longint;
   oerrmsg: string;
   ipay_dt, ipay_cd, iid_wk, ikita2: string;
   Cnt, iid_unfee: Integer;
   i_option: string;
begin
     //
     //갑근세 계산여부 - 년월차 수당은 갑근세 계산 안함. 2011/01/04
     //
     //if RzCheckBox1.Checked then
     //   use_primary_tax := False
     //else
     use_primary_tax := True;


     {급여지급일자에 값이 입력되지 않았으면 세금이 계산되지 않도록}
     if Length(ed_Pay_Dt.Text) = 0 then begin
        MessageDlg('급여지급일자를 입력하십시요', mtWarning, [mbOK], 0);
        ed_Pay_DtEnter(Sender);
        Exit;
     end;

     //#+----------------------------------------------------------------------------+
     //#|      RPC Name        :                                                     |
     //#|      Description     : 월별급여테이블을 조회한다.- GB2100T에서 필요        |
     //#|                        급여 마감처리 확인 작업                             |
     //#|      Relational Table: GBMOSALT                                            |
     //#+----------------------------------------------------------------------------+
     try
        with CDSet_End do begin
             try
                Sql.Clear;
                Sql.BeginUpdate;
                Sql.Add('  SELECT  COUNT(*)   END_COUNT    FROM GBMOSALT  ');
                Sql.Add('   WHERE PY_DT = ' + '''' + Trim(DateToStr2(dtp_Pay_Dt.Date)) + '''   ');
                Sql.Add('     AND PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''   ');
                Sql.Add('     AND ISNULL(END_CLS,''N'') = ''Y''           ');
                Sql.EndUpdate;
                Open;
                Memo1.Text := '';
                memo1.Text := Sql.Text;
            finally
            end;
        end;

        if CDSet_EndEnd_count.Value > 0 then begin
            MessageDlg('이미 마감처리된 자료입니다.', mtWarning, [mbOK], 0);
            Exit;
        end;

        if rg_Jobtype.ItemIndex < 0 then begin
           MessageDlg('직종을 선택하십시요', mtWarning, [mbOK], 0);
           Exit;
        end;

        //-------------------------------------
        {처리대상 직종 판단-mUtils.pas}
        //-------------------------------------        
        gJobtype := JobType1_3_NCheck(rg_JobType.ItemIndex);
        if StrToIntDef(Trim(gJobtype),0) in [1, 2] then
           ikita2 := IntToStr(rg_Kita2.ItemIndex + 1);

        akita1 := IntToStr(rg_Kita1.ItemIndex + 1);
        Cnt := 0;
        ITEM_LIST := VarArrayCreate([0, 0], VarOleStr);

        if (not CDSet2.IsEmpty) and (PageControl1.ActivePage = RzTabSheet1) then begin {개인별 처리 page면}
           CDSet2.First;
           ITEM_LIST := VarArrayCreate([0, CDSet2.RecordCount - 1], VarOleStr);

           while not CDSet2.EOF do begin
                 ITEM_LIST[Cnt] := CDSet2ID.Value;
                 Inc(Cnt);
                 CDSet2.Next;
           end;
        end

        {마이너스 확인page면}
        else if (not CDSet_Minus.IsEmpty) and (PageControl1.ActivePage = RzTabSheet2) then begin
             CDSet_Minus.First;
             ITEM_LIST := VarArrayCreate([0, CDSet_Minus.RecordCount - 1], VarOleStr);

             while not CDSet_Minus.EOF do begin
                   ITEM_LIST[Cnt] := CDSet_MinusID.Value;
                   Inc(Cnt);
                   CDSet_Minus.Next;
             end;
        end;

        ROW_CNT := IntToStr(Cnt);

        ipay_dt := DateToStr2(dtp_Pay_Dt.Date);
        ipay_cd := dblcbx_Pycd.KeyValue;
        iid_wk  := s_UserId; //작업자 개인번호 등록 요!!!!!

        {개인별처리가 Active}
        if (CDSet2.Active) and (PageControl1.ActivePage = RzTabSheet1) then begin
           if MessageDlg(ed_Pay_Dt.Text + ' ' + rg_JobType.Items[rg_JobType.ItemIndex] + ' ' +
                         dblcbx_Pycd.Text + '조건으로 ' + #13 +
                         ROW_CNT + '명의 개인별 세금을 계산하시겠습니까?',
                         mtConfirmation, [mbYes, mbNo], 0) = mrNo then
              Exit;
        end

        {마이너스확인 Active}
        else if (CDSet_Minus.Active) and (PageControl1.ActivePage = RzTabSheet2) then begin
            if MessageDlg(ed_Pay_Dt.Text + ' ' + rg_JobType.Items[rg_JobType.ItemIndex] + ' ' +
                dblcbx_Pycd.Text + '조건으로 ' + #13
                + ROW_CNT + '명의 마이너스금액자 세금을 계산하시겠습니까?',
                mtConfirmation, [mbYes, mbNo], 0) = mrNo then
                Exit;
        end
        else
        begin
            if MessageDlg(ed_Pay_Dt.Text + ' ' + rg_JobType.Items[rg_JobType.ItemIndex] + ' ' +
                dblcbx_Pycd.Text + '조건으로 ' + #13 +
                '전체 세금을 계산하시겠습니까?',
                mtConfirmation, [mbYes, mbNo], 0) = mrNo then
                Exit;
        end;

        Panel2.Visible := True;
        Animate1.Active := True;
        Label12.Caption := '세금 계산 중입니다.!!!';
        Label12.Repaint;
        Panel3.Repaint;

        if (gJobtype = '1') or (gJobtype = '6') or (gJobtype = '15') then
        begin
        // 일반직일 경우
           rc := gbx_calc01_proc_ja(oerrmsg, //var oerrmsg: String;
                                    ipay_dt,
                                    ipay_cd,
                                    gJobtype,
                                    i_option, // 잔액계산 여부
                                    ROW_CNT, // 처리할 개인번호 갯수
                                    ITEM_LIST, // 처리할 개인번호 배열
                                    iid_wk,
                                    ikita2,
                                    '',
                                    IntToStr(iid_unfee),
                                    0,
                                    ListBox1);
        end
        else if gJobtype = '7' then
        begin
           rc := gbx_calc07_proc_ja(oerrmsg, //var oerrmsg: String;
                                    ipay_dt,
                                    ipay_cd,
                                    gJobtype,
                                    i_option, // 잔액계산 여부
                                    ROW_CNT, // 처리할 개인번호 갯수
                                    ITEM_LIST, // 처리할 개인번호 배열
                                    iid_wk,
                                    ikita2,
                                    '',
                                    IntToStr(iid_unfee),
                                    0,
                                    ListBox1);
        end
        else if (gJobtype = '4') or (gJobtype = '5') then
        begin
           rc := gbx_calc04_proc_ja(oerrmsg, //var oerrmsg: String;
                                    ipay_dt,
                                    ipay_cd,
                                    gJobtype,
                                    i_option, // 잔액계산 여부
                                    ROW_CNT, // 처리할 개인번호 갯수
                                    ITEM_LIST, // 처리할 개인번호 배열
                                    iid_wk,
                                    ikita2,
                                    '',
                                    IntToStr(iid_unfee),
                                    0,
                                    ListBox1);
        end;

        if rc <> 0 then
            ShowMessage(oerrmsg)
        else
            showmessage('세금계산이 완료되었습니다.');
    finally
        Panel2.Visible := False;
        Animate1.Active := False;
    end;
   { 작업 후 월별급여인원을 확인하기 위해 }
    bbt_ResultClick(Sender);

end;

procedure TGB2102S.ed_IdExit(Sender: TObject);
begin
    if (Length(ed_Id.Text)  > 0) and
        (Length(ed_Id.Text) < 7) then
    begin
        MessageDlg('개인번호 7자리를 정확히 입력하십시요', mtWarning, [mbOK], 0);
        ed_Id.Clear;
        ed_Id.SetFocus;
    end;
end;

procedure TGB2102S.ed_IdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
{    if (key = vk_Return) and (Length(ed_Id.Text) = 5) then
        bbt_Id_InsertClick(Sender);
}
     if (Key = vk_Return) and (Length(Trim(ed_Id.Text)) > 0) then
     begin
          GB1112S := TGB1112S.Create(Self);
          try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
               GB1112S := TGB1112S.Create(Application);
               with GB1112S.CDSetnm do
               begin
                    Sql.Clear;
                    Sql.Add(' SELECT * FROM GAINSAMT                            ');
                    Sql.Add(' WHERE ((ID =' + '''' + Trim(ed_Id.Text) + ''') or ');
                    Sql.Add('       (NM =' + '''' + Trim(ed_Id.Text) + ''') )   ');
                    Open;
               end;
          finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;

          if GB1112S.CDSetnm.IsEmpty then
          begin
               ShowMessage('조회하고자 하는 직원명과 같은 이름의 자료가 ' + #13 +
                    '인사마스터에 없습니다 !');
               GB1112S.Free;
               Exit;
          end;
                //동명이인이 없을경우 조회한다
          if ( GB1112S.CDSetnm.RecordCount = 1 ) then
          begin
              ed_ID.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
              ed_Nm.Text := GB1112S.CDSetnmNM.Value;
              GB1112S.Free;
              bbt_Id_InsertClick(Sender);
              Exit;
          end;
              //동명이인이 있을 경우 화면을 띄운다
          if GB1112S.ShowModal = mrOk then
          begin
               ed_ID.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
               ed_Nm.Text := GB1112S.CDSetnmNM.Value;
               GB1112S.Free;
          end;
         bbt_Id_InsertClick(Sender);
     end;
end;

procedure TGB2102S.bbt_Id_InsertClick(Sender: TObject);
var
    i, j: Integer;
begin
    if Length(ed_Id.Text) < 7 then
    begin
        ShowMessage('개인번호 7자리를 정확히 입력하십시요');
        Exit;
    end;

   {직종판단}
    gJobtype := JobType1_3_NCheck(rg_JobType.ItemIndex);

   //#+----------------------------------------------------------------------------+
   //#|      RPC Name        :                                 |
   //#|      Description     : 급여기본정보테이블을 조회한다.- GB2100T에서 필요    |
   //#|      Relational Table: GBSALBCT                                            |
   //#+----------------------------------------------------------------------------+
    with CDSet_Id do
    begin
        try
            Screen.Cursor := crSqlWait;
            memo1.Text := '';
            Sql.Clear;
            Sql.BeginUpdate;
            Sql.Add('  SELECT    /*개인번호        */       ID,             ');
            Sql.Add('            /*직종코드        */       JOBTYPE_CD,     ');
            Sql.Add('            /*성명            */       NM,             ');
            Sql.Add('            /*주민등록번호    */       SSN,            ');
            Sql.Add('            /*직종구분        */       JOBTYPE1_CD,    ');
            Sql.Add('            /*직급코드        */       POSRK_CD,       ');
            Sql.Add('            /*최신호봉        */       NEW_PYSTEP,     ');
            Sql.Add('            /*책임회계단위코드*/       COST_UNT_CD,    ');
            Sql.Add('            /*입사일자        */       IN_HOSPI_DT     ');
            Sql.Add('  FROM GBSALBCT                                        ');
            Sql.Add('  WHERE ID = ' + '''' + Trim(Ed_id.Text) + '''   ');
            Sql.Add('    AND JOBTYPE1_CD =' + '''' + Trim(gJobType) + '''  ');
            Sql.EndUpdate;
            memo1.Text := Sql.Text;
            Open;
        finally
            Screen.Cursor := crArrow;
        end;
    end;

    if CDSet_Id.RecordCount < 1 then
    begin
        ShowMessage('급여기본정보에 해당 직원이 없거나'
            + #13 + '선택하신 직종에 없는 개인번호입니다');
        Exit;
    end
    else
    begin
        if CDSet2.Active then {만약 CDSet2가 열려있다면-즉,CDSet2에 data가 있다면}
        begin
         //ID Check; {Duplication check}
            if CDSet2.Locate('ID', VarArrayOf([CDSet_Id.FieldByName('ID').Value])[0], []) then
            begin
                ShowMessage('같은 값이 존재합니다.');
                Abort;
            end;

            for j := 0 to CDSet_Id.RecordCount - 1 do
            begin
                CDSet2.Append;
                for i := 0 to CDSet_Id.FieldCount - 1 do
                begin
                    CDSet2.Fields[i].Value := CDSet_Id.Fields[i].Value;
                end;
                CDSet2.Post;

                if CDSet_Id.RecordCount > 1 then
                begin
                    if not CDSet_Id.EOF then
                        CDSet_Id.Next;
                end;
            end;
        end
        else {CDSet2에 처음 data가 들어갈때}
        begin
            CDSet2.Clone(CDSet_Id, ltUnspecified);
            CDSet2.Active := True;
        end;
    end;
    bbt_Id_Delete.Enabled := True;
    bbt_Clear.Enabled := True;

    ed_Id.SetFocus;
    ed_Id.SelectAll;
end;

procedure TGB2102S.bbt_Id_DeleteClick(Sender: TObject);
begin
    if not CDSet2.Active then exit;
     
    if CDSet2.RecordCount > 1 then {만약에 CDSet에 있는 data가 1건보다 크다면}
    begin
        CDSet2.Delete;
    end
    else if CDSet2.RecordCount = 1 then {만약에 CDSet에 data가 1건 있다면}
    begin
        CDSet2.delete;
        CDSet2.Active := False;
        bbt_Id_Delete.Enabled := False;
        bbt_Clear.Enabled := False;
    end;
end;

procedure TGB2102S.bbt_ClearClick(Sender: TObject);
begin
    CDSet2.Active := False;
    bbt_Id_Delete.Enabled := False;
    bbt_Clear.Enabled := False;
   //  ed_Id.Clear; {개인번호도 보여지길 원치 않으면 clear함.}
    ed_Id.SetFocus;
    ed_Id.SelectAll;
end;

procedure TGB2102S.ed_Pay_DtEnter(Sender: TObject);
begin
    dtp_Pay_Dt.Left := ed_Pay_Dt.Left; {왼쪽 위치에 보여준다}
    dtp_Pay_Dt.Top := ed_Pay_Dt.Top; {높이를 찾아가도록 함}
    dtp_Pay_Dt.BringToFront;
    dtp_Pay_Dt.Visible := True;

   {SetFocus를 시켜주어야지 dtp_Pay_DtExit procedure가 유효해진다.}
    dtp_Pay_Dt.SetFocus;
end;

procedure TGB2102S.dtp_Pay_DtExit(Sender: TObject);
begin
    dtp_Pay_Dt.Visible := False; {datetimepicker를 빠져나오면 visible을 false로}
    ed_Pay_Dt.Text := DateToStr(dtp_Pay_Dt.Date);
   //if Copy(ed_Pay_Dt.Text,6,2) =
end;

procedure TGB2102S.bbt_DeleteClick(Sender: TObject);
var
  s_Id: string;
  rc: longint;
  oerrmsg: string;
  ipay_dt, ipay_cd, iid_calc: string;
begin
   {급여지급일자에 값이 입력되지 않았으면 작동되지 않도록}
    if Length(ed_Pay_Dt.Text) = 0 then
    begin
       MessageDlg('삭제하고자 하는 급여지급일자를 입력하십시요', mtWarning, [mbOK], 0);
       ed_Pay_DtEnter(Sender);
       Exit;
    end;

   //if CDSet2.Active = False then Exit;
   {직종판단}
    gJobtype := JobType1_3_NCheck(rg_JobType.ItemIndex);

    if rg_Jobtype.ItemIndex < 0 then
    begin
       MessageDlg('직종을 선택하십시요', mtWarning, [mbOK], 0);
       Exit;
    end;

    s_Id := ''; {s_Id의 초기화}
    if length(ed_Id.Text) > 0 then {개인번호가 입력되어 있으면}
       s_Id := '개인번호 ' + ed_Id.Text;

    if MessageDlg(Format('%s %s %s %s 의 ' + #13
                         + '월별급여 DATA를 정말로 삭제하시겠습니까?', [ed_Pay_Dt.Text, dblcbx_Pycd.Text,
                                                                        rg_JobType.Items[rg_JobType.ItemIndex],
                                                                        s_Id]),
                  mtWarning, [mbYes, mbNo], 0) = mrNo then
       Exit
    else
    begin
        if Get_PayEndCls_Return(DeleteBar(ed_Pay_Dt.Text), gJobtype) = 'Y' then
        begin
            ShowMessage('현재 마감된 급여 내역입니다. 삭제 할 수 없습니다.');
            Exit;
        end;
        try
            GASPLHS := TGASPLHS.create(Application);
            GASPLHS.Lbl_Message.Caption := '급여 삭제 중입니다...';
            GASPLHS.Show;
            GASPLHS.Refresh;

            if CDSet2.Active = True then
            begin
                CDSet2.First;
                while not CDSet2.Eof do
                begin
                    ipay_dt := DateToStr2(dtp_Pay_Dt.Date);
                    ipay_cd := dblcbx_Pycd.KeyValue;
                    iid_calc := Trim(CDSet2.FieldByName('ID').AsString);

                    rc := gb_p_2100_proc_n(oerrmsg, //var oerrmsg: String;
                                           ipay_dt,
                                           ipay_cd,
                                           gJobtype,
                                           iid_calc);
                                           CDSet2.Next;
                end;
            end
            else
            begin
                ipay_dt := DateToStr2(dtp_Pay_Dt.Date);
                ipay_cd := dblcbx_Pycd.KeyValue;
                rc := gb_p_2100_proc_n(oerrmsg, //var oerrmsg: String;
                                       ipay_dt,
                                       ipay_cd,
                                       gJobtype,
                                       '');
            end;
            if rc <> 0 then
                MessageDlg(oerrmsg, mtInformation, [mbOK], 0)
            else
                ShowMessage('월별급여내역의 해당 자료가 삭제 되었습니다');
        finally
            GASPLHS.Hide;
            GASPLHS.Free;
        end;
    end;
   { 작업 후 월별급여인원을 확인하기 위해 }
    bbt_ResultClick(Sender);
end;

procedure TGB2102S.bbt_ResultClick(Sender: TObject);
begin
   {급여지급일자에 값이 입력되지 않았으면 작동되지 않도록}
    if Length(ed_Pay_Dt.Text) = 0 then
    begin
        MessageDlg('급여지급일자를 입력하십시요', mtWarning, [mbOK], 0);
        ed_Pay_DtEnter(Sender);
        Exit;
    end;

   {직종판단}
    gJobtype := JobType1_3_NCheck(rg_JobType.ItemIndex);
   //#+----------------------------------------------------------------------------+
   //#|      RPC Name        :                                 |
   //#|      Description     : 월별급여테이블을 조회한다.- GB2100T에서 필요        |
   //#|      Relational Table: GBMOSALT                                            |
   //#+----------------------------------------------------------------------------+
    with CDSet_Result do
    begin
        try
            GASPLHS := TGASPLHS.create(Application);
            GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
            GASPLHS.Show;
            GASPLHS.Refresh;
            Memo1.Text := '';
            Sql.Clear;
            Sql.BeginUpdate;
            Sql.Add('  SELECT /*대분직종   */     JOBTYPE_CD    JOBTYPE_CD,                                         ');
            Sql.Add('         /*마감여부   */     END_CLS        END_CLS,                                           ');
            Sql.Add('         /*남자 인원수*/     SUM(MAN)       MAN,                                               ');
            Sql.Add('         /*여자 인원수*/     SUM(WOMAN)     WOMAN,                                             ');
            Sql.Add('         /*인원수     */     SUM(ACOUNT)    ACOUNT  FROM (                                     ');
            Sql.Add('  SELECT /*대분직     */     JOBTYPE_CD                      JOBTYPE_CD,                       ');
            Sql.Add('         /*마감여부   */     END_CLS                         END_CLS,                          ');
            Sql.Add('         /*남자 인원수*/     SUM( CASE SUBSTRING(SSN,7,1) WHEN ''1'' THEN 1 ELSE 0 END )   MAN,');
            Sql.Add('         /*여자 인원수*/     0 WOMAN,                                                          ');
            Sql.Add('         /*인원수     */     COUNT(*)       ACOUNT                                             ');
            Sql.Add('   FROM GBMOSALT                                                                               ');
            Sql.Add('  WHERE PY_DT = '       + '''' + Trim(DateToStr2(dtp_pay_Dt.Date)) + '''                       ');
            Sql.Add('    AND PY_CD = '       + '''' + Trim(dblcbx_pycd.KeyValue) + '''                              ');
            Sql.Add('    AND JOBTYPE1_CD = ' + '''' + Trim(gJobType) + '''                                       ');
            Sql.Add('    AND SUBSTRING(SSN,7,1) = ''1''                                                             ');
            Sql.Add('   GROUP BY JOBTYPE_CD, END_CLS                                                                ');
            Sql.Add('  UNION ALL                                                                                    ');
            Sql.Add('  SELECT /*대분직종    */    JOBTYPE_CD                      JOBTYPE_CD,                       ');
            Sql.Add('         /*마감여부     */   END_CLS                         END_CLS,                          ');
            Sql.Add('         /*남자 인원수*/     0                               MAN,                              ');
            Sql.Add('         /*여자 인원수*/     SUM( CASE SUBSTRING(SSN,7,1) WHEN ''2'' THEN 1 ELSE 0 END ) WOMAN,');
            Sql.Add('         /*인원수     */     COUNT(*)                        ACOUNT                            ');
            Sql.Add('   FROM GBMOSALT                                                                               ');
            Sql.Add('  WHERE PY_DT = '       + '''' + Trim(DateToStr2(dtp_pay_Dt.Date)) + '''                       ');
            Sql.Add('    AND PY_CD = '       + '''' + Trim(dblcbx_pycd.KeyValue) + '''                              ');
            Sql.Add('    AND JOBTYPE1_CD = ' + '''' + Trim(gJobType) + '''                                       ');
            Sql.Add('    AND SUBSTRING(SSN,7,1) = ''2''                                                             ');
            Sql.Add('   GROUP BY  JOBTYPE_CD, END_CLS  ) A                                                          ');
            Sql.Add('   GROUP BY  JOBTYPE_CD, END_CLS                                                               ');
            Sql.EndUpdate;
            Memo1.text := Sql.text;
            Open;
        finally
            GASPLHS.Hide;
            GASPLHS.Free;
        end;
    end;

    if CDSet_Result.RecordCount < 1 then
    begin
        ShowMessage('월별급여내역에 해당 자료가 없습니다');
        Exit;
    end;
end;

procedure TGB2102S.bbt_Result_MinusClick(Sender: TObject);
begin
   {급여지급일자에 값이 입력되지 않았으면 작동되지 않도록}
    if Length(ed_Pay_Dt.Text) = 0 then
    begin
        MessageDlg('급여지급일자를 입력하십시요', mtWarning, [mbOK], 0);
        ed_Pay_DtEnter(Sender);
        Exit;
    end;

   {직종판단}
    gJobtype := JobType1_3_NCheck(rg_JobType.ItemIndex);
   //#+----------------------------------------------------------------------------+
   //#|      RPC Name        : gba_sel_GBMOSALT2100_MINUS                          |
   //#|      Description     : 월별급여테이블을 조회한다.- GB2100T에서 필요        |
   //#|      Relational Table: GBMOSALT                                            |
   //#+----------------------------------------------------------------------------+
    with CDSet_Minus do
    begin
        try
            Screen.Cursor := crSQLWait;
            Memo1.text := '';
            Sql.Clear;
            Sql.BeginUpdate;
            Sql.Add('     SELECT  /*직종  */        JOBTYPE_CD,  ');
            Sql.Add('             /*개인번호*/      ID,          ');
            Sql.Add('             /*성명  */        NM,          ');
            Sql.Add('             /*책임회계단위*/  COST_UNT_CD, ');
            Sql.Add('             /*직급  */        POSRK_CD,    ');
            Sql.Add('             /*최신호봉*/      NEW_PYSTEP,  ');
            Sql.Add('             /*급여총액*/      PY_T_SUM,    ');
            Sql.Add('             /*채권가압류*/    CREDIT_FS,   ');
            Sql.Add('             /*공제액계*/      D_MONY_SUM,  ');
            Sql.Add('             /*실수령액*/      NETINCOM     ');
            Sql.Add('       FROM GBMOSALT                        ');
            Sql.Add('      WHERE PY_DT =  ' + '''' + Trim(DateToStr2(dtp_Pay_Dt.Date)) + '''  ');
            Sql.Add('        AND PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''  ');
            Sql.Add('        AND HOSPI_CLS = ISNULL(''1'', HOSPI_CLS ) ');
            Sql.Add('        AND JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + '''    ');
            Sql.Add('        AND NETINCOM < 0                    ');
            Sql.EndUpdate;
            memo1.Text := Sql.Text;
            Open;
        finally
            Screen.Cursor := crArrow;
        end;
    end;

    if CDSet_Minus.RecordCount < 1 then
    begin
        ShowMessage('월별급여내역에 해당 자료가 없습니다');
        Exit;
    end;
end;

procedure TGB2102S.DBSL_ResultSumListChanged(Sender: TObject);
begin
    if CDSet_Result.Active then
    begin
      // 합계건수
 {전체}st_Result.Caption := format('%5.0n', [DBSL_Result.SumCollection.items[0].SumValue]);
      {남}st_Result_M.Caption := format('%5.0n', [DBSL_Result.SumCollection.items[1].SumValue]);
      {남}st_Result_W.Caption := format('%5.0n', [DBSL_Result.SumCollection.items[2].SumValue]);
    end;
end;

procedure TGB2102S.DispSEmpList;
var
  i: Integer;
begin
   InitGrid(AdvColumnGrid1);

   with AQuery do
   begin
      Close;
      Sql.Clear;

      Sql.Add(' SELECT ID, NM                ');
      Sql.Add('   FROM GBSALBCT              ');
      Sql.Add('  WHERE JOBTYPE1_CD = ''6''    ');
      Sql.Add('    AND RTRIM(RET_DT) IS NULL ');

      Open;

      if RecordCount < 1 then exit;

      AdvColumnGrid1.RowCount := RecordCount+1;
      First;
      with AdvColumnGrid1 do
      begin
         for i:=0 to RecordCount-1 do
         begin
            Cells[0, i+1] := FieldByName('ID').AsString;
            Cells[1, i+1] := FieldByName('NM').AsString;
            Next;
         end;
      end;
   end;
end;

procedure TGB2102S.InitGrid(aGrid: TAdvColumnGrid);
begin
   aGrid.ClearRows(1, aGrid.RowCount-1);
   aGrid.Row      := 1;
   aGrid.RowCount := 2;
end;

function TGB2102S.GetSalDay(JobType: String): String;
begin
   Result := '';
   if (JobType = '4') then
      if DayOf(NowDate) > 15 then
         JobType := '42'
      else
         JobType := '41';

   with AQuery do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT KOR_NM                 ');
      Sql.Add('   FROM GBCCODET               ');
      Sql.Add('  WHERE LARGRP_CD = ''SD''     ');
      Sql.Add('    AND SMAGRP_CD = :JobType   ');

      Parameters.ParamByName('JobType').Value := JobType;

      Open;

      if RecordCount < 1 then exit;

      Result := FormatFloat('00',StrToIntDef(Trim(FieldByName('KOR_NM').AsString),0));
   end;
end;

procedure TGB2102S.rg_JobType1Click(Sender: TObject);
var
  sSalDay: String;
begin
     if not (rg_JobType.ItemIndex < 2) then begin
        rg_Kita1.ItemIndex := 0;
        rg_Kita2.ItemIndex := 0;
     end;

     rg_Kita1.Enabled := (rg_JobType.ItemIndex < 2);
     rg_Kita2.Enabled := (rg_JobType.ItemIndex < 2);

     {직종이 변경되면 개인별 급여처리에 등록된 개인들도 지워져야함.}
     CDSet2.Active := False;
     bbt_Id_Delete.Enabled := False;
     bbt_Clear.Enabled := False;

     sSalDay := GetSalDay(JobType1_3_NCheck(rg_JobType.ItemIndex));

     if Trim(sSalDay) <> '' then begin
        dtp_Pay_Dt.Date := StrToDate2(Format('%s%s', [FormatDateTime('YYYYMM', dtp_Pay_Dt.Date), sSalDay]));
        dtp_Pay_DtChange(dtp_Pay_Dt);
     end;

     pnlSEmp.Visible := (rg_JobType.ItemIndex = 1);
     if pnlSEmp.Visible then
        DispSEmpList;
end;

procedure TGB2102S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then begin
        if Memo1.Visible = True then
           Memo1.Visible := False
        else
            Memo1.Visible := True;
        if ListBox1.Visible = True then
           ListBox1.Visible := False
        else
            ListBox1.Visible := True;
     end;
end;

procedure TGB2102S.Panel1Click(Sender: TObject);
var
    i, j: Integer;
begin
    gJobtype := JobType1_3_NCheck(rg_JobType.ItemIndex);
    with CDSet_Id do
    begin
        try
            Screen.Cursor := crSqlWait;
            memo1.Text := '';
            Sql.Clear;
            Sql.BeginUpdate;
            Sql.Add('  SELECT    /*개인번호        */       ID,             ');
            Sql.Add('            /*직종코드        */       JOBTYPE_CD,     ');
            Sql.Add('            /*성명            */       NM,             ');
            Sql.Add('            /*주민등록번호    */       SSN,            ');
            Sql.Add('            /*직종구분        */       JOBTYPE1_CD,    ');
            Sql.Add('            /*직급코드        */       POSRK_CD,       ');
            Sql.Add('            /*최신호봉        */       NEW_PYSTEP,     ');
            Sql.Add('            /*책임회계단위코드*/       COST_UNT_CD,    ');
            Sql.Add('            /*입사일자        */       IN_HOSPI_DT     ');
            Sql.Add('  FROM GBSALBCT                                        ');
            Sql.Add('  WHERE JOBTYPE1_CD =' + '''' + Trim(gJobType) + '''  ');
            Sql.Add('    AND ID LIKE ''D%'' ');
            Sql.Add('    AND ID <> OLD_ID  AND OLD_ID IS NOT NULL ');
            Sql.EndUpdate;
            memo1.Text := Sql.Text;
            Open;
        finally
            Screen.Cursor := crArrow;
        end;
    end;
    if CDSet_Id.RecordCount < 1 then
    begin
        ShowMessage('급여기본정보에 해당 직원이 없거나'
            + #13 + '선택하신 직종에 없는 개인번호입니다');
        Exit;
    end
    else
    begin
        if CDSet2.Active then {만약 CDSet2가 열려있다면-즉,CDSet2에 data가 있다면}
        begin
         //ID Check; {Duplication check}
            if CDSet2.Locate('ID', VarArrayOf([CDSet_Id.FieldByName('ID').Value])[0], []) then
            begin
                ShowMessage('같은 값이 존재합니다.');
                Abort;
            end;

            for j := 0 to CDSet_Id.RecordCount - 1 do
            begin
                CDSet2.Append;
                for i := 0 to CDSet_Id.FieldCount - 1 do
                begin
                    CDSet2.Fields[i].Value := CDSet_Id.Fields[i].Value;
                end;
                CDSet2.Post;

                if CDSet_Id.RecordCount > 1 then
                begin
                    if not CDSet_Id.EOF then
                        CDSet_Id.Next;
                end;
            end;
        end
        else {CDSet2에 처음 data가 들어갈때}
        begin
            CDSet2.Clone(CDSet_Id, ltUnspecified);
            CDSet2.Active := True;
        end;
    end;


end;

procedure TGB2102S.CheckBox3Click(Sender: TObject);
begin
//  if CheckBox3.Checked then NumEdit1.Enabled := True
//  else NumEdit1.Enabled := False;
end;

procedure TGB2102S.CheckBox2Click(Sender: TObject);
begin
{
    if CheckBox2.Checked then
    begin
       NumEdit2.Enabled := true;
       NumEdit3.Enabled := true;
       NumEdit4.Enabled := true;
    end
    else
    begin
       NumEdit2.Enabled := false;
       NumEdit3.Enabled := false;
       NumEdit4.Enabled := false;
    end;
}
end;

procedure TGB2102S.bbt_End_ClsClick(Sender: TObject);
var
    rc: longint;
    oerrmsg: string;
    ipay_dt, ipay_cd, iid_wk: string;
begin
   {급여지급일자에 값이 입력되지 않았으면 급여가 계산되지 않도록}
   if Length(ed_Pay_Dt.Text) = 0 then
   begin
       MessageDlg('급여지급일자를 입력하십시요', mtWarning, [mbOK], 0);
       ed_Pay_DtEnter(Sender);
       Exit;
   end;

   ipay_dt := DateToStr2(dtp_Pay_Dt.Date);
   ipay_cd := dblcbx_Pycd.KeyValue;
   iid_wk  := s_UserId; //작업자 개인번호 등록 요!!!!!

   if MessageDlg('급여일자 ' + ed_Pay_Dt.Text + ' 의 ' + #13 +
       '급여마감작업을 실시하시겠습니까?',
       mtConfirmation, [mbYes, mbNo], 0) = mrYes then
   begin
      try
         GASPLHS := TGASPLHS.create(Application);
         GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
         GASPLHS.Show;
         GASPLHS.Refresh;
       // call rpc
         begin_work(AQuery);

       // GBMOSALT(월별급여)
         rc := gbe_p_2100_proc(oerrmsg, //var oerrmsg: String;
                                 ipay_dt,
                                 ipay_cd,
                                 iid_wk);

       // 서버를 점검한다.
         if rc <> 0 then {g_error를 return받는다.}
         begin
            rollback_work(AQuery);
            showmessage('마감작업시 에러발생 전산실로 문의!.');
         end
         else
             ShowMessage('마감작업을 완료하였습니다.');
       { 작업 후 월별급여인원을 확인하기 위해 }
      finally
         GASPLHS.Hide;
         GASPLHS.Free;
      end;
      commit_work(AQuery);
   end;
   bbt_ResultClick(Sender);
end;

procedure TGB2102S.bbt_Y_ResultClick(Sender: TObject);
begin
   //#+----------------------------------------------------------------------------+
   //#|      RPC Name        :                            |
   //#|      Description     : 월별급여테이블을 조회한다.- GB2100T에서 필요        |
   //#|      Relational Table: GBMOSALT                                            |
   //#+----------------------------------------------------------------------------+
   with CDSetY_Result do
   begin
      try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          memo1.Text := '';
          Sql.Clear;
          Sql.BeginUpdate;
          Sql.Add('  SELECT /*급여지급일  */    PY_DT          PY_DT,        ');
          Sql.Add('         /*대분직종    */    JOBTYPE1_CD    JOBTYPE1_CD,  ');
          Sql.Add('         /*마감여부     */   END_CLS        END_CLS,      ');
          Sql.Add('         /*남자 인원수*/     SUM(MAN)       MAN,          ');
          Sql.Add('         /*여자 인원수*/     SUM(WOMAN)     WOMAN,        ');
          Sql.Add('         /*인원수     */     SUM(ACOUNT)    ACOUNT  FROM (  ');
          Sql.Add('  SELECT /*급여지급일  */    PY_DT                                  PY_DT,  ');
          Sql.Add('         /*대분직종    */    JOBTYPE1_CD                      JOBTYPE1_CD,  ');
          Sql.Add('         /*마감여부     */   END_CLS                              END_CLS,  ');
          Sql.Add('         /*남자 인원수*/     SUM( CASE SUBSTRING(SSN,7,1) WHEN ''1'' THEN 1 ELSE 0 END )   MAN,');
          Sql.Add('         /*여자 인원수*/     0 WOMAN,');
          Sql.Add('         /*인원수     */     COUNT(*)                             ACOUNT   ');
          Sql.Add('   FROM GBMOSALT                           ');
          Sql.Add('   WHERE PY_DT LIKE ISNULL(' + '''' + Trim(IntToStr(sped_Year.IntValue)) + '%'',PY_DT)     ');
          Sql.Add('     AND PY_CD = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''', PY_CD ) ');
          Sql.Add('    AND JOBTYPE1_CD = ' + '''' + Trim(gJobType) + '''  ');
          Sql.Add('    AND SUBSTRING(SSN,7,1) = ''1''  ');
          Sql.Add('   GROUP BY PY_DT, JOBTYPE1_CD, END_CLS    ');
          Sql.Add('  UNION ALL ');
          Sql.Add('  SELECT /*급여지급일  */    PY_DT                                  PY_DT,  ');
          Sql.Add('         /*대분직종    */    JOBTYPE1_CD                      JOBTYPE1_CD,  ');
          Sql.Add('         /*마감여부     */   END_CLS                              END_CLS,  ');
          Sql.Add('         /*남자 인원수*/     0   MAN,');
          Sql.Add('         /*여자 인원수*/     SUM( CASE SUBSTRING(SSN,7,1) WHEN ''2'' THEN 1 ELSE 0 END ) WOMAN,');
          Sql.Add('         /*인원수     */     COUNT(*)                             ACOUNT   ');
          Sql.Add('   FROM GBMOSALT                           ');
          Sql.Add('   WHERE PY_DT LIKE ISNULL(' + '''' + Trim(IntToStr(sped_Year.IntValue)) + '%'',PY_DT)     ');
          Sql.Add('     AND PY_CD = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''', PY_CD ) ');
          Sql.Add('    AND JOBTYPE1_CD = ' + '''' + Trim(gJobType) + '''  ');
          Sql.Add('    AND SUBSTRING(SSN,7,1) = ''2''  ');
          Sql.Add('   GROUP BY PY_DT, JOBTYPE1_CD, END_CLS  ) A  ');
          Sql.Add('   GROUP BY PY_DT, JOBTYPE1_CD, END_CLS    ');
          Sql.EndUpdate;
          Memo1.Text := Sql.Text;
          Open;
      finally
          GASPLHS.Hide;
          GASPLHS.Free;
      end;
   end;

   if CDSetY_Result.RecordCount < 1 then
   begin
      ShowMessage('월별급여내역에 해당 자료가 없습니다');
      Exit;
   end;
end;

procedure TGB2102S.DBSL_Y_ResultSumListChanged(Sender: TObject);
begin
    if CDSetY_Result.Active then
    begin
      // 합계건수
 {전체}st_Y_Result.Caption := format('%7.0n', [DBSL_Y_Result.SumCollection.items[0].SumValue]);
      {남}st_Y_Result_M.Caption := format('%7.0n', [DBSL_Y_Result.SumCollection.items[1].SumValue]);
      {녀}st_Y_Result_W.Caption := format('%7.0n', [DBSL_Y_Result.SumCollection.items[2].SumValue]);
    end;
end;

procedure TGB2102S.dtp_Pay_DtChange(Sender: TObject);
begin
    dtp_Pay_Dt.Visible := False; {datetimepicker를 빠져나오면 visible을 false로}
    ed_Pay_Dt.Text := DateToStr(dtp_Pay_Dt.Date);
end;

procedure TGB2102S.AdvColumnGrid1CanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
   CanEdit := (ACol = 2);
end;

end.
