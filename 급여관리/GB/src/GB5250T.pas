unit GB5250T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Buttons, ExtCtrls, Grids, DBGridEH, Spin, Mask, Variants,
  ADODB, DB;

type
  TGB5250S = class(TForm)
    Panel1: TPanel;
    bbt_Query: TBitBtn;
    Label3: TLabel;
    dtp_Adjmt_Dt: TDateTimePicker;
    rg_Jobtype: TRadioGroup;
    DS1: TDataSource;
    DBGridEH1: TDBGridEH;
    bbt_Exit: TBitBtn;
    bbt_Act: TBitBtn;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1CUR_ID: TStringField;
    CDSet1CUR_NM: TStringField;
    CDSet1CUR_SSN: TStringField;
    CDSet1CUR_IN_HOSPI_DT: TStringField;
    CDSet1BEF_ID: TStringField;
    CDSet1BEF_NM: TStringField;
    CDSet1BEF_SSN: TStringField;
    CDSet1BEF_IN_HOSPI_DT: TStringField;
    CDSet1BEF_ADJMT_DT: TStringField;
    CDSet1MOVE_YN: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure DBGridEH1TitleClick(Column: TColumnEH);
    procedure bbt_ActClick(Sender: TObject);
  private
    { Private declarations }
    ROW_CNT: String;
    ITEM_LIST: Variant;
    oerrorid: Variant;
    gJobtype : String;
  public
    { Public declarations }
  end;

var
  GB5250S: TGB5250S;

implementation

uses GBDMT, mUtils, gby_p_07, GASPLHT;

{$R *.DFM}

procedure TGB5250S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB5250S := nil;
  Action := caFree;
end;

procedure TGB5250S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB5250S.Close;
end;

procedure TGB5250S.FormShow(Sender: TObject);
begin
  {system time을 급여지급일자에 현재일을 보여주기 위한 작업임}
  GBDMS.CDSet_Sysdate.Active := True;
  dtp_Adjmt_Dt.Date :=  StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB5250S.bbt_QueryClick(Sender: TObject);
var
  s_Dt : String;
