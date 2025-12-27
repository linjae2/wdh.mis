unit GC5320T;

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
   myDialogs,
   ComCtrls,
   StdCtrls,
   Buttons,
   DBCtrls,
   ExtCtrls,
   Db,
   Grids,
   DBGrids,
   DBGridEH,
   Mask,
   ADODB;

type
   TGC5320S = class(TForm)
      pn_cond: TPanel;
      Label2: TLabel;
      Label3: TLabel;
      UpDown1: TUpDown;
      pn_job: TPanel;
      bbt_print1: TBitBtn;
      bbt_Exit: TBitBtn;
      bbt_Excel: TBitBtn;
      DS1: TDataSource;
      Panel1: TPanel;
      Label16: TLabel;
      Label14: TLabel;
      dbme_Reason: TDBMemo;
      dbme_Purpose: TDBMemo;
      Label15: TLabel;
      dbed_Comments: TDBEdit;
      ed_YR: TEdit;
      ed_Dept: TEdit;
      dblcombx_dept: TDBLookupComboBox;
      bbt_select: TBitBtn;
      CDSet1: TADOQuery;
      CDSet1FIS_YR: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1COST_NM: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1HOSPI_NM: TStringField;
      CDSet1PRIOR_SEQ: TIntegerField;
      CDSet1RNK: TStringField;
      CDSet1MED_EQUIP_NM: TStringField;
      CDSet1CUR_CD: TStringField;
      CDSet1QTY: TBCDField;
      CDSet1REQ_MONY: TBCDField;
      CDSet1ALLO_MONY: TBCDField;
      CDSet1BUY_REQ_NO: TStringField;
      CDSet1CONT_CD: TStringField;
      CDSet1REASON: TStringField;
      CDSet1PURPOSE: TStringField;
      CDSet1COMMENTS: TStringField;
      CDSet1STATUS: TStringField;
      CDSet1BUD_AGRE_NO: TStringField;
      CDSet1BUD_DTE: TStringField;
      CDSet1AGRE_QTY: TIntegerField;
      CDSet1AGRE_MONY: TBCDField;
      CDSet1MTR_NO: TStringField;
      CDSet1AUTH_QTY: TBCDField;
      CDSet1MSG_REQ_NO: TStringField;
      CDSet1ACPT_NO: TStringField;
      CDSet1CNSLT_NO: TStringField;
      CDSet1BID_NO: TStringField;
      CDSet1CONT_NO: TStringField;
      CDSet1PUTIN_NO: TStringField;
      CDSet1MGTNO: TStringField;
      Panel2: TPanel;
      DBGrid1: TDBGrid;
      procedure bbt_selectClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure bbt_ExitClick(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure CDSet1QTYSetText(Sender: TField; const Text: string);
      procedure ed_DeptChange(Sender: TObject);
      procedure dblcombx_deptClick(Sender: TObject);
      procedure bbt_print1Click(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC5320S: TGC5320S;

implementation

uses GC7DMT,
   GCCommon,
   mUtils,
   GC5320T1;

{$R *.DFM}
//------------------------------------------------------------------------------

procedure TGC5320S.bbt_selectClick(Sender: TObject);
var
   temp1: string;
begin
   ShowWait(001);
   Application.ProcessMessages;
   try
      CDSet1.Close;
      pc_EquipMent_Display(CDSet1, ed_YR.Text, Trim(ed_Dept.Text));

      SQLWriter(CDset1);

      CDSet1.open;
      if CDSet1.RecordCount <= 0 then
      begin
         MessageDlg('조회자료가 없습니다.', mtWarning, [mbOK], 0);
         HideWait;
         exit;
      end
      else
      begin
         bbt_Print1.Enabled := True;
         bbt_Excel.Enabled := True;
      end;
   finally
      HideWait;
   end;
end;

procedure TGC5320S.FormShow(Sender: TObject);
begin
   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);    // 예산구분
   GC7DMS.pc_CDSetAC_pro;                         // 계정코드 조회
   GC7DMS.pc_CDSetCU_pro;                         // 부서코드 조회
   GC7DMS.pc_CDSET_ACBUD_pro;                     // 예산계정코드

   ed_YR.Text := Copy(gSysDate, 1, 4);
   (* 사용자 LogIn 부서 Default 보여줌. *)
   ed_Dept.Text := gUserDept;
end;

procedure TGC5320S.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC5320S.bbt_ExcelClick(Sender: TObject);
begin
   CDSToExcel(CDSet1);
end;

procedure TGC5320S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC5320S := nil;
end;

procedure TGC5320S.CDSet1QTYSetText(Sender: TField; const Text: string);
begin
   if Text <> '' then
      Sender.EditMask := '#,##0'
   else
      Sender.EditMask := '';
end;

procedure TGC5320S.ed_DeptChange(Sender: TObject);
begin
   dblcombx_Dept.KeyValue := ed_Dept.Text;
end;

procedure TGC5320S.dblcombx_deptClick(Sender: TObject);
begin
   ed_Dept.Text := dblcombx_Dept.KeyValue;
end;

procedure TGC5320S.bbt_print1Click(Sender: TObject);
var
   temp1: string;
begin
   try
      ShowWait(005);
      Application.ProcessMessages;

      Application.CreateForm(TGC5320S1, GC5320S1);
      with GC5320S1 do
      begin
         CDSet1.Close;
         qrlbl_YR.Caption := ed_YR.Text;
         pc_EquipMent_Display(CDSet1, ed_YR.Text, Trim(ed_Dept.Text));

         SQLWriter(CDset1);

         CDSet1.Open;
         try
            HideWait;
            QuickRep1.Preview;
            Free;
         except
         end;
      end;
   finally
      GC5320S1 := nil;

   end;

end;

procedure TGC5320S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

end.
