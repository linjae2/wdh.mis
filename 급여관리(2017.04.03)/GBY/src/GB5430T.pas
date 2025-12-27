unit GB5430T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Mask, ExtCtrls, Grids, DBGridEH, Buttons, Spin,
  sButtonControl, sCustomButton;

type
  TGB5430S = class(TForm)
    bbt_Print: TBitBtn;
    Label1: TLabel;
    rg_Jobtype1: TRadioGroup;
    Panel1: TPanel;
    rg_Print_Sel: TRadioGroup;
    gbx_5430B: TGroupBox;
    lb_PrintSort: TLabel;
    lb_Temp1: TLabel;
    lb_Temp2: TLabel;
    cbx_Jobtype_Cd: TCheckBox;
    cbx_Id: TCheckBox;
    pn_Seq1: TPanel;
    pn_Seq2: TPanel;
    pn_Seq3: TPanel;
    cbx_Nm: TCheckBox;
    cbx_Ssn: TCheckBox;
    bbt_Preview: TBitBtn;
    bbt_Cancel: TBitBtn;
    dtp_Adjmt_Dt: TDateTimePicker;
    StatusBar1: TStatusBar;
    Memo1: TMemo;
    sClose: TsBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure cbx_Jobtype_CdClick(Sender: TObject);
    procedure bbt_CancelClick(Sender: TObject);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure sCloseClick(Sender: TObject);
  private
    { Private declarations }
    gJobtype : String;
    procedure CDDataSet_CDSet5431_Open_Procedure(ADJMT_DT,JOBTYPE1_CD : String);
    procedure CDDataSet_CDSet5432_Open_Procedure(ADJMT_DT,JOBTYPE1_CD : String);
    procedure CDDataSet_CDSet5433_Open_Procedure(ADJMT_DT,JOBTYPE1_CD : String);
  public
    { Public declarations }
  end;

var
  GB5430S: TGB5430S;

implementation

uses GB5431B, GB5432B, mUtils, GBDMT, GB5433B, GASPLHT;

{$R *.DFM}

procedure TGB5430S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB5430S := nil;
  Action := caFree;
end;

procedure TGB5430S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  dtp_Adjmt_Dt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB5430S.cbx_Jobtype_CdClick(Sender: TObject);
var
  SeqCaption, SeqName : String;  {출력순서를 받기위한 변수}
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
end;

procedure TGB5430S.bbt_CancelClick(Sender: TObject);
begin
  cbx_Jobtype_Cd.Checked  := False;  {직    종 Clear}
  cbx_Jobtype_Cd.State    := cbUnchecked;
  cbx_Nm.Checked          := False;  {성    명 Clear}
  cbx_Nm.State            := cbUnchecked;
  cbx_Ssn.Checked         := False;  {주민번호 Clear}
  cbx_Ssn.State           := cbUnchecked;
  cbx_Id.Checked          := False;  {개인번호 Clear}
  cbx_Id.State            := cbUnchecked;
  pn_Seq1.Caption := '';
  pn_Seq1.Hint    := '';
  pn_Seq2.Caption := '';
  pn_Seq2.Hint    := '';
  pn_Seq3.Caption := '';
  pn_Seq3.Hint    := '';
end;

procedure TGB5430S.bbt_PreviewClick(Sender: TObject);
var
  sDate      : String; {기준일자}
