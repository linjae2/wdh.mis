unit GB6119TN;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, IdComponent, IdTCPConnection, IdTCPClient, IdMessageClient,
  IdSMTP, IdBaseComponent, IdMessage, Menus, DB, ADODB, ImgList, StdCtrls,
  NumEdit, Gauges, ComCtrls, Grids, BaseGrid, AdvGrid, AdvCGrid, ExtCtrls,
  Buttons, AdvObj;

type
  TGB6119SN = class(TForm)
    StatusBar1: TStatusBar;
    Panel5: TPanel;
    Image1: TImage;
    Label10: TLabel;
    bbt_Closes: TBitBtn;
    bbt_Select: TBitBtn;
    bbt_Prints: TBitBtn;
    rgb_prtype: TRadioGroup;
    BitBtn1: TBitBtn;
    bbt_Saveto: TBitBtn;
    dtp_payday: TDateTimePicker;
    bbt_Update: TBitBtn;
    bbt_Save: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    Panel36: TPanel;
    Panel1: TPanel;
    Panel37: TPanel;
    Panel38: TPanel;
    advcEmpList: TAdvColumnGrid;
    Memo1: TMemo;
    rec_YearPay: TMemo;
    Memo2: TMemo;
    sg_Grid1: TAdvStringGrid;
    Panel2: TPanel;
    Panel3: TPanel;
    Image2: TImage;
    Label1: TLabel;
    Label5: TLabel;
    pn_inpdat: TPanel;
    pn_outdat: TPanel;
    pn_jobcnt: TPanel;
    pn_sempno: TPanel;
    pn_krname: TPanel;
    Panel25: TPanel;
    Jobtype_cd: TPanel;
    POSRK_CD: TPanel;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    Gauge1: TGauge;
    Panel30: TPanel;
    Panel33: TPanel;
    Panel35: TPanel;
    advcBonus: TAdvColumnGrid;
    Panel31: TPanel;
    Panel32: TPanel;
    Panel34: TPanel;
    advcSalList: TAdvColumnGrid;
    TabSheet2: TTabSheet;
    Panel4: TPanel;
    Panel6: TPanel;
    Panel7: TPanel;
    Panel8: TPanel;
    Panel9: TPanel;
    Panel10: TPanel;
    ne_13: TNumEdit;
    ne_14: TNumEdit;
    ne_15: TNumEdit;
    ne_16: TNumEdit;
    Panel11: TPanel;
    Panel12: TPanel;
    ne_17: TNumEdit;
    Panel13: TPanel;
    ne_20: TNumEdit;
    Panel14: TPanel;
    Panel15: TPanel;
    Panel16: TPanel;
    Panel17: TPanel;
    ne_21: TNumEdit;
    ne_22: TNumEdit;
    ne_23: TNumEdit;
    ne_24: TNumEdit;
    Panel18: TPanel;
    Panel19: TPanel;
    Panel20: TPanel;
    Panel21: TPanel;
    ne_25: TNumEdit;
    ne_26: TNumEdit;
    ne_27: TNumEdit;
    ne_28: TNumEdit;
    Panel22: TPanel;
    Panel23: TPanel;
    Panel24: TPanel;
    ne_29: TNumEdit;
    ne_30: TNumEdit;
    ne_31: TNumEdit;
    Panel26: TPanel;
    pn_resnos: TPanel;
    Panel27: TPanel;
    pn_payday: TPanel;
    pn_frdate: TPanel;
    pn_todate: TPanel;
    pn_inpdat1: TPanel;
    pn_outdat1: TPanel;
    Panel28: TPanel;
    pn_addres: TPanel;
    Panel29: TPanel;
    Label6: TLabel;
    CheckBox1: TCheckBox;
    pl_Wait2: TPanel;
    Animate1: TAnimate;
    ImageList1: TImageList;
    ADOQuery1: TADOQuery;
    CDSet1: TADOQuery;
    ADOQuery2: TADOQuery;
    CDSet2: TADOQuery;
    OpenDialog1: TOpenDialog;
    CDSet11: TADOQuery;
    BQuery: TADOQuery;
    Label7: TLabel;
    Memo4: TMemo;
    Label9: TLabel;
    Label8: TLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure dtp_paydayClick(Sender: TObject);
    procedure bbt_SavetoClick(Sender: TObject);
    procedure bbt_UpdateClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure bbt_SelectClick(Sender: TObject);
    procedure bbt_PrintsClick(Sender: TObject);
    procedure bbt_ClosesClick(Sender: TObject);
    procedure bbt_SaveClick(Sender: TObject);
    procedure advcEmpListClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure PageControl1Change(Sender: TObject);
    procedure advcSalListCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure advcSalListCheckBoxClick(Sender: TObject; ACol,
      ARow: Integer; State: Boolean);
    procedure advcSalListGetEditorType(Sender: TObject; ACol,
      ARow: Integer; var AEditor: TEditorType);
    procedure advcEmpListGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure StatusBar1DrawPanel(StatusBar: TStatusBar;
              Panel: TStatusPanel; const Rect: TRect);

  private
    { Private declarations }
    iResult,iRowNum : Integer;
    WOK_YEAR2 : Integer;    ///단수근속연
    WOK_MON2  : Integer;   // 단수근속월
    WOK_YEAR1 : Integer;   //누진근속연
    WOK_MON1  : Integer;   //누진근속월
    WOK_YEAR  : Integer;   //퇴직수당근속연
    WOK_MON   : Integer;   //퇴직수당근속월
    WOK_MON_S, WOK_YEAR_S: Integer;   //퇴직수당근속월
    s_HALF_DATE : String;
    Select_Row  :  Integer;

    procedure InitControl;
    procedure AdvStringGrid2_Select_Pro;
    procedure AdvStringGrid3_Clear_Pro;
    procedure AdvStringGrid3_Select_Pro;
    procedure Ret_Person_Selected(YYYY,MM : String);
    procedure Ret_Person_GBMOSALT_Data(ID,RET_DT : String);
    Function  CDSet1_Open_Procedure(ID,RET_DT,ADJMT_DT,PY_DT : String) : Integer;
    Procedure Open_GBMOSALT(ID,PY_DT,ADJMT_DT,RET_DT : String);
    Procedure Open_BNS_GBMOSALT(ID,PY_DT,ADJMT_DT,RET_DT : String);
    Function  Open_Data_F_GBRETMIT(ID,RET_DT,ADJMT_DT : String) : Integer;
    procedure CDDataSet_GB6112R_CDSet1_Open_Procedure(ID,RET_DT,ADJMT_DT : String);
    Function  F_GunTea_One_Year(ID,RET_DT,ADJMT_DT : String) : Integer;
    Function  F_Return_Bo(ID : String) : Integer;
    procedure CDDataSet_GB6220RN_CDSet1_Open_Procedure(ID,ADJMT : String);
    procedure CDDataSet_GB6220RN_Procedure(ID,ADJMT : String);

    procedure Procedure_Auto_GBMOSALT_Create(ID,PY_DT,ADJMT_DT,RET_DT : String);

    function  getBeForeMonth(bfMonth, sDate: string): string;
    procedure Grid_Title_Setting;
    Procedure fn_get_in_ret(JOBTYPE_CD,IN_HOSPI_DT,MID_RET_DT,MID_RET_DT2,ADJMT_DT : String);
    procedure CDSet_Open_procedure;
    procedure AdvStringGrid1_Clear_Pro;


    procedure InitGrid(aGrid: TAdvColumnGrid; DefaultCnt: Integer=2);

    procedure InitCombo_Yr(aCombo: TComboBox; Year: Integer);

    procedure GetBizInfo(var sBizNo, sBizNM, sPresi, sAddr, sPhone, sTaxID, sPSSN: String);

    procedure AttachmentFileCreate(Const FileName: String; p: PChar; query:TADOQuery);

    Procedure Delete_GBRETIRT_CH(ID,RET_DT,ADJMT_DT : String);
    Function  Delete_GBRETDTT_CH(ID,RET_DT,ADJMT_DT : String) : Integer;
    procedure Open_Procedure(ID : String);
    Function  CDSet11_Open_Procedure(ID,RET_DT,ADJMT_DT : String) : Integer;


  public
    { Public declarations }
    sField: string;
  end;

var
  GB6119SN: TGB6119SN;

implementation

uses GBDMT, mUtils, comfunc, gbr_p_ja_03 , GB6112B, GB6220B, DateUtils,
     GASPLHT,DebugPrint, uLoggerConst, uLogger,  Math, uDM, GB6220BN;

{$R *.dfm}

procedure TGB6119SN.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     GB6119SN := nil;
     Action   := caFree;
end;

procedure TGB6119SN.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F12 then
  begin
    if Memo1.Visible = False then Memo1.Visible := True else Memo1.Visible := False;
  end;
end;

function TGB6119SN.getBeForeMonth(bfMonth, sDate: string): string;
var
    wADOQuery: TADOQuery;
    iResult, Calc_Month: string;
begin
    iResult := '';
    Calc_Month := '';
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT CONVERT (VARCHAR(6),DATEADD(MM,' + bfMonth + ',CONVERT(DATETIME, ' + '''' + Trim(sDate) +
            ''')), 112)');
        Open;
        iResult := Fields[0].AsString;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;

