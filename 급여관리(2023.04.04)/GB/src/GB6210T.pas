unit GB6210T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Spin, ComCtrls, Mask, StdCtrls, Buttons, ExtCtrls, DBCtrls, DBGridEH,Variants,
  Grids, DBGrids, Db, DBClient, DBSumLst, ADODB;

type
  TGB6210S = class(TForm)
    Panel5: TPanel;
    Label6: TLabel;
    dtp_DT: TDateTimePicker;
    pg1: TPageControl;
    tabs_1: TTabSheet;
    tabs_2: TTabSheet;
    tabs_3: TTabSheet;
    GroupBox1: TGroupBox;
    bbt_Process: TBitBtn;
    bbt_Exit: TBitBtn;
    Panel1: TPanel;
    Label2: TLabel;
    ed_ID: TEdit;
    bbt_Id_Insert: TBitBtn;
    bbt_Id_Delete: TBitBtn;
    bbt_AllDel: TBitBtn;
    DBGrid1: TDBGrid;
    DBGEH_Jik: TDBGridEH;
    DBGEH_Day: TDBGridEH;
    Label3: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    DBGEH_Detail: TDBGridEH;
    rg_Ret_GB: TRadioGroup;
    DS_ID: TDataSource;
    DS1: TDataSource;
    DS_List1: TDataSource;
    DS_List3: TDataSource;
    DS_List2: TDataSource;
    bbt_Result: TBitBtn;
    DBSL_1: TDBSumList;
    DBSL_2: TDBSumList;
    lb_Cnt_1_1: TLabel;
    lb_Cnt_1_2: TLabel;
    lb_Cnt_1_3: TLabel;
    Label1: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    lb_Cnt_2_1: TLabel;
    lb_Cnt_2_2: TLabel;
    lb_Cnt_2_3: TLabel;
    StatusBar1: TStatusBar;
    CDSet_CHK: TADOQuery;
    CDSet_CHKCNT: TIntegerField;
    CDSet_List1: TADOQuery;
    CDSet_List1Lu_JikJong: TStringField;
    CDSet_List1JOBTYPE_CD: TStringField;
    CDSet_List1TOT_CNT: TIntegerField;
    CDSet_List1M_CNT: TIntegerField;
    CDSet_List1F_CNT: TIntegerField;
    CDSet_List2: TADOQuery;
    CDSet_List2ADJMT_DT: TStringField;
    CDSet_List2TOT_CNT: TIntegerField;
    CDSet_List2M_CNT: TIntegerField;
    CDSet_List2F_CNT: TIntegerField;
    CDSet_List3: TADOQuery;
    CDSet_List3Lu_JikJong: TStringField;
    CDSet_List3ID: TStringField;
    CDSet_List3RET_DT: TStringField;
    CDSet_List3ADJMT_DT: TStringField;
    CDSet_List3MID_RET_DT: TStringField;
    CDSet_List3JOBTYPE_CD: TStringField;
    CDSet_List3NM: TStringField;
    CDSet_List3SSN: TStringField;
    CDSet_List3JOBTYPE1_CD: TStringField;
    CDSet_List3POSRK_CD: TStringField;
    CDSet_List3COST_UNT_CD: TStringField;
    CDSet_List3CU_DUTY_CD: TStringField;
    CDSet_List3PYSTEP: TStringField;
    CDSet_List3IN_HOSPI_DT: TStringField;
    CDSet_List3TELEPHONE: TStringField;
    CDSet_List3RET_RSN: TStringField;
    CDSet_List3T_WK_DAYS: TIntegerField;
    CDSet_List3REAL_RET_MN: TFloatField;
    CDSet_RET: TADOQuery;
    CDSet_RETID: TStringField;
    CDSet_RETRET_DT: TStringField;
    CDSet_RETADJMT_DT: TStringField;
    CDSet_RETMID_RET_DT: TStringField;
    CDSet_RETJOBTYPE_CD: TStringField;
    CDSet_RETNM: TStringField;
    CDSet_RETSSN: TStringField;
    CDSet_RETJOBTYPE1_CD: TStringField;
    CDSet_RETPOSRK_CD: TStringField;
    CDSet_RETCOST_UNT_CD: TStringField;
    CDSet_RETCU_DUTY_CD: TStringField;
    CDSet_RETPYSTEP: TStringField;
    CDSet_RETIN_HOSPI_DT: TStringField;
    CDSet_RETTELEPHONE: TStringField;
    CDSet_RETRET_RSN: TStringField;
    CDSet_RETT_WK_DAYS: TIntegerField;
    CDSet_RETREAL_RET_MN: TFloatField;
    CDSet_ID: TADOQuery;
    CDSet_IDLu_JikJong: TStringField;
    CDSet_IDLu_JikGub: TStringField;
    CDSet_IDLu_CostUntNm: TStringField;
    Memo1: TMemo;
    CDSet_IDID: TStringField;
    CDSet_IDRET_DT: TStringField;
    CDSet_IDADJMT_DT: TStringField;
    CDSet_IDMID_RET_DT: TStringField;
    CDSet_IDJOBTYPE_CD: TStringField;
    CDSet_IDNM: TStringField;
    CDSet_IDSSN: TStringField;
    CDSet_IDJOBTYPE1_CD: TStringField;
    CDSet_IDPOSRK_CD: TStringField;
    CDSet_IDCOST_UNT_CD: TStringField;
    CDSet_IDCU_DUTY_CD: TStringField;
    CDSet_IDPYSTEP: TStringField;
    CDSet_IDIN_HOSPI_DT: TStringField;
    CDSet_IDTELEPHONE: TStringField;
    CDSet_IDRET_RSN: TStringField;
    CDSet_IDT_WK_DAYS: TIntegerField;
    CDSet_IDREAL_RET_MN: TFloatField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_ProcessClick(Sender: TObject);
    procedure bbt_Id_InsertClick(Sender: TObject);
    procedure ed_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_Id_DeleteClick(Sender: TObject);
    procedure bbt_AllDelClick(Sender: TObject);
    procedure bbt_ResultClick(Sender: TObject);
    procedure DBSL_1SumListChanged(Sender: TObject);
    procedure DBSL_2SumListChanged(Sender: TObject);
    procedure DBGEH_DayDblClick(Sender: TObject);
    procedure DBGEH_JikDblClick(Sender: TObject);
    procedure DBGEH_DetailDblClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    ROW_CNT: String;
    ITEM_LIST: TStringList;
    oerrorid: Variant;
    procedure prCDSetActiveFalse(sWhat:String);
    Function ActivePage1_Select_Function : integer;
    Function ActivePage2_Select_Function : integer;
    Function ActivePage3_Select_Function(m_ADJMT_DT_IN,m_JOBTYPE_CD_IN :Variant) : integer;
  public
    { Public declarations }
  end;