begin
  sDate := DateToStr2(dtp_Adjmt_Dt.Date);

  if sDate = '' Then
     exit;


  {직종판단함수 Call - mUtils}
  gJobtype := JobType1Check(rg_Jobtype1.ItemIndex);

  {'근로소득정산 차감징수(환급)세액 명세서'가 선택되었다면}
  if rg_Print_Sel.ItemIndex = 0 then
  begin
    GB5431R := TGB5431R.Create(Application);
    GB5431R.QuickRep1.PreviewInitialState := wsMaximized ;
    with GB5431R do
    begin
          CDDataSet_CDSet5431_Open_Procedure(Trim(sDate),Trim(gJobtype));
          {출력순서를 지정함}
          //CDSet1.IndexFieldNames := pn_Seq1.Hint+pn_Seq2.Hint
          //                           +pn_Seq3.Hint;
          if CDSet1.RecordCount < 1 then
          begin
               ShowMessage('자료가 없습니다.');
               GB5431R.Close;
               GB5431R.Free;
               Exit;
          end;
    end;

    {system-date를 가져와서 레포트에 찍는 루틴}
    GBDMS.CDSet_Sysdate.Active := True;
    GB5431R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    GB5431R.qrlb_Adjmt_Dt.Caption := InsertBar(sDate);
    GB5431R.qrlb_YYYY.Caption := fnYYm(copy(sDate,1,4));
    GBDMS.CDSet_Sysdate.Active := False;
    Screen.Cursor := crArrow;

    {출력순서를 레포트에 보여주는 부분}
    GB5431R.qrlb_Sequence.Caption := pn_Seq1.Caption+'  '
                                    +pn_Seq2.Caption+'  '
                                    +pn_Seq3.Caption;

    if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
      GB5431R.QuickRep1.Preview
    else
      GB5431R.QuickRep1.Print;

    GB5431R.Close;
  end
  else if rg_Print_Sel.ItemIndex = 1 then {'기금출연금 명세서'가 선택되었다면}
  begin
    GB5432R := TGB5432R.Create(Application);
    GB5432R.QuickRep1.PreviewInitialState := wsMaximized ;
    with GB5432R do
    begin
          CDDataSet_CDSet5432_Open_Procedure(Trim(sDate),Trim(gJobtype));
          //CDSet1.IndexFieldNames := pn_Seq1.Hint+pn_Seq2.Hint
          //                     +pn_Seq3.Hint;
          if CDSet1.RecordCount < 1 then
          begin
               ShowMessage('자료가 없습니다.');
               GB5432R.Close;
               GB5432R.Free;
               Exit;
          end;
    end;

    {system-date를 가져와서 레포트에 찍는 루틴}
    GBDMS.CDSet_Sysdate.Active := True;
    GB5432R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    GB5432R.qrlb_YYYY.Caption := fnYYm(copy(sDate,1,4));
    GBDMS.CDSet_Sysdate.Active := False;
    Screen.Cursor := crArrow;

    {출력순서를 레포트에 보여주는 부분}
    GB5432R.qrlb_Sequence.Caption := pn_Seq1.Caption+'  '
                                    +pn_Seq2.Caption+'  '
                                    +pn_Seq3.Caption;

    if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
      GB5432R.QuickRep1.Preview
    else
      GB5432R.QuickRep1.Print;

    GB5432R.Close;
  end
  else {1월 비급여자 리스트?}
  begin
    GB5433R := TGB5433R.Create(Application);
    GB5433R.QuickRep1.PreviewInitialState := wsMaximized ;
    with GB5433R do
    begin
          CDDataSet_CDSet5433_Open_Procedure(Trim(sDate),Trim(gJobtype));
          //CDSet1.IndexFieldNames := pn_Seq1.Hint+pn_Seq2.Hint
          //                     +pn_Seq3.Hint;
          if CDSet1.RecordCount < 1 then
          begin
               ShowMessage('자료가 없습니다.');
               GB5433R.Close;
               GB5433R.Free;
               Exit;
          end;
    end;

    {system-date를 가져와서 레포트에 찍는 루틴}
    GBDMS.CDSet_Sysdate.Active := True;
    GB5433R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    GB5433R.qrlb_YYYY.Caption := fnYYm(copy(sDate,1,4));
    GBDMS.CDSet_Sysdate.Active := False;
    Screen.Cursor := crArrow;

    {출력순서를 레포트에 보여주는 부분}
    GB5433R.qrlb_Sequence.Caption := pn_Seq1.Caption+'  '
                                    +pn_Seq2.Caption+'  '
                                    +pn_Seq3.Caption;

    if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
      GB5433R.QuickRep1.Preview
    else
      GB5433R.QuickRep1.Print;

    GB5433R.Close;
  end;
