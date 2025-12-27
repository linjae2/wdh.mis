unit GB3400T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, ComCtrls, StdCtrls, ExtCtrls, Buttons, Spin, DBCtrls,
  Db, Mask, ADODB, BaseGrid, AdvGrid, ExtDlgs;

type
  TGB3400S = class(TForm)
    bbt_Exit: TBitBtn;
    Panel1: TPanel;
    bbt_Cancel: TBitBtn;
    bbt_Preview: TBitBtn;
    bbt_Print: TBitBtn;
    Panel2: TPanel;
    StatusBar1: TStatusBar;
    Label4: TLabel;
    rg_Print_File: TRadioGroup;
    gbx_3401B: TGroupBox;
    Label2: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    cbx_Jobtype_Cd: TCheckBox;
    cbx_Nm: TCheckBox;
    cbx_Careins_No: TCheckBox;
    pn_Seq1: TPanel;
    pn_Seq2: TPanel;
    pn_Seq3: TPanel;
    cbx_Ssn: TCheckBox;
    cbx_New_Pystep: TCheckBox;
    pn_Seq4: TPanel;
    rg_Print_Sel: TRadioGroup;
    GroupBox1: TGroupBox;
    Label42: TLabel;
    Label45: TLabel;
    dblcbx_Pycd: TDBLookupComboBox;
    dblcbx_Hospi_Cls: TDBLookupComboBox;
    rg_Jobtype1: TRadioGroup;
    mskYM: TMaskEdit;
    spbt_YM: TSpinButton;
    cbxList: TComboBox;
    CDSet_List: TADOQuery;
    Memo1: TMemo;
    stgd_Data: TAdvStringGrid;
    BitBtn1: TBitBtn;
    Svdlg_File: TSaveDialog;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_PrintClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbx_Jobtype_CdClick(Sender: TObject);
    procedure bbt_CancelClick(Sender: TObject);
    procedure cbxListChange(Sender: TObject);
    procedure cbxListEnter(Sender: TObject);
    procedure cbxListKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure mskYMEnter(Sender: TObject);
    procedure mskYMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure dblcbx_Hospi_ClsClick(Sender: TObject);
    procedure dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure dblcbx_PycdClick(Sender: TObject);
    procedure dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure rg_Jobtype1Click(Sender: TObject);
    procedure spbt_YMDownClick(Sender: TObject);
    procedure spbt_YMUpClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    procedure Grid_Setting_Procedure;
    procedure Draw_Grid_DataSet_Procedure;
  public
    { Public declarations }
  end;

var
  GB3400S: TGB3400S;

implementation

uses GB3401B, GB3402B, GBDMT, mUtils, mPayList, GASPLHT;

{$R *.DFM}

procedure TGB3400S.FormShow(Sender: TObject);
begin
  with GBDMS do
  begin
    CDSet_Sysdate.Active := True;
    mskYM.Text := CDSet_Sysdate.FieldByName('SYS_Y').Value +
                  CDSet_Sysdate.FieldByName('SYS_M').Value;
    CDSet_Sysdate.Active := False;
  end;
  if GBDMS.CDSet_Py_Kind.Active = False then GBDMS.CDSet_Py_Kind.Active := True;
  if GBDMS.CDSet101.Active = False then GBDMS.CDSet101.Active := True;
end;

procedure TGB3400S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB3400S := nil;
  Action := caFree;
end;

procedure TGB3400S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB3400S.Close;
end;

procedure TGB3400S.bbt_PrintClick(Sender: TObject);
var
  s_job_kind : String; {선택한 직종을 위한 변수}
  sDate      : String; {기준일자}
