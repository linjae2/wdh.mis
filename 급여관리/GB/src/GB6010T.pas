unit GB6010T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Spin, StdCtrls, ComCtrls, Mask, Buttons, ExtCtrls, Numedit, Db, DBClient,
  Grids, DBGridEH, DBSumLst, ADODB;

type
  TGB6010S = class(TForm)
    Panel5: TPanel;
    Label6: TLabel;
    Label3: TLabel;
    dtp_DT2: TDateTimePicker;
    rg_RecProcess: TRadioGroup;
    bbt_Exit: TBitBtn;
    bbt_Act: TBitBtn;
    sped_Year: TSpinEdit;
    cb_Mon: TComboBox;
    Panel1: TPanel;
    DS1: TDataSource;
    DBSL_1: TDBSumList;
    StatusBar1: TStatusBar;
    Panel2: TPanel;
    rg_GB: TRadioGroup;
    GroupBox1: TGroupBox;
    Label4: TLabel;
    Label7: TLabel;
    Label5: TLabel;
    ed_BasicRate: TEdit;
    GroupBox2: TGroupBox;
    Label10: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    pn_1: TPanel;
    pn_2: TPanel;
    pn_3: TPanel;
    pn_4: TPanel;
    Panel3: TPanel;
    GroupBox3: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label11: TLabel;
    lb_Cnt_1_1: TLabel;
    lb_Cnt_1_2: TLabel;
    lb_Cnt_1_3: TLabel;
    DBGEH_CNT: TDBGridEH;
    CDSet1: TADOQuery;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1TOT_CNT: TIntegerField;
    CDSet1M_CNT: TIntegerField;
    CDSet1F_CNT: TIntegerField;
    Memo1: TMemo;
    CDSet1JOBNAME: TStringField;
    ed_PlusMony: TNumEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_ActClick(Sender: TObject);
    procedure DBSL_1SumListChanged(Sender: TObject);
    procedure rg_GBClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB6010S: TGB6010S;

implementation

uses mUtils, GBDMT, GASPLHT, gbr_p_03;

{$R *.DFM}

procedure TGB6010S.FormShow(Sender: TObject);
begin
     GBDMS.CDSet_Sysdate.Active := True;
     sped_Year.Text := IntToStr(StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString) - 1);
     cb_Mon.ItemIndex := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_M').AsString) - 1;
     dtp_DT2.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
     GBDMS.CDSet_Sysdate.Active := False;
     if GBDMS.CDSet005.Active = False then GBDMS.CDSet005.Active := True;
end;

procedure TGB6010S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB6010S := nil;
  Action := caFree;
end;

procedure TGB6010S.bbt_ExitClick(Sender: TObject);
begin
  GB6010S.Close;
end;

procedure TGB6010S.bbt_ActClick(Sender: TObject);
var
  arrTot : Array[1..4] of Integer;
  i, job : SmallInt;
  rc: Double;
  oerrmsg, iadjmt_dt1, iadjmt_dt2, irec_gb, ipro_gb,
  ipystep, irate, iplusmony, iid_wk : String;
