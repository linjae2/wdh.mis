unit GE4405T1;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   StdCtrls,
   ComCtrls,
   Buttons,
   ExtCtrls,
   Grids,
   DBGrids,
   Db,
   ADODB;
type
   TGE4405S1 = class(TForm)
      Panel1: TPanel;
      Bbt_Search: TBitBtn;
      ed_Seq: TEdit;
      Panel2: TPanel;
      Panel4: TPanel;
      Panel3: TPanel;
      DBGrid1: TDBGrid;
      Panel5: TPanel;
      Panel6: TPanel;
      DBGrid2: TDBGrid;
      Label4: TLabel;
      Label5: TLabel;
      Label6: TLabel;
      Label7: TLabel;
      Label8: TLabel;
      stx_SubDocNo: TStaticText;
      stx_PutinDte: TStaticText;
      stx_Vendor: TStaticText;
      stx_MtrCnt: TStaticText;
      stx_TotMony: TStaticText;
      DS_InNoQry: TDataSource;
      DS_InDetail: TDataSource;
      BitBtn1: TBitBtn;
      Label9: TLabel;
      sbt_SeqSearch: TSpeedButton;
      Label1: TLabel;
      Label2: TLabel;
      Label3: TLabel;
      dtp_DteF: TDateTimePicker;
      ed_Dept: TEdit;
      dtp_DteT: TDateTimePicker;
      stx_DeptNm: TStaticText;
      CDSet_InNoQry: TADOQuery;
      CDSet_InNoQryPUTIN_CLS: TStringField;
      CDSet_InNoQryDEPT_CD: TStringField;
      CDSet_InNoQryYR: TStringField;
      CDSet_InNoQryCaInNo: TStringField;
      CDSet_InDetail: TADOQuery;
      CDSet_InNoQrySEQ: TStringField;
      procedure Bbt_SearchClick(Sender: TObject);
      procedure DS_InNoQryDataChange(Sender: TObject; Field: TField);
      procedure CDSet_InNoQry_backupCalcFields(DataSet: TDataSet);
      procedure BitBtn1Click(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure sbt_SeqSearchClick(Sender: TObject);
      procedure ed_SeqKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure ed_DeptExit(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure FormCreate(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE4405S1: TGE4405S1;

implementation

uses DBT1, GEWait,GeFunc,DBT0;

{$R *.DFM}

procedure TGE4405S1.Bbt_SearchClick(Sender: TObject);
begin

   if ed_Dept.Text = '' then
      begin
         MessageDlg('관리부서를 입력하십시요!!', mtWarning, [mbOK], 0);
         Exit;
      end;

   ShowWait(1);
   Application.ProcessMessages;
   CDSet_InNoQry.Close;
   CDSet_InNoQry.Parameters.ParamByName('I_DEPT_CD').Value := ed_Dept.Text;
   CDSet_InNoQry.Parameters.ParamByName('PUTIN_DTE_F').Value := DateToStr(dtp_DteF.Date);
   CDSet_InNoQry.Parameters.ParamByName('PUTIN_DTE_T').Value := DateToStr(dtp_DteT.Date);
   CDSet_InNoQry.Open;
   //showmessage(inttostr(CDSet_InNoQry.RecordCount));
   HideWait;
end;

procedure TGE4405S1.DS_InNoQryDataChange(Sender: TObject; Field: TField);
var
   temp: string;
begin
   if CDSet_InNoQry.RecordCount = 0 then
      exit;

   stx_SubDocNo.Caption := '';
   stx_PutinDte.Caption := '';
   stx_Vendor.Caption := '';
   stx_MtrCnt.Caption := '';
   stx_TotMony.Caption := '0';

   temp := trim(CDSet_InNoQry.FieldByName('SEQ').AsString);

   CDSet_InDetail.Close;
   CDSet_InDetail.Parameters.ParamByName('I_PUTIN_CLS').Value := CDSet_InNoQry.FieldByName('PUTIN_CLS').AsString;
   CDSet_InDetail.Parameters.ParamByName('I_DEPT_CD').Value := CDSet_InNoQry.FieldByName('DEPT_CD').AsString;
   CDSet_InDetail.Parameters.ParamByName('I_YR').Value := CDSet_InNoQry.FieldByName('YR').AsString;
   //CDSet_InDetail.Parameters.ParamByName('I_SEQ').Value       := strtoint(CDSet_InNoQry.FieldByName('SEQ').AsString);
   CDSet_InDetail.Parameters.ParamByName('I_SEQ').Value := strtoint(temp);
   CDSet_InDetail.Open;
   //showmessage(inttostr(CDSet_InDetail.RecordCount));

   stx_SubDocNo.Caption := CDSet_InDetail.FieldByName('SUB_DOC_NO').AsString;
   stx_PutinDte.Caption := CDSet_InDetail.FieldByName('PUTIN_DTE').AsString;
   stx_Vendor.Caption := CDSet_InDetail.FieldByName('VENDOR_CD').AsString;
   stx_MtrCnt.Caption := CDSet_InDetail.FieldByName('MTR_CNT').AsString;
   stx_TotMony.Caption := FormatFloat('#,##0', CDSet_InDetail.FieldByName('TOT_MONY').AsFloat);

end;

procedure TGE4405S1.CDSet_InNoQry_backupCalcFields(DataSet: TDataSet);
begin

   with DataSet do
      begin
         FieldByName('CaInNo').Value := FieldByName('PUTIN_CLS').AsString + '-'
            + FieldByName('DEPT_CD').AsString + '-'
            + FieldByName('YR').AsString + '-'
            + FieldByName('SEQ').AsString;
      end;
end;

procedure TGE4405S1.BitBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TGE4405S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
   GE4405S1 := nil;
end;

procedure TGE4405S1.sbt_SeqSearchClick(Sender: TObject);
begin
   if CDSet_InNoQry.active = True then
      CDSet_InNoQry.Locate('SEQ', TRIM(ed_Seq.TEXT), []);

end;

procedure TGE4405S1.ed_SeqKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      sbt_SeqSearchClick(Sender);
end;

procedure TGE4405S1.ed_DeptExit(Sender: TObject);
begin
   stx_DeptNm.Caption := GetDeptNm(ed_Dept.Text);
end;

procedure TGE4405S1.FormShow(Sender: TObject);
begin
   if sDeptCd <> '' then
   begin
      ed_Dept.text := sDeptCd;
   end
   else
   begin
      ed_Dept.text := s_DeptCD;
   end;
   stx_DeptNm.Caption := GetDeptNm(ed_Dept.Text);
   dtp_DteF.Date := Date;
   dtp_DteT.Date := Date;
end;

procedure TGE4405S1.FormCreate(Sender: TObject);
begin
   //ed_Dept.Text := '11';
end;

end.
