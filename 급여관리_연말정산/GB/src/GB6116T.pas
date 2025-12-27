unit GB6116T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, ComCtrls, Grids, BaseGrid, AdvGrid, Gauges,
  ImgList, NumEdit, DB, ADODB, Menus, AdvCGrid, IdComponent,
  IdTCPConnection, IdTCPClient, IdMessageClient, IdSMTP, IdBaseComponent,
  IdMessage, AdvObj;

type
  TGB6116S = class(TForm)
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
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    pn_inpdat: TPanel;
    pn_outdat: TPanel;
    pn_jobcnt: TPanel;
    Image2: TImage;
    Label1: TLabel;
    pn_sempno: TPanel;
    pn_krname: TPanel;
    Label5: TLabel;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    ImageList1: TImageList;
    TabSheet2: TTabSheet;
    bbt_Prints: TBitBtn;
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
    Gauge1: TGauge;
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
    bbt_Update1: TBitBtn;
    rgb_prtype: TRadioGroup;
    ADOQuery1: TADOQuery;
    CDSet1: TADOQuery;
    Panel25: TPanel;
    ADOQuery2: TADOQuery;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    BitBtn1: TBitBtn;
    Jobtype_cd: TPanel;
    POSRK_CD: TPanel;
    Panel29: TPanel;
    CheckBox1: TCheckBox;
    Label6: TLabel;
    Panel30: TPanel;
    Panel31: TPanel;
    Panel32: TPanel;
    Panel33: TPanel;
    Panel34: TPanel;
    Panel35: TPanel;
    Panel37: TPanel;
    Panel38: TPanel;
    advcEmpList: TAdvColumnGrid;
    advcSalList: TAdvColumnGrid;
    advcBonus: TAdvColumnGrid;
    Memo1: TMemo;
    bbt_Mail: TBitBtn;
    Email_Addr: TCheckBox;
    CDSet2: TADOQuery;
    rec_YearPay: TMemo;
    Memo2: TMemo;
    IdMsgSend: TIdMessage;
    OpenDialog1: TOpenDialog;
    SMTP: TIdSMTP;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ClosesClick(Sender: TObject);
    procedure StatusBar1DrawPanel(StatusBar: TStatusBar;
              Panel: TStatusPanel; const Rect: TRect);
    procedure FormShow(Sender: TObject);
    procedure sg_Grid1GetCellColor(Sender: TObject; ARow,
              ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure cb_yearClick(Sender: TObject);
    procedure cb_monthClick(Sender: TObject);
    procedure bbt_SelectClick(Sender: TObject);
    procedure sg_Grid2CheckBoxClick(Sender: TObject; ACol,
              ARow: Integer; State: Boolean);
    procedure bbt_UpdateClick(Sender: TObject);
    procedure PageControl1Change(Sender: TObject);
    procedure bbt_Update1Click(Sender: TObject);
    procedure rgb_prtypeClick(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure bbt_PrintsClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure advcEmpListGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure advcEmpListClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure advcSalListCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure advcSalListCheckBoxClick(Sender: TObject; ACol,
      ARow: Integer; State: Boolean);
    procedure advcSalListGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure advcSalListGetEditorType(Sender: TObject; ACol,
      ARow: Integer; var AEditor: TEditorType);
    procedure advcBonusCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure advcBonusGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure advcBonusGetEditorType(Sender: TObject; ACol, ARow: Integer;
      var AEditor: TEditorType);
    procedure advcBonusCheckBoxClick(Sender: TObject; ACol, ARow: Integer;
      State: Boolean);
    procedure bbt_MailClick(Sender: TObject);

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
    Procedure Open_BNS_GBMOSALT(ID,PY_DT,ADJMT_DT,RET_DT : String);
    Function  Open_Data_F_GBRETMIT(ID,RET_DT,ADJMT_DT : String) : Integer;
    procedure CDDataSet_GB6112R_CDSet1_Open_Procedure(ID,RET_DT,ADJMT_DT : String);
    Function  F_GunTea_One_Year(ID,RET_DT,ADJMT_DT : String) : Integer;
    Function  F_Return_Bo(ID : String) : Integer;
    procedure CDDataSet_GB6220R_CDSet1_Open_Procedure(ID,ADJMT : String);
    procedure CDDataSet_GB6220R_Procedure(ID,ADJMT : String);
    procedure Procedure_Auto_GBMOSALT_Create(ID,PY_DT,ADJMT_DT,RET_DT : String);
    Procedure Open_GBMOSALT_Next_Month(ID,PY_DT : String);

    procedure DispBns(FDate, RDate, ID: String);
    procedure DispBnsN(RDate, ID: String);
    procedure DispNorest(Norest: Integer);
    procedure DoApplyBns(IsApply: Boolean);
    procedure DoApplyNorest(IsApply: Boolean);

    procedure InitGrid(aGrid: TAdvColumnGrid; DefaultCnt: Integer=2);

    procedure InitCombo_Yr(aCombo: TComboBox; Year: Integer);

    procedure GetBizInfo(var sBizNo, sBizNM, sPresi, sAddr, sPhone, sTaxID, sPSSN: String);

    procedure AttachmentFileCreate(Const FileName: String; p: PChar; query:TADOQuery);
    procedure Mail_SMTP_Setting(ID, Filename, subject: string);

  public
    { Public declarations }
     sField: string;
  end;

var
  GB6116S: TGB6116S;

implementation

uses GBDMT, mUtils, comfunc, gbr_p_ja_02 , GB6112B, GB6220B, DateUtils,
     GASPLHT,DebugPrint, uLoggerConst, uLogger;

{$R *.dfm}

procedure TGB6116S.AttachmentFileCreate(const FileName: String; p: PChar; query: TADOQuery);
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

procedure TGB6116S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     GB6116S := nil;
     Action := caFree;
end;

procedure TGB6116S.bbt_ClosesClick(Sender: TObject);
begin
     Close;
end;

procedure TGB6116S.StatusBar1DrawPanel(StatusBar: TStatusBar;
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

procedure TGB6116S.FormShow(Sender: TObject);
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

//급여데이타 select...
procedure TGB6116S.Ret_Person_GBMOSALT_Data(ID, RET_DT : String);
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
  
//2015.10.20 선택내용이 적어 정상 선택할 게 없을 경우가 있어 시작일자 변경함
//2018.03.23 오성진쌤요청 3년으로 변경
 // FDate := IntToStr(StrToInt(Copy(RDate,1,4)) - 2) + '0101';
 // FDate := IntToStr(StrToInt(Copy(RDate,1,4)) - 3) + '0101';
   //2019.10.18  오성진쌤요청 중간정산일이 아닌 급여일로 변경 및  5년으로 변경 이지은쌤
   FDate := IntToStr(StrToInt(Copy(RDate,1,4)) - 5) + '0101';
  with ADOQuery1 do
  begin
      Sql.Clear;
      Sql.Add(' SELECT * FROM  GBMOSALT ');
      Sql.Add(' WHERE (PY_DT >= ' + '''' + Trim(FDate)  + ''' ');
      Sql.Add('    AND PY_DT <= ' + '''' + Trim(RDate) + ''') ');
      Sql.Add('    AND ID = ' + '''' + Trim(ID) + ''' ');
      Sql.Add(' ORDER BY PY_DT DESC ');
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
            Cells[3, nRow] := IntToStr(FieldByName('PY_T_SUM').AsInteger);//FormatFloat('#,##0',(FieldByName('PY_T_SUM').AsInteger));
            NOREST_ALW := NOREST_ALW + FieldByName('NOREST_ALW').AsInteger;

            if (CheckCount < 3) and (Copy(PY_DT, 7, 2) = '25') then begin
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
  for nRow := 0 to advcSalList.ColCount - 1 do
  begin
      AutoSizeGridColumnSync(advcSalList, nRow);
  end;

 //2018.09.11  DispBns(FDate, RDate, ID);
 //2018.09.11 DispNorest(NOREST_ALW);
  //2018.09.11 정산로직과 동일하게 display

  DispBnsN( RDate, ID)
end;

procedure TGB6116S.DispBnsN(RDate, ID: String);
var
  MM: Integer;
  RET_FDTE : String;
begin

    RET_FDTE := Get_Pay_Befor_Year(RDate);

  with ADOQuery1 do
  begin
      Sql.Clear;
      Sql.Add(' SELECT  SUM(a.BNS)         BNS,                     ');
      Sql.Add('         SUM(a.SPC_BNS)     SPC_BNS,                 ');
      Sql.Add('         SUM(a.PTRAIN_MN)   PTRAIN_MN,               ');
      Sql.Add('         SUM(a.WFARE_ALW)   WFARE_ALW,               ');
      Sql.Add('         SUM(a.NOREST_ALW)  NOREST_ALW,             ');
      Sql.Add('         MAX(b.IN_HOSPI_DT) IN_HOSPI_DT              ');
      Sql.Add('   FROM  GBMOSALT a JOIN GBSALBCT b                  ');
      Sql.Add('     ON  a.ID = b.ID                                 ');
      Sql.Add('  WHERE (a.PY_DT >= ' + '''' + Trim(RET_FDTE)  + ''' ');
      Sql.Add('    AND a.PY_DT  <= ' + '''' + Trim(RDate) + ''')    ');
      Sql.Add('    AND a.ID = ' + '''' + Trim(ID) + '''             ');
      Open;

      with advcBonus do
      begin
         Cells[0,1] := '1';
         Cells[1,1] := '상여금';
         Cells[2,1] := '0';
         Cells[3,1] := '0';
         Cells[4,1] := '0';
         Cells[5,1] := 'Y';
         //AddCheckBox(5,1,False,False);
         //advcBonus.SetCheckBoxState(5,1,True);
         Cells[0,2] := '2';
         Cells[1,2] := '연월차';
         Cells[2,2] := '0';
         Cells[3,2] := '0';
         Cells[4,2] := '0';
         Cells[5,2] := 'Y';

         if RecordCount > 0 then
         begin
           //상여 =정기상여,특별상여 ,선택적 복지 추가
            Cells[2,1] := IntToStr(FieldByName('BNS').AsInteger + FieldByName('SPC_BNS').AsInteger+ FieldByName('WFARE_ALW').AsInteger);//FormatFloat('#,##0',(FieldByName('BNS').AsInteger));
            Cells[3,1] := '12';
            if StrToIntDef(Trim(Cells[2,1]),0) > 0 then
               Cells[4,1] := IntToStr(Trunc((StrToIntDef(Trim(Cells[2,1]),0) / StrToIntDef(Trim(Cells[3,1]),0)) * 0.1) * 10);


            Cells[2,2] := IntToStr(FieldByName('NOREST_ALW').AsInteger);
            Cells[3,2] := '12';
            if StrToIntDef(Trim(Cells[2,2]),0) > 0 then
               Cells[4,2] := IntToStr(Trunc((StrToIntDef(Trim(Cells[2,2]),0) / StrToIntDef(Trim(Cells[3,1]),0)) * 0.1) * 10);

         end;
      end;
  end;
  advcBonusCheckBoxClick(advcBonus, 5, 1, True);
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

procedure TGB6116S.DispBns(FDate, RDate, ID: String);
var
  MM: Integer;
begin
  with ADOQuery1 do
  begin
      Sql.Clear;
      Sql.Add(' SELECT  SUM(a.BNS)         BNS,                    ');
      Sql.Add('         SUM(a.SPC_BNS)     SPC_BNS,                ');
      Sql.Add('         SUM(a.PTRAIN_MN)   PTRAIN_MN,              ');
      Sql.Add('         SUM(a.WFARE_ALW)   WFARE_ALW,              ');
      Sql.Add('         MAX(b.IN_HOSPI_DT) IN_HOSPI_DT             ');
      Sql.Add('   FROM  GBMOSALT a JOIN GBSALBCT b                 ');
      Sql.Add('     ON  a.ID = b.ID                                ');
      Sql.Add('  WHERE (a.PY_DT >= ' + '''' + Trim(FDate)  + '''   ');
      Sql.Add('    AND a.PY_DT <= ' + '''' + Trim(RDate) + ''')    ');
      Sql.Add('    AND a.ID = ' + '''' + Trim(ID) + '''            ');
      Open;

      with advcBonus do
      begin
         Cells[0,1] := '1';
         Cells[1,1] := '상여금';
         Cells[2,1] := '0';
         Cells[3,1] := '0';
         Cells[4,1] := '0';

         AddCheckBox(5,1,False,False);
         advcBonus.SetCheckBoxState(5,1,True);

         if RecordCount > 0 then
         begin
           //상여 =정기상여,특별상여 ,선택적 복지 추가
            Cells[2,1] := IntToStr(FieldByName('BNS').AsInteger + FieldByName('SPC_BNS').AsInteger+ FieldByName('WFARE_ALW').AsInteger);//FormatFloat('#,##0',(FieldByName('BNS').AsInteger));

            //if (Copy(FieldByName('IN_HOSPI_DT').AsString,1,4) = Copy(FDate,1,4)) and
            //   (Copy(FDate,5,4) <> '01') then
            //begin
            //   Cells[3,1] := IntToStr(WorkedMonthInAYear(Trim(FieldByName('IN_HOSPI_DT').AsString),
            //                                             Copy(Trim(FieldByName('IN_HOSPI_DT').AsString),1,4) + '-12-31'));
            //end
            //else
               Cells[3,1] := '12';

            if StrToIntDef(Trim(Cells[2,1]),0) > 0 then
               Cells[4,1] := IntToStr(Trunc((StrToIntDef(Trim(Cells[2,1]),0) / StrToIntDef(Trim(Cells[3,1]),0)) * 0.1) * 10);
         end;
      end;
  end;
  advcBonusCheckBoxClick(advcBonus, 5, 1, True);
end;

procedure TGB6116S.DispNorest(Norest: Integer);
begin
   with advcBonus do
   begin
      Cells[0,2] := '2';
      Cells[1,2] := '월차수당';
      Cells[2,2] := IntToStr(Norest);
      Cells[3,2] := '12';
      Cells[4,2] := IntToStr(Trunc(Norest/12 * 0.1)*10);
      AddCheckBox(5,2,False,False);
      advcBonus.SetCheckBoxState(5,2,True);
      advcBonusCheckBoxClick(advcBonus, 5, 2, True);
   end;
end;

procedure TGB6116S.DoApplyBns(IsApply: Boolean);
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

procedure TGB6116S.DoApplyNorest(IsApply: Boolean);
var
  i, iApplyCnt: Integer;
begin
   for i:=0 to advcSalList.RowCount-1 do
   begin
      if Trim(advcSalList.Cells[1, i+1]) = '일반급여' then
         advcSalList.Cells[5, i+1] := '0'; // FormatFloat('#,##0', 0);
   end;

   if StrToIntDef(Trim(advcBonus.Cells[4,2]),0) = 0 then
      exit;

   if not IsApply then exit;

   for i:=0 to advcSalList.RowCount-1 do
   begin
      if Trim(advcSalList.Cells[1, i+1]) = '일반급여' then
         advcSalList.Cells[5, i+1] := advcBonus.Cells[4,2];
   end;
end;

procedure TGB6116S.InitGrid(aGrid: TAdvColumnGrid; DefaultCnt: Integer=2);
begin
   aGrid.ClearRows(1, aGrid.RowCount-1);
   aGrid.Row      := 1;
   aGrid.RowCount := DefaultCnt;
end;

procedure TGB6116S.InitCombo_Yr(aCombo: TComboBox; Year: Integer);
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

procedure TGB6116S.Ret_Person_Selected(YYYY, MM : String);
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

procedure TGB6116S.AdvStringGrid3_Clear_Pro;
begin
     pn_resnos.Caption := '';
     pn_addres.Caption := '';
     pn_payday.Caption := '';

     pn_frdate.Caption  := '';
     pn_todate.Caption  := '';
     pn_inpdat1.Caption := '';
     pn_outdat1.Caption := '';

end;

procedure TGB6116S.sg_Grid1GetCellColor(Sender: TObject; ARow,
          ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
     if ARow > 0 Then begin
        if ARow Mod 2 = 0 Then
           ABrush.Color := $00F3F3F3
        else
           ABrush.Color := clWindow;
     end;
end;

procedure TGB6116S.sg_Grid2CheckBoxClick(Sender: TObject; ACol,
          ARow: Integer; State: Boolean);
begin
;
end;

procedure TGB6116S.cb_yearClick(Sender: TObject);
begin
     bbt_select.OnClick(bbt_select);
end;

procedure TGB6116S.cb_monthClick(Sender: TObject);
begin
     bbt_select.OnClick(bbt_select);
end;

procedure TGB6116S.rgb_prtypeClick(Sender: TObject);
begin
     bbt_select.OnClick(bbt_select);
end;

procedure TGB6116S.bbt_SelectClick(Sender: TObject);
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

     If  cb_year.Text >='2020' Then
     Begin
     showmessage('2020년 이후 자료는 다른 프로그램을 이용하세요.');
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

procedure TGB6116S.PageControl1Change(Sender: TObject);
begin
  if Trim(pn_sempno.Caption) <> '' then
  begin
     if PageControl1.ActivePageIndex = 0 Then
        AdvStringGrid2_Select_Pro
     else
        AdvStringGrid3_Select_Pro;
  end;
end;


procedure TGB6116S.AdvStringGrid2_Select_Pro;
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

Function TGB6116S.Open_Data_F_GBRETMIT(ID,RET_DT,ADJMT_DT : String) : Integer;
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



procedure TGB6116S.AdvStringGrid3_Select_Pro;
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

procedure TGB6116S.bbt_UpdateClick(Sender: TObject);
var
  II, JJ : LongInt;
  Last_Month,next_Month : String;
  tmpBNS:    Integer;
  tmpNorest: Integer;
begin

     If  cb_year.Text >='2020' Then
     Begin
     showmessage('2020년 이후 자료는 다른 프로그램을 이용하세요.');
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
            if CheckBox1.Checked = True then
            begin
              Procedure_Auto_GBMOSALT_Create(Trim(pn_sempno.Caption),DeleteBar(Trim(advcSalList.Cells[2,II])),Panel25.Caption,DeleteBar(Trim(pn_outdat.Caption)));
              Break;
            end;
            Try
              Open_GBMOSALT(Trim(pn_sempno.Caption),DeleteBar(Trim(advcSalList.Cells[2,II])),Panel25.Caption,DeleteBar(Trim(pn_outdat.Caption)));

              if CDSet1.Locate('ID;ADJMT_DT;RET_DT;PY_YM', VarArrayOf([Trim(pn_sempno.Caption),
                                                                       DeleteBar(Trim(pn_outdat.Caption)),
                                                                       Trim(Panel25.Caption),
                                                                        Copy(Trim(advcSalList.Cells[2,II]),1,4) + Copy(Trim(advcSalList.Cells[2,II]),6,2)]),
                                                                        [loPartialKey])  then
              begin
                if Trim(jobtype_cd.Caption) = '16' then
                Continue
                else
                CDSet1.Edit
              end
              else
                CDSet1.Append;

              next_Month := Copy(Trim(advcSalList.Cells[2,II]),1,4) + Copy(Trim(advcSalList.Cells[2,II]),6,2);
              if (Last_Month < next_Month) then Last_Month := next_Month;

              CDSet1.FieldByName('ID').AsString           := Trim(pn_sempno.Caption);
              CDSet1.FieldByName('ADJMT_DT').AsString     := DeleteBar(Trim(Panel25.Caption));
              CDSet1.FieldByName('RET_DT').AsString       := DeleteBar(Trim(pn_outdat.Caption));
              CDSet1.FieldByName('PY_YM').AsString        := Copy(Trim(advcSalList.Cells[2,II]),1,4)     + Copy(Trim(advcSalList.Cells[2,II]),6,2);       // 기본급여   //2013.10.22 장기근속수당 본봉에 포함
              CDSet1.FieldByName('BASIC_PY').AsInteger    := CDSet1.FieldByName('BASIC_PY').AsInteger    + ADOQuery1.FieldByName('PYMT_BON').AsInteger + ADOQuery1.FieldByName('PTM_PTMPY').AsInteger +  ADOQuery1.FieldByName('LTERM_ALW').AsInteger;;
              CDSet1.FieldByName('DUTY_ALW').AsInteger    := CDSet1.FieldByName('DUTY_ALW').AsInteger    + ADOQuery1.FieldByName('DUTY_ALW').AsInteger;    // 직책수당
              CDSet1.FieldByName('JOB_ALW').AsInteger     := CDSet1.FieldByName('JOB_ALW').AsInteger     + ADOQuery1.FieldByName('JOB_ALW').AsInteger;     // 직무수당
              CDSet1.FieldByName('TECH_ALW').AsInteger    := CDSet1.FieldByName('TECH_ALW').AsInteger    + ADOQuery1.FieldByName('TECH_ALW').AsInteger;    // 기술수당
             // CDSet1.FieldByName('LTERM_ALW').AsInteger   := CDSet1.FieldByName('LTERM_ALW').AsInteger   + ADOQuery1.FieldByName('LTERM_ALW').AsInteger;   // 장기근속수당
              CDSet1.FieldByName('SPEC_ALW').AsInteger    := CDSet1.FieldByName('SPEC_ALW').AsInteger    + ADOQuery1.FieldByName('SPEC_ALW').AsInteger;    // 별정수당
              CDSet1.FieldByName('DNGR_ALW').AsInteger    := CDSet1.FieldByName('DNGR_ALW').AsInteger    + ADOQuery1.FieldByName('DNGR_ALW').AsInteger;    // 위험수당
              CDSet1.FieldByName('TRAF_SPRT_M').AsInteger := CDSet1.FieldByName('TRAF_SPRT_M').AsInteger + ADOQuery1.FieldByName('TRAF_SPRT_M').AsInteger; // 교통보조비
              CDSet1.FieldByName('TRT_ALW').AsInteger     := CDSet1.FieldByName('TRT_ALW').AsInteger     + ADOQuery1.FieldByName('TRT_ALW').AsInteger;     // 진료수당
              CDSet1.FieldByName('PRTRT_ALW').AsInteger   := CDSet1.FieldByName('PRTRT_ALW').AsInteger   + ADOQuery1.FieldByName('PRTRT_ALW').AsInteger;   // 지정진료수당
              CDSet1.FieldByName('MEAL_SPRT_M').AsInteger := CDSet1.FieldByName('MEAL_SPRT_M').AsInteger + ADOQuery1.FieldByName('MEAL_SPRT_M').AsInteger; // 급식보조비
              CDSet1.FieldByName('LVSPRT_ALW').AsInteger  := CDSet1.FieldByName('LVSPRT_ALW').AsInteger  + ADOQuery1.FieldByName('LVSPRT_ALW').AsInteger;  // 가계보조수당
              CDSet1.FieldByName('FXMN_ALW').AsInteger    := CDSet1.FieldByName('FXMN_ALW').AsInteger    + ADOQuery1.FieldByName('FXMN_ALW').AsInteger;    // 정액수당
              CDSet1.FieldByName('HOLI_ALW').AsInteger    := CDSet1.FieldByName('HOLI_ALW').AsInteger    + ADOQuery1.FieldByName('HOLI_ALW').AsInteger;    // 휴일근무수당
              CDSet1.FieldByName('OT_ALW').AsInteger      := CDSet1.FieldByName('OT_ALW').AsInteger      + ADOQuery1.FieldByName('OT_ALW').AsInteger;      // 시간외수당
              CDSet1.FieldByName('NGT_ALW').AsInteger     := CDSet1.FieldByName('NGT_ALW').AsInteger     + ADOQuery1.FieldByName('NGT_ALW').AsInteger;     // 야간근무수당

              CDSet1.FieldByName('MNTR_ALW').AsInteger    := CDSet1.FieldByName('MNTR_ALW').AsInteger    + ADOQuery1.FieldByName('MNTR_ALW').AsInteger;    // 출납수당코드
              CDSet1.FieldByName('AUDT_ALW').AsInteger    := CDSet1.FieldByName('AUDT_ALW').AsInteger    + ADOQuery1.FieldByName('AUDT_ALW').AsInteger;    // 감사수당코드
              CDSet1.FieldByName('NNGT_ALW').AsInteger    := CDSet1.FieldByName('NNGT_ALW').AsInteger    + ADOQuery1.FieldByName('NNGT_ALW').AsInteger;    // 통상야근수당
              CDSet1.FieldByName('COO_TRT_ALW').AsInteger := CDSet1.FieldByName('COO_TRT_ALW').AsInteger + ADOQuery1.FieldByName('COO_TRT_ALW').AsInteger; // 야간근무가산금

              if ((Trim(Jobtype_cd.Caption) = '16') and (F_GunTea_One_Year(Trim(pn_sempno.Caption),DeleteBar(Trim(pn_outdat.Caption)),Trim(Panel25.Caption)) > 0)) then  //전공의 보건수당
                CDSet1.FieldByName('OTH2_ALW').AsInteger  := CDSet1.FieldByName('OTH2_ALW').AsInteger    + F_Return_Bo(Trim(pn_sempno.Caption))            // 보건수당
              else
                CDSet1.FieldByName('OTH2_ALW').AsInteger  := CDSet1.FieldByName('OTH2_ALW').AsInteger    + ADOQuery1.FieldByName('OTH2_ALW').AsInteger;

              CDSet1.FieldByName('OTH5_ALW').AsInteger    := CDSet1.FieldByName('OTH5_ALW').AsInteger    + ADOQuery1.FieldByName('OTH5_ALW').AsInteger;
              CDSet1.FieldByName('BNS_ALW').AsInteger     := CDSet1.FieldByName('BNS_ALW').AsInteger     + ADOQuery1.FieldByName('BNS_ALW').AsInteger;              
              CDSet1.FieldByName('FAMLY_ALW').AsInteger   := CDSet1.FieldByName('FAMLY_ALW').AsInteger   + ADOQuery1.FieldByName('FAMLY_ALW').AsInteger;
              CDSet1.FieldByName('SDAY_ALW').AsInteger    := CDSet1.FieldByName('SDAY_ALW').AsInteger    + ADOQuery1.FieldByName('SDAY_ALW').AsInteger;    //  장애인의 날 행사수당

              CDSet1.FieldByName('DWOO_ALW').AsInteger    := CDSet1.FieldByName('DWOO_ALW').AsInteger    + ADOQuery1.FieldByName('DWOO_ALW').AsInteger;    // 대우수당
              CDSet1.FieldByName('PROF_RSRCH').AsInteger  := CDSet1.FieldByName('PROF_RSRCH').AsInteger  + ADOQuery1.FieldByName('PROF_RSRCH').AsInteger;  // 교수직 연구비
              CDSet1.FieldByName('OTH_D_MN2').AsInteger   := CDSet1.FieldByName('OTH_D_MN2').AsInteger   + ADOQuery1.FieldByName('OTH_D_MN2').AsInteger;   // 생리휴가


              CDSet1.FieldByName('RSRCH_ALW').AsInteger   := CDSet1.FieldByName('RSRCH_ALW').AsInteger   + ADOQuery1.FieldByName('RSRCH_ALW').AsInteger;   // 연구보조비
              CDSet1.FieldByName('TEXT_RSRCH').AsInteger  := CDSet1.FieldByName('TEXT_RSRCH').AsInteger  + ADOQuery1.FieldByName('TEXT_RSRCH').AsInteger;  // 교재연구비
              CDSet1.FieldByName('NT_TEACH_S').AsInteger  := CDSet1.FieldByName('NT_TEACH_S').AsInteger  + ADOQuery1.FieldByName('NT_TEACH_S').AsInteger;  // 국고교원보조

//              tmpBNS    := tmpBNS + StrToIntDef(Trim(advcSalList.Cells[4, II]),0);
//              tmpNorest := tmpNorest + StrToIntDef(Trim(advcSalList.Cells[5, II]),0);

              CDSet1.FieldByName('EDIT_DT').AsString      := DateToStr2(NOW);
              CDSet1.FieldByName('EDIT_ID').AsString      := s_UserId;
              CDSet1.Post;
            Except
                on E: Exception  do
                begin
                end;
            end;

        end;
     end;

     //Last_Month := Copy(Trim(advcSalList.Cells[2,1]),1,4) + Copy(Trim(advcSalList.Cells[2,1]),6,2);
//     next_Month := '';
//     next_Month := Get_Pay_Next_Month(Last_Month+ '01');  //다음월..
     //Open_GBMOSALT_Next_Month(Trim(pn_sempno.Caption),next_Month);
     //
     //with ADOQuery2 do
     //begin
     //   Sql.Clear;
     //   Sql.Add(' UPDATE GBRETDTT SET ');
     //   Sql.Add('      HOLI_ALW     =   ISNULL(HOLI_ALW,0)    +   :HOLI_ALW     ,');
     //   Sql.Add('      OT_ALW       =   ISNULL(OT_ALW,0)      +   :OT_ALW       ,');
     //   Sql.Add('      NGT_ALW      =   ISNULL(NGT_ALW,0)     +   :NGT_ALW      ,');
     //   Sql.Add('      NOREST_ALW   =   ISNULL(NOREST_ALW,0)  +   :NOREST_ALW   ,');
     //   Sql.Add('      NPEN_DCSN    =   ISNULL(NPEN_DCSN,0)   +   :NPEN_DCSN    ,');
     //   Sql.Add('      SDAY_ALW     =   ISNULL(SDAY_ALW,0)    +   :SDAY_ALW     ,');
     //   Sql.Add('      COO_TRT_ALW  =   ISNULL(COO_TRT_ALW,0) +   :COO_TRT_ALW   ');
     //   Sql.Add(' WHERE ID = '        + '''' + Trim(pn_sempno.Caption) + ''' ');
     //   Sql.Add('   AND  RET_DT = '   + '''' + Trim(DeleteBar(Trim(pn_outdat.Caption))) + ''' ');
     //   Sql.Add('   AND  ADJMT_DT = ' + '''' + Trim(DeleteBar(Trim(Panel25.Caption))) + ''' ');
     //   Sql.Add('   AND  PY_YM = '    + '''' + Trim(Last_Month) + ''' ');
     //
     //   Parameters.ParamByName('HOLI_ALW'  ).Value   := ADOQuery1.FieldByName('HOLI_ALW').AsInteger;
     //   Parameters.ParamByName('OT_ALW'    ).Value   := ADOQuery1.FieldByName('OT_ALW').AsInteger;
     //   Parameters.ParamByName('NGT_ALW'   ).Value   := ADOQuery1.FieldByName('NGT_ALW').AsInteger;
     //   Parameters.ParamByName('SDAY_ALW'   ).Value  := ADOQuery1.FieldByName('SDAY_ALW').AsInteger;
     //   Parameters.ParamByName('COO_TRT_ALW' ).Value := ADOQuery1.FieldByName('COO_TRT_ALW').AsInteger;
     //   Parameters.ParamByName('NOREST_ALW'  ).Value := ADOQuery1.FieldByName('NOREST_ALW').AsInteger;
//   //     Parameters.ParamByName('NOREST_ALW'  ).Value := tmpNorest;//ADOQuery1.FieldByName('NOREST_ALW').AsInteger;
     //   Parameters.ParamByName('NPEN_DCSN'   ).Value := ADOQuery1.FieldByName('NPEN_DCSN').AsInteger;
     //   ExecSql;
     //end;



     Open_BNS_GBMOSALT(Trim(pn_sempno.Caption),DeleteBar(Trim(advcSalList.Cells[2,II])),Panel25.Caption,DeleteBar(Trim(pn_outdat.Caption)));

     with ADOQuery2 do
     begin
        Sql.Clear;
        Sql.Add(' UPDATE GBRETDTT SET                                      ');
        Sql.Add('        BNS        = :BNS        ,                        ');
        Sql.Add('        SPC_BNS    = :SPC_BNS    ,                        ');
        Sql.Add('        PTRAIN_MN  = :PTRAIN_MN  ,                        ');
        Sql.Add('        ATT_ALW    = :ATT_ALW    ,                        ');
        Sql.Add('        TVAC_BON   = :TVAC_BON   ,                        ');
        Sql.Add('        STVAC_BON  = :STVAC_BON  ,                        ');
        Sql.Add('        FX_EDU_S   = :FX_EDU_S   ,                        ');
        Sql.Add('        TEXT_RSRCH = :TEXT_RSRCH ,                        ');
        Sql.Add('        OTH1_ALW   = :OTH1_ALW   ,                        ');
        Sql.Add('        NPEN_DCSN  = ISNULL(NPEN_DCSN,0) + :NPEN_DCSN    ,');
        Sql.Add('        NOREST_ALW = ISNULL(NOREST_ALW,0) + :NOREST_ALW   ');
        Sql.Add('  WHERE ID = '       + '''' + Trim(pn_sempno.Caption) + ''' ');
        Sql.Add('    AND RET_DT = '   + '''' + Trim(DeleteBar(Trim(pn_outdat.Caption))) + ''' ');
        Sql.Add('    AND ADJMT_DT = ' + '''' + Trim(DeleteBar(Trim(Panel25.Caption))) + ''' ');
        Sql.Add('    AND PY_YM = '    + '''' + Trim(Last_Month) + ''' ');
        Parameters.ParamByName('BNS'       ).Value  :=  ADOQuery1.FieldByName('BNS').AsInteger;
//        Parameters.ParamByName('BNS'       ).Value  := tmpBNS;

        Parameters.ParamByName('SPC_BNS'   ).Value  :=  ADOQuery1.FieldByName('SPC_BNS').AsInteger;
        Parameters.ParamByName('PTRAIN_MN' ).Value  :=  ADOQuery1.FieldByName('PTRAIN_MN').AsInteger;
        Parameters.ParamByName('ATT_ALW'   ).Value  :=  ADOQuery1.FieldByName('ATT_ALW').AsInteger;
        Parameters.ParamByName('TVAC_BON'  ).Value  :=  ADOQuery1.FieldByName('TVAC_BON').AsInteger;
        Parameters.ParamByName('STVAC_BON' ).Value  :=  ADOQuery1.FieldByName('STVAC_BON').AsInteger;
        Parameters.ParamByName('FX_EDU_S'  ).Value  :=  ADOQuery1.FieldByName('FX_EDU_S').AsInteger;
        Parameters.ParamByName('TEXT_RSRCH').Value  :=  ADOQuery1.FieldByName('TEXT_RSRCH').AsInteger;
        Parameters.ParamByName('OTH1_ALW'  ).Value  :=  ADOQuery1.FieldByName('OTH1_ALW').AsInteger;
        Parameters.ParamByName('NPEN_DCSN' ).Value  :=  ADOQuery1.FieldByName('NPEN_DCSN').AsInteger;
        Parameters.ParamByName('NOREST_ALW').Value  :=  ADOQuery1.FieldByName('NOREST_ALW').AsInteger;
//        Parameters.ParamByName('NOREST_ALW').Value  :=  tmpNorest;
        ExecSql;
     end;

     gbr_calc02_proc(CDSet1.FieldByName('ADJMT_DT').AsString,  {일자}
                     s_UserId,
                     CDSet1.FieldByName('ID').AsString,
                     Memo1); {처리할 개인번호 배열}
     Screen.Cursor := crDefault;
     StatusBar1.Panels.Items[1].Text := '▶ 퇴직금작업이 완료 되었습니다...';
     StatusBar1.Update;
     PageControl1.ActivePageIndex := 1;
     PageControl1Change(PageControl1);
end;


Procedure TGB6116S.Open_GBMOSALT_Next_Month(ID,PY_DT : String);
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


Function TGB6116S.CDSet1_Open_Procedure(ID,RET_DT,ADJMT_DT,PY_DT : String) : Integer;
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



Function TGB6116S.F_GunTea_One_Year(ID,RET_DT,ADJMT_DT : String) : Integer;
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

Procedure TGB6116S.Open_GBMOSALT(ID,PY_DT,ADJMT_DT,RET_DT : String);
begin
   with ADOQuery1 do
   begin
      Sql.Clear;
      if (Trim(Jobtype_cd.Caption) <> '16') and (Trim(Jobtype_cd.Caption) <> '97') then
      begin
          Sql.Add(' SELECT *  FROM GBMOSALT ');
          Sql.Add('  WHERE ID = ' + '''' + Trim(ID) + ''' ');
          if Trim(RET_DT) <> '' then
          Sql.Add('    AND  PY_DT = ' + '''' + Trim(PY_DT) + ''' ');
      end
      else
      begin
        if (F_GunTea_One_Year(ID,RET_DT,ADJMT_DT) < 0) then
        begin
          Sql.Add(' SELECT *  FROM GBMOSALT ');
          Sql.Add('  WHERE ID = ' + '''' + Trim(ID) + ''' ');
          if Trim(RET_DT) <> '' then
          Sql.Add('    AND  PY_DT = ' + '''' + Trim(PY_DT) + ''' ');
        end
        else
        begin
          Sql.Add(' SELECT *  FROM GBMOSALT_BASIC ');
          if (Trim(Jobtype_cd.Caption) = '16') or (Trim(Jobtype_cd.Caption) = '97') then
          begin
              Sql.Add('  WHERE JOBTYPE_CD = ' + '''' + Trim(Jobtype_cd.Caption) + ''' ');
              Sql.Add('    AND POSRK_CD = ' + '''' + Trim(POSRK_CD.Caption) + ''' ');
          end;
        end;
      end;
      Open;
   end;
end;



Procedure TGB6116S.Open_BNS_GBMOSALT(ID,PY_DT,ADJMT_DT,RET_DT : String);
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




Function TGB6116S.Delete_GBRETDTT(ID,RET_DT,ADJMT_DT : String) : Integer;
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

procedure TGB6116S.bbt_Update1Click(Sender: TObject);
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

procedure TGB6116S.CDDataSet_GB6112R_CDSet1_Open_Procedure(ID,RET_DT,ADJMT_DT : String);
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


procedure TGB6116S.N2Click(Sender: TObject);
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

procedure TGB6116S.N1Click(Sender: TObject);
var
   nTemp,nTemp1 : Integer;
   s:string;
begin
   GB6220R := TGB6220R.Create(Application);
   GB6220R.QuickRep1.PreviewInitialState := wsMaximized;
   (*#+----------------------------------------------------------------------------+
   #|      RPC Name        : gba_sel_GBRETMIT6220                                |
   #|      Description     : 퇴직내역테이블을 조회한다.                          |
   #|                        퇴직금 산출내역서 레포트에서 필요                   |
   #|      Relational Table: GBRETMIT, GBRETMIT, GBRETDTT, GBYRADJT              |
   #+----------------------------------------------------------------------------+*)
   CDDataSet_GB6220R_Procedure(Trim(pn_sempno.Caption),Trim(Panel25.Caption));
   if ADOQuery1.RecordCount < 1 then
   begin
        ShowMessage('자료가 없습니다.');
        GB6220R.Close;
        Exit;
   end;

   with  GB6220R do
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
//     if Trim(ADOQuery1.FieldByName('HALF_DATE').AsString) <> '' then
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

     QRLabel59.Caption :=  FormatFloat('#,##0',ADOQuery1.FieldByName('TSUDANG_ALW').AsInteger);    // 합계
     QRLabel60.Caption :=  FormatFloat('#,##0',ADOQuery1.FieldByName('TBNS_ALW').AsInteger);       // 합계


     QRLabel67.Caption := '{' + QRLabel59.Caption + ' + '  + '(' + QRLabel60.Caption + '/4)} / 3 = ' // 평균임금
                          + FormatFloat('#,##0',ADOQuery1.FieldByName('AVR_SALARY').AsInteger);
     QRLabel68.Caption := FormatFloat('#,##0',ADOQuery1.FieldByName('RET_MONY').AsInteger);         // 퇴직금

     //누진퇴직금
     if ADOQuery1.FieldByName('RPT_BORA_RET_MONY').AsInteger = 0 then  QRChildBand5.Height := 0;
     QRLabel69.Caption := FormatFloat('#,##0',ADOQuery1.FieldByName('AVR_SALARY').AsInteger) + ' * '
                        + FormatFloat('#,###.##',ADOQuery1.FieldByName('RETMN_APP').AsFloat) + ' = '
                        + FormatFloat('#,##0',ADOQuery1.FieldByName('RPT_BORA_RET_MONY').AsInteger);

     //nTemp1 := StrToInt(ADOQuery1.FieldByName('ACCU_RET_M3_YR').AsString) - StrToInt(ADOQuery1.FieldByName('ACCU_RET_M2_YR').AsString);
     nTemp1 := StrToInt(ADOQuery1.FieldByName('ACCU_MON').AsString) - StrToInt(ADOQuery1.FieldByName('ACCU_RET_M2_MON').AsString);
     nTemp1 := nTemp1 mod 12;
     nTemp1 := StrToInt(ADOQuery1.FieldByName('ACCU_RET_M2_MON').AsString) mod 12;
     //잔여개월퇴직금
     if ADOQuery1.FieldByName('RPT_MON_MONY').AsInteger = 0 then QRChildBand6.Height := 0;

     QRLabel70.Caption := FormatFloat('#,##0',ADOQuery1.FieldByName('AVR_SALARY').AsInteger) + ' * '  + IntToStr(nTemp1) + '/12 * '
                        + FormatFloat('#,###.##',ADOQuery1.FieldByName('NU_JAN_REL').AsFloat) + ' = '
                        + FormatFloat('#,##0',ADOQuery1.FieldByName('RPT_MON_MONY').AsInteger);

     //누진퇴직금
     if ADOQuery1.FieldByName('RPT_BORA_RET_ALW').AsInteger = 0 then QRChildBand7.Height := 0;
     QRLabel71.Caption := FormatFloat('#,##0',ADOQuery1.FieldByName('AVR_SALARY').AsInteger) + ' * '
                        + FormatFloat('#,##0',ADOQuery1.FieldByName('ACCU_RET_M1_MON').AsInteger) + '/12 = '
                        + FormatFloat('#,##0',ADOQuery1.FieldByName('RPT_BORA_RET_ALW').AsInteger);

     QRChildBand8.Enabled := False;
     //퇴직수당
     QRLabel72.Caption := '(' + FormatFloat('#,##0',ADOQuery1.FieldByName('AVR_SALARY').AsInteger) + ' * '
                        + ADOQuery1.FieldByName('ACCU_MON').AsString + '/12 * ' + ADOQuery1.FieldByName('RPT_RET_ALW_APP').AsString + '%) * 90% = '
                        + FormatFloat('#,##0',ADOQuery1.FieldByName('RET_ALW').AsInteger);

     QRLabel75.Caption := '퇴직금 '+ QRLabel68.Caption;
     if ADOQuery1.FieldByName('NPEN_BON').AsInteger <> 0 then
     QRLabel75.Caption := QRLabel75.Caption + ' -  퇴직전환금 ' + FormatFloat('#,##0',ADOQuery1.FieldByName('NPEN_BON').AsInteger) +
                       ' = ' + FormatFloat('#,##0',ADOQuery1.FieldByName('RET_ALW').AsInteger + ADOQuery1.FieldByName('RET_MONY').AsInteger - ADOQuery1.FieldByName('NPEN_BON').AsInteger)
     else
     QRLabel75.Caption := QRLabel75.Caption + ' = ' + FormatFloat('#,##0',ADOQuery1.FieldByName('RET_ALW').AsInteger + ADOQuery1.FieldByName('RET_MONY').AsInteger);
   end;

   {system-date를 가져와서 레포트에 찍는 루틴}
   GBDMS.CDSet_Sysdate.Active := True;
   //GB6220R.qrlb_Sysdate.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value + '년 '
   //                              + GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value + '월 '
   //                              + GBDMS.CDSet_Sysdate.FieldByName('SYS_D').Value + '일';
   GBDMS.CDSet_Sysdate.Active := False;
   CDDataSet_GB6220R_CDSet1_Open_Procedure(Trim(pn_sempno.Caption),DeleteBar(Trim(Panel25.Caption)));

   GB6220R.QuickRep1.Preview;
   GB6220R.Close;
end;

{
procedure TGB6116S.CDDataSet_GB6220R_CDSet1_Open_Procedure(ID,ADJMT : String);
begin
  with GB6220R do
  begin
      with CDSet1 do
      begin
        Sql.Clear;
        Sql.Add('SELECT * FROM GBRETDTT ');
        Sql.Add('   WHERE  ID = ' + '''' + Trim(ID) + ''' ');
        Sql.Add('     AND  ADJMT_DT = ' + '''' + Trim(ADJMT) + ''' ');
        Sql.Add(' ORDER BY PY_YM DESC  ');
        Open;
      end;
  end;
end;
}
procedure TGB6116S.CDDataSet_GB6220R_CDSet1_Open_Procedure(ID, ADJMT : String);
begin
  with GB6220R.CDSet1 do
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

procedure TGB6116S.CDDataSet_GB6220R_Procedure(ID,ADJMT : String);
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



procedure TGB6116S.BitBtn1Click(Sender: TObject);
begin
  with ADOQuery2 do
  begin
    Sql.Clear;
    Sql.Add(' SELECT * FROM  GBRETMIT ');
    //Sql.Add('   WHERE  RET_DT = ' + '''' + Trim(RET_DT) + ''' ');
    //Sql.Add('    AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
    Open;
  end;
end;

procedure TGB6116S.bbt_PrintsClick(Sender: TObject);
var
 i_point: TPoint;
 left_pos, top_pos: Integer;
begin
{ i_point := ClientToScreen(i_point);
 left_pos := i_point.X + Panel5.Left ;
 top_pos  := i_point.Y + Panel5.Top ;

 PopupMenu1.Popup(left_pos + bbt_Prints.Left-40 , top_pos + bbt_Prints.Top ++ bbt_Prints.Height );
}
 GetCursorPos(i_point);
 PopupMenu1.Popup(i_point.X  , i_point.Y +10  );

//  PopupMenu1.Popup(GB6116S.Left + bbt_Prints.Left + 10,GB6116S.Top + bbt_Prints.Top + 90);
end;


Function TGB6116S.F_Return_Bo(ID : String) : Integer;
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


procedure TGB6116S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F12 then
  begin
    if Memo1.Visible = False then Memo1.Visible := True else Memo1.Visible := False;
  end;
end;



procedure TGB6116S.Procedure_Auto_GBMOSALT_Create(ID,PY_DT,ADJMT_DT,RET_DT : String);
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
    //CDSet1.FieldByName('LTERM_ALW').AsInteger     := CDSet1.FieldByName('LTERM_ALW').AsInteger     +  ADOQuery1.FieldByName('LTERM_ALW').AsInteger;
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

procedure TGB6116S.advcEmpListGetCellColor(Sender: TObject; ARow,
  ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
   if ARow > 0 Then begin
      if ARow Mod 2 = 0 Then
         ABrush.Color := $00F3F3F3
      else
         ABrush.Color := clWindow;
   end;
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

procedure TGB6116S.advcEmpListClickCell(Sender: TObject; ARow,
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

procedure TGB6116S.InitControl;
begin
   pn_sempno.Caption := '';
   pn_krname.Caption := '';
   pn_inpdat.Caption := '';
   pn_outdat.Caption := '';
   pn_jobcnt.Caption := '';
end;

procedure TGB6116S.advcSalListCanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
   CanEdit := False;
   if ARow > 0 Then begin
      if ACol = 6 Then CanEdit := True;
   end;
end;

procedure TGB6116S.advcSalListCheckBoxClick(Sender: TObject; ACol,
  ARow: Integer; State: Boolean);
begin
   if ARow > 0 Then begin
      if State = True Then
         advcSalList.Cells[7,ARow] := 'Y'
      else
         advcSalList.Cells[7,ARow] := 'N';
   end;
end;

procedure TGB6116S.advcSalListGetCellColor(Sender: TObject; ARow,
  ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
   if ARow > 0 Then begin
      if ARow Mod 2 = 0 Then
         ABrush.Color := $00F3F3F3
      else
         ABrush.Color := clWindow;
   end;
end;

procedure TGB6116S.advcSalListGetEditorType(Sender: TObject; ACol,
  ARow: Integer; var AEditor: TEditorType);
begin
   AEditor := edNormal;
   if ARow > 0 Then begin
      if ACol = 6 Then AEditor := edCheckBox;
   end;
end;

procedure TGB6116S.advcBonusCanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
   CanEdit := False;
   if ARow > 0 Then
   begin
      if ACol = 5 Then CanEdit := True;
   end;
end;

procedure TGB6116S.advcBonusGetCellColor(Sender: TObject; ARow,
  ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
   if ARow > 0 Then begin
      if ARow Mod 2 = 0 Then
         ABrush.Color := $00F3F3F3
      else
         ABrush.Color := clWindow;
   end;
end;

procedure TGB6116S.advcBonusGetEditorType(Sender: TObject; ACol,
  ARow: Integer; var AEditor: TEditorType);
begin
   AEditor := edNormal;
   if ARow > 0 Then begin
      if ACol = 6 Then AEditor := edCheckBox;
   end;
end;

procedure TGB6116S.advcBonusCheckBoxClick(Sender: TObject; ACol,
  ARow: Integer; State: Boolean);
begin
   if ARow > 0 Then
   begin
      if ARow = 1 then
         DoApplyBns(State)
      else
         DoApplyNorest(State);
   end;

end;

procedure TGB6116S.GetBizInfo(var sBizNo, sBizNM, sPresi, sAddr, sPhone, sTaxID, sPSSN: String);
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


procedure TGB6116S.bbt_MailClick(Sender: TObject);
var
  subject: String;
  email: String;
  sDate, Calc_ID, sHtml_String, TempString, File_Name, Path_String: string;
  sDoc: String;
  i: Integer;
begin

  sDate   := '';
  sDoc    := '';
  //  sDate    := advcEmpList.Cells[1,advcEmpList.Row];   //중간정산일
  sDate    :=Panel25.Caption;                             //중간작업일 무슨 차인겨..?
  sDate    := StringReplace(sDate, '-', '', [rfReplaceAll ]);

  subject := copy(sDate,1,4) + '년 중간퇴직금 산출내역서';

  {조회 일자 받아오기}
  Path_String := ExtractFileDir(Application.ExeName);
  Path_String := Path_String + '\mail';
  CreateDir(Path_String);


  Calc_ID := advcEmpList.Cells[2,advcEmpList.Row];


  if (Calc_ID = '')  then Exit;

  sHtml_String := '';
  GASPLHS := TGASPLHS.create(Application);
  GASPLHS.Lbl_Message.Caption := '발송중입니다...';
  GASPLHS.Show;
  GASPLHS.Refresh;
  try

    sHtml_String :=  rec_YearPay.Text    ;

    BEGIN
      with CDSet2 do begin
        Sql.Clear;
        Sql.BeginUpdate;

        Sql.Add('SELECT B.ID                       ID                                                                          ');
        Sql.Add('      ,B.NM                       NM                                                                          ');
        Sql.Add('      ,B.COST_UNT_NAME            COST_UNT_NAME                                                               ');
        Sql.Add('      ,B.JOBTYPE_NAME             JOBTYPE                                                                     ');
        Sql.Add('      ,B.POSRK_NAME               POSRK                                                                       ');
        Sql.Add('      ,B.e_mail                   email           /*명세서E-Mail*/                                            ');
        Sql.Add('      ,C.RET_DT                   RET_DT          /*중간정산일   */                                           ');
        Sql.Add('      ,SubString(C.RET_DT,1,4)+''-''+SubString(C.RET_DT,5,2) +''-''+SubString(C.RET_DT,7,2)     YEAR          ');
//        Sql.Add('      ,SubString(C.RET_DT,5,2)    M                                                                           ');
        Sql.Add('      ,SUM(C.BASIC_PY   )         nchBASIC_PY     /*기본급여    */                                            ');
        Sql.Add('      ,SUM(C.DUTY_ALW   )         nchDUTY_ALW     /*직책수당    */                                            ');
        Sql.Add('      ,SUM(C.OTH5_ALW   )         nchOTH5_ALW     /*장애인진료수당 */                                         ');
        Sql.Add('      ,SUM(C.FAMLY_ALW  )         nchFAMLY_ALW    /*가족수당    */                                            ');
        Sql.Add('      ,SUM(C.OT_ALW + C.HOLI_ALW) nchOT_ALW       /*시간외수당   */                                           ');
        Sql.Add('      ,SUM(C.BNS        )         nchBNS          /*성과수당     */                                             ');
        Sql.Add('      ,SUM(C.NOREST_ALW )         nchNOREST_ALW   /*연월차수당   */                                           ');
        Sql.Add('      ,SUM(C.SPC_BNS    )         nchSPC_BNS      /*선택적복지 2013년부터 있음*/                                          ');
        Sql.Add('      ,isnull(A.AVR_SALARY,0 )    nchAVR_SALARY   /*평균임금  */                                              ');
        Sql.Add('      ,isnull(A.RET_MONY,0   )    nchRET_MONY     /*퇴직금    */                                              ');
//        Sql.Add('      ,SUM(A.RPT_BORA_RET_MONY)   nchRPT_BORA_RET_MONY/*누진퇴직금*/                                          ');
//        Sql.Add('      ,SUM(A.RPT_MON_MONY)        nchRPT_MON_MONY /*잔여개월퇴직금*/                                          ');
//        Sql.Add('      ,SUM(A.RET_ALW     )        nchRET_ALW      /*퇴직수당*/                                                ');
       // Sql.Add('      ,SUM(C.BASIC_PY +C.DUTY_ALW + C.OTH5_ALW + C.FAMLY_ALW + C.OT_ALW + C.HOLI_ALW ) nchGBNOR /*급여계*/    ');
       // Sql.Add('      ,SUM(C.BNS +  C.NOREST_ALW)  nchGBSANG      /*상여계*/                                                  ');
        //2013.04.25 합계테이블이 있네..--;;
        Sql.Add('      ,isnull(A.TSUDANG_ALW  ,0 )    nchGBNOR /*급여계*/                                                   ');
        Sql.Add('      ,isnull(A.TBNS_ALW,0   )       nchGBSANG      /*상여계*/                                             ');
        Sql.Add('  FROM GBRETMIT A, GAINSAMT_VIEW B, GBRETDTT C                                                             ');
        Sql.Add('WHERE  1=1                                                                                                 ');
        Sql.Add('   AND A.ID = B.ID                                                                                         ');
        Sql.Add('   AND A.ID = C.ID                                                                                         ');
        Sql.Add('   AND A.MID_RET_DT = C.RET_DT                                                                             ');
        if (sDate <> '') then begin
        //중간정산작업일
         Sql.Add('   AND A.ADJMT_DT  = ' + '''' + Trim(sDate)   + '''    ');
        //중간정산일
        // Sql.Add('   AND C.RET_DT  = ' + '''' + Trim(sDate)   + '''    ');
        //Sql.Add('   AND A.ID = ''2009073''                                                                                    ');
        end;
        if Trim(Calc_ID) <> '' then begin
          Sql.Add(' AND A.ID    = ' + '''' + Trim(Calc_ID) + '''    ');
        end;
        Sql.Add('GROUP BY  B.ID                                                                                             ');
        Sql.Add('         ,B.NM                                                                                             ');
        Sql.Add('         ,B.COST_UNT_NAME                                                                                  ');
        Sql.Add('         ,B.JOBTYPE_NAME                                                                                   ');
        Sql.Add('         ,B.POSRK_NAME                                                                                     ');
        Sql.Add('         ,B.e_mail                                                                                         ');
        Sql.Add('         ,C.RET_DT                                                                                         ');
        Sql.Add('         ,SubString(C.RET_DT,1,4)+''-''+SubString(C.RET_DT,5,2) +''-''+SubString(C.RET_DT,7,2)             ');
        Sql.Add('         ,isnull(A.AVR_SALARY,0 )                                                                          ');
        Sql.Add('         ,isnull(A.RET_MONY,0   )                                                                          ');
        Sql.Add('         ,isnull(A.TSUDANG_ALW  ,0 )                                                                       ');
        Sql.Add('         ,isnull(A.TBNS_ALW,0   )                                                                         ');

        Sql.EndUpdate;
        LogWrite(TraceValue, 'SQL', 'bbt_MailClick' + CRLF + SQLDebug(CDSet2));
        Memo2.Text := Sql.Text;
        Open;

      if RecordCount > 0 then begin
        Gauge1.MaxValue := RecordCount;
        Gauge1.MinValue := 0;
        Gauge1.Progress := 0;
        First;

     while not Eof do
     begin

         for i := 0 to FieldCount - 1 do
           begin
             TempString := '@' + Trim(Copy(CDSet2.Fields[i].FieldName, 4, 50));
             if Copy(Fields[i].FieldName, 1, 3) = 'sch' then
                 sHtml_String := StringReplace(sHtml_String, Trim(TempString), Trim(CDSet2.Fields[i].AsString), [rfReplaceAll]);
             if Copy(Fields[i].FieldName, 1, 3) = 'nch' then
                 sHtml_String := StringReplace(sHtml_String, Trim(TempString), FormatFloat('#,###', Fields[i].AsFloat), [rfReplaceAll]);
           end;

        if (sDoc <> '') then
         sHtml_String := StringReplace(sHtml_String, '@DOC', Trim(''), [rfReplaceAll]);

          email := CDSet2.FieldByName('email').AsString;
          //Memo1.Lines.Add(CDSet2.FieldByName('ID').AsString + '[' + CDSet2.FieldByName('NM').AsString + ']' + ' Sending ==> ' + email);
          If (email <> '') or (Email_Addr.Checked) Then
           Begin
            File_Name := Path_String + '\' + CDSet2.FieldByName('ID').AsString + '[' + CDSet2.FieldByName('RET_DT').AsString + ', ' + CDSet2.FieldByName('NM').AsString + '].html';
            AttachmentFileCreate(File_Name, pChar(sHtml_String), CDSet2);
             if Not (Email_Addr.Checked) and (email <> '') then
                     Mail_SMTP_Setting(email, File_Name, subject);
           End;
          Gauge1.Progress := Gauge1.Progress + 1;
          Next;

       end;
      end;
    END;
  end
  finally
    GASPLHS.Hide;
    GASPLHS.Free;
  end;
end;

procedure TGB6116S.Mail_SMTP_Setting(ID, Filename, subject: string);
begin
  {General setup}
  SMTP.Host := '58.233.158.71';
  SMTP.Port := 25;
  SMTP.AuthenticationType := atLogin;
  SMTP.Username := '200973';
  SMTP.Password := '0907';

  IdMsgSend.Clear();
  IdMsgSend.From.Address := '2009073@58.233.158.71';
  IdMsgSend.From.Name    := '급여담당자';
  IdMsgSend.Subject      := subject;

  IdMsgSend.ReplyTo.EMailAddresses    := '2009073@58.233.158.71';
  //test할때 사용
  //IdMsgSend.Recipients.EMailAddresses := 'linjae2@naver.com';
  //IdMsgSend.Recipients.EMailAddresses := 'injae@snudh.org';
  //IdMsgSend.Recipients.EMailAddresses := '200973';//ID;
  //  IdMsgSend.Recipients.EMailAddresses := '201091';

  //실서버
  IdMsgSend.Recipients.EMailAddresses := ID;

  IdMsgSend.Priority := mpNormal;//TIdMessagePriority(0);  { Message Priority }

  IdMsgSend.CCList.EMailAddresses := ''; {CC}
  IdMsgSend.BccList.EMailAddresses := ''; {BBC}
  IdMsgSend.ReceiptRecipient.Text := '';

  IdMsgSend.MessageParts.Clear;
  IdMsgSend.Body.Text := '중간퇴직금산출 내역서 첨부';
  TIdAttachment.Create(IdMsgSend.MessageParts, Filename);

  {now we send the message}
  SMTP.Connect;
  try
    SMTP.Send(IdMsgSend);
  finally
    SMTP.Disconnect;
  end;
end;


end.
