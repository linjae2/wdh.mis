unit GC8910T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  StdCtrls, DBCtrls, ExtCtrls, Buttons, ComCtrls, Mask, Grids, DBGrids, Db,
  DBClient,  ADODB;

type
  TGC8910S = class(TForm)
    Panel1: TPanel;
    Label10: TLabel;
    Label24: TLabel;
    Label30: TLabel;
    DBGrid3: TDBGrid;
    Panel3: TPanel;
    BitBtnEnd: TBitBtn;
    DS3: TDataSource;
    pnl_Hospi: TPanel;
    pnl_Dept: TPanel;
    Label4: TLabel;
    Med_StNo: TMaskEdit;
    Med_EdNo: TMaskEdit;
    RBtnReg: TRadioButton;
    Dtp_Start: TDateTimePicker;
    Dtp_End: TDateTimePicker;
    BitBtnSel: TBitBtn;
    pn_Dept: TPanel;
    dblcombx_Dept: TDBLookupComboBox;
    Edt_Dept: TEdit;
    Panel6: TPanel;
    Label8: TLabel;
    DBLCBox06: TDBLookupComboBox;
    Label13: TLabel;
    Label14: TLabel;
    dblcombx_Hospi: TDBLookupComboBox;
    ComboBox1: TComboBox;
    BitBtn2: TBitBtn;
    CDSet3: TADOQuery;
    CDSet3DEPT_CD: TStringField;
    CDSet3SLP_ACT_CD: TStringField;
    CDSet3FIS_DTE: TStringField;
    CDSet3REGDTE: TStringField;
    CDSet3SLP_CD: TStringField;
    CDSet3SEQNO: TStringField;
    CDSet3FUNDS_KND_CD: TStringField;
    CDSet3TITLE: TStringField;
    CDSet3D_SUM: TBCDField;
    CDSet3C_SUM: TBCDField;
    CDSet3VENDOR: TStringField;
    CDSet3LuSAC: TStringField;
    CDSet3CaSAC: TStringField;
    CDSet3LuSLP_CD: TStringField;
    CDSet3LuFKC: TStringField;
    CDSet3PRESI: TStringField;
    CDSet3LuDEPT_CD: TStringField;
    CDSet3c_TITLE: TStringField;
    CDSet3c_SheetNo: TStringField;
    CDSet3c_MONEY: TStringField;
    CDSet3c_DEPT: TStringField;
    procedure BackKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure BitBtnEndClick(Sender: TObject);
    procedure BitBtnSelClick(Sender: TObject);
    procedure EnterKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure CDSet3CalcFields(DataSet: TDataSet);
    procedure Edt_DeptChange(Sender: TObject);
    procedure Dtp_StartChange(Sender: TObject);
    procedure DBGrid3DblClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    Function SelectBud_sqlno(): Integer;
  public
  end;

var
  GC8910S: TGC8910S;

implementation

uses GCCMNDMT, GCCommon, mUtils, GC8900T;

{$R *.DFM}

Function TGC8910S.SelectBud_sqlno(): Integer;
begin
  Result := 0;
  if Combobox1.ItemIndex = 0 then
    Result := 1
  else
    Result := 2;
end;

procedure TGC8910S.FormShow(Sender: TObject);
begin
  // 부서세팅.
  Pnl_Hospi.Caption       := gUserHospiNm;
  Pnl_Dept.Caption        := gUserDeptNm;
  DBLCBox06.KeyValue      := '2';
  dblcombx_hospi.KeyValue := gUserHospi;
  combobox1.ItemIndex     := 0;
  Edt_Dept.Text           := gUserDept;
  Med_StNo.Text           := '001';
  Dtp_Start.Date          := StrToDate(copy(gSysDate_1,1,8)+ '01');
  Dtp_End.Date            := StrToDate(gSysDate_1);
  DetailEnabledChange(Self, pn_Dept,  Not((gUserDept <> gsAC) and (gUserDept <> gsPL)) );
  Med_StNo.SetFocus;
