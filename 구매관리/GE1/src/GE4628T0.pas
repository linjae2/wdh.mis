//--------------------------------------------------------------------------------//
//  Form Id     : GE4628R0
//  Description :  자산관리부  물품 반납 명세 출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 3, 5
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE4628T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask,   ShellAPI;

type
  TGE4628S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    Label11: TLabel;
    DTP_F: TDateTimePicker;
    DTP_T: TDateTimePicker;
    Label1: TLabel;
    BitBtn2: TBitBtn;
    Bbt_Preview: TBitBtn;
    BitBtn9: TBitBtn;
    Label3: TLabel;
    Label13: TLabel;
    combx_MgtDept: TComboBox;
    stx_MgtDeptNm: TStaticText;
    rg_BackRsn: TRadioGroup;
    Label7: TLabel;
    RG_koeg: TRadioGroup;
    Combx_MgtDeptnm: TComboBox;
    Bbt_Excel: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure combx_MgtDeptChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Combx_MgtDeptnmClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4628S0: TGE4628S0;

implementation

uses GE4628B0, DBT1, GEFunc, GEgValue, GeWait;

{$R *.DFM}

procedure TGE4628S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE4628S0 := nil;
end;

procedure TGE4628S0.BitBtn1Click(Sender: TObject);
begin
   release;
   GE4628S0 := nil;
end;

procedure TGE4628S0.Bbt_PreviewClick(Sender: TObject);
var sXLS :String;
begin
  ShowWait(1);
  Application.ProcessMessages;

  GE4628R0 := TGE4628R0.Create(Application);
  with GE4628R0 do begin
    CDSet_Out.Filter := '';
    CDSet_Out.Filtered := False;
    CDSet_Out.Active := False;
    CDSet_Out.SQL.Clear;
    CDSet_Out.SQL.Text := ' select distinct                                       '
                        + '        A.TOUT_CLS       A_TOUT_CLS     ,              '
                        + '        A.DEPT_CD        A_DEPT_CD      ,              '
                        + '        A.YR             A_YR           ,              '
                        + '        A.SEQ            A_SEQ          ,              '
                        + '        B.TOUT_DTE       B_TOUT_DTE     ,              '
                        + '        B.RECE_DEPT_CD   B_RECE_DEPT_CD ,              '
                        + '        A.ASSET_CLS      A_ASSET_CLS    ,              '
                        + '        A.MTR_CD         A_MTR_CD       ,              '
                        + '        A.MTR_SUBCD      A_MTR_SUBCD    ,              '
                        + '        C.ACCT_CD        C_ACCT_CD      ,              '
                        + '        C.MTR_NM_KOR     C_MTR_NM_KOR   ,              '
                        + '        C.MTR_NM_ENG2    C_MTR_NM_ENG2  ,              '
                        + '        B.BACK_RSN       B_BACK_RSN     ,              '
                        + '        C.SZ             C_SZ           ,              '
                        + '        C.UNT            C_UNT          ,              '
                        + '        A.QTY            A_QTY          ,              '
                        + '        A.AVE_PRC        F_AVE_PRC      ,              '
                        + '        A.TOUT_MONY      MONY                          '
                        + ' from  GEMDPODT A, GEMDPOCT B, GEMTCDIT C              '
                        + ' Where A.TOUT_CLS   = B.TOUT_CLS                       '
                        + '   And A.DEPT_CD    = B.DEPT_CD                        '
                        + '   And A.YR         = B.YR                             '
                        + '   And A.SEQ        = B.SEQ                            '
                        + '   And A.ASSET_CLS  = C.ASSET_CLS                      '
                        + '   And A.MTR_CD     = C.MTR_CD                         '
                        + '   And A.MTR_SUBCD  = C.MTR_SUBCD                      '
                        + '   And C.BUY_REQ_YN = ''Y''                            '
                        + '   And A.TOUT_CLS   = ''C''                            '
                        + '   And B.DEPT_CD    = :I_DEPT_CD                       '
                        + '   And B.TOUT_DTE between :TOUT_DTE_F and :TOUT_DTE_T  ';

    case RG_koeg.ItemIndex of
      0: begin
        QRDBText6.DataField := 'C_MTR_NM_KOR';
        CDSet_Out.SQL.Add(' Order by B_TOUT_DTE, A_SEQ , B_RECE_DEPT_CD, C_ACCT_CD, C_MTR_NM_KOR' );
      end;
      1: begin
        QRDBText6.DataField := 'C_MTR_NM_ENG2';
        CDSet_Out.SQL.Add(' Order by B_TOUT_DTE, A_SEQ , B_RECE_DEPT_CD, C_ACCT_CD, C_MTR_NM_ENG2' );
      end;
    end;

    CDSet_Out.Parameters.ParamByName('I_DEPT_CD').value  := combx_MgtDept.Text;
    CDSet_Out.Parameters.ParamByName('TOUT_DTE_F').value := FormatDateTime('YYYY-MM-DD',DTP_F.Date);
    CDSet_Out.Parameters.ParamByName('TOUT_DTE_T').value := FormatDateTime('YYYY-MM-DD',DTP_T.Date);

    CDSet_Out.Active := True;

    case rg_BackRsn.ItemIndex of
      1: CDSet_Out.Filter := 'B_BACK_RSN = ''1'' or  B_BACK_RSN = ''2''';
      2: CDSet_Out.Filter := 'B_BACK_RSN <> ''1'' and  B_BACK_RSN <> ''2''';
    end;
    CDSet_Out.Filtered := True;

    if CDSet_Out.RecordCount < 1 then begin
      MessageDlg('자료가 없습니다.!!', mtWarning, [mbOK],0);
      HideWait;
      Exit;
    end;
  end;

  HideWait;

  if TBitBtn(Sender).Name = 'Bbt_Excel' then
    begin{ 엑셀저장버튼클릭시... }
       AddTitle(GE4628R0.CDSet_Out);

       sXLS := '물품반납 명세 출력';

       PutData(GE4628R0.CDSet_Out, sXLS);
       if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
           ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );
    end
    else if TBitBtn(Sender).Name = 'Bbt_Preview' then GE4628R0.QuickRep1.PreviewModal // 미리보기 버튼 클릭...
                                          else GE4628R0.QuickRep1.Print;
  GE4628R0.Close;