var
  GB6210S: TGB6210S;

implementation

uses GBDMT, mUtils, GB6990T, GASPLHT, P6210_F, P6210_F02;

{$R *.DFM}

procedure TGB6210S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  dtp_DT.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
  GBDMS.CDSet_Sysdate.Active := False;
  if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
  if GBDMS.CDSet005.Active = False then GBDMS.CDSet005.Active := True;
end;

procedure TGB6210S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB6210S := nil;
  Action := caFree;
end;

procedure TGB6210S.bbt_ExitClick(Sender: TObject);
begin
     Close;
end;

procedure TGB6210S.bbt_ProcessClick(Sender: TObject);
var
  rc: integer;
  oerrmsg, iadjmt_dt, iid_wk: String;
  cnt: Integer;
begin
     {퇴직금 계산 처리 대상자 존재여부 검사}
//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                             |
//#|      Description     : 퇴직내역테이블을 조회                               |
//#|                        퇴직금 계산할 인원 검사                             |
//#|      Relational Table: GBRETIRT, GBRETMIT                                  |
//#+----------------------------------------------------------------------------+
     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '퇴직 계산 중 입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          
          ITEM_LIST := TStringList.Create;
          ITEM_LIST.Clear;

          with CDSet_CHK do
          begin
               Sql.Clear;
               Sql.Add('  SELECT  CNT  FROM     ');
               Sql.Add('    	(/*정규 퇴직자 */    ');
               Sql.Add('    	 SELECT  1 GB, COUNT(ID)	CNT FROM  GBRETIRT ');
               Sql.Add('  	 WHERE ADJMT_DT LIKE ' + '''' + DateToStr2(dtp_DT.DateTime) + '%''  ');
               //Sql.Add('  	   AND ID    = ISNULL(:ID_IN, ID)           ');
               Sql.Add('  	 UNION                                      ');
               Sql.Add('    	/*중간 퇴직자 */                            ');
               Sql.Add('    	 SELECT 2	GB, COUNT(ID)	CNT FROM  GBRETMIT ');
               Sql.Add('  	 WHERE ADJMT_DT LIKE  ' + '''' + DateToStr2(dtp_DT.DateTime) + '%'') A');
               //Sql.Add('  	   AND ID    = ISNULL(:ID_IN, ID) )         ');
               Sql.Add('   WHERE GB = ' + IntToStr(rg_Ret_GB.ItemIndex + 1) );
               memo1.Text := '';
               memo1.Text := Sql.Text;
               Open;
          end;
          if CDSet_CHKCNT.Value = 0 Then
          begin
               MessageDlg('퇴직금 계산 처리 대상자가 없습니다.',mtInformation,[mbOK],0);
               exit;
          end;

          if MessageDlg( '작업일자 : ' + InsertBar(DateToStr2(dtp_DT.DateTime)) + #13 +
                         '처리구분 : ' + rg_Ret_GB.Items[rg_Ret_GB.ItemIndex] + #13 + #13 +
                         '퇴직금 계산 처리를 하시겠습니까?',mtConfirmation,[mbYes, mbNo],0) = mrNo Then  Exit;

          cnt := 0;
          {개인별 처리를 위하여 처리할 ID}
          if CDSet_ID.Active = True then
          begin
               CDSet_ID.First;
               while not CDSet_ID.EOF do
               begin
                    ITEM_LIST.Add(CDSet_IDID.Value);
                    Inc(cnt);
                    CDSet_ID.Next;
               end;
          end;

          ROW_CNT     := IntToStr(Cnt);                 { 개인처리 인원수 }
          iadjmt_dt   := DateToStr2(dtp_DT.DateTime);   { 작업일자 }
          iid_wk      := s_UserId;                      { 작업자(사용자) }

          if rg_Ret_GB.ItemIndex = 0 Then {정규퇴직일 경우}
          begin

             {작업 중 패널을 보여주고 animate 실행하는 프로시져 실행 - mUtils.pas 참조}
             P6210_CALC01_PROCEDURE( iadjmt_dt     ,     // 작업 일자
                                     StrToInt(ROW_CNT),
                                     iid_wk,
                                     ITEM_LIST,
                                     Memo1 );         // 처리할 개인번호 배열
             showmessage('퇴직금 계산 처리가 완료되었습니다!');
        end
        else
        {중간퇴직일 경우}
        begin
            P6210_CALC02_PROCEDURE (  iadjmt_dt  ,     // 작업 일자
                                      StrToInt(ROW_CNT)    ,
                                      iid_wk     ,    // 처리할 개인번호 갯수
                                      ITEM_LIST,
                                      Memo1 );         // 처리할 개인번호 배열
            showmessage('퇴직금 계산 처리가 완료되었습니다!');
        end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
          ITEM_LIST.Free;
     End;