end;

procedure TGC8910S.BackKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_Back) or (Key = VK_Delete) then begin
   if TDBLookupComboBox(Sender) = dblcombx_Dept then begin
      TDBLookupComboBox(Sender).KeyValue := '';
      Edt_Dept.Text := '';
    end;
  end;
end;

// 종료
procedure TGC8910S.BitBtnEndClick(Sender: TObject);
begin
  Close;
end;

// 조회
procedure TGC8910S.BitBtnSelClick(Sender: TObject);
begin
  try
    if dblcombx_Dept.KeyValue = '' then begin
      MessageDlg('작성부서를 입력하십시오', mtWarning, [mbOK], 0);
      Edt_Dept.SetFocus;
      Abort;
    end;

    ShowWait(001);
    Application.ProcessMessages;
    
    with CDSet3 do begin
      DisableControls;
      Close;
      Sql.Clear;
      SQL.Text := ' select  /*+ index_asc(b PK_GCPSLPFT) */                                                     '
                + '        a.DEPT_CD       DEPT_CD,                                                             '
                + '        a.SLP_ACT_CD    SLP_ACT_CD,                                                          '
                + '        b.FIS_DTE       FIS_DTE,                                                             '
                + '        a.REGDTE        REGDTE,                                                              '
                + '        a.SLP_CD        SLP_CD,                                                              '
                + '        a.SEQNO         SEQNO,                                                               '
                + '        b.FUNDS_KND_CD  FUNDS_KND_CD,                                                        '
                + '        case a.COUNTS when 0 THEN b.TITLE else b.TITLE END TITLE,                            '
                + '        a.D_SUM         D_SUM,                                                               '
                + '        a.C_SUM         C_SUM,                                                               '
                + '        b.VENDOR        VENDOR                                                               '
                + '  from (                                                                                     '
                + '        select DEPT_CD,                                                                      '
                + '               max(SLP_ACT_CD) SLP_ACT_CD,                                                   '
                + '               REGDTE  ,                                                                     '
                + '               SLP_CD  ,                                                                     '
                + '               SEQNO   ,                                                                     '
                + '               max(ACCT_CD)    ACCT_CD,                                                      '
                + '               min(FIS_DTE)    FIS_DTE,                                                      '
                + '               SUM(case SLP_CD + '' '' + ACCT_CD WHEN ''1 11113'' THEN 0 else 1 END) COUNTS,  '
                + '               sum(D_MONY)     D_SUM,                                                        '
                + '               sum(C_MONY)     C_SUM                                                         '
                + '          from GCPSLPFT                                                                      '
                + '         where FIS_DTE between :iFIS_DTE1 and :iFIS_DTE2                                     '
                + '           and SLP_CD = :iSLP_CD                                                             '
                + '           and SEQNO between :iSEQNO1 and :iSEQNO2                                           '
                + '           and SLP_ACT_CD between :iSLP_ACT_CD1 and :iSLP_ACT_CD2                            '
                + '           and REGDTE between :iREGDTE1 and :iREGDTE2                                        '
                + '           and ( (DEPT_CD IS NULL)  OR (DEPT_CD  like RTRIM(:iDEPT_CD) + ''%'') )            '
                + '           and HOSPI like RTRIM(:iHOSPI) + ''%''                                             '
                + '           and BUD_SEQNO = :iBUD_SEQNO                                                       '
                + '           and ISNULL(GUBUN, ''1'') <> ''2''                                                 '
                + '         group by DEPT_CD, REGDTE, SLP_CD, SEQNO                                             '
                + '        ) a, GCPSLPFT b                                                                      '
                + '  where a.FIS_DTE     = b.FIS_DTE                                                            '
                + '    and a.SLP_CD      = b.SLP_CD                                                             '
                + '    and a.SEQNO       = b.SEQNO                                                              '
                + '    and a.REGDTE      = b.REGDTE                                                             '
                + '    and b.EXENM       = ''GC2''                                                              '
                + '    and b.ACCT_CD     = ''11291''                                                            '
                + '    and b.ROWNO       = (select MIN(ROWNO) from GCPSLPFT                                     '
                + '                          where FIS_DTE  = b.FIS_DTE                                         '
                + '                            and SLP_CD   = b.SLP_CD                                          '
                + '                            and SEQNO    = b.SEQNO                                           '
                + '                            and REGDTE   = b.REGDTE)                                         '
                + '    and (a.FIS_DTE + a.SLP_CD + a.SEQNO + a.REGDTE) not in                                   '
                + '       (select aa.FIS_DTE + aa.SLP_CD + aa.SEQNO + aa.REGDTE                                 '
                + '          from GCPSLPFT  aa, GCCACCTT bb                                                     '
                + '         where aa.FIS_DTE     = b.FIS_DTE                                                    '
                + '           and aa.SLP_CD      = ''2''                                                        '
                + '           and aa.SEQNO       = b.SEQNO                                                      '
                + '           and aa.REGDTE      = b.REGDTE                                                     '
                + '           and aa.ACCT_CD     = bb.ACCT_CD                                                   '
                + '           and ( bb.PASS_YN = ''Y'' or bb.LEASE_YN = ''Y'' or bb.RENT_YN = ''Y'') )          '
                + '    and not exists (select 1                                                                 '
                + '                      from GCPSLPFT cc                                                       '
                + '                     where cc.GUBUN1 = (b.REGDTE + b.SLP_CD + b.SEQNO + b.FIS_DTE))          '
                + '  order by b.FIS_DTE, a.SLP_CD, a.SEQNO, a.SLP_ACT_CD                                        ';
                
      Parameters.ParamByName('iHOSPI').Value       := dblcombx_Hospi.KeyValue; //사업장
      Parameters.ParamByName('iDEPT_CD').Value     := dblcombx_Dept.KeyValue;  //작성부서
      Parameters.ParamByName('iSLP_CD').Value      := DBLCBox06.KeyValue;      //지출결의
      Parameters.ParamByName('iBUD_SEQNO').Value   := SelectBud_sqlno();
      Parameters.ParamByName('iSLP_ACT_CD1').Value := '7';
      Parameters.ParamByName('iSLP_ACT_CD2').Value := '7';
      //등록일자
      Parameters.ParamByName('iREGDTE1').Value  := DateToStr2(Dtp_Start.Date);
      Parameters.ParamByName('iREGDTE2').Value  := DateToStr2(Dtp_End.Date);
      Parameters.ParamByName('iFIS_DTE1').Value := '0';
      Parameters.ParamByName('iFIS_DTE2').Value := '9';

      // 일련번호
      if Trim(Med_StNo.Text) = '' then Parameters.ParamByName('iSEQNO1').Value := '000'
      else Parameters.ParamByName('iSEQNO1').Value := Med_StNo.Text;
      if Trim(Med_EdNo.Text) = '' then Parameters.ParamByName('iSEQNO2').Value := '999'
      else Parameters.ParamByName('iSEQNO2').Value := Med_EdNo.Text;

      Open;
      Last;
      EnableControls;
    end;

  finally
    HideWait;
  end;
