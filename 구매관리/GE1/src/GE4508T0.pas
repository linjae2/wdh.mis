//--------------------------------------------------------------------------------//
//  Form Id     : GE4508S0
//  Description : 재고 결산관리 계정별 월별물품입출고현황출력
//  Remark      : 특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 7, 2
//  AUTHOR      : 박 선 미
//--------------------------------------------------------------------------------//
unit GE4508T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask,     Spin, ShellAPI;

type
  TGE4508S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    BitBtn9: TBitBtn;
    Label13: TLabel;
    combx_MgtDept: TComboBox;
    stx_MgtDeptNm: TStaticText;
    Label11: TLabel;
    dtp_Dte: TDateTimePicker;
    Label1: TLabel;
    Cbo_acct1: TComboBox;
    Label2: TLabel;
    Cbo_acct2: TComboBox;
    BitBtn1: TBitBtn;
    BitBtn3: TBitBtn;
    dtp_Dte_t: TDateTimePicker;
    Label4: TLabel;
    Bbt_Excel2: TBitBtn;
    Label3: TLabel;
    rg1: TRadioGroup;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure combx_MgtDeptClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure Cbo_acct1Change(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4508S0: TGE4508S0;

implementation

uses GE4508B0, DBT1, GEFunc, DBT0, GE4508B1, GEWait;

{$R *.DFM}
procedure TGE4508S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM1.CDSet_onlyMgtDept.Close;

   Action := caFree;
   GE4508S0 := nil;
end;

procedure TGE4508S0.BitBtn1Click(Sender: TObject);
begin
  Close;
end;

procedure TGE4508S0.combx_MgtDeptClick(Sender: TObject);
begin
   if combx_MgtDept.Text = '' then exit;

   with DM1 do
   begin
     CDSet_Eqal.Active := False;
     CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := combx_MgtDept.Text;
     CDSet_Eqal.Active := True;
     stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
   end;

    Cbo_acct1.Items.Clear;
    Cbo_acct2.Items.Clear;

    // 관리부서에 따른 계정과목을 조회한다.
    with DM1, CDSet_ACCT_CD do
    begin
      Active := False;
      Parameters.ParamByName('I_MGT_DEPT_CD').value := combx_MgtDept.Text;
      Parameters.ParamByName('I_ASSET_CLS').value   := '';  //2005-02-14      
      Active := True;
      if RecordCount <= 0 then exit;
      First;
      while not EOF do
      begin
        Cbo_acct1.Items.Add(FieldByName('ACCT_CD').AsString);
        Cbo_acct2.Items.Add(FieldByName('ACCT_CD').AsString);
        Next;
      end;
    end;

end;

procedure TGE4508S0.FormCreate(Sender: TObject);
var
   year, month, day:word;
begin

  DecodeDate(Date, year, month, day);
  dtp_Dte.Date := StrToDate(IntToStr(year) + '-01-01');

  dtp_Dte_t.Date      := Date;

  with DM1.CDSet_onlyMgtDept do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString); // 관리부서코드
      Next;
    end;
  end;

end;

procedure TGE4508S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if key = VK_RETURN then combx_MgtDeptClick(Sender);
end;

procedure TGE4508S0.FormShow(Sender: TObject);
begin
  combx_MgtDept.ItemIndex := combx_MgtDept.Items.IndexOf(s_DeptCD);
  combx_MgtDeptClick(Sender);
end;

procedure TGE4508S0.BitBtn3Click(Sender: TObject);
var CaSum : Real;
    sXLS  : String;
