unit GA5100T;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    StdCtrls, ComCtrls, Mask, Buttons, ExtCtrls, Spin, DBCtrls, Db, Grids, shellapi,
    DBGrids, NumEdit, checklst, Calendar, ADODB, Menus;

type
    TGA5100S = class(TForm)
        DSnm: TDataSource;
        DS1: TDataSource;
        DS2: TDataSource;
        DS3: TDataSource;
        DS8840: TDataSource;
        DS8880: TDataSource;
        Panel2: TPanel;
        bbt_find2: TBitBtn;
        Label11: TLabel;
        DTP4: TDateTimePicker;
        Label16: TLabel;
        DTP5: TDateTimePicker;
        bbt_Print4: TBitBtn;
        bbt_Preview3: TBitBtn;
        RG1: TRadioGroup;
        DBGrid2: TDBGrid;
        Panel3: TPanel;
        bbt_Clear: TBitBtn;
        bbt_close: TBitBtn;
        Panel10: TPanel;
        Panel1: TPanel;
        GroupBox1: TGroupBox;
        Label85: TLabel;
        Label10: TLabel;
        Label21: TLabel;
        Bevel1: TBevel;
        Label12: TLabel;
        dbeb_NM: TDBEdit;
        dbed_INTEL: TDBEdit;
        dbed_DEPT: TDBEdit;
        dbed_ID: TDBEdit;
        pl_Input: TPanel;
        Label1: TLabel;
        Label2: TLabel;
        Label19: TLabel;
        Label9: TLabel;
        Label13: TLabel;
        Label5: TLabel;
        Label4: TLabel;
        Label3: TLabel;
        Label8: TLabel;
        DTP2: TDateTimePicker;
        dblcbx_003: TDBLookupComboBox;
        dblcbx_003r: TDBLookupComboBox;
        dbed_OCC_DTE: TDBEdit;
        CListBox1: TCheckListBox;
        bbt_inserDate: TBitBtn;
        DBEdit5: TDBEdit;
        dbed_REM: TDBEdit;
        Panel4: TPanel;
        Edit1: TEdit;
        bbt_Find: TBitBtn;
        bbt_input: TBitBtn;
        bbt_print: TBitBtn;
        bbt_save: TBitBtn;
        bbt_delete: TBitBtn;
        Panel9: TPanel;
        Panel5: TPanel;
        Bevel3: TBevel;
        Label6: TLabel;
        Label7: TLabel;
        Label15: TLabel;
        SpinEditYY: TSpinEdit;
        SpinEditMM: TSpinEdit;
        GroupBox2: TGroupBox;
        bbt_print2: TBitBtn;
        bbt_Preview: TBitBtn;
        GroupBox4: TGroupBox;
        bbt_Preview2: TBitBtn;
        bbt_print3: TBitBtn;
        Panel6: TPanel;
        Edit2: TEdit;
        Label20: TLabel;
        DTP1: TDateTimePicker;
        StatusBar1: TStatusBar;
        Panel7: TPanel;
        Panel11: TPanel;
        Panel8: TPanel;
        Panel12: TPanel;
        CDSetnm: TADOQuery;
        CDSetnmID: TStringField;
        CDSetnmNM: TStringField;
        CDSetnmDEPT_CD: TStringField;
        CDSetnmJOBTYPE_CD: TStringField;
        CDSetnmPOSRK_CD: TStringField;
        CDSetnmINTEL: TStringField;
        CDSetnmLu_DEPT_CD: TStringField;
        CDSetnmLu_JOBTYPE_CD: TStringField;
        CDSetnmLu_POSRK_CD: TStringField;
        CDSetnmRET_DTE: TStringField;
        CDSetnmCOST_UNT_CD: TStringField;
        CDSet1: TADOQuery;
        CDSet1Lu_CLS_CD: TStringField;
        CDSet1Lu_RSN_CD: TStringField;
        CDSet1Lu_JOBTYPE_CD: TStringField;
        CDSet1Lu_DEPT_CD: TStringField;
        CDSet1Lu_POSRK_CD: TStringField;
        CDSet2: TADOQuery;
        CDSet2ID: TStringField;
        CDSet2NM: TStringField;
        CDSet2JOBTYPE_CD: TStringField;
        CDSet2POSRK_CD: TStringField;
        CDSet2DEPT_CD: TStringField;
        CDSet2SDTE: TStringField;
        CDSet2EDTE: TStringField;
        CDSet2CLS_CD: TStringField;
        CDSet2RSN_CD: TStringField;
        CDSet2REM: TStringField;
        CDSet2YN: TStringField;
        CDSet2Lu_CLS_CD: TStringField;
        CDSet2Lu_RSN_CD: TStringField;
        CDSet2Lu_DEPT_CD: TStringField;
        CDSet2Lu_JOBTYPE_CD: TStringField;
        CDSet2Lu_POSRK_CD: TStringField;
        CDSet2OCC_DTE: TStringField;
        CDSet2Ca_No: TIntegerField;
        CDSet2COST_UNT_CD: TStringField;
        CDSet2DTE_CNT: TBCDField;
        CDSet2MONY: TBCDField;
        CDSet2BOKJI_YN: TStringField;
        CDSet2EDIT_DTE: TStringField;
        CDSet2EDIT_ID: TStringField;
        CDSet3: TADOQuery;
        CDSet3DTE: TStringField;
        CDSet3CLS_CD: TStringField;
        CDSet3CODNAME: TStringField;
        CDSet3ID: TStringField;
        CDSet3SDTE: TStringField;
        CDSet3EDIT_ID: TStringField;
        CDSet3EDIT_DTE: TStringField;
        CDSet8840: TADOQuery;
        CDSet8840DEPT_CD: TStringField;
        CDSet8840JOBTYPE_CD: TStringField;
        CDSet8840POSRK_CD: TStringField;
        CDSet8840NM: TStringField;
        CDSet8840ID: TStringField;
        CDSet8840DTE01: TIntegerField;
        CDSet8840DTE02: TIntegerField;
        CDSet8840DTE03: TIntegerField;
        CDSet8840DTE04: TIntegerField;
        CDSet8840DTE05: TIntegerField;
        CDSet8840DTE06: TIntegerField;
        CDSet8840DTE07: TIntegerField;
        CDSet8840DTE08: TIntegerField;
        CDSet8840DTE09: TIntegerField;
        CDSet8840DTE10: TIntegerField;
        CDSet8840DTE11: TIntegerField;
        CDSet8840DTE12: TIntegerField;
        CDSet8840Lu_POSRK_CD: TStringField;
        CDSet8840Lu_JOBTYPE_CD: TStringField;
        CDSet8840Lu_DEPT_CD: TStringField;
        CDSet2A_YN: TStringField;
        CDSet2A_ID: TStringField;
        CDSet2B_YN: TStringField;
        CDSet2B_ID: TStringField;
        CDSet2WORD_YN: TStringField;
        CDSet2TRIP_PURPOSE: TStringField;
        CDSet2TRIP_PLACE: TStringField;
        CDSet2TRIP_CAR: TStringField;
        CDSet2TRIP_COST: TStringField;
        CDSet2ACPTNO: TStringField;
        CDSet1NM: TStringField;
        CDSet1ID: TStringField;
        CDSet1SDTE: TStringField;
        CDSet1EDTE: TStringField;
        CDSet1CLS_CD: TStringField;
        CDSet1RSN_CD: TStringField;
        CDSet1REM: TStringField;
        CDSet1A_YN: TStringField;
        CDSet1A_ID: TStringField;
        CDSet1B_YN: TStringField;
        CDSet1B_ID: TStringField;
        CDSet1YN: TStringField;
        CDSet1DTE_CNT: TBCDField;
        CDSet1ACPTNO: TStringField;
        CDSet1OCC_DTE: TStringField;
        CDSet1MONY: TBCDField;
        CDSet1BOKJI_YN: TStringField;
        CDSet1EDIT_DTE: TStringField;
        CDSet1EDIT_ID: TStringField;
        CDSet1JOBTYPE_CD: TStringField;
        CDSet1POSRK_CD: TStringField;
        CDSet1DEPT_CD: TStringField;
        CDSet1COST_UNT_CD: TStringField;
        CDSet1WORD_YN: TStringField;
        CDSet1TRIP_PURPOSE: TStringField;
        CDSet1TRIP_PLACE: TStringField;
        CDSet1TRIP_CAR: TStringField;
        CDSet1TRIP_COST: TStringField;
        dbed_SDTE: TDBEdit;
        DTP3: TDateTimePicker;
        dbed_EDTE: TDBEdit;
        DTP6: TDateTimePicker;
        Memo1: TMemo;
        CDSet8840DTE13: TIntegerField;
        CDSet8840DTE14: TIntegerField;
        CDSet8840DTE15: TIntegerField;
        CDSet8840DTE16: TIntegerField;
        CDSet8840COST_UNT_CD: TStringField;
        ExecQuery: TADOQuery;
        CDSet2PY_BOOK_1: TStringField;
        BitBtn1: TBitBtn;
        BitBtn2: TBitBtn;
        BitBtn3: TBitBtn;
        CDSet8840PAY_MON: TStringField;
        CDSet1PHONE: TStringField;
        PopupMenu1: TPopupMenu;
        N1: TMenuItem;
        N2: TMenuItem;
        CDSet1GW_STEP: TStringField;
        CDSet1GW_DOCID: TStringField;
        CDSet2TEL: TStringField;
        CDSet2PHONE: TStringField;
        N1111: TMenuItem;
        PnlComm: TPanel;
        Panel14: TPanel;
        Label14: TLabel;
        CDSet8840DTE17: TIntegerField;
        BitBtn4: TBitBtn;
        CDSet22: TADOQuery;
        MAS: TStringField;
        MAE: TStringField;
        MaskEdit1: TMaskEdit;
        MaskEdit2: TMaskEdit;
        MaskEdit3: TMaskEdit;
        eQuery: TADOQuery;
        StringField3: TStringField;
        StringField4: TStringField;
        eQueryRCD: TStringField;
        eQueryco: TIntegerField;
        dQuery: TADOQuery;
        StringField1: TStringField;
        StringField2: TStringField;
        dQueryRSN: TStringField;
        cQuery: TADOQuery;
        cQueryMS: TStringField;
        cQueryME: TStringField;
        cQuerycls: TStringField;
        AQuery: TADOQuery;
        BQuery: TADOQuery;
        Label18: TLabel;
        Label22: TLabel;

    CDSet8880: TADOQuery;
    CDSet8880PAY_MON: TStringField;
    CDSet8880DEPT_CD: TStringField;
    CDSet8880JOBTYPE_CD: TStringField;
    CDSet8880POSRK_CD: TStringField;
    CDSet8880NM: TStringField;
    CDSet8880ID: TStringField;
    CDSet8880DTE01: TIntegerField;
    CDSet8880DTE02: TIntegerField;
    CDSet8880DTE03: TIntegerField;
    CDSet8880DTE04: TIntegerField;
    CDSet8880DTE05: TIntegerField;
    CDSet8880DTE06: TIntegerField;
    CDSet8880DTE07: TIntegerField;
    CDSet8880DTE08: TIntegerField;
    CDSet8880DTE09: TIntegerField;
    CDSet8880DTE10: TIntegerField;
    CDSet8880DTE11: TIntegerField;
    CDSet8880DTE12: TIntegerField;
    CDSet8880Lu_POSRK_CD: TStringField;
    CDSet8880Lu_DEPT_CD: TStringField;
    CDSet8880Lu_JOBTYPE_CD: TStringField;
    CDSet8880Ca_MON_YN: TStringField;
    CDSet8880DTE13: TIntegerField;
    CDSet8880IN_DTE: TStringField;
    CDSet8880RET_DTE: TStringField;
    CDSet8880DTE14: TIntegerField;
    CDSet8880DTE15: TIntegerField;
    CDSet8880DTE16: TIntegerField;
    CDSet8880COST_UNT_CD: TStringField;
    CDSet8880Lu_COST_UNT_CD: TStringField;
    CDSet8880DTE17: TIntegerField;
    CDSet8840DTE18: TIntegerField;
    Label23: TLabel;
    dbed_PREV_ID: TEdit;
    CDSetnmPREV_ID: TStringField;
    lb_yoncha: TLabel;
    pl_CLS_CD21: TPanel;
    pl_CLS_CD04: TPanel;
    pl_CLS_CD22: TPanel;
    Panel13: TPanel;
    BitBtn5: TBitBtn;
    DBEdit_get: TDateTimePicker;
    Button1: TButton;
    Edit3: TEdit;
    Button2: TButton;
    Edit4: TEdit;
    Label17: TLabel;
    CDSet1SEQ: TIntegerField;
    CDSet2SEQ: TIntegerField;
    lb_yoncha2: TLabel;
    pl_CLS_CD99: TPanel;
    lb_yoncha3: TLabel;
    

        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure bbt_closeClick(Sender: TObject);
        procedure bbt_printClick(Sender: TObject);
        procedure bbt_print2Click(Sender: TObject);
        procedure bbt_print3Click(Sender: TObject);
        procedure dblcbx_003Click(Sender: TObject);
        procedure FormShow(Sender: TObject);
        procedure bbt_find2Click(Sender: TObject);
        procedure bbt_saveClick(Sender: TObject);
        procedure bbt_inserDateClick(Sender: TObject);
        procedure CDSet8880CalcFields(DataSet: TDataSet);
        procedure CListBox1ClickCheck(Sender: TObject);
        procedure dblcbx_003rClick(Sender: TObject);
        procedure CDSet1NewRecord(DataSet: TDataSet);
        procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
        procedure DTP4Change(Sender: TObject);
        procedure DTP5Change(Sender: TObject);
        procedure bbt_deleteClick(Sender: TObject);
        procedure me_YYMMKeyPress(Sender: TObject; var Key: Char);
        procedure dbed_SDTEExit(Sender: TObject);
        procedure dbed_EDTEExit(Sender: TObject);
        procedure bbt_inputClick(Sender: TObject);
        procedure CDSet1AfterScroll(DataSet: TDataSet);
        procedure CListBox1DrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState);
        procedure CDSet1SDTEChange(Sender: TField);
        procedure CDSet1EDTEChange(Sender: TField);
        procedure bbt_Print4Click(Sender: TObject);
        procedure bbt_FindClick(Sender: TObject);
        procedure DBGrid2DrawColumnCell(Sender: TObject; const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
        procedure bbt_ClearClick(Sender: TObject);
        procedure DBGrid2DblClick(Sender: TObject);
        procedure DTP2Enter(Sender: TObject);
        procedure DTP3Enter(Sender: TObject);
        procedure DTP6Enter(Sender: TObject);
        procedure DTP2Change(Sender: TObject);
        procedure DTP3Change(Sender: TObject);
        procedure DTP6Change(Sender: TObject);
        procedure RG1Click(Sender: TObject);
        procedure CDSet2CalcFields(DataSet: TDataSet);
        procedure BitBtn2Click(Sender: TObject);
        procedure CDSet1AfterOpen(DataSet: TDataSet);
        procedure CDSet1AfterClose(DataSet: TDataSet);
        procedure CDSet1BeforePost(DataSet: TDataSet);
        procedure dbed_IDKeyPress(Sender: TObject; var Key: Char);
        procedure dbeb_NMKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
        procedure FormKeyDown(Sender: TObject; var Key: Word;   Shift: TShiftState);
        procedure BitBtn1Click(Sender: TObject);
        procedure N1Click(Sender: TObject);
        procedure N2Click(Sender: TObject);
        procedure N1111Click(Sender: TObject);
        procedure BitBtn4Click(Sender: TObject);
        procedure MaskEdit1Exit(Sender: TObject);
        procedure MaskEdit2Exit(Sender: TObject);
        procedure MaskEdit1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
        procedure MaskEdit3Exit(Sender: TObject);
        procedure MaskEdit3KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
        procedure DTP1Change(Sender: TObject);
        procedure dblcbx_003Exit(Sender: TObject);
    procedure DBGrid2CellClick(Column: TColumn);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);

        private
        gb_ID             : string;
        gb_SDate, gb_EDate: TDate;
        NewChk            : Boolean;
        gb_ACPTNO, iResult: string;
        Rc                : integer;

        function  Insert_GAWRKSDT(ID,SDTE, DTE,CLS_CD,  EDIT_ID: string; SEQ: Integer): Integer;
        function  Delete_GAWRKSAT(Date_String, ID: string; SEQ: Integer): Integer;
        function  Delete_GAWRKSDT(Date_String, ID: string; SEQ: Integer): Integer;
        function  Return_Value_ACPTNO(Year_String: string): string;
        function  Return_Value_SEQ(Date_String, ID: string): Integer;
        procedure CDDataCDSetnm_OpenProcedure(m_sID: string);
        procedure CDDataSet1_OpenProcedure(m_sID, m_sSDTE: String; m_SEQ: Integer; m_sCLS_CD: string);
        procedure CDDataSet2_OpenProcedure(m_sID, m_sDEPT_CD, m_sSDTE1, m_sSDTE2: string);
        procedure CDDataSet3_OpenProcedure(m_sID, m_sCLS_CD, m_sSDTE: string);
        procedure CDDataSet3_OpenProcedure2(m_sID, m_sCLS_CD, m_sRSN_CD, m_sSDTE: string);
    public
      { Public declarations }
    end;

var
    GA5100S: TGA5100S;
const
    GW_CLS_REFRESH_MDC  = 'SITU';
    GW_CLS_REFRESH_PMDC = 'PSITU';
    GW_CLS_REFRESH_MPC  = 'SITT';
    GW_CLS_REFRESH_DOC  = 'VAC';
    GW_CLS_REFRESH_DOC2 = 'VAC2';

function kcMonthDays(nMonth, nYear: Integer): Integer;
function kcIsLeapYear(nYear: Integer): Boolean;

implementation

uses
    GA1001T  , GA8840B  , GA5102T  ,  GA8871B,  GA0800T,
    GADMCOT  , PCLASS2  , mUtils   ,  GWFuncs,
    GA8840_1B, GA8880_1B, GA8870_1B,  GA9700T, base64;

{$R *.DFM}

procedure TGA5100S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    Action := caFree;
    GA5100S := nil;
end;

procedure TGA5100S.bbt_closeClick(Sender: TObject);
begin
  with CDSet1 do
      if (State in [dsEdit, dsInsert]) then Close;

     Close;
end;

procedure TGA5100S.FormShow(Sender: TObject);
var
    sString: string;