begin
  {조회 일자 받아오기}
     sDate := fnDateChk(2,mskYM,cbxList,CDSet_List);
     if sDate = '' Then     exit;

     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          {직종판단함수 Call - mUtils}
          s_job_kind := JobType1Check(rg_Jobtype1.ItemIndex);

          if rg_Print_Sel.ItemIndex = 0 then {'의료보험료공제 명세서'가 선택되었다면}
          begin
               Grid_Setting_Procedure;
               GB3401R := TGB3401R.Create(Application);
               GB3401R.QuickRep1.PreviewInitialState :=  wsMaximized;
               //#+----------------------------------------------------------------------------+
               //#|	RPC Name	: gba_sel_GBMOSALT3401				      |
               //#|	Description	: 월별급여테이블을 조회한다.-GB3401B에서 필요함.      |
               //#|	Relational Table: GBMOSALT					      |
               //#|	Author		: 모름/수정자 김대현				      |
               //#+----------------------------------------------------------------------------+
               with GB3401R do
               begin
                    with CDSet1 do
                    begin
                         Sql.Clear;
                         Sql.Add('  SELECT    /*직종코드*/		A.JOBTYPE_CD		JOBTYPE_CD,   ');
                         Sql.Add('  		/*개인번호*/		A.ID			     ID,           ');
                         Sql.Add('  		/*성명*/		     A.NM			     NM,           ');
                         Sql.Add('  		/*주민등록번호*/	A.SSN			SSN,          ');
                         Sql.Add('  		/*호봉*/		     A.NEW_PYSTEP		NEW_PYSTEP,   ');
                         Sql.Add('  		/*의료보험증번호*/	A.CAREINS_NO		CAREINS_NO,   ');
                         Sql.Add('  	     /*적용보수월액*/	B.JUK_MONY		JUK_MONY,     ');
                         Sql.Add('       	/*현표준보수월액*/	D.STD_MONY		CUR_STD_MONY, ');
                         Sql.Add('            /*현등급*/		D.CARE_GRCD		CUR_CARE_GRCD,');
                         Sql.Add('       	/*현보험료*/		B.CUR_CARE_MN		CUR_CARE_MN,  ');
                         Sql.Add('       	/*전등급*/		C.CARE_GRCD		BEF_CARE_GRCD,');
                         Sql.Add('       	/*전보험료*/		B.BEF_CARE_MN		BEF_CARE_MN   ');
                         Sql.Add('    FROM  (  /*개인정보 가져오기*/                               ');
                         Sql.Add('  	     SELECT ID, NM, SSN, JOBTYPE_CD, NEW_PYSTEP, CAREINS_NO  FROM GBMOSALT ');
                         Sql.Add('  	     WHERE 1 =  1                                         ');
                         if Trim(sDate) <> '' then
                         Sql.Add('  	       AND PY_DT  LIKE ' + '''' + Trim(sDate) + '%''  ');
                         if Trim(dblcbx_Pycd.Text) <> '' then
                         Sql.Add('  	       AND PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''',PY_CD)              ');
                         if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                         Sql.Add('  	       AND HOSPI_CLS   = ISNULL(' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + ''',HOSPI_CLS)      ');
                         if Trim(s_job_kind) <> '' then
                         Sql.Add('  	       AND JOBTYPE1_CD = ISNULL(' + '''' + Trim(s_job_kind) + ''',JOBTYPE1_CD)  ');
                         Sql.Add('  	       AND CAREINS_MN > 0) A,                                      ');
                         Sql.Add('    	       (    /*전,현 의료보험료 및 적용보수월액 가져오기*/       ');
                         Sql.Add('  	            SELECT  ID,                                         ');
                         Sql.Add('    		           /*적용보수월액 = 급여총액-(급식보조+교통보조+중고학비+대학학비+휴일+시간외+           ');
                         Sql.Add('  			     	 야간+통상야근수당+시간제시간급+상여금+특별상여+체력단련비+정근수당+           ');
                         Sql.Add('    				      성과급+연월차+감정+명절휴가비+연구보조비+국고교원지원+정액교육+교재연구+      ');
                         Sql.Add('      				 교수직연구비 + 교수직치과성과급)*/                                       ');
                         Sql.Add('  		          SUM( CASE SUBSTRING(PY_DT,1,6)  WHEN SUBSTRING(' + '''' + Trim(sDate) + ''',1,6) THEN        ');
                         Sql.Add('  			               PY_T_SUM - (MEAL_SPRT_M + TRAF_SPRT_M + TEEN_FEE + UNIV_SPRT + HOLI_ALW + ');
                         Sql.Add('      			  		OT_ALW + NGT_ALW + NNGT_ALW + PTM_PTMPY + BNS + SPC_BNS +            ');
                         Sql.Add('                               PTRAIN_MN + ATT_ALW + INCNTIV + NOREST_ALW + OTHER_PY1 +             ');
                         Sql.Add('      			  		TVAC_BON + RSRCH_ALW + NT_TEACH_S + FX_EDU_S + TEXT_RSRCH +          ');
                         Sql.Add('    			  		PROF_RSRCH + PROF_DENBN) ELSE 0 END)   JUK_MONY,                           ');
                         Sql.Add('           	     /*전보험료*/                                                                   ');
                         Sql.Add('            	     SUM(CASE SUBSTRING(PY_DT,1,6) WHEN SUBSTRING(CONVERT(CHAR(8),DATEADD(MM,-1,            ');
                         Sql.Add('  			          CONVERT(DATE,' + '''' + Trim(sDate) + '01'')),112),1,6) THEN CAREINS_MN ELSE 0 END)	BEF_CARE_MN, ');
                         Sql.Add('           	     /*현보험료*/                                                                                      ');
                         Sql.Add('                      SUM( CASE SUBSTRING(PY_DT,1,6) WHEN SUBSTRING(' + '''' + Trim(sDate) + ''',1,6) THEN CAREINS_MN ELSE 0 END)    CUR_CARE_MN      ');
                         Sql.Add('  	             FROM GBMOSALT                                                                                          ');
                         Sql.Add('  	             WHERE PY_DT >= CONVERT(CHAR(8),DATEADD(MM,-1,CONVERT(DATE,' + '''' + Trim(sDate) + '01'')),112)     ');
                         Sql.Add('  	               AND PY_DT <= CONVERT(CHAR(8),DATEADD(DD,-1, CONVERT(DATETIME, CONVERT(CHAR(6), DATEADD(MM,+1,' + '''' + Trim(sDate) + '01''),112) +''01'')),112) ');
                         if Trim(dblcbx_Pycd.Text) <> '' then
                         Sql.Add('  	               AND PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''',PY_CD)                                                         ');
                         if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                         Sql.Add('  	               AND HOSPI_CLS   = ISNULL(' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + ''',HOSPI_CLS)                                                 ');
                         if Trim(s_job_kind) <> '' then
                         Sql.Add('  	               AND JOBTYPE1_CD = ISNULL(' + '''' + Trim(s_job_kind) + ''',JOBTYPE1_CD)  ');
                         Sql.Add('  	               AND CAREINS_MN > 0                                     ');
                         Sql.Add('  	               AND PY_T_SUM   > 0                                     ');
                         Sql.Add('  	             GROUP BY ID ) B, GBCARECT C, GBCARECT D                  ');
                         Sql.Add('   WHERE A.ID = B.ID                                                        ');
                         Sql.Add('     AND C.CARE_MONY =* B.BEF_CARE_MN                                       ');
                         Sql.Add('     AND D.CARE_MONY =* B.CUR_CARE_MN                                       ');
                         Sql.Add('     AND B.CUR_CARE_MN > 0                                                  ');
                         memo1.Text := '';
                         memo1.Text := Sql.Text;
                         Open;
                    end;
                    {출력순서를 지정함}
                    //CDSet1.IndexFieldNames := pn_Seq1.Hint+pn_Seq2.Hint
                    //                          +pn_Seq3.Hint+pn_Seq4.Hint;
                    if CDSet1.RecordCount < 1 then
                    begin
                         ShowMessage('자료가 없습니다.');
                         GB3401R.Close;
                         GB3401R.Free;
                         Screen.Cursor := crArrow;
                         Exit;
                    end;
               end;

               Draw_Grid_DataSet_Procedure;
               BitBtn1.visible := True;
               {system-date를 가져와서 레포트에 찍는 루틴}
               GBDMS.CDSet_Sysdate.Active := True;
               GB3401R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
               GB3401R.qrlb_Y_M.Caption := fnYYm(sDate);
               GBDMS.CDSet_Sysdate.Active := False;
               Screen.Cursor := crArrow;

               {출력순서를 레포트에 보여주는 부분}
               GB3401R.qrlb_Sequence.Caption := pn_Seq1.Caption+'  '
                                               +pn_Seq2.Caption+'  '
                                               +pn_Seq3.Caption+'  '
                                               +pn_Seq4.Caption;

               if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
                    GB3401R.QuickRep1.Preview
               else
                    GB3401R.QuickRep1.Print;

               GB3401R.Close;
          end
          else {'의료보험료 등급별 통계표'가 선택되었다면}
          begin
               GB3402R := TGB3402R.Create(Application);
               GB3402R.QuickRep1.PreviewInitialState :=  wsMaximized;
               with GB3402R do
               begin
                    //#+----------------------------------------------------------------------------+
                    //#|	RPC Name	: gba_sel_GBMOSALT3402				      |
                    //#|	Description	: 월별급여테이블을 조회한다.-GB3402B에서 필요함.      |
                    //#|	Relational Table: GBMOSALT					      |
                    //#+----------------------------------------------------------------------------+
                    with CDSet1 do
                    begin
                         Sql.Clear;
                         Sql.Add('  SELECT    /*의료보험등급코드*/	ISNULL(B.CARE_GRCD,''99'')			CARE_GRCD,   ');
                         Sql.Add('  	     /*의료보험료*/		     B.CARE_MONY					     CARE_MONY,   ');
                         Sql.Add('  	     /*남자인원수*/		     SUM(ISNULL(A.MAN_CNT,0))				MAN_CNT,     ');
                         Sql.Add('  	     /*여자인원수*/		     SUM(ISNULL(A.WOMAN_CNT,0))			WOMAN_CNT,   ');
                         Sql.Add('  	     /*전체인원수*/		     SUM(ISNULL(A.MAN_CNT,0)+ISNULL(A.WOMAN_CNT,0))	TOTAL_CNT, ');
                         Sql.Add('  	     /*금월납부액*/		     SUM(ISNULL(A.CAREINS_MN,0))			T_CAREINS_MN  ');
                         Sql.Add('    FROM GBCARECT B ,                                                   ');
                         Sql.Add('  	( SELECT   C.ID					ID,                       ');
                         Sql.Add('  		      CASE SUBSTRING(C.SSN,7,1) WHEN ''1'' THEN 1 ELSE 0 END   MAN_CNT,   ');
                         Sql.Add('  		      CASE SUBSTRING(C.SSN,7,1) WHEN ''2'' THEN 1 ELSE 0 END   WOMAN_CNT, ');
                         Sql.Add('  		      SUM( ISNULL(C.CAREINS_MN,0))       CAREINS_MN                ');
                         Sql.Add('    	  FROM GBMOSALT C                                                   ');
                         Sql.Add('   	  WHERE C.PY_DT       LIKE  ' + '''' + Trim(sDate) + '%''      ');
                         Sql.Add('  	    AND C.PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''',C.PY_CD)      ');
                         Sql.Add('     	    AND C.HOSPI_CLS   = ISNULL(' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + ''',C.HOSPI_CLS)  ');
                         Sql.Add('  	    AND C.JOBTYPE1_CD = ISNULL(' + '''' + Trim(s_job_kind) + ''',C.JOBTYPE1_CD)  ');
                         Sql.Add('  	    AND C.NETINCOM > 0                ');
                         Sql.Add('  	  GROUP BY C.ID, C.SSN )     A        ');
                         Sql.Add('   WHERE B.CARE_MONY =* A.CAREINS_MN    ');
                         Sql.Add('     AND A.CAREINS_MN > 0                 ');
                         Sql.Add('  GROUP BY B.CARE_GRCD, B.CARE_MONY       ');
                         memo1.Text := '';
                         memo1.Text := Sql.Text;
                         Open;
                    end;
                    if CDSet1.RecordCount < 1 then
                    begin
                         ShowMessage('자료가 없습니다.');
                         GB3402R.Close;
                         GB3402R.Free;
                         Screen.Cursor := crArrow;
                         Exit;
                    end;
               end;

               {system-date를 가져와서 레포트에 찍는 루틴}
               GBDMS.CDSet_Sysdate.Active := True;
               GB3402R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
               GB3402R.qrlb_Y_M.Caption := fnYYm(sDate);
               GBDMS.CDSet_Sysdate.Active := False;
               Screen.Cursor := crArrow;

               if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
                    GB3402R.QuickRep1.Preview
               else
                    GB3402R.QuickRep1.Print;

               GB3402R.Close;
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;