end;

procedure TGC8910S.EnterKeyPress(Sender: TObject; var Key: Char);
var eVendor, sSEQNO  : String;
begin
  if Key = #13 then
    PostMessage(TWinControl(Sender).Handle,WM_KeyDown,VK_Tab,VK_Tab);
end;

procedure TGC8910S.CDSet3CalcFields(DataSet: TDataSet);
begin
  with CDSet3 do begin
    if FieldByName('SLP_ACT_CD').Value = '7' then
      FieldByName('CaSAC').Value := FieldByName('LuSLP_CD').Value + FieldByName('LuSAC').Value
    else
      FieldByName('CaSAC').Value := FieldByName('LuSAC').Value;
  end;

  // 전체출력 레포트
  CDSet3.FieldByName('c_MONEY').AsString :=  '金' +
             To_KorNumber(CDSet3.FieldByName('D_SUM').AsFloat) + '원정' + '(' +
             FloatToStrF(CDSet3.FieldByName('D_SUM').AsFloat,ffCurrency,15,0) + ')' ;
  CDSet3.FieldByName('c_TITLE').AsString := '지출결의요청서';

  // 자동지출전표인 경우에는 작성부서를 '원무과'로 세팅.
  CDSet3.FieldByName('c_DEPT').AsString := CDSet3.FieldByName('LuDEPT_CD').AsString;
  CDSet3.FieldByName('c_SheetNo').AsString := CDSet3.FieldByName('FIS_DTE').AsString + '-' +
                                              CDSet3.FieldByName('SLP_CD').AsString  + '-' +
                                              CDSet3.FieldByName('SEQNO').AsString ;
