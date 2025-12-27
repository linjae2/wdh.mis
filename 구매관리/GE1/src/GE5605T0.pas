//--------------------------------------------------------------------------------//
//  Form Id     : GE4501S0
//  Description : 재고 결산관리 계정별 물품입출고현황출력
//  Remark      : 특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 7, 2
//  AUTHOR      : 박 선 미
//--------------------------------------------------------------------------------//
unit GE5605T0;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
    Buttons, Mask, Spin, ShellAPI, ADODB;

type
    TGE5605S0 = class(TForm)
        Panel7: TPanel;
        Panel1: TPanel;
        bbt_CLose: TBitBtn;
        Label13: TLabel;
        combx_MgtDept: TComboBox;
        stx_MgtDeptNm: TStaticText;
        Label11: TLabel;
        dtp_Dte: TDateTimePicker;
        Label1: TLabel;
        Cbo_mtrcd1: TComboBox;
        Label2: TLabel;
        Cbo_mtrcd2: TComboBox;
        Label3: TLabel;
        rg1: TRadioGroup;
        bbt_Print: TBitBtn;
        Bbt_Preview: TBitBtn;
        dtp_Dte_t: TDateTimePicker;
        Label4: TLabel;
        Bbt_Excel2: TBitBtn;
        Memo1: TMemo;
        Label5: TLabel;
        RadioGroup1: TRadioGroup;
        aQuery: TADOQuery;
        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure combx_MgtDeptClick(Sender: TObject);
        procedure FormCreate(Sender: TObject);
        procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure FormShow(Sender: TObject);
        procedure rg1Click(Sender: TObject);
        procedure Bbt_PreviewClick(Sender: TObject);
        procedure bbt_CLoseClick(Sender: TObject);
        procedure FormDestroy(Sender: TObject);
        procedure FormKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure RadioGroup1Click(Sender: TObject);
    private
    { Private declarations }
        procedure WorkDeptItemList_SettingComboBox(sDept, skind: string);
    public
    { Public declarations }
    end;

var
    GE5605S0: TGE5605S0;

implementation

uses DBT1, GEFunc, GEWait, DBT0, GE5601B1;

{$R *.DFM}

//skind : 1(마약)/2(향정)

procedure TGE5605S0.WorkDeptItemList_SettingComboBox(sDept, skind: string);
begin
    with aQuery do
    begin
        Sql.Clear;
        Sql.Add('SELECT * FROM GEMTCDIT');
        Sql.Add('WHERE MGT_DEPT = :MGT_DEPT ');
        Sql.Add('  AND DRUG_MGT_CLS = :DRUG_MGT_CLS ');
        Parameters.ParamByName('MGT_DEPT').Value := sDept;
        Parameters.ParamByName('DRUG_MGT_CLS').Value := skind;
        Open;
        Cbo_mtrcd1.Clear;
        Cbo_mtrcd2.Clear;
        if RecordCount > 0 then
        begin
            First;
            while not EOF do
            begin
                Cbo_mtrcd1.Items.Add(FieldByName('MTR_CD').AsString);
                Cbo_mtrcd2.Items.Add(FieldByName('MTR_CD').AsString);
                Next;
            end;
        end;
    end;
end;

procedure TGE5605S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    DM1.CDSet_onlyMgtDept.Close;
    Action := caFree;
end;

procedure TGE5605S0.combx_MgtDeptClick(Sender: TObject);
begin
    if combx_MgtDept.Text = '' then exit;

    with DM1 do
    begin
        CDSet_Eqal.Active := False;
        CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := combx_MgtDept.Text;
        CDSet_Eqal.Active := True;
        stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
    end;

    WorkDeptItemList_SettingComboBox(combx_MgtDept.Text, IntToStr(RadioGroup1.ItemIndex));
end;

procedure TGE5605S0.FormCreate(Sender: TObject);
begin
    dtp_Dte.Date := Date;
    with DM1.CDSet_onlyMgtDept do
    begin
        if not (Active) then Open;
        First;
        while not EOF do
        begin
            combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString); // 관리부서코드
            Next;
        end;
    end;


end;

procedure TGE5605S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if key = VK_RETURN then combx_MgtDeptClick(Sender);
end;