procedure TGB3400S.cbx_Jobtype_CdClick(Sender: TObject);
var
  SeqCaption, SeqName : String;  {출력순서를 받기위한 변수}
  i,j : Shortint;
  arr_Pn : Array[1..4, 1..2] of String; {출력순서를 저장하는 배열}
begin
  SeqCaption := (Sender as TCheckBox).Caption;
  SeqName    := (Sender as TCheckBox).Hint;
  arr_Pn[1,1]:=pn_Seq1.Caption;
  arr_Pn[1,2]:=pn_Seq1.Hint;
  arr_Pn[2,1]:=pn_Seq2.Caption;
  arr_Pn[2,2]:=pn_Seq2.Hint;
  arr_Pn[3,1]:=pn_Seq3.Caption;
  arr_Pn[3,2]:=pn_Seq3.Hint;
  arr_Pn[4,1]:=pn_Seq4.Caption;
  arr_Pn[4,2]:=pn_Seq4.Hint;

  if ( (Sender as TCheckBox).Checked ) then
  begin
    {선택된 출력순서를 배열에 저장}
    for i:=1 to 4 do
      if arr_Pn[i,1]='' then
      begin
        arr_Pn[i,1]:=SeqCaption;
        arr_Pn[i,2]:=SeqName;

        break;
      end;

      if i=5 then
        (Sender as TCheckBox).Checked := False;
  end
  else
  begin
    {선택 취소된 출력순서를 배열에서 제거 및 중간의 공백 제거(뒤의 순서를 앞으로 당김)}
    for i:=1 to 4 do
      if arr_Pn[i,1]=SeqCaption then
      begin
        for j:=i to 3 do
        begin
          arr_Pn[j,1]:=arr_Pn[j+1,1];
          arr_Pn[j,2]:=arr_Pn[j+1,2];
        end;

        arr_Pn[4,1]:='';
        arr_Pn[4,2]:='';

        break;
      end;
  end;

  pn_Seq1.Caption := arr_Pn[1,1];
  pn_Seq1.Hint    := arr_Pn[1,2];
  pn_Seq2.Caption := arr_Pn[2,1];
  pn_Seq2.Hint    := arr_Pn[2,2];
  pn_Seq3.Caption := arr_Pn[3,1];
  pn_Seq3.Hint    := arr_Pn[3,2];
  pn_Seq4.Caption := arr_Pn[4,1];
  pn_Seq4.Hint    := arr_Pn[4,2];