end;


{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBYRADJMT5431                                |
#|      Description     : 년말정산테이블과 급여기본정보테이블을 조회한다.     |
#|      AUTHOR          :                                                     |
#|      Relational Table: GBYRADJMT                                            |
#+----------------------------------------------------------------------------+}
procedure TGB5430S.CDDataSet_CDSet5431_Open_Procedure(ADJMT_DT,JOBTYPE1_CD : String);
begin
     Try
          GASPLHS := TGASPLHS.Create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          with GB5431R.CDSet1 do
          begin
               Sql.Clear;
               Sql.Add('    SELECT A.*, B.PY_BOOK_1     PY_BOOK_1      ');
               Sql.Add('    FROM GBYRADJMT A, GBSALBCT B                                        ');
               Sql.Add('   WHERE A.ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''                  ');
               if Trim(JOBTYPE1_CD) <> '' then
               Sql.Add('     AND A.JOBTYPE1_CD = ISNULL(' + '''' + Trim(JOBTYPE1_CD) + ''', A.JOBTYPE1_CD )  ');
               Sql.Add('     AND B.ID       = A.ID                                             ');
               Memo1.Text := '';
               Memo1.Text := Sql.Text;
               Open;
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;


{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBYRADJMT5432                                |
#|      Description     : 년말정산테이블과 재형저축테이블을 조회한다.         |
#|      AUTHOR          :                                                     |
#|      Relational Table: GBYRADJMT, GBJAEHYT                                  |
#+----------------------------------------------------------------------------+}
procedure TGB5430S.CDDataSet_CDSet5432_Open_Procedure(ADJMT_DT,JOBTYPE1_CD : String);
begin
     Try
          GASPLHS := TGASPLHS.Create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          with GB5432R.CDSet1 do
          begin
               Sql.Clear;
               Sql.Add('   SELECT    /*개인번호*/                    A.ID            ID,        ');
               Sql.Add('             /*정산일자*/                    A.ADJMT_DT      ADJMT_DT,   ');
               Sql.Add('             /*직종코드*/                    A.JOBTYPE_CD    JOBTYPE_CD, ');
               Sql.Add('             /*성명*/                        A.NM            NM,         ');
               Sql.Add('             /*주민등록번호*/                A.SSN           SSN,        ');
               Sql.Add('             /*직종구분*/                    A.JOBTYPE1_CD   JOBTYPE1_CD,');
               Sql.Add('             /*직급코드*/                    A.POSRK_CD      POSRK_CD,   ');
               Sql.Add('             /*최신호봉*/                    A.PYSTEP        NEW_PYSTEP, ');
               Sql.Add('             /*저축세액공제기금*/            0               SVG_TAX_DM, ');
               Sql.Add('             /*은행구좌번호*/                C.ACCNO         ACCNO,      ');
               Sql.Add('             /*은행코드*/                    C.BNK_CD        BNK_CD,     ');
               Sql.Add('             /*저축월불입액*/                C.PY_MONY       PY_MONY     ');
               Sql.Add('     FROM GBYRADJMT A,                                                    ');
               Sql.Add('         ( SELECT  ID,                                                   ');
               Sql.Add('                   ACCNO,                                                ');
               Sql.Add('                   BNK_CD,                                               ');
               Sql.Add('                   sum(MN_PY_MONY)   PY_MONY                             ');
               Sql.Add('             FROM  GBJAEHYT                                              ');
               Sql.Add('            WHERE SVG_CLS = ''1'' /*재형저축 코드*/                      ');
               Sql.Add('              AND ISNULL(END_CLS,''N'') <> ''Y''  /*종료되지 않은 것만*/ ');
               Sql.Add('           GROUP BY ID, ACCNO, BNK_CD                                    ');
               Sql.Add('         )C                                                              ');
               Sql.Add('   WHERE A.ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''                  ');
               if Trim(JOBTYPE1_CD) <> '' then
               Sql.Add('     AND A.JOBTYPE1_CD = ISNULL(' + '''' + Trim(JOBTYPE1_CD) + ''', A.JOBTYPE1_CD )  ');
               Sql.Add('     AND C.ID       = A.ID                                             ');
               Memo1.Text := '';
               Memo1.Text := Sql.Text;
               Open;
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;

{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBYRADJMT5433                                |
#|      Description     : 년말정산테이블과 월별급여테이블을 조회한다.         |
#|                        년말정산실적은 있는데, 1월급여가 없는 사람 list     |
#|      AUTHOR          : 권혁준                                              |
#|      Relational Table: GBYRADJMT, GBMOSALT                                  |
#+----------------------------------------------------------------------------+}
procedure TGB5430S.CDDataSet_CDSet5433_Open_Procedure(ADJMT_DT,JOBTYPE1_CD : String);
begin
     Try
          GASPLHS := TGASPLHS.Create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          with GB5433R.CDSet1 do
          begin
               Sql.Clear;
               Sql.Add('   SELECT    /*개인번호*/                    A.ID            ID         ,  ');
               Sql.Add('             /*정산일자*/                    A.ADJMT_DT      ADJMT_DT   ,  ');
               Sql.Add('             /*직종코드*/                    A.JOBTYPE_CD    JOBTYPE_CD ,  ');
               Sql.Add('             /*성명*/                        A.NM            NM         ,  ');
               Sql.Add('             /*주민등록번호*/                A.SSN           SSN        ,  ');
               Sql.Add('             /*직종구분*/                    A.JOBTYPE1_CD   JOBTYPE1_CD,  ');
               Sql.Add('             /*직급코드*/                    A.POSRK_CD      POSRK_CD   ,  ');
               Sql.Add('             /*최신호봉*/                    A.PYSTEP        NEW_PYSTEP ,  ');
               Sql.Add('             /*근로소득*/                    A.WKINCM        WKINCM     ,  ');
               Sql.Add('             /*저축세액공제기금*/            0               SVG_TAX_DM ,  ');
               Sql.Add('             /*소득세(차감징수)*/            A.GAP_JITAX     GAP_JITAX,    ');
               Sql.Add('             /*주민세(차감징수)*/            A.GAP_JSTAX     GAP_JRTAX     ');
               Sql.Add('     FROM GBYRADJMT A,                                                      ');
               Sql.Add('         ( SELECT  ID                                                      ');
               Sql.Add('             FROM  GBYRADJMT                                                ');
               Sql.Add('            WHERE  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''        ');
               if Trim(JOBTYPE1_CD) <> '' then
               Sql.Add('              AND  JOBTYPE1_CD = ISNULL(' + '''' + Trim(JOBTYPE1_CD) + ''', JOBTYPE1_CD )');
               Sql.Add('              AND  ID NOT IN (                                                          ');
               Sql.Add('                   SELECT  ID                                                      ');
               Sql.Add('                    FROM  GBMOSALT                                                ');
               Sql.Add('                   WHERE  SUBSTRING(PY_DT,1,6) = CONVERT(CHAR(8),DATEADD(YY, 1,CONVERT(DATE,' + '''' + Trim(ADJMT_DT) + ''')),112) )');
               Sql.Add('         )C                                                                ');
               Sql.Add('   WHERE A.ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''                  ');
               Sql.Add('     AND A.ID       = C.ID                                             ');
               Memo1.Text := '';
               Memo1.Text := Sql.Text;
               Open;
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;

procedure TGB5430S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB5430S.sCloseClick(Sender: TObject);
begin
  Close;
end;

end.