begin
    if GADMCOS.CDSet_Sysdate.Active = False then
       GADMCOS.CDSet_Sysdate.Active := True;

    if GADMCOS.CDSet003.Active = False then
       GADMCOS.CDSet003.Active := True;
    if GADMCOS.CDSet003r.Active = False then
       GADMCOS.CDSet003r.Active := True;

    DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    DTP3.Date := DTP1.Date;
    DTP6.Date := DTP1.Date;
   {//2013.05.23까지 사용본 -start
    DTP4.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    DTP5.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
     //2013.05.23까지 사용본 -end   }

   //2013.05.23 해당년 1년치 조회 -start
    DTP4.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value +'0101');
    DTP5.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value +'1231');
   //2013.05.23 해당년 1년치 조회 -end

    DBEdit_get.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);

    MaskEdit1.Text :=DateToStr(DTP4.Date);
    MaskEdit2.Text :=DateToStr(DTP5.Date);
    MaskEdit3.Text :=DateToStr(DTP1.Date);

    SpinEditYY.Value := StrToInt(GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value);
    SpinEditMM.Value := StrToInt(GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value);

    GADMCOS.CDSet_Sysdate.Active := False;
    with CDSetnm do
    begin
        Sql.Clear;
        Sql.Add(' SELECT * FROM GAINSAMT ');
        Sql.Add(' WHERE ID = '''+s_UserId +'''      ');

        Open;
    end;

//    if (s_UserId = '2009073') then
//    if (s_UserId = '2015114') then    //2015.07.16
     if (s_UserId = '2015114') or (s_UserId = '2017147') then    //2016.02.22
     begin
        RG1.ItemIndex := 0;
        RG1.Visible := True;
     end
    else
     begin
        RG1.Visible := False;
     end;

   // dbeb_NM.SetFocus;


   CListBox1.Clear;
   CDDataCDSetnm_OpenProcedure(Trim(dbed_ID.Text));

   dbed_PREV_ID.Text := CDSetnmPREV_ID.Text;


   CDDataSet1_OpenProcedure(Trim(dbed_ID.Text),
                            DateToStr2(DTP1.Date), 999999, '');
   CDDataSet2_OpenProcedure(Trim(dbed_ID.Text),
                            '',
                            DateToStr2(DTP4.Date),
                            DateToStr2(DTP5.Date));



   //2014.01.29 연차일수 표기 -start
    AQuery := TADOQuery.Create(Application);
    AQuery.Connection := GADMCOS.ADOConn;

       with AQuery do
         begin
         Sql.Clear;
         Sql.Add(' SELECT isnull(YRVAC_OCCR,0)   YRVAC_OCCR,                ');
         Sql.Add('        isnull(JANGJAE_OCCR,0)   JANGJAE_OCCR              ');         //2025.12.04
         Sql.Add('  FROM GAPWKSTT                                            ');
         Sql.Add(' WHERE ID     = ''' + Trim(dbed_ID.Text) + '''             ');
           //휴가 시작일이 입력되지않았으면 입력하는 현재시점조회

           if (dbed_SDTE.Text ='        ') or (dbed_SDTE.Text ='____-__-__') then
            begin
            Sql.Add('   AND YR     = ''' + copy(DateToStr2(DTP1.Date),1,4) +''' ');
            end
           else
            begin
            Sql.Add('   AND YR     = convert(char(4),getdate(),112)');
            end;

         Open;
         end;

         If AQuery.RecordCount > 0 Then
         begin
           if (dbed_SDTE.Text ='') or (dbed_SDTE.Text ='        ') then
           lb_yoncha.Caption  := copy(DateToStr2(DTP1.Date),1,4)+ '년 연차발생일수: '+ FloatToStr(AQuery.FieldByName('YRVAC_OCCR').Asfloat) +' 일'
           else
           lb_yoncha.Caption  := copy(DateToStr2(DTP3.Date),1,4)+ '년 연차발생일수: '+ FloatToStr(AQuery.FieldByName('YRVAC_OCCR').Asfloat) +' 일';
         end;

         If AQuery.RecordCount > 0 Then
         begin
           if (dbed_SDTE.Text ='') or (dbed_SDTE.Text ='        ') then
           lb_yoncha2.Caption  :='장기재직연차발생일수: '+ FloatToStr(AQuery.FieldByName('JANGJAE_OCCR').Asfloat) +' 일'
           else
           lb_yoncha2.Caption  :='장기재직연차발생일수: '+ FloatToStr(AQuery.FieldByName('JANGJAE_OCCR').Asfloat) +' 일';
         end;

         If AQuery.RecordCount > 0 Then
         lb_yoncha3.Caption  := FloatToStr(AQuery.FieldByName('JANGJAE_OCCR').Asfloat);            //2025.12.05

      AQuery.Close;
      AQuery.Free;
   //2014.01.29 연차일수 표기 -end
        //2018.11.30 박지혜팀장님 요청 -start
        AQuery := TADOQuery.Create(Application);
        AQuery.Connection := GADMCOS.ADOConn;
          With AQuery Do Begin
          Close;
          SQL.Clear;
          SQl.Add('select  sum(case when  CLS_CD =''04'' then DTE_CNT else 0 end )  CLS_CD04   /*연차*/   ');
          SQl.Add('       ,sum(case when  CLS_CD =''22'' then DTE_CNT else 0 end )  CLS_CD22   /*반차*/   ');
          SQl.Add('       ,sum(case when  CLS_CD =''21'' then DTE_CNT else 0 end )  CLS_CD21   /*특휴*/   ');
          SQl.Add('       ,sum(case when  CLS_CD =''26'' then DTE_CNT else 0 end )  CLS_CD26   /*장기재직*/ ');     //2025.12.05
          SQl.Add('from GAWRKSAT                                                                          ');
          SQl.Add('where ID    = '''+Trim(dbed_ID.Text)    +'''                                           ');
          SQl.Add('and   SDTE >= '''+DateToStr2(DTP4.Date) +'''                                           ');
          SQl.Add('and   SDTE <= '''+DateToStr2(DTP5.Date) +'''                                           ');
          Open;
          first;

          if AQuery.RecordCount > 0 then
          begin
          pl_CLS_CD21.caption := '특별휴가 사용일수 '         + FieldByName('CLS_CD21').AsString  ;
          pl_CLS_CD04.caption := '연차 사용일수 '             + FieldByName('CLS_CD04').AsString  ;
          pl_CLS_CD22.caption := '반차 사용일수 '             + FieldByName('CLS_CD22').AsString  ;
          pl_CLS_CD99.caption := '장기재직휴가 사용일수 '     + FieldByName('CLS_CD26').AsString  ;            //2025.12.05
          end
          else
          begin
          pl_CLS_CD21.caption := ''  ;
          pl_CLS_CD04.caption := ''  ;
          pl_CLS_CD22.caption := ''  ;
          pl_CLS_CD99.caption := ''  ;      //2025.12.05
          end ;

          End;
          AQuery.Close;
          AQuery.Free;
         //2018.11.30 박지혜팀장님 요청 -end

  //로그인하자마자 내역을 띄워주기 위해 -end




end;

procedure TGA5100S.bbt_print2Click(Sender: TObject);
var
    sDteString, sString, sDoc_No: string;
    Htt_String: string;
    i: Integer;
begin
   //2013.08.28
   // if (CDSet1.State in [dsEdit, dsInsert]) and (bbt_save.Enabled =true) then
    if (CDSet1.State in [dsEdit, dsInsert]) then
    begin
        ShowMessage('변경사항이 있습니다 !+'#13 + '먼저, 저장을 하십시오...');
        Exit;
    end;

    if (Length(SpinEditMM.Text) = 1) and (SpinEditMM.Value < 10) then
        SpinEditMM.Text := '0' + SpinEditMM.Text;

    try
        Screen.Cursor := crSqlWait;

        sDteString := '';
        sDteString := SpinEditYY.Text + SpinEditMM.Text;

        Application.ProcessMessages;

        with CDSet8840 do
        begin
            Sql.Clear;
            Sql.Add('SELECT  ' + Quotedstr(sDteString) + ' PAY_MON ,                                           ');
            Sql.Add('                 B.DEPT_CD, B.JOBTYPE_CD, B.POSRK_CD, B.NM, B.ID,B.COST_UNT_CD, SEQ_LEBEL,');
            Sql.Add('                 ISNULL(DTE01,0 ) DTE01,                                                  ');
            Sql.Add('                 ISNULL(DTE02,0 ) DTE02,                                                  ');
            Sql.Add('                 ISNULL(DTE03,0 ) DTE03,                                                  ');
            Sql.Add('                 ISNULL(DTE04,0 ) DTE04,                                                  ');
            Sql.Add('                 ISNULL(DTE05,0 ) DTE05,                                                  ');
            Sql.Add('                 ISNULL(DTE06,0 ) DTE06,                                                  ');
            Sql.Add('                 ISNULL(DTE07,0 ) DTE07,                                                  ');
            Sql.Add('                 ISNULL(DTE08,0 ) DTE08,                                                  ');
            Sql.Add('                 ISNULL(DTE09,0 ) DTE09,                                                  ');
            Sql.Add('                 ISNULL(DTE10,0 ) DTE10,                                                  ');
            Sql.Add('                 ISNULL(DTE11,0 ) DTE11,                                                  ');
            Sql.Add('                 ISNULL(DTE12,0 ) DTE12,                                                  ');
            Sql.Add('                 ISNULL(DTE13,0 ) DTE13,                                                  ');
            Sql.Add('                 ISNULL(DTE14,0 ) DTE14,                                                  ');
            Sql.Add('                 ISNULL(DTE15,0 ) DTE15,                                                  ');
            Sql.Add('                 ISNULL(DTE16,0 ) DTE16,                                                  ');
            Sql.Add('                 ISNULL(DTE17,0 ) DTE17,                                                  ');
            Sql.Add('                 ISNULL(DTE18,0 ) DTE18                                                   ');
            Sql.Add('FROM (                                                                                    ');
            Sql.Add('            SELECT                                                                        ');
            Sql.Add('                 A.ID             ID,                                                     ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''01'' THEN 1 ELSE 0 END),0 ) DTE01,      ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''02'' THEN 1 ELSE 0 END),0 ) DTE02,      ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''04'' THEN 1 ELSE 0 END),0 ) DTE03,      ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''05'' THEN 1 ELSE 0 END),0 ) DTE04,      ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''06'' THEN 1 ELSE 0 END),0 ) DTE05,      ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''07'' THEN 1 ELSE 0 END),0 ) DTE06,      ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''09'' THEN 1 ELSE 0 END),0 ) DTE07,      ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''10'' THEN 1 ELSE 0 END),0 ) DTE08,      ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''11'' THEN 1 ELSE 0 END),0 ) DTE09,      ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''12'' THEN 1 ELSE 0 END),0 ) DTE10,      ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''13'' THEN 1 ELSE 0 END),0 ) DTE11,      ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''14'' THEN 1 ELSE 0 END),0 ) DTE12,      ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''15'' THEN 1 ELSE 0 END),0 ) DTE13,      ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''18'' THEN 1 ELSE 0 END),0 ) DTE14,      ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''19'' THEN 1 ELSE 0 END),0 ) DTE15,      ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''20'' THEN 1 ELSE 0 END),0 ) DTE16,      ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''21'' THEN 1 ELSE 0 END),0 ) DTE17,      ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''22'' THEN 1 ELSE 0 END),0 ) DTE18       ');
            Sql.Add('            FROM  GAWRKSAT A, GAWRKSDT B                                                  ');
            Sql.Add('              WHERE A.SDTE = B.SDTE                                                       ');
            Sql.Add('              AND A.ID = B.ID                                                             ');
            Sql.Add('              AND A.CLS_CD = B.CLS_CD                                                     ');
            Sql.Add('             AND B.DTE LIKE ''' + sDteString + '%''                                       ');
            Sql.Add(' GROUP BY A.ID                                                                            ');
            Sql.Add(' ) A , (SELECT A.DEPT_CD, A.JOBTYPE_CD, A.POSRK_CD, A.NM, A.ID,A.COST_UNT_CD,             ');
            Sql.Add('         CASE A.JOBTYPE_CD WHEN ''34'' THEN 1                                             ');
            Sql.Add('                           WHEN ''32'' THEN 2                                             ');
            Sql.Add('                           WHEN ''31'' THEN 3                                             ');
            Sql.Add('                           WHEN ''40'' THEN 4 ELSE 5 END SEQ_LEBEL                        ');
            Sql.Add('  FROM GAINSAMT A,GBSALBCT B                                                              ');
            Sql.Add('       WHERE  A.ID = B.ID                                                                 ');
            Sql.Add('       AND substring(A.IN_DTE,1,6) <= ''' + sDteString + '''                              ');
            Sql.Add('       AND substring(isNull(rTrim(A.RET_DTE),''99999999''),1,6) >= ''' + sDteString + ''' ');
            Sql.Add('       AND A.DEPT_CD IN  (''' + s_UserDept + ''' )                                        ');
            Sql.Add(') B                                                                                       ');
            Sql.Add('WHERE B.ID *= A.ID                                                                        ');
            Sql.Add('ORDER BY B.DEPT_CD DESC,  B.JOBTYPE_CD, B.POSRK_CD, B.ID,B.COST_UNT_CD                    ');
            memo1.text := Sql.Text;
            Open;
        end;

        if CDSet8840.IsEmpty then
        begin
            Screen.Cursor := crDefault;
            ShowMessage('자료가 없습니다.');
            CDSet8840.Active := False;
            Exit;
        end;

      //정규직근무상황점검표인쇄
        if (Sender as TBitBtn).Tag < 3 then
        begin
            GA8840_1R := TGA8840_1R.create(Application);
            GA8840_1R.QuickRep1.PreviewInitialState := wsMaximized;

            GADMCOS.CDSet_Sysdate.Active  := False;
            GADMCOS.CDSet_Sysdate.Active  := True;
            GA8840_1R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value  + '-' +
                                             GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value  + '-' +
                                             GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;
            GADMCOS.CDSet_Sysdate.Active  := False;

            GA8840_1R.QRLabelYYMM.Caption := SpinEditYY.Text + '년 ' + SpinEditMM.Text;

         //본과의 "년""월"
            GA8840_1R.QRLabelYYMMs.Caption := SpinEditYY.Text  + '년 ' + SpinEditMM.Text + '월 '+CDSet8840.FieldByName('Lu_DEPT_CD').AsString;
            GA8840_1R.QRLabelDept.Caption  := '발    신 :' + Return_Dept_Name(ExecQuery, s_UserDept) + '장  (인)';

        end;
        Screen.Cursor := crDefault;
        if (Sender as TBitBtn).Tag = 1 then
        begin
            GA8840_1R.QuickRep1.Preview;
            GA8840_1R.Close;
        end
        else if (Sender as TBitBtn).Tag = 2 then
        begin
            GA8840_1R.QuickRep1.Print;
            GA8840_1R.Close;
        end
        else if (Sender as TBitBtn).Tag = 3 then
        begin
            ReportSend2GW(GW_CLS_REFRESH_MDC, CDSet8840, 'GAWRKSAT', False);
        end;

    finally
        Screen.Cursor := crDefault;
    end;
end;

procedure TGA5100S.bbt_print3Click(Sender: TObject);
var
    sDteString, sString, sDoc_No: string;
    Htt_String: string;
    i: Integer;
begin
    if CDSet1.State in [dsEdit, dsInsert] then
    begin
        ShowMessage('변경사항내용이 있습니다 !+'#13 + '먼저, 저장을 하십시오...');
        Exit;
    end;

    try
        Application.ProcessMessages;
        Screen.Cursor := crHourGlass;

        if (Length(SpinEditMM.Text) = 1) and (SpinEditMM.Value < 10) then
            SpinEditMM.Text := '0' + SpinEditMM.Text;

        sDteString := '';
        sDteString := SpinEditYY.Text + SpinEditMM.Text;

      //------------------------------------------------------------------------------+
      //	RPC Name	: gaa_sel_GAWRKSDT8880R					|
      //	Description	: 시간제근무상황점검표를 조회한다.			|
      //	Relational Table: GAWRKSAT, GAINSAMT, GAWRKSDT 				|
      //------------------------------------------------------------------------------+
        with CDSet8880 do
        begin
            Sql.Clear;
            Sql.Add('SELECT  ' + Quotedstr(sDteString) + ' PAY_MON ,');
            Sql.Add('                 B.DEPT_CD, B.JOBTYPE_CD, B.POSRK_CD, B.NM, B.ID, B.COST_UNT_CD, IN_DTE, RET_DTE, ');
            Sql.Add('                 ISNULL(DTE01,0 ) DTE01,                    ');
            Sql.Add('                 ISNULL(DTE02,0 ) DTE02,                    ');
            Sql.Add('                 ISNULL(DTE03,0 ) DTE03,                    ');
            Sql.Add('                 ISNULL(DTE04,0 ) DTE04,                    ');
            Sql.Add('                 ISNULL(DTE05,0 ) DTE05,                    ');
            Sql.Add('                 ISNULL(DTE06,0 ) DTE06,                    ');
            Sql.Add('                 ISNULL(DTE07,0 ) DTE07,                    ');
            Sql.Add('                 ISNULL(DTE08,0 ) DTE08,                    ');
            Sql.Add('                 ISNULL(DTE09,0 ) DTE09,                    ');
            Sql.Add('                 ISNULL(DTE10,0 ) DTE10,                    ');
            Sql.Add('                 ISNULL(DTE11,0 ) DTE11,                    ');
            Sql.Add('                 ISNULL(DTE12,0 ) DTE12,                     ');
            Sql.Add('                 ISNULL(DTE13,0 ) DTE13,                    ');
            Sql.Add('                 ISNULL(DTE14,0 ) DTE14,                    ');
            Sql.Add('                 ISNULL(DTE15,0 ) DTE15,                    ');
            Sql.Add('                 ISNULL(DTE16,0 ) DTE16                     ');
            Sql.Add('                                                            ');
            Sql.Add('FROM (                                                      ');
            Sql.Add('            SELECT                                          ');
            Sql.Add('                 A.ID             ID,                       ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''01'' THEN 1 ELSE 0 END),0 ) DTE01,  ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''02'' THEN 1 ELSE 0 END),0 ) DTE02,  ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''03'' THEN 1 ELSE 0 END),0 ) DTE03,  ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''04'' THEN 1 ELSE 0 END),0 ) DTE04,  ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''05'' THEN 1 ELSE 0 END),0 ) DTE05,  ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''06'' THEN 1 ELSE 0 END),0 ) DTE06,  ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''07'' THEN 1 ELSE 0 END),0 ) DTE07,  ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''08'' THEN 1 ELSE 0 END),0 ) DTE08,  ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''09'' THEN 1 ELSE 0 END),0 ) DTE09,  ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''10'' THEN 1 ELSE 0 END),0 ) DTE10,  ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''11'' THEN 1 ELSE 0 END),0 ) DTE11,  ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''12'' THEN 1 ELSE 0 END),0 ) DTE12,  ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''13'' THEN 1 ELSE 0 END),0 ) DTE13,  ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''14'' THEN 1 ELSE 0 END),0 ) DTE14,  ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''15'' THEN 1 ELSE 0 END),0 ) DTE15,  ');
            Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''16'' THEN 1 ELSE 0 END),0 ) DTE16   ');
            Sql.Add('            FROM  GAWRKSAT A, GAWRKSDT B                                            ');
            Sql.Add('              WHERE A.SDTE = B.SDTE                                                 ');
            Sql.Add('              AND A.ID = B.ID                                                       ');
            Sql.Add('              AND A.CLS_CD = B.CLS_CD                                               ');
            Sql.Add('             AND B.DTE LIKE ''' + sDteString + '%'' ');
            Sql.Add(' GROUP BY A.ID                                                                      ');
            Sql.Add(') A , (SELECT DEPT_CD, JOBTYPE_CD, POSRK_CD, NM, ID,COST_UNT_CD,IN_DTE, RET_DTE FROM GAINSAMT   ');
            Sql.Add('       WHERE  1   =  1                                                              ');
            Sql.Add('       AND JOBTYPE_CD in (''61'', ''62'') ');
            Sql.Add('       AND (RET_DTE IS NULL OR RET_DTE LIKE ''' + sDteString + '%'' )');
            Sql.Add('       AND DEPT_CD = ''' + s_UserDept + '''                                          ');
            Sql.Add(') B                                                                                 ');
            Sql.Add('WHERE B.ID *= A.ID                                                                  ');
            Sql.Add('ORDER BY B.DEPT_CD DESC, B.ID, B.JOBTYPE_CD, B.POSRK_CD, B.NM, B.COST_UNT_CD');
            memo1.text := Sql.Text;
            Open;
        end;

        if CDSet8880.IsEmpty then
        begin
            Screen.Cursor := crDefault;
            ShowMessage('자료가 없습니다.');
            CDSet8880.Active := False;
            Exit;
        end;

      //단시간근무자근무상황표인쇄
        if (Sender as TBitBtn).Tag < 5 then
        begin
            GA8880_1R := TGA8880_1R.create(Application);
            GA8880_1R.QuickRep1.PreviewInitialState := wsMaximized;

            if s_UserDept = '14AA' then
                GA8880_1R.QRLabelDept.Caption := '발신 : 약무계장  (인)'
            else
                GA8880_1R.QRLabelDept.Caption := '발신 : ' + Return_Dept_Name(ExecQuery, s_UserDept) +
                    '장  (인)';
            GADMCOS.CDSet_Sysdate.Active := False;
            GADMCOS.CDSet_Sysdate.Active := True;
            GA8880_1R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;
            GADMCOS.CDSet_Sysdate.Active := False;

            GA8880_1R.QRLabelYYMM.Caption := SpinEditYY.Text
                + '년 ' + SpinEditMM.Text;
         //본과의 "년""월"
            GA8880_1R.QRLabelYYMMs.Caption := '본과의 ' + SpinEditYY.Text
                + '년 ' + SpinEditMM.Text;
        end;
        if (Sender as TBitBtn).Tag = 3 then
        begin
            Screen.Cursor := crDefault;
            GA8880_1R.QuickRep1.Preview;
            GA8880_1R.Close;
        end
        else if (Sender as TBitBtn).Tag = 4 then
        begin
            GA8880_1R.QuickRep1.Print;
            GA8880_1R.Close;
        end
        else if (Sender as TBitBtn).Tag = 5 then
        begin
            ReportSend2GW(GW_CLS_REFRESH_PMDC, CDSet8880, 'GAWRKSAT', False);
        end;

    finally
        Screen.Cursor := crDefault;
    end;
end;

procedure TGA5100S.dblcbx_003Click(Sender: TObject);
var
    sKeyValue: string;
begin
  if CDSet1.Active = False then  Exit;

    GADMCOS.CDSet003r.Active := False;

   //근태구분콤보에서 직종코드를 얻어온다.
    if (Trim(dblcbx_003.Text) = '') then
        sKeyValue := ''
    else
        sKeyValue := dblcbx_003.KeyValue;

   //근태구분에 대한 근태사유만 선택한다.
    GADMCOS.CDSet003r.Filter   := 'CLS_CD = ''' + sKeyValue + ''''; // 직급
    GADMCOS.CDSet003r.Filtered := True;
    GADMCOS.CDSet003r.Active   := True;

   If dblcbx_003.KeyValue = '02' Then
    Begin
        dbed_OCC_DTE.Enabled := True;
        DTP2.Enabled := True;
        CDSet1.Edit;
        CDSet1.FieldByName('RSN_CD').AsString := '0302';
    End
   Else
    Begin
        CDSet1.Edit;
        CDSet1.FieldByName('OCC_DTE').AsString := '';

        dbed_OCC_DTE.Enabled := False;
        DTP2.Enabled := False;

        if dblcbx_003.KeyValue = '03' then
          begin
            CDSet1.Edit;
            CDSet1.FieldByName('RSN_CD').AsString := '0302';
          end
        else if dblcbx_003.KeyValue = '04' then
          begin
            CDSet1.Edit;
            CDSet1.FieldByName('RSN_CD').AsString := '0402';
          end
        else if dblcbx_003.KeyValue = '05' then
          begin
            CDSet1.Edit;
            CDSet1.FieldByName('RSN_CD').AsString := '0502';
          end
        else if dblcbx_003.KeyValue = '06' then
          begin
            CDSet1.Edit;
            CDSet1.FieldByName('RSN_CD').AsString := '0602';
          end
        else if dblcbx_003.KeyValue = '07' then
          begin
            CDSet1.Edit;
            CDSet1.FieldByName('RSN_CD').AsString := '0702';
          end
        else if dblcbx_003.KeyValue = '08' then
          begin
            CDSet1.Edit;
            CDSet1.FieldByName('RSN_CD').AsString := '0802';
          end
        else if dblcbx_003.KeyValue = '09' then
          begin
            CDSet1.Edit;
            CDSet1.FieldByName('RSN_CD').AsString := '0901';
          end
        else
          begin
            CDSet1.Edit;
            CDSet1.FieldByName('RSN_CD').AsString := '';
          end
    End;
end;

procedure TGA5100S.bbt_find2Click(Sender: TObject);
var
    sID, sDate, sDept_String: string;
begin

 if ((Sender as TBitBtn).Tag <> 1) and (RG1.ItemIndex = 0) and (dbed_ID.text = '') then
  begin
     showmessage('성명을 입력한후 Enter 키를 누르십시오.!');
     CDSet2.Active := False;
     dbeb_NM.SetFocus;
     exit;
  end;

  Try
   Application.ProcessMessages;

   Screen.Cursor := crSqlWait;
      //------------------------------------------------------------------------------+
      //	Relational Table: GAINSAMT, GAWRKSAT	 				|
      //------------------------------------------------------------------------------+
        if RG1.ItemIndex = 0 then
            sDept_String := ''
        else
         begin
            sDept_String := s_UserDept;
         end;

        CDDataSet2_OpenProcedure(Trim(dbed_ID.Text)   ,
                                 sDept_String         ,
                                 DateToStr2(DTP4.Date),
                                 DateToStr2(DTP5.Date));

        if (Sender is TBitBtn) then
            if UpperCase((Sender as TBitBtn).Name) <> 'BBT_FIND2' then Exit;

        if CDSet2.IsEmpty then
         begin
         //   if ((Sender as TBitBtn).Tag <> 1) then ShowMessage('조회조건에 대한 입력사항이 없습니다 !');
         end;

        //2018.11.30 박지혜팀장님 요청 -start
        AQuery := TADOQuery.Create(Application);
        AQuery.Connection := GADMCOS.ADOConn;
          With AQuery Do Begin
          Close;
          SQL.Clear;
          SQl.Add('select  sum(case when  CLS_CD =''04'' then DTE_CNT else 0 end )  CLS_CD04   /*연차*/   ');
          SQl.Add('       ,sum(case when  CLS_CD =''22'' then DTE_CNT else 0 end )  CLS_CD22   /*반차*/   ');
          SQl.Add('       ,sum(case when  CLS_CD =''21'' then DTE_CNT else 0 end )  CLS_CD21   /*특휴*/   ');
          SQl.Add('       ,sum(case when  CLS_CD =''26'' then DTE_CNT else 0 end )  CLS_CD26   /*장기재직휴가*/   ');        //2025.12.05
          SQl.Add('from GAWRKSAT                                                                          ');
          SQl.Add('where ID    = '''+Trim(dbed_ID.Text)    +'''                                           ');
          SQl.Add('and   SDTE >= '''+DateToStr2(DTP4.Date) +'''                                           ');
          SQl.Add('and   SDTE <= '''+DateToStr2(DTP5.Date) +'''                                           ');
          Open;
          first;

          if AQuery.RecordCount > 0 then
          begin
          pl_CLS_CD21.caption := '특별휴가 사용일수 ' + FieldByName('CLS_CD21').AsString  ;
          pl_CLS_CD04.caption := '연차 사용일수 '     + FieldByName('CLS_CD04').AsString  ;
          pl_CLS_CD22.caption := '반차 사용일수 '     + FieldByName('CLS_CD22').AsString  ;
          pl_CLS_CD99.caption := '장기재직휴가 사용일수 '     + FieldByName('CLS_CD26').AsString  ;    //2025.12.05
          end
          else
          begin
          pl_CLS_CD21.caption := ''  ;
          pl_CLS_CD04.caption := ''  ;
          pl_CLS_CD22.caption := ''  ;
          pl_CLS_CD99.caption := ''  ;    //2025.12.05
          end ;

          End;
          AQuery.Close;
          AQuery.Free;
         //2018.11.30 박지혜팀장님 요청 -end

   Finally
   Screen.Cursor := crDefault;
   End;
end;

procedure TGA5100S.bbt_saveClick(Sender: TObject);
var
    del_Cnt, nIndex, i, j, iCount,v_co, v_co1 : integer;
    iCount1,iCount2  ,v_PYDY,v_PYDY1,v_USDY,v_USDY1: integer;
    sString, sDate,v_sdate,v_edate: string;
    dSDate, dEDate: TDate;
    dMSdate,dMEdate: TDate;
    chk: Boolean;
    v_MS,v_ME,v_cls: string ;
    g_date,s_date,e_date :string ;
begin
   ////2009.02.10 총무과-183호관련 1. 휴직코드가  같을경우 새로운데이터가 입력되기전의 최대 값(시작일,종료일) -start
   dMSdate :=0;
   dMEdate :=0;

   cQuery := TADOQuery.Create(Application);
   cQuery.Connection := GADMCOS.ADOConn;

    with cQuery do
      begin
      Sql.Clear;
      Sql.Add(' SELECT WK_SUS_FDT MS, WK_SUS_TDT ME ,WK_SUS_CLS cls                ');
      Sql.Add('  FROM GBSALBCT                                                     ');
      Sql.Add(' WHERE ID     = ''' + Trim(CDSet1.FieldByName('ID').AsString) + ''' ');
      Sql.Add('   AND WK_SUS_CLS in ( ''1301'',''1311'')                           ');
      Open;
      end;

      If cQuery.RecordCount > 0 Then
      begin
        v_MS   := cQuery.FieldByName('MS').AsString ;
        v_ME   := cQuery.FieldByName('ME').AsString ;
        v_cls  := cQuery.FieldByName('cls').AsString ;
      end;

      if v_MS <>'' then
        dMSdate  := StrToDate2(v_MS);    //시간을 뺼수있도록 date로 변경
       if v_ME <>'' then
        dMEdate  := StrToDate2(v_ME);    //시간을 뺼수있도록 date로 변경

     cQuery.Close;
     cQuery.Free;
  ////02.10 총무과-183호관련 1. 휴직코드가  같을경우 새로운데이터가 입력되기전의 최대 값(시작일,종료일)  -end



 //입력항목체크
 IF CDSet1.State in [DsEdit, DSInsert] THEN
 BEGIN
    if (Trim(dbed_ID.Text) = '') or (dbeb_NM.Text = '') then
     begin
        ShowMessage('직원을 선택하십시오.');
        dbed_ID.SelectAll;
        dbed_ID.SetFocus;
        Exit;
     end;

    if (Trim(dblcbx_003.Text) = '') then
     begin
        ShowMessage('근태구분을 선택하십시오.');
        dblcbx_003.SetFocus;
        Exit;
     end;

    if (Trim(dblcbx_003r.KeyValue) = '') then
     begin
         ShowMessage('근태사유을 선택하십시오.');
         dblcbx_003r.SetFocus;
         Exit;
     end;

   //2014.01.29 휴가시작일과 종료일 비교
    if StrToDate2(dbed_SDTE.Text) > StrToDate2(dbed_SDTE.Text) then
     begin
     ShowMessage('휴가 시작일이 종료일보다 클수는 없습니다.');
     exit;
     end;

{
 //2014.01.29입력하는 년도보다 적은 년도는 입력할수 없게 한다.-start
      g_date := copy(DateToStr2(DTP1.Date),1,4) ;
      s_date := copy(dbed_SDTE.Text,1,4); //copy(DateToStr2(DTP3.Date),1,4) ;
      e_date := copy(dbed_EDTE.Text,1,4);//copy(DateToStr2(DTP6.Date),1,4) ;

     if s_date < g_date then
      begin
        ShowMessage('현재년도 보다 이전 년도는 입력 하실 수 없습니다.!' +#13#10 +
                    ''+#13#10 +
                     '휴가시작일자를 확인하세요!');
        Exit;
      end;

     if e_date < g_date then
      begin
        ShowMessage('현재년도 보다 이전 년도는 입력 하실 수 없습니다.!' +#13#10 +
                    ''+#13#10 +
                     '휴가종료일자를 확인하세요!');
        Exit;
      end;
    //2014.01.29입력하는 년도보다 적은 년도는 입력할수 없게 한다.-end
}

{
   //2013.05.29 포상휴가(20),특별휴가(21),연차(04)일땐 일수를 체크한다. -start
    IF  (Trim(dblcbx_003.KeyValue) ='20')  OR (Trim(dblcbx_003.KeyValue) ='21') OR
        (Trim(dblcbx_003.KeyValue) ='04')  OR (Trim(dblcbx_003.KeyValue) ='02') THEN
     BEGIN
         //1.달력에 체큰된 일자를 구한다.
          iCount1 := 0;
          iCount2 := 0;

          for i := 0 to CListBox1.Items.Count - 1 do
           begin
              if copy(CListBox1.Items.Strings[i],1,4) = (Copy(dbed_SDTE.Text, 1, 4)) then
                begin
                if (CListBox1.State[i] = cbChecked) then
                   begin
                   INC(iCount1);
                   end ;
                end
              else if copy(CListBox1.Items.Strings[i],1,4) = (Copy(dbed_EDTE.Text, 1, 4)) then
                 begin
                 if (CListBox1.State[i] = cbChecked) then
                   begin
                   INC(iCount2);
                   end;
                 end;
           end;

           //2.각 휴가에 대해 부여된 휴가 일수와 현재까지 사용한 휴가일수를 구한다.
            v_USDY  := 0;
            v_USDY1 := 0;


           AQuery := TADOQuery.Create(Application);
           AQuery.Connection := GADMCOS.ADOConn;

            With AQuery Do Begin
              Close;
              SQL.Clear;
              SQl.Add('SELECT x.CLS_CD,x.RSN_CD, x.RSN_NM, SUM(isnull(x.co,0))  PYDY, SUM(isnull(y.co,0)) USDY   ');
              SQl.Add('     ,SUM(CASE WHEN x.CLS_CD in (''20'',''21'',''04'') THEN isnull(x.co,0) -isnull(y.co,0)');
              SQl.Add('          ELSE isnull(x.co,0) END ) JADY                                                  ');
              SQl.Add('     ,CASE WHEN x.CLS_CD in (''20'',''21'',''04'') THEN x.YR END  YR                      ');
              SQl.Add('                                                                                          ');
              SQl.Add('FROM                                                                                      ');
              SQl.Add('(                                                                                         ');
              SQl.Add('/*1.근태마스터의 청가*/                                                                   ');
              SQl.Add('select ''' + COPY(Trim(dbed_SDTE.text),1,4)+ ''' YR                                       ');
              SQl.Add('      ,CLS_CD                                                                             ');
              SQl.Add('      ,RSN_CD                                                                             ');
              SQl.Add('      ,RSN_NM                                                                             ');
              SQl.Add('      ,convert(int,(str_replace(KYUNGJO_NM, ''일'', '''')))  co                           ');
              SQl.Add('from  GAVACCDT                                                                            ');
              SQl.Add('where CLS_CD = ''02''                                                                     ');
              SQl.Add('  and RSN_CD  =''' + Trim(dblcbx_003r.KeyValue) + '''                                     ');
             If  (Trim(dblcbx_003.KeyValue) = '20') or (Trim(dblcbx_003.KeyValue) = '21')  Then
              Begin
              SQl.Add('union all                                                                                 ');
              SQl.Add('select ''' + COPY(Trim(dbed_SDTE.text),1,4)+ ''' YR                                       ');
              SQl.Add('      ,b.CLS_CD                                                                           ');
              SQl.Add('      ,a.RSN_CD                                                                           ');
              SQl.Add('      ,''포상휴가''  RSN_NM                                                               ');
              SQl.Add('      ,sum(case when a.CLS_CD =''20'' then a.PYDY else 0 end)  co                         ');
              SQl.Add('from GAPSHOLDAY  a,  (select ''20'' CLS_CD) b                                             ');
              SQl.Add('where a.YR     =''' + COPY(Trim(dbed_SDTE.text),1,4)+ '''                                 ');
              SQl.Add('and   a.CLS_CD = ''20''                                                                   ');
              SQl.Add('and   a.ID =''' + Trim(dbed_ID.Text) + '''                                                ');
              SQl.Add('and   a.CLS_CD =*b.CLS_CD                                                                 ');
              SQl.Add('group by b.CLS_CD,a.RSN_CD                                                                ');
              SQl.Add('union all                                                                                 ');
              SQl.Add('select ''' + COPY(Trim(dbed_SDTE.text),1,4)+ ''' YR                                       ');
              SQl.Add('      ,b.CLS_CD                                                                           ');
              SQl.Add('      ,b.CLS_CD RSN_CD                                                                    ');
              SQl.Add('      ,''특별휴가''  RSN_NM                                                               ');
              SQl.Add('      ,sum(case when a.CLS_CD =''21'' then a.PYDY else 0 end)  co                         ');
              SQl.Add('from GAPSHOLDAY  a,  (select ''21'' CLS_CD) b                                             ');
              SQl.Add('where a.YR     =''' + COPY(Trim(dbed_SDTE.text),1,4)+ '''                                 ');
              SQl.Add('and   a.CLS_CD = ''21''                                                                   ');
              SQl.Add('and   a.ID =''' + Trim(dbed_ID.Text) + '''                                                ');
              SQl.Add('and   a.CLS_CD =*b.CLS_CD                                                                 ');
              SQl.Add('group by b.CLS_CD/*,a.RSN_CD*/                                                            '); //특별휴가는 구분이 별로 중요하지않음
              if   COPY(Trim(dbed_SDTE.text),1,4) <>  COPY(Trim(dbed_EDTE.text),1,4)   then
              begin
              SQl.Add('union all                                                                                 ');
              SQl.Add('select ''' + COPY(Trim(dbed_EDTE.text),1,4)+ ''' YR                                       ');
              SQl.Add('      ,b.CLS_CD                                                                           ');
              SQl.Add('      ,a.RSN_CD                                                                           ');
              SQl.Add('      ,''포상휴가''  RSN_NM                                                               ');
              SQl.Add('      ,sum(case when a.CLS_CD =''20'' then a.PYDY else 0 end)  co                         ');
              SQl.Add('from GAPSHOLDAY  a,  (select ''20'' CLS_CD) b                                             ');
              SQl.Add('where a.YR     =''' + COPY(Trim(dbed_EDTE.text),1,4)+ '''                                 ');
              SQl.Add('and   a.CLS_CD = ''20''                                                                   ');
              SQl.Add('and   a.ID =''' + Trim(dbed_ID.Text) + '''                                                ');
              SQl.Add('and   a.CLS_CD =*b.CLS_CD                                                                 ');
              SQl.Add('group by b.CLS_CD,a.RSN_CD                                                                ');
              SQl.Add('union  all                                                                                ');
              SQl.Add('select ''' + COPY(Trim(dbed_EDTE.text),1,4)+ ''' YR                                       ');
              SQl.Add('      ,b.CLS_CD                                                                           ');
              SQl.Add('      ,b.CLS_CD RSN_CD                                                                    ');
              SQl.Add('      ,''특별휴가''  RSN_NM                                                               ');
              SQl.Add('      ,sum(case when a.CLS_CD =''21'' then a.PYDY else 0 end)  co                         ');
              SQl.Add('from GAPSHOLDAY  a,  (select ''21'' CLS_CD) b                                             ');
              SQl.Add('where a.YR     =''' + COPY(Trim(dbed_EDTE.text),1,4)+ '''                                 ');
              SQl.Add('and   a.CLS_CD = ''21''                                                                   ');
              SQl.Add('and   a.ID =''' + Trim(dbed_ID.Text) + '''                                                ');
              SQl.Add('and   a.CLS_CD =*b.CLS_CD                                                                 ');
              SQl.Add('group by b.CLS_CD/*,a.RSN_CD*/                                                            ');
              end
              End;
             If  (Trim(dblcbx_003.KeyValue) = '04')  Then
              Begin
              SQl.Add('union                                                                                     ');
              SQl.Add('/*3.연차*/                                                                                ');
              SQl.Add('select case when isnull(a.YR,'''')='''' then b.YR else  a.YR end YR                       ');
              SQl.Add('       , ''04'' CLS_CD                                                                    ');
              SQl.Add('       , ''0402''  RSN_CD                                                                 ');
              SQl.Add('       ,''연차''   RSN_NM                                                                 ');
              SQl.Add('       , isnull(YRVAC_OCCR,0)  co                                                         ');
              SQl.Add('from GAPWKSTT  a ,                                                                        ');
              SQl.Add('     (select ''' + COPY(Trim(dbed_SDTE.text),1,4)+ ''' YR,                                ');
              SQl.Add('             ''' + COPY(Trim(dbed_EDTE.text),1,4)+ '''  YR1,''40'' CLS_CD20) b            ');
              SQl.Add('where (   (a.YR     =''' + COPY(Trim(dbed_SDTE.text),1,4)+ ''')                           ');
              SQl.Add('       or (a.YR     =''' + COPY(Trim(dbed_EDTE.text),1,4)+ '''))                          ');
              SQl.Add('and   ID =''' + Trim(dbed_ID.Text) + '''                                                  ');
              SQl.Add('and   ((a.YR =*b.YR) or  (a.YR =*YR1))                                                    ');
              End;
              SQl.Add(') x ,                                                                                     ');
              SQl.Add('(                                                                                         ');
              SQl.Add('/*4.개인별 근태상황*/                                                                     ');
              SQl.Add('select a.ID                                                                               ');
              SQl.Add('       ,a.CLS_CD                                                                          ');
              if (Trim(dblcbx_003.KeyValue) = '20') then
              SQl.Add('       ,''2001'' RSN_CD                                                                   ')
              else if (Trim(dblcbx_003.KeyValue) = '21') then
              SQl.Add('       ,''2101'' RSN_CD                                                                   ')
              else if (Trim(dblcbx_003.KeyValue) = '04') then
              SQl.Add('       ,''0401'' RSN_CD                                                                   ')
              else if (Trim(dblcbx_003.KeyValue) = '20') then
              SQl.Add('       ,a.RSN_CD                                                                          ');
              SQl.Add('       ,substring(b.DTE,1,4) YR                                                           ');
              SQl.Add('       ,count(b.DTE) co                                                                   ');
              SQl.Add('from   GAWRKSAT a , GAWRKSDT b                                                            ');
              SQl.Add('where  a.ID= b.ID                                                                         ');
              SQl.Add('and    a.CLS_CD   = b.CLS_CD                                                              ');
              SQl.Add('and    a.SDTE     = b.SDTE                                                                ');
              SQl.Add('and    (    (substring(b.DTE,1,4) =''' + COPY(Trim(dbed_SDTE.text),1,4)+ ''')             ');
              SQl.Add('         or (substring(b.DTE,1,4) =''' + COPY(Trim(dbed_EDTE.text),1,4)+ '''))            ');
              SQl.Add('and    a.ID =''' + Trim(dbed_ID.Text) + '''                                               ');
              SQl.Add('and    a.CLS_CD  =''' + Trim(dblcbx_003.KeyValue) + '''                                   ');
              if  Trim(dblcbx_003.KeyValue) ='02' then
              begin
              SQl.Add('and    a.RSN_CD  =''' + Trim(dblcbx_003r.KeyValue) + '''                                  ');
              end;
              SQl.Add('group by  a.ID                                                                            ');
              SQl.Add('       ,a.CLS_CD                                                                          ');

              if (Trim(dblcbx_003.KeyValue) = '20') then
              SQl.Add('       ,a.RSN_CD                                                                          ');
              SQl.Add('       ,substring(b.DTE,1,4)                                                              ');
              SQl.Add(') y                                                                                       ');
              SQl.Add('WHERE  x.CLS_CD *= y.CLS_CD                                                               ');
              if (Trim(dblcbx_003.KeyValue) = '20') then
              SQl.Add('AND    x.RSN_CD *= y.RSN_CD                                                               ');
              SQl.Add('AND    x.YR     *= y.YR                                                                   ');
              SQl.Add('GROUP by  x.CLS_CD,x.RSN_CD, x.RSN_NM                                                     ');
              SQl.Add('         ,CASE WHEN x.CLS_CD in (''20'',''21'',''04'') THEN x.YR END                      ');

            //  AQuery.SQL.SaveToFile('C:\insa.TXT');

              OPEN ;

               If AQuery.RecordCount > 0 Then
                Repeat
                  //시작년 -연차,포상,특별휴가는 근태사유는 상관없음 청가제외 청가는 년도를 체크하지않음//
                   if (Trim(dblcbx_003.KeyValue) <> '02' )                                    and
                    (COPY(Trim(dbed_SDTE.text),1,4) =AQuery.FieldByName('YR').AsString )      and
                    (Trim(dblcbx_003.KeyValue)      =AQuery.FieldByName('CLS_CD').AsString )  then
                   begin
                   v_USDY  := StrToInt(AQuery.FieldByName('USDY').AsString ) + iCount1 ;
                   v_PYDY  := StrToInt(AQuery.FieldByName('PYDY').AsString ) ;
                   end ;
                   //종료년-연차,포상,특별휴가는 근태사유는 상관없음청가제외 청가는 년도를 체크하지않음//
                   if (Trim(dblcbx_003.KeyValue) <> '02' )                                    and
                    (COPY(Trim(dbed_EDTE.text),1,4) =AQuery.FieldByName('YR').AsString )      and
                    (Trim(dblcbx_003.KeyValue)      =AQuery.FieldByName('CLS_CD').AsString )  then
                   begin
                   v_USDY1  := StrToInt(AQuery.FieldByName('USDY').AsString ) + iCount2 ;
                   v_PYDY1  := StrToInt(AQuery.FieldByName('PYDY').AsString ) ;
                   end ;
                   //청가는 년도는 따지지않음
                   if (Trim(dblcbx_003.KeyValue) = '02' )                                    and
                    (Trim(dblcbx_003r.KeyValue)     =AQuery.FieldByName('RSN_CD').AsString )  then
                   begin
                   v_USDY  := iCount1 ;
                   v_PYDY  := StrToInt(AQuery.FieldByName('PYDY').AsString ) ;
                   end ;

                AQuery.Next;
                Until AQuery.Eof;

    //2013.10.17 특휴나 연차등 일수산정이 애매한 부분이 있어서 일단 보류 -start
    //            if  v_USDY > v_PYDY then
    //            begin
    //            ShowMessage( COPY(Trim(dbed_SDTE.text),1,4)+'년도 ' +dblcbx_003.Text+ '휴가일 ('+IntToStr(v_PYDY)+'일)이 초과되었습니다. ' + #13#13 +
    //                         '일자를 확인하시기 바랍니다. ' );
    //            Exit;
    //            end;
    //
    //            if  v_USDY1 > v_PYDY1 then
    //            begin
    //            ShowMessage( COPY(Trim(dbed_EDTE.text),1,4)+'년도 ' +dblcbx_003.Text+ '휴가일 ('+IntToStr(v_PYDY1)+'일)이 초과되었습니다. ' + #13#13 +
    //                         '일자를 확인하시기 바랍니다. ' );
    //            Exit;
    //            end;
    //2013.10.17 특휴나 연차등 일수산정이 애매한 부분이 있어서 일단 보류 -
             AQuery.Close;
             AQuery.Free;
             end;
        End;
}

///2014.01.17 부서근태용 -start
//인사담당자는 일수에 상관없이 넣을 수 있도록 한다.
//IF (s_UserId <> '2009073') THEN
//IF (s_UserId <> '2015114') THEN //2015.07.16
//if (s_UserId <> '2015114') and (s_UserId <> '2017147') then        //2016.02.22
If AnsiCompareText(Trim(Application.Title), '인사관리(부서용)') = 0 Then
BEGIN
//1.특별휴가를 제외한 경우 반드시 적요를 기재하도록 기능 추가
         if  ((Trim(dblcbx_003.Text) <> '특별휴가') and
              (Trim(dbed_REM.text) = '')) then
        begin
            ShowMessage('근태(병가,청가,조퇴,기타 등) 입력 시 적요란에 사유를 필히 기재하여 주시기 바랍니다.');
            dbed_REM.SetFocus;
            Exit;
        end;
//2.특별휴가가 5일이상(파견직 6일이상) 인경우 입력할 수 없고 그 사유를 메세지 처리
{//2-1.현재 입력하고 있는 휴가의 일수를 체크
   //일반직 5일 , 파견직 6일 -start
    IF  ((dbed_PREV_ID.Text = '')  or  (copy(dbed_PREV_ID.Text,1,1) <> 'D') )  AND
         (Trim(dblcbx_003.Text) = '특별휴가')      AND
        (StrToInt(DBEdit5.text) > 5)                                 THEN
        begin
        showmessage( '특별휴가일(5일)이 초과되었습니다. ' + #13#13 +
                     '일자를 확인하시기 바랍니다. ' );
        exit ;
        end
    ELSE  IF ((dbed_PREV_ID.Text <> '')  or  (copy(dbed_PREV_ID.Text,1,1) = 'D') )  AND
         (Trim(dblcbx_003.Text) = '특별휴가')      AND
        (StrToInt(DBEdit5.text) > 6)                                 THEN
        begin
        showmessage( '특별휴가일(6일)이 초과되었습니다. ' + #13#13 +
                     '일자를 확인하시기 바랍니다. ' );
        exit ;
        end ;
}
//2-2.기 등록된 휴가의 일수를 체크
    IF  (Trim(dblcbx_003.KeyValue) ='21') AND  (Trim(dblcbx_003r.KeyValue) <>'2105') THEN
     BEGIN
      IF ((Copy(dbed_SDTE.Text, 1, 4)) = (Copy(dbed_EDTE.Text, 1, 4)))  THEN
        BEGIN
           AQuery := TADOQuery.Create(Application);
           AQuery.Connection := GADMCOS.ADOConn;
            With AQuery Do Begin
              Close;
              SQL.Clear;
             {
              SQl.Add(' SELECT ID, count(DTE)                                                        ');
              SQl.Add('  FROM GAWRKSDT                                                               ');
              SQl.Add('  WHERE  ID = ''' + Trim(dbed_ID.Text) + '''                                  ');
              SQl.Add('    AND  CLS_CD =''21''                                                       ');
              SQl.Add('    AND  substring(DTE,1,4)=''' + COPY(Trim(dbed_SDTE.text),1,4)+ '''         ');
              SQl.Add(' GROUP BY ID                                                                  ');
              }
            //2019.08.19 특별휴가 중 민방위 제외 (2105 오성진쌤 요청 -start
            SQl.Add(' SELECT b.ID, count(b.DTE)                                                 ');
            SQl.Add(' FROM GAWRKSAT a,  GAWRKSDT b                                              ');
            SQl.Add(' WHERE a.ID    = b.ID                                                      ');
            SQl.Add(' AND   a.SDTE  = b.SDTE                                                    ');
            SQl.Add(' AND   a.CLS_CD =''21''                                                    ');
            SQl.Add(' AND   a.RSN_CD <> ''2105''                                                ');
            SQl.Add(' AND   a.ID =''' + Trim(dbed_ID.Text) + '''                                ');
            SQl.Add(' AND   substring(b.DTE,1,4)=''' + COPY(Trim(dbed_SDTE.text),1,4)+ '''      ');
            SQl.Add(' GROUP BY b.ID                                                             ');
            //2019.08.19 특별휴가 중 민방위 제외 (2105 오성진쌤 요청 -end

              OPEN ;                                                                            
               If AQuery.RecordCount > 0 Then
                 v_co := StrToInt(AQuery.Fields[1].AsString) +StrToInt(DBEdit5.TEXT) ;

                 //일반직 5일 , 파견직 6일 -start
                 IF  ((dbed_PREV_ID.Text = '')  or  (copy(dbed_PREV_ID.Text,1,1) <> 'D') )  AND
//                     ( v_co > 5  )                                             THEN
                     ( v_co > 6  )                                             THEN            // 2021.04.19 건강검진 특별휴가 추가로 인하여 기존 5일 --> 6일로 변경 김은성샘 요청...
                      begin
                       ShowMessage( COPY(Trim(dbed_SDTE.text),1,4)+'년도 ' +'특별휴가일(5일)이 초과되었습니다. ' + #13#13 +
                                   '일자를 확인하시기 바랍니다. ' );
                       Exit;
                       end
              ELSE  IF  ((dbed_PREV_ID.Text <> '')  or  (copy(dbed_PREV_ID.Text,1,1) = 'D') )  AND
                       ( v_co > 6 )                                               THEN
                       begin
                       ShowMessage( COPY(Trim(dbed_SDTE.text),1,4)+'년도 ' +'정기 휴가일(6일)이 초과되었습니다. ' + #13#13 +
                                   '일자를 확인하시기 바랍니다. ' );
                       Exit;
                       end;
             AQuery.Close;
             AQuery.Free;
            end;
        END
      ELSE
        BEGIN
          iCount1 := 0;
          iCount2 := 0;

          for i := 0 to CListBox1.Items.Count - 1 do
           begin
              if copy(CListBox1.Items.Strings[i],1,4) = (Copy(dbed_SDTE.Text, 1, 4)) then
                begin
                if (CListBox1.State[i] = cbChecked) then
                   begin
                   INC(iCount1);
                   end ;
                end
              else if copy(CListBox1.Items.Strings[i],1,4) = (Copy(dbed_EDTE.Text, 1, 4)) then
                 begin
                 if (CListBox1.State[i] = cbChecked) then
                   begin
                   INC(iCount2);
                   end;
                 end;
           end;

           AQuery := TADOQuery.Create(Application);
           AQuery.Connection := GADMCOS.ADOConn;

            With AQuery Do Begin
              Close;
              SQL.Clear;
            {
              SQl.Add(' SELECT x.ID, sum(x.co), sum(x.co1)                                           ');
              SQl.Add(' from (                                                                       ');
              SQl.Add('  SELECT ID, count(DTE)  co, 0 co1                                            ');
              SQl.Add('  FROM GAWRKSDT                                                               ');
              SQl.Add('  WHERE  ID = ''' + Trim(dbed_ID.Text) + '''                                  ');
              SQl.Add('    AND  CLS_CD =''21''                                                       ');
              SQl.Add('    AND  substring(DTE,1,4)=''' + COPY(Trim(dbed_SDTE.text),1,4)+ '''         ');
              SQl.Add(' GROUP BY ID                                                                  ');
              SQl.Add('union all                                                                     ');
              SQl.Add(' SELECT ID, 0 co,  count(DTE) co1                                             ');
              SQl.Add('  FROM GAWRKSDT                                                               ');
              SQl.Add('  WHERE  ID = ''' + Trim(dbed_ID.Text) + '''                                  ');
              SQl.Add('    AND  CLS_CD =''21''                                                       ');
              SQl.Add('    AND  substring(DTE,1,4)=''' + COPY(Trim(dbed_EDTE.text),1,4)+ '''         ');
              SQl.Add(' GROUP BY ID                                                                  ');
              SQl.Add(' ) x                                                                          ');
              SQl.Add(' GROUP BY x.ID                                                                ');
             }


               //2019.08.19 특별휴가 중 민방위 제외 (2105 오성진쌤 요청 -start
               SQl.Add(' SELECT x.ID, sum(x.co), sum(x.co1)                                        ');
               SQl.Add(' from (                                                                    ');
               SQl.Add(' SELECT b.ID, count(b.DTE)  co, 0 co1                                      ');
               SQl.Add(' FROM GAWRKSAT a,  GAWRKSDT b                                              ');
               SQl.Add(' WHERE a.ID    = b.ID                                                      ');
               SQl.Add(' AND   a.SDTE  = b.SDTE                                                    ');
               SQl.Add(' AND   a.CLS_CD =''21''                                                    ');
               SQl.Add(' AND   a.RSN_CD <> ''2105''                                                ');
               SQl.Add(' AND   a.ID =''' + Trim(dbed_ID.Text) + '''                                ');
               SQl.Add(' AND   substring(b.DTE,1,4)=''' + COPY(Trim(dbed_SDTE.text),1,4)+ '''      ');
               SQl.Add(' GROUP BY b.ID                                                             ');
               SQl.Add('union all                                                                  ');
               SQl.Add(' SELECT b.ID, 0  co, count(b.DTE) co1                                      ');
               SQl.Add(' FROM GAWRKSAT a,  GAWRKSDT b                                              ');
               SQl.Add(' WHERE a.ID    = b.ID                                                      ');
               SQl.Add(' AND   a.SDTE  = b.SDTE                                                    ');
               SQl.Add(' AND   a.CLS_CD =''21''                                                    ');
               SQl.Add(' AND   a.RSN_CD <> ''2105''                                                ');
               SQl.Add(' AND   a.ID =''' + Trim(dbed_ID.Text) + '''                                ');
               SQl.Add(' AND   substring(b.DTE,1,4)=''' + COPY(Trim(dbed_EDTE.text),1,4)+ '''      ');
               SQl.Add(' GROUP BY b.ID                                                             ');
               SQl.Add(' ) x                                                                       ');
               SQl.Add(' GROUP BY x.ID                                                             ');
               //2019.08.19 특별휴가 중 민방위 제외 (2105 오성진쌤 요청 -end



               OPEN ;
               If AQuery.RecordCount > 0 Then
                 v_co  := StrToInt(AQuery.Fields[1].AsString) + iCount1 ;
                 v_co1 := StrToInt(AQuery.Fields[2].AsString) + iCount2 ;



                //2-3.휴가 시작년도의  일수를 체크
                 IF  ((dbed_PREV_ID.Text = '')  or  (copy(dbed_PREV_ID.Text,1,1) <> 'D') )  AND
//                      ( v_co > 5 )                                      THEN
                      ( v_co > 6 )                                      THEN  // 2021.04.19 건강검진 특별휴가 추가로 인하여 기존 5일 --> 6일로 변경 김은성샘 요청...
                      begin
                       ShowMessage( COPY(Trim(dbed_SDTE.text),1,4)+'년도 ' +'특별휴가일(5일)이 초과되었습니다. ' + #13#13 +
                                   '일자를 확인하시기 바랍니다. ' );
                       Exit;
                       end
                 ELSE  IF  ((dbed_PREV_ID.Text <> '')  or  (copy(dbed_PREV_ID.Text,1,1) = 'D') )  AND
                          (v_co > 6 ) then
                       begin
                       ShowMessage( COPY(Trim(dbed_SDTE.text),1,4)+'년도 ' +'특별휴가일(6일)이 초과되었습니다. ' + #13#13 +
                                   '일자를 확인하시기 바랍니다. ' );
                       Exit;
                       end;

                //2-4.휴가 종료년도의  일수를 체크
                 IF  ((dbed_PREV_ID.Text = '')  or  (copy(dbed_PREV_ID.Text,1,1) <> 'D') )  AND
//                      ( v_co1 > 5 )                                      THEN
                      ( v_co1 > 6 )                                      THEN  // 2021.04.19 건강검진 특별휴가 추가로 인하여 기존 5일 --> 6일로 변경 김은성샘 요청...
                      begin
                       ShowMessage( COPY(Trim(dbed_EDTE.text),1,4)+'년도 ' +'특별휴가일(5일)이 초과되었습니다. ' + #13#13 +
                                   '일자를 확인하시기 바랍니다. ' );
                       Exit;
                       end
                 ELSE  IF  ((dbed_PREV_ID.Text <> '')  or  (copy(dbed_PREV_ID.Text,1,1) = 'D') )  AND
                           (v_co1 > 6) then
                       begin
                       ShowMessage( COPY(Trim(dbed_EDTE.text),1,4)+'년도 ' +'특별휴가일(6일)이 초과되었습니다. ' + #13#13 +
                                   '일자를 확인하시기 바랍니다. ' );
                       Exit;
                       end;

             AQuery.Close;
             AQuery.Free;
             end;
        END;
    END;
                  //////////////////////장기재직휴가 2025.12.05//////////////////////
    IF  (Trim(dblcbx_003.KeyValue) ='26') THEN
     BEGIN
      IF ((Copy(dbed_SDTE.Text, 1, 4)) = (Copy(dbed_EDTE.Text, 1, 4)))  THEN
        BEGIN
           AQuery := TADOQuery.Create(Application);
           AQuery.Connection := GADMCOS.ADOConn;
            With AQuery Do Begin
              Close;
              SQL.Clear;
             {
              SQl.Add(' SELECT ID, count(DTE)                                                        ');
              SQl.Add('  FROM GAWRKSDT                                                               ');
              SQl.Add('  WHERE  ID = ''' + Trim(dbed_ID.Text) + '''                                  ');
              SQl.Add('    AND  CLS_CD =''21''                                                       ');
              SQl.Add('    AND  substring(DTE,1,4)=''' + COPY(Trim(dbed_SDTE.text),1,4)+ '''         ');
              SQl.Add(' GROUP BY ID                                                                  ');
              }

            SQl.Add(' SELECT b.ID, count(b.DTE)                                                 ');
            SQl.Add(' FROM GAWRKSAT a,  GAWRKSDT b                                              ');
            SQl.Add(' WHERE a.ID    = b.ID                                                      ');
            SQl.Add(' AND   a.SDTE  = b.SDTE                                                    ');
            SQl.Add(' AND   a.CLS_CD =''26''                                                    ');
            //SQl.Add(' AND   a.RSN_CD <> ''2105''                                                ');
            SQl.Add(' AND   a.ID =''' + Trim(dbed_ID.Text) + '''                                ');
            SQl.Add(' AND   substring(b.DTE,1,4)=''' + COPY(Trim(dbed_SDTE.text),1,4)+ '''      ');
            SQl.Add(' GROUP BY b.ID                                                             ');


              OPEN ;
               If (AQuery.RecordCount = 0) and (StrToInt(DBEdit5.TEXT) > StrToInt(lb_yoncha3.Caption)) Then
                     begin
                       ShowMessage( COPY(Trim(dbed_SDTE.text),1,4)+'년도 ' +'장기재직휴가일이 초과되었습니다. ' + #13#13 +
                                   '일자를 확인하시기 바랍니다.' );
                       Exit;
                       end    ;




               If AQuery.RecordCount > 0 Then
                 v_co := StrToInt(AQuery.Fields[1].AsString) +StrToInt(DBEdit5.TEXT) ;

                 //일반직 5일 , 파견직 6일 -start
                 IF  ((dbed_PREV_ID.Text = '')  or  (copy(dbed_PREV_ID.Text,1,1) <> 'D') )  AND
//                     ( v_co > 5  )                                             THEN
                     ( v_co > StrToInt(lb_yoncha3.Caption)  )                                             THEN
                      begin
                       ShowMessage( COPY(Trim(dbed_SDTE.text),1,4)+'년도 ' +'장기재직휴가일이 초과되었습니다. ' + #13#13 +
                                   '일자를 확인하시기 바랍니다.' );
                       Exit;
                       end
              ELSE  IF  ((dbed_PREV_ID.Text <> '')  or  (copy(dbed_PREV_ID.Text,1,1) = 'D') )  AND
                       ( v_co > StrToInt(lb_yoncha3.Caption) )                                               THEN
                       begin
                       ShowMessage( COPY(Trim(dbed_SDTE.text),1,4)+'년도 ' +'장기재직휴가일이 초과되었습니다. ' + #13#13 +
                                   '일자를 확인하시기 바랍니다.' );
                       Exit;
                       end;
             AQuery.Close;
             AQuery.Free;
            end;
        END
      END
   

END;
///2014.01.17 부서근태용 -end



//        if (s_UserId <> '2009073') then
//        if (s_UserId <> '2015114') then       //2015.07.16
//         if (s_UserId <> '2015114') and (s_UserId <> '2017147') then        //2016.02.22
         if (Application.Title <> '인사관리') AND (Application.Title <> 'GA1') then        //2021.07.26
         begin
            if (Insert_Checking(Copy(dbed_SDTE.Text, 1, 6) + '10') <> 0) then
            begin
                ShowMessage('이미 결재 완료된 기간이거나 '       + #13#13 +
                            '입력 기간이 지난 근태 사항입니다. ' + #13#13 +
                            '총무팀에 연락후 처리하시기 바랍니다.         ');
                Exit;
            end;
         end;

   TRY
    Screen.Cursor := crHourGlass;
    dSDate := 0;
    dEDate := 0;

   //*시작일,종료일의 입력형식과 입력여부를 체크한다-start
      Try
       if Trim(dbed_SDTE.Text) <> '' then dSDate := StrToDate2(dbed_SDTE.Text);
      Except
          ShowMessage('입력형식이 틀립니다 !');
          dbed_SDTE.SetFocus;
          Exit;
      End;

      Try
       if Trim(dbed_EDTE.Text) <> '' then dEDate := StrToDate2(dbed_EDTE.Text);
      Except
          ShowMessage('입력형식이 틀립니다 !');
          dbed_EDTE.SetFocus;
          Exit;
      End;

      If (dSDate = 0) or (dEDate = 0) Then
       Begin
          ShowMessage('기간이 입력되지 않았습니다 !');
          dbed_SDTE.SetFocus;
          Exit;
       End;

     if dSDate > dEDate then CDSet1.FieldByName('SDTE').AsString := DateToStr2(dEDate);
   //*시작일,종료일의 입력형식과 입력여부를 체크한다-end


   //**날짜입력칸의 선택된 날짜의 수를 구하여 체크한다 -start
   iCount := 0;
   For i := 0 to CListBox1.Items.Count - 1 Do
   Begin
     if (CListBox1.State[i] = cbChecked) then
     begin
         INC(iCount);
     end;
   End;

    //선택된 날짜가 없을경우 (0 일경우)
     if (iCount = 0) then
     begin
         ShowMessage('"기간선택"버튼으로 근태일자를 선택하십시오.');
         Exit;
     end;

     if CDSet1.FieldByName('DTE_CNT').AsInteger = 0 then
     begin
         ShowMessage('기간을 선택하십시오.');
         Exit;
     end;

    //확인해볼것 CDSet3이 비었으면 왜    GAWRKSDT 삭제하는가..
    If not NewChk Then
    Begin
     chk := False;
     if not CDSet3.IsEmpty then
        chk := True;
        Rc  := Delete_GAWRKSDT(CDSet3.FieldByName('SDTE').AsString, Trim(dbed_ID.Text), CDSet2.FieldByName('SEQ').AsInteger);
    End;

     sString := '';
     j := Trunc(dEDate - dSDate);

     For i := 0 to CListBox1.Items.Count - 1 Do
     Begin
       if (CListBox1.State[i] = cbChecked) then
       begin
         sDate  := Copy(CListBox1.Items[i], 1, 4) +
                   Copy(CListBox1.Items[i], 6, 2) +
                   Copy(CListBox1.Items[i], 9, 2) ;
         sString:= sString + '''' + sDate + '''' + ',';
       end;
     End;
     sString := Copy(sString, 1, Length(sString) - 1);
//이전소스)2015.06.09 동일날짜 오전오후 반차 입력가능하게-S
  //***근태사항일별테이블을 조회한다.(GAWRKSDT) -start			|
   CDDataSet3_OpenProcedure(Trim(dbed_ID.Text),
                            Trim(dblcbx_003.KeyValue),
                            Trim(sString));
//이전소스)2015.06.09 동일날짜 오전오후 반차 입력가능하게-E
{//2015.06.09 동일날짜 오전오후 반차 입력가능하게-S
     IF dblcbx_003.KeyValue <> '22' then
     BEGIN
          CDDataSet3_OpenProcedure(Trim(dbed_ID.Text), Trim(dblcbx_003.KeyValue), Trim(sString));
     END
     ELSE IF dblcbx_003.KeyValue = '22' then
     BEGIN
          CDDataSet3_OpenProcedure2(Trim(dbed_ID.Text), Trim(dblcbx_003.KeyValue), Trim(CDSet1.FieldByName('RSN_CD').AsString), Trim(sString));
     END;
}//2015.06.09 동일날짜 오전오후 반차 입력가능하게-E

 IF NOT CDSet3.IsEmpty THEN
 BEGIN
  GA5102S := TGA5102S.Create(Self);
  GA5102S.DBGrid1.DataSource := GA5100S.DS3;
  GA5102S.ShowModal;

     WIth CDSet3 Do
     BEgin
      del_Cnt := 0;
      While not eof Do
      Begin
        nIndex := CListBox1.Items.IndexOf(InsertBar(FieldByName('DTE').AsString));
        if nIndex >= 0 then
         begin
            CListBox1.State[nIndex] := cbUnChecked;
            Inc(del_Cnt);
         end;
        Next;
      End;
     ENd;

     GA5102S.Free;

    if NewChk then
    begin
        CDSet1.Edit;
        CDSet1.FieldByName('DTE_CNT').AsFloat := CDSet1.FieldByName('DTE_CNT').AsFloat - del_Cnt;
        Exit;
    end;
 END;

  Try
    with CDSet1 do
    begin
      if del_Cnt > 0 then
      begin
          Edit;
          FieldByName('DTE_CNT').AsFloat := FieldByName('DTE_CNT').AsFloat - del_Cnt;
      end;
      Post;
    end;
  Except
    ShowMessage('저장시점에 오류를 발생하였습니다. 확인하시기 바랍니다. !');
    Exit;
  End;

  //근태사항일별 입력 (체크된 날짜만 근태사항 일별테이블에 입력한다)
  For i := 0 to CListBox1.Items.Count - 1 Do
  Begin
     If (CListBox1.State[i] = cbChecked) Then
     Begin
         Rc := 0;
         Rc := Insert_GAWRKSDT(Trim(dbed_ID.Text),
                               Trim(DateToStr2(dSDate)),
                               Trim(DateToStr2(StrToDate(CListBox1.Items.Strings[i]))),
                               dblcbx_003.KeyValue,
                               Trim(s_UserID)
                               , CDSet1.FieldByName('SEQ').AsInteger);
//이전소스)2015.06.09 반차가 하루에 오전, 오후 나눠서 들어가게 하면?-S
         if Rc < 0 then
          begin
             ShowMessage('저장시점에 오류를 발생하였습니다. 확인하시기 바랍니다. !');
             Rc := Delete_GAWRKSDT(Trim(DateToStr2(dSDate)), Trim(dbed_ID.Text), CDSet2.FieldByName('SEQ').AsInteger);
             Exit;
          end;
//이전소스)2015.06.09 반차가 하루에 오전, 오후 나눠서 들어가게 하면?-E
{//2015.06.09 반차가 하루에 오전, 오후 나눠서 들어가게 하면?-S
         if Rc < 0 then
          begin
               IF( dblcbx_003.KeyValue <> '22') THEN
               BEGIN
                    ShowMessage('저장시점에 오류를 발생하였습니다. 확인하시기 바랍니다. !');
                    Rc := Delete_GAWRKSDT(Trim(DateToStr2(dSDate)), Trim(dbed_ID.Text));
                    Exit;
               END;
          end;
}//2015.06.09 반차가 하루에 오전, 오후 나눠서 들어가게 하면?-E
     End;
  End;

{//2013.12.26까지 사용본-start
// 근태관련 사항중  급여에 반영할 데이타 처리  --- 2005-10-12
 // 병가(01), 휴직(13), 정직(14), 연수(10), 파견(10)...
 IF (Trim(CDSet1.FieldByName('CLS_CD').AsString) = '13')   OR     //휴직
    (Trim(CDSet1.FieldByName('CLS_CD').AsString) = '14')   OR     //정직
    (Trim(CDSet1.FieldByName('RSN_CD').AsString) = '1004') OR     //연수
    (Trim(CDSet1.FieldByName('RSN_CD').AsString) = '0214') OR     //산전후휴기
    (Trim(CDSet1.FieldByName('RSN_CD').AsString) = '1008') THEN   //파견
 BEGIN

     //같은 휴직코드일때 MAX값이 들어가도록 수정
     with CDSet22 do
       begin
       Sql.Clear;
       Sql.Add(' SELECT MAX(SDTE) MAS, MAX(EDTE) MAE                                     ');
       Sql.Add('   FROM GAWRKSAT                                                         ');
       Sql.Add('  WHERE ID     = ''' + Trim(CDSet1.FieldByName('ID').AsString) + '''     ');
       Sql.Add('    AND CLS_CD = ''' + Trim(CDSet1.FieldByName('CLS_CD').AsString) + ''' ');
       Sql.Add('    AND RSN_CD = ''' + Trim(CDSet1.FieldByName('RSN_CD').AsString) + ''' ');
       Open;
     end;

     ////휴직코드가  같을경우 새로운데이터가 입력되기전(A)의 최대종료일과
     ///새로 입력되는(B) 시작일의 차이가 하루면 휴직 시작일은 입력되기전(A)의 최대 시작일로 두고 휴직종료일만 새로 입력되는(B)종료일로 update

     If  (Trim(CDSet1.FieldByName('SDTE').AsString) <= Trim(CDSet22.FieldByName('MAS').AsString ))        and
         (Trunc(dSDate  - dMEdate ) = 1 )  and   ((Trim(CDSet1.FieldByName('RSN_CD').AsString) ) =v_cls ) and
         ((Trim(CDSet1.FieldByName('RSN_CD').AsString) ='1301') or (Trim(CDSet1.FieldByName('RSN_CD').AsString) ='1311'))    Then
         Begin
         v_sdate   := v_MS;
         v_edate   := CDSet22.FieldByName('MAE').AsString ;
         End
     Else if (Trim(CDSet1.FieldByName('SDTE').AsString) <= Trim(CDSet22.FieldByName('MAS').AsString))    and
         (Trunc(dSDate  - dMEdate ) <> 1 ) and  ((Trim(CDSet1.FieldByName('RSN_CD').AsString) ) =v_cls ) and
         ((Trim(CDSet1.FieldByName('RSN_CD').AsString) ='1301') or (Trim(CDSet1.FieldByName('RSN_CD').AsString) ='1311'))    Then
         Begin
         v_sdate   := CDSet22.FieldByName('MAS').AsString ;
         v_edate   := CDSet22.FieldByName('MAE').AsString ;
         End

     Else
         Begin
          v_sdate      := CDSet1.FieldByName('SDTE').AsString  ;
          v_edate      := CDSet1.FieldByName('EDTE').AsString  ;
         End  ;
   ////휴직코드가  같을경우 새로운데이터가 입력되기전(A)의 최대종료일과
   ///새로 입력되는(B) 시작일의 차이가 하루면 휴직 시작일은 입력되기전(A)의 최대 시작일로 두고 휴직종료일만 새로 입력되는(B)종료일로 update

////급여에 반영할 데이타   2013.05.28 보류
////    WIth ExecQuery DO
////     BEgin
////       Sql.Clear;
////       Sql.ADD('UPDATE GBSALBCT SET');
////         if Trim(CDSet1.FieldByName('CLS_CD').AsString) = '13' then
////           begin
////                 Sql.ADD('  WK_SUS_CLS = ''' + Trim(CDSet1.FieldByName('RSN_CD').AsString) + ''', ');
////                 Sql.ADD('  WK_SUS_FDT = ''' + v_sdate + ''' , ');
////                 Sql.ADD('  WK_SUS_TDT = ''' + v_edate + '''   ');
////           end
////         else if Trim(CDSet1.FieldByName('CLS_CD').AsString) = '14' then
////           begin
////             Sql.ADD('  WK_SSP_CLS = ''' + Trim(CDSet1.FieldByName('RSN_CD').AsString) + ''', ');
////             Sql.ADD('  WK_SSP_FDT = ''' + v_sdate + ''' , ');
////             Sql.ADD('  WK_SSP_TDT = ''' + v_edate + '''   ');
////           end
////         else if Trim(CDSet1.FieldByName('RSN_CD').AsString) = '1004' then
////           begin
////             Sql.ADD('  WK_EDU_CLS = ''' + Trim(CDSet1.FieldByName('RSN_CD').AsString) + ''', ');
////             Sql.ADD('  WK_EDU_FDT = ''' + v_sdate + ''' , ');
////             Sql.ADD('  WK_EDU_TDT = ''' + v_edate + '''   ');
////           end
////         else if Trim(CDSet1.FieldByName('RSN_CD').AsString) = '0214' then
////           begin
////             Sql.ADD('  WK_OTH1 = ''' + Trim(CDSet1.FieldByName('RSN_CD').AsString) + ''', ');
////             Sql.ADD('  WK_OTH1_FDT = ''' + v_sdate + ''' , ');
////             Sql.ADD('  WK_OTH1_TDT = ''' + v_edate + '''   ');
////           end
////         else if Trim(CDSet1.FieldByName('RSN_CD').AsString) = '1008' then
////           begin
////             Sql.ADD('  WK_PA_CLS = ''' + Trim(CDSet1.FieldByName('RSN_CD').AsString) + ''', ');
////             Sql.ADD('  WK_PA_FDT = ''' + v_sdate + ''' , ');
////             Sql.ADD('  WK_PA_TDT = ''' + v_edate + '''   ');
////           end;
////       Sql.ADD('WHERE ID = ''' + Trim(CDSet1.FieldByName('ID').AsString) + '''   ');
////       ExecSql;
////     ENd;
////
//2013.12.26까지 사용본-end}

//2013.12.26 산전후휴가만 급여데이터로 이관한다-start
 IF  (Trim(CDSet1.FieldByName('RSN_CD').AsString) = '0214') THEN   //산전후휴가
 BEGIN
     //같은 휴직코드일때 MAX값이 들어가도록 수정
     with CDSet22 do
       begin
       Sql.Clear;
       Sql.Add(' SELECT MAX(SDTE) MAS, MAX(EDTE) MAE                                     ');
       Sql.Add('   FROM GAWRKSAT                                                         ');
       Sql.Add('  WHERE ID     = ''' + Trim(CDSet1.FieldByName('ID').AsString) + '''     ');
       Sql.Add('    AND CLS_CD = ''' + Trim(CDSet1.FieldByName('CLS_CD').AsString) + ''' ');
       Sql.Add('    AND RSN_CD = ''' + Trim(CDSet1.FieldByName('RSN_CD').AsString) + ''' ');
       Open;
     end;

    WIth ExecQuery DO
     BEgin
       Sql.Clear;
       Sql.ADD('UPDATE GBSALBCT SET');
       if Trim(CDSet1.FieldByName('RSN_CD').AsString) = '0214' then
       begin
         Sql.ADD('  WK_OTH1 = ''' + Trim(CDSet1.FieldByName('RSN_CD').AsString) + ''',     ');
         Sql.ADD('  WK_OTH1_FDT = ''' + Trim(CDSet1.FieldByName('SDTE').AsString) + ''', ');
         Sql.ADD('  WK_OTH1_TDT = ''' + Trim(CDSet1.FieldByName('EDTE').AsString) + '''  ');
       end ;
      Sql.ADD('WHERE ID = ''' + Trim(CDSet1.FieldByName('ID').AsString) + '''   ');
      ExecSql;
    ENd;
 END;
//2013.12.26 산전후휴가만 급여데이터로 이관한다-end

{//2014.01.24 경조비 문서대신 그룹웨어 결재 올리라는 메세지로 대체한다. -start
    if Trim(CDSet1.FieldByName('CLS_CD').AsString) = '02' then
     begin
        if PnlComm.Visible = False then PnlComm.Visible := True;
     end;

    ShowMessage('저장되었습니다 !');

    if Trim(CDSet1.FieldByName('CLS_CD').AsString) = '02' then
     begin
        if PnlComm.Visible = True then PnlComm.Visible := False;
     end;
//원래 멘트 관련 증빙 서류는 반드시 신청 당일까지 총무과로 제출바랍니다.
//2014.01.24 경조비 문서대신 그룹웨어 결재 올리라는 메세지로 대체한다. -end}

//2014.01.24 경조비 문서대신 그룹웨어 결재 올리라는 메세지로 대체한다. -start
    if (AnsiCompareText(Trim(Application.Title), '인사관리(부서용)') = 0) and
       (PnlComm.Visible = False) then PnlComm.Visible := True;


    ShowMessage('저장되었습니다 !');

    if PnlComm.Visible = True then PnlComm.Visible := False;
//2014.01.24 경조비 문서대신 그룹웨어 결재 올리라는 메세지로 대체한다. -end

   CDDataSet2_OpenProcedure(Trim(dbed_ID.Text),
                            Trim(CDSetnm.FieldByName('DEPT_CD').AsString),
                            DateToStr2(DTP4.Date),
                            DateToStr2(DTP5.Date));

   gb_ACPTNO := CDSet2ACPTNO.Text;

 //	****근태사항일별테이블을 조회한다.(GAWRKSDT)			|
       sString := '';
       sString := sString + '''' + CDSet1.FieldByName('SDTE').Value + '''';
       CDDataSet3_OpenProcedure(Trim(dbed_ID.Text),
                                Trim(dblcbx_003.KeyValue),
                                sString);
       Screen.Cursor := crDefault;
       CListBox1.Clear;

       if NewChk then
           CDDataSet1_OpenProcedure(CDSet1.FieldByName('ID').AsString,
                                    CDSet1.FieldByName('SDTE').AsString,
                                    CDSet1.FieldByName('SEQ').AsInteger,
                                    CDSet1.FieldByName('CLS_CD').AsString);

       NewChk := False;

       dbed_ID.SelectAll;
       dbed_ID.SetFocus;

         //2013.05.27 성명등 기본내역은 남겨두고 clear -start
            CListBox1.Clear;
            CDSetnm.SQL.Clear;
            CDSetnm.SQL.Text :=   ' SELECT * FROM GAINSAMT                                     '
                                + '   WHERE ID = ''' + CDSet1.FieldByName('ID').AsString + ''' '
                                + '   OR NM = ''' + CDSet1.FieldByName('ID').AsString + '''    ' ;

            CDSetnm.Open;

            CDSet1.Active := False;
            CDSet2.Active := False;
         //2013.05.27 성명등 기본내역은 남겨두고 clear -end


         { //2013.05.27까지 사용본 -start
            bbt_ClearClick(bbt_Clear);
            DTP4.Date :=  DTP1.Date;
            DTP5.Date :=  DTP1.Date;
          //2013.05.27까지 사용본 -end}
        finally
            Screen.Cursor := crDefault;
            bbt_find2Click(bbt_find2);
            bbt_inputClick(bbt_input);
        end;
 END
 ELSE
 BEGIN
   ShowMessage('현재는 추가 진행작업 상황이 아닙니다. ' + #13#13 +
               '추가 버튼을 누르신 후 작업을 진행하시기 바랍니다');
   Exit;
 END;
end;


procedure TGA5100S.CDDataCDSetnm_OpenProcedure(m_sID: string);
begin
    try
        Screen.Cursor := crSqlWait;
        with CDSetnm do
        begin
            Sql.Clear;
            Sql.Add(' SELECT * FROM GAINSAMT ');
            Sql.Add(' WHERE ID = :ID ');
            Parameters.ParamByName('ID').Value := Trim(m_sID);
            Open;
        end;

    finally
        Screen.Cursor := crDefault;
    end;
end;

//#+------------------------------------------------------------------------------+
//#|	RPC Name	: gaa_sel_GAWRKSAT					|
//#|	Description	: 근태사항테이블을 조회한다.				|
//#|	AUTHOR		: 야정호					        |
//#|	Relational Table: GAWRKSAT						|
//#+------------------------------------------------------------------------------+

procedure TGA5100S.CDDataSet1_OpenProcedure(m_sID, m_sSDTE: String; m_SEQ: Integer; m_sCLS_CD: string);
var
    sString: string;
begin
    try
        Screen.Cursor := crSqlWait;
        with CDSet1 do
        begin
            Sql.Clear;
            sString := 'SELECT A.NM	NM'
            + #13#10 + '  , B.ID, B.SDTE, B.SEQ, B.EDTE, B.CLS_CD, B.RSN_CD, B.REM, B.A_YN, B.A_ID, B.B_YN, B.B_ID, B.YN, B.DTE_CNT, B.ACPTNO'
            + #13#10 + '  , B.OCC_DTE, B.MONY, B.BOKJI_YN, B.EDIT_DTE, B.EDIT_ID, B.JOBTYPE_CD, B.POSRK_CD, B.DEPT_CD, B.COST_UNT_CD, B.WORD_YN'
            + #13#10 + '  , B.TRIP_PURPOSE, B.TRIP_PLACE, B.TRIP_CAR, B.TRIP_COST, B.GW_STEP, B.GW_DOCID'
            + #13#10 + '  , '''' PHONE '
            + #13#10 + 'FROM GAINSAMT A, GAWRKSAT B '
            + #13#10 + 'WHERE A.ID = B.ID ';

            if Trim(m_sID) <> '' then
                sString := sString + ' AND B.ID = ''' + Trim(m_sID) + ''' ';

            if Trim(m_sSDTE) <> '' then
                sString := sString + ' AND B.SDTE LIKE ''' + Trim(m_sSDTE) + ''' ';

            if m_SEQ > 0 then
                sString := sString + ' AND B.SEQ = ' + IntToStr(m_SEQ) + ' ';

            if Trim(m_sCLS_CD) <> '' then
                sString := sString + ' AND B.CLS_CD = ''' + Trim(m_sCLS_CD) + ''' ';

            sString := sString + ' ORDER BY B.SDTE DESC';

            Sql.Text := sString;

            Open;
        end;
    finally
        Screen.Cursor := crDefault;
    end;
end;

//------------------------------------------------------------------------------+
//	RPC Name	: gaa_sel_GAWRKSAT5100					|
//	Description	: 부서의 근태및 경조현황을 조회한다.			|
//	Relational Table: GAINSAMT, GAWRKSAT	 				|
//------------------------------------------------------------------------------+

procedure TGA5100S.CDDataSet2_OpenProcedure(m_sID, m_sDEPT_CD, m_sSDTE1, m_sSDTE2: string);
var
    sString: string;
begin
    try
        Screen.Cursor := crSqlWait;

        with CDSet2 do
        begin
            Sql.Clear;
            sString := ' SELECT  A.ID ID, A.NM	NM'
           + #13#10  + ' , B.*'
           //+ #13#10  + '  , B.ID, B.SDTE, B.SEQ, B.EDTE, B.CLS_CD, B.RSN_CD, B.REM, B.A_YN, B.A_ID, B.B_YN, B.B_ID, B.YN, B.DTE_CNT, B.ACPTNO'
           //+ #13#10  + '  , B.OCC_DTE, B.MONY, B.BOKJI_YN, B.EDIT_DTE, B.EDIT_ID, B.JOBTYPE_CD, B.POSRK_CD, B.DEPT_CD, B.COST_UNT_CD, B.WORD_YN'
           //+ #13#10  + '  , B.TRIP_PURPOSE, B.TRIP_PLACE, B.TRIP_CAR, B.TRIP_COST, B.GW_STEP, B.GW_DOCID'
           + #13#10  + ' ,C.PY_BOOK_1 '
           + #13#10  + ' FROM GAINSAMT A, GAWRKSAT B , GBSALBCT C'
           + #13#10  + ' WHERE A.ID = B.ID'
           + #13#10  + '   AND A.ID *= C.ID';
            if Trim(m_sID) <> '' then
                sString := sString + ' AND B.ID = ''' + Trim(m_sID) + ''' ';

            if (s_UserId <> '02374') and (s_UserId <> '51778') then
            begin
                if Trim(m_sDEPT_CD) <> '' then
                    sString := sString + ' AND B.DEPT_CD =''' + Trim(m_sDEPT_CD) + ''' ';
            end
            else if (s_UserId = '02374') or (s_UserId = '51778') then
            begin
                if Trim(m_sDEPT_CD) <> '' then
                begin
                    sString := sString + ' AND B.DEPT_CD IN ( SELECT DISTINCT DEPT_CD FROM CCDEPART '
                        + ' WHERE ( DEPT_CD = ''' + s_UserDept + ''' OR DEPT_CD = ''21BA'' '
                  // 의무기록실 추가
                    + '   OR SUP_DEPT_CD = ''' + s_UserDept + ''') '
                        + '   and DEPT_NM NOT LIKE ''%과'' '
                        + '   AND DEPT_CD NOT IN (''14AA'',''21DO'',''21AA'') )';
                end;
            end;

            sString := sString + ' AND (B.SDTE >= ''' + Trim(m_sSDTE1) + ''' AND B.SDTE <= ''' +
                Trim(m_sSDTE2) + ''' )';
            sString := sString + ' ORDER BY  SDTE DESC, ID ASC';

            Sql.Text := sString;
            memo1.Text := Sql.Text;
            Open;
        end;

    finally
        Screen.Cursor := crDefault;
    end;
end;

//	Description	: 근태사항일별테이블을 조회한다.			|
procedure TGA5100S.CDDataSet3_OpenProcedure(m_sID, m_sCLS_CD, m_sSDTE: string);
begin
    try
        Screen.Cursor := crSqlWait;
        with CDSet3 do
        begin
            Sql.Clear;
            Sql.Add(' SELECT    A.*,                ');
            Sql.Add('	    	     B.CODNAME	CODNAME ');
            Sql.Add('FROM GAWRKSDT A, CCCODEST B    ');
            Sql.Add('WHERE  1   =   2               ');
            if Trim(m_sID) <> '' then
                Sql.Add('  AND (A.ID = ' + '''' + Trim(m_sID) + '''' + ')');
            Sql.Add('  AND (B.CODEGUBN = ''003'')                        ');
            if Trim(m_sSDTE) <> '' then
                Sql.Add('  AND (A.CLS_CD *= B.CCD) AND (A.SDTE IN (' + Trim(m_sSDTE) + '))');
            Open;
//SQL.SaveToFile('C:\CDDataSet3_OpenProcedure.txt');
        end;
    finally
        Screen.Cursor := crDefault;
    end;
end;

//	Description	: 근태사항일별테이블을 조회한다.			|
procedure TGA5100S.CDDataSet3_OpenProcedure2(m_sID, m_sCLS_CD, m_sRSN_CD, m_sSDTE: string);
begin
    try
        Screen.Cursor := crSqlWait;
        with CDSet3 do
        begin
            Sql.Clear;
            Sql.Add(' SELECT    A.*,                ');
            Sql.Add('	    	     B.CODNAME	CODNAME ');
            Sql.Add('FROM GAWRKSDT A, CCCODEST B, GAWRKSAT C    ');
            Sql.Add('WHERE  1   =   1               ');
            if Trim(m_sID) <> '' then
            begin
                Sql.Add('  AND (A.ID = ' + '''' + Trim(m_sID) + '''' + ')');
                Sql.Add('  AND A.ID = C.ID                               ');
            end;
            Sql.Add('  AND (B.CODEGUBN = ''003'')                        ');
            if Trim(m_sSDTE) <> '' then
                Sql.Add('  AND (A.CLS_CD *= B.CCD) AND (A.SDTE IN (' + Trim(m_sSDTE) + '))');
            Sql.Add('  AND A.CLS_CD = ' + '''' + Trim(m_sCLS_CD) + '''' + ' ');
            Sql.Add('  AND C.RSN_CD = ' + '''' + Trim(m_sRSN_CD) + '''' + ' ');
            Sql.Add('  AND A.SDTE   = C.SDTE                              ');

            Open;
//SQL.SaveToFile('C:\CDDataSet3_OpenProcedure.txt');
        end;
    finally
        Screen.Cursor := crDefault;
    end;
end;

procedure TGA5100S.bbt_inserDateClick(Sender: TObject);
var
    i: integer;
    dSDate, dEDate: TDate;
    v_date,g_date,s_date,e_date :string;
begin
    if CDSet1.Active = False then    Exit;

    dSDate := 0;
    dEDate := 0;

    if (Trim(dbed_SDTE.Text)='') or (Trim(dbed_EDTE.Text)='') then
     begin
        ShowMessage('기간을 입력하세요 !');
        dbed_SDTE.SetFocus;
        Exit;
     end;

    try
     if (Trim(dbed_SDTE.Text) <> '') then
      begin
            dSDate := StrToDate2(dbed_SDTE.Text);
      end;
    except
        ShowMessage('시작 일자를 입력하세요 !');
        dbed_SDTE.SetFocus;
        Exit;
    end;

    try
     if (Trim(dbed_EDTE.Text) <> '') then
      begin
         dEDate := StrToDate2(dbed_EDTE.Text);
      end;
    except
        ShowMessage('종료일자를 입력하세요 !');
        dbed_EDTE.SetFocus;
        Exit;
    end;

   //날짜첵크
    if Trunc(dEDate - dSDate) + 1 <= 0 then
     begin
        ShowMessage('시작일자가 종료일자보다 클수 없습니다.');
        dbed_SDTE.Text;
        Exit;
     end;


   //2014.01.29입력하는 년도보다 적은 년도는 입력할수 없게 한다.-start
      g_date := copy(DateToStr2(DTP1.Date),1,4) ;
      s_date := copy(dbed_SDTE.Text,1,4); //copy(DateToStr2(DTP3.Date),1,4) ;
      e_date := copy(dbed_EDTE.Text,1,4);//copy(DateToStr2(DTP6.Date),1,4) ;

   IF AnsiCompareText(ExtractFileName(Application.ExeName), 'GA4.exe') = 0 THEN
   BEGIN
     if s_date < g_date then
      begin
        ShowMessage('현재년도 보다 이전 년도는 입력 하실 수 없습니다.!' + #13#10 +
                    ''+#13#10 +
                     '휴가시작일자를 확인하세요!');
        Exit;
      end;

     if e_date < g_date then
      begin
        ShowMessage('현재년도 보다 이전 년도는 입력 하실 수 없습니다.!' +#13#10 +
                    ''+#13#10 +
                     '휴가종료일자를 확인하세요!');
        Exit;
      end;
    //2014.01.29입력하는 년도보다 적은 년도는 입력할수 없게 한다.-end
   END;




   //체크리스트박스를 클리어한다.
    CListBox1.Items.Clear;
   //두날짜사이의 날짜를 보여준다.
   //시작일자부터 종료일자 까지 Items 을 Add
    FOR i := 0 to Trunc(dEDate - dSDate) DO
    BEgin
         CListBox1.Items.Add(DateToStr(dSDate + i));
         CListBox1.Checked[i] := True;

         //2008.12.12 이미등록되어있는 휴가일과 중복되는지 확인하는 쿼리////
         v_date := DateToStr(dSDate + i) ;
         v_date := copy(v_date,1,4)+ copy(v_date,6,2)+ copy(v_date,9,2) ;
//이전소스)2015.06.09 반차의 경우 하루에 두번 입력 가능하게-S
         BEGIN
              AQuery := TADOQuery.Create(Application);
              AQuery.Connection := GADMCOS.ADOConn;
              With AQuery Do
              Begin
                   Close;
                   SQL.Clear;
                   SQl.Add(' SELECT B.SDTE,B.EDTE,A.ID, A.DTE, count(A.DTE) CO');
                   SQl.Add('  FROM GAWRKSDT A, GAWRKSAT B                     ');
                   SQl.Add('  WHERE  A.ID = ''' + Trim(dbed_ID.Text) + '''    ');
                   SQl.Add('    AND  A.DTE= :v_date                           ');
                   SQl.Add('    AND  A.ID   = B.ID                            ');
                   SQl.Add('    AND  A.SDTE = B.SDTE                          ');
                   SQL.Add('    AND  A.CLS_CD = ''' + Trim(dblcbx_003r.KeyValue) + '''');
                   SQl.Add(' GROUP BY B.SDTE,B.EDTE,A.ID, A.DTE               ');

                   Parameters.ParamByName('v_date').Value := v_date;

                   OPEN ;
                   IF AQuery.Fields[4].AsInteger > 0 THEN
                   begin
                        ShowMessage( COPY(Trim(v_date),1,4)+'년'+COPY(Trim(v_date),5,2)+'월'+COPY(Trim(v_date),7,2)+'일'+'  이미 등록되어있는 일자입니다.'+#13#10+
                                    '아래 "근태사황조회"에서 근태시작일과 근태종료일을 확인하시기 바랍니다. ' );
                        CListBox1.Clear;
                        CDSet1.Cancel;
                        DTP4.Date := StrToDate2(AQuery.Fields[0].Value);
                        DTP5.Date := StrToDate2(AQuery.Fields[1].Value);
                        bbt_save.Enabled := false ;
                        // bbt_find2Click(sender);
                        EXIT;
                   end;
                   AQuery.Close;
                   AQuery.Free;
              End;
         END;
//이전소스)2015.06.09 반차의 경우 하루에 두번 입력 가능하게-E
{//2015.06.09 반차의 경우 하루에 두번 입력 가능하게-S
         If dblcbx_003.KeyValue <> '22' then
         BEGIN
              AQuery := TADOQuery.Create(Application);
              AQuery.Connection := GADMCOS.ADOConn;
              With AQuery Do
              Begin
                   Close;
                   SQL.Clear;
                   SQl.Add(' SELECT B.SDTE,B.EDTE,A.ID, A.DTE, count(A.DTE) CO');
                   SQl.Add('  FROM GAWRKSDT A, GAWRKSAT B                     ');
                   SQl.Add('  WHERE  A.ID = ''' + Trim(dbed_ID.Text) + '''    ');
                   SQl.Add('    AND  A.DTE= :v_date                           ');
                   SQl.Add('    AND  A.ID   = B.ID                            ');
                   SQl.Add('    AND  A.SDTE = B.SDTE                          ');
                   SQl.Add(' GROUP BY B.SDTE,B.EDTE,A.ID, A.DTE               ');

                   Parameters.ParamByName('v_date').Value := v_date;

                   OPEN ;
                   IF AQuery.Fields[4].AsInteger > 0 THEN
                   begin
                        ShowMessage( COPY(Trim(v_date),1,4)+'년'+COPY(Trim(v_date),5,2)+'월'+COPY(Trim(v_date),7,2)+'일'+'  이미 등록되어있는 일자입니다.'+#13#10+
                                    '아래 "근태사황조회"에서 근태시작일과 근태종료일을 확인하시기 바랍니다. ' );
                        CListBox1.Clear;
                        CDSet1.Cancel;
                        DTP4.Date := StrToDate2(AQuery.Fields[0].Value);
                        DTP5.Date := StrToDate2(AQuery.Fields[1].Value);
                        bbt_save.Enabled := false ;
                        // bbt_find2Click(sender);
                        EXIT;
                   end;
                   AQuery.Close;
                   AQuery.Free;
              End;
         END
         else if dblcbx_003.KeyValue = '22' then
         Begin
              AQuery := TADOQuery.Create(Application);
              AQuery.Connection := GADMCOS.ADOConn;
              With AQuery Do
              Begin
                   Close;
                   SQL.Clear;
                   SQl.Add(' SELECT B.SDTE,B.EDTE,A.ID, A.DTE, count(A.DTE) CO');
                   SQl.Add('  FROM GAWRKSDT A, GAWRKSAT B                     ');
                   SQl.Add('  WHERE  A.ID = ''' + Trim(dbed_ID.Text) + '''    ');
                   SQl.Add('    AND  A.DTE= :v_date                           ');
                   SQl.Add('    AND  A.ID   = B.ID                            ');
                   SQl.Add('    AND  A.SDTE = B.SDTE                          ');
                   SQl.Add('    AND  A.CLS_CD = ''22''                         ');
                   SQL.Add('    AND  B.RSN_CD = ''' + Trim(CDSet1.FieldByName('RSN_CD').AsString) + '''    ');
                   SQl.Add(' GROUP BY B.SDTE,B.EDTE,A.ID, A.DTE               ');

                   Parameters.ParamByName('v_date').Value := v_date;

                   OPEN ;
                   IF AQuery.Fields[4].AsInteger > 0 THEN
                   begin
                        ShowMessage( COPY(Trim(v_date),1,4)+'년'+COPY(Trim(v_date),5,2)+'월'+COPY(Trim(v_date),7,2)+'일'+'  이미 동일한 반차가 등록되었습니다.'+#13#10+
                                    '아래 "근태사황조회"에서 확인하시기 바랍니다. ' );
                        CListBox1.Clear;
                        CDSet1.Cancel;
                        DTP4.Date := StrToDate2(AQuery.Fields[0].Value);
                        DTP5.Date := StrToDate2(AQuery.Fields[1].Value);
                        bbt_save.Enabled := false ;
                        // bbt_find2Click(sender);
                        EXIT;
                   end;
                   AQuery.Close;
                   AQuery.Free;
              End;
         end;
}//2015.06.09 반차의 경우 하루에 두번 입력 가능하게-E
    //2008.12.12 이미등록되어있는 휴가일과 중복되는지 확인하는 쿼리////
    ENd;

    CDSet1.Edit;
    CDSet1.FieldByName('DTE_CNT').AsFloat := i;
end;

procedure TGA5100S.CDSet8880CalcFields(DataSet: TDataSet);
var
    yy, mm, dd: Integer;
begin
   //단시간근무자근무상황표인쇄의 "월"차발생여부
    If (CDSet8880.FieldByName('DTE05').AsInteger > 0) Or
       (CDSet8880.FieldByName('DTE01').AsInteger > 0) Then
        CDSet8880Ca_MON_YN.Value := '무'
    Else
     Begin
        CDSet8880Ca_MON_YN.Value := '유';

        if (Length(SpinEditMM.Text) = 1) and (SpinEditMM.Value < 10) then
            SpinEditMM.Text := '0' + SpinEditMM.Text;

        if (Copy(CDSet8880.FieldByName('IN_DTE').AsString, 1, 6) = SpinEditYY.Text + SpinEditMM.Text) then
         begin
            if (Copy(CDSet8880.FieldByName('IN_DTE').AsString, 7, 2) = '01') then
                CDSet8880Ca_MON_YN.Value := '유'
            else
                CDSet8880Ca_MON_YN.Value := '무';
         end;

        if (Copy(CDSet8880.FieldByName('RET_DTE').AsString, 1, 6) = SpinEditYY.Text + SpinEditMM.Text) then
         begin
            yy := StrToInt(Copy(CDSet8880.FieldByName('RET_DTE').AsString, 1, 4));
            mm := StrToInt(Copy(CDSet8880.FieldByName('RET_DTE').AsString, 5, 2));
            dd := StrToInt(Copy(CDSet8880.FieldByName('RET_DTE').AsString, 7, 2));

            if (dd = kcMonthDays(mm, yy)) then  CDSet8880Ca_MON_YN.Value := '유'
            else
                CDSet8880Ca_MON_YN.Value := '무';
         end;
     End;
end;

procedure TGA5100S.CListBox1ClickCheck(Sender: TObject);
var
    i, iCount: integer;
begin
   //체크된 날짜의 수를 구한다.
    iCount := 0;
    for i := 0 to CListBox1.Items.Count - 1 do
    begin
        if (CListBox1.State[i] = cbChecked) then
        begin
            iCount := iCount + 1
        end;
    end;
   //날짜가 0 일경우
    if (iCount = 0) then
    begin
        ShowMessage('근태일자를 선택하십시오.');
    end;

   //체크된 날짜의 수를 구하여 보여준다.
   //두날짜사이의 일수를 얻는다.
    CDSet1.Edit;
    CDSet1.FieldByName('DTE_CNT').AsFloat := iCount;
end;

procedure TGA5100S.dblcbx_003rClick(Sender: TObject);
begin
    if CDSet1.Active = False then   Exit;

    if (Length(Trim(dblcbx_003.Text)) = 0) or (Trim(dblcbx_003.Text) = '') then
    begin
        ShowMessage('근태구분을 선택하세요 !');
        Exit;
    end;

    if CDSet1.FieldByName('CLS_CD').AsString = '02' then
    begin
        ShowMessage('청가기간은 ' + GADMCOS.CDSet003r.FieldByName('KYUNGJO_NM').AsString + '이고 ' +
            #13
            +
            '경조비는 ' + InsertComma(GADMCOS.CDSet003r.FieldByName('MONY').AsString) + '입니다 !');
    end;
end;

procedure TGA5100S.CDSet1NewRecord(DataSet: TDataSet);
begin
    if (CDSetnm.IsEmpty) or (Length(Trim(CDSetnm.FieldByName('NM').AsString)) = 0) then
    begin
        ShowMessage('개인번호를 조회하세요 !');
        CDSet1.Active := False;
        Exit;
    end;

    DataSet.FieldByName('ID').AsString := dbed_ID.Text;
    DataSet.FieldByName('JOBTYPE_CD').AsString := CDSetnm.FieldByName('JOBTYPE_CD').AsString;
    DataSet.FieldByName('POSRK_CD').AsString := CDSetnm.FieldByName('POSRK_CD').AsString;
    DataSet.FieldByName('DEPT_CD').AsString := CDSetnm.FieldByName('DEPT_CD').AsString;
    DataSet.FieldByName('COST_UNT_CD').AsString := CDSetnm.FieldByName('COST_UNT_CD').AsString;
    DataSet.FieldByName('EDIT_ID').Value := s_UserID;
    NewChk := True;
end;

procedure TGA5100S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  {//2013.10.17까지 사용본 -start
   with CDSet1 do
        if (State in [dsEdit, dsInsert]) then
            case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                [mbYes, mbNo, mbCancel], 0) of
                mrYes: bbt_saveClick(Sender);
                mrCancel: CanClose := False;
            end;
  //2013.10.17까지 사용본 -end}

    with CDSet1 do
      if (State in [dsEdit, dsInsert]) then Close;

    if GADMCOS.CDSet003.Active  = True then GADMCOS.CDSet003.Active  := False;
    if GADMCOS.CDSet003r.Active = True then GADMCOS.CDSet003r.Active := False;

end;

procedure TGA5100S.DTP4Change(Sender: TObject);
begin
    if DTP4.Date > DTP5.Date then
     begin
        DTP5.Date := DTP4.Date;
     end;
    MaskEdit1.Text :=DateToStr(DTP4.Date) ;
    MaskEdit2.SetFocus;
end;

procedure TGA5100S.DTP5Change(Sender: TObject);
begin
    if DTP4.Date > DTP5.Date then
     begin
        DTP4.Date := DTP5.Date;
     end;
    MaskEdit2.Text :=DateToStr(DTP5.Date) ;
end;

procedure TGA5100S.bbt_deleteClick(Sender: TObject);
var
dGSdate,dGEdate: TDate;
v_GS,v_GE,v_DE: string ;
v_sdate,v_edate,v_rsn :string;
v_MAS,v_MAE,v_RCD  :string;
v_co  : integer;

S_SYDATE, S_ID , S_SDTE , S_CLS_CD ,S_CONN_FORMID:String;
S_RSN_CD  : String;
S_DEPT_CD : String;
GWDOCStatus : Integer;
GWDOCParam : String;
begin
    if CDSet1.IsEmpty then begin
        ShowMessage('삭제할 내용이 없습니다 !');
        Exit;
    end;

    with CDSet1 do
    begin
        if FieldByName('YN').AsString = 'Y' then
        begin
            ShowMessage('결재된 근태는 삭제가 안됩니다 !');
            Exit;
        end;

        GWDOCParam:= '';
                
        S_SYDATE  := DateTostr2(DBEdit_get.Date)          ;
        S_ID      := CDSet2.FieldByName('ID').AsString    ;
        S_SDTE    := CDSet2.FieldByName('SDTE').AsString  ;
        S_CLS_CD  := CDSet2.FieldByName('CLS_CD').AsString;
        S_RSN_CD  := CDSet2.FieldByName('RSN_CD').AsString;
        S_DEPT_CD := CDSet2.FieldByName('DEPT_CD').AsString;

        IF (S_CLS_CD = '04') OR (S_CLS_CD = '21') OR (S_CLS_CD = '22') OR (S_CLS_CD = '09') OR (S_CLS_CD = '25') OR (S_CLS_CD = '21') OR (S_CLS_CD = '24') OR (S_CLS_CD = '02') OR (S_CLS_CD = '11')THEN
        BEGIN
            S_CONN_FORMID := 'VAC0' ;
        END
        // 2. 병가신청서
        ELSE IF (S_CLS_CD = '01') THEN
        BEGIN
            S_CONN_FORMID := 'VAC1' ;
        END
        // 3. 출장신청서
        ELSE IF (S_CLS_CD = '23') THEN
        BEGIN
            S_CONN_FORMID := 'VAC2' ;
        END
        // 4. 조퇴신청서
        ELSE IF (S_CLS_CD = '07') THEN
        BEGIN
            S_CONN_FORMID := 'VAC3' ;
        END
        // 5. 기타(휴가신청서)
        ELSE
        BEGIN
            S_CONN_FORMID := 'VAC0' ;
        END;

        GWDOCParam := S_CONN_FORMID + S_RSN_CD + S_ID + S_SDTE;

        GWDOCStatus := Rerurn_GWStatus(GWDOCParam);

        // 그룹웨어 연동문서 상태값 (초기값:1, 기안 및 결재중:2, 회수:3, 반송:4, 기안부서 결재완료:5, 회송:6)
        If GWDOCStatus = 2 Then
        Begin
            ShowMessage('그룹웨어 결재 중인 문서입니다. 삭제할 수 없습니다!');
            Exit;
        End
//        Else If GWDOCStatus = 5 Then
//      2021.07.26 사용부서 그룹웨어 연동결재 후 관리부서 인사팀에서 최종 결재까지 완료된 문서가
//      추후 근태 구분을 변경하기 위하여 수정되어야 할경우, 그룹웨어로 정정요청서를 받고 있으나, MIS 근태 입력값은 그룹웨어 결재 완료로 인하여 수정이 불가능함.
//      따라서, 인사팀에서는 결재 완료된 문서의 경우도 수정이 가능하도록 처리....김은성샘 요청.....
        Else If (Application.Title <> '인사관리') AND (Application.Title <> 'GA1') AND (GWDOCStatus = 5) Then
        Begin
            ShowMessage('그룹웨어 결재가 완료된 문서입니다. 삭제할 수 없습니다!');
            Exit;
        End;
    end;

    if MessageDlg('삭제하시겠습니까 ?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then   Exit;

    try
        Screen.Cursor := crHourGlass;

        Rc := Delete_GAWRKSDT(CDSet2.FieldByName('SDTE').AsString, Trim(dbed_ID.Text), CDSet2.FieldByName('SEQ').AsInteger);
        Rc := Delete_GAWRKSAT(CDSet2.FieldByName('SDTE').AsString, Trim(dbed_ID.Text), CDSet2.FieldByName('SEQ').AsInteger);

     ////2009.02.10 총무과-183호관련  1.삭제하려는 값의  휴직코드가 같고 휴직종료일이 같은 값의 시작일 구하기 -start
     dGSdate :=0;
     dGEdate :=0;

     with dQuery do
       begin
       Sql.Clear;
       Sql.Add(' SELECT WK_SUS_FDT MS, WK_SUS_TDT ME ,WK_SUS_CLS RSN                         ');
       Sql.Add('     FROM GBSALBCT                                                           ');
       Sql.Add('      WHERE ID     = ''' + Trim(CDSet1.FieldByName('ID').AsString) + '''     ');
       Sql.Add('        AND WK_SUS_CLS like ''13%''                                          ');
       Open;
     end;
     If dQuery.RecordCount > 0 Then
      Begin
       v_GS   := dQuery.FieldByName('MS').AsString ;
       v_GE   := dQuery.FieldByName('ME').AsString ;
       v_rsn  := dQuery.FieldByName('RSN').AsString ;
      End;

      ///삭제하려는 row의 시작일을 date로 변경
       if Trim(CDSet2.FieldByName('SDTE').AsString) <> '' then
         dGSdate  := StrToDate2(CDSet2.FieldByName('SDTE').AsString);    //시간을 뺼수있도록 date로 변경

     ////2009.02.10 총무과-183호관련 1.삭제하려는 값의  휴직코드가 같고 휴직종료일이 같은 값의 시작일 구하기 -end

     ////2.삭제하려는 해당 사번에 기 입력된 휴직코드가 있으면 있으면 그값의 max값을 구해서 넣어주기 위해서  -start
       with eQuery do
          begin
          Sql.Clear;
          Sql.Add(' SELECT MAX(SDTE) MAS, MAX(EDTE) MAE, RSN_CD RCD,count(*) co   ');
          Sql.Add('     FROM GAWRKSAT                                             ');
          Sql.Add('      WHERE ID     = ''' + Trim(dbed_ID.Text) + '''            ');
          Sql.Add('        AND CLS_CD = ''13''                                    ');
          Sql.Add(' GROUP BY RSN_CD                                               ');
           Open;
          end;
       If eQuery.RecordCount > 0 Then
        Begin
         v_MAS   := eQuery.FieldByName('MAS').AsString ;
         v_MAE   := eQuery.FieldByName('MAE').AsString ;
         v_RCD   := eQuery.FieldByName('RCD').AsString ;
         v_co    := eQuery.FieldByName('co').Asinteger ;
        End;
     ////2.삭제하려는 해당 사번에 기 입력된 휴직코드가 있으면 있으면 그값의 max값을 구해서 넣어주기 위해서  -end


     ////3.3-1.육아휴직일때 연속해서 들어간 데이터 중 삭제할때 급여테이블에 입력할 종료일은 삭제하려는 row값의 시작일에서 -1일로 계산입력
     /////3-2. 연속해서 들어가는 육아휴직이 아니거나, 육아휴직 아닐 경우 삭제할때 기 입력된 값이 있으면 그값을 급여테이블로 입력
     //// 3-3. 아예 휴직이 하나도 없어지면 null로 업데이트
     //3-1
       IF  (Trim(CDSet2.FieldByName('SDTE').AsString) <> v_GS ) and (Trim(CDSet2.FieldByName('EDTE').AsString) =v_GE )and
           ( (v_rsn ='1301')or ( v_rsn ='1311')) and ((Trim(CDSet2.FieldByName('RSN_CD').AsString) ) =v_rsn ) then
         BEGIN
             dGEdate := Trunc(dGSdate  - 1 );
             v_DE  :=DateToStr2(dGEdate);
             v_sdate   := v_GS;
             v_edate   := v_DE ;
             v_rsn     := v_rsn;
         END
     //3-2
       ELSE  IF  (Trim(CDSet2.FieldByName('SDTE').AsString) = v_GS ) and (Trim(CDSet2.FieldByName('EDTE').AsString) =v_GE )and
           ( v_co  > 0 ) then
         BEGIN
             v_sdate   := v_MAS;
             v_edate   := v_MAE;
             v_rsn     := v_RCD;
         END
     //3-3
       else
        BEGIN
             v_sdate   := '';
             v_edate   := '';
             v_rsn     := '';
        END;

      // 근태관련 사항중  급여에 반영할 데이타 처리  --- 2005-10-12
      // 병가(01), 휴직(13), 정직(14), 연수(10), 파견(10)...
        if
            (Trim(CDSet2.FieldByName('CLS_CD').AsString) = '13')   or   // 휴직
            (Trim(CDSet2.FieldByName('CLS_CD').AsString) = '14')   or   // 정직
            (Trim(CDSet2.FieldByName('RSN_CD').AsString) = '1004') or   // 연수
            (Trim(CDSet2.FieldByName('RSN_CD').AsString) = '0214') or   // 산전후휴가
            (Trim(CDSet2.FieldByName('RSN_CD').AsString) = '1008') then // 파견
        begin
            with ExecQuery do
            begin
                Sql.Clear;
                Sql.ADD('UPDATE GBSALBCT SET');
                if Trim(CDSet2.FieldByName('CLS_CD').AsString) = '13' then
                begin
                    Sql.ADD('  WK_SUS_CLS = ''' + v_rsn + ''' ,    ');
                    Sql.ADD('  WK_SUS_FDT = ''' + v_sdate + ''',   ');
                    Sql.ADD('  WK_SUS_TDT = ''' + v_edate + '''    ');
                end
                else if Trim(CDSet2.FieldByName('CLS_CD').AsString) = '14' then
                begin
                    Sql.ADD('  WK_SSP_CLS = NULL, ');
                    Sql.ADD('  WK_SSP_FDT = NULL, ');
                    Sql.ADD('  WK_SSP_TDT = NULL  ');
                end
                else if Trim(CDSet2.FieldByName('RSN_CD').AsString) = '0214' then
                begin
                    Sql.ADD('  WK_OTH1 = NULL, ');
                    Sql.ADD('  WK_OTH1_FDT = NULL, ');
                    Sql.ADD('  WK_OTH1_TDT = NULL  ');
                end
                else if Trim(CDSet2.FieldByName('RSN_CD').AsString) = '1004' then
                begin
                    Sql.ADD('  WK_EDU_CLS = NULL, ');
                    Sql.ADD('  WK_EDU_FDT = NULL, ');
                    Sql.ADD('  WK_EDU_TDT = NULL  ');
                end
                else if Trim(CDSet2.FieldByName('RSN_CD').AsString) = '1008' then
                begin
                    Sql.ADD('  WK_PA_CLS = NULL, ');
                    Sql.ADD('  WK_PA_FDT = NULL, ');
                    Sql.ADD('  WK_PA_TDT = NULL  ');
                end;
                Sql.ADD('WHERE ID = ''' + Trim(CDSet2.FieldByName('ID').AsString) + '''   ');
                ExecSql;
            end;
        end;

        ShowMessage('삭제되었습니다 !');

       //2013.05.27 까지 사용본 -start
       // bbt_ClearClick(Sender);
       //2013.05.27 까지 사용본 -end

       //2013.05.27 성명등 기본내역은 남겨두고 clear -start
          CListBox1.Clear;
          CDSetnm.SQL.Clear;
          CDSetnm.SQL.Text :=   ' SELECT * FROM GAINSAMT                                     '
                              + '   WHERE ID = ''' + CDSet1.FieldByName('ID').AsString + ''' '
                              + '   OR NM = ''' + CDSet1.FieldByName('ID').AsString + ''' '  ;

          CDSetnm.Open;

          CDSet1.Active := False;
          CDSet2.Active := False;
       //2013.05.27 성명등 기본내역은 남겨두고 clear -end

    finally
        bbt_find2Click(bbt_find2);
        bbt_inputClick(bbt_input);
        Screen.Cursor := crDefault;
    end;

    dbed_ID.SelectAll;
    dbed_ID.SetFocus;
end;

function kcMonthDays(nMonth, nYear: Integer): Integer;
const
    DaysPerMonth: array[1..12] of Integer = (31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31);
begin
    Result := DaysPerMonth[nMonth];

    if (nMonth = 2) and kcIsLeapYear(nYear) then Inc(Result);
end;

function kcIsLeapYear(nYear: Integer): Boolean;
begin
    Result := (nYear mod 4 = 0) and ((nYear mod 100 <> 0) or (nYear mod 400 = 0));
end;

procedure TGA5100S.me_YYMMKeyPress(Sender: TObject; var Key: Char);
begin
    if Key = #13 then
    begin
        bbt_findClick(Sender);
    end;
end;

procedure TGA5100S.dbed_SDTEExit(Sender: TObject);
var
    dSDate, dEDate, dDate, dEDate1: TDate;
    nDay: Integer;
begin
    if CDSet1.Active = False then
        Exit;

    dSDate := 0;
    dEDate := 0;

    try
     if Trim(dbed_SDTE.Text) <> '' then
     begin
         dSDate := StrToDate2(dbed_SDTE.Text);
     end;
    except
        ShowMessage('입력형식이 틀립니다 !');
        dbed_SDTE.SetFocus;
        Exit;
    end;

    try
     if Trim(dbed_EDTE.Text) <> '' then
     begin
         dEDate := StrToDate2(dbed_EDTE.Text);
     end;
    except
        ShowMessage('입력형식이 틀립니다 !');
        dbed_EDTE.SetFocus;
        Exit;
    end;

    if (dSDate = 0) then  Exit;

    if dSDate > dEDate then
    begin
        CDSet1.Edit;
        CDSet1.FieldByName('EDTE').AsString := DateToStr2(dSDate);
        CDSet1.FieldByName('DTE_CNT').AsFloat := 0;
        CListBox1.Clear;
    end;
end;

procedure TGA5100S.dbed_EDTEExit(Sender: TObject);
var
    dDate, dSDate, dEDate, dEDate1: TDate;
    nDay: Integer;
begin
    if CDSet1.Active = False then   Exit;

    dSDate := 0;
    dEDate := 0;

    try
        if Length(dbed_SDTE.Text) = 8 then
        begin
            dSDate := StrToDate2(dbed_SDTE.Text);
        end;
    except
        ShowMessage('입력형식이 틀립니다 !');
        dbed_SDTE.SetFocus;
        Exit;
    end;

    try
        if Length(dbed_EDTE.Text) = 8 then
        begin
            dEDate := StrToDate2(dbed_EDTE.Text);
        end;
    except
        ShowMessage('입력형식이 틀립니다 !');
        dbed_EDTE.SetFocus;
        Exit;
    end;

    if (dEDate = 0) then
        Exit;
    bbt_inserDateClick(bbt_inserDate);

    if dSDate > dEDate then
    begin
        CDSet1.Edit;
        CDSet1.FieldByName('SDTE').AsString := DateToStr2(dEDate);
        CDSet1.FieldByName('DTE_CNT').AsFloat := 0;
        CListBox1.Clear;
    end;
end;

procedure TGA5100S.bbt_inputClick(Sender: TObject);
begin
  bbt_save.Enabled := true;

  CDDataCDSetnm_OpenProcedure(Trim(dbed_ID.Text));

  CDDataSet1_OpenProcedure(Trim(dbed_ID.Text),
                           DateToStr2(DTP1.Date), 1,
                           '');

  CDDataSet2_OpenProcedure(Trim(dbed_ID.Text)   ,
                           ''                   ,
                           DateToStr2(DTP4.Date),
                           DateToStr2(DTP5.Date));

    with CDSet1 do
        if (State in [dsEdit, dsInsert]) then
            case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                [mbYes, mbNo], 0) of
                mrYes: bbt_saveClick(Sender);
            end;

    if Length(Trim(dbed_ID.Text)) = 0 then
    begin
        ShowMessage('성명을 입력후 Enter 키를 누르십시오.  !');
        dbeb_NM.SetFocus;
        Exit;
    end;

    CListBox1.Clear;
    CDSet1.Append;
    dblcbx_003.SetFocus;
end;

procedure TGA5100S.CDSet1AfterScroll(DataSet: TDataSet);
var
    i, j, nIndex: Integer;
    sString: string;
    dSDate, dEDate: TDate;
begin
    with CDSet1 do
    begin
        if FieldByName('YN').AsString = 'Y' then
        begin
            pl_Input.Enabled   := False;
            bbt_delete.Enabled := False;
        end
        else
        begin
            pl_Input.Enabled   := True;
           // bbt_delete.Enabled := True;
        end;

        Try
            Screen.Cursor := crSqlWait;
            try
                dSDate := 0;
                dEDate := 0;

                CListBox1.Clear;
                if Length(FieldByName('SDTE').AsString) = 8 then
                    dSDate := StrToDate2(FieldByName('SDTE').AsString);
                if Length(FieldByName('EDTE').AsString) = 8 then
                    dEDate := StrToDate2(FieldByName('EDTE').AsString);
            except
                Exit;
            end;

            if (Length(FieldByName('SDTE').AsString) <> 8) then
            begin
            //	Description	: 근태사항일별테이블을 조회한다.			|
                CDDataSet3_OpenProcedure(Trim(dbed_ID.Text),
                                         Trim(CDSet1.FieldByName('CLS_CD').AsString),
                                         '');
                Exit;
            end;

            j := Trunc(dEDate - dSDate);
            for i := 0 to j do
            begin
                CListBox1.Items.Add(InsertBar(DateToStr2(dSDate + i)));
            end;

         //	Description	: 근태사항일별테이블을 조회한다.			|
            sString := '';
            sString := sString + '''' + Trim(CDSet1.FieldByName('SDTE').Value) + '''';
            CDDataSet3_OpenProcedure(Trim(dbed_ID.Text),
                                     Trim(CDSet1.FieldByName('CLS_CD').AsString),
                                     sString);

            while not eof do
            begin
                nIndex := CListBox1.Items.Indexof(InsertBar(FieldByName('SDTE').Value));
                if nIndex >= 0 then
                begin
                    CListBox1.State[nIndex] := cbChecked;
                end;

                Next;
            end;

        Finally
            Screen.Cursor := crDefault;
        End;
    end;
end;

procedure TGA5100S.CListBox1DrawItem(Control: TWinControl; Index: Integer;
    Rect: TRect; State: TOwnerDrawState);
var
    sDate: string;
    dDate: TDate;
begin
    with CListBox1.Canvas do
    begin
        FillRect(Rect);
        sDate := CListBox1.Items[Index];

        dDate := StrToDate(sDate);
        if dateDayOfWeek(dDate) = 0 then
            Font.Color := clRed
        else if dateDayOfWeek(dDate) = 6 then
            Font.Color := clBlue
        else
            Font.Color := clBlack;

        TextRect(Rect, Rect.Left, Rect.Top, CListBox1.Items[Index])
    end;
end;

procedure TGA5100S.CDSet1SDTEChange(Sender: TField);
begin
    CDSet1.FieldByName('DTE_CNT').AsString := '';
    CListBox1.Clear;
end;

procedure TGA5100S.CDSet1EDTEChange(Sender: TField);
begin
    CDSet1.FieldByName('DTE_CNT').AsString := '';
    CListBox1.Clear;
end;

procedure TGA5100S.bbt_Print4Click(Sender: TObject);
var
    x: word;
    TempBookmark: TBookMark;
    i: Integer;
begin
    if CDSet2.IsEmpty then
    begin
        ShowMessage('출력할 내용이 없습니다 !');
        Exit;
    end;

    if DBgrid2.SelectedRows.Count = 0 then
    begin
        ShowMessage('출력할 내용을 선택하세요 !');
        Exit;
    end;

    try
        DBGrid2.Datasource.Dataset.DisableControls;
        TempBookmark := DBGrid2.Datasource.Dataset.GetBookmark;

        GA8870_1R := TGA8870_1R.create(Application);
        GA8870_1R.QuickRep1.PreviewInitialState := wsMaximized;

        try
            for i := st_Approval.Count - 1 downto 0 do
            begin
                if i = st_Approval.Count - 1 then
                    GA8870_1R.QRlbl_5.Caption := st_Approval[i]
                else if i = st_Approval.Count - 2 then
                    GA8870_1R.QRlbl_4.Caption := st_Approval[i]
                else if i = st_Approval.Count - 3 then
                    GA8870_1R.QRlbl_3.Caption := st_Approval[i]
                else if i = st_Approval.Count - 4 then
                    GA8870_1R.QRlbl_2.Caption := st_Approval[i]
                else if i = st_Approval.Count - 5 then
                    GA8870_1R.QRlbl_1.Caption := st_Approval[i];
            end;
            if st_Approval.Count <> 5 then
            begin
                if st_Approval.Count = 4 then
                begin
                    GA8870_1R.QRShp_1.Width := 0;
                    GA8870_1R.QRlbl_1.Caption := '';
                    GA8870_1R.QRlbl_1.Width := 0;
                end
                else if st_Approval.Count = 3 then
                begin
                    GA8870_1R.QRShp_1.Width := 0;
                    GA8870_1R.QRlbl_1.Caption := '';
                    GA8870_1R.QRlbl_1.Width := 0;
                    GA8870_1R.QRShp_2.Width := 0;
                    GA8870_1R.QRlbl_2.Caption := '';
                    GA8870_1R.QRlbl_2.Width := 0;

                    GA8870_1R.QRShp_7.Left  := GA8870_1R.QRShp_7.Left + 140;
                    GA8870_1R.QRShp_7.Width := GA8870_1R.QRShp_7.Width - 140;
                end
                else if st_Approval.Count = 2 then
                begin
                    GA8870_1R.QRShp_1.Width   := 0;
                    GA8870_1R.QRlbl_1.Caption := '';
                    GA8870_1R.QRlbl_1.Width   := 0;
                    GA8870_1R.QRShp_2.Width   := 0;
                    GA8870_1R.QRlbl_2.Caption := '';
                    GA8870_1R.QRlbl_2.Width   := 0;
                    GA8870_1R.QRShp_3.Width   := 0;
                    GA8870_1R.QRlbl_3.Caption := '';
                    GA8870_1R.QRlbl_3.Width   := 0;

                    GA8870_1R.QRShp_7.Left    := GA8870_1R.QRShp_7.Left + 210;
                    GA8870_1R.QRShp_7.Width   := GA8870_1R.QRShp_7.Width - 210;
                end;
            end;
        finally
        end;

        if (Sender as TBitBtn).Tag = 5 then
        begin
            GA8870_1R.QuickRep1.Preview;
            GA8870_1R.Close;
        end
        else if (Sender as TBitBtn).Tag = 6 then
        begin
            GA8870_1R.QuickRep1.Print;
            GA8870_1R.Close;
        end;

        DBGrid2.Datasource.Dataset.GotoBookmark(TempBookmark);
        DBGrid2.Datasource.Dataset.FreeBookmark(TempBookmark);

    finally
        DBGrid2.Datasource.Dataset.EnableControls;
    end;
end;

procedure TGA5100S.bbt_printClick(Sender: TObject);
var
    i: Integer;
begin
    if CDSet1.IsEmpty then
    begin
        ShowMessage('출력할 내용이 없습니다 !');
        Exit;
    end;

    if CDSet1.State in [dsEdit, dsInsert] then
    begin
        ShowMessage('변경사항내용이 있습니다 !+'#13 + '먼저, 저장을 하십시오...');
        Exit;
    end;

    try
        Screen.Cursor := crHourGlass; //모래시계시작
      //휴가원
        GA8871R := TGA8871R.create(Application);

        for i := st_Approval.Count - 1 downto 0 do
        begin
            if i = st_Approval.Count - 1 then
                GA8871R.QRlbl_5.Caption := st_Approval[i]
            else if i = st_Approval.Count - 2 then
                GA8871R.QRlbl_4.Caption := st_Approval[i]
            else if i = st_Approval.Count - 3 then
                GA8871R.QRlbl_3.Caption := st_Approval[i]
            else if i = st_Approval.Count - 4 then
                GA8871R.QRlbl_2.Caption := st_Approval[i] ;
        end;

        if st_Approval.Count <> 5 then
        begin
            if st_Approval.Count = 3 then
            begin
                GA8871R.QRlbl_2.Caption := '';
            end
            else if st_Approval.Count = 2 then
            begin
                GA8871R.QRlbl_2.Caption := '';
                GA8871R.QRlbl_3.Caption := '';
            end;
        end;

      //성명을 찍는다.
        GA8871R.QRLabelNM.Caption  := CDSetnmNM.Text;
        GA8871R.QRLabelNM2.Caption := CDSetnmNM.Text;
        GA8871R.QRLabelTel.Caption := CDSetnmINTEL.Text;

        if Length(CDSet1SDTE.Text) > 0 then
            GA8871R.QRLabelDate1.Caption
                := FormatDateTime('yyyy"년"  mm"월"  d"일" 부터', StrToDate2(CDSet1SDTE.Text));
        if Length(CDSet1EDTE.Text) > 0 then
            GA8871R.QRLabelDate2.Caption
                := FormatDateTime('yyyy"년"  mm"월"  d"일" 까지', StrToDate2(CDSet1EDTE.Text));
        GA8871R.QRLabelDateCount.Caption := '( '
                                            + CDSet1DTE_CNT.Text
                                            + ' ) 일간';
        GA8871R.QRLabelDept.Caption    := CDSetnmLu_DEPT_CD.Text;
        GA8871R.QRLabelJobtype.Caption := CDSetnmLu_JOBTYPE_CD.Text;
        GA8871R.QRLabelPosrk.Caption   := CDSetnmLu_POSRK_CD.Text;

        GA8871R.QRLabelID.Caption   := CDSet1ID.Text;
        GA8871R.QRLabelRSN.Caption  := CDSet1Lu_RSN_CD.Text;
        GA8871R.QRLabelRem.Caption  := GA5100S.CDSet2REM.Text;
        GA8871R.QRLabelCLS.Caption  := '위와 같이 휴가 ( ' + CDSet1Lu_CLS_CD.Text +
                                      ' )를 신청하오니 허락하여 주시기 바랍니다.';
        GA8871R.QRLabelDate.Caption := FormatDateTime('yyyy"년"  m"월"  d"일"', DTP1.Date);

        if Length(CDSet1ACPTNO.Text) = 0 then
            GA8871R.QRLabelDTE_CNT.Caption := '접수번호 : '  + gb_ACPTNO
        else
            GA8871R.QRLabelDTE_CNT.Caption := '접수번호 : '  + CDSet1ACPTNO.Text;

        if (Sender as TBitBtn).Tag = 7 then
        begin
            Screen.Cursor := crDefault; //모래시계끝
            GA8871R.QuickRep1.Preview;
            GA8871R.Close;
        end
        else if (Sender as TBitBtn).Tag = 8 then
        begin
            GA8871R.QuickRep1.Print;
            GA8871R.Close;
        end;

    finally
        Screen.Cursor := crDefault; //모래시계끝
    end;
end;

procedure TGA5100S.bbt_FindClick(Sender: TObject);
var
    sID, sDate, sString: string;
begin

// 2021.06.15 송보순 과장님 -> 김은성샘 요청 , 본인만 저장 및 조회하는 기능 풀어달라....
{
   If (AnsiCompareText(Trim(Application.Title), '인사관리(부서용)') = 0 ) and (s_Userid <> dbed_ID.Text) then
     begin
      showmessage('본인이 아니면 조회할 수 없습니다!');
      exit ;
     end;
}

 //2013.08.28 -start
  CDDataSet1_OpenProcedure(Trim(dbed_ID.Text),
                           DateToStr2(DTP1.Date), 1,
                           '');
 //2013.08.28 -end



    with CDSet1 do
    begin
        if (State in [dsEdit, dsInsert]) then
            case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,[mbYes, mbNo], 0) of
                mrYes: bbt_saveClick(Sender);
                mrNo : Exit;
            end;
    end;

    CListBox1.Clear;
    sID := dbed_ID.Text;

    with CDSetnm do
    begin
        Close;
        Sql.Clear;
        sString := ' SELECT * FROM GAINSAMT '
                 + ' WHERE ID = ''' + Trim(sID) + ''' '
                 + '   OR  NM = ''' + Trim(sID) + ''' ';
        SQL.Text := sString;
        Open;
    end;

    if CDSetnm.IsEmpty then
    begin
        Screen.Cursor := crDefault;
        ShowMessage('인사정보에 등록되지 않은 사원입니다 !');
        dbed_ID.SetFocus;
        Exit;
    end;

    if Length(CDSetnm.FieldByName('RET_DTE').AsString) > 0 then
    begin
        Screen.Cursor := crDefault;
        ShowMessage('퇴직처리된 사원입니다 !');
        dbed_ID.SetFocus;
        Exit;
    end;

end;

procedure TGA5100S.DBGrid2DrawColumnCell(Sender: TObject;
    const Rect: TRect; DataCol: Integer; Column: TColumn;
    State: TGridDrawState);
begin
    if (Sender as TDBGrid).DataSource.DataSet.FieldByName('YN').AsString = 'N' then
    begin
        with (Sender as TDBGrid).Canvas do
        begin
            Brush.Color := $00C993FF;
            FillRect(Rect);
            if (Column.Field.Tag = 1) and (Length(Column.Field.Text) > 0) then
                TextOut(Rect.Left, Rect.Top, InsertBar(Column.Field.Text))
            else if (Column.Field.Tag = 2) and (Length(Column.Field.Text) > 0) then
                TextOut(Rect.Left, Rect.Top, InsertBar(Column.Field.Text))
            else if (Column.Field.Tag = 3) and (Length(Column.Field.Text) > 0) then
                TextOut(Rect.Left, Rect.Top, InsertBar(Column.Field.Text))
            else
                TextOut(Rect.Left, Rect.Top, Column.Field.Text);
        end;
    end
    else if (Sender as TDBGrid).DataSource.DataSet.FieldByName('YN').AsString = 'Y' then
    begin
        with (Sender as TDBGrid).Canvas do
        begin
            Brush.Color := $00B5C364;
            FillRect(Rect);
            if (Column.Field.Tag = 1) and (Length(Column.Field.Text) > 0) then
                TextOut(Rect.Left, Rect.Top, InsertBar(Column.Field.Text))
            else if (Column.Field.Tag = 2) and (Length(Column.Field.Text) > 0) then
                TextOut(Rect.Left, Rect.Top, InsertBar(Column.Field.Text))
            else if (Column.Field.Tag = 3) and (Length(Column.Field.Text) > 0) then
                TextOut(Rect.Left, Rect.Top, InsertBar(Column.Field.Text))
            else
                TextOut(Rect.Left, Rect.Top, Column.Field.Text);
        end;
    end;
end;

procedure TGA5100S.bbt_ClearClick(Sender: TObject);
begin
    try
        Screen.Cursor := crHourGlass;

        CListBox1.Clear;
        CDSetnm.SQL.Clear;
        CDSetnm.SQL.Text := ' SELECT * FROM GAINSAMT WHERE ID = ''1'' ';
        CDSetnm.Open;

        CDSet1.Active := False;
        CDSet2.Active := False;

    finally
        dbeb_NM.SetFocus;
        Screen.Cursor := crDefault;
    end;
end;

procedure TGA5100S.DBGrid2DblClick(Sender: TObject);
var
 dSDate, dEDate: TDate;
 i :integer;
 v_date :string;
begin
    if CDSet2.IsEmpty then
        exit;

    try
        Screen.Cursor := crSqlWait;

        CListBox1.Clear;

        CDDataCDSetnm_OpenProcedure(Trim(CDSet2.FieldByName('ID').AsString));

        CDDataSet1_OpenProcedure(Trim(CDSet2.FieldByName('ID').AsString)   ,
                                 Trim(CDSet2.FieldByName('SDTE').AsString)
                               , CDSet2.FieldByName('SEQ').AsInteger
                               , Trim(CDSet2.FieldByName('CLS_CD').AsString));

        dblcbx_003.KeyValue  := CDSet1.FieldByName('CLS_CD').AsString;
        dblcbx_003r.KeyValue := CDSet1.FieldByName('RSN_CD').AsString;


 ////2013.11.27비고를 변경가능하게 하기위해 -start
       dSDate := 0;
       dEDate := 0;

       dSDate :=StrToDate2(CDSet2.FieldByName('SDTE').AsString);
       dEDate :=StrToDate2(CDSet2.FieldByName('EDTE').AsString);

       CListBox1.Clear;
       FOR i := 0 to Trunc(dEDate - dSDate) DO
       BEgin
           CListBox1.Items.Add(DateToStr(dSDate + i));


           v_date := DateToStr(dSDate + i) ;
           v_date := copy(v_date,1,4)+ copy(v_date,6,2)+ copy(v_date,9,2) ;
             BEGIN
              AQuery := TADOQuery.Create(Application);
              AQuery.Connection := GADMCOS.ADOConn;
               With AQuery Do Begin
                 Close;
                 SQL.Clear;
                 SQl.Add(' SELECT B.SDTE,B.EDTE,A.ID, A.DTE             ');
                 SQl.Add('  FROM GAWRKSDT A, GAWRKSAT B                 ');
                 SQl.Add('  WHERE  A.ID = ''' + Trim(dbed_ID.Text) + '''');
                 SQl.Add('    AND  A.DTE= :v_date                       ');
                 SQl.Add('    AND  A.ID   = B.ID                        ');
                 SQl.Add('    AND  A.SDTE = B.SDTE                      ');
                 SQl.Add(' GROUP BY B.SDTE,B.EDTE,A.ID, A.DTE           ');

                  Parameters.ParamByName('v_date').Value := v_date;

                 OPEN ;
                 IF AQuery.RecordCount > 0 THEN
                   begin
                    CListBox1.Checked[i] := True;
                   end
                 ELSE
                   begin
                    CListBox1.Checked[i] := False;
                   end ;

                AQuery.Close;
                AQuery.Free;
               End;
            END;
       ENd;

//2013.11.27비고를 변경가능하게 하기위해 -end

        NewChk := False;

       //2013.05.24 -start 기 입력한 내용은 수정할 수 없다.
//         if (s_UserId <> '2009073') then
//         if (s_UserId <> '2015114') then  //2015.07.16
         if (s_UserId <> '2015114') and (s_UserId <> '2017147') then        //2016.02.22
           begin
           bbt_save.Enabled := false;
           end
          else
           begin
           bbt_save.Enabled := true;
           end;
       //2013.05.24 -end
        bbt_delete.Enabled := True;

    finally
        Screen.Cursor := crDefault;
        dbed_ID.SelectAll;
        dbed_ID.SetFocus;
    end;

end;

procedure TGA5100S.DTP2Enter(Sender: TObject);
begin
    if CDSet1.Active = False then  Exit;

    if Length(CDSet1.FieldByName('OCC_DTE').AsString) = 8 then
       DTP2.Date := StrToDate2(CDSet1.FieldByName('OCC_DTE').Value)
    else
       GADMCOS.CDSet_Sysdate.Active := True;
    DTP2.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    GADMCOS.CDSet_Sysdate.Active := True;
end;

procedure TGA5100S.DTP3Enter(Sender: TObject);
begin
    if CDSet1.Active = False then
        Exit;

    if Length(CDSet1.FieldByName('SDTE').AsString) = 8 then
        DTP3.Date := StrToDate2(CDSet1.FieldByName('SDTE').Value)
    else
    begin
        GADMCOS.CDSet_Sysdate.Active := True;
        DTP3.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
        GADMCOS.CDSet_Sysdate.Active := True;
    end;
end;

procedure TGA5100S.DTP6Enter(Sender: TObject);
begin
    if CDSet1.Active = False then  Exit;

    if Length(CDSet1.FieldByName('EDTE').AsString) = 8 then
        DTP6.Date := StrToDate2(CDSet1.FieldByName('EDTE').Value)
    else
    begin
        GADMCOS.CDSet_Sysdate.Active := True;
        DTP6.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
        GADMCOS.CDSet_Sysdate.Active := True;
    end;
end;

procedure TGA5100S.DTP2Change(Sender: TObject);
begin
    if CDSet1.Active = False then Exit;

    with CDSet1 do
    begin
        Edit;
        FieldByName('OCC_DTE').AsString := DateToStr2(DTP2.Date);
    end;
end;

procedure TGA5100S.DTP3Change(Sender: TObject);
begin
    if CDSet1.Active = False then   Exit;

    with CDSet1 do
    begin
        Edit;
        FieldByName('SDTE').AsString := DateToStr2(DTP3.Date);
    end;
end;

procedure TGA5100S.DTP6Change(Sender: TObject);
begin
    if CDSet1.Active = False then    Exit;

    with CDSet1 do
    begin
        Edit;
        FieldByName('EDTE').AsString := DateToStr2(DTP6.Date);
    end;
end;

procedure TGA5100S.RG1Click(Sender: TObject);
begin
    CDSet2.Active := False;
end;

procedure TGA5100S.CDSet2CalcFields(DataSet: TDataSet);
begin
    DataSet.FieldByName('Ca_No').AsInteger := DataSet.RecNo;
    DataSet.FieldByName('TEL').AsString    := '';
    DataSet.FieldByName('PHONE').AsString  := '';
end;

procedure TGA5100S.BitBtn2Click(Sender: TObject);
var
    sID, sDate: string;
begin
    with CDSet1 do
        if (State in [dsEdit, dsInsert]) then
            case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
                mrYes   : bbt_saveClick(Sender);
                mrNo    : ;
                mrCancel: Exit;
            end;

    try
        Screen.Cursor := crSqlWait;

        GA0800S := TGA0800S.Create(Self);
        Screen.Cursor := crDefault;

        if GA0800S.ShowModal <> mrOK then
        begin
            GA0800S.Free;
            Exit;
        end;

        Screen.Cursor := crSqlWait;
        sID := GA0800S.CDSet1.FieldByName('ID').AsString;
        GA0800S.Free;

    finally
        Screen.Cursor := crDefault;
        dbed_ID.SelectAll;
        dbed_ID.SetFocus;
    end;
end;

procedure TGA5100S.CDSet1AfterOpen(DataSet: TDataSet);
begin
    DTP2.Enabled := True;
    DTP3.Enabled := True;
    DTP6.Enabled := True;
end;

procedure TGA5100S.CDSet1AfterClose(DataSet: TDataSet);
begin
    DTP2.Enabled := False;
    DTP3.Enabled := False;
    DTP6.Enabled := False;
end;

procedure TGA5100S.CDSet1BeforePost(DataSet: TDataSet);
var
    aa: string;
begin
    try
        Screen.Cursor := crSqlWait;

        GADMCOS.CDSet_Sysdate.Active         := True    ;
        CDSet1.FieldByName('EDIT_DTE' ).Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
        CDSet1.FieldByName('EDIT_ID'  ).Value  := s_UserId;
        CDSet1.FieldByName('ID'       ).Value       := Trim(dbed_ID.Text);
        CDSet1.FieldByName('GW_STEP'  ).Value  := '0'     ;
        CDSet1.FieldByName('PHONE'    ).Value    := ''      ;
        GADMCOS.CDSet_Sysdate.Active         := False   ;

        if CDSet1.State in [DsInsert] then begin
           CDSet1.FieldByName('ACPTNO').AsString := Return_Value_ACPTNO(Copy(CDSet1.FieldByName('SDTE').AsString, 1, 4));
           CDSet1.FieldByName('SEQ').AsInteger := Return_Value_SEQ(CDSet1.FieldByName('SDTE').AsString, CDSet1.FieldByName('ID').AsString);

           iResult := FAllTableFieldInsertQuery_I(CDSet1, 'GAWRKSAT');
        end else
        if (CDSet1.State in [DsEdit]) then begin
          iResult := FAllTableFieldUpdateQuery_I(CDSet1, 'GAWRKSAT');
        end;

    finally
        Screen.Cursor := crDefault;
    end;

    if iResult <> 'OK' then
    begin
        Showmessage('실패...');
        CDSet1.Cancel;
    end;
end;



procedure TGA5100S.dbed_IDKeyPress(Sender: TObject; var Key: Char);
begin
    if Key = #13 then
    begin
        bbt_findClick(Sender);
    end;
end;

procedure TGA5100S.dbeb_NMKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
var
    sString: string;
begin
   If (Key = VK_Return) Then
    Begin
        if (Length(Trim(dbeb_NM.Text)) = 0) then
        begin
            ShowMessage('성명을 입력후 Enter키를 누르십시오.!');
            dbeb_NM.SetFocus;
            exit;
        end;

        try
            Screen.Cursor := crHourGlass;

            CListBox1.Clear;
            GA1001S := TGA1001S.Create(Application);
            GA1001S.CDSetnm.Close;
            GA1001S.CDSetnm.SQL.Clear;

            sString := ' SELECT         '
                     + '    ID,	        ' //*Y*//*개인번호*/
                     + '    NM,		      ' //*성명*//
                     + '    SSN,		    ' //*주민등록번호*/
                     + '    JOBTYPE_CD,	' //*현재직종코드*/
                     + '    POSRK_CD,	  ' //*현재직급코드*/
                     + '    DEPT_CD,    '
                     + '    RET_DTE     '
                     + 'FROM GAINSAMT   '
                     + 'WHERE ID = ''' + Trim(dbeb_NM.Text) + ''' '
                     + '   OR NM = ''' + Trim(dbeb_NM.Text) + ''' '
                     + ' and   RET_DTE is  null                   ';
            GA1001S.CDSetnm.SQL.Text := sString;
            GA1001S.CDSetnm.Open;

            if GA1001S.CDSetnm.IsEmpty then
            begin
                ShowMessage('동일명이 없습니다 !');
                GA1001S.Free;
                Exit;
            end;

// 2021.06.15 송보순 과장님 -> 김은성샘 요청 , 본인만 저장 및 조회하는 기능 풀어달라....
// 2021.08.17 전체 다 풀어주자니 타부서 자료를 삭제할수 있으므로, 인사팀에서 인사관리 프로그램을 이용할 경우 총무팀에서 총무과장님 근태 입력 및 그룹웨어 결재 연동이 가능하도록 원복..
       //2013.06.21 부서에서 입력할때는 해당부서사람만 입력하게 한다.-start
       if AnsiCompareText(Trim(Application.Title), '인사관리(부서용)') = 0 then
       begin
         if s_UserDept <> GA1001S.CDSetnm.FieldByName('DEPT_CD').AsString then
            begin
             showmessage('해당부서에 근무하는 사원이 아닙니다! 부서를 확인하세요!');
             exit ;
            end;

         if s_Userid <> GA1001S.CDSetnm.FieldByName('ID').AsString then
            begin
             showmessage('본인이 아니면 입력할 수 없습니다!');
             exit ;
            end;

       end;

       //2013.06.21 부서에서 입력할때는 해당부서사람만 입력하게 한다.-end

           //동명이인이 없을경우 조회한다
            if (GA1001S.CDSetnm.RecordCount = 1) then
            begin
                CDSetnm.Edit;
                dbed_ID.Text      := GA1001S.CDSetnm.FieldByName('ID').AsString;
                dbeb_NM.Text      := GA1001S.CDSetnm.FieldByName('NM').AsString;
                GA1001S.Free;
            end
            //동명이인이 있을 경우 화면을 띄운다
            else if GA1001S.ShowModal = mrOk then
            begin
                CDSetnm.Edit;
                dbed_ID.Text      := GA1001S.CDSetnm.FieldByName('ID').AsString;
                dbeb_NM.Text      := GA1001S.CDSetnm.FieldByName('NM').AsString;
                GA1001S.Free;
            end
            else
              begin
              exit;
              end;

            CListBox1.Clear;

            DTP4Change(sender);
            DTP5Change(sender);


            CDDataCDSetnm_OpenProcedure(Trim(dbed_ID.Text));

            dbed_PREV_ID.Text := CDSetnmPREV_ID.Text;


            CDDataSet1_OpenProcedure(Trim(dbed_ID.Text),
                                     DateToStr2(DTP1.Date), 1, '');

            CDDataSet2_OpenProcedure(Trim(dbed_ID.Text),
                                     '',
                                     DateToStr2(DTP4.Date),
                                     DateToStr2(DTP5.Date));


            bbt_find2Click(bbt_find2);
            bbt_findClick(bbt_find);

            //2014.01.29 연차일수 표기 -start
             AQuery := TADOQuery.Create(Application);
             AQuery.Connection := GADMCOS.ADOConn;

                with AQuery do
                  begin
                  Sql.Clear;
                  Sql.Add(' SELECT isnull(YRVAC_OCCR,0)   YRVAC_OCCR,                  ');
                  Sql.Add('        isnull(JANGJAE_OCCR,0)   JANGJAE_OCCR              ');         //2025.12.04
                  Sql.Add('  FROM GAPWKSTT                                            ');
                  Sql.Add(' WHERE ID     = ''' + Trim(dbed_ID.Text) + '''             ');
                    //휴가 시작일이 입력되지않았으면 입력하는 현재시점조회

                    if (dbed_SDTE.Text ='        ') or (dbed_SDTE.Text ='____-__-__') then
                     begin
                     Sql.Add('   AND YR     = ''' + copy(DateToStr2(DTP1.Date),1,4) +''' ');
                     end
                    else
                     begin
                      Sql.Add('   AND YR     = convert(char(4),getdate(),112)');
                     end;

                  Open;
                  end;

                  If AQuery.RecordCount > 0 Then
                  begin
                    if (dbed_SDTE.Text ='') or (dbed_SDTE.Text ='        ') then
                    lb_yoncha.Caption  := copy(DateToStr2(DTP1.Date),1,4)+ '년 연차발생일수: '+ FloatToStr(AQuery.FieldByName('YRVAC_OCCR').Asfloat) +' 일'
                    else
                    lb_yoncha.Caption  := copy(DateToStr2(DTP3.Date),1,4)+ '년 연차발생일수: '+ FloatToStr(AQuery.FieldByName('YRVAC_OCCR').Asfloat) +' 일';
                  end;

                   If AQuery.RecordCount > 0 Then              //2025.12.05
                   begin
                     if (dbed_SDTE.Text ='') or (dbed_SDTE.Text ='        ') then
                     lb_yoncha2.Caption  :='장기재직연차발생일수: '+ FloatToStr(AQuery.FieldByName('JANGJAE_OCCR').Asfloat) +' 일'
                     else
                     lb_yoncha2.Caption  :='장기재직연차발생일수: '+ FloatToStr(AQuery.FieldByName('JANGJAE_OCCR').Asfloat) +' 일';
                   end;

               AQuery.Close;
               AQuery.Free;
            //2014.01.29 연차일수 표기 -end





           //2013.05.24 까지 사용본 -start
            case MessageDlg('휴가 입력 작업을 진행하시겠습니까?', mtConfirmation,
                [mbYes, mbNo], 0) of
                mrYes: bbt_inputClick(bbt_input) ;
                mrNo: begin
                       MaskEdit1.SetFocus;
//                       if (s_UserId <> '2009073') then
//                       if (s_UserId <> '2015114') then       //2015.07.16
                        if (s_UserId <> '2015114') and (s_UserId <> '2017147') then        //2016.02.22
                        begin
                        bbt_save.Enabled := false;
                        end
                       else
                        begin
                        bbt_save.Enabled := true;
                        end;
                      end;
           end;
           //2013.05.24 까지 사용본 -end
        finally
            Screen.Cursor := crDefault;
        end;
    End;
end;

procedure TGA5100S.FormKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if Key = VK_F12 then
    begin
        if Memo1.Visible = False then
            Memo1.Visible := True
        else
            Memo1.Visible := False;
    end;
end;

function TGA5100S.Insert_GAWRKSDT(ID,
    SDTE,
    DTE,
    CLS_CD,
    EDIT_ID: string; SEQ: Integer): Integer;
begin
    try
        Result := 0;

        with ExecQuery do
        begin
            Sql.Clear;
            Sql.Add(' INSERT INTO GAWRKSDT (ID,SDTE,DTE, SEQ,CLS_CD,EDIT_DTE,EDIT_ID) VALUES (');
            Sql.Add(' ' + '''' + Trim(ID) + ''' ,');
            Sql.Add(' ' + '''' + Trim(SDTE) + ''' ,');
            Sql.Add(' ' + '''' + Trim(DTE) + ''' ,');
            Sql.Add(' ' +    IntToStr(SEQ) + ', '  );
            Sql.Add(' ' + '''' + Trim(CLS_CD) + ''' ,');
            Sql.Add(' CONVERT(CHAR(8),GETDATE(),112) ,');
            Sql.Add(' ' + '''' + Trim(s_UserID) + ''' )');
            Memo1.Text := Sql.Text;
            ExecSql;
        end;
    except
        on E: Exception do
        begin
            Result := -1;
        end;
    end;
end;

function TGA5100S.Delete_GAWRKSDT(Date_String, ID: string; SEQ: Integer): Integer;
begin
    try
        Result := 0;
        with ExecQuery do
        begin
            Sql.Clear;
            Sql.Add(' DELETE FROM GAWRKSDT');
            Sql.Add(' WHERE SDTE = ' + '''' + Trim(Date_String) + ''' ');
            Sql.Add('   AND ID = ' + '''' + Trim(ID) + ''' ');
            Sql.Add('   AND SEQ = ' + IntTOStr(SEQ) );
            ExecSql;
        end;
    except
        on E: Exception do
        begin
            Result := -1;
        end;
    end;
end;

function TGA5100S.Delete_GAWRKSAT(Date_String, ID: string; SEQ: Integer): Integer;
begin
    try
        Result := 0;
        with ExecQuery do
        begin
            Sql.Clear;
            Sql.Add(' DELETE FROM GAWRKSAT                            ');
            Sql.Add(' WHERE SDTE = ' + '''' + Trim(Date_String) + ''' ');
            Sql.Add('   AND ID  = ' + '''' + Trim(ID) + '''           ');
            ExecSql;
        end;
    except
        on E: Exception do
        begin
            Result := -1;
        end;
    end;
end;

function TGA5100S.Return_Value_ACPTNO(Year_String: string): string;
var
    iResult: string;
begin
    try
        iResult := '0';
        with ExecQuery do
        begin
            Sql.Clear;
            Sql.Add(' SELECT MAX(ACPTNO)  FROM GAWRKSAT                   ');
            Sql.Add(' WHERE SDTE LIKE ' + '''' + Trim(Year_String) + '%'' ');
            Open;
            if Trim(Fields[0].AsString) <> '' then
                iResult := f_SpaceFillString3(8, FloatToStr(Fields[0].AsFloat + 1))
            else
                iResult := Trim(Year_String) + f_SpaceFillString3(4, '1');
        end;
        Result := iResult;
    except
        on E: Exception do
        begin
            Result := '1';
        end;
    end;
end;

procedure TGA5100S.BitBtn1Click(Sender: TObject);
var
    sString, Htt_String: string;
    i: Integer;
begin
    if Trim(CDSet1.FieldByName('OCC_DTE').AsString) = '' then
    begin
        N2.Enabled := False;
        N1111.Enabled := False;
    end
    else
    begin
        N2.Enabled := True;
        N1111.Enabled := True;
    end;
    PopupMenu1.Popup(GA5100S.Left + BitBtn1.Left + 10, GA5100S.Top + Panel2.Top + BitBtn1.Top + 90);
end;

{ // 2021.03.12 백업...Start
procedure TGA5100S.N1Click(Sender: TObject);
begin
    ReportSend2GW(GW_CLS_REFRESH_DOC, CDSet2, 'GAWRKSAT', True, CDSet2.RecNo - 1);
end;
} // 2021.03.12 백업...End..

procedure TGA5100S.N1Click(Sender: TObject);
var
 S_SYDATE, S_ID , S_SDTE , S_CLS_CD ,S_CONN_FORMID, S_SEQ:String;
 S_RSN_CD  : String;
 S_DEPT_CD : String;
begin
{
     MessageDlg('휴가원 기안 시 관련 증빙서류를 첨부하여     ' +#13#10+
                '총무팀으로 제출하여 주시기 바랍니다.        ' +#13#10+
                '(사망 관련서류는 2주일 안에 제출)           ' +#13#10+
                '▷ 문의 : 0000                              ' +#13#10
                , mtWarning, [mbOk], 0);
}                

     S_SYDATE  := DateTostr2(DBEdit_get.Date)          ;
     S_ID      := CDSet2.FieldByName('ID').AsString    ;
     S_SDTE    := CDSet2.FieldByName('SDTE').AsString  ;
     S_CLS_CD  := CDSet2.FieldByName('CLS_CD').AsString;
     S_DEPT_CD := CDSet2.FieldByName('DEPT_CD').AsString;
     S_SEQ     := '';

     if (S_CLS_CD = '01') OR //병가     (1. FORMID : 2021000001	병가확인서)
        (S_CLS_CD = '23') OR //출장     (2. FORMID : 2021000002	출장신청서)
        (S_CLS_CD = '07') OR //조퇴     (3. FORMID : 2021000003	조퇴신청서)
        (S_CLS_CD = '04') OR //년차     (4. FORMID : 2021000004	휴가신청서)
        (S_CLS_CD = '21') OR //특별휴가 (4. FORMID : 2021000004	휴가신청서)
        (S_CLS_CD = '22') OR //반차     (4. FORMID : 2021000004	휴가신청서)
        (S_CLS_CD = '09') OR //생휴     (4. FORMID : 2021000004	휴가신청서)
        (S_CLS_CD = '25') OR //기타휴가 (4. FORMID : 2021000004	휴가신청서)
        (S_CLS_CD = '21') OR //특별휴가 (4. FORMID : 2021000004	휴가신청서)
        (S_CLS_CD = '24') OR //태아검진 (4. FORMID : 2021000004	휴가신청서)
        (S_CLS_CD = '02') OR //청가     (4. FORMID : 2021000004	휴가신청서)
        (S_CLS_CD = '11') OR //교육     (4. FORMID : 2021000004	휴가신청서)
        (S_CLS_CD = '20')    //포상휴가 (4. FORMID : 2021000004	휴가신청서)
     then
     begin
//        S_CONN_FORMID := 'VAC' ;
//        ReportSendGW_NEW(S_SYDATE, S_ID, S_SDTE, S_CLS_CD, S_CONN_FORMID, S_DEPT_CD);

        // 1. 휴가신청서(년차, 특별휴가, 반차, 생휴, 기타휴가, 특별휴가, 태아검진, 청가, 교육)
        IF (S_CLS_CD = '04') OR (S_CLS_CD = '21') OR (S_CLS_CD = '22') OR (S_CLS_CD = '09') OR (S_CLS_CD = '25') OR (S_CLS_CD = '21') OR (S_CLS_CD = '24') OR (S_CLS_CD = '02') OR (S_CLS_CD = '11') OR (S_CLS_CD = '20') THEN
        BEGIN
            S_CONN_FORMID := 'VAC0' ;
            ReportSendGW_NEW(S_SYDATE, S_ID, S_SDTE, S_CLS_CD, S_CONN_FORMID, S_DEPT_CD, S_SEQ);
        END
        // 2. 병가신청서
        ELSE IF (S_CLS_CD = '01') THEN
        BEGIN
            S_CONN_FORMID := 'VAC1' ;
            ReportSendGW_NEW(S_SYDATE, S_ID, S_SDTE, S_CLS_CD, S_CONN_FORMID, S_DEPT_CD, S_SEQ);
        END
        // 3. 출장신청서
        ELSE IF (S_CLS_CD = '23') THEN
        BEGIN
            S_CONN_FORMID := 'VAC2' ;
            ReportSendGW_NEW(S_SYDATE, S_ID, S_SDTE, S_CLS_CD, S_CONN_FORMID, S_DEPT_CD, S_SEQ);
        END
        // 4. 조퇴신청서
        ELSE IF (S_CLS_CD = '07') THEN
        BEGIN
            S_CONN_FORMID := 'VAC3' ;
            ReportSendGW_NEW(S_SYDATE, S_ID, S_SDTE, S_CLS_CD, S_CONN_FORMID, S_DEPT_CD, S_SEQ);
        END
        // 5. 기타(휴가신청서)
        ELSE
        BEGIN
            S_CONN_FORMID := 'VAC0' ;
            ReportSendGW_NEW(S_SYDATE, S_ID, S_SDTE, S_CLS_CD, S_CONN_FORMID, S_DEPT_CD, S_SEQ);
        END;

{
          //2020.01.08 청가(02:CLS_CD) 중 가족돌봄휴가(RSN_CD:0246) 그룹웨어 서식연동을 위해 추가 -s
          IF (S_CLS_CD = '02') AND (S_RSN_CD = '0246') THEN
          BEGIN
               S_CONN_FORMID := 'VAC7' ;  //2020.02.03
               //S_CONN_FORMID := 'VAC' ;
               ReportSendGW_NEW(S_SYDATE,S_ID,S_SDTE,S_CLS_CD,S_CONN_FORMID);
          END
          ELSE
          BEGIN
               S_CONN_FORMID := 'VAC' ;
               ReportSendGW_NEW(S_SYDATE,S_ID,S_SDTE,S_CLS_CD,S_CONN_FORMID);
          END;
          //2020.01.08 청가(02:CLS_CD) 중 가족돌봄휴가(RSN_CD:0246) 그룹웨어 서식연동을 위해 추가 -e
}
     end;
end;

procedure TGA5100S.N2Click(Sender: TObject);
begin
    ReportSend2GW(GW_CLS_REFRESH_DOC2, CDSet2, 'GAWRKSAT', True, CDSet2.RecNo);
end;

procedure TGA5100S.N1111Click(Sender: TObject);
begin
//    ReportSend2GW(GW_CLS_REFRESH_DOC, CDSet2, 'GAWRKSAT', TRUE, CDSet2.RecNo);
//    ReportSend2GW(GW_CLS_REFRESH_DOC2, CDSet2, 'GAWRKSAT', TRUE, CDSet2.RecNo);
end;

procedure TGA5100S.BitBtn4Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      if GA9700S = nil then
      begin
         GA9700S := TGA9700S.create(Application);
         GA9700S.show
      end
      else
      begin
         GA9700S.WindowState := wsNormal;
         GA9700S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5100S.MaskEdit1Exit(Sender: TObject);
var
v_sdate ,v_edate :string ;
begin
   v_sdate   := Copy(MaskEdit1.Text, 1, 4) + '-' + Copy(MaskEdit1.Text, 6, 2) + '-' + Copy(MaskEdit1.Text, 9, 2) ;
   DTP4.Date :=StrToDate(v_sdate) ;
   MaskEdit2.SetFocus;
end;

procedure TGA5100S.MaskEdit2Exit(Sender: TObject);
var v_sdate ,v_edate :string ;
begin
   v_sdate   := Copy(MaskEdit2.Text, 1, 4) + '-' + Copy(MaskEdit2.Text, 6, 2) + '-' + Copy(MaskEdit2.Text, 9, 2) ;
   DTP5.Date :=StrToDate(v_sdate) ;
end;


procedure TGA5100S.MaskEdit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = 13 then MaskEdit1Exit(Sender);
end;

procedure TGA5100S.MaskEdit3Exit(Sender: TObject);
var
v_sdate ,v_edate :string ;
begin
   v_sdate   := Copy(MaskEdit3.Text, 1, 4) + '-' + Copy(MaskEdit3.Text, 6, 2) + '-' + Copy(MaskEdit3.Text, 9, 2) ;
   DTP1.Date :=StrToDate(v_sdate) ;

end;

procedure TGA5100S.MaskEdit3KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if Key = 13 then MaskEdit3Exit(Sender);
end;

procedure TGA5100S.DTP1Change(Sender: TObject);
begin
    MaskEdit3.Text :=DateToStr(DTP1.Date) ;
end;


procedure TGA5100S.dblcbx_003Exit(Sender: TObject);
var
    sKeyValue: string;
begin
    if CDSet1.Active = False then       Exit;

    GADMCOS.CDSet003r.Active := False;

   //근태구분콤보에서 직종코드를 얻어온다.
    if (Trim(dblcbx_003.Text) = '') then
        sKeyValue := ''
    else
        sKeyValue := dblcbx_003.KeyValue;
//2015.06.09
//showmessage(dblcbx_003.KeyValue+' , '+dblcbx_003r.KeyValue);
   //근태구분에 대한 근태사유만 선택한다.
    GADMCOS.CDSet003r.Filter   := 'CLS_CD = ''' + sKeyValue + ''''; // 직급
    GADMCOS.CDSet003r.Filtered := True;
    GADMCOS.CDSet003r.Active   := True;

   If dblcbx_003.KeyValue = '02' then
   Begin
        dbed_OCC_DTE.Enabled := True;
        DTP2.Enabled         := True;
        CDSet1.Edit;
        CDSet1.FieldByName('RSN_CD').AsString := '0302';
   End
   Else
   Begin
        CDSet1.Edit;
        CDSet1.FieldByName('OCC_DTE').AsString := '';

        dbed_OCC_DTE.Enabled := False;
        DTP2.Enabled := False;

        if dblcbx_003.KeyValue = '03' then
          begin
            CDSet1.Edit;
            CDSet1.FieldByName('RSN_CD').AsString := '0302';
          end
        else if dblcbx_003.KeyValue = '04' then
          begin
            CDSet1.Edit;
            CDSet1.FieldByName('RSN_CD').AsString := '0402';
          end
        else if dblcbx_003.KeyValue = '05' then
          begin
            CDSet1.Edit;
            CDSet1.FieldByName('RSN_CD').AsString := '0502';
          end
        else if dblcbx_003.KeyValue = '06' then
          begin
            CDSet1.Edit;
            CDSet1.FieldByName('RSN_CD').AsString := '0602';
          end
        else if dblcbx_003.KeyValue = '07' then
          begin
            CDSet1.Edit;
            CDSet1.FieldByName('RSN_CD').AsString := '0702';
          end
        else if dblcbx_003.KeyValue = '08' then
          begin
            CDSet1.Edit;
            CDSet1.FieldByName('RSN_CD').AsString := '0802';
          end
        else if dblcbx_003.KeyValue = '09' then
          begin
            CDSet1.Edit;
            CDSet1.FieldByName('RSN_CD').AsString := '0901';
          end
        else
          begin
            CDSet1.Edit;
            CDSet1.FieldByName('RSN_CD').AsString := '';
          end
   End;
end;

procedure TGA5100S.DBGrid2CellClick(Column: TColumn);
var
 dSDate, dEDate: TDate;
 i :integer;
 v_date :string;
begin
{
   if CDSet2.IsEmpty then    exit;

   Try
        Screen.Cursor := crSqlWait;
        CListBox1.Clear;

        CDDataCDSetnm_OpenProcedure(Trim(CDSet2.FieldByName('ID').AsString));

        CDDataSet1_OpenProcedure(Trim(CDSet2.FieldByName('ID').AsString)   ,
                                 Trim(CDSet2.FieldByName('SDTE').AsString) ,
                                 Trim(CDSet2.FieldByName('CLS_CD').AsString));

        dblcbx_003.KeyValue  := CDSet1.FieldByName('CLS_CD').AsString;
        dblcbx_003r.KeyValue := CDSet1.FieldByName('RSN_CD').AsString;

      ////2013.11.27비고를 변경가능하게 하기위해 -start
       dSDate := 0;
       dEDate := 0;

       dSDate :=StrToDate2(CDSet2.FieldByName('SDTE').AsString);
       dEDate :=StrToDate2(CDSet2.FieldByName('EDTE').AsString);

       CListBox1.Clear;
       FOR i := 0 to Trunc(dEDate - dSDate) DO
       BEgin
           CListBox1.Items.Add(DateToStr(dSDate + i));


           v_date := DateToStr(dSDate + i) ;
           v_date := copy(v_date,1,4)+ copy(v_date,6,2)+ copy(v_date,9,2) ;
             BEGIN
              AQuery := TADOQuery.Create(Application);
              AQuery.Connection := GADMCOS.ADOConn;
               With AQuery Do Begin
                 Close;
                 SQL.Clear;
                 SQl.Add(' SELECT B.SDTE,B.EDTE,A.ID, A.DTE             ');
                 SQl.Add('  FROM GAWRKSDT A, GAWRKSAT B                 ');
                 SQl.Add('  WHERE  A.ID = ''' + Trim(dbed_ID.Text) + '''');
                 SQl.Add('    AND  A.DTE= :v_date                       ');
                 SQl.Add('    AND  A.ID   = B.ID                        ');
                 SQl.Add('    AND  A.SDTE = B.SDTE                      ');
                 SQl.Add(' GROUP BY B.SDTE,B.EDTE,A.ID, A.DTE           ');

                  Parameters.ParamByName('v_date').Value := v_date;

                 OPEN ;
                 IF AQuery.RecordCount > 0 THEN
                   begin
                    CListBox1.Checked[i] := True;
                   end
                 ELSE
                   begin
                    CListBox1.Checked[i] := False;
                   end ;

                AQuery.Close;
                AQuery.Free;
               End;
            END;
       ENd;

//2013.11.27비고를 변경가능하게 하기위해 -end


        NewChk := False;
       //2013.05.24 -start 기 입력한 내용은 수정할 수 없다.
         if (s_UserId <> '2009073') then
           begin
           bbt_save.Enabled := false;
           end
          else
           begin
           bbt_save.Enabled := true;
           end;
       //2013.05.24 -end
        bbt_delete.Enabled := True;

   Finally
        Screen.Cursor := crDefault;
        dbed_ID.SelectAll;
        dbed_ID.SetFocus;
   End;
}
end;
procedure TGA5100S.Button1Click(Sender: TObject);
var
  connkey : String;
begin
  connkey := '';
//  connkey := '08251204';
  connkey := Edit4.Text;

//  connkey := StringReplace(Edit4.Text,#$D#$A,'',[rfReplaceAll]);

//  connkey := StringReplace(connkey, ' ', '', [rfReplaceAll, rfIgnoreCase]);
//  connkey := '2019000116:mslimdept:mslim:003';
//  tmp_str := 'VAC1:22BB:2020209:20210323'   //양식아이디:부서아이디:사용자아이디:키아이디
  Edit3.Text := StringReplace(base64encode(connkey),#$D#$A,'',[rfReplaceAll]);
  Label17.Caption := base64encode(connkey);
//  Edit3.Text := Label17.Caption;

end;

procedure TGA5100S.Button2Click(Sender: TObject);
begin
//     fn_cHash('2019000116:mslimdept:mslim:003');
//     Edit3.Text  := hash_s_password;
end;

function TGA5100S.Return_Value_SEQ(Date_String, ID: string): Integer;
var
  AQuery: TADOQuery;
begin
  try
    Screen.Cursor := crSqlWait;
    Result := 0;



    AQuery := TADOQuery.Create(Application);
    AQuery.Connection := GADMCOS.ADOConn;
    With AQuery Do Begin
      Close;
      SQL.Clear;
      SQl.Add('SELECT  IsNull(max(SEQ), 0) + 1     ');
      SQl.Add('from GAWRKSAT                       ');
      SQl.Add('where ID  = '''+Trim(dbed_ID.Text)     +'''                                           ');
      SQl.Add('and   SDTE = '''+DateToStr2(DTP4.Date) +'''                                           ');

      Open;
      first;

      if AQuery.RecordCount > 0 then
      begin
        Result := AQuery.Fields[0].AsInteger;
      end else
      begin
        pl_CLS_CD21.caption := ''  ;
        pl_CLS_CD04.caption := ''  ;
        pl_CLS_CD22.caption := ''  ;
        pl_CLS_CD99.caption := ''  ;          //2025.12.05
      end ;

    End;
    AQuery.Close;
    AQuery.Free;
  finally
    Screen.Cursor := crDefault;
  end;
end;

end.