end;

procedure TGB3400S.bbt_CancelClick(Sender: TObject);
begin
  cbx_Jobtype_Cd.Checked := False;  {대분직종 Clear}
  cbx_Jobtype_Cd.State   := cbUnchecked;
  cbx_Ssn.Checked         := False;  {주민번호 Clear}
  cbx_Ssn.State           := cbUnchecked;
  cbx_Careins_No.Checked  := False;  {증 번 호 Clear}
  cbx_Careins_No.State    := cbUnchecked;
  cbx_Nm.Checked          := False;  {성    명 Clear}
  cbx_Nm.State            := cbUnchecked;
  cbx_New_Pystep.Checked  := False;  {호    봉 Clear}
  cbx_New_Pystep.State    := cbUnchecked;
  pn_Seq1.Caption := '';
  pn_Seq1.Hint    := '';
  pn_Seq2.Caption := '';
  pn_Seq2.Hint    := '';
  pn_Seq3.Caption := '';
  pn_Seq3.Hint    := '';
  pn_Seq4.Caption := '';
  pn_Seq4.Hint    := '';
end;

procedure TGB3400S.cbxListKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    cbxList.ItemIndex := -1;
end;

procedure TGB3400S.mskYMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return then
    prPayList(1,0,0,mskYM,cbxList,rg_Jobtype1,CDSet_List)
  else if key = vk_Up then
    spbt_YMUpClick(Sender)
  else if key = vk_Down then
    spbt_YMDownClick(Sender);