end;

procedure TGE4628S0.combx_MgtDeptChange(Sender: TObject);
begin
  if combx_MgtDept.Text = '' then exit;
  with DM1 do begin
    CDSet_Eqal.Active := False;
    CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := Combx_MgtDept.Text;
    CDSet_Eqal.Active := True;
    stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
    Combx_MgtDeptnm.text  := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
  end;
  if combx_MgtDept.Text = gsPHM then RG_koeg.ItemIndex := 1
end;

procedure TGE4628S0.FormCreate(Sender: TObject);
begin
  DTP_F.Date := Date;
  DTP_T.Date := Date;
  
  // 관리부서 코드  from  관리부서별 계정과목
//  with DM1.CDSet_OnlyMgtDept do begin
  with DM1.CDSet_OnlyMgtDept do begin
    if not(Active) then Open;
    First;
    while not EOF do begin
      Combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString);
      combx_MgtDeptnm.Items.Add(FieldbyName('DEPT_NM').AsString);     // 관리부서코드
      Next;
    end;
  end;

  combx_MgtDept.Text := s_DeptCD;
  combx_MgtDeptChange(sender);
end;

procedure TGE4628S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then combx_MgtDeptChange(Sender);
end;

procedure TGE4628S0.Combx_MgtDeptnmClick(Sender: TObject);
begin
   Combx_MgtDept.itemindex := Combx_MgtDeptnm.itemindex;
   stx_MgtDeptNm.caption   := Combx_MgtDeptnm.Text;
   combx_MgtDeptChange(sender);
end;

end.
 