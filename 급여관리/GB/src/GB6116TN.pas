unit GB6116TN;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, ComCtrls, Grids, BaseGrid, AdvGrid, Gauges,
  ImgList, NumEdit, DB, ADODB, Menus, AdvCGrid, IdComponent,
  IdTCPConnection, IdTCPClient, IdMessageClient, IdSMTP, IdBaseComponent,
  IdMessage, AdvObj;

type
  TGB6116SN = class(TForm)
    StatusBar1: TStatusBar;
    Panel5: TPanel;
    Image1: TImage;
    Label3: TLabel;
    Label4: TLabel;
    Label2: TLabel;
    bbt_Closes: TBitBtn;
    cb_year: TComboBox;
    cb_month: TComboBox;
    bbt_Select: TBitBtn;
    bbt_Update: TBitBtn;
    bbt_Prints: TBitBtn;
    rgb_prtype: TRadioGroup;
    BitBtn1: TBitBtn;
    bbt_Mail: TBitBtn;
    Email_Addr: TCheckBox;
    Panel1: TPanel;
    Panel37: TPanel;
    Panel38: TPanel;
    advcEmpList: TAdvColumnGrid;
    Memo1: TMemo;
    rec_YearPay: TMemo;
    Memo2: TMemo;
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
    bbt_Update1: TBitBtn;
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
    ImageList1: TImageList;
    ADOQuery1: TADOQuery;
    CDSet1: TADOQuery;
    ADOQuery2: TADOQuery;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    CDSet2: TADOQuery;
    IdMsgSend: TIdMessage;
    OpenDialog1: TOpenDialog;
    SMTP: TIdSMTP;
    Memo3: TMemo;
    Panel36: TPanel;
    Label7: TLabel;
    CheckBox2: TCheckBox;
    Memo4: TMemo;
    Label8: TLabel;
    Label9: TLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure cb_yearClick(Sender: TObject);
    procedure cb_monthClick(Sender: TObject);
    procedure rgb_prtypeClick(Sender: TObject);
    procedure advcEmpListClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure advcEmpListGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure PageControl1Change(Sender: TObject);
    procedure bbt_PrintsClick(Sender: TObject);
    procedure bbt_SelectClick(Sender: TObject);
    procedure bbt_UpdateClick(Sender: TObject);
    procedure bbt_ClosesClick(Sender: TObject);
    procedure bbt_Update1Click(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure advcSalListCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure advcSalListCheckBoxClick(Sender: TObject; ACol,
      ARow: Integer; State: Boolean);
    procedure advcSalListGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure advcSalListGetEditorType(Sender: TObject; ACol,
      ARow: Integer; var AEditor: TEditorType);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure StatusBar1DrawPanel(StatusBar: TStatusBar;
      Panel: TStatusPanel; const Rect: TRect);
    procedure advcBonusCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
  private
    { Private declarations }
    iResult,iRowNum : Integer;
    procedure InitControl;
    procedure AdvStringGrid2_Select_Pro;
    procedure AdvStringGrid3_Clear_Pro;
    procedure AdvStringGrid3_Select_Pro;
    procedure Ret_Person_Selected(YYYY,MM : String);
    procedure Ret_Person_GBMOSALT_Data(ID,RET_DT : String);
    Function  Delete_GBRETDTT(ID,RET_DT,ADJMT_DT : String) : Integer;
    Function  CDSet1_Open_Procedure(ID,RET_DT,ADJMT_DT,PY_DT : String) : Integer;
    Procedure Open_GBMOSALT(ID,PY_DT,ADJMT_DT,RET_DT : String);
    Function  Open_Data_F_GBRETMIT(ID,RET_DT,ADJMT_DT : String) : Integer;
    procedure CDDataSet_GB6112R_CDSet1_Open_Procedure(ID,RET_DT,ADJMT_DT : String);
    Function  F_GunTea_One_Year(ID,RET_DT,ADJMT_DT : String) : Integer;
    Function  F_Return_Bo(ID : String) : Integer;
    procedure CDDataSet_GB6220RN_CDSet1_Open_Procedure(ID,ADJMT : String);
    procedure CDDataSet_GB6220RN_Procedure(ID,ADJMT : String);
    procedure Procedure_Auto_GBMOSALT_Create(ID,PY_DT,ADJMT_DT,RET_DT : String);
    Procedure Open_GBMOSALT_Next_Month(ID,PY_DT : String);

    procedure DoApplyBns(IsApply: Boolean);
    procedure InitGrid(aGrid: TAdvColumnGrid; DefaultCnt: Integer=2);

    procedure InitCombo_Yr(aCombo: TComboBox; Year: Integer);

    procedure GetBizInfo(var sBizNo, sBizNM, sPresi, sAddr, sPhone, sTaxID, sPSSN: String);

    procedure AttachmentFileCreate(Const FileName: String; p: PChar; query:TADOQuery);
  //  procedure Mail_SMTP_Setting(ID, Filename, subject: string);

  public
    { Public declarations }
      sField: string;
  end;

var
  GB6116SN: TGB6116SN;

implementation

uses GBDMT, mUtils, comfunc, gbr_p_ja_02 , GB6112B, GB6220B, DateUtils,
     GASPLHT,DebugPrint, uLoggerConst, uLogger, GB6220BN, uDM;

{$R *.dfm}

procedure TGB6116SN.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     GB6116SN := nil;
     Action := caFree;
end;

procedure TGB6116SN.FormShow(Sender: TObject);
var II : LongInt;
begin
   if GBDMS.CDSet_Sysdate.Active = False then GBDMS.CDSet_Sysdate.Active := True;
   InitCombo_Yr(cb_Year, GBDMS.CDSet_Sysdate.FieldValues['SYS_Y']);
   cb_year.ItemIndex  := cb_year.Items.IndexOf(GBDMS.CDSet_Sysdate.FieldValues['SYS_Y']);
   cb_month.ItemIndex := cb_month.Items.IndexOf(GBDMS.CDSet_Sysdate.FieldValues['SYS_M']);

   Ret_Person_Selected(GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'],GBDMS.CDSet_Sysdate.FieldValues['SYS_M']);
   if Trim(advcEmpList.Cells[2,1]) <> '' then
   Ret_Person_GBMOSALT_Data(advcEmpList.Cells[2,1], advcEmpList.Cells[1,1]);
   PageControl1.ActivePageIndex := 0;
   bbt_select.OnClick(bbt_select);
   if GBDMS.CDSet_Sysdate.Active = True then GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB6116SN.cb_yearClick(Sender: TObject);
begin
  bbt_select.OnClick(bbt_select);
end;

procedure TGB6116SN.cb_monthClick(Sender: TObject);
begin
  bbt_select.OnClick(bbt_select);
end;

procedure TGB6116SN.rgb_prtypeClick(Sender: TObject);
begin
  bbt_select.OnClick(bbt_select);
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

procedure TGB6116SN.advcEmpListClickCell(Sender: TObject; ARow,
  ACol: Integer);
begin
   if ARow = 0 then Exit;
   if Trim(advcEmpList.Cells[1,ARow]) = '' Then Exit;

   pn_sempno.Caption  := advcEmpList.Cells[2,ARow];  //사원번호
   pn_krname.Caption  := advcEmpList.Cells[3,ARow];  //이름
   pn_outdat.Caption  := advcEmpList.Cells[1,ARow]; // 중간정산일자
   pn_inpdat.Caption  := RtnStrToDate(Trim(advcEmpList.Cells[4,ARow])); // 입사일    20050501
   pn_jobcnt.Caption  := advcEmpList.Cells[5,ARow]; // 근무개월수??
   Panel25.Caption    := RtnStrToDate(Trim(advcEmpList.Cells[6,ARow])); // 정산년도  20090430
   Jobtype_cd.Caption := advcEmpList.Cells[7,ARow];
   POSRK_CD.Caption   := advcEmpList.Cells[8,ARow];
   PageControl1.ActivePageIndex := 0;
   PageControl1.OnChange(PageControl1);

end;

procedure TGB6116SN.advcEmpListGetCellColor(Sender: TObject; ARow,
  ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
   if ARow > 0 Then begin
      if ARow Mod 2 = 0 Then
         ABrush.Color := $00F3F3F3
      else
         ABrush.Color := clWindow;
   end;

end;

procedure TGB6116SN.PageControl1Change(Sender: TObject);
begin
  if Trim(pn_sempno.Caption) <> '' then
  begin
     if PageControl1.ActivePageIndex = 0 Then
        AdvStringGrid2_Select_Pro
     else
        AdvStringGrid3_Select_Pro;
  end;

end;


procedure TGB6116SN.bbt_PrintsClick(Sender: TObject);
var
 i_point: TPoint;
 left_pos, top_pos: Integer;
begin
 GetCursorPos(i_point);
 PopupMenu1.Popup(i_point.X  , i_point.Y +10  );
end;

procedure TGB6116SN.bbt_SelectClick(Sender: TObject);
var II : LongInt;
begin
     Screen.Cursor := crHourGlass;
     StatusBar1.Panels.Items[0].Text := '';
     StatusBar1.Panels.Items[1].Text := '';
     Statusbar1.Update;

     bbt_Prints.Enabled  := False;
     bbt_Update.Enabled  := False;
     bbt_Update1.Enabled := False;
     bbt_Mail.Enabled    := False;

     InitGrid(advcEmpList);
     InitGrid(advcSalList);
     InitGrid(advcBonus,3);

     AdvStringGrid3_Clear_Pro;

     InitControl;

     If  cb_year.Text < '2020' Then
     Begin
     showmessage('2020년 이전 자료는 이전 프로그램을 이용하세요.');
     Screen.Cursor := crDefault;
     exit;
     End;


     Ret_Person_Selected(cb_year.Text, cb_month.Text);

     if ADOQuery1.RecordCount <= 0 then begin
        StatusBar1.Panels.Items[1].Text := '▶ 조회할 자료가 없습니다...';
        Screen.Cursor := crDefault;
        Exit;
     end;


     //sg_Grid1.OnClickCell(sg_Grid1,1,1);
     StatusBar1.Panels.Items[0].Text := '▶ 검색건수 : ' +  IntToStr(ADOQuery1.RecordCount) + ' 건';
     StatusBar1.Panels.Items[1].Text := '▶ 해당 자료가 조회 되었습니다...';
     Screen.Cursor := crDefault;
end;

procedure TGB6116SN.bbt_UpdateClick(Sender: TObject);
var
  II, JJ : LongInt;
  Last_Month,next_Month,PY_Month : String;
  tmpBNS:    Integer;
  tmpNorest: Integer;
 s_date:string ;
 mo_BASIC_PY  ,mo_DUTY_ALW, mo_OTH5_ALW  ,
 mo_HOLI_ALW  ,mo_OT_ALW  , mo_FAMLY_ALW ,
 mo_BNS       ,mo_SPC_BNS , mo_NPEN_DCSN ,
 mo_TVAC_BON  ,mo_INCENTIVE //,mo_SELF_DEVELOP
 : Integer ;
begin

     If  cb_year.Text < '2020' Then
     Begin
     showmessage('2020년 이전 자료는 이전 프로그램을 이용하세요.');
     exit;
     End;


  if MessageBox(0, '퇴직금 작업을 하시겠습니까?',
                   '퇴직산정', MB_YESNO + MB_ICONQUESTION + MB_TASKMODAL)= IDNO Then begin
    StatusBar1.Panels.Items[1].Text := '▶ 퇴직금 작업이 취소 되었습니다 ...';
    Screen.Cursor := crDefault; Exit;
  end;

  Last_Month := '000000'; next_Month := '';
     Screen.Cursor := crHourGlass;
     StatusBar1.Panels.Items[1].Text := '';
     Statusbar1.Update;

     // 퇴직금 상세 내역 내역 삭제 //
     iResult := Delete_GBRETDTT(Trim(pn_sempno.Caption),
                                DeleteBar(Trim(pn_outdat.Caption)),
                                DeleteBar(Trim(Panel25.Caption)));
     if iResult < 0 then begin
        StatusBar1.Panels.Items[1].Text := '▶ 퇴직금 삭제 작업중에 에러입니다...';
        Screen.Cursor := crDefault;
        Exit;
     end;


     CDSet1_Open_Procedure(Trim(pn_sempno.Caption),
                           DeleteBar(Trim(pn_outdat.Caption)),
                           DeleteBar(Trim(Panel25.Caption)),
                           '');
                           //Copy(Trim(sg_Grid2.Cells[2,II]),1,4) + Copy(Trim(sg_Grid2.Cells[2,II]),6,2));
     tmpBNS    := 0;
     tmpNorest := 0;
     for II := 1 to advcSalList.RowCount - 1 do
     begin
        if advcSalList.Cells[7,II] = 'Y' then
        begin
            // 퇴직금 상세 내역 추가..
            {if CheckBox1.Checked = True then
            begin
              Procedure_Auto_GBMOSALT_Create(Trim(pn_sempno.Caption),DeleteBar(Trim(advcSalList.Cells[2,II])),Panel25.Caption,DeleteBar(Trim(pn_outdat.Caption)));
              Break;
            end;
            }
            Try
              Open_GBMOSALT(Trim(pn_sempno.Caption),DeleteBar(Trim(advcSalList.Cells[2,II])),Panel25.Caption,DeleteBar(Trim(pn_outdat.Caption)));

              PY_Month :=Copy(Trim(advcSalList.Cells[2,II]),1,4) + Copy(Trim(advcSalList.Cells[2,II]),6,2);

                with DM.SEL do
                begin
                Close;
                SQL.Clear();
                SQL.Add(' IF NOT EXISTS (                                                             ');
                SQL.Add(' SELECT ID                                                                   ');
                SQL.Add(' FROM   GBRETDTT                                                             ');
                SQL.Add('  WHERE ID = '       + '''' + Trim(pn_sempno.Caption) + '''                  ');
                SQL.Add('    AND RET_DT = '   + '''' + Trim(DeleteBar(Trim(pn_outdat.Caption))) + ''' ');
                SQL.Add('    AND ADJMT_DT = ' + '''' + Trim(DeleteBar(Trim(Panel25.Caption))) + '''   ');
                SQL.Add('    AND PY_YM = '    + '''' + Trim(PY_Month) + '''                )          ');
                SQL.Add(' BEGIN                                                                       ');
                SQL.Add(' INSERT INTO GBRETDTT  (  ');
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
                SQL.Add('  ,    MNTR_ALW           ');   // 2021.07.21 출납수당 추가...김은성샘 요청...
                //SQL.Add('  ,    SELF_DEVELOP       ');   // 2023.11 자기개발비 추가... 김수민쌤 요청...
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
                SQL.Add('  , :mo_MNTR_ALW            ');   // 2021.07.21 출납수당 추가..김은성샘 요청...
                //SQL.Add('  , :mo_SELF_DEVELOP        ');   // 2023.11. 자기개발비 추가...김수민쌤 요청...
                SQL.Add('  ,  ''' + s_date   + '''   ');
                SQL.Add('  ,  ''' + s_UserId + '''   ');
                SQL.Add('  )                         ');
                SQL.Add(' END                        ');
                SQL.Add(' ELSE BEGIN                                              ');
                SQL.Add(' UPDATE  GBRETDTT                                        ');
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
                SQL.Add('  ,    MNTR_ALW   = MNTR_ALW  + :mo_MNTR_ALW             ');     // 2021.07.21 출납수당 추가...김은성샘 요청...
                //SQL.Add('  ,    SELF_DEVELOP = SELF_DEVELOP + :mo_SELF_DEVELOP    ');     // 2023.11 자기개발비 추가...김수민쌤 요청...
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
                ParamByName('mo_MNTR_ALW'  ).Value :=  ADOQuery1.FieldByName('N_MNTR_ALW').AsInteger  ;  // 2021.07.21 출납수당 추가...김은성샘 요청...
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

     gbr_calc02_proc(Trim(DeleteBar(Trim(Panel25.Caption))),  {일자}
                     s_UserId,
                     Trim(pn_sempno.Caption),
                     Memo1); {처리할 개인번호 배열}
     Screen.Cursor := crDefault;
     StatusBar1.Panels.Items[1].Text := '▶ 퇴직금작업이 완료 되었습니다...';
     StatusBar1.Update;
     PageControl1.ActivePageIndex := 1;
     PageControl1Change(PageControl1);
end;


procedure TGB6116SN.bbt_ClosesClick(Sender: TObject);
begin
   Close;
end;

procedure TGB6116SN.bbt_Update1Click(Sender: TObject);
var II, JJ : LongInt;
begin
     if MessageBox(0,'퇴직정산 작업을 하시겠습니까?',
        '퇴직정산',MB_YESNO + MB_ICONQUESTION + MB_TASKMODAL)= IDNO Then begin
        StatusBar1.Panels.Items[1].Text := '▶ 퇴직정산 작업이 취소 되었습니다 ...';
        Screen.Cursor := crDefault; Exit;
     end;

     Screen.Cursor := crHourGlass;
     StatusBar1.Panels.Items[1].Text := '';
     Statusbar1.Update;

     StatusBar1.Panels.Items[1].Text := '▶ 퇴직정산작업이 완료 되었습니다...';
     Screen.Cursor := crDefault;
end;
procedure TGB6116SN.N1Click(Sender: TObject);
var
   nTemp,nTemp1 : Integer;
   s:string;
begin
   GB6220RN := TGB6220RN.Create(Application);
   GB6220RN.QuickRep1.PreviewInitialState := wsMaximized;
   CDDataSet_GB6220RN_Procedure(Trim(pn_sempno.Caption),Trim(Panel25.Caption));

   if ADOQuery1.RecordCount < 1 then
   begin
        ShowMessage('자료가 없습니다.');
        GB6220RN.Close;
        Exit;
   end;

   with  GB6220RN do
   begin
     QRLabel51.Caption :='중간 퇴직금 산출 내역서';
     QRLabel42.Caption := ADOQuery1.FieldByName('ID').AsString;                     // 개인번호
     QRLabel43.Caption := ADOQuery1.FieldByName('NM').AsString;                     // 성명
     QRLabel44.Caption := Copy(ADOQuery1.FieldByName('SSN').AsString,1,6) + '-' +
                          Copy(ADOQuery1.FieldByName('SSN').AsString,7,7);          // 주민번호
     QRLabel49.Caption := ADOQuery1.FieldByName('COST_UNT_NAME').AsString;          // 소속
     QRLabel52.Caption := ADOQuery1.FieldByName('JOBTYPE_NAME').AsString;           // 직종
     QRLabel53.Caption := ADOQuery1.FieldByName('POSRK_NAME').AsString;             // 직급
     QRLabel54.Caption := ADOQuery1.FieldByName('ADDR').AsString;                   // 주소
     QRLabel79.Caption := ADOQuery1.FieldByName('PY_BOOK_1').AsString;              // 계좌번호

     nTemp  := StrToInt(ADOQuery1.FieldByName('ACCU_MON').AsString) mod 12;
     nTemp1 := Trunc(StrToInt(ADOQuery1.FieldByName('ACCU_MON').AsString) / 12);
     QRLabel45.Caption := InsertComma1(ADOQuery1.FieldByName('IN_HOSPI_DT').AsString) + ' ~ ' // 재직기간
                       +  InsertComma1(ADOQuery1.FieldByName('MID_RET_DT').AsString) + '(' + IntToStr(nTemp1) + '년 ' + IntToStr(nTemp) + '개월 => '
                       +  ADOQuery1.FieldByName('ACCU_YR').AsString + '년, ' + ADOQuery1.FieldByName('ACCU_RET_M3_MON').AsString + '개월 )';
                          ;
     QRLabel46.Caption := InsertComma1(ADOQuery1.FieldByName('MID_RET_DT').AsString); // 중간정산일
     //퇴직누진적용기간
     nTemp := StrToInt(ADOQuery1.FieldByName('ACCU_RET_M2_MON').AsString) mod 12;

     if Trim(ADOQuery1.FieldByName('HALF_DATE').AsString) <> '' then                 // 퇴직금 누진제 적용기간
     QRLabel47.Caption := InsertComma1(ADOQuery1.FieldByName('IN_HOSPI_DT').AsString) + '~'
                        + InsertComma1(ADOQuery1.FieldByName('HALF_DATE').AsString)  + '('
                        + ADOQuery1.FieldByName('ACCU_RET_M2_YR').AsString + '년' + IntToStr(nTemp) + '개월 => '
                        + ADOQuery1.FieldByName('ACCU_RET_M2_MON').AsString + '개월)'
     else
     QRLabel47.Caption := '';



     nTemp1 := StrToInt(ADOQuery1.FieldByName('ACCU_MON').AsString) - StrToInt(ADOQuery1.FieldByName('ACCU_RET_M2_MON').AsString);
     nTemp  := nTemp1 mod 12;

     // 퇴직금 단수제 기간
     if Trim(ADOQuery1.FieldByName('MID_RET_DT_B').AsString) <> '' then
     begin
       //2019.03.11까지 사용본 QRLabel48.Caption := InsertComma1(ADOQuery1.FieldByName('MID_RET_DT_B').AsString)
      s:= ADOQuery1.FieldByName('MID_RET_DT_B').AsString ;
      s:=DateToStr(StrToDate2(s) + 1 );

      QRLabel48.Caption :=InsertComma1(DeleteBar(s));
      end
     else
       QRLabel48.Caption := InsertComma1(ADOQuery1.FieldByName('IN_HOSPI_DT').AsString);
     QRLabel48.Caption := QRLabel48.Caption +  '~'
                        + InsertComma1(ADOQuery1.FieldByName('MID_RET_DT').AsString)  + '('
                        + ADOQuery1.FieldByName('ACCU_RET_M1_YR').AsString + '년 ' + IntToStr(nTemp) + '개월, ' + IntToStr(nTemp1) + '개월 '
                        + ' => ' + ADOQuery1.FieldByName('ACCU_RET_M1_MON').AsString + '개월) ';

     QRLabel60.Caption :=  FormatFloat('#,##0',ADOQuery1.FieldByName('TSUDANG_ALW').AsInteger +ADOQuery1.FieldByName('TBNS_ALW').AsInteger);       // 합계


     QRLabel67.Caption := '(' + QRLabel60.Caption + '/12) = ' // 평균임금
                          + FormatFloat('#,##0',ADOQuery1.FieldByName('AVR_SALARY').AsInteger);
     QRLabel68.Caption := FormatFloat('#,##0',ADOQuery1.FieldByName('RET_MONY').AsInteger);         // 퇴직금

     end;

   {system-date를 가져와서 레포트에 찍는 루틴}
   GBDMS.CDSet_Sysdate.Active := True;
   GBDMS.CDSet_Sysdate.Active := False;
   CDDataSet_GB6220RN_CDSet1_Open_Procedure(Trim(pn_sempno.Caption),DeleteBar(Trim(Panel25.Caption)));

   GB6220RN. QuickRep1.Prepare;
   GB6220RN.QR_page.Caption :='/'+ IntToStr(GB6220RN.QuickRep1.QRPrinter.PageCount) ;

   GB6220RN.QuickRep1.Preview;
   GB6220RN.Close;
end;

procedure TGB6116SN.N2Click(Sender: TObject);
var
  sBizNo, sBizNM, sPresi, sAddr, sPhone, sTaxID, sPSSN: String;

begin
   GB6112R := TGB6112R.Create(Application);
   GB6112R.QuickRep1.PreviewInitialState := wsMaximized;

   GetBizInfo(sBizNo, sBizNM, sPresi, sAddr, sPhone, sTaxID, sPSSN);

   with GB6112R do
   begin
      h_saupno.Caption := Copy(sBizNo,1,3) + '-' + Copy(sBizNo,4,2) + '-' + Copy(sBizNo,6,5);
      h_comnme.Caption := sBizNM;
      h_ownnme.Caption := sPresi;
      h_compno.Caption := Copy(sPSSN,1,6) + '-' + Copy(sPSSN,7,7);
      h_caddrs.Caption := sAddr;

      h_111.Caption    := sBizNM;
      h_112.Caption    := Copy(sBizNo,1,3) + '-' + Copy(sBizNo,4,2) + '-' + Copy(sBizNo,6,5);

      h_locnme.Caption := sBizNM + '장';
      h_owname.Caption := sPresi;
   end;

   CDDataSet_GB6112R_CDSet1_Open_Procedure(Trim(pn_sempno.Caption),
                                           DeleteBar(Trim(pn_outdat.Caption)),
                                           DeleteBar(Trim(Panel25.Caption)));
   if ADOQuery2.RecordCount < 1 then
   begin
        ShowMessage('자료가 없습니다.');
        GB6112R.Close;
        Exit;
   end;

   with GB6112R do
   begin
     QRLabel46.Caption := ADOQuery2.FieldByName('ID').AsString;
     h_krname.Caption  := ADOQuery2.FieldByName('NM').AsString;
     h_resnos.Caption  := Copy(ADOQuery2.FieldByName('SSN').AsString,1,6) + '-' + Copy(ADOQuery2.FieldByName('SSN').AsString,7,7);
     h_paddrs.Caption  := ADOQuery2.FieldByName('ADDR').AsString;
     h_frdate.Caption  := StrToGuString(ADOQuery2.FieldByName('IN_HOSPI_DT').AsString,ADOQuery2.FieldByName('MID_RET_DT').AsString);
     h_113.Caption     := FormatFloat('#,##0',(ADOQuery2.FieldByName('RET_ALW').AsInteger + ADOQuery2.FieldByName('RET_MONY').AsInteger));
     h_t13.Caption     := FormatFloat('#,##0',(ADOQuery2.FieldByName('RET_ALW').AsInteger + ADOQuery2.FieldByName('RET_MONY').AsInteger));
     h_143.Caption     := FormatFloat('#,##0',(ADOQuery2.FieldByName('RET_ALW').AsInteger + ADOQuery2.FieldByName('RET_MONY').AsInteger));
     h_tt.Caption      := FormatFloat('#,##0',(ADOQuery2.FieldByName('RET_ALW').AsInteger + ADOQuery2.FieldByName('RET_MONY').AsInteger));

     h_inpdat1.Caption := StrToGuString1(ADOQuery2.FieldByName('IN_HOSPI_DT').AsString);
     h_outdat1.Caption := StrToGuString1(ADOQuery2.FieldByName('MID_RET_DT').AsString);
     h_jobcnt1.Caption := ADOQuery2.FieldByName('ACCU_MON').AsString;
     h_yercnt.Caption  := ADOQuery2.FieldByName('ACCU_YR').AsString;
     h_jobcnt2.Caption := '';
     h_jobcnt3.Caption := '';

     h_21.Caption    := FormatFloat('#,##0',ADOQuery2.FieldByName('RET_ALW').AsInteger + ADOQuery2.FieldByName('RET_MONY').AsInteger);
     h_22.Caption    := FormatFloat('#,##0',ADOQuery2.FieldByName('RET_INCM_D').AsInteger);
     h_23.Caption    := FormatFloat('#,##0',ADOQuery2.FieldByName('RET_INCM_T').AsInteger);
     h_24.Caption    := FormatFloat('#,##0',ADOQuery2.FieldByName('AVR_TAXST').AsInteger);
     h_25.Caption    := FormatFloat('#,##0',ADOQuery2.FieldByName('EXP_WORKAT').AsInteger);

     h_26.Caption    := FormatFloat('#,##0',ADOQuery2.FieldByName('COMPUT_TAX').AsInteger);
     h_28.Caption    := FormatFloat('#,##0',(ADOQuery1.FieldByName('COMPUT_TAX').AsInteger - ADOQuery1.FieldByName('TAXD').AsInteger));
     h_291.Caption   := FormatFloat('#,##0',ADOQuery2.FieldByName('GATAX').AsInteger);
     h_292.Caption   := FormatFloat('#,##0',ADOQuery2.FieldByName('RES_TAX').AsInteger);
     h_294.Caption   := FormatFloat('#,##0',ADOQuery2.FieldByName('RES_TAX').AsInteger + ADOQuery2.FieldByName('GATAX').AsInteger);

     h_311.Caption   := FormatFloat('#,##0',ADOQuery2.FieldByName('GATAX').AsInteger);
     h_312.Caption   := FormatFloat('#,##0',ADOQuery2.FieldByName('RES_TAX').AsInteger);
     h_314.Caption   := FormatFloat('#,##0',ADOQuery2.FieldByName('RES_TAX').AsInteger + ADOQuery2.FieldByName('GATAX').AsInteger);
     GBDMS.CDSet_Sysdate.Active := True;
     h_prtdat.Caption :=  GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value + '년 '
                        + GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value + '월 '
                        + GBDMS.CDSet_Sysdate.FieldByName('SYS_D').Value + '일';
     GBDMS.CDSet_Sysdate.Active := False;

   end;

   GB6112R.QuickRep1.Preview;
   GB6112R.Close;

end;

procedure TGB6116SN.CDDataSet_GB6112R_CDSet1_Open_Procedure(ID,RET_DT,ADJMT_DT : String);
begin
  with ADOQuery2 do
  begin
    Sql.Clear;
    Sql.Add( ' SELECT * FROM GBRETMIT ');
    Sql.Add('  WHERE ID = ' + '''' + Trim(ID) + ''' ');
    Sql.Add('    AND  MID_RET_DT = ' + '''' + Trim(RET_DT) + ''' ');
    Sql.Add('    AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
    Open;
  end;
end;

procedure TGB6116SN.advcSalListCanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
    CanEdit := False;
   if ARow > 0 Then begin
      if ACol = 6 Then CanEdit := True;
   end;

end;

procedure TGB6116SN.advcSalListCheckBoxClick(Sender: TObject; ACol,
  ARow: Integer; State: Boolean);
begin
   if ARow > 0 Then begin
      if State = True Then
         advcSalList.Cells[7,ARow] := 'Y'
      else
         advcSalList.Cells[7,ARow] := 'N';
   end;

end;

procedure TGB6116SN.advcSalListGetCellColor(Sender: TObject; ARow,
  ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
   if ARow > 0 Then begin
      if ARow Mod 2 = 0 Then
         ABrush.Color := $00F3F3F3
      else
         ABrush.Color := clWindow;
   end;

end;

procedure TGB6116SN.advcSalListGetEditorType(Sender: TObject; ACol,
  ARow: Integer; var AEditor: TEditorType);
begin
   AEditor := edNormal;
   if ARow > 0 Then begin
      if ACol = 6 Then AEditor := edCheckBox;
   end;

end;

procedure TGB6116SN.AttachmentFileCreate(const FileName: String; p: PChar; query: TADOQuery);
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
              //FormatFloat('#,###', Field.AsFloat)
              ftFloat, ftCurrency, ftBCD: begin
                FieldName := FormatFloat('#,###', Field.AsFloat);
              end;
              else begin
                FieldName := Field.AsString;
              end;
            end;
            //Value := Field.Value;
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


//급여데이타 select...
procedure TGB6116SN.Ret_Person_GBMOSALT_Data(ID, RET_DT : String);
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
//  FDate := IntToStr(StrToInt(Copy(RDate,1,4)) - 1) + Copy(RDate,5,4);   //2016.01.04 다시 변경함.
  
   //2019.10.18  오성진쌤요청 중간정산일이 아닌 급여일로 변경 및  5년으로 변경 이지은쌤
   //2020.01.13 오성진쌤 요청 기본급이 0원 이상이면서 급여일이 21일~25일 사이인 급여 12개에 기본체크
   //2020.01.13 급여총액 아닌 기본급, 직책수당,장애인진료수당,휴일수당,시간외수당,가족수당,성과수당,
   //           선택적복지수당,연월차수당,명절휴가비 합산
   //    ※(단 2019.09.05 격려금이 기타지급으로 생성되었음으로 2019년만 합산)
   //2020.01.13 격려금 항목 신설
   // ※여름휴가비,시간제시급, 기타지급제외
//   FDate := IntToStr(StrToInt(Copy(RDate,1,4)) - 5) + '0101';

   // 2020.10.20 오성진샘 요청......급여일로부터 5년 -> 6년으로 변경 (이지은샘은 6년전 것을 봐야 한다.)
   FDate := IntToStr(StrToInt(Copy(RDate,1,4)) - 6) + '0101';
   RDate := Copy(RDate,1,4) + '31';

  with ADOQuery1 do
  begin
    SQl.Clear;
     // Sql.Add(' SELECT * FROM  GBMOSALT ');
     {SQl.Add('  SELECT  *                                                                                         ');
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
     SQl.Add(' FROM  GBMOSALT                                                                                     ');
     SQl.Add(' WHERE (PY_DT >= ' + '''' + Trim(FDate)  + '''                                                      ');
     SQl.Add('    AND PY_DT <= ' + '''' + Trim(RDate) + ''')                                                      ');
     SQl.Add('    AND ID = ' + '''' + Trim(ID) + '''                                                              ');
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
     //SQl.Add('         ,isnull(A.SELF_DEVELOP, 0) + isnull(B.SELF_DEVELOP, 0) N_SELF_DEVELOP                           /*자기개발비     */    '); //2023.11. 자기계발비 추가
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
     //SQl.Add('        +  isnull(A.SELF_DEVELOP ,0) + isnull(B.SELF_DEVELOP ,0)                                         /*자기개발비     */    ');  // 2023.11 김수민쌤 요청 자기계발비 추가.
     SQl.Add('        +  isnull(A.MNTR_ALW  ,0)  + isnull(B.MNTR_ALW ,0)                                               /*출납수당       */    ');  // 2021.07.21 김은성샘 요청 출납수당 추가.
     SQl.Add('        +  isnull(A.BNS_ALW  ,0)  + isnull(B.BNS_ALW  ,0)                                                 /* 상여수당       */   ');  // 2024.03.?? 신설
     SQl.Add('        +  isnull(A.SELF_DEVELOP ,0)                                                                     /*자기개발비     */     '  );         //2025.01.15 총무팀 김수민 요청
     SQl.Add('          ) T_PY_T_SUM                                                                                       ');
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
            //
            Cells[3, nRow] := IntToStr(FieldByName('T_PY_T_SUM').AsInteger); //IntToStr(FieldByName('PY_T_SUM').AsInteger);
            NOREST_ALW := NOREST_ALW + FieldByName('NOREST_ALW').AsInteger;


           //2020.01.13 오성진쌤 요청 기본급이 0원 이상이면서 급여일이 21일~25일 사이인 급여 12개에 기본체크
            if (CheckCount < 12) and
              (((Copy(PY_DT, 7, 2) >= '21') and (Copy(PY_DT, 7, 2) <= '25')) and  (FieldByName('PY_T_SUM').AsInteger <> 0))
            then begin
              Inc(CheckCount);
              Cells[7,nRow] := 'Y';
              AddCheckBox(6, nRow, True, False);
            end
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

  {
  for nRow := 0 to advcSalList.ColCount - 1 do
  begin
      AutoSizeGridColumnSync(advcSalList, nRow);
  end;
 }
 //2018.09.11  DispBns(FDate, RDate, ID);
 //2018.09.11 DispNorest(NOREST_ALW);
  //2018.09.11 정산로직과 동일하게 display

 // DispBnsN( RDate, ID)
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



procedure TGB6116SN.DoApplyBns(IsApply: Boolean);
var
  i, iApplyCnt: Integer;
begin
   for i:=0 to advcSalList.RowCount-1 do
   begin
      if Trim(advcSalList.Cells[1, i+1]) = '일반급여' then
         advcSalList.Cells[4, i+1] := '0'; // FormatFloat('#,##0', 0);
   end;

   if StrToIntDef(Trim(advcBonus.Cells[4,1]),0) = 0 then
      exit;

   if not IsApply then exit;

   for i:=0 to advcSalList.RowCount-1 do
   begin
      if Trim(advcSalList.Cells[1, i+1]) = '일반급여' then
         advcSalList.Cells[4, i+1] := advcBonus.Cells[4,1];
   end;
end;


procedure TGB6116SN.InitGrid(aGrid: TAdvColumnGrid; DefaultCnt: Integer=2);
begin
   aGrid.ClearRows(1, aGrid.RowCount-1);
   aGrid.Row      := 1;
   aGrid.RowCount := DefaultCnt;
end;

procedure TGB6116SN.InitCombo_Yr(aCombo: TComboBox; Year: Integer);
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

procedure TGB6116SN.Ret_Person_Selected(YYYY, MM : String);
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
      Sql.Add('   FROM GBRETMIT          ');
      Sql.Add('  WHERE MID_RET_DT LIKE ' + '''' + Trim(YYYY) + Trim(MM) + '%'' ');
      Sql.Add('  ORDER BY ID  ');
      //Sql.Add('   AND ID = ''12053'' ');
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
            Cells[1,nRow] := InsertBar(FieldByName('MID_RET_DT').AsString);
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

procedure TGB6116SN.AdvStringGrid2_Select_Pro;
var
  II : LongInt;
begin
  Screen.Cursor := crHourGlass;
  StatusBar1.Panels.Items[1].Text := '';
  Statusbar1.Update;

  bbt_Prints.Enabled := False;
  bbt_Update.Enabled := False;
  bbt_Mail.Enabled    := False;

  Ret_Person_GBMOSALT_Data(pn_sempno.Caption, pn_outdat.Caption);

  if ADOQuery1.RecordCount <= 0 then begin
    StatusBar1.Panels.Items[1].Text := '▶ 조회할 자료가 없습니다...[퇴직정산대상]';
    Screen.Cursor := crDefault;
    Exit;
  end;

  bbt_Update.Enabled  := True;
  bbt_Update1.Enabled := True;
  StatusBar1.Panels.Items[1].Text := '▶ 해당자료가 조회 되었습니다...[퇴직정산대상]';
  Screen.Cursor := crDefault;
end;

Function TGB6116SN.Open_Data_F_GBRETMIT(ID,RET_DT,ADJMT_DT : String) : Integer;
var
   iResult : Integer;
begin
    with ADOQuery1 do
    begin
      Sql.Clear;
      Sql.Add(' SELECT * FROM GBRETMIT ');
      Sql.Add('  WHERE ID = ' + '''' + Trim(ID) + ''' ');
      Sql.Add('    AND  MID_RET_DT = ' + '''' + Trim(RET_DT) + ''' ');
      Sql.Add('    AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
      Open;
      if RecordCount > 0 then iResult := 1
    end;
      Result := iResult;
end;



procedure TGB6116SN.AdvStringGrid3_Select_Pro;
var ws_gubuns : String;
begin
     Screen.Cursor := crHourGlass;
     StatusBar1.Panels.Items[1].Text := '';
     Statusbar1.Update;
     bbt_Prints.Enabled := False;
     bbt_Update.Enabled := False;
     bbt_Mail.Enabled    := False;

     AdvStringGrid3_Clear_Pro;

     iRowNum :=  Open_Data_F_GBRETMIT(Trim(pn_sempno.Caption),
                                      DeleteBar(Trim(pn_outdat.Caption)),
                                      DeleteBar(Trim(Panel25.Caption)));
     if iRowNum <= 0 then begin
        StatusBar1.Panels.Items[1].Text := '▶ 조회할 자료가 없습니다...[퇴직정산내역]';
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
     ShowMessage('중간 퇴직 정산 내역이 없습니다.');
     bbt_Prints.Enabled := False;
     bbt_Mail.Enabled   := False;
     Screen.Cursor := crDefault;
     Exit;
     end
    else
     begin
     bbt_Prints.Enabled := True;
     bbt_Mail.Enabled   := True;
     StatusBar1.Panels.Items[1].Text := '▶ 해당자료가 조회 되었습니다...[퇴직정산내역]';
     end;
     Screen.Cursor := crDefault;
end;

procedure TGB6116SN.AdvStringGrid3_Clear_Pro;
begin
     pn_resnos.Caption := '';
     pn_addres.Caption := '';
     pn_payday.Caption := '';

     pn_frdate.Caption  := '';
     pn_todate.Caption  := '';
     pn_inpdat1.Caption := '';
     pn_outdat1.Caption := '';

end;

Procedure TGB6116SN.Open_GBMOSALT_Next_Month(ID,PY_DT : String);
begin
      with ADOQuery1 do
      begin
        Sql.Clear;
        Sql.Add(' SELECT SUM(HOLI_ALW)      HOLI_ALW     ,  ');
        Sql.Add('        SUM(OT_ALW)        OT_ALW       ,  ');
        Sql.Add('        SUM(NGT_ALW)       NGT_ALW      ,  ');
        Sql.Add('        SUM(NOREST_ALW)    NOREST_ALW   ,  ');
        Sql.Add('        SUM(NPEN_DCSN)     NPEN_DCSN    ,  ');
        Sql.Add('        SUM(SDAY_ALW)      SDAY_ALW     ,  ');
        Sql.Add('        SUM(COO_TRT_ALW)   COO_TRT_ALW     ');
        Sql.Add('        FROM GBMOSALT                      ');
        Sql.Add('  WHERE ID = ' + '''' + Trim(ID) + ''' ');
        if Trim(PY_DT) <> '' then
        Sql.Add('    AND  PY_DT LIKE ' + '''' + Trim(Copy(PY_DT,1,6)) + '%'' ');
        Sql.Add('  GROUP BY ID ');
        Open;
      end;
end;


Function TGB6116SN.CDSet1_Open_Procedure(ID,RET_DT,ADJMT_DT,PY_DT : String) : Integer;
var
  iResult : Integer;
begin
    iResult := -1;
      with CDSet1 do
      begin
        Sql.Clear;
        Sql.Add(' SELECT * FROM GBRETDTT ');
        Sql.Add('  WHERE ID = ' + '''' + Trim(ID) + ''' ');
        Sql.Add('    AND  RET_DT = ' + '''' + Trim(RET_DT) + ''' ');
        Sql.Add('    AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
        if Trim(PY_DT) <> '' then
        Sql.Add('    AND  PY_YM = ' + '''' + Trim(PY_DT) + ''' ');
        Open;
        if RecordCount > 0 then iResult := 1
      end;
      Result := iResult;
end;



Function TGB6116SN.F_GunTea_One_Year(ID,RET_DT,ADJMT_DT : String) : Integer;
var
  iResult : Integer;
begin
  iResult := -1;
  with ADOQuery2 do
  begin
    Sql.Clear;
    Sql.Add(' SELECT ACCU_RET_M3_YR FROM GBRETMIT ');
    Sql.Add('  WHERE ID = ' + '''' + Trim(ID) + ''' ');
    Sql.Add('    AND  MID_RET_DT = ' + '''' + Trim(RET_DT) + ''' ');
    Sql.Add('    AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
    Open;
    if Fields[0].AsInteger >= 1 then iResult := 1;
  end;
  Result := iResult;
end;

Procedure TGB6116SN.Open_GBMOSALT(ID,PY_DT,ADJMT_DT,RET_DT : String);
begin
   with ADOQuery1 do
   begin
      Sql.Clear;
         //Sql.Add(' SELECT *  FROM GBMOSALT ');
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
         SQl.Add('         ,(isnull(A.SPC_BNS   ,0) + isnull(A.WFARE_ALW ,0) + isnull(A.SELF_DEVELOP ,0) + isnull(B.WFARE_ALW ,0))       N_SPC_BNS     /*선택적복지수당 */    '); //2025.01.15 선택적복지수당 + 자기개발비 총무팀 김수민 선생님 요청
         SQl.Add('         ,(isnull(A.NPEN_DCSN ,0) + isnull(A.NOREST_ALW,0) + isnull(B.NOREST_ALW,0))       N_NPEN_DCSN   /*연월차수당     */    ');
        // SQl.Add('         ,isnull(A.TVAC_BON   ,0) + isnull(B.TVAC_BON  ,0) N_TVAC_BON                                    /*효도휴가비     */    ');
         SQl.Add('         ,isnull(A.TVAC_BON   ,0) + isnull(A.BNS_ALW  ,0) + isnull(B.TVAC_BON  ,0) N_TVAC_BON            /*효도휴가비     */    ');   //2025.01.15 효도휴가비 + 상여수당 총무팀 김수민 선생님 요청
         SQl.Add('         ,isnull(A.INCENTIVE  ,0) + isnull(B.INCENTIVE ,0) N_INCENTIVE                                   /*격려금         */    ');
         SQl.Add('         ,isnull(A.MNTR_ALW  ,0)  + isnull(B.MNTR_ALW ,0)  N_MNTR_ALW                                    /*출납수당       */    ');  // 2021.07.21 출납수당 추가...김은성샘 요청..
         //SQl.Add('         ,isnull(A.SELF_DEVELOP ,0) + isnull(B.SELF_DEVELOP ,0) N_SELF_DEVELOP                           /*자기개발비     */    ');  // 2023.11 김수민쌤 요청 자기계발비 추가.
         SQl.Add(' FROM  GBMOSALT A, GBCAMOSALT B               ');
         SQl.Add(' WHERE A.ID   = ' + '''' + Trim(ID) + '''     ');
         SQl.Add('     AND A.PY_DT *= B.PY_DT                   ');
         SQl.Add('     AND A.ID    *= B.ID                      ');
          if Trim(RET_DT) <> '' then
          SQl.Add('   AND A.PY_DT = ' + '''' + Trim(PY_DT) + ''' ');
      Open;
   end;
end;

procedure TGB6116SN.CDDataSet_GB6220RN_CDSet1_Open_Procedure(ID, ADJMT : String);
begin
  with GB6220RN.CDSet1 do
  begin
     SQL.Clear;
     Sql.Add(' SELECT A.*,                                        ');
     Sql.Add('             C.*,                                   ');
     Sql.Add('             COST_UNT_NAME,                         ');
     Sql.Add('             JOBTYPE_NAME,                          ');
     Sql.Add('             POSRK_NAME                             ');
     Sql.Add('        FROM GBRETMIT   A,                          ');
     Sql.Add('             GAINSAMT_VIEW B,                       ');
     Sql.Add('        (SELECT *                                   ');
     Sql.Add('           FROM GBRETDTT                            ');
     Sql.Add('          WHERE ID = ''' + Trim(ID) + '''           ');
     Sql.Add('        )C                                          ');
     Sql.Add('  WHERE A.ID = ''' + Trim(ID) + '''                 ');
     Sql.Add('    AND A.ID = B.ID                                 ');
     Sql.Add('    AND A.MID_RET_DT = C.RET_DT                     ');
     Sql.Add('    AND A.ADJMT_DT   = ' + '''' + Trim(ADJMT) + ''' ');
     Sql.Add('  ORDER BY PY_YM  DESC                              ');
     Open;
   end;
end;


Function TGB6116SN.F_Return_Bo(ID : String) : Integer;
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

procedure TGB6116SN.Procedure_Auto_GBMOSALT_Create(ID,PY_DT,ADJMT_DT,RET_DT : String);
var
  i,nTemp : Integer;
  sMonth : String;
begin
  nTemp := 0;
  sMonth := '';
  sMonth := PY_DT ;
  For i := 0 to 11 do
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
    CDSet1.FieldByName('RET_DT').AsString   := RET_DT;
    CDSet1.FieldByName('PY_YM').AsString    := sMonth;
    CDSet1.FieldByName('BASIC_PY').AsInteger      := CDSet1.FieldByName('BASIC_PY').AsInteger      +  ADOQuery1.FieldByName('N_PYMT_BON').AsInteger  +  ADOQuery1.FieldByName('N_LTERM_ALW').AsInteger;   //*기본급         */
    CDSet1.FieldByName('DUTY_ALW').AsInteger      := CDSet1.FieldByName('DUTY_ALW').AsInteger      +  ADOQuery1.FieldByName('N_DUTY_ALW').AsInteger;                                                      //*장기근속수당   */
    CDSet1.FieldByName('JOB_ALW').AsInteger       := CDSet1.FieldByName('OTH5_ALW').AsInteger      +  ADOQuery1.FieldByName('N_OTH5_ALW').AsInteger;                                                      //*직제수당       */
    CDSet1.FieldByName('TECH_ALW').AsInteger      := CDSet1.FieldByName('HOLI_ALW').AsInteger      +  ADOQuery1.FieldByName('N_HOLI_ALW').AsInteger;                                                      //*장애인진료수당 */
    CDSet1.FieldByName('SPEC_ALW').AsInteger      := CDSet1.FieldByName('OT_ALW').AsInteger        +  ADOQuery1.FieldByName('N_OT_ALW').AsInteger;                                                        //*휴일수당       */
    CDSet1.FieldByName('DNGR_ALW').AsInteger      := CDSet1.FieldByName('FAMLY_ALW').AsInteger     +  ADOQuery1.FieldByName('N_FAMLY_ALW').AsInteger;                                                     //*시간외수당     */
    CDSet1.FieldByName('EDIT_DT').AsString        := DateToStr2(NOW);
    CDSet1.FieldByName('EDIT_ID').AsString        := s_UserId;
    CDSet1.Post;
  end;
end;

procedure TGB6116SN.InitControl;
begin
   pn_sempno.Caption := '';
   pn_krname.Caption := '';
   pn_inpdat.Caption := '';
   pn_outdat.Caption := '';
   pn_jobcnt.Caption := '';
end;

procedure TGB6116SN.CDDataSet_GB6220RN_Procedure(ID,ADJMT : String);
begin
  with ADOQuery1 do
  begin
    Sql.Clear;
    Sql.Add('SELECT A.*,                                       ');
    Sql.Add('       COST_UNT_NAME,                             ');
    Sql.Add('       JOBTYPE_NAME,                              ');
    Sql.Add('       POSRK_NAME                                 ');
    Sql.Add('     ,(E.KOR_NM+'''' +D.PY_BOOK_1) PY_BOOK_1      ');
    Sql.Add('  FROM GBRETMIT   A,                              ');
    Sql.Add('       GAINSAMT_VIEW B                            ');
    Sql.Add('      ,GBSALBCT D  ,GBCCODET  E                   ');
    Sql.Add(' WHERE A.ID = ' + '''' + Trim(ID) + '''           ');
    Sql.Add('   AND A.ID = B.ID                                ');
    Sql.Add('   AND ADJMT_DT = ' + '''' + DeleteBar(Trim(ADJMT)) + ''' ');
    Sql.Add('   AND D.PY_BNK_CD1 *=E.SMAGRP_CD                  ');
    Sql.Add('   AND E.LARGRP_CD  =''C''                        ');
    Sql.Add('   AND A.ID = D.ID                                ');

    Open;
  end;
end;


Function TGB6116SN.Delete_GBRETDTT(ID,RET_DT,ADJMT_DT : String) : Integer;
var
  iResult : Integer;
begin
  iResult := 0;
  Try
      with ADOQuery1 do
      begin
        Sql.Clear;
        Sql.Add(' DELETE FROM GBRETDTT ');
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


procedure TGB6116SN.GetBizInfo(var sBizNo, sBizNM, sPresi, sAddr, sPhone, sTaxID, sPSSN: String);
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

procedure TGB6116SN.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F12 then
  begin
    if Memo1.Visible = False then Memo1.Visible := True else Memo1.Visible := False;
  end;

end;

procedure TGB6116SN.StatusBar1DrawPanel(StatusBar: TStatusBar;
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

procedure TGB6116SN.advcBonusCanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
    CanEdit := False;
   if ARow > 0 Then
   begin
      if ACol = 5 Then CanEdit := True;
   end;

end;


end.