end;

procedure TGB3400S.cbxListChange(Sender: TObject);
begin
  if cbxList.Text <> '' then
  begin
    CDSet_List.RecNo := cbxList.ItemIndex + 1;

    rg_Jobtype1.ItemIndex := StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value);
    dblcbx_Pycd.KeyValue := CDSet_List.FieldByName('PY_CD').Value;
    dblcbx_Hospi_Cls.KeyValue := CDSet_List.FieldByName('HOSPI_CLS').Value;
  end;
end;

procedure TGB3400S.rg_Jobtype1Click(Sender: TObject);
begin
  if rg_Jobtype1.ItemIndex = 0 Then
  begin
    {'전체'를 선택하면 목록상자, 지급코드, 지급병원, 조회구분을 초기화 시킴}
    cbxList.ItemIndex := -1;
    dblcbx_Pycd.KeyValue := '';
    dblcbx_Hospi_Cls.KeyValue := '';
  end;

  {직종이 바뀌면 목록상자 초기화}
  if CDSet_List.Active = True Then
    if rg_Jobtype1.ItemIndex <> StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value) Then
       cbxList.ItemIndex := -1;
end;

procedure TGB3400S.dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Pycd.KeyValue := '';
end;

procedure TGB3400S.dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Hospi_Cls.KeyValue := '';
end;