end;


// 부서선택
procedure TGC8910S.Edt_DeptChange(Sender: TObject);
begin
  dblcombx_Dept.KeyValue  := Edt_Dept.Text;
end;

procedure TGC8910S.Dtp_StartChange(Sender: TObject);
begin
  Dtp_End.Date := Dtp_Start.Date;
end;

procedure TGC8910S.DBGrid3DblClick(Sender: TObject);
begin
  GC8900S := TGC8900S.Create(Self);
  GC8900S.BitBtnRegClick(Sender);
  GC8900S.CDSet1.FieldByName('ACCT_CD').AsString   :=  '11291';
  GC8900S.CDSet1.FieldByName('TITLE').AsString     :=  CDSet3.FieldByName('TITLE').AsString;
  GC8900S.CDSet1.FieldByName('C_MONY').AsString    :=  CDSet3.FieldByName('D_SUM').AsString;
  GC8900S.DBGrid1.SelectedIndex := 3;
end;

procedure TGC8910S.BitBtn2Click(Sender: TObject);
begin
  if (not CDSet3.Active) or (CDSet3.RecordCount = 0) then begin
     CreateChildForm(TForm(GC8900S), TGC8900S);
  end
  else begin
    CreateChildForm(TForm(GC8900S), TGC8900S);

    GC8900S.BitBtnRegClick(Sender);
    GC8900S.CDSet1.FieldByName('ACCT_CD').AsString   :=  '11291';
    GC8900S.CDSet1.FieldByName('TITLE').AsString     :=  CDSet3.FieldByName('TITLE').AsString;
    GC8900S.CDSet1.FieldByName('C_MONY').AsString    :=  CDSet3.FieldByName('D_SUM').AsString;
    GC8900S.CDSet1.FieldByName('GUBUN1').AsString    :=  CDSet3.FieldByName('REGDTE').AsString +
                                                         CDSet3.FieldByName('SLP_CD').AsString +
                                                         CDSet3.FieldByName('SEQNO').AsString +
                                                         CDSet3.FieldByName('FIS_DTE').AsString;
    GC8900S.DBGrid1.SelectedIndex := 3;
    GC8900S.DBE_COMMENTS.SetFocus;

    BitBtnEndClick(Sender);
  end;
end;

procedure TGC8910S.FormCreate(Sender: TObject);
begin
  // 공통코드오픈
  with GCCmnDMS do begin
    //예산편성구분코드
    CDSetCU.Close;
    CDSetCU.Open;
    //예산배정방법코드
    CDSetVC.Close;
    CDSetVC.Open;
    // 자금종류코드
    CDSet01.Close;
    CDSet01.Open;
    // 전표처리단계코드
    CDSet04.Close;
    CDSet04.Open;
    // 전표구분코드
    CDSet06.Close;
    CDSet06.Open;
    // 사업장코드
    CDSet07.Close;
    CDSet07.Open;
    // 금융기관코드
    CDSet08.Close;
    CDSet08.Open;
  end;
end;

procedure TGC8910S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  GC8910S := NIL;
end;

end.