begin
     gJobtype := JobType1Check( rg_Jobtype.ItemIndex );
     s_Dt := DateToStr2( dtp_Adjmt_Dt.Date );
     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          CDSet1.Active := False;
          CDSet1.Sql.Clear;

          CDSet1.Sql.Add('select                                                                                                     ');
          CDSet1.Sql.Add('        C.ID                                                  as CUR_ID         ,                          ');
          CDSet1.Sql.Add('        C.NM                                                  as CUR_NM         ,                          ');
          CDSet1.Sql.Add('        C.SSN                                                 as CUR_SSN        ,                          ');
          CDSet1.Sql.Add('        C.IN_HOSPI_DT                                         as CUR_IN_HOSPI_DT,                          ');
          CDSet1.Sql.Add('        A.ID                                                  as BEF_ID         ,                          ');
          CDSet1.Sql.Add('        A.NM                                                  as BEF_NM         ,                          ');
          CDSet1.Sql.Add('        A.SSN                                                 as BEF_SSN        ,                          ');
          CDSet1.Sql.Add('        A.ADJMT_DT                                            as BEF_ADJMT_DT   ,                          ');
          CDSet1.Sql.Add('        A.IN_HOSPI_DT                                         as BEF_IN_HOSPI_DT,                          ');
          CDSet1.Sql.Add('        case isnull(B.MOVE_CNT,0) when 0 then '''' else ''Y'' end as MOVE_YN                               ');
          CDSet1.Sql.Add('  from                                                                                                     ');
          CDSet1.Sql.Add('        (                                                                                                  ');
          CDSet1.Sql.Add('            select ID           ID  ,                                                                      ');
          CDSet1.Sql.Add('                   NM           NM  ,                                                                      ');
          CDSet1.Sql.Add('                   SSN          SSN ,                                                                      ');
          CDSet1.Sql.Add('                   IN_HOSPI_DT  IN_HOSPI_DT,                                                               ');
          CDSet1.Sql.Add('                   ADJMT_DT     ADJMT_DT                                                                   ');
          CDSet1.Sql.Add('              from GBYRADJT                                                                                ');
          CDSet1.Sql.Add('             where ADJMT_DT    = '''+s_Dt+'''                                                              ');
          CDSet1.Sql.Add('               and JOBTYPE1_CD = isnull(ltrim(rtrim('''+gJobtype+''')), JOBTYPE1_CD )                                    ');
          CDSet1.Sql.Add('        ) C left outer join GBYRADJT A on A.SSN = C.SSN and  A.ID  <> C.ID and  A.ADJMT_DT < C.ADJMT_DT    ');
          CDSet1.Sql.Add('        left outer join (                                                                                  ');
          CDSet1.Sql.Add('            select ID,                                                                                     ');
          CDSet1.Sql.Add('                   count(*)   MOVE_CNT                                                                     ');
          CDSet1.Sql.Add('              from GBBFWKPT                                                                                ');
          CDSet1.Sql.Add('             where ADJMT_DT = '''+s_Dt+'''                                                                   ');
          CDSet1.Sql.Add('               and BUISNO   = ''2088201633''                                                                 ');
          CDSet1.Sql.Add('             group by ID                                                                                   ');
          CDSet1.Sql.Add('        ) B on B.ID =  C.ID                                                                                ');
          CDSet1.Sql.Add(' where  substring(A.ADJMT_DT,1,4) = substring('''+s_Dt+''',1,4)                                              ');

          CDSet1.Active := True;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;

     if CDSet1.RecordCount < 1 then
     begin
          ShowMessage('해당 자료가 없습니다');
     end;
end;

procedure TGB5250S.CDSet1CalcFields(DataSet: TDataSet);
begin
  if DataSet.RecNo > 0 then
    DataSet.FieldByName('Ca_Serial').Value := DataSet.RecNo
  else
    DataSet.FieldByName('Ca_Serial').Value := DataSet.RecordCount + 1;
end;

procedure TGB5250S.DBGridEH1TitleClick(Column: TColumnEH);
begin
{
  //calculated 된 column은 정렬이 안된다.
  if not Column.Field.Calculated then
  begin
    //prProgressAct( GB5250S, pn_Progress, ani_Sort, lb_Sort );
    DBGridEH1.ShowHint := False;
    //if not Column.Field.Lookup then
    //  CDSet1.IndexFieldNames := Column.Field.FieldName
    //else //LookUp filed일 경우 key-field를 가지고 정렬한다.
    //  CDSet1.IndexFieldNames := Column.Field.KeyFields;
    //prProgressStop( pn_Progress, ani_Sort, lb_Sort );
  end
  else
  begin
    DBGridEH1.ShowHint := True;
    DBGridEH1.Hint := '정렬이 안됩니다.';
  end;
  }
end;

procedure TGB5250S.bbt_ActClick(Sender: TObject);
var
  rc: longint;
  oerrmsg: String;
  iadjmt_dt, iid_wk : String;
  Cnt,i,j : Integer;
  iid_calc : String;
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('먼저 조회한 후 이관작업할 수 있습니다.');
    Exit;
  end;

  if MessageDlg( '조회한 재입사자들의 근로소득정산자료를'+#13+
                 '종(전)근무지 소득자료로 이관 하시겠습니까?',
                 mtConfirmation, [mbYes, mbNo], 0) = mrNo then
         Exit;

  Cnt := 0;
  ITEM_LIST := VarArrayCreate([0,0],VarOleStr);

  if not CDSet1.IsEmpty then
  begin
    CDSet1.First;
    ITEM_LIST := VarArrayCreate([0,CDSet1.RecordCount - 1],VarOleStr);

    while not CDSet1.EOF do
    begin
      if CDSet1MOVE_YN.Value <> 'Y' then
      begin
        ITEM_LIST[Cnt] :=  CDSet1BEF_ADJMT_DT.Value +
                           CDSet1BEF_ID.Value +
                           CDSet1CUR_ID.Value;
        Inc(Cnt);
      end;

      CDSet1.Next;
    end;
  end;

  if Cnt < 1 then
  begin
    MessageDlg('이관작업할 자료가 없습니다.'+#13+
               '확인하십시요.',mtInformation,[mbOK],0);
    Exit;
  end;

  ROW_CNT := IntToStr(Cnt);

  {직종판단함수 Call}
  gJobtype := JobType1Check(rg_JobType.ItemIndex);

  iadjmt_dt    := DateToStr2( dtp_Adjmt_Dt.Date );
  iid_wk       := s_UserId;   //작업자

  Try
    GASPLHS := TGASPLHS.Create(Application);
    GASPLHS.Lbl_Message.Caption := '자료 이관 중입니다...';
    GASPLHS.Show;
    GASPLHS.Refresh;

    rc := gby_calc07_proc(  oerrmsg      ,     //var oerrmsg: String;
                            iadjmt_dt    ,
                            gJobtype     ,
                            ROW_CNT      ,     // 처리할 개인번호 갯수
                            ITEM_LIST    ,     // 처리할 개인번호 배열
                            iid_wk  );

  Finally
    GASPLHS.Hide;
    GASPLHS.Free;
  end;
  if rc <> 0 then
     ShowMessage( oerrmsg )
  else
     showmessage( '이관작업이 완료되었습니다.');


end;

end.