procedure TGB3400S.dblcbx_PycdClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Pycd.KeyValue <> CDSet_List.FieldByName('PY_CD').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB3400S.dblcbx_Hospi_ClsClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Hospi_Cls.KeyValue <> CDSet_List.FieldByName('HOSPI_CLS').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB3400S.spbt_YMDownClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn(-1,mskYM,cbxList,rg_Jobtype1,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

procedure TGB3400S.spbt_YMUpClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn(1,mskYM,cbxList,rg_Jobtype1,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

procedure TGB3400S.mskYMEnter(Sender: TObject);
begin
  mskYM.SelStart := 7;
end;

procedure TGB3400S.cbxListEnter(Sender: TObject);
begin
   prPayList(0,0,0,mskYM,cbxList,rg_Jobtype1,CDSet_List);
end;

procedure TGB3400S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB3400S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if GBDMS.CDSet_Py_Kind.Active = True then GBDMS.CDSet_Py_Kind.Active := false;
  if GBDMS.CDSet101.Active = True then GBDMS.CDSet101.Active := false;
end;



procedure TGB3400S.Grid_Setting_Procedure;
var
  i,j : Integer;
begin
  for i := 1 to stgd_Data.RowCount - 1 do
  begin
    for j := 1 to stgd_Data.ColCount - 1 do
    begin
     stgd_Data.Cells[j,i] := '';
    end;
  end;

  stgd_Data.Cells[0,0]  := '';
  stgd_Data.Cells[1,0]  := '보험증번호';
  stgd_Data.Cells[2,0]  := '성명';
  stgd_Data.Cells[3,0]  := '적용보수월액';
  stgd_Data.Cells[4,0]  := '표준보수월액';
  stgd_Data.Cells[5,0]  := '등급';
  stgd_Data.Cells[6,0]  := '보험료(A)';
  stgd_Data.Cells[7,0]  := '전등급';
  stgd_Data.Cells[8,0]  := '보험료(B)';
  stgd_Data.Cells[9,0]  := '차액(A-B)';
end;


procedure TGB3400S.Draw_Grid_DataSet_Procedure;
var
  nCol , nRow : Integer;
begin
     if rg_Print_Sel.ItemIndex = 0  then {'국민연금보험료 및 등급명세서' 선택되었다면}
     begin
          with GB3401R do
          begin
               with CDSet1 do
               begin
                  if RecordCount <= 0 then exit;
                  NRow := 1;
                  First;
                  While Not Eof do
                  begin
                      stgd_Data.Cells[1,nRow] := Trim(FieldByName('CAREINS_NO').AsString);
                      stgd_Data.Cells[2,nRow] := Trim(FieldByName('NM').AsString);
                      stgd_Data.Cells[3,nRow] := FormatFloat('###,##0',FieldByName('JUK_MONY').AsFloat);
                      stgd_Data.Cells[4,nRow] := FormatFloat('###,##0',FieldByName('CUR_STD_MONY').AsFloat);
                      stgd_Data.Cells[5,nRow] := Trim(FieldByName('CUR_CARE_GRCD').AsString);
                      stgd_Data.Cells[6,nRow] := FormatFloat('###,##0',FieldByName('CUR_CARE_MN').AsFloat);
                      stgd_Data.Cells[7,nRow] := Trim(FieldByName('BEF_CARE_GRCD').AsString);
                      stgd_Data.Cells[8,nRow] := FormatFloat('###,##0',FieldByName('BEF_CARE_MN').AsFloat);
                      stgd_Data.Cells[9,nRow] := FormatFloat('###,##0',FieldByName('CUR_CARE_MN').AsFloat - FieldByName('BEF_CARE_MN').AsFloat); //SUM(CDSet1.CUR_CARE_MN - CDSet1.BEF_CARE_MN)
                      INC(nRow);
                      stgd_Data.RowCount := nRow;
                      Next;
                  end;
               end;
          end;
     end;
end;


procedure TGB3400S.BitBtn1Click(Sender: TObject);
var
  FileName : String;
begin
  if Svdlg_File.Execute then
  begin
     FileName := Svdlg_File.FileName;
     stgd_Data.SaveToCSV(FileName + '.csv');
     ShowMessage('완료되었습니다.');
     BitBtn1.Visible := False;
     BitBtn1.visible := False;
     EXIT;
  end;
end;

end.