end;

procedure TGB6210S.bbt_Id_InsertClick(Sender: TObject);
var
  i : Byte;
begin
  Try
    if Length(ed_ID.Text) <> 5 then
    begin
      ShowMessage('개인번호를 제대로 입력하여 주십시요!');
      exit;
    end;

    {퇴직내역 Table에서 해당 개인의 정보 가져오기}
//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                               |
//#|      Description     : 퇴직내역테이블을 조회한다.                          |
//#|      Relational Table: GBRETIRT, GBRETMIT                                  |
//#+----------------------------------------------------------------------------+
    with CDSet_RET do
    begin
          Sql.Clear;
          Sql.Add('  SELECT   /*개인번호*/		ID,           ');
          Sql.Add('  	     /*퇴직일자*/		RET_DT,       ');
          Sql.Add('  	     /*작업일자*/		ADJMT_DT,     ');
          Sql.Add('  	     /*중간퇴직일자*/	MID_RET_DT,   ');
          Sql.Add('  	   	/*직종코드*/		JOBTYPE_CD,   ');
          Sql.Add('  	   	/*성명*/		NM,                ');
          Sql.Add('  	   	/*주민등록번호*/	SSN,          ');
          Sql.Add('  	   	/*직종구분*/		JOBTYPE1_CD,  ');
          Sql.Add('  	   	/*직급코드*/		POSRK_CD,     ');
          Sql.Add('  	   	/*책임회계단위코드*/	COST_UNT_CD, ');
          Sql.Add('  	   	/*현재직책코드*/	CU_DUTY_CD,   ');
          Sql.Add('  	   	/*호봉*/		PYSTEP,            ');
          Sql.Add('  	   	/*입사일자*/		IN_HOSPI_DT,  ');
          Sql.Add('  	   	/*연락처전화번호*/	TELEPHONE,    ');
          Sql.Add('  	   	/*퇴직사유*/		RET_RSN,      ');
          Sql.Add('  	   	/*총근무일수*/		T_WK_DAYS,    ');
          Sql.Add('  		/*퇴직금실입금액*/                ');
          Sql.Add('  		REAL_RET_MN -                     ');
          Sql.Add('  		CREDIT_ATTMONY		REAL_RET_MN   ');
          Sql.Add('    FROM                                     ');
          Sql.Add('  	( /*퇴직내역*/                         ');
          Sql.Add('  	  SELECT ID, RET_DT, ADJMT_DT, MID_RET_DT, JOBTYPE_CD,        ');
          Sql.Add('  		NM, SSN, JOBTYPE1_CD, POSRK_CD, COST_UNT_CD, CU_DUTY_CD, ');
          Sql.Add('  		PYSTEP, IN_HOSPI_DT, TELEPHONE, RET_RSN, T_WK_DAYS,      ');
          Sql.Add('  		REAL_RET_MN, CREDIT_ATTMONY  FROM  GBRETIRT              ');
          Sql.Add('  	  WHERE ID = ISNULL(' + '''' + Trim(ed_ID.Text) + ''', ID)    ');
          Sql.Add('  	    AND ADJMT_DT LIKE ' + '''' + DateToStr2(dtp_DT.DateTime) + '%''  ');
          //Sql.Add('  	    AND JOBTYPE_CD = ISNULL(:JOBTYPE_CD_IN,JOBTYPE_CD)        ');
          Sql.Add('  	  UNION                                                       ');
          Sql.Add('  	/*중간정산내역*/                                              ');
          Sql.Add('  	  SELECT ID, MID_RET_DT, ADJMT_DT, MID_RET_DT, JOBTYPE_CD, NM, ');
          Sql.Add('  		SSN, JOBTYPE1_CD, POSRK_CD, COST_UNT_CD, CU_DUTY_CD, PYSTEP, ');
          Sql.Add('  		IN_HOSPI_DT, TELEPHONE, RET_RSN, T_WK_DAYS, REAL_RET_MN,  ');
          Sql.Add('  		CREDIT_ATTMONY  FROM  GBRETMIT                            ');
          Sql.Add('  	  WHERE ID = ISNULL(' + '''' + Trim(ed_ID.Text) + ''', ID)    ');
          Sql.Add('  	    AND ADJMT_DT LIKE ' + '''' + DateToStr2(dtp_DT.DateTime) + '%''  )  A  ');
          //Sql.Add('  	    AND JOBTYPE_CD = ISNULL(:JOBTYPE_CD_IN,JOBTYPE_CD))        ');
          memo1.text := '';
          memo1.text := Sql.text;
          Open;
    end;

    if CDSet_RET.RecordCount < 1 then
    begin
      ShowMessage('해당 작업일자에 퇴직 등록이 되어있지 않습니다!');
      Exit;
    end
    else
    begin
      if CDSet_ID.Active then  {만약 CDSet_ID가 열려있다면-즉,CDSet_ID에 data가 있다면}
      begin
        if CDSet_ID.Locate('ID',Trim(ed_ID.Text),[loCaseInsensitive]) then
        begin
          ShowMessage('이미 추가한 개인번호입니다 !');
          exit;
        end;

        {개인정보를 CDSet_ID에 추가}
        CDSet_RET.First;
        while Not CDSet_RET.Eof do
        begin
          CDSet_ID.Append;
          for i := 0 to CDSet_RET.FieldCount - 1 do
            CDSet_ID.Fields[i].Value := CDSet_RET.Fields[i].Value;
          CDSet_ID.Post;

          CDSet_RET.Next;
        end;
      end
      else  {CDSet_ID에 처음 data가 들어갈때}
      begin
        CDSet_ID.Clone(CDSet_RET);
        CDSet_ID.Active := True;
      end;
    end;
  finally
    ed_ID.SetFocus;
    ed_ID.SelectAll;
  end;

  bbt_Id_Delete.Enabled := True;
  bbt_AllDel.Enabled    := True;
end;

procedure TGB6210S.bbt_Id_DeleteClick(Sender: TObject);
begin
  {개인삭제}
  if CDSet_ID.RecordCount > 1 then {만약에 CDSet_ID에 data가 1건 이상이면}
  begin
    CDSet_ID.Delete;
  end
  else if CDSet_ID.RecordCount = 1 then {만약에 CDSet_ID에 data가 1건 이면}
  begin
    CDSet_ID.delete;
    CDSet_ID.Active       := False;
    bbt_Id_Delete.Enabled := False;
    bbt_AllDel.Enabled    := False;
  end;
end;

procedure TGB6210S.bbt_AllDelClick(Sender: TObject);
begin
  {모두삭제}
  CDSet_ID.Active := False;
  bbt_Id_Delete.Enabled := False;
  bbt_AllDel.Enabled    := False;
  ed_ID.Text := '';
end;

Function TGB6210S.ActivePage1_Select_Function : integer;
begin
     prCDSetActiveFalse('001');
//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                               |
//#|      Description     : 퇴직내역테이블을 조회한다.                          |
//#|      Relational Table: GBRETIRT, GBRETMIT                                  |
//#+----------------------------------------------------------------------------+
     with CDSet_List1 do
     begin
          memo1.Text := '';
          Sql.Clear;
          Sql.Add('  SELECT   /*직종*/		JOBTYPE_CD,  ');
          Sql.Add('  		/*인원수*/	SUM(1)	TOT_CNT,   ');
          Sql.Add('  		/*남자인원수*/	SUM(CASE SUBSTRING(SSN,7,1) WHEN ''1'' THEN 1 ELSE 0 END )	M_CNT,  ');
          Sql.Add('  		/*여자인원수*/	SUM(CASE SUBSTRING(SSN,7,1) WHEN ''2'' THEN 1 ELSE 0 END )	F_CNT   ');
          Sql.Add('    FROM                                             ');
          Sql.Add('  	( /*퇴직내역*/                                 ');
          Sql.Add('  	  SELECT ID, JOBTYPE_CD, SSN  FROM  GBRETIRT   ');
          if CDSet_List2.Active = True Then
               Sql.Add('  	   WHERE ADJMT_DT LIKE ' + '''' + CDSet_List2ADJMT_DT.Value + '%''    ')
          else
               Sql.Add('  	   WHERE ADJMT_DT LIKE ' + '''' + DateToStr2(dtp_DT.DateTime) + '%''    ');
          Sql.Add('  	  UNION                                        ');
          Sql.Add('  	  /*중간정산내역*/                             ');
          Sql.Add('  	  SELECT ID, JOBTYPE_CD, SSN  FROM  GBRETMIT   ');
          if CDSet_List2.Active = True Then
               Sql.Add('  	   WHERE ADJMT_DT LIKE ' + '''' + CDSet_List2ADJMT_DT.Value + '%''  ) A  ')
          else
               Sql.Add('  	   WHERE ADJMT_DT LIKE ' + '''' + DateToStr2(dtp_DT.DateTime) + '%''  ) A  ');
          Sql.Add('   GROUP BY JOBTYPE_CD                               ');
          memo1.Text := Sql.text;
          Open;
     end;
     if CDSet_List1.RecordCount < 1 Then
     begin
          ShowMessage('퇴직 내역이 없습니다!');
          CDSet_List1.Active := False;
          exit;
     end;
end;

Function TGB6210S.ActivePage2_Select_Function : integer;
begin
     prCDSetActiveFalse('101');
//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                               |
//#|      Description     : 퇴직내역테이블을 조회한다.                          |
//#|      Relational Table: GBRETIRT, GBRETMIT                                  |
//#+----------------------------------------------------------------------------+
     with CDSet_List2 do
     begin
          memo1.Text := '';
          Sql.Clear;
          Sql.Add('  SELECT   /*작업일자*/	ADJMT_DT,      ');
          Sql.Add('  		/*인원수*/	SUM(1)		TOT_CNT, ');
          Sql.Add('  		/*남자인원수*/	SUM(CASE SUBSTRING(SSN,7,1) WHEN ''1'' THEN 1 ELSE 0 END )	M_CNT, ');
          Sql.Add('  		/*여자인원수*/	SUM(CASE SUBSTRING(SSN,7,1) WHEN ''2'' THEN 1 ELSE 0 END )	F_CNT  ');
          Sql.Add('    FROM                                          ');
          Sql.Add('  	( /*퇴직내역*/                              ');
          Sql.Add('  	 SELECT ADJMT_DT, ID, SSN  FROM  GBRETIRT   ');
          Sql.Add('  	  WHERE ADJMT_DT LIKE ' + '''' + Copy(DateToStr2(dtp_DT.DateTime),1,4) + '%''  ');
          Sql.Add('  	 UNION                                      ');
          Sql.Add('  	 /*중간정산내역*/                           ');
          Sql.Add('  	 SELECT ADJMT_DT, ID, SSN  FROM  GBRETMIT   ');
          Sql.Add('  	  WHERE ADJMT_DT LIKE ' + '''' + Copy(DateToStr2(dtp_DT.DateTime),1,4) + '%'') A');
          Sql.Add('    GROUP BY ADJMT_DT                             ');
          memo1.Text := Sql.text;
          Open;
     end;
     if CDSet_List2.RecordCount < 1 Then
     begin
          ShowMessage('퇴직 내역이 없습니다!');
          CDSet_List2.Active := False;
          exit;
     end;
end;

Function TGB6210S.ActivePage3_Select_Function(m_ADJMT_DT_IN,m_JOBTYPE_CD_IN :Variant) : integer;
begin
//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                               |
//#|      Description     : 퇴직내역테이블을 조회한다.                          |
//#|      Relational Table: GBRETIRT, GBRETMIT                                  |
//#+----------------------------------------------------------------------------+
     with CDSet_List3 do
     begin
          memo1.Text := '';
          Sql.Clear;
          Sql.Add('  SELECT   /*개인번호*/		ID,             ');
          Sql.Add('  	     /*퇴직일자*/		RET_DT,         ');
          Sql.Add('  	     /*작업일자*/		ADJMT_DT,       ');
          Sql.Add('  		/*중간퇴직일자*/	MID_RET_DT,     ');
          Sql.Add('  		/*직종코드*/		JOBTYPE_CD,     ');
          Sql.Add('  		/*성명*/		     NM,             ');
          Sql.Add('  		/*주민등록번호*/	SSN,            ');
          Sql.Add('  		/*직종구분*/		JOBTYPE1_CD,    ');
          Sql.Add('  		/*직급코드*/		POSRK_CD,       ');
          Sql.Add('  		/*책임회계단위코드*/COST_UNT_CD,    ');
          Sql.Add('  		/*현재직책코드*/	CU_DUTY_CD,     ');
          Sql.Add('  		/*호봉*/		     PYSTEP,         ');
          Sql.Add('  		/*입사일자*/		IN_HOSPI_DT,    ');
          Sql.Add('  		/*연락처전화번호*/	TELEPHONE,      ');
          Sql.Add('  		/*퇴직사유*/		RET_RSN,        ');
          Sql.Add('  		/*총근무일수*/		T_WK_DAYS,      ');
          Sql.Add('  		/*퇴직금실입금액*/                  ');
          Sql.Add('  		REAL_RET_MN -                       ');
          Sql.Add('  		CREDIT_ATTMONY		REAL_RET_MN     ');
          Sql.Add('    FROM                                       ');
          Sql.Add('  	( /*퇴직내역*/                           ');
          Sql.Add('  	  SELECT ID, RET_DT, ADJMT_DT, MID_RET_DT, JOBTYPE_CD,   ');
          Sql.Add('  		NM, SSN, JOBTYPE1_CD, POSRK_CD, COST_UNT_CD, CU_DUTY_CD, ');
          Sql.Add('  		PYSTEP, IN_HOSPI_DT, TELEPHONE, RET_RSN, T_WK_DAYS,      ');
          Sql.Add('  		REAL_RET_MN,CREDIT_ATTMONY FROM  GBRETIRT                ');
          //Sql.Add('  	   WHERE ID = ISNULL(''NULL'', ID)                              ');
          Sql.Add('  	   WHERE 1    =   1                              ');
          Sql.Add('  	     AND ADJMT_DT LIKE ' + '''' + m_ADJMT_DT_IN + '%''                   ');
          if Trim(m_JOBTYPE_CD_IN) <> '' then
          Sql.Add('  	     AND JOBTYPE_CD = ISNULL(' + '''' + Trim(m_JOBTYPE_CD_IN) + ''',JOBTYPE_CD)       ');
          Sql.Add('  	  UNION                                                       ');
          Sql.Add('  	  /*중간정산내역*/                                            ');
          Sql.Add('  	  SELECT ID, MID_RET_DT, ADJMT_DT, MID_RET_DT, JOBTYPE_CD,    ');
          Sql.Add('  		NM, SSN, JOBTYPE1_CD, POSRK_CD, COST_UNT_CD, CU_DUTY_CD, ');
          Sql.Add('  		PYSTEP, IN_HOSPI_DT, TELEPHONE, RET_RSN, T_WK_DAYS,      ');
          Sql.Add('  		REAL_RET_MN, CREDIT_ATTMONY FROM  GBRETMIT               ');
          //Sql.Add('  	   WHERE ID = ISNULL(''NULL'', ID)                              ');
          Sql.Add('  	   WHERE 1    =   1                              ');
          Sql.Add('  	     AND ADJMT_DT LIKE ' + '''' + m_ADJMT_DT_IN + '%''                   ');
          if Trim(m_JOBTYPE_CD_IN) <> '' then
          begin
               Sql.Add('  	     AND ADJMT_DT LIKE ' + '''' + m_ADJMT_DT_IN + '%''                   ');
               Sql.Add('  	     AND JOBTYPE_CD = ISNULL(' + '''' + Trim(m_JOBTYPE_CD_IN) + ''',JOBTYPE_CD)) A    ');
          end
          else
          begin
               Sql.Add('  	     AND ADJMT_DT LIKE ' + '''' + m_ADJMT_DT_IN + '%''  )  A             ');
          end;
          memo1.Text := Sql.text;
          Open;
     end;
     if CDSet_List3.RecordCount < 1 Then
     begin
          ShowMessage('퇴직 내역이 없습니다!');
          CDSet_List3.Active := False;
          exit;
     end;
end;

procedure TGB6210S.bbt_ResultClick(Sender: TObject);
begin
     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          if pg1.ActivePage.TabIndex = 0 Then
            {직종별 내역}
               ActivePage1_Select_Function
          else if pg1.ActivePage.TabIndex = 1 Then
            {일자별 내역}
               ActivePage2_Select_Function
          else if pg1.ActivePage.TabIndex = 2 Then
            {세부 내역}
               ActivePage3_Select_Function(DateToStr2(dtp_DT.DateTime),'');
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;

procedure TGB6210S.ed_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return Then
    bbt_Id_InsertClick(Sender);
end;

procedure TGB6210S.DBSL_1SumListChanged(Sender: TObject);
begin
  {직종별 내역 인원수}
  lb_Cnt_1_1.Caption := FormatFloat('#,###',DBSL_1.SumCollection.Items[0].SumValue);
  lb_Cnt_1_2.Caption := FormatFloat('#,###',DBSL_1.SumCollection.Items[1].SumValue);
  lb_Cnt_1_3.Caption := FormatFloat('#,###',DBSL_1.SumCollection.Items[2].SumValue);
end;

procedure TGB6210S.DBSL_2SumListChanged(Sender: TObject);
begin
  {일자별 내역 인원수}
  lb_Cnt_2_1.Caption := FormatFloat('#,###',DBSL_2.SumCollection.Items[0].SumValue);
  lb_Cnt_2_2.Caption := FormatFloat('#,###',DBSL_2.SumCollection.Items[1].SumValue);
  lb_Cnt_2_3.Caption := FormatFloat('#,###',DBSL_2.SumCollection.Items[2].SumValue);
end;

procedure TGB6210S.DBGEH_JikDblClick(Sender: TObject);
var
  sDate : String;
begin
  {*** 직종 더블클릭하면 '세부 내역' Tab으로 이동 ***}
     if CDSet_List1.Active = True Then
     begin
          Try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;

               if CDSet_List2.Active = True Then
               {일자별이 조회 되어 있다면 선택되어 있는 작업 일자를...}
                    sDate := CDSet_List2ADJMT_DT.Value
               else
                    {그렇지 않으면 dtp_DT의 날짜...}
                    sDate := DateToStr2(dtp_DT.DateTime);
               ActivePage3_Select_Function(sDate,CDSet_List1JOBTYPE_CD.Value);
               {세부 내역으로 이동}
               pg1.SelectNextPage(False);
          finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;
end;

procedure TGB6210S.DBGEH_DayDblClick(Sender: TObject);
begin
  {*** 작업일자 더블클릭하면 '세부 내역' Tab으로 이동 ***}

  if CDSet_List2.Active = True Then
  begin
    {작업일자를 현재 선택된 일자로 변환}
    dtp_DT.DateTime := StrToDate2(CDSet_List2ADJMT_DT.Value);

    ActivePage3_Select_Function(CDSet_List2ADJMT_DT.Value,'');
    {세부 내역으로 이동}
    pg1.SelectNextPage(True);
  end;
end;

procedure TGB6210S.DBGEH_DetailDblClick(Sender: TObject);
var
  i : Byte;
begin
  {*** 개인을 더블클릭하면 '퇴직금 자료 조회' Form 호출 ***}

  if GB6990S = nil Then
  begin
    GB6990S := TGB6990S.Create(Application);
    GB6990S.Show;
  end
  else
  begin
    GB6990S.WindowState := wsNormal;
    GB6990S.Show;
  end;

  if CDSet_List3MID_RET_DT.Value = CDSet_List3RET_DT.Value Then
    i := 1  // 중간정산
  else
    i := 0; // 정규퇴직

  GB6990S.ed_ID.Text := CDSet_list3ID.Value;
  GB6990S.rg_GB.ItemIndex := i;
  GB6990S.ADJMT_DT := CDSet_List3ADJMT_DT.Value;
  GB6990S.bbt_QueryClick(Sender);
end;

procedure TGB6210S.prCDSetActiveFalse(sWhat:String);
begin
  {직종별 내역}
  if Copy(sWhat,1,1) = '1' Then
    CDSet_List1.Active := False;

  {일자별 내역}
  if Copy(sWhat,2,1) = '1' Then
    CDSet_List2.Active := False;

  {세부 내역}
  if Copy(sWhat,3,1) = '1' Then
    CDSet_List3.Active := False;
end;

procedure TGB6210S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
     if GBDMS.Lockup_Query.Active = True then GBDMS.Lockup_Query.Active := False;
     if GBDMS.CDSet005.Active = True then GBDMS.CDSet005.Active := False;
end;

procedure TGB6210S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

end.