procedure TGE5605S0.FormShow(Sender: TObject);
begin
    combx_MgtDept.ItemIndex := combx_MgtDept.Items.IndexOf(s_DeptCD);
    combx_MgtDeptClick(Sender);
end;

procedure TGE5605S0.rg1Click(Sender: TObject);
var
    year, month, day: word;
begin
    if rg1.ItemIndex = 0 then begin
        dtp_Dte.Date := Date;
        dtp_Dte_t.Visible := False;
        Label4.Visible := False;
    end
    else
    begin
        DecodeDate(Date, year, month, day);
        dtp_Dte.Date := StrToDate(IntToStr(year) + '-01-01');
        dtp_Dte_t.Date := Date;
        dtp_Dte_t.Visible := True;
        Label4.Visible := True;
    end;
end;

procedure TGE5605S0.Bbt_PreviewClick(Sender: TObject);
var
    CaSum: Real;
    sXLS: string;
    FromDte, ToDte: string;
begin
    ShowWait(1);
    Application.ProcessMessages;
    GE5601R1 := TGE5601R1.Create(Application);
    if rg1.ItemIndex = 0 then
        dtp_Dte_t.Date := dtp_Dte.Date;

    with GE5601R1 do
    begin
        if RadioGroup1.ItemIndex = 0 then
            GE5601R1.QRLabel1.Caption := '마 약 관 리 대 장(I)-약품관리카드/사용부서통계장부(마약)'
        else
            GE5601R1.QRLabel1.Caption := '향정신성의약품 관리대장(I)-약품관리카드/사용부서통계장부(향정약)';

        if rg1.ItemIndex = 0 then
        begin
            FromDte := FormatDateTime('YYYY-MM', dtp_Dte.Date) + '-01';
            ToDte := FormatDateTime('YYYY-MM', dtp_Dte.Date) + '-31';
        end
        else
        begin
            FromDte := FormatDateTime('YYYY-MM', dtp_Dte.Date) + '-01';
            ToDte := FormatDateTime('YYYY-MM', dtp_Dte_t.Date) + '-31';
        end;
        GE5601R1.setQuery(combx_MgtDept.Text
            , stx_MgtDeptNm.Caption
            //, FormatDateTime('YYYY-MM', dtp_Dte.Date)
            //, FormatDateTime('YYYY-MM', dtp_Dte_t.Date)
            , FromDte
            , ToDte
            , Cbo_mtrcd1.Text
            , Cbo_mtrcd2.Text
            , IntToStr(RadioGroup1.ItemIndex + 1));
        Memo1.Lines.Text := CDSet_InOut.SQL.Text;
    end;

    HideWait;
    if GE5601R1.CDSet_InOut.RecordCount < 1 then
    begin
        MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK], 0);
        exit;
    end;

    if TBitBtn(Sender) = Bbt_Excel2 then
    begin { 엑셀저장버튼클릭시... }
        AddTitle(GE5601R1.CDSet_InOut);
        if RadioGroup1.ItemIndex = 0 then
            sXLS := '마 약 관 리 대 장(I)-약품관리카드/사용부서통계장부(마약)'
        else
            sXLS := '향정신성의약품 관리대장(I)-약품관리카드/사용부서통계장부(향정약)';

        PutData(GE5601R1.CDSet_InOut, sXLS);
        if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
            ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW);
    end

    else if (TBitBtn(Sender) = Bbt_Preview) then
        GE5601R1.QuickRep1.PreviewModal
    else
        GE5601R1.QuickRep1.Print;

    GE5601R1.Close;
end;

procedure TGE5605S0.bbt_CLoseClick(Sender: TObject);
begin
    Close;
end;

procedure TGE5605S0.FormDestroy(Sender: TObject);
begin
    GE5605S0 := nil;
end;

procedure TGE5605S0.FormKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if Key = VK_F12 then
    begin
        if Memo1.Visible then Memo1.Visible := False
        else Memo1.Visible := True;
    end;

end;

procedure TGE5605S0.RadioGroup1Click(Sender: TObject);
begin
    WorkDeptItemList_SettingComboBox(combx_MgtDept.Text, IntToStr(RadioGroup1.ItemIndex));
end;

end.