begin
  if MessageDlg('산정일자 : ' + InsertBar(DateToStr2(dtp_DT2.DateTime)) + #13 +
                '처리직종 : ' + rg_RecProcess.Items[rg_RecProcess.ItemIndex] + #13 +
                '처리구분 : ' + rg_GB.Items[rg_GB.ItemIndex] + #13 + #13 +
                '퇴직금 산정 처리를 하시겠습니까?',mtConfirmation,[mbYes, mbNo],0) = mrNo Then
  begin
    exit;
  end;

     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 퇴직금 산정 처리중 입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          iadjmt_dt1 := sped_Year.Text + cb_Mon.Text;      { 기준년월 }
          iadjmt_dt2 := DateToStr2(dtp_DT2.DateTime);      { 계산일자 }
          irec_gb    := IntToStr(rg_RecProcess.ItemIndex); { 처리직종 }
          ipro_gb    := IntToStr(rg_GB.ItemIndex);         { 처리구분 }
          // 호봉
          i := StrToInt(Copy(DateToStr2(dtp_DT2.DateTime),1,4)) -
               StrToInt(sped_Year.Text);
          ipystep := IntToStr(i);
          // 기본급율
          if Length(Trim(ed_BasicRate.Text)) > 0 Then
               irate := ed_BasicRate.Text
          else
               irate := '0';
          // 제수당
          if Length(Trim(ed_PlusMony.Text)) > 0 Then
               iplusmony := FloatToStr(ed_PlusMony.Value)
          else
               iplusmony := '0';
          // 수정자
          iid_wk     := s_UserId;                                { 작업자(사용자) }

          //  rpc call
          {작업 중 패널을 보여주고 animate 실행하는 프로시져 실행 - mUtils.pas 참조}
          rc := gbr_calc03_proc(   iadjmt_dt1   ,     // 기준년월
                                   iadjmt_dt2   ,     // 계산일자
                                   irec_gb      ,     // 처리직종
                                   ipro_gb      ,     // 처리구분
                                   ipystep      ,     // 호봉
                                   irate        ,     // 기본급율
                                   iplusmony    ,     // 제수당
                                   iid_wk       ,
                                   Memo1   );

          {처리결과 보여주기}
          if rc <> -1 then
          begin
               //#+----------------------------------------------------------------------------+
               //#|      RPC Name        :                                 |
               //#|      Description     : 가상퇴직테이블을 조회한다.                          |
               //#|      Relational Table: GBREMNCT                                            |
               //#+----------------------------------------------------------------------------+
               with CDSet1 do
               begin
                    Sql.Clear;
                    Sql.Add('  SELECT   /*직종구분*/	JOBTYPE1_CD,   ');
                    Sql.Add('  		/*직종*/		JOBTYPE_CD,    ');
                    Sql.Add('  		/*인원수*/	SUM(1)	TOT_CNT,   ');
                    Sql.Add('  		/*남자인원수*/	SUM(CASE SUBSTRING(SSN,7,1) WHEN ''1'' THEN 1 ELSE 0 END)	M_CNT, ');
                    Sql.Add('  		/*여자인원수*/	SUM(CASE SUBSTRING(SSN,7,1) WHEN ''2'' THEN 1 ELSE 0 END)	F_CNT  ');
                    Sql.Add('    FROM GBREMNCT                        ');
                    Sql.Add('   WHERE PSE_RET_DT = ' + '''' + DateToStr2(dtp_DT2.DateTime) + '''     ');
                    Sql.Add('   GROUP BY JOBTYPE1_CD, JOBTYPE_CD      ');
                    //Memo1.text := '';
                    //Memo1.text := Sql.Text;
                    Open;
               end;
               CDSet1.First;
               for i := 1 to CDSet1.RecordCount do
               begin
                    job := StrToInt(CDSet1JOBTYPE1_CD.Value);
                    arrTot[job] := arrTot[job] + CDSet1TOT_CNT.Value; {직종별 인원수}
                    CDset1.Next;
               end;
               CDSet1.First;
               pn_1.Caption := IntToStr(arrTot[1]);
               pn_2.Caption := IntToStr(arrTot[2]);
               pn_3.Caption := IntToStr(arrTot[3]);
               pn_4.Caption := IntToStr(arrTot[4]);
          end;
          if rc = -1 then
          begin
               ShowMessage( '퇴직금 계산 처리에 에러 발생....' );
          end
          else
          begin
               showmessage('퇴직금 계산 처리가 완료되었습니다!');
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;

procedure TGB6010S.rg_GBClick(Sender: TObject);
begin
  // 임시산정
  if rg_GB.ItemIndex = 0 Then
  begin
    ed_BasicRate.Enabled := True;
    ed_PlusMony.Enabled  := True;
  end
  else
  // 정규산정
  begin
    ed_BasicRate.Enabled := False;
    ed_PlusMony.Enabled  := False;
  end;
end;

procedure TGB6010S.DBSL_1SumListChanged(Sender: TObject);
begin
  lb_Cnt_1_1.Caption := FormatFloat('#,###',DBSL_1.SumCollection.Items[0].SumValue);
  lb_Cnt_1_2.Caption := FormatFloat('#,###',DBSL_1.SumCollection.Items[1].SumValue);
  lb_Cnt_1_3.Caption := FormatFloat('#,###',DBSL_1.SumCollection.Items[2].SumValue);
end;

procedure TGB6010S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB6010S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if GBDMS.CDSet005.Active = True then GBDMS.CDSet005.Active := False;
end;

end.