procedure TGB6119SN.CDDataSet_GB6112R_CDSet1_Open_Procedure(ID,RET_DT,ADJMT_DT : String);
begin
  with ADOQuery2 do
  begin
    Sql.Clear;
    Sql.Add( ' SELECT * FROM GBRETIRT_CH ');
    Sql.Add('  WHERE ID = ' + '''' + Trim(ID) + ''' ');
  //  Sql.Add('    AND  MID_RET_DT = ' + '''' + Trim(RET_DT) + ''' ');
    Sql.Add('    AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
    Open;
  end;
end;

procedure TGB6119SN.FormShow(Sender: TObject);
var II : LongInt;
last_day :string;
begin
  if GBDMS.CDSet_Sysdate.Active = False then GBDMS.CDSet_Sysdate.Active := True;

  //2013.10.23 1.조회하는 시점의 월의 다음달 예를들면 2011.11.29 조회하면 2011.11에 다음달인  01을 더하고 첫날 01을 더해  2011.12.01
     last_day := getBeForeMonth('+1',GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'] +GBDMS.CDSet_Sysdate.FieldValues['SYS_M']+GBDMS.CDSet_Sysdate.FieldValues['SYS_D'])+'01';
   //2.1번에서 바꾼 날짜에서 하루를 빼면 조회하는 달의 마지막 날이된다.
     dtp_payday.Date := StrToDate2(last_day)-1;


   Ret_Person_Selected(GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'],GBDMS.CDSet_Sysdate.FieldValues['SYS_M']);
   if Trim(advcEmpList.Cells[2,1]) <> '' then
   Ret_Person_GBMOSALT_Data(advcEmpList.Cells[2,1], advcEmpList.Cells[1,1]);
   PageControl1.ActivePageIndex := 0;
   bbt_select.OnClick(bbt_select);
   if GBDMS.CDSet_Sysdate.Active = True then GBDMS.CDSet_Sysdate.Active := False;
  
end;

procedure TGB6119SN.dtp_paydayClick(Sender: TObject);
begin
 bbt_select.OnClick(bbt_select);
end;

procedure TGB6119SN.bbt_SavetoClick(Sender: TObject);
var
s_Date :string;
begin
   s_Date := DateToStr2(dtp_payday.DateTime);

    If  s_Date < '20200101' Then
     Begin
     showmessage('2020년 이전 자료는 이전 프로그램을 이용하세요.');
     Screen.Cursor := crDefault;
     exit;
     End;


   Panel38.caption     :=' ▶ 퇴직충당금 산정 대상자';

   pl_Wait2.Caption :='퇴직충당금 대상 산정 중 입니다.';
   pl_Wait2.Visible := True;
   Application.ProcessMessages;
   sysDelay(1);  // sysDelay있어야 pl_Wait2가 보인다.

   Grid_Title_Setting;
   CDSet_Open_procedure;
   bbt_SaveClick(sender);
   bbt_SelectClick(sender);

  pl_Wait2.Visible := False;
  Screen.Cursor := crDefault;

end;

procedure TGB6119SN.bbt_UpdateClick(Sender: TObject);
var
  II, JJ : LongInt;
  Last_Month,next_Month,PY_Month,s_date : String;
  tmpBNS:    Integer;
  tmpNorest: Integer;
  ss_Date :string;
begin
   ss_Date := DateToStr2(dtp_payday.DateTime);

     If  ss_Date < '20200101' Then
     Begin
     showmessage('2020년 이전 자료는 이전 프로그램을 이용하세요.');
     Screen.Cursor := crDefault;
     exit;
     End;


   Panel38.caption     :=' ▶ 퇴직충당금 산정 대상자';

  if MessageBox(0, '퇴직충당금 산정 작업을 하시겠습니까?',
                   '퇴직충당금산정', MB_YESNO + MB_ICONQUESTION + MB_TASKMODAL)= IDNO Then begin
    StatusBar1.Panels.Items[1].Text := '▶ 퇴직충당금 산정 작업이 취소 되었습니다 ...';
    Screen.Cursor := crDefault; Exit;
  end;

  Last_Month := '000000'; next_Month := '';
     Screen.Cursor := crHourGlass;
     StatusBar1.Panels.Items[1].Text := '';
     Statusbar1.Update;

     // 퇴직충당금 상세 내역 내역 삭제 //
     iResult := Delete_GBRETDTT_CH(Trim(pn_sempno.Caption),
                                   DeleteBar(Trim(pn_outdat.Caption)),
                                   DeleteBar(Trim(Panel25.Caption)));
     if iResult < 0 then begin
        StatusBar1.Panels.Items[1].Text := '▶ 퇴직충당금 삭제 작업중에 에러입니다...';
        Screen.Cursor := crDefault;
        Exit;
     end;


     CDSet1_Open_Procedure(Trim(pn_sempno.Caption),
                           DeleteBar(Trim(pn_outdat.Caption)),
                           DeleteBar(Trim(Panel25.Caption)),
                           '');
     tmpBNS    := 0;
     tmpNorest := 0;
     for II := 1 to advcSalList.RowCount - 1 do
     begin
        if advcSalList.Cells[7,II] = 'Y' then
        begin
            // 퇴직금 상세 내역 추가..
            Try
              Open_GBMOSALT(Trim(pn_sempno.Caption),DeleteBar(Trim(advcSalList.Cells[2,II])),Panel25.Caption,DeleteBar(Trim(pn_outdat.Caption)));

               PY_Month :=Copy(Trim(advcSalList.Cells[2,II]),1,4) + Copy(Trim(advcSalList.Cells[2,II]),6,2);

                with DM.SEL do
                begin
                Close;
                SQL.Clear();
                SQL.Add(' IF NOT EXISTS (                                                             ');
                SQL.Add(' SELECT ID                                                                   ');
                SQL.Add(' FROM   GBRETDTT_CH                                                          ');
                SQL.Add('  WHERE ID = '       + '''' + Trim(pn_sempno.Caption) + '''                  ');
                SQL.Add('    AND RET_DT = '   + '''' + Trim(DeleteBar(Trim(pn_outdat.Caption))) + ''' ');
                SQL.Add('    AND ADJMT_DT = ' + '''' + Trim(DeleteBar(Trim(Panel25.Caption))) + '''   ');
                SQL.Add('    AND PY_YM = '    + '''' + Trim(PY_Month) + '''                )          ');
                SQL.Add(' BEGIN                                                                       ');
                SQL.Add(' INSERT INTO GBRETDTT_CH ( ');
                SQL.Add('       ID                 ');
                SQL.Add('  ,    RET_DT             ');
                SQL.Add('  ,    ADJMT_DT           ');
                SQL.Add('  ,    PY_YM              ');
                SQL.Add('  ,    BASIC_PY           ');
                SQL.Add('  ,    DUTY_ALW           ');
                SQL.Add('  ,    OTH5_ALW           ');
                SQL.Add('  ,    HOLI_ALW           ');
                SQL.Add('  ,    OT_ALW             ');
                SQL.Add('  ,    FAMLY_ALW          ');
                SQL.Add('  ,    BNS                ');
                SQL.Add('  ,    SPC_BNS            ');
                SQL.Add('  ,    NPEN_DCSN          ');
                SQL.Add('  ,    TVAC_BON           ');
                SQL.Add('  ,    INCENTIVE          ');
                SQL.Add('  ,    MNTR_ALW           ');   // 2021.12.29 출납수당 추가...김은성샘 요청...
                //SQL.Add('  ,    SELF_DEVELOP       ');   // 2023.11. 자기개발비 추가...김수민쌤 요청...
                SQL.Add('  ,    EDIT_DT            ');
                SQL.Add('  ,    EDIT_ID            ');
                SQL.Add('  )                       ');
                Sql.Add(' VALUES                                                   ');
                Sql.Add('  (                                                       ');
                SQL.Add('     ''' + Trim(pn_sempno.Caption) + '''                  ');
                SQL.Add('  ,  ''' + Trim(DeleteBar(Trim(pn_outdat.Caption))) + ''' ');
                SQL.Add('  ,  ''' + Trim(DeleteBar(Trim(Panel25.Caption))) + '''   ');
                SQL.Add('  ,  ''' + Trim(PY_Month) + '''                           ');
                SQL.Add('  , :mo_BASIC_PY            ');
                SQL.Add('  , :mo_DUTY_ALW            ');
                SQL.Add('  , :mo_OTH5_ALW            ');
                SQL.Add('  , :mo_HOLI_ALW            ');
                SQL.Add('  , :mo_OT_ALW              ');
                SQL.Add('  , :mo_FAMLY_ALW           ');
                SQL.Add('  , :mo_BNS                 ');
                SQL.Add('  , :mo_SPC_BNS             ');
                SQL.Add('  , :mo_NPEN_DCSN           ');
                SQL.Add('  , :mo_TVAC_BON            ');
                SQL.Add('  , :mo_INCENTIVE           ');
                SQL.Add('  , :mo_MNTR_ALW            ');   // 2021.12.29 출납수당 추가..김은성샘 요청...
                //SQL.Add('  , :mo_SELF_DEVELOP        ');   // 2023.11. 자기개발비 추가...김수민쌤 요청...
                SQL.Add('  ,  ''' + s_date   + '''   ');
                SQL.Add('  ,  ''' + s_UserId + '''   ');
                SQL.Add('  )                         ');
                SQL.Add(' END                        ');
                SQL.Add(' ELSE BEGIN                                              ');
                SQL.Add(' UPDATE  GBRETDTT_CH                                     ');
                SQL.Add(' SET   BASIC_PY   = BASIC_PY  + :mo_BASIC_PY             ');  
                SQL.Add('  ,    DUTY_ALW   = DUTY_ALW  + :mo_DUTY_ALW             ');  
                SQL.Add('  ,    OTH5_ALW   = OTH5_ALW  + :mo_OTH5_ALW             ');  
                SQL.Add('  ,    HOLI_ALW   = HOLI_ALW  + :mo_HOLI_ALW             ');  
                SQL.Add('  ,    OT_ALW     = OT_ALW    + :mo_OT_ALW               ');  
                SQL.Add('  ,    FAMLY_ALW  = FAMLY_ALW + :mo_FAMLY_ALW            ');  
                SQL.Add('  ,    BNS        = BNS       + :mo_BNS                  ');  
                SQL.Add('  ,    SPC_BNS    = SPC_BNS   + :mo_SPC_BNS              ');  
                SQL.Add('  ,    NPEN_DCSN  = NPEN_DCSN + :mo_NPEN_DCSN            ');
                SQL.Add('  ,    TVAC_BON   = TVAC_BON  + :mo_TVAC_BON             ');  
                SQL.Add('  ,    INCENTIVE  = INCENTIVE + :mo_INCENTIVE            ');
                SQL.Add('  ,    MNTR_ALW   = MNTR_ALW  + :mo_MNTR_ALW             ');     // 2021.12.29 출납수당 추가...김은성샘 요청...
                //SQL.Add('  ,    SELF_DEVELOP = SELF_DEVELOP + :mo_SELF_DEVELOP    ');   // 2023.11. 자기개발비 추가...김수민쌤 요청...
                SQL.Add('  WHERE ID = '       + '''' + Trim(pn_sempno.Caption) + '''                  ');
                SQL.Add('    AND RET_DT = '   + '''' + Trim(DeleteBar(Trim(pn_outdat.Caption))) + ''' ');
                SQL.Add('    AND ADJMT_DT = ' + '''' + Trim(DeleteBar(Trim(Panel25.Caption))) + '''   ');
                SQL.Add('    AND PY_YM = '    + '''' + Trim(PY_Month) + '''                           ');
                SQL.Add('End                                                 ');
                ParamByName('mo_BASIC_PY'  ).Value :=  ADOQuery1.FieldByName('N_PYMT_BON').AsInteger +  ADOQuery1.FieldByName('N_LTERM_ALW').AsInteger  ;
                ParamByName('mo_DUTY_ALW'  ).Value :=  ADOQuery1.FieldByName('N_DUTY_ALW').AsInteger  ;
                ParamByName('mo_OTH5_ALW'  ).Value :=  ADOQuery1.FieldByName('N_OTH5_ALW').AsInteger  ;
                ParamByName('mo_HOLI_ALW'  ).Value :=  ADOQuery1.FieldByName('N_HOLI_ALW').AsInteger  ;
                ParamByName('mo_OT_ALW'    ).Value :=  ADOQuery1.FieldByName('N_OT_ALW').AsInteger    ;
                ParamByName('mo_FAMLY_ALW' ).Value :=  ADOQuery1.FieldByName('N_FAMLY_ALW').AsInteger ;
                ParamByName('mo_BNS'       ).Value :=  ADOQuery1.FieldByName('N_BNS').AsInteger       ;
                ParamByName('mo_SPC_BNS'   ).Value :=  ADOQuery1.FieldByName('N_SPC_BNS').AsInteger   ;
                ParamByName('mo_NPEN_DCSN' ).Value :=  ADOQuery1.FieldByName('N_NPEN_DCSN').AsInteger ;
                ParamByName('mo_TVAC_BON'  ).Value :=  ADOQuery1.FieldByName('N_TVAC_BON').AsInteger  ;
                ParamByName('mo_INCENTIVE' ).Value :=  ADOQuery1.FieldByName('N_INCENTIVE').AsInteger ;
                ParamByName('mo_MNTR_ALW'  ).Value :=  ADOQuery1.FieldByName('N_MNTR_ALW').AsInteger  ;  // 2021.12.29 출납수당 추가...김은성샘 요청...
                //ParamByName('mo_SELF_DEVELOP' ).Value :=  ADOQuery1.FieldByName('N_SELF_DEVELOP').AsInteger ; // 2023.11. 자기개발비 추가...김수민쌤 요청...
                s_date         :=   DateToStr2(NOW);
                ExecSQL;
                end;
            Except
                on E: Exception  do
                begin
                end;
            end;

        end;
     end;

     gbr_calc03_proc(Trim(DeleteBar(Trim(Panel25.Caption))),  {일자}
                     s_UserId,
                     Trim(pn_sempno.Caption),
                     Memo1); {처리할 개인번호 배열}
     Screen.Cursor := crDefault;
     StatusBar1.Panels.Items[1].Text := '▶ 퇴직충당금작업이 완료 되었습니다...';
     StatusBar1.Update;
     PageControl1.ActivePageIndex := 1;
     PageControl1Change(PageControl1);
end;

function RtnStrToDate(aStr: String): String;
begin
   Result := '';
   if Trim(aStr) = '' then exit;

   if Length(aStr) <= 4 then
   begin
      Result := aStr;
      exit;
   end;

   if Length(aStr) > 4 then
      Result := Copy(aStr,1,4) + '-' + Copy(aStr,5,2);
   if Length(aStr) > 6 then
      Result := Result + '-' + Copy(aStr, 7,2);
end;

procedure TGB6119SN.BitBtn2Click(Sender: TObject);
var
  nRow,nCol : Integer;
  II, JJ : LongInt;
  Last_Month,next_Month,PY_Month,s_date : String;
  tmpBNS:    Integer;
  tmpNorest: Integer;
  ss_Date :string;
begin
   ss_Date := DateToStr2(dtp_payday.DateTime);

     If  ss_Date < '20200101' Then
     Begin
     showmessage('2020년 이전 자료는 이전 프로그램을 이용하세요.');
     Screen.Cursor := crDefault;
     exit;
     End;


   Panel38.caption     :=' ▶ 퇴직충당금 산정 대상자';

   Gauge1.MinValue := 0;
   Gauge1.MaxValue := advcEmpList.RowCount - 1;

   pl_Wait2.Caption :='일괄정산 중 입니다.' ;
   pl_Wait2.Visible := True;
   Application.ProcessMessages;
   sysDelay(1);  // sysDelay있어야 pl_Wait2가 보인다.



   for nRow := 1 to  advcEmpList.RowCount - 1 do
   begin
      with advcEmpList do
      begin
         if Trim(advcEmpList.Cells[1,nRow]) <> '' then
         begin
            Try
            pn_sempno.Caption  := advcEmpList.Cells[2,nRow];
            pn_krname.Caption  := advcEmpList.Cells[3,nRow];
            pn_outdat.Caption  := advcEmpList.Cells[1,nRow]; // 퇴직충당금정산일자
            pn_inpdat.Caption  := RtnStrToDate(Trim(advcEmpList.Cells[4,nRow])); // 입사일    20050501
            pn_jobcnt.Caption  := advcEmpList.Cells[5,nRow]; // 근무개월수??
            Panel25.Caption    := RtnStrToDate(Trim(advcEmpList.Cells[6,nRow])); // 정산년도  20090430
            Jobtype_cd.Caption := advcEmpList.Cells[7,nRow];
            POSRK_CD.Caption   := advcEmpList.Cells[8,nRow];

            Ret_Person_GBMOSALT_Data(pn_sempno.Caption, pn_outdat.Caption);


              Last_Month := '000000'; next_Month := '';
              StatusBar1.Panels.Items[1].Text := '';
              Statusbar1.Update;

              // 퇴직충당금 상세 내역 내역 삭제 //
              iResult := Delete_GBRETDTT_CH(Trim(pn_sempno.Caption),
                                            DeleteBar(Trim(pn_outdat.Caption)),
                                            DeleteBar(Trim(Panel25.Caption)));
              if iResult < 0 then begin
                 StatusBar1.Panels.Items[1].Text := '▶ 퇴직충당금 삭제 작업중에 에러입니다...';
                 Screen.Cursor := crDefault;
                 Exit;
              end;


         CDSet1_Open_Procedure(Trim(pn_sempno.Caption),
                               DeleteBar(Trim(pn_outdat.Caption)),
                               DeleteBar(Trim(Panel25.Caption)),
                               '');
         tmpBNS    := 0;
         tmpNorest := 0;
         for II := 1 to advcSalList.RowCount - 1 do
         begin
            if advcSalList.Cells[7,II] = 'Y' then
            begin
                Try
                  Open_GBMOSALT(Trim(pn_sempno.Caption),DeleteBar(Trim(advcSalList.Cells[2,II])),Panel25.Caption,DeleteBar(Trim(pn_outdat.Caption)));

               PY_Month :=Copy(Trim(advcSalList.Cells[2,II]),1,4) + Copy(Trim(advcSalList.Cells[2,II]),6,2);

                with DM.SEL do
                begin
                Close;
                SQL.Clear();
                SQL.Add(' IF NOT EXISTS (                                                             ');
                SQL.Add(' SELECT ID                                                                   ');
                SQL.Add(' FROM   GBRETDTT_CH                                                          ');
                SQL.Add('  WHERE ID = '       + '''' + Trim(pn_sempno.Caption) + '''                  ');
                SQL.Add('    AND RET_DT = '   + '''' + Trim(DeleteBar(Trim(pn_outdat.Caption))) + ''' ');
                SQL.Add('    AND ADJMT_DT = ' + '''' + Trim(DeleteBar(Trim(Panel25.Caption))) + '''   ');
                SQL.Add('    AND PY_YM = '    + '''' + Trim(PY_Month) + '''                )          ');
                SQL.Add(' BEGIN                                                                       ');
                SQL.Add(' INSERT INTO GBRETDTT_CH  (  ');
                SQL.Add('       ID                 ');
                SQL.Add('  ,    RET_DT             ');
                SQL.Add('  ,    ADJMT_DT           ');
                SQL.Add('  ,    PY_YM              ');
                SQL.Add('  ,    BASIC_PY           ');
                SQL.Add('  ,    DUTY_ALW           ');
                SQL.Add('  ,    OTH5_ALW           ');
                SQL.Add('  ,    HOLI_ALW           ');
                SQL.Add('  ,    OT_ALW             ');
                SQL.Add('  ,    FAMLY_ALW          ');
                SQL.Add('  ,    BNS                ');
                SQL.Add('  ,    SPC_BNS            ');
                SQL.Add('  ,    NPEN_DCSN          ');
                SQL.Add('  ,    TVAC_BON           ');
                SQL.Add('  ,    INCENTIVE          ');
                SQL.Add('  ,    MNTR_ALW           ');   // 2021.12.29 출납수당 추가...김은성샘 요청...
                //SQL.Add('  ,    SELF_DEVELOP       ');   // 2023.11. 자기개발비 추가...김수민쌤 요청...
                SQL.Add('  ,    EDIT_DT            ');
                SQL.Add('  ,    EDIT_ID            ');
                SQL.Add('  )                       ');
                Sql.Add(' VALUES                                                   ');
                Sql.Add('  (                                                       ');
                SQL.Add('     ''' + Trim(pn_sempno.Caption) + '''                  ');
                SQL.Add('  ,  ''' + Trim(DeleteBar(Trim(pn_outdat.Caption))) + ''' ');
                SQL.Add('  ,  ''' + Trim(DeleteBar(Trim(Panel25.Caption))) + '''   ');
                SQL.Add('  ,  ''' + Trim(PY_Month) + '''                           ');
                SQL.Add('  , :mo_BASIC_PY            ');
                SQL.Add('  , :mo_DUTY_ALW            ');
                SQL.Add('  , :mo_OTH5_ALW            ');
                SQL.Add('  , :mo_HOLI_ALW            ');
                SQL.Add('  , :mo_OT_ALW              ');
                SQL.Add('  , :mo_FAMLY_ALW           ');
                SQL.Add('  , :mo_BNS                 ');
                SQL.Add('  , :mo_SPC_BNS             ');
                SQL.Add('  , :mo_NPEN_DCSN           ');
                SQL.Add('  , :mo_TVAC_BON            ');
                SQL.Add('  , :mo_INCENTIVE           ');
                SQL.Add('  , :mo_MNTR_ALW            ');   // 2021.12.29 출납수당 추가..김은성샘 요청...
                //SQL.Add('  , :mo_SELF_DEVELOP        ');   // 2023.11. 자기개발비 추가...김수민쌤 요청...
                SQL.Add('  ,  ''' + s_date   + '''   ');
                SQL.Add('  ,  ''' + s_UserId + '''   ');
                SQL.Add('  )                         ');
                SQL.Add(' END                        ');
                SQL.Add(' ELSE BEGIN                                              ');
                SQL.Add(' UPDATE  GBRETDTT_CH                                     ');
                SQL.Add(' SET   BASIC_PY   = BASIC_PY  + :mo_BASIC_PY             ');  
                SQL.Add('  ,    DUTY_ALW   = DUTY_ALW  + :mo_DUTY_ALW             ');  
                SQL.Add('  ,    OTH5_ALW   = OTH5_ALW  + :mo_OTH5_ALW             ');  
                SQL.Add('  ,    HOLI_ALW   = HOLI_ALW  + :mo_HOLI_ALW             ');  
                SQL.Add('  ,    OT_ALW     = OT_ALW    + :mo_OT_ALW               ');  
                SQL.Add('  ,    FAMLY_ALW  = FAMLY_ALW + :mo_FAMLY_ALW            ');  
                SQL.Add('  ,    BNS        = BNS       + :mo_BNS                  ');  
                SQL.Add('  ,    SPC_BNS    = SPC_BNS   + :mo_SPC_BNS              ');  
                SQL.Add('  ,    NPEN_DCSN  = NPEN_DCSN + :mo_NPEN_DCSN            ');
                SQL.Add('  ,    TVAC_BON   = TVAC_BON  + :mo_TVAC_BON             ');  
                SQL.Add('  ,    INCENTIVE  = INCENTIVE + :mo_INCENTIVE            ');
                SQL.Add('  ,    MNTR_ALW   = MNTR_ALW  + :mo_MNTR_ALW             ');     // 2021.12.29 출납수당 추가...김은성샘 요청...
                //SQL.Add('  ,    SELF_DEVELOP  = SELF_DEVELOP + :mo_SELF_DEVELOP   ');     // 2023.11. 자기개발비 추가...김수민쌤 요청...
                SQL.Add('  WHERE ID = '       + '''' + Trim(pn_sempno.Caption) + '''                  ');
                SQL.Add('    AND RET_DT = '   + '''' + Trim(DeleteBar(Trim(pn_outdat.Caption))) + ''' ');
                SQL.Add('    AND ADJMT_DT = ' + '''' + Trim(DeleteBar(Trim(Panel25.Caption))) + '''   ');
                SQL.Add('    AND PY_YM = '    + '''' + Trim(PY_Month) + '''                           ');
                SQL.Add('End                                                 ');
                ParamByName('mo_BASIC_PY'  ).Value :=  ADOQuery1.FieldByName('N_PYMT_BON').AsInteger +  ADOQuery1.FieldByName('N_LTERM_ALW').AsInteger  ;
                ParamByName('mo_DUTY_ALW'  ).Value :=  ADOQuery1.FieldByName('N_DUTY_ALW').AsInteger  ;
                ParamByName('mo_OTH5_ALW'  ).Value :=  ADOQuery1.FieldByName('N_OTH5_ALW').AsInteger  ;
                ParamByName('mo_HOLI_ALW'  ).Value :=  ADOQuery1.FieldByName('N_HOLI_ALW').AsInteger  ;
                ParamByName('mo_OT_ALW'    ).Value :=  ADOQuery1.FieldByName('N_OT_ALW').AsInteger    ;
                ParamByName('mo_FAMLY_ALW' ).Value :=  ADOQuery1.FieldByName('N_FAMLY_ALW').AsInteger ;
                ParamByName('mo_BNS'       ).Value :=  ADOQuery1.FieldByName('N_BNS').AsInteger       ;
                ParamByName('mo_SPC_BNS'   ).Value :=  ADOQuery1.FieldByName('N_SPC_BNS').AsInteger   ;
                ParamByName('mo_NPEN_DCSN' ).Value :=  ADOQuery1.FieldByName('N_NPEN_DCSN').AsInteger ;
                ParamByName('mo_TVAC_BON'  ).Value :=  ADOQuery1.FieldByName('N_TVAC_BON').AsInteger  ;
                ParamByName('mo_INCENTIVE' ).Value :=  ADOQuery1.FieldByName('N_INCENTIVE').AsInteger ;
                ParamByName('mo_MNTR_ALW'  ).Value :=  ADOQuery1.FieldByName('N_MNTR_ALW').AsInteger  ;  // 2021.12.29 출납수당 추가...김은성샘 요청...
                //ParamByName('mo_SELF_DEVELOP' ).Value :=  ADOQuery1.FieldByName('N_SELF_DEVELOP').AsInteger ; // 2023.11. 자기개발비 추가...김수민쌤 요청...
                s_date         :=   DateToStr2(NOW);
                ExecSQL;
                end;
            Except
                on E: Exception  do
                begin
                end;
            end;

        end;
     end;



        gbr_calc03_proc(Trim(DeleteBar(Trim(Panel25.Caption))),  {일자}
                        s_UserId,
                        Trim(pn_sempno.Caption),
                        Memo1); {처리할 개인번호 배열}

            Except
               on E: Exception  do
               begin
               end;
            end;
         end;
         Gauge1.Progress := nRow;
      end;
   end;

  pl_Wait2.Visible := False;
  Screen.Cursor := crDefault;
end;

procedure TGB6119SN.BitBtn3Click(Sender: TObject);
var
ADJMT_DT :string;
begin
ADJMT_DT :=DateToStr2(dtp_payday.Date);

 IF MessageDlg(copy(ADJMT_DT,1,4)+'-'+ copy(ADJMT_DT,5,2)+'-'+copy(ADJMT_DT,7,2)+' 퇴직충당금 삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES THEN
  BEGIN
     BQuery := TADOQuery.Create(Application);
     BQuery.Connection := GBDMS.ADOConnection1;

       With BQuery Do Begin
        Close;
         SQL.Clear;
     //1.퇴직충당금마스터 삭제 -start
         SQl.Add('DELETE  GBRETDTT_CH                                ');
         Sql.Add('WHERE   ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
         ExecSql;
     //1.퇴직충당금마스터 삭제 -end

     //2.퇴직충당금상세내역 삭제  -start
         SQl.Add('DELETE  GBRETIRT_CH                                     ');
         Sql.Add('WHERE   ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
       ExecSql;
     //2.퇴직충당금상세내역 삭제 -end
      End;
      BQuery.Close;
      BQuery.Free;
      bbt_SelectClick(sender);
      showmessage('삭제되었습니다!');
  END;
end;

procedure TGB6119SN.bbt_SelectClick(Sender: TObject);
var II : LongInt;
s_year,s_month :string;
s_Date :string;
begin
   s_Date := DateToStr2(dtp_payday.DateTime);

    If  s_Date <  '20200101' Then
     Begin
     showmessage('2020년 이전 자료는 다른 프로그램을 이용하세요.');
     Screen.Cursor := crDefault;
     exit;
     End;

    Panel38.caption     :=' ▶ 퇴직충당금 내역';


     Screen.Cursor := crHourGlass;
     StatusBar1.Panels.Items[0].Text := '';
     StatusBar1.Panels.Items[1].Text := '';
     Statusbar1.Update;

     bbt_Prints.Enabled  := False;
     bbt_Update.Enabled  := False;

     InitGrid(advcEmpList);
     InitGrid(advcSalList);
     InitGrid(advcBonus,3);

     AdvStringGrid3_Clear_Pro;

     InitControl;

     s_year := copy(DateToStr2(dtp_payday.DateTime),1,4);
     s_month:= copy(DateToStr2(dtp_payday.DateTime),5,2);

     Ret_Person_Selected(s_year, s_month);

     if ADOQuery1.RecordCount <= 0 then begin
        StatusBar1.Panels.Items[1].Text := '▶ 조회할 자료가 없습니다...';
        Screen.Cursor := crDefault;
        Exit;
     end;

     StatusBar1.Panels.Items[0].Text := '▶ 검색건수 : ' +  IntToStr(ADOQuery1.RecordCount) + ' 건';
     StatusBar1.Panels.Items[1].Text := '▶ 해당 자료가 조회 되었습니다...';
     Screen.Cursor := crDefault;
end;

procedure TGB6119SN.bbt_PrintsClick(Sender: TObject);
var
   nTemp,nTemp1 : Integer;
   RETDT, MIDDT, TMPDT,s_middate : String;
   EWKDAY,s_date: Integer;
begin
   GB6220RN := TGB6220RN.Create(Application);
   GB6220RN.QuickRep1.PreviewInitialState := wsMaximized;
   CDDataSet_GB6220RN_Procedure(Trim(pn_sempno.Caption),DeleteBar(Trim(Panel25.Caption)));
   if ADOQuery1.RecordCount < 1 then
   begin
        ShowMessage('자료가 없습니다.');
        GB6220RN.Close;
        Exit;
   end;
   CDDataSet_GB6220RN_CDSet1_Open_Procedure(Trim(pn_sempno.Caption),DeleteBar(Trim(Panel25.Caption)));

   with  GB6220RN do
   begin
     QRLabel51.Caption :='퇴직충당금 산출 내역서';
     QRLabel42.Caption := ADOQuery1.FieldByName('ID').AsString;
     QRLabel43.Caption := ADOQuery1.FieldByName('NM').AsString;
     QRLabel44.Caption := Copy(ADOQuery1.FieldByName('SSN').AsString,1,6) + '-' + Copy(ADOQuery1.FieldByName('SSN').AsString,7,8);
     QRLabel49.Caption := ADOQuery1.FieldByName('COST_UNT_NAME').AsString;
     QRLabel52.Caption := ADOQuery1.FieldByName('JOBTYPE_NAME').AsString;
     QRLabel53.Caption := ADOQuery1.FieldByName('POSRK_NAME').AsString;
     QRLabel54.Caption := ADOQuery1.FieldByName('ADDR').AsString;
     QRLabel79.Caption := ADOQuery1.FieldByName('PY_BOOK_1').AsString;

     nTemp := StrToInt(ADOQuery1.FieldByName('ACCU_MON').AsString) mod 12;
     nTemp1 := Trunc(StrToInt(ADOQuery1.FieldByName('ACCU_MON').AsString) / 12);
     QRLabel45.Caption := InsertComma1(ADOQuery1.FieldByName('IN_HOSPI_DT').AsString) + ' ~ '
                       +  InsertComma1(ADOQuery1.FieldByName('RET_DT').AsString) + '(' + IntToStr(nTemp1) + '년 ' + IntToStr(nTemp) + '개월 => '
                       +  ADOQuery1.FieldByName('ACCU_YR').AsString + '년, ' + ADOQuery1.FieldByName('ACCU_RET_M3_MON').AsString + '개월 )';
                          ;
     // 2007-02-26 신정선 요청 중간정산일자가 없을시에는 "해당없음"으로 표기
     if Trim(ADOQuery1.FieldByName('MID_RET_DT').AsString) = '' then
     begin
        QRLabel46.Caption := '해당없음';
     end
     else
     begin
         QRLabel46.Caption := InsertComma1(ADOQuery1.FieldByName('MID_RET_DT').AsString);
     end;

     //퇴직누진적용기간
     nTemp := StrToInt(ADOQuery1.FieldByName('ACCU_RET_M2_MON').AsString) mod 12;

     if Trim(ADOQuery1.FieldByName('HALF_DATE').AsString) <> '' then
     QRLabel47.Caption := InsertComma1(ADOQuery1.FieldByName('IN_HOSPI_DT').AsString) + '~'
                        + InsertComma1(ADOQuery1.FieldByName('HALF_DATE').AsString)  + '('
                        + ADOQuery1.FieldByName('ACCU_RET_M2_YR').AsString + '년' + IntToStr(nTemp) + '개월  => '
                        + ADOQuery1.FieldByName('ACCU_RET_M2_MON').AsString + '개월)'
     else
     QRLabel47.Caption := '해당없음';



     nTemp1 := StrToInt(ADOQuery1.FieldByName('ACCU_MON').AsString) - StrToInt(ADOQuery1.FieldByName('ACCU_RET_M2_MON').AsString);
     nTemp := nTemp1 mod 12;

     if Trim(ADOQuery1.FieldByName('MID_RET_DT').AsString) <> '' then
       QRLabel48.Caption := InsertComma1(ADOQuery1.FieldByName('MID_RET_DT').AsString)
     else
       QRLabel48.Caption := InsertComma1(ADOQuery1.FieldByName('IN_HOSPI_DT').AsString);

     QRLabel48.Caption := QRLabel48.Caption +  '~'
                        + InsertComma1(ADOQuery1.FieldByName('RET_DT').AsString)  + '('
                        + ADOQuery1.FieldByName('ACCU_RET_M1_YR').AsString + '년 ' + IntToStr(nTemp) + '개월, ' + IntToStr(nTemp1) + '개월 '
                        + ' => ' + ADOQuery1.FieldByName('ACCU_RET_M1_MON').AsString + '개월) ';

     QRLabel60.Caption :=  FormatFloat('#,##0',ADOQuery1.FieldByName('TSUDANG_ALW').AsInteger + ADOQuery1.FieldByName('TBNS_ALW').AsInteger);


     RETDT := Trim(ADOQuery1.FieldByName('RET_DT').AsString);
     MIDDT := Trim(ADOQuery1.FieldByName('MID_RET_DT').AsString);

     if (Trim(RETDT) <> '') and (Trim(MIDDT) <> '') then
        if Trim(RETDT) < FormatDateTime('YYYYMMDD', IncYear(StrToDate2(MIDDT))) then
          begin
           //2013.10.28 중간정산일자가 퇴직충당금 산정일자보다 크면 퇴직충당금 산정해 01.01부터 일수 산정 -세미샘 확인-start
           // 사번 2005009의 경우 중간정산일자가 2013.07.17인데 정산을 2013.06.30에 한다면 일수를
           // 2013.01.01~2013.06.30 일수 산정
            if  (Trim(RETDT) > Trim(MIDDT)) and
                 (copy(Trim(MIDDT),1,4) = copy(Trim(RETDT),1,4))  then

             begin
             EWKDAY := DaysBetween(StrToDate2(MIDDT), StrToDate2(RETDT));
             s_date    := Get_Wrok_Month(MIDDT, RETDT);
             if Copy(MIDDT,7,2) <= Copy(RETDT,7,2) then
             s_date := s_date + 1;

             QRLabel48.Caption := InsertComma1(ADOQuery1.FieldByName('MID_RET_DT').AsString)+ '~'
                                + InsertComma1(ADOQuery1.FieldByName('RET_DT').AsString)  + '('
                                + '0 년 ' + IntToStr(s_date) + '개월, ' + IntToStr(nTemp1) + '개월 '
                                + ' =>  ' + IntToStr(s_date) + '개월) ';

             end
            else
             begin
              s_middate := copy(Trim(RETDT),1,4) +'0101' ;
             EWKDAY    := DaysBetween(StrToDate2(s_middate), StrToDate2(RETDT));
             s_date    := Get_Wrok_Month(s_middate, RETDT);
            if Copy(s_middate,7,2) <= Copy(RETDT,7,2) then
             s_date := s_date + 1;

             QRLabel48.Caption := copy(Trim(RETDT),1,4)+'.01.01' +  '~'
                                + InsertComma1(ADOQuery1.FieldByName('RET_DT').AsString)  + '('
                                + '0 년 ' + IntToStr(s_date) + '개월, ' + IntToStr(nTemp1) + '개월 '
                                + ' =>  ' + IntToStr(s_date) + '개월) ';
             end ;
          end ;

     if (Trim(RETDT) <> '') and (Trim(MIDDT) = '') then
       begin
        s_middate := copy(Trim(RETDT),1,4) +'0101' ;
        EWKDAY    := DaysBetween(StrToDate2(s_middate), StrToDate2(RETDT));
        s_date    := Get_Wrok_Month(s_middate, RETDT);
       if Copy(s_middate,7,2) <= Copy(RETDT,7,2) then
        s_date := s_date + 1;

        QRLabel48.Caption := copy(Trim(RETDT),1,4)+'.01.01' +  '~'
                           + InsertComma1(ADOQuery1.FieldByName('RET_DT').AsString)  + '('
                           + '0 년 ' + IntToStr(s_date) + '개월, ' + IntToStr(nTemp1) + '개월 '
                           + ' =>  ' + IntToStr(s_date) + '개월) ';
       end ;

// 2021.01.06 소스 백업
//     QRLabel67.Caption :=  '(' + QRLabel60.Caption + '/ 12) ';

//     if EWKDAY > 0 then
//        QRLabel67.Caption := QRLabel67.Caption + '] * ' + IntToStr(EWKDAY) + ' / 365 ';
// 2021.01.06 소스 백업

// 2021.01.06
     QRLabel67.Caption :=  QRLabel60.Caption + ' / 12 ';
// 2021.01.06

     QRLabel67.Caption := QRLabel67.Caption + '= ' + FormatFloat('#,##0',ADOQuery1.FieldByName('AVR_SALARY').AsInteger);

     QRLabel68.Caption := FormatFloat('#,##0',ADOQuery1.FieldByName('RET_MONY').AsInteger);
   end;

   GBDMS.CDSet_Sysdate.Active := True;
   GBDMS.CDSet_Sysdate.Active := False;
   GB6220RN. QuickRep1.Prepare;
   GB6220RN.QR_page.Caption :='/'+ IntToStr(GB6220RN.QuickRep1.QRPrinter.PageCount) ;

   GB6220RN.QuickRep1.Preview;
   GB6220RN.Close;
end;

procedure TGB6119SN.bbt_ClosesClick(Sender: TObject);
begin
  Close;
end;

procedure TGB6119SN.bbt_SaveClick(Sender: TObject);
var
  nRow,nCol : Integer;
begin

   Gauge1.MinValue := 0;
   Gauge1.MaxValue := sg_Grid1.RowCount - 1;

   for nRow := 1 to  sg_Grid1.RowCount - 1 do
   begin
      with sg_Grid1 do
      begin
         if Trim(sg_Grid1.Cells[0,nRow]) <> '' then
         begin
            Try
               Delete_GBRETIRT_CH(Trim(Cells[2,nRow]),DeleteBar(Trim(Cells[6,nRow])),DateToStr2(dtp_payday.Date));
               Open_Procedure(Trim(Cells[2,nRow]));
               if CDSet11_Open_Procedure(Trim(Cells[2,nRow]),DeleteBar(Trim(Cells[6,nRow])),DateToStr2(dtp_payday.Date)) > 0 then
                  CDSet11.Edit
               else
                  CDSet11.Append;
               CDSet11.FieldByName('ID').AsString                 := Trim(Cells[2,nRow]);
               CDSet11.FieldByName('RET_DT').AsString             := DeleteBar(Trim(Cells[6,nRow]));
               CDSet11.FieldByName('ADJMT_DT').AsString           := DateToStr2(dtp_payday.Date);
               CDSet11.FieldByName('MID_RET_DT').AsString         := DeleteBar(Trim(Cells[8,nRow]));
               CDSet11.FieldByName('JOBTYPE_CD').AsString         := Trim(ADOQuery1.FieldByName('JOBTYPE_CD').AsString);
               CDSet11.FieldByName('NM').AsString                 := Trim(ADOQuery1.FieldByName('NM').AsString);
               CDSet11.FieldByName('SSN').AsString                := Trim(ADOQuery1.FieldByName('SSN').AsString);
               CDSet11.FieldByName('JOBTYPE1_CD').AsString        := Trim(ADOQuery1.FieldByName('JOBTYPE1_CD').AsString);
               CDSet11.FieldByName('POSRK_CD').AsString           := Trim(ADOQuery1.FieldByName('POSRK_CD').AsString);
               CDSet11.FieldByName('COST_UNT_CD').AsString        := Trim(ADOQuery1.FieldByName('COST_UNT_CD').AsString);
               CDSet11.FieldByName('CU_DUTY_CD').AsString         := Trim(ADOQuery1.FieldByName('CU_DUTY_CD').AsString);
               CDSet11.FieldByName('PYSTEP').AsString             := Trim(ADOQuery1.FieldByName('NEW_PYSTEP').AsString);
               CDSet11.FieldByName('IN_HOSPI_DT').AsString        := Trim(ADOQuery1.FieldByName('IN_HOSPI_DT').AsString);
               CDSet11.FieldByName('TELEPHONE').AsString          := Trim(ADOQuery1.FieldByName('TELEPHONE').AsString);
               CDSet11.FieldByName('ADDR').AsString               := Trim(ADOQuery1.FieldByName('ZIPNAME').AsString);
               CDSet11.FieldByName('RET_RSN').AsString            := Trim(Cells[9,nRow]);

               CDSet11.FieldByName('ACCU_RET_M1_YR').AsInteger    := StrToIntDef(Cells[11,nRow],0);
               CDSet11.FieldByName('ACCU_RET_M1_MON').AsInteger   := StrToIntDef(Cells[12,nRow],0);
               CDSet11.FieldByName('ACCU_RET_M2_YR').AsInteger    := StrToIntDef(Cells[13,nRow],0);
               CDSet11.FieldByName('ACCU_RET_M2_MON').AsInteger   := StrToIntDef(Cells[14,nRow],0);
               CDSet11.FieldByName('ACCU_RET_M3_YR').AsInteger    := StrToIntDef(Cells[15,nRow],0);
               CDSet11.FieldByName('ACCU_RET_M3_MON').AsInteger   := StrToIntDef(Cells[16,nRow],0);
               CDSet11.FieldByName('ACCU_MON').AsInteger          := StrToIntDef(Cells[17,nRow],0);
               CDSet11.FieldByName('B_OTH_PY').AsInteger          := StrToIntDef(Cells[18,nRow],0);
               CDSet11.FieldByName('NOREST_RET').AsInteger        := StrToIntDef(Cells[19,nRow],0);
               CDSet11.FieldByName('MEAL_SPRT_RET').AsInteger     := StrToIntDef(Cells[10,nRow],0);
               CDSet11.FieldByName('TRAF_SPRT_RET').AsInteger     := StrToIntDef(Cells[21,nRow],0);
               CDSet11.FieldByName('NOREST_RET').AsInteger        := StrToIntDef(Cells[22,nRow],0);
               CDSet11.FieldByName('CAREINS_MN').AsInteger        := StrToIntDef(Cells[23,nRow],0);
               CDSet11.FieldByName('PY_RET').AsInteger            := StrToIntDef(Cells[24,nRow],0);
               CDSet11.FieldByName('NPEN_BON').AsInteger          := StrToIntDef(Cells[25,nRow],0);
               CDSet11.FieldByName('TAX_RET').AsInteger           := StrToIntDef(Cells[26,nRow],0);
               CDSet11.FieldByName('CREDIT_ATTMONY').AsInteger    := StrToIntDef(Cells[27,nRow],0);
               CDSet11.FieldByName('HALF_DATE').AsString          := Trim(Cells[28,nRow]);
               CDSet11.FieldByName('ACCU_YR').AsInteger           := StrToIntDef(Cells[29,nRow],0);
               CDSet11.FieldByName('EDIT_DT').AsString            := DateToStr2(NOW);
               CDSet11.FieldByName('EDIT_ID').AsString            := s_UserId;
               CDSet11.Post;

            Except
               on E: Exception  do
               begin
               end;
            end;
         end;
         Gauge1.Progress := nRow;
      end;
   end;
end;

procedure TGB6119SN.advcEmpListClickCell(Sender: TObject; ARow,
  ACol: Integer);
begin
   if ARow = 0 then Exit;
   if Trim(advcEmpList.Cells[1,ARow]) = '' Then Exit;

   pn_sempno.Caption  := advcEmpList.Cells[2,ARow];
   pn_krname.Caption  := advcEmpList.Cells[3,ARow];
   pn_outdat.Caption  := advcEmpList.Cells[1,ARow]; // 퇴직충당금정산일자
   pn_inpdat.Caption  := RtnStrToDate(Trim(advcEmpList.Cells[4,ARow])); // 입사일    20050501
   pn_jobcnt.Caption  := advcEmpList.Cells[5,ARow]; // 근무개월수??
   Panel25.Caption    := RtnStrToDate(Trim(advcEmpList.Cells[6,ARow])); // 정산년도  20090430
   Jobtype_cd.Caption := advcEmpList.Cells[7,ARow];
   POSRK_CD.Caption   := advcEmpList.Cells[8,ARow];
   PageControl1.ActivePageIndex := 0;
   PageControl1.OnChange(PageControl1);

end;



procedure TGB6119SN.PageControl1Change(Sender: TObject);
begin
  if Trim(pn_sempno.Caption) <> '' then
  begin
     if PageControl1.ActivePageIndex = 0 Then
        AdvStringGrid2_Select_Pro
     else
        AdvStringGrid3_Select_Pro;
  end;

end;

procedure TGB6119SN.advcSalListCanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
   CanEdit := False;
   if ARow > 0 Then begin
      if ACol = 6 Then CanEdit := True;
   end;

end;

procedure TGB6119SN.advcSalListCheckBoxClick(Sender: TObject; ACol,
  ARow: Integer; State: Boolean);
begin
   if ARow > 0 Then begin
      if State = True Then
         advcSalList.Cells[7,ARow] := 'Y'
      else
         advcSalList.Cells[7,ARow] := 'N';
   end;

end;

procedure TGB6119SN.advcSalListGetEditorType(Sender: TObject; ACol,
  ARow: Integer; var AEditor: TEditorType);
begin
   AEditor := edNormal;
   if ARow > 0 Then begin
      if ACol = 6 Then AEditor := edCheckBox;
   end;

end;

procedure TGB6119SN.AdvStringGrid1_Clear_Pro;
var
  I, II : Integer;
begin
   With sg_Grid1 do begin
      For I := 0 To ColCount - 1 do
      begin
         For II := 1 To RowCount - 1 do
         begin
            Cells[I,II] := '';
         end;
      end;
      RowCount  := 2; ColCount  := 30;
      FixedCols := 0; FixedRows := 1;
   end;
end;

procedure TGB6119SN.Grid_Title_Setting;
var
  nCol : Integer;
begin
  AdvStringGrid1_Clear_Pro;
  with   sg_Grid1 do
  begin
      Cells[ 0,0] := 'NO';
      Cells[ 1,0] := '소속부서';
      Cells[ 2,0] := '개인번호';
      Cells[ 3,0] := '성    명';
      Cells[ 4,0] := '직    급';
      Cells[ 5,0] := '입사일자';
      Cells[ 6,0] := '퇴직일자';
      Cells[ 7,0] := '정산일자';
      Cells[ 8,0] := '중간정산일자';
      Cells[ 9,0] := '중간정산일자';
      Cells[10,0] := '퇴  직  사  유';
      Cells[11,0] := '단수년수';
      Cells[12,0] := '단수월수';
      Cells[13,0] := '누진년수';
      Cells[14,0] := '누진월수';
      Cells[15,0] := '근속년수';
      Cells[16,0] := '근속월수';
      Cells[17,0] := '실근속월수';
      Cells[18,0] := '상 여 금';
      Cells[19,0] := '월차수당';
      Cells[20,0] := '급식비환입';
      Cells[21,0] := '교통비환입';
      Cells[22,0] := '월차수당환입';
      Cells[23,0] := '건강보험환입';
      Cells[24,0] := '급여 환입';
      Cells[25,0] := '퇴직전환금';
      Cells[26,0] := '세액공제환입';
      Cells[27,0] := '채권압류금환입';
      Cells[28,0] := '';
  end;
  for nCol := 0 to  sg_Grid1.ColCount - 1 do
  begin
      AutoSizeGridColumnSync(sg_Grid1,nCol);
  end;
end;

Procedure TGB6119SN.fn_get_in_ret(JOBTYPE_CD,IN_HOSPI_DT,MID_RET_DT,MID_RET_DT2,ADJMT_DT : String);
var
  Start_Date : String;
  T_Work_Month,Temp_Month : Integer;
  PG_Date1,PG_Date2 : String;
  PG_SDate1,PG_SDate2 : String; //정산시작일자
  Half_Date : String;
begin
    PG_Date1 := '';    PG_Date2 := '';  s_HALF_DATE := '';
    PG_SDate1 := ''; {퇴직금정산시작일자}  PG_SDate2 := ''; {퇴직수당정산시작일자}
    WOK_YEAR2 := 0;
    WOK_MON2  := 0;   // 단수근속월
    WOK_YEAR1 := 0;  //누진근속연
    WOK_MON1  := 0;   //누진근속월
    WOK_YEAR  := 0;  //퇴직수당근속연
    WOK_MON   := 0;   //퇴직수당근속월
    WOK_MON_S := 0;
    WOK_YEAR_S := 0;

    PG_SDate1 := Trim(IN_HOSPI_DT); //퇴직금정산시작일자 입사일자로
    PG_SDate2 := Trim(IN_HOSPI_DT); //퇴직수당정산일자 입사일자로

    if (Trim(MID_RET_DT) <> '') then
    begin
       // 퇴직수당,퇴직금 지급 정산일자 : 98년,99년,00년,01년12월

       // 퇴직금만 지급 정산일자        : 01년8월,02년,03년
       PG_Date1 := Trim(MID_RET_DT);  //1차정산
       PG_Date2 := Trim(MID_RET_DT2); //2차정산

        //퇴직금에 대한 근속 연월 계산...
       //단수연월
       T_Work_Month := Get_Wrok_Month(MID_RET_DT, ADJMT_DT);

       if Copy(PG_SDate1,7,2) <= Copy(ADJMT_DT,7,2) then
          T_Work_Month := T_Work_Month + 1;

       WOK_MON2  := T_Work_Month;
       WOK_YEAR2 := Trunc(T_Work_Month / 12);
       //누진연월
       WOK_MON1  := 0;
       WOK_YEAR1 := 0;
       //퇴직수당에 대한 근속 연월 계산...
       T_Work_Month := Get_Wrok_Month(IN_HOSPI_DT,ADJMT_DT);

       if Copy(IN_HOSPI_DT,7,2) <= Copy(ADJMT_DT,7,2) then
          T_Work_Month := T_Work_Month + 1;
       WOK_MON  := T_Work_Month;
       WOK_YEAR := Trunc(T_Work_Month / 12);


    end   ///중간정산일자가 있는경우
    else
    begin
        //단수
        T_Work_Month := Get_Wrok_Month(PG_SDate1,ADJMT_DT);
        if Copy(PG_SDate1,7,2) <= Copy(ADJMT_DT,7,2) then  T_Work_Month := T_Work_Month + 1;
        WOK_MON2 := T_Work_Month;
        //WOK_MON2 := Trunc((T_Work_Month) mod 12 );
        WOK_YEAR2 :=   Trunc(T_Work_Month / 12);

//        WOK_YEAR2 :=   Round((T_Work_Month / 12) + 0.4);
        // 2007-04-06 근속년수 1년이상 근무자에 대해서 1년 하루라도 근무하면 근속년수는 2년이 된다.(신정선 확인.)

        //퇴직수당에 대한 근속 연월 계산...
        T_Work_Month := Get_Wrok_Month(IN_HOSPI_DT,ADJMT_DT);
        if Copy(IN_HOSPI_DT,7,2) <= Copy(ADJMT_DT,7,2) then  T_Work_Month := T_Work_Month + 1;
        WOK_MON := T_Work_Month;
        //WOK_YEAR :=   Trunc(T_Work_Month / 12);

        WOK_YEAR :=   Round((T_Work_Month / 12) + 0.4);
        // 2007-04-06 근속년수 1년이상 근무자에 대해서 1년 하루라도 근무하면 근속년수는 2년이 된다.(신정선 확인.)

    end;
    T_Work_Month := Get_Wrok_Month(IN_HOSPI_DT,ADJMT_DT);
    if Copy(IN_HOSPI_DT,7,2) <= Copy(ADJMT_DT,7,2) then  T_Work_Month := T_Work_Month + 1;
    WOK_MON_S := T_Work_Month;

    if WOK_MON1 <> 0 then
    WOK_MON2 := WOK_MON2 + (WOK_MON - (WOK_MON1 + WOK_MON2));
    T_Work_Month := Get_Wrok_Month(PG_SDate1,ADJMT_DT);
    if Copy(PG_SDate1,7,2) <= Copy(ADJMT_DT,7,2) then  T_Work_Month := T_Work_Month + 1;
    WOK_YEAR_S :=  Trunc(T_Work_Month / 12);
    if Trunc(T_Work_Month mod 12 ) > 5 then  WOK_YEAR_S := WOK_YEAR_S + 1;
end;

procedure TGB6119SN.CDSet_Open_procedure;
var
  nRow : Integer;
  s_Date: string;
begin
  s_Date := DateToStr2(dtp_payday.DateTime);
   with ADOQuery1 do
   begin
      Sql.Clear;
      Sql.Add(' SELECT A.*,DEPT_NM,CODNAME FROM GBSALBCT A , CCDEPART B, ');
      Sql.Add(' ( SELECT CCD,CODNAME FROM CCCODEST  ');
      Sql.Add('   WHERE  CODEGUBN = ''007'' ) C ');
      Sql.Add(' WHERE 1 = 1 ');
      Sql.Add('   AND A.COST_UNT_CD *= B.DEPT_CD ');
      Sql.Add('   AND A.POSRK_CD *= C.CCD        ');
     ///근무기간 1년미만은 퇴직금이 나가지 않음
      Sql.Add('AND (DATEDIFF(MM, CONVERT(DATE, A.IN_HOSPI_DT), CONVERT(DATE, ' + QuotedStr(s_Date) + ')) + 1) >= 12 ');
      ///근무기간 1년미만은 퇴직금이 나가지 않음
     ///중간정산자임으로 퇴직일자가 없는 사람으로 한정   -start
      Sql.Add('  AND (A.RET_DT >= ' + QuotedStr(s_Date) + ' OR RTRIM(A.RET_DT) IS NULL)        ');
     ///중간정산자임으로 퇴직일자가 없는 사람으로 한정   -end
     // Sql.Add('   AND IsNull(A.JOBTYPE1_CD, '''')  in ( ''1'',''6'') ');
      Sql.Add('   AND substring(A.ID,1,1) < ''A''          ');
      //원장제외
      Sql.Add('   AND A.JOBTYPE_CD <> ''01'' ');
      Sql.Add('   AND LEN(A.ID) = 7          ');
      Sql.Add('   ORDER BY DEPT_NM,A.ID                  ');
      Open;

      AdvStringGrid1_Clear_Pro;

      nRow := 1;
      bbt_Update.Enabled := True;

      First;
      While Not Eof do
      begin
         With sg_Grid1 do
         begin
            Cells[ 0,nRow] := IntToStr(nRow);
            Cells[ 1,nRow] := FieldByName('DEPT_NM').AsString;
            Cells[ 2,nRow] := FieldByName('ID').AsString;
            Cells[ 3,nRow] := FieldByName('NM').AsString;
            Cells[ 4,nRow] := FieldByName('CODNAME').AsString + '/' + FieldByName('NEW_PYSTEP').AsString;
            Cells[ 5,nRow] := InsertBar(FieldByName('IN_HOSPI_DT').AsString);
           // Cells[ 6,nRow] := InsertBar(FieldByName('RET_DT').AsString);
            Cells[ 6,nRow] :=  InsertBar(DateToStr2(dtp_payday.Date)) ;
            if Trim(FieldByName('IN_HOSPI_DT').AsString) = '' then
               begin
               Cells[7, nRow] := InsertBar(DateToStr2(dtp_payday.Date)) ;
               end
            else
               begin
               Cells[7, nRow] := FormatDateTime('YYYY-MM-DD', IncYearOfLastDay(StrToDate2(FieldByName('IN_HOSPI_DT').AsString), YearOf(dtp_payday.Date)));
               end;


           fn_get_in_ret(FieldByName('JOBTYPE_CD').AsString,
                         FieldByName('IN_HOSPI_DT').AsString,
                         FieldByName('RET_M_NY').AsString,
                         FieldByName('RET_M_NY2').AsString,
                         DeleteBar(Trim(Cells[7, nRow])));


            if Trim(FieldByName('RET_M_NY').AsString) <> '' then
               Cells[ 8,nRow] := InsertBar(FieldByName('RET_M_NY').AsString);

            if Trim(FieldByName('RET_M_NY2').AsString) <> '' then
               Cells[ 9,nRow] := InsertBar(FieldByName('RET_M_NY2').AsString);

            Cells[10,nRow] := '';
            Cells[11,nRow] := IntToStr(WOK_YEAR2);
            Cells[12,nRow] := IntToStr(WOK_MON2);
            Cells[13,nRow] := IntToStr(WOK_YEAR1);
            Cells[14,nRow] := IntToStr(WOK_MON1);
            Cells[15,nRow] := IntToStr(WOK_YEAR);
            Cells[16,nRow] := IntToStr(WOK_MON);
            Cells[17,nRow] := IntToStr(WOK_MON_S);
            Cells[28,nRow] := s_HALF_DATE;
            Cells[29,nRow] := IntToStr(WOK_YEAR_S);
         end;
        INC(nRow);
        sg_Grid1.RowCount := nRow;
        Next;
      end;
   end;

   for nRow := 0 to sg_Grid1.ColCount - 1 do
   begin
      AutoSizeGridColumnSync(sg_Grid1,nRow);
   end;
end;

Function TGB6119SN.CDSet11_Open_Procedure(ID,RET_DT,ADJMT_DT : String) : Integer;
var
  iResult : Integer;
begin
  iResult := -1;
  with CDSet11 do
  begin
    Sql.Clear;
    Sql.Add(' SELECT * FROM GBRETIRT_CH ');
    Sql.Add('  WHERE 1  =  1 ');
    if Trim(RET_DT) <> '' then
    Sql.Add('   AND RET_DT = ' + '''' + Trim(RET_DT) + ''' ');
    if Trim(ADJMT_DT) <> '' then
    Sql.Add('   AND ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
    if Trim(ID) <> '' then
    Sql.Add('   AND ID = ' + '''' + Trim(ID) + ''' ');
    Open;
    if RecordCount > 0 then iResult := 1
  end;
  Result := iResult;
end;

procedure TGB6119SN.Open_Procedure(ID : String);
begin
  with ADOQuery1 do
  begin
    Sql.Clear;
    Sql.Add(' SELECT A.*,B.HOUSE_TEL TELEPHONE,D.ZIPNM + '' '' + BUNJI + '' '' + HO + '' '' + B.ADDR ZIPNAME  ');
    Sql.Add('   FROM GBSALBCT A,GAINSAMT B,GAZIPNOT D ');
    Sql.Add(' WHERE 1  =  1 ');
    Sql.Add('   AND A.ID = B.ID ');
    Sql.Add('   AND A.ADDR_ZIP *= D.ZIPCODE ');
    if Trim(ID) <> '' then
    Sql.Add('   AND A.ID = ' + '''' + Trim(ID) + ''' ');
    Open;
  end;
end;

Procedure TGB6119SN.Delete_GBRETIRT_CH(ID,RET_DT,ADJMT_DT : String);
begin
  with CDSet1 do
  begin
    Sql.Clear;
    Sql.Add(' Delete FROM GBRETIRT_CH ');
    Sql.Add('  WHERE 1  =  1 ');
    if Trim(ADJMT_DT) <> '' then
    Sql.Add('   AND ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
    if Trim(ID) <> '' then
    Sql.Add('   AND ID = ' + '''' + Trim(ID) + ''' ');
    ExecSql;
  end;

end;

procedure TGB6119SN.AttachmentFileCreate(const FileName: String; p: PChar; query: TADOQuery);
var
  bp: PChar;
  len: Integer;
  FieldName: String;
  Field: TField;
  Value: Variant;
begin
  with TFileStream.Create(FileName, fmCreate) do
  try
    bp := p; len := 0;
    while(p[0] <> #00) do begin
      if (p[0] = '@') then begin
        if (len > 0) then Write(bp[0], len);
        FieldName := '';
        Inc(p);
        while(p[0] in ['A'..'Z', '_', 'a'..'z', '0'..'9']) do begin
          FieldName := FieldName + p[0];
          Inc(p);
        end;
        if (FieldName <> '') then begin
          Field := query.FindField(FieldName);
          FieldName := '';
          if (Field <> Nil) then begin
            case Field.DataType of
              ftFloat, ftCurrency, ftBCD: begin
                FieldName := FormatFloat('#,###', Field.AsFloat);
              end;
              else begin
                FieldName := Field.AsString;
              end;
            end;
          end;
          if(FieldName = '') then FieldName := '&nbsp;';
          bp := pChar(FieldName);
          Write(bp[0], Length(FieldName));
        end;
        bp := p; len := 0;
      end else begin
        Inc(p); Inc(len);
      end;
    end;
    if (len > 0) then Write(bp[0], len);
  finally
    Free;
  end;
end;

procedure TGB6119SN.StatusBar1DrawPanel(StatusBar: TStatusBar;
          Panel: TStatusPanel; const Rect: TRect);
begin
     With StatusBar.Canvas do begin
          Font.Style := Font.Style - [fsBold];
          Case Panel.ID of
            0: Font.Color := clBlue;
            1: Font.Color := clMaroon;
          end;
          FillRect(Rect);
          TextOut(Rect.Left+2, Rect.Top+2, Panel.Text);
     end;
end;


procedure TGB6119SN.Ret_Person_GBMOSALT_Data(ID, RET_DT : String);
var
  nRow: Integer;
  FDate, RDate, PY_DT: String;
  NOREST_ALW: Integer;
  CheckCount: Integer;
begin
  InitGrid(advcSalList);
  InitGrid(advcBonus,3);

  CheckCount := 0;
  FDate := '';
  RDate := DeleteBar(RET_DT);
  //2016.01.04 년말의 퇴직정산 처리시 그해 1일부터 가져오게 할 것.
//2018.12.26 오성진쌤요청 3년으로 변경
//  FDate := IntToStr(StrToInt(Copy(RDate,1,4)) - 3) ;
 //2019.12.27오성진쌤요청 5년으로 변경
   FDate := IntToStr(StrToInt(Copy(RDate,1,4)) - 5) ;

  IF Copy(RDate,5,4) = '1231' THEN
  BEGIN
    //   FDate := Copy(RDate,1,4)+ '0101';
     FDate := FDate + '0101';
  END
  ELSE
  BEGIN
       //FDate := IntToStr(StrToInt(Copy(RDate,1,4)) - 1) + Copy(RDate,5,4);
      FDate := FDate + Copy(RDate,5,4);
  END;
//  FDate := IntToStr(StrToInt(Copy(RDate,1,4)) - 1) + Copy(RDate,5,4);


  with ADOQuery1 do
  begin
      Sql.Clear;
   {  SQl.Add('  SELECT  *                                                                                         ');
     SQl.Add('         ,isnull(PYMT_BON  ,0)  N_PYMT_BON                                                /*기본급         */ ');
     SQl.Add('         ,isnull(LTERM_ALW ,0)  N_LTERM_ALW                                               /*장기근속수당   */ ');
     SQl.Add('         ,isnull(DUTY_ALW  ,0)  N_DUTY_ALW                                                /*직책수당       */ ');
     SQl.Add('         ,isnull(OTH5_ALW  ,0)  N_OTH5_ALW                                                /*장애인진료수당 */ ');
     SQl.Add('         ,isnull(HOLI_ALW  ,0)  N_HOLI_ALW                                                /*휴일수당       */ ');
     SQl.Add('         ,isnull(OT_ALW    ,0)  N_OT_ALW                                                  /*시간외수당     */ ');
     SQl.Add('         ,isnull(FAMLY_ALW ,0)  N_FAMLY_ALW                                               /*가족수당       */ ');
     SQl.Add('         ,case when  (PY_DT >= ' + '''' + Trim(FDate)  + '''                                                  ');
     SQl.Add('                 and  PY_DT <= ' + '''' + Trim(RDate)  + ''')                                                 ');
     SQl.Add('                 and  (PY_DT =''20190905'') then (isnull(BNS,0) +isnull(OTHER_PY2,0)) else                    ');
     SQl.Add('                    isnull(BNS,0)   end N_BNS                                             /*성과수당       */ ');
     SQl.Add('         ,(isnull(SPC_BNS,0)+isnull(WFARE_ALW,0))      N_SPC_BNS                          /*선택적복지수당 */ ');
     SQl.Add('         ,(isnull(NPEN_DCSN,0)+isnull(NOREST_ALW,0) )  N_NPEN_DCSN                        /*연월차수당     */ ');
     SQl.Add('         ,isnull(TVAC_BON,0)  N_TVAC_BON                                                  /*효도휴가비     */ ');
     SQl.Add('         ,isnull(INCENTIVE,0)  N_INCENTIVE                                               /*격려금(2020.01.13신설) */ ');
     SQl.Add('         ,(isnull(PYMT_BON  ,0)                                                                              ');
     SQl.Add('         + isnull(LTERM_ALW ,0)                                                                               ');
     SQl.Add('         + isnull(DUTY_ALW  ,0)                                                                               ');
     SQl.Add('         + isnull(OTH5_ALW  ,0)                                                                               ');
     SQl.Add('         + isnull(HOLI_ALW  ,0)                                                                               ');
     SQl.Add('         + isnull(OT_ALW    ,0)                                                                               ');
     SQl.Add('         + isnull(FAMLY_ALW ,0)                                                                               ');
     SQl.Add('         + case when  (PY_DT >= ' + '''' + Trim(FDate)  + '''                                       ');
     SQl.Add('                 and  PY_DT <= ' + '''' + Trim(RDate)  + ''')                                       ');
     SQl.Add('                 and  (PY_DT =''20190905'') then (isnull(BNS,0) +isnull(OTHER_PY2,0)) else          ');
     SQl.Add('                    isnull(BNS,0)   end                                                             ');
     SQl.Add('         + (isnull(SPC_BNS,0)+isnull(WFARE_ALW,0))                                                  ');
     SQl.Add('         + (isnull(NPEN_DCSN,0)+isnull(NOREST_ALW,0) )                                              ');
     SQl.Add('         + isnull(TVAC_BON,0)                                                                       ');
     SQl.Add('         + isnull(INCENTIVE,0)                                                                      ');
     SQl.Add('          ) T_PY_T_SUM                                                                              ');
     SQl.Add('       /*, PY_T_SUM  */                                                                             ');
     SQl.Add(' WHERE (PY_DT >= ' + '''' + Trim(FDate)  + ''' ');
     SQl.Add('    AND PY_DT <= ' + '''' + Trim(RDate) + ''') ');
     SQl.Add('    AND ID = ' + '''' + Trim(ID) + ''' ');
     SQl.Add(' ORDER BY PY_DT DESC ');
     }
        SQl.Add('  SELECT  A.*                                                                                                                   ');
        SQl.Add('         ,isnull(A.PYMT_BON  ,0) + isnull(B.PYMT_BON  ,0)  N_PYMT_BON                                    /*기본급         */    ');
        SQl.Add('         ,isnull(A.LTERM_ALW ,0)                           N_LTERM_ALW                                   /*장기근속수당   */    ');
        SQl.Add('         ,isnull(A.DUTY_ALW  ,0) + isnull(B.DUTY_ALW  ,0)  N_DUTY_ALW                                    /*직책수당       */    ');
        SQl.Add('         ,isnull(A.OTH5_ALW  ,0) + isnull(B.OTH5_ALW  ,0)  N_OTH5_ALW                                    /*장애인진료수당 */    ');
        SQl.Add('         ,isnull(A.HOLI_ALW  ,0) + isnull(B.HOLI_ALW  ,0)  N_HOLI_ALW                                    /*휴일수당       */    ');
        SQl.Add('         ,isnull(A.OT_ALW    ,0) + isnull(B.OT_ALW    ,0)  N_OT_ALW                                      /*시간외수당     */    ');
        SQl.Add('         ,isnull(A.FAMLY_ALW ,0) + isnull(B.FAMLY_ALW ,0)  N_FAMLY_ALW                                   /*가족수당       */    ');
        SQl.Add('         ,case when (A.PY_DT >= ' + '''' + Trim(FDate)  + '''                                                                   ');
        SQl.Add('               and   A.PY_DT <= ' + '''' + Trim(RDate)  + ''')                                                                  ');
        SQl.Add('               and  (A.PY_DT =''20190905'') then (isnull(A.BNS,0) +isnull(A.OTHER_PY2,0))                                       ');
        SQl.Add('               else                                                                                                             ');
        SQl.Add('               isnull(A.BNS   ,0) + isnull(B.BNS       ,0)    end N_BNS                                  /*성과수당       */    ');
        SQl.Add('         ,(isnull(A.SPC_BNS   ,0) + isnull(A.WFARE_ALW ,0) + isnull(B.WFARE_ALW ,0))       N_SPC_BNS     /*선택적복지수당 */    ');
        SQl.Add('         ,(isnull(A.NPEN_DCSN ,0) + isnull(A.NOREST_ALW,0) + isnull(B.NOREST_ALW,0))       N_NPEN_DCSN   /*연월차수당     */    ');
        SQl.Add('         ,isnull(A.TVAC_BON   ,0) + isnull(B.TVAC_BON  ,0) N_TVAC_BON                                    /*효도휴가비     */    ');
        SQl.Add('         ,isnull(A.INCENTIVE  ,0) + isnull(B.INCENTIVE ,0) N_INCENTIVE                                   /*격려금         */    ');
       // SQl.Add('         ,isnull(A.SELF_DEVELOP  ,0) + isnull(B.SELF_DEVELOP ,0) N_SELF_DEVELOP                          /*자기개발비     */    ');
        SQl.Add('         ,(                                                                                                                     ');
        SQl.Add('           isnull(A.PYMT_BON  ,0) + isnull(B.PYMT_BON  ,0)                                               /*기본급         */    ');
        SQl.Add('         + isnull(A.LTERM_ALW ,0)                                                                        /*장기근속수당   */    ');
        SQl.Add('         + isnull(A.DUTY_ALW  ,0) + isnull(B.DUTY_ALW  ,0)                                               /*직책수당       */    ');
        SQl.Add('         + isnull(A.OTH5_ALW  ,0) + isnull(B.OTH5_ALW  ,0)                                               /*장애인진료수당 */    ');
        SQl.Add('         + isnull(A.HOLI_ALW  ,0) + isnull(B.HOLI_ALW  ,0)                                               /*휴일수당       */    ');
        SQl.Add('         + isnull(A.OT_ALW    ,0) + isnull(B.OT_ALW    ,0)                                               /*시간외수당     */    ');
        SQl.Add('         + isnull(A.FAMLY_ALW ,0) + isnull(B.FAMLY_ALW ,0)                                               /*가족수당       */    ');
        SQl.Add('         + case when (A.PY_DT >= ' + '''' + Trim(FDate)  + '''                                                                  ');
        SQl.Add('                and   A.PY_DT <= ' + '''' + Trim(RDate)  + ''')                                                                 ');
        SQl.Add('                and  (A.PY_DT =''20190905'') then (isnull(A.BNS,0) +isnull(A.OTHER_PY2,0))                                      ');
        SQl.Add('                else                                                                                                            ');
        SQl.Add('               isnull(A.BNS   ,0) + isnull(B.BNS       ,0)    end                                        /*성과수당       */    ');
        SQl.Add('        +  (isnull(A.SPC_BNS   ,0) + isnull(A.WFARE_ALW ,0) + isnull(B.WFARE_ALW ,0))                    /*선택적복지수당 */    ');
        SQl.Add('        +  (isnull(A.NPEN_DCSN ,0) + isnull(A.NOREST_ALW,0) + isnull(B.NOREST_ALW,0))                    /*연월차수당     */    ');
        SQl.Add('        +  isnull(A.TVAC_BON   ,0) + isnull(B.TVAC_BON  ,0)                                              /*효도휴가비     */    ');
        SQl.Add('        +  isnull(A.INCENTIVE  ,0) + isnull(B.INCENTIVE ,0)                                              /*격려금         */    ');
        SQl.Add('        +  isnull(A.MNTR_ALW  ,0)  + isnull(B.MNTR_ALW ,0)                                               /*출납수당       */    ');  // 2021.12.29 김은성샘 요청 출납수당 추가.
        SQl.Add('        +  isnull(A.BNS_ALW  ,0)  + isnull(B.BNS_ALW  ,0)                                                 /* 상여수당       */   ');  // 2024.03.?? 신설   //2025.01.15 총무팀 김수민 요청
        SQl.Add('        +  isnull(A.SELF_DEVELOP ,0)                                                                     /*자기개발비     */     '  );         //2025.01.15 총무팀 김수민 요청
        //SQl.Add('        +  isnull(A.SELF_DEVELOP  ,0) + isnull(B.SELF_DEVELOP ,0)                                        /*자기개발비     */    ');  // 2023.11. 자기계발비 추가...김수민쌤 요청...
        SQl.Add('          ) T_PY_T_SUM                                                                                                          ');
        SQl.Add('       /*, PY_T_SUM  */                                                                                                         ');
        SQl.Add(' FROM  GBMOSALT A, GBCAMOSALT B                                                                                                 ');
        SQl.Add(' WHERE (A.PY_DT >= ' + '''' + Trim(FDate)  + '''                                                                                ');
        SQl.Add('    AND A.PY_DT <= ' + '''' + Trim(RDate)  + ''')                                                                               ');
        SQl.Add('    AND A.ID = ' + '''' + Trim(ID) + '''                                                                                        ');
        SQl.Add('    AND A.PY_DT *= B.PY_DT                                                                                                      ');
        SQl.Add('    AND A.ID    *= B.ID                                                                                                         ');
        SQl.Add(' ORDER BY A.PY_DT DESC                                                                                                          ');

      Open;

      if RecordCount > 0 then
      begin
        advcSalList.RowCount := RecordCount + 1;
        nRow := 1;
        First;
        NOREST_ALW := 0;
        While Not Eof do
        begin
          with advcSalList do
          begin
            Cells[0,nRow] := IntTostr(nRow);
            if Trim(FieldByName('PY_CD').AsString) =  '1' then
              Cells[1, nRow] := '일반급여'
            else Cells[1, nRow] := '특별급여';
            PY_DT := FieldByName('PY_DT').AsString;
            Cells[2, nRow] := InsertBar(PY_DT);
            Cells[3, nRow] := IntToStr(FieldByName('T_PY_T_SUM').AsInteger); //IntToStr(FieldByName('PY_T_SUM').AsInteger);//FormatFloat('#,##0',(FieldByName('PY_T_SUM').AsInteger));
            NOREST_ALW := NOREST_ALW + FieldByName('NOREST_ALW').AsInteger;

           // if (CheckCount < 3) and ((Copy(PY_DT, 7, 2) = '25') or (Copy(PY_DT, 7, 2) = '10'))
           //원장을 제외한 파견직은 17일자 월급
               //2020.01.13 오성진쌤 요청 기본급이 0원 이상이면서 급여일이 21일~25일 사이인 급여 12개에 기본체크
               if (CheckCount < 12) and
                  ((((Copy(PY_DT, 7, 2) >= '21') and (Copy(PY_DT, 7, 2) <= '25')) or  (Copy(PY_DT, 7, 2) = '10')) and  (FieldByName('PY_T_SUM').AsInteger <> 0))
               and (copy(FieldByName('OLD_ID').AsString,1,1) <>'D')
               then
            begin
              Inc(CheckCount);
              Cells[7,nRow] := 'Y';
              AddCheckBox(6, nRow, True, False);
            end
              //원장을 제외한 파견직은 17일자 월급 -start
           // else if (CheckCount < 3) and (copy(FieldByName('OLD_ID').AsString,1,1) ='D') and
            else if (CheckCount < 12) and (copy(FieldByName('OLD_ID').AsString,1,1) ='D') and
             ((Copy(PY_DT, 7, 2) >= '15') and (Copy(PY_DT, 7, 2) <= '17') )
               then
            begin
              Inc(CheckCount);
              Cells[7,nRow] := 'Y';
              AddCheckBox(6, nRow, True, False);
            end
              //원장을 제외한 파견직은 17일자 월급 -end
            else begin
              Cells[7,nRow] := 'N';
              AddCheckBox(6, nRow, False, False);
            end;
            Cells[8,nRow] := '';
          end;
          INC(nRow);
          Next;
        end;

        advcSalList.EndUpdate;
      end;
  end;
end;

function WorkedMonthInAYear(SDate, FDate: String): Integer;
var
  tmpSDate, tmpFDate: String;
  MCnt: Integer;
begin
   Result := 0;
   if (Trim(SDate) = '') or (Trim(FDate) = '') then exit;

   tmpSDate := Copy(SDate,1,4) + '-' + Copy(SDate,5,2) + '-' + Copy(SDate,7,2);
   tmpFDate := FDate;

   // Day + 1
   tmpSDate := FormatDateTime('YYYY-MM-DD', IncDay(StrToDate(tmpSDate)));

   MCnt := StrToIntDef(Copy(tmpFDate, 6, 2),0) - StrToIntDef(Copy(tmpSDate, 6, 2),0);

   if MCnt <= 0 then exit;

   if StrToIntDef(Copy(tmpFDate, 9, 2),0) < StrToIntDef(Copy(tmpSDate, 9, 2),0) then
      MCnt := MCnt - 1;

   Result := MCnt;
end;

procedure TGB6119SN.InitGrid(aGrid: TAdvColumnGrid; DefaultCnt: Integer=2);
begin
   aGrid.ClearRows(1, aGrid.RowCount-1);
   aGrid.Row      := 1;
   aGrid.RowCount := DefaultCnt;
end;

procedure TGB6119SN.InitCombo_Yr(aCombo: TComboBox; Year: Integer);
const
   sYear = 2000;
var
  i: Integer;
begin
   aCombo.Clear;

   for i:=sYear to Year do
      aCombo.Items.Add(IntToStr(i));

   aCombo.ItemIndex := aCombo.Items.Count-1;
end;

procedure TGB6119SN.Ret_Person_Selected(YYYY, MM : String);
var
  nRow : Integer;
begin
  InitGrid(advcEmpList);

  with ADOQuery1 do
  begin
      Sql.Clear;
      Sql.Add(' SELECT ID, NM,           ');
      Sql.Add('        MID_RET_DT,       ');  // 중간정산일자
      Sql.Add('        IN_HOSPI_DT,      ');  // 입사일
      Sql.Add('        ACCU_RET_M3_MON,  ');
      Sql.Add('        ADJMT_DT,         ');  // 정산년도
      Sql.Add('        JOBTYPE_CD,       ');
      Sql.Add('        POSRK_CD          ');
      Sql.Add('   FROM GBRETIRT_CH          ');
      Sql.Add('  WHERE ADJMT_DT LIKE ' + '''' + Trim(YYYY) + Trim(MM) + '%'' ');
      Sql.Add('  ORDER BY ID  ');
      Open;
      if RecordCount > 0 then
      begin
        advcEmpList.RowCount := RecordCount + 1;

        nRow := 1;
        advcEmpList.BeginUpdate;
        First;
        While Not Eof do
        begin
          with advcEmpList do
          begin
            Cells[0,nRow] := IntTostr(nRow);
            Cells[1,nRow] := InsertBar(FieldByName('ADJMT_DT').AsString);
            Cells[2,nRow] := Trim(FieldByName('ID').AsString);
            Cells[3,nRow] := Trim(FieldByName('NM').AsString);
            Cells[4,nRow] := Trim(FieldByName('IN_HOSPI_DT').AsString);
            Cells[5,nRow] := Trim(FieldByName('ACCU_RET_M3_MON').AsString);
            Cells[6,nRow] := Trim(FieldByName('ADJMT_DT').AsString);
            Cells[7,nRow] := Trim(FieldByName('JOBTYPE_CD').AsString);
            Cells[8,nRow] := Trim(FieldByName('POSRK_CD').AsString);
          end;
          INC(nRow);
          advcEmpList.RowCount := nRow;
          Next;
        end;
        advcEmpList.EndUpdate;
        advcEmpList.ColWidths[4] := 0;
        advcEmpList.ColWidths[5] := 0;
        advcEmpList.ColWidths[6] := 0;
      end;
  end;
end;

procedure TGB6119SN.AdvStringGrid3_Clear_Pro;
begin
     pn_resnos.Caption := '';
     pn_addres.Caption := '';
     pn_payday.Caption := '';

     pn_frdate.Caption  := '';
     pn_todate.Caption  := '';
     pn_inpdat1.Caption := '';
     pn_outdat1.Caption := '';

end;

procedure TGB6119SN.AdvStringGrid2_Select_Pro;
var
  II : LongInt;
begin
  Screen.Cursor := crHourGlass;
  StatusBar1.Panels.Items[1].Text := '';
  Statusbar1.Update;

  bbt_Prints.Enabled := False;
  bbt_Update.Enabled := False;

  Ret_Person_GBMOSALT_Data(pn_sempno.Caption, pn_outdat.Caption);

  if ADOQuery1.RecordCount <= 0 then begin
    StatusBar1.Panels.Items[1].Text := '▶ 조회할 자료가 없습니다...[퇴직충당금 산정대상]';
    Screen.Cursor := crDefault;
    Exit;
  end;

  bbt_Update.Enabled  := True;
  StatusBar1.Panels.Items[1].Text := '▶ 해당자료가 조회 되었습니다...[퇴직충당금 산정대상]';
  Screen.Cursor := crDefault;
end;

Function TGB6119SN.Open_Data_F_GBRETMIT(ID,RET_DT,ADJMT_DT : String) : Integer;
var
   iResult : Integer;
begin
    with ADOQuery1 do
    begin
      Sql.Clear;
      Sql.Add(' SELECT * FROM GBRETIRT_CH ');
      Sql.Add('  WHERE ID = ' + '''' + Trim(ID) + ''' ');
//      Sql.Add('    AND  MID_RET_DT = ' + '''' + Trim(RET_DT) + ''' ');
      Sql.Add('    AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
      Open;
      if RecordCount > 0 then iResult := 1
    end;
      Result := iResult;
end;

procedure TGB6119SN.AdvStringGrid3_Select_Pro;
var ws_gubuns : String;
begin
     Screen.Cursor := crHourGlass;
     StatusBar1.Panels.Items[1].Text := '';
     Statusbar1.Update;
     bbt_Prints.Enabled := False;
     bbt_Update.Enabled := False;

     AdvStringGrid3_Clear_Pro;

     iRowNum :=  Open_Data_F_GBRETMIT(Trim(pn_sempno.Caption),
                                      DeleteBar(Trim(pn_outdat.Caption)),
                                      DeleteBar(Trim(Panel25.Caption)));
     if iRowNum <= 0 then begin
        StatusBar1.Panels.Items[1].Text := '▶ 조회할 자료가 없습니다...[퇴직충당금 산정내역]';
        Screen.Cursor := crDefault;
        Exit;
     end;

     // 인사기본사항 검색 //
     //퇴직소득지급일
     pn_resnos.Caption := Copy(ADOQuery1.FieldByName('SSN').AsString,1,6) + ' - ' +
                          Copy(ADOQuery1.FieldByName('SSN').AsString,7,7);

     pn_addres.Caption := ADOQuery1.FieldByName('ADDR').AsString;

     pn_payday.Caption := Copy(ADOQuery1.FieldByName('MID_RET_DT').AsString,1,4) + '년 ' +
                          Copy(ADOQuery1.FieldByName('MID_RET_DT').AsString,5,2) + '월 ' +
                          Copy(ADOQuery1.FieldByName('MID_RET_DT').AsString,7,2) + '일 ';

     pn_frdate.Caption :=  Copy(ADOQuery1.FieldByName('IN_HOSPI_DT').AsString,1,4) + '년 ' +
                           Copy(ADOQuery1.FieldByName('IN_HOSPI_DT').AsString,5,2) + '월 ' +
                           Copy(ADOQuery1.FieldByName('IN_HOSPI_DT').AsString,7,2) + '일 부터';
     pn_todate.Caption :=  Copy(ADOQuery1.FieldByName('ADJMT_DT').AsString,1,4) + '년 ' +
                           Copy(ADOQuery1.FieldByName('ADJMT_DT').AsString,5,2) + '월 ' +
                           Copy(ADOQuery1.FieldByName('ADJMT_DT').AsString,7,2) + '일 까지';

     pn_inpdat1.Caption :=  Copy(ADOQuery1.FieldByName('IN_HOSPI_DT').AsString,1,4) + '.' +
                            Copy(ADOQuery1.FieldByName('IN_HOSPI_DT').AsString,5,2) + '.' +
                            Copy(ADOQuery1.FieldByName('IN_HOSPI_DT').AsString,7,2) ;
     pn_outdat1.Caption :=   Copy(ADOQuery1.FieldByName('MID_RET_DT').AsString,1,4) + '. ' +
                             Copy(ADOQuery1.FieldByName('MID_RET_DT').AsString,5,2) + '. ' +
                             Copy(ADOQuery1.FieldByName('MID_RET_DT').AsString,7,2);

     //퇴직수당
     ne_14.Value := ADOQuery1.FieldByName('RET_ALW').AsInteger;
     //퇴직보험료
     ne_15.Value := ADOQuery1.FieldByName('RINSU_MONY').AsInteger;
     //계
     ne_16.Value := ADOQuery1.FieldByName('RET_ALW').AsInteger + ADOQuery1.FieldByName('RET_MONY').AsInteger;

     //근속개월수
     ne_17.Value := ADOQuery1.FieldByName('ACCU_MON').AsInteger;
     ne_20.Value := ADOQuery1.FieldByName('ACCU_RET_M3_YR').AsInteger;
     //퇴직급여
     ne_21.Value := ADOQuery1.FieldByName('RET_ALW').AsInteger + ADOQuery1.FieldByName('RET_MONY').AsInteger;
     ne_13.Value := ADOQuery1.FieldByName('RET_MONY').AsInteger;
     //퇴직소득공제
     ne_22.Value := (ADOQuery1.FieldByName('RET_INCM_D').AsInteger);
     //소득과세표준
     ne_23.Value := (ADOQuery1.FieldByName('RET_INCM_T').AsInteger);
     //연평균과세
     ne_24.Value := (ADOQuery1.FieldByName('AVR_TAXST').AsInteger);
     //연평균산출
     ne_25.Value := (ADOQuery1.FieldByName('EXP_WORKAT').AsInteger);
     //산출세액
     ne_26.Value := (ADOQuery1.FieldByName('COMPUT_TAX').AsInteger);
     //세액공제
     ne_27.Value := (ADOQuery1.FieldByName('TAXD').AsInteger);
     //경정세액
     ne_28.Value := (ADOQuery1.FieldByName('COMPUT_TAX').AsInteger - ADOQuery1.FieldByName('TAXD').AsInteger);
     //소득세
     ne_29.Value := (ADOQuery1.FieldByName('GATAX').AsInteger);
     //주민세
     ne_30.Value := (ADOQuery1.FieldByName('RES_TAX').AsInteger);
     //계
     ne_31.Value := (ADOQuery1.FieldByName('GATAX').AsInteger + ADOQuery1.FieldByName('RES_TAX').AsInteger);

    if ne_13.Value = 0 then
     begin
     ShowMessage('퇴직충당금 내역이 없습니다.');
     bbt_Prints.Enabled := False;
     Screen.Cursor := crDefault;
     Exit;
     end
    else
     begin
     bbt_Prints.Enabled := True;
     StatusBar1.Panels.Items[1].Text := '▶ 해당자료가 조회 되었습니다...[퇴직충당금 내역]';
     end;
     Screen.Cursor := crDefault;
end;

Function TGB6119SN.CDSet1_Open_Procedure(ID,RET_DT,ADJMT_DT,PY_DT : String) : Integer;
var
  iResult : Integer;
begin
    iResult := -1;
      with CDSet1 do
      begin
        Sql.Clear;
        Sql.Add(' SELECT * FROM GBRETDTT_CH                       ');
        Sql.Add('  WHERE ID = ' + '''' + Trim(ID) + '''           ');
        Sql.Add('    AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
        if Trim(PY_DT) <> '' then
        Sql.Add('    AND  PY_YM = ' + '''' + Trim(PY_DT) + ''' ');
        Open;
        if RecordCount > 0 then iResult := 1
      end;
      Result := iResult;
end;

Function TGB6119SN.F_GunTea_One_Year(ID,RET_DT,ADJMT_DT : String) : Integer;
var
  iResult : Integer;
begin
  iResult := -1;
  with ADOQuery2 do
  begin
    Sql.Clear;
    Sql.Add(' SELECT ACCU_RET_M3_YR FROM GBRETMIT ');
    Sql.Add('  WHERE ID = ' + '''' + Trim(ID) + ''' ');
//    Sql.Add('    AND  MID_RET_DT = ' + '''' + Trim(RET_DT) + ''' ');
    Sql.Add('    AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
    Open;
    if Fields[0].AsInteger >= 1 then iResult := 1;
  end;
  Result := iResult;
end;

Procedure TGB6119SN.Open_GBMOSALT(ID,PY_DT,ADJMT_DT,RET_DT : String);
begin
   with ADOQuery1 do
   begin
   Sql.Clear;
   {SQl.Add('  SELECT  *                                                                                         ');
   SQl.Add('         ,(PYMT_BON )             N_PYMT_BON                                    /*기본급         */ ');
   SQl.Add('         ,LTERM_ALW   N_LTERM_ALW                                               /*장기근속수당   */ ');
   SQl.Add('         ,DUTY_ALW    N_DUTY_ALW                                                /*직제수당       */ ');
   SQl.Add('         ,OTH5_ALW    N_OTH5_ALW                                                /*장애인진료수당 */ ');
   SQl.Add('         ,HOLI_ALW    N_HOLI_ALW                                                /*휴일수당       */ ');
   SQl.Add('         ,OT_ALW      N_OT_ALW                                                  /*시간외수당     */ ');
   SQl.Add('         ,FAMLY_ALW   N_FAMLY_ALW                                               /*가족수당       */ ');
   SQl.Add('         ,case when  (PY_DT >= ' + '''' + Trim(PY_DT)  + '''                                        ');
   SQl.Add('                 and  PY_DT <= ' + '''' + Trim(PY_DT)  + ''')                                       ');
   SQl.Add('                 and  (PY_DT =''20190905'') then (BNS +OTHER_PY2) else                              ');
   SQl.Add('                    BNS   end N_BNS                                             /*성과수당       */ ');
   SQl.Add('         ,(isnull(SPC_BNS,0)+isnull(WFARE_ALW,0))      N_SPC_BNS                /*선택적복지수당 */ ');
   SQl.Add('         ,(isnull(NPEN_DCSN,0)+isnull(NOREST_ALW,0) )  N_NPEN_DCSN              /*연월차수당     */ ');
   SQl.Add('         ,TVAC_BON  N_TVAC_BON                                                  /*효도휴가비     */ ');
   SQl.Add('         ,INCENTIVE N_INCENTIVE                                                 /*격려금2020.01.14*/ ');
   SQl.Add('         ,*                                            ');
   SQl.Add('FROM GBMOSALT                                      ');
   Sql.Add('  WHERE ID = ' + '''' + Trim(ID) + ''' ');
   if Trim(RET_DT) <> '' then
   Sql.Add('    AND  PY_DT = ' + '''' + Trim(PY_DT) + ''' ');
   }
   SQl.Add('  SELECT  A.*                                                                                                                   ');
   SQl.Add('         ,isnull(A.PYMT_BON  ,0) + isnull(B.PYMT_BON  ,0)  N_PYMT_BON                                    /*기본급         */    ');
   SQl.Add('         ,isnull(A.LTERM_ALW ,0)                           N_LTERM_ALW                                   /*장기근속수당   */    ');
   SQl.Add('         ,isnull(A.DUTY_ALW  ,0) + isnull(B.DUTY_ALW  ,0)  N_DUTY_ALW                                    /*직책수당       */    ');
   SQl.Add('         ,isnull(A.OTH5_ALW  ,0) + isnull(B.OTH5_ALW  ,0)  N_OTH5_ALW                                    /*장애인진료수당 */    ');
   SQl.Add('         ,isnull(A.HOLI_ALW  ,0) + isnull(B.HOLI_ALW  ,0)  N_HOLI_ALW                                    /*휴일수당       */    ');
   SQl.Add('         ,isnull(A.OT_ALW    ,0) + isnull(B.OT_ALW    ,0)  N_OT_ALW                                      /*시간외수당     */    ');
   SQl.Add('         ,isnull(A.FAMLY_ALW ,0) + isnull(B.FAMLY_ALW ,0)  N_FAMLY_ALW                                   /*가족수당       */    ');
   SQl.Add('         ,case when (A.PY_DT >= ' + '''' + Trim(PY_DT)  + '''                                                                   ');
   SQl.Add('               and   A.PY_DT <= ' + '''' + Trim(PY_DT)  + ''')                                                                  ');
   SQl.Add('               and  (A.PY_DT =''20190905'') then (isnull(A.BNS,0) +isnull(A.OTHER_PY2,0))                                       ');
   SQl.Add('               else                                                                                                             ');
   SQl.Add('               isnull(A.BNS   ,0) + isnull(B.BNS       ,0)    end N_BNS                                  /*성과수당       */    ');
   //SQl.Add('         ,(isnull(A.SPC_BNS   ,0) + isnull(A.WFARE_ALW ,0) + isnull(B.WFARE_ALW ,0))       N_SPC_BNS     /*선택적복지수당 */    ');
   SQl.Add('         ,(isnull(A.SPC_BNS   ,0) + isnull(A.WFARE_ALW ,0) + isnull(A.SELF_DEVELOP ,0) + isnull(B.WFARE_ALW ,0))       N_SPC_BNS     /*선택적복지수당 */    '); //2025.01.15 선택적복지수당 + 자기개발비 총무팀 김수민 선생님
   SQl.Add('         ,(isnull(A.NPEN_DCSN ,0) + isnull(A.NOREST_ALW,0) + isnull(B.NOREST_ALW,0))       N_NPEN_DCSN   /*연월차수당     */    ');
   //SQl.Add('         ,isnull(A.TVAC_BON   ,0) + isnull(B.TVAC_BON  ,0) N_TVAC_BON                                    /*효도휴가비     */    ');
   SQl.Add('         ,isnull(A.TVAC_BON   ,0) + isnull(A.BNS_ALW  ,0) + isnull(B.TVAC_BON  ,0) N_TVAC_BON            /*효도휴가비     */    ');   //2025.01.15 효도휴가비 + 상여수당 총무팀 김수민 선생님 요청
   SQl.Add('         ,isnull(A.INCENTIVE  ,0) + isnull(B.INCENTIVE ,0) N_INCENTIVE                                   /*격려금         */    ');
   SQl.Add('         ,isnull(A.MNTR_ALW  ,0)  + isnull(B.MNTR_ALW ,0)  N_MNTR_ALW                                    /*출납수당       */    ');  // 2021.12.29 출납수당 추가...김은성샘 요청..
   //SQl.Add('         ,isnull(A.SELF_DEVELOP  ,0) + isnull(B.SELF_DEVELOP ,0) N_SELF_DEVELOP                          /*자기개발비     */    '); // 2023.11. 자기개발비 추가...김수민쌤 요청...
   SQl.Add(' FROM  GBMOSALT A, GBCAMOSALT B               ');
   SQl.Add(' WHERE A.ID   = ' + '''' + Trim(ID) + '''     ');
   SQl.Add('     AND A.PY_DT *= B.PY_DT                   ');
   SQl.Add('     AND A.ID    *= B.ID                      ');
    if Trim(RET_DT) <> '' then
    SQl.Add('   AND A.PY_DT = ' + '''' + Trim(PY_DT) + ''' ');

      Open;
   end;
end;

Procedure TGB6119SN.Open_BNS_GBMOSALT(ID,PY_DT,ADJMT_DT,RET_DT : String);
var
   RET_FDTE : String;
begin
   RET_FDTE := '';
   RET_FDTE := Get_Pay_Befor_Year(RET_DT);
   with ADOQuery1 do
   begin
      Sql.Clear;
      {  의사직 상관 없이 처리하게 변경 by 이인재
      if (Trim(Jobtype_cd.Caption) <> '16') and (Trim(Jobtype_cd.Caption) <> '97') then}
      if (Trim(Jobtype_cd.Caption) <> '97') then
      begin
         Sql.Clear;
         Sql.Add('  SELECT  SUM(BNS)        BNS,                      /* 상여금           */            ');
         Sql.Add('          SUM(NOREST_ALW) NOREST_ALW,               /* 연월차수당       */            ');
         Sql.Add('          SUM(SPC_BNS)    SPC_BNS,                  /* 특별상여금       */            ');
         Sql.Add('          SUM(PTRAIN_MN)  PTRAIN_MN,                /* 체력단련비       */            ');
         Sql.Add('          SUM(ATT_ALW)    ATT_ALW,                  /* 정근수당         */            ');
         Sql.Add('          SUM(NPEN_DCSN)  NPEN_DCSN,                /* 대민지원         */            ');
         Sql.Add('          SUM(FX_EDU_S)   FX_EDU_S,                 /* 정액교육지원비   */            ');
         Sql.Add('          SUM(TEXT_RSRCH) TEXT_RSRCH,               /* 교재연구비       */            ');
         Sql.Add('          SUM(OTH1_ALW)   OTH1_ALW,                 /* 대민업무지원비   */            ');
         Sql.Add('          SUM(TVAC_BON)   TVAC_BON,                 /* 명절휴가비 */                  ');
         Sql.Add('          SUM(STVAC_BON)  STVAC_BON                 /* 여름휴가비 */                  ');
         Sql.Add('   FROM (                                                                             ');
         Sql.Add('          SELECT  SUM(isnull(A.BNS,0) + isnull(A.INCNTIV,0))         BNS,        /* 상여금     */                  ');
         Sql.Add('                  SUM(isnull(A.NOREST_ALW,0))                        NOREST_ALW, /* 연월차수당 */                  ');
         Sql.Add('                  SUM(isnull(A.SPC_BNS,0)+isnull(A.WFARE_ALW,0))     SPC_BNS,    /* 특별상여금 */                  ');
         Sql.Add('                  SUM(isnull(A.PTRAIN_MN,0))                         PTRAIN_MN,  /* 체력단련비 */                  ');
         Sql.Add('                  SUM(isnull(A.ATT_ALW,0))                           ATT_ALW,    /* 정근수당   */                  ');
         Sql.Add('                  SUM(isnull(A.NPEN_DCSN,0))                         NPEN_DCSN,  /* 대민지원   */                  ');
         Sql.Add('                  SUM(isnull(A.FX_EDU_S,0))                          FX_EDU_S,   /* 대민지원   */                  ');
         Sql.Add('                  SUM(isnull(A.TEXT_RSRCH,0))                        TEXT_RSRCH, /* 대민지원   */                  ');
         Sql.Add('                  SUM(isnull(A.OTH1_ALW,0))                          OTH1_ALW,   /* 대민지원   */                  ');
         Sql.Add('                  SUM(isnull(A.TVAC_BON,0))                          TVAC_BON,   /* 명절휴가비 */                  ');
         Sql.Add('                  SUM(isnull(A.STVAC_BON,0))                         STVAC_BON   /* 여름휴가비 */                  ');
         Sql.Add('            FROM  GBMOSALT  A                                                         ');
         Sql.Add('           WHERE  A.ID       = ' + '''' + Trim(ID) + '''                              ');
         if {(Trim(Jobtype_cd.Caption) <> '16') and }(Trim(Jobtype_cd.Caption) <> '97') then
         begin
            Sql.Add('           AND  A.PY_DT <> ''20050228''                                            ');
            Sql.Add('           AND  PY_DT > ' + '''' + Trim(RET_FDTE) + '''  AND PY_DT <= ' + '''' + Trim(RET_DT) + ''' ');
         end;
         Sql.Add('           GROUP BY A.ID                   ');
         if (Trim(Jobtype_cd.Caption) <> '16') and (Trim(Jobtype_cd.Caption) <> '97') then
         begin
            sql.add('        UNION ALL                                                                  ');
            Sql.Add('       SELECT   0                BNS,           /* 상여금     */                   ');
            Sql.Add('                0                NOREST_ALW,    /* 연월차수당 */                   ');
            Sql.Add('                0                SPC_BNS,       /* 특별상여금 */                   ');
            Sql.Add('                0                PTRAIN_MN,     /* 체력단련비 */                   ');
            Sql.Add('                0                ATT_ALW,       /* 정근수당   */                   ');
            Sql.Add('               SUM(isnull(A.NPEN_DCSN,0))  NPEN_DCSN,     /* 대민지원   */                   ');
            Sql.Add('               SUM(isnull(A.FX_EDU_S,0))   FX_EDU_S,      /* 대민지원   */                   ');
            Sql.Add('               SUM(isnull(A.TEXT_RSRCH,0)) TEXT_RSRCH,    /* 대민지원   */                   ');
            Sql.Add('               SUM(isnull(A.OTH1_ALW,0))   OTH1_ALW,      /* 대민지원   */                   ');
            Sql.Add('               0                 TVAC_BON,      /* 명절휴가비 */                   ');
            Sql.Add('               0                 STVAC_BON      /* 명절휴가비 */                   ');
            Sql.Add('         FROM GBMOSALT  A                                                          ');
            Sql.Add('        WHERE A.ID       = ' + '''' + Trim(ID) + '''                               ');
            Sql.Add('          AND A.PY_DT    = ''20050228''                                            ');
            Sql.Add('          AND PY_DT > ' + '''' + Trim(RET_FDTE) + '''  AND PY_DT <= ' + '''' + Trim(RET_DT) + ''' ');
            Sql.Add('        GROUP BY A.ID                   ');
         end;
         sql.add('             UNION ALL                                                                ');
         Sql.Add('            SELECT  SUM(isnull(A.BNS,0))           BNS,                /* 상여금     */         ');
         Sql.Add('                    0                    NOREST_ALW,         /* 연월차수당 */         ');
         Sql.Add('                    SUM(isnull(A.SPC_BNS,0))       SPC_BNS,            /* 특별상여금 */         ');
         Sql.Add('                    SUM(isnull(A.PTRAIN_MN,0))     PTRAIN_MN,          /* 체력단련비 */         ');
         Sql.Add('                    SUM(isnull(A.ATT_ALW,0))       ATT_ALW,            /* 정근수당   */         ');
         Sql.Add('                    0                    NPEN_DCSN,          /* 대민지원   */         ');
         Sql.Add('                    0                    FX_EDU_S,           /* 대민지원   */         ');
         Sql.Add('                    0                    TEXT_RSRCH,         /* 대민지원   */         ');
         Sql.Add('                    0                    OTH1_ALW,           /* 대민지원   */         ');
         Sql.Add('                    SUM(isnull(A.TVAC_BON,0))      TVAC_BON,            /* 명절휴가비 */         ');
         Sql.Add('                    SUM(isnull(A.STVAC_BON,0))     STVAC_BON           /* 명절휴가비 */         ');
         Sql.Add('             FROM  GBMOSALT_BNS  A                                                    ');
         Sql.Add('             WHERE  A.ID       = ' + '''' + Trim(ID) + '''                            ');
         Sql.Add('             GROUP BY A.ID                                                            ');
         Sql.Add('             ) A                                                                      ');
      end
      else
      begin
         if (F_GunTea_One_Year(ID,RET_DT,ADJMT_DT) < 0) then
         begin
             Sql.Clear;
             Sql.Add('  SELECT  SUM(BNS)            BNS,                     /* 상여금     */ ');
             Sql.Add('          SUM(NOREST_ALW)     NOREST_ALW,              /* 연월차수당 */ ');
             Sql.Add('          SUM(SPC_BNS)        SPC_BNS,                 /* 특별상여금 */ ');
             Sql.Add('          SUM(PTRAIN_MN)      PTRAIN_MN,               /* 체력단련비 */ ');
             Sql.Add('          SUM(ATT_ALW)        ATT_ALW,                 /* 정근수당   */ ');
             Sql.Add('          SUM(NPEN_DCSN)      NPEN_DCSN,               /* 대민지원   */ ');
             Sql.Add('          SUM(FX_EDU_S)       FX_EDU_S,                /* 대민지원   */ ');
             Sql.Add('          SUM(TEXT_RSRCH)     TEXT_RSRCH,              /* 대민지원   */ ');
             Sql.Add('          SUM(OTH1_ALW)       OTH1_ALW,                /* 대민지원   */ ');
             Sql.Add('          SUM(TVAC_BON)       TVAC_BON,                /* 명절휴가비 */ ');
             Sql.Add('          SUM(STVAC_BON)      STVAC_BON                 /* 명절휴가비 */ ');
             Sql.Add('   FROM (                                                               ');
             Sql.Add('          SELECT  SUM(isnull(A.BNS,0) + isnull(A.INCNTIV,0))    BNS,         /* 상여금     */ ');
             Sql.Add('                  SUM(isnull(A.NOREST_ALW,0))                   NOREST_ALW,  /* 연월차수당 */ ');
             Sql.Add('                  SUM(isnull(A.SPC_BNS,0)isnull(A.WFARE_ALW,0)) SPC_BNS,     /* 특별상여금 */ ');
             Sql.Add('                  SUM(isnull(A.PTRAIN_MN,0))                    PTRAIN_MN,   /* 체력단련비 */ ');
             Sql.Add('                  SUM(isnull(A.ATT_ALW,0))                      ATT_ALW,     /* 정근수당   */ ');
             Sql.Add('                  SUM(isnull(A.NPEN_DCSN,0))                    NPEN_DCSN,   /* 대민지원   */ ');
             Sql.Add('                  SUM(isnull(A.FX_EDU_S,0))                     FX_EDU_S,    /* 대민지원   */ ');
             Sql.Add('                  SUM(isnull(A.TEXT_RSRCH,0))                   TEXT_RSRCH,  /* 대민지원   */ ');
             Sql.Add('                  SUM(isnull(A.OTH1_ALW,0))                     OTH1_ALW,    /* 대민지원   */ ');
             Sql.Add('                  SUM(isnull(A.TVAC_BON,0))                     TVAC_BON,    /* 명절휴가비 */ ');
             Sql.Add('                  SUM(isnull(A.STVAC_BON,0))                    STVAC_BON     /* 명절휴가비 */ ');
             Sql.Add('            FROM  GBMOSALT  A                                           ');
             Sql.Add('           WHERE  A.ID       = ' + '''' + Trim(ID) + '''        ');
             if (Trim(Jobtype_cd.Caption) <> '16') and (Trim(Jobtype_cd.Caption) <> '97') then
             begin
                Sql.Add('           AND  A.PY_DT <> ''20050228''                               ');
                Sql.Add('           AND  PY_DT > ' + '''' + Trim(RET_FDTE) + '''  AND PY_DT <= ' + '''' + Trim(RET_DT) + ''' ');
             end;
             Sql.Add('           GROUP BY A.ID                                                ');
             if (Trim(Jobtype_cd.Caption) <> '16') and (Trim(Jobtype_cd.Caption) <> '97') then
             begin
                 sql.add('         UNION ALL                                               ');
                 Sql.Add('        SELECT   0                BNS,         /* 상여금     */  ');
                 Sql.Add('                 0                NOREST_ALW,  /* 연월차수당 */  ');
                 Sql.Add('                 0                SPC_BNS,     /* 특별상여금 */  ');
                 Sql.Add('                 0                PTRAIN_MN,   /* 체력단련비 */  ');
                 Sql.Add('                 0                ATT_ALW,     /* 정근수당   */  ');
                 Sql.Add('                SUM(isnull(A.NPEN_DCSN,0))  NPEN_DCSN,   /* 대민지원   */  ');
                 Sql.Add('                SUM(isnull(A.FX_EDU_S,0))   FX_EDU_S,    /* 대민지원   */  ');
                 Sql.Add('                SUM(isnull(A.TEXT_RSRCH,0)) TEXT_RSRCH,  /* 대민지원   */  ');
                 Sql.Add('                SUM(isnull(A.OTH1_ALW,0))   OTH1_ALW,    /* 대민지원   */  ');
                 Sql.Add('                0                 TVAC_BON,    /* 명절휴가비 */  ');
                 Sql.Add('                0                 STVAC_BON    /* 명절휴가비 */  ');
                 Sql.Add('          FROM  GBMOSALT  A                                      ');
                 Sql.Add('         WHERE  A.ID       = ' + '''' + Trim(ID) + '''           ');
                 Sql.Add('           AND  A.PY_DT = ''20050228''                           ');
                 Sql.Add('         GROUP BY A.ID                                           ');
             end;
             sql.add('             UNION ALL                                               ');
             Sql.Add('            SELECT  SUM(isnull(A.BNS,0))        BNS,         /* 상여금     */  ');
             Sql.Add('                    0                           NOREST_ALW,  /* 연월차수당 */  ');
             Sql.Add('                    SUM(isnull(A.SPC_BNS,0))    SPC_BNS,     /* 특별상여금 */  ');
             Sql.Add('                    SUM(isnull(A.PTRAIN_MN,0))  PTRAIN_MN,   /* 체력단련비 */  ');
             Sql.Add('                    SUM(isnull(A.ATT_ALW,0))    ATT_ALW,     /* 정근수당   */  ');
             Sql.Add('                    0                           NPEN_DCSN,   /* 대민지원   */  ');
             Sql.Add('                    0                           FX_EDU_S,    /* 대민지원   */  ');
             Sql.Add('                    0                           TEXT_RSRCH,  /* 대민지원   */  ');
             Sql.Add('                    0                           OTH1_ALW,    /* 대민지원   */  ');
             Sql.Add('                    SUM(isnull(A.TVAC_BON,0))   TVAC_BON,     /* 명절휴가비 */  ');
             Sql.Add('                    SUM(isnull(A.STVAC_BON,0))  STVAC_BON     /* 명절휴가비 */  ');
             Sql.Add('             FROM  GBMOSALT_BNS  A                                   ');
             Sql.Add('             WHERE  A.ID       = ' + '''' + Trim(ID) + '''           ');
             Sql.Add('             GROUP BY A.ID                                           ');
             Sql.Add('             ) A                                                     ');
         end
         else
         begin
            Sql.Add(' SELECT SUM(PYMT_BON    )  PYMT_BON    ,                               ');
            Sql.Add('        SUM(TRT_ALW     )  TRT_ALW     ,                               ');
            Sql.Add('        SUM(PRTRT_ALW   )  PRTRT_ALW   ,                               ');
            Sql.Add('        SUM(DNGR_ALW    )  DNGR_ALW    ,                               ');
            Sql.Add('        SUM(MEAL_SPRT_M )  MEAL_SPRT_M ,                               ');
            Sql.Add('        SUM(LVSPRT_ALW  )  LVSPRT_ALW  ,                               ');
            Sql.Add('        SUM(TECH_ALW    )  TECH_ALW    ,                               ');
            Sql.Add(' 	     SUM(MNTR_ALW    )  MNTR_ALW    ,                               ');
            Sql.Add('        SUM(TRAF_SPRT_M )  TRAF_SPRT_M ,                               ');
            Sql.Add('        SUM(BNS         )  BNS         ,                               ');
            Sql.Add('        SUM(SPC_BNS     )  SPC_BNS     ,                               ');
            Sql.Add('        SUM(ATT_ALW     )  ATT_ALW     ,                               ');
            Sql.Add('        SUM(TVAC_BON    )  TVAC_BON    ,                               ');
            Sql.Add('        SUM(STVAC_BON   )  STVAC_BON   ,                               ');
            Sql.Add('        SUM(PTRAIN_MN   )  PTRAIN_MN   ,                               ');
            Sql.Add('        SUM(OTH1_ALW    )  OTH1_ALW    ,                               ');
            Sql.Add('        SUM(FX_EDU_S    )  FX_EDU_S    ,                               ');
            Sql.Add('        SUM(TEXT_RSRCH  )  TEXT_RSRCH  ,                               ');
            Sql.Add('        SUM(NPEN_DCSN   )  NPEN_DCSN   ,             /* 대민지원   */  ');
            Sql.Add('        SUM(NOREST_ALW  )  NOREST_ALW                                  ');
            Sql.Add('   FROM (                                                              ');
            Sql.Add('           SELECT SUM(ISNULL(PYMT_BON    ,0))  PYMT_BON               ,');
            Sql.Add('                  SUM(ISNULL(TRT_ALW     ,0))  TRT_ALW                ,');
            Sql.Add('                  SUM(ISNULL(PRTRT_ALW   ,0))  PRTRT_ALW              ,');
            Sql.Add('                  SUM(ISNULL(DNGR_ALW    ,0))  DNGR_ALW               ,');
            Sql.Add('                  SUM(ISNULL(MEAL_SPRT_M ,0))  MEAL_SPRT_M            ,');
            Sql.Add('                  SUM(ISNULL(LVSPRT_ALW  ,0))  LVSPRT_ALW             ,');
            Sql.Add('                  SUM(ISNULL(TECH_ALW    ,0))  TECH_ALW               ,');
            Sql.Add('           	     SUM(ISNULL(MNTR_ALW    ,0))  MNTR_ALW               ,');
            Sql.Add('                  SUM(ISNULL(TRAF_SPRT_M ,0))  TRAF_SPRT_M            ,');
            Sql.Add('                  SUM(ISNULL(BNS         ,0))  BNS                    ,');
            Sql.Add('                  SUM(ISNULL(SPC_BNS     ,0))  SPC_BNS                ,');
            Sql.Add('                  SUM(ISNULL(ATT_ALW     ,0))  ATT_ALW                ,');
            Sql.Add('                  SUM(ISNULL(TVAC_BON    ,0))  TVAC_BON               ,');
            Sql.Add('                  SUM(ISNULL(STVAC_BON   ,0))  STVAC_BON              ,');
            Sql.Add('                  SUM(ISNULL(PTRAIN_MN   ,0))  PTRAIN_MN              ,');
            Sql.Add('                  SUM(ISNULL(OTH1_ALW    ,0))  OTH1_ALW               ,');
            Sql.Add('                  0                            FX_EDU_S               ,');
            Sql.Add('                  0                            TEXT_RSRCH             ,');
            Sql.Add('                  0                            NPEN_DCSN, /* 대민지원   */  ');
            Sql.Add('                  0                            NOREST_ALW              ');
            Sql.Add('             FROM GBMOSALT_BASIC                                       ');
            if (Trim(Jobtype_cd.Caption) <> '') then
            begin
               Sql.Add('         WHERE JOBTYPE_CD = ' + '''' + Trim(Jobtype_cd.Caption) + ''' ');
               Sql.Add('           AND POSRK_CD   = ' + '''' + Trim(POSRK_CD.Caption)   + ''' ');
            end;
            Sql.Add('           UNION ALL                                                    ');
            Sql.Add('           SELECT 0                         PYMT_BON,                   ');
            Sql.Add('                  0                         TRT_ALW,                    ');
            Sql.Add('                  0                         PRTRT_ALW,                  ');
            Sql.Add('                  0                         DNGR_ALW,                   ');
            Sql.Add('                  0                         MEAL_SPRT_M,                ');
            Sql.Add('                  0                         LVSPRT_ALW,                 ');
            Sql.Add('                  0                         TECH_ALW,                   ');
            Sql.Add('           	     0                         MNTR_ALW,                   ');
            Sql.Add('                  0                         TRAF_SPRT_M,                ');
            Sql.Add('                  0                         BNS,                        ');
            Sql.Add('                  0                         SPC_BNS,                    ');
            Sql.Add('                  0                         ATT_ALW,                    ');
            Sql.Add('                  0                         TVAC_BON,                   ');
            Sql.Add('                  0                         STVAC_BON,                  ');
            Sql.Add('                  0                         PTRAIN_MN,                  ');
            Sql.Add('                  0                         OTH1_ALW,                   ');
            Sql.Add('                  0                         FX_EDU_S,                   ');
            Sql.Add('                  0                         TEXT_RSRCH,                 ');
            Sql.Add('                  0                         NPEN_DCSN,                  ');
            Sql.Add('                  SUM(ISNULL(NOREST_ALW,0)) NOREST_ALW                  ');
            Sql.Add('             FROM GBMOSALT                                              ');
            Sql.Add('            WHERE ID       = ' + '''' + Trim(ID) + '''                  ');
            Sql.Add('              AND PY_DT    > ' + '''' + Trim(RET_FDTE) + '''  AND PY_DT <= ' + '''' + Trim(RET_DT) + ''' ');
            Sql.Add('            GROUP BY ID   ) A                                           ');
         end;
      end;
      Memo1.text := ADOQuery1.Sql.Text;
      Open;
   end;
end;

Function TGB6119SN.Delete_GBRETDTT_CH(ID,RET_DT,ADJMT_DT : String) : Integer;
var
  iResult : Integer;
begin
  iResult := 0;
  Try
      with ADOQuery1 do
      begin
        Sql.Clear;
        Sql.Add(' DELETE FROM GBRETDTT_CH ');
        Sql.Add('  WHERE ID = ' + '''' + Trim(ID) + ''' ');
        Sql.Add('    AND  RET_DT = ' + '''' + Trim(RET_DT) + ''' ');
        Sql.Add('    AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');

        ExecSql;
      end;
  Except
   on E: Exception  do begin
      iResult := -1;
   end;
  end;
  Result := iResult;
end;

procedure TGB6119SN.CDDataSet_GB6220RN_CDSet1_Open_Procedure(ID, ADJMT : String);
begin
  with GB6220RN.CDSet1 do
  begin
     SQL.Clear;
     Sql.Add(' SELECT A.*,                                        ');
     Sql.Add('             C.*,                                   ');
     Sql.Add('             COST_UNT_NAME,                         ');
     Sql.Add('             JOBTYPE_NAME,                          ');
     Sql.Add('             POSRK_NAME                             ');
     Sql.Add('        FROM GBRETIRT_CH A,                         ');
     Sql.Add('             GAINSAMT_VIEW B,                       ');
     Sql.Add('        (SELECT *                                   ');
     Sql.Add('           FROM GBRETDTT_CH                         ');
     Sql.Add('          WHERE ID = ''' + Trim(ID) + '''           ');
     Sql.Add('            AND ADJMT_DT = ' + '''' + Trim(ADJMT) + ''' ');
     Sql.Add('        )C                                          ');
     Sql.Add('  WHERE A.ID = ''' + Trim(ID) + '''                 ');
     Sql.Add('    AND A.ID = B.ID                                 ');
     Sql.Add('    AND A.ADJMT_DT   = ' + '''' + Trim(ADJMT) + ''' ');
     Sql.Add('  ORDER BY PY_YM  DESC                              ');
     Open;
   end;
end;

procedure TGB6119SN.CDDataSet_GB6220RN_Procedure(ID,ADJMT : String);
begin
  with ADOQuery1 do
  begin
    Sql.Clear;
    Sql.Add('SELECT A.*,                                       ');
    Sql.Add('       COST_UNT_NAME,                             ');
    Sql.Add('       JOBTYPE_NAME,                              ');
    Sql.Add('       POSRK_NAME                                 ');
    Sql.Add('     ,(E.KOR_NM+'''' +D.PY_BOOK_1) PY_BOOK_1      ');
    Sql.Add('  FROM GBRETIRT_CH A,                             ');
    Sql.Add('       GAINSAMT_VIEW B                            ');
    Sql.Add('      ,GBSALBCT D  ,GBCCODET  E                   ');
    Sql.Add(' WHERE A.ID = ' + '''' + Trim(ID) + '''           ');
    Sql.Add('   AND A.ID = B.ID                                ');
    Sql.Add('   AND ADJMT_DT = ' + '''' + (Trim(ADJMT)) + '''  ');
    Sql.Add('   AND D.PY_BNK_CD1 *=E.SMAGRP_CD                  ');
    Sql.Add('   AND E.LARGRP_CD  =''C''                        ');
    Sql.Add('   AND A.ID = D.ID                                ');

    Open;
  end;
end;

Function TGB6119SN.F_Return_Bo(ID : String) : Integer;
var
  iResult : Integer;
begin
  iResult := 0;
  with ADOQuery2 do
  begin
    Sql.Clear;
    Sql.Add(' SELECT WOBO_MN FROM GBSALBCT ');
    Sql.Add('  WHERE ID = ' + '''' + Trim(ID) + ''' ');
    Open;
    iResult := Fields[0].AsInteger;
  end;
  Result := iResult;
end;

procedure TGB6119SN.Procedure_Auto_GBMOSALT_Create(ID,PY_DT,ADJMT_DT,RET_DT : String);
var
  i,nTemp : Integer;
  sMonth : String;
begin
  nTemp := 0;
  sMonth := '';
  sMonth := PY_DT ;
  For i := 0 to 2 do
  begin
    if i > 0 then
    sMonth := Get_Pay_Before_Month(sMonth + '01');
    sMonth := Copy(sMonth,1,6);
    Open_GBMOSALT(ID,sMonth,ADJMT_DT,RET_DT);
    if CDSet1.Locate('ID;ADJMT_DT;RET_DT;PY_YM', VarArrayOf([ID,
                                                             ADJMT_DT,
                                                             RET_DT,
                                                             sMonth]),
                                                              [loPartialKey])  then
      CDSet1.Edit
    else
      CDSet1.Append;
    CDSet1.FieldByName('ID').AsString := ID;
    CDSet1.FieldByName('ADJMT_DT').AsString := ADJMT_DT;
    CDSet1.FieldByName('RET_DT').AsString := RET_DT;
    CDSet1.FieldByName('PY_YM').AsString := sMonth;                                                                                               //2013.10.22 장기근속수당 본봉에 포함
    CDSet1.FieldByName('BASIC_PY').AsInteger      := CDSet1.FieldByName('BASIC_PY').AsInteger      +  ADOQuery1.FieldByName('PYMT_BON').AsInteger  +  ADOQuery1.FieldByName('LTERM_ALW').AsInteger;
    CDSet1.FieldByName('DUTY_ALW').AsInteger      := CDSet1.FieldByName('DUTY_ALW').AsInteger      +  ADOQuery1.FieldByName('DUTY_ALW').AsInteger;
    CDSet1.FieldByName('JOB_ALW').AsInteger       := CDSet1.FieldByName('JOB_ALW').AsInteger       +  ADOQuery1.FieldByName('JOB_ALW').AsInteger;
    CDSet1.FieldByName('TECH_ALW').AsInteger      := CDSet1.FieldByName('TECH_ALW').AsInteger      +  ADOQuery1.FieldByName('TECH_ALW').AsInteger;
    CDSet1.FieldByName('SPEC_ALW').AsInteger      := CDSet1.FieldByName('SPEC_ALW').AsInteger      +  ADOQuery1.FieldByName('SPEC_ALW').AsInteger;
    CDSet1.FieldByName('DNGR_ALW').AsInteger      := CDSet1.FieldByName('DNGR_ALW').AsInteger      +  ADOQuery1.FieldByName('DNGR_ALW').AsInteger;
    CDSet1.FieldByName('TRAF_SPRT_M').AsInteger   := CDSet1.FieldByName('TRAF_SPRT_M').AsInteger   +  ADOQuery1.FieldByName('TRAF_SPRT_M').AsInteger;
    CDSet1.FieldByName('TRT_ALW').AsInteger       := CDSet1.FieldByName('TRT_ALW').AsInteger       +  ADOQuery1.FieldByName('TRT_ALW').AsInteger;
    CDSet1.FieldByName('PRTRT_ALW').AsInteger     := CDSet1.FieldByName('PRTRT_ALW').AsInteger     +  ADOQuery1.FieldByName('PRTRT_ALW').AsInteger;
    CDSet1.FieldByName('MEAL_SPRT_M').AsInteger   := CDSet1.FieldByName('MEAL_SPRT_M').AsInteger   +  ADOQuery1.FieldByName('MEAL_SPRT_M').AsInteger;
    CDSet1.FieldByName('LVSPRT_ALW').AsInteger    := CDSet1.FieldByName('LVSPRT_ALW').AsInteger    +  ADOQuery1.FieldByName('LVSPRT_ALW').AsInteger;
    CDSet1.FieldByName('FXMN_ALW').AsInteger      := CDSet1.FieldByName('FXMN_ALW').AsInteger      +  ADOQuery1.FieldByName('FXMN_ALW').AsInteger;
    CDSet1.FieldByName('HOLI_ALW').AsInteger      := CDSet1.FieldByName('HOLI_ALW').AsInteger      +  ADOQuery1.FieldByName('HOLI_ALW').AsInteger;
    CDSet1.FieldByName('OT_ALW').AsInteger        := CDSet1.FieldByName('OT_ALW').AsInteger        +  ADOQuery1.FieldByName('OT_ALW').AsInteger;
    CDSet1.FieldByName('NGT_ALW').AsInteger       := CDSet1.FieldByName('NGT_ALW').AsInteger       +  ADOQuery1.FieldByName('NGT_ALW').AsInteger;
    CDSet1.FieldByName('MNTR_ALW').AsInteger      := CDSet1.FieldByName('MNTR_ALW').AsInteger      +  ADOQuery1.FieldByName('MNTR_ALW').AsInteger;
    CDSet1.FieldByName('AUDT_ALW').AsInteger      := CDSet1.FieldByName('AUDT_ALW').AsInteger      +  ADOQuery1.FieldByName('AUDT_ALW').AsInteger;
    CDSet1.FieldByName('NNGT_ALW').AsInteger      := CDSet1.FieldByName('NNGT_ALW').AsInteger      +  ADOQuery1.FieldByName('NNGT_ALW').AsInteger;
    CDSet1.FieldByName('COO_TRT_ALW').AsInteger   := CDSet1.FieldByName('COO_TRT_ALW').AsInteger   +  ADOQuery1.FieldByName('COO_TRT_ALW').AsInteger;
    if (((Trim(Jobtype_cd.Caption) = '16') or (Trim(Jobtype_cd.Caption) = '97'))
          and (F_GunTea_One_Year(ID,RET_DT,ADJMT_DT) > 0)) then  //전공의 보건수당
      CDSet1.FieldByName('OTH2_ALW').AsInteger    := CDSet1.FieldByName('OTH2_ALW').AsInteger   + F_Return_Bo(Trim(ID))
    else
      CDSet1.FieldByName('OTH2_ALW').AsInteger    := CDSet1.FieldByName('OTH2_ALW').AsInteger   + ADOQuery1.FieldByName('OTH2_ALW').AsInteger;

    CDSet1.FieldByName('OTH5_ALW').AsInteger      := CDSet1.FieldByName('OTH5_ALW').AsInteger   + ADOQuery1.FieldByName('OTH5_ALW').AsInteger;
    CDSet1.FieldByName('BNS_ALW').AsInteger       := CDSet1.FieldByName('BNS_ALW').AsInteger    + ADOQuery1.FieldByName('BNS_ALW').AsInteger;
    CDSet1.FieldByName('FAMLY_ALW').AsInteger     := CDSet1.FieldByName('FAMLY_ALW').AsInteger  + ADOQuery1.FieldByName('FAMLY_ALW').AsInteger;

    CDSet1.FieldByName('DWOO_ALW').AsInteger      := CDSet1.FieldByName('DWOO_ALW').AsInteger   + ADOQuery1.FieldByName('DWOO_ALW').AsInteger;

    CDSet1.FieldByName('PROF_RSRCH').AsInteger    := CDSet1.FieldByName('PROF_RSRCH').AsInteger + ADOQuery1.FieldByName('PROF_RSRCH').AsInteger;
    CDSet1.FieldByName('OTH_D_MN2').AsInteger     := CDSet1.FieldByName('OTH_D_MN2').AsInteger  + ADOQuery1.FieldByName('OTH_D_MN2').AsInteger;


    CDSet1.FieldByName('RSRCH_ALW').AsInteger     := CDSet1.FieldByName('RSRCH_ALW').AsInteger  + ADOQuery1.FieldByName('RSRCH_ALW').AsInteger;
    CDSet1.FieldByName('TEXT_RSRCH').AsInteger    := CDSet1.FieldByName('TEXT_RSRCH').AsInteger + ADOQuery1.FieldByName('TEXT_RSRCH').AsInteger;
    CDSet1.FieldByName('NT_TEACH_S').AsInteger    := CDSet1.FieldByName('NT_TEACH_S').AsInteger + ADOQuery1.FieldByName('NT_TEACH_S').AsInteger;


    CDSet1.FieldByName('EDIT_DT').AsString        := DateToStr2(NOW);
    CDSet1.FieldByName('EDIT_ID').AsString        := s_UserId;
    CDSet1.Post;
  end;
end;


procedure TGB6119SN.InitControl;
begin
   pn_sempno.Caption := '';
   pn_krname.Caption := '';
   pn_inpdat.Caption := '';
   pn_outdat.Caption := '';
   pn_jobcnt.Caption := '';
end;

procedure TGB6119SN.GetBizInfo(var sBizNo, sBizNM, sPresi, sAddr, sPhone, sTaxID, sPSSN: String);
begin
   sBizNo := '';  sBizNM := '';  sPresi := '';  sAddr := '';  sPhone := '';  sTaxID := ''; sPSSN := '';
   with AdoQuery2 do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT BIZSNO,  ');
      Sql.Add('        BIZSNM,  ');
      Sql.Add('        PRESI,   ');
      Sql.Add('        ADDR,    ');
      Sql.Add('        PHONE1,  ');
      Sql.Add('        PSSN,    ');
      Sql.Add('        TAXID    ');
      Sql.Add('   FROM CCSNUDHT ');

      Open;

      if RecordCount < 1 then exit;

      sBizNo := Trim(FieldByName('BIZSNO').AsString);
      sBizNM := Trim(FieldByName('BIZSNM').AsString);
      sPresi := Trim(FieldByName('PRESI').AsString);
      sAddr  := Trim(FieldByName('ADDR').AsString);
      sPhone := Trim(FieldByName('PHONE1').AsString);
      sTaxID := Trim(FieldByName('TAXID').AsString);
      sPSSN  := Trim(FieldByName('PSSN').AsString);
   end;
end;

procedure TGB6119SN.advcEmpListGetCellColor(Sender: TObject; ARow,
  ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
   if ARow > 0 Then begin
      if ARow Mod 2 = 0 Then
         ABrush.Color := $00F3F3F3
      else
         ABrush.Color := clWindow;
   end;

end;

end.