begin
  ShowWait(1);
  Application.ProcessMessages;
  if rg1.ItemIndex = 0 then begin
     GE4508R0 := TGE4508R0.Create(Application);

     with GE4508R0 do begin
       CDSet_InOut.Active := False;
       CDSet_InOut.SQL.Clear;
       CDSet_InOut.SQL.Text := ' select  /*+rule*/                                                   '
                             + '        substring(C.DTE,6,2)||''월''    DTE,                         '
                             + '        A.ACCT_CD                       ACCT_CD,                     '
                             + '        B.ACCT_NM                       ACCT_NM,                     '
                             + '        isnull(C.TOUT_SUM_MONY,      0) TOUT_SUM_MONY,               '
                             + '        isnull(C.PUTIN_SUM_MONY,     0) PUTIN_SUM_MONY,              '
                             + '        isnull(C.BACK_PUTIN_SUM_QTY, 0) BACK_PUTIN_SUM_QTY,          '
                             + '        isnull(C.BACK_POUT_SUM_QTY,  0) BACK_POUT_SUM_QTY,           '
                             + '        isnull(C.ADJ_SUM_MONY,       0) ADJ_SUM_MONY,                '
                             + '        convert(float,0.0)              Sum_mony,                    '
                             + '        convert(float,0.0)              End_mony,                    '
                             + '        convert(float,0.0)              basic_mony                   '
                             + ' from                                                                '
                             + '   GEMGTACT A,                                                       '
                             + '   GCCACCTT B,                                                       '
                             + '   (select                                                           '
                             + '      substring(A.DTE,1,7)       DTE,                                '
                             + '      B.ACCT_CD                  ACCT_CD,                            '
                             + '      sum(A.TOUT_SUM_MONY)       TOUT_SUM_MONY,                      '
                             + '      sum(A.PUTIN_SUM_MONY)      PUTIN_SUM_MONY,                     '
                             + '      sum(A.BACK_PUTIN_SUM_MONY) BACK_PUTIN_SUM_QTY,                 '
                             + '      sum(A.BACK_POUT_SUM_MONY)  BACK_POUT_SUM_QTY,                  '
                             + '      sum(A.ADJ_SUM_MONY)        ADJ_SUM_MONY                        '
                             + '    from GEMTSTDT A, GEMTCDIT B                                      '
                             + '    Where A.ASSET_CLS      = B.ASSET_CLS                             '
                             + '      And A.MTR_CD         = B.MTR_CD                                '
                             + '      And A.MTR_SUBCD      = B.MTR_SUBCD                             '
                             + '      And B.BUY_REQ_YN     = ''Y''                                   '
                             + '      And A.DTE between :I_DTE_F ||''-01'' and :I_DTE_T ||''-31''    '
                             + '      And B.MGT_DEPT       = :I_DEPT_CD                              '
                             + '    Group by substring(A.DTE,1,7),B.ACCT_CD                          '
                             + '   ) C                                                               '
                             + ' Where A.ACCT_CD      *=  C.ACCT_CD                                  '
                             + '   AND A.MGT_DEPT_CD   =  :I_DEPT_CD1                                '
                             + '   And A.ACCT_CD       =  B.ACCT_CD                                  '
                             + '   And A.ACCT_CD    between isnull( rtrim( :I_ACCT_CD1 ), A.ACCT_CD) '
                             + '                        and isnull( rtrim( :I_ACCT_CD2 ), A.ACCT_CD) '
                             + ' ORDER BY 2,1                                                        ';

       CDSet_InOut.Parameters.ParamByName('I_DEPT_CD').value := combx_MgtDept.Text;
       CDSet_InOut.Parameters.ParamByName('I_DEPT_CD1').value := combx_MgtDept.Text;       
       CDSet_InOut.Parameters.ParamByName('I_DTE_F').value := Copy(DateToStr(dtp_Dte.Date),1,7);
       CDSet_InOut.Parameters.ParamByName('I_DTE_T').value := Copy(DateToStr(dtp_Dte_t.Date),1,7);
       CDSet_InOut.Parameters.ParamByName('I_ACCT_CD1').value := cbo_acct1.Text;
       CDSet_InOut.Parameters.ParamByName('I_ACCT_CD2').value := cbo_acct2.Text;
       CDSet_InOut.Active := True;


       CDSet_InOut.First;

       while not(CDSet_InOut.EOF ) do begin
         CDSet_InOut.Edit;
         CDSet_InOut.Post;
         CDSet_InOut.Next;
       end;

       HideWait;
       if CDSet_InOut.RecordCount < 1 then begin
         MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
         exit;
       end;

       CDSet_InOut.Filtered := False;
       CDSet_InOut.Filter   := 'ACCT_CD LIKE ''13%'' OR ACCT_CD LIKE ''2%''';
       CDSet_InOut.Filtered := True
     end;

      if TBitBtn(Sender).Name = 'Bbt_Excel2' then
      begin{ 엑셀저장버튼클릭시... }
         AddTitle(GE4508R0.CDSet_InOut);

         sXLS := '계정별월별물품입출고현황출력';

         PutData(GE4508R0.CDSet_InOut, sXLS);
         if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
            ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );
      end
      else if (TBitBtn(Sender).Name = 'BitBtn3') then
         GE4508R0.QuickRep1.PreviewModal
      else
        GE4508R0.QuickRep1.Print;

      GE4508R0.Close;

  end
  else begin
     GE4508R1 := TGE4508R1.Create(Application);

     with GE4508R1 do begin
       CDSet_InOut.Active := False;
       CDSet_InOut.SQL.Clear;
       CDSet_InOut.SQL.Text := ' select  /*+rule*/                                                   '
                             + '        substring(C.DTE,6,2)||''월''         DTE,                    '
                             + '        isnull(SUM(C.TOUT_SUM_MONY),      0) TOUT_SUM_MONY,          '
                             + '        isnull(SUM(C.PUTIN_SUM_MONY),     0) PUTIN_SUM_MONY,         '
                             + '        isnull(SUM(C.BACK_PUTIN_SUM_QTY), 0) BACK_PUTIN_SUM_QTY,     '
                             + '        isnull(SUM(C.BACK_POUT_SUM_QTY),  0) BACK_POUT_SUM_QTY,      '
                             + '        isnull(SUM(C.ADJ_SUM_MONY),       0) ADJ_SUM_MONY            '
                             + ' from  GEMGTACT A,                                                   '
                             + '       GCCACCTT B,                                                   '
                             + '       (select                                                       '
                             + '          substring(A.DTE,1,7)       DTE,                            '
                             + '          B.ACCT_CD                  ACCT_CD,                        '
                             + '          SUM(A.TOUT_SUM_MONY)       TOUT_SUM_MONY,                  '
                             + '          SUM(A.PUTIN_SUM_MONY)      PUTIN_SUM_MONY,                 '
                             + '          SUM(A.BACK_PUTIN_SUM_MONY) BACK_PUTIN_SUM_QTY,             '
                             + '          SUM(A.BACK_POUT_SUM_MONY)  BACK_POUT_SUM_QTY,              '
                             + '          SUM(A.ADJ_SUM_MONY)        ADJ_SUM_MONY                    '
                             + '        from GEMTSTDT A, GEMTCDIT B                                  '
                             + '        Where A.ASSET_CLS      = B.ASSET_CLS                         '
                             + '          And A.MTR_CD         = B.MTR_CD                            '
                             + '          And A.MTR_SUBCD      = B.MTR_SUBCD                         '
                             + '          And B.BUY_REQ_YN     = ''Y''                               '
                             + '          And A.DTE between :I_DTE_F ||''-01'' and :I_DTE_T ||''-31'''
                             + '          And B.MGT_DEPT       = :I_DEPT_CD                          '
                             + '        Group by substring(A.DTE,1,7),B.ACCT_CD                      '
                             + '       ) C                                                           '
                             + ' Where A.ACCT_CD     = C.ACCT_CD                                     '
                             + '   AND A.MGT_DEPT_CD = :I_DEPT_CD1                                   '
                             + '   And A.ACCT_CD     = B.ACCT_CD                                     '
                             + '   And A.ACCT_CD    between isnull( rtrim( :I_ACCT_CD1 ), A.ACCT_CD) '
                             + '                        and isnull( rtrim( :I_ACCT_CD2 ), A.ACCT_CD) '
                             + ' GROUP BY substring(C.DTE,6,2)||''월''                               '
                             + ' ORDER BY 1                                                          ';

       CDSet_InOut.Parameters.ParamByName('I_DEPT_CD').value := combx_MgtDept.Text;
       CDSet_InOut.Parameters.ParamByName('I_DEPT_CD1').value := combx_MgtDept.Text;       
       CDSet_InOut.Parameters.ParamByName('I_DTE_F').value := Copy(DateToStr(dtp_Dte.Date),1,7);
       CDSet_InOut.Parameters.ParamByName('I_DTE_T').value := Copy(DateToStr(dtp_Dte_t.Date),1,7);
       CDSet_InOut.Parameters.ParamByName('I_ACCT_CD1').value := cbo_acct1.Text;
       CDSet_InOut.Parameters.ParamByName('I_ACCT_CD2').value := cbo_acct2.Text;
       CDSet_InOut.Active := True;


       CDSet_InOut.First;

       while not(CDSet_InOut.EOF ) do begin
         CDSet_InOut.Edit;
         CDSet_InOut.Post;
         CDSet_InOut.Next;
       end;

       HideWait;
       if CDSet_InOut.RecordCount < 1 then begin
         MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
         exit;
       end;

     end;

      if TBitBtn(Sender).Name = 'Bbt_Excel2' then
      begin{ 엑셀저장버튼클릭시... }
         AddTitle(GE4508R1.CDSet_InOut);

         sXLS := '월별물품입출고현황출력';

         PutData(GE4508R1.CDSet_InOut, sXLS);
         if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
            ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );
      end
      else if (TBitBtn(Sender).Name = 'BitBtn3') then
         GE4508R1.QuickRep1.PreviewModal
      else
        GE4508R1.QuickRep1.Print;

      GE4508R1.Close;
  end;
end;

procedure TGE4508S0.Cbo_acct1Change(Sender: TObject);
begin
   Cbo_acct2.TEXT := Cbo_acct1.TEXT;
end;

end.
