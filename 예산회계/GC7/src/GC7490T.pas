unit GC7490T;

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
   DBCtrls,
   Buttons,
   ExtCtrls,
   Db,
   Variants,
   ShellAPI,
   ComObj,
   Mask,
   ADODB;

type
   TGC7490S = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      BitBtn1 : TBitBtn;
      Label2 : TLabel;
      Label4 : TLabel;
      DBLCBoxCUFA : TDBLookupComboBox;
      ed_oper_f : TEdit;
      DBLCBoxOperF : TDBLookupComboBox;
      ed_mgtno_t : TEdit;
      Label3 : TLabel;
      ed_senta_f : TEdit;
      DBLCBoxSentaF : TDBLookupComboBox;
      ed_senta_t : TEdit;
      DBLCBoxSentaT : TDBLookupComboBox;
      Label6 : TLabel;
      ed_mgtno_f : TEdit;
      ed_oper_t : TEdit;
      DBLCBoxOperT : TDBLookupComboBox;
      Label8 : TLabel;
      ed_use_f : TEdit;
      DBLCBoxUseF : TDBLookupComboBox;
      ed_use_t : TEdit;
      DBLCBoxUseT : TDBLookupComboBox;
      Label1 : TLabel;
      Bbt_Print : TBitBtn;
      print : TPanel;
      Edit1 : TEdit;
      Edit2 : TEdit;
      BitBtn2 : TBitBtn;
      BitBtn3 : TBitBtn;
      Edit3 : TEdit;
      Label5 : TLabel;
      Label7 : TLabel;
      BitBtn4 : TBitBtn;
      BitBtn5 : TBitBtn;
      BitBtn6 : TBitBtn;
      BitBtn7 : TBitBtn;
      BitBtn8 : TBitBtn;
      BitBtn9 : TBitBtn;
      Btn_Excel : TBitBtn;
      CDSET1 : TADOQuery;
      CDSET1MGTNO : TStringField;
      CDSET1ASSET_SENTA_DEPT : TStringField;
      CDSET1lu_senta_nm : TStringField;
      CDSET1ASSET_OPER_DEPT : TStringField;
      CDSET1lu_oper_nm : TStringField;
      CDSET1ASSET_USE_DEPT : TStringField;
      CDSET1lu_use_nm : TStringField;
      CDSET1MODEL_NM : TStringField;
      CDSET1SZ : TStringField;
      CDSET1ACQ_DTE : TStringField;
      CDSET1ACQ_PRC : TFloatField;
      procedure BitBtn2Click(Sender : TObject);
      procedure BitBtn3Click(Sender : TObject);
      procedure BitBtn4Click(Sender : TObject);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure BitBtn7Click(Sender : TObject);
      procedure BitBtn5Click(Sender : TObject);
      procedure BitBtn8Click(Sender : TObject);
      procedure BitBtn6Click(Sender : TObject);
      procedure BitBtn9Click(Sender : TObject);
      procedure Btn_ExcelClick(Sender : TObject);
      procedure BitBtn1Click(Sender : TObject);
      procedure ed_oper_fKeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxOperFClick(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure FormShow(Sender : TObject);
      procedure ed_oper_tKeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxOperTClick(Sender : TObject);
      procedure ed_senta_fKeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxSentaFClick(Sender : TObject);
      procedure ed_senta_tKeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxSentaTClick(Sender : TObject);
      procedure ed_use_fKeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxUseFClick(Sender : TObject);
      procedure ed_use_tKeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxUseTClick(Sender : TObject);
      procedure Bbt_PrintClick(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7490S : TGC7490S;

implementation

uses GC7DMT,
   mUtils,
   GC7490T1,
   GC7103T2,
   GC7103T,
   GCCommon;

{$R *.DFM}

procedure TGC7490S.BitBtn1Click(Sender : TObject);
begin
   Close;
end;

procedure TGC7490S.DBLCBoxCUFAClick(Sender : TObject);
begin
   with GC7DMS, CDSet_ACC do
   begin
      Active := False;
      //    EP_ACC.SelectRPC.Params.ParamByName('iCOST_UNT').value
      //                                                        := DBLCBoxCUFA.KeyValue;
      active := True;

      First;

   end;
end;

procedure TGC7490S.ed_oper_fKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_oper_f then
      begin

         DBLCBoxOperF.KeyValue := Ed_oper_f.Text;
      end;

      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7490S.DBLCBoxOperFClick(Sender : TObject);
begin
   ed_oper_f.Text := DBLCBoxOperF.KeyValue;

end;

procedure TGC7490S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC7490S.FormShow(Sender : TObject);
begin
   GC7DMS.pc_CDSetCU_pro;                         // 부서코드
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;
end;

procedure TGC7490S.ed_oper_tKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_oper_t then
      begin
         DBLCBoxOperT.KeyValue := Ed_oper_t.Text;
      end;

      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7490S.DBLCBoxOperTClick(Sender : TObject);
begin
   ed_oper_t.Text := DBLCBoxOperT.KeyValue;
end;

procedure TGC7490S.ed_senta_fKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_senta_f then
      begin

         DBLCBoxSentaF.KeyValue := Ed_senta_f.Text;
      end;

      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7490S.DBLCBoxSentaFClick(Sender : TObject);
begin
   ed_senta_f.Text := DBLCBoxSentaF.KeyValue;
end;

procedure TGC7490S.ed_senta_tKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_senta_t then
      begin

         DBLCBoxSentaT.KeyValue := Ed_senta_t.Text;
      end;

      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7490S.DBLCBoxSentaTClick(Sender : TObject);
begin
   ed_senta_t.Text := DBLCBoxSentaT.KeyValue;
end;

procedure TGC7490S.ed_use_fKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_use_f then
      begin

         DBLCBoxUseF.KeyValue := Ed_use_f.Text;
      end;

      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7490S.DBLCBoxUseFClick(Sender : TObject);
begin
   ed_use_f.Text := DBLCBoxUseF.KeyValue;
end;

procedure TGC7490S.ed_use_tKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_use_t then
      begin

         DBLCBoxUseT.KeyValue := Ed_use_t.Text;
      end;

      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7490S.DBLCBoxUseTClick(Sender : TObject);
begin
   ed_use_t.Text := DBLCBoxUseT.KeyValue;
end;

procedure TGC7490S.BitBtn3Click(Sender : TObject);
begin
   print.visible := false;
end;

procedure TGC7490S.BitBtn2Click(Sender : TObject);
var
   vsenta_nm, vmgtno, vmodel_nm, vsz, voper_nm,
      vuse_nm, vacq_dte, vacq_prc : variant;
   iLp, j : Integer;
   strTemp, sDate : string;
begin
   Screen.Cursor := crHourGlass;
   CDSet1.Active := False;
   (*
     EP1.SelectRPC.Params.ParamByName('I_COST_UNT').Value  := DBLCBoxCUFA.KeyValue;

     EP1.SelectRPC.Params.ParamByName('F_MGTNO').Value := ed_mgtno_f.Text;
     EP1.SelectRPC.Params.ParamByName('T_MGTNO').Value := ed_mgtno_t.Text;

     EP1.SelectRPC.Params.ParamByName('F_ASSET_SENTA_DEPT').Value := ed_senta_f.Text;
     EP1.SelectRPC.Params.ParamByName('T_ASSET_SENTA_DEPT').Value := ed_senta_t.Text;

     EP1.SelectRPC.Params.ParamByName('F_ASSET_OPER_DEPT').Value := ed_oper_f.Text;
     EP1.SelectRPC.Params.ParamByName('T_ASSET_OPER_DEPT').Value := ed_oper_t.Text;

     EP1.SelectRPC.Params.ParamByName('F_ASSET_USE_DEPT').Value := ed_use_f.Text;
     EP1.SelectRPC.Params.ParamByName('T_ASSET_USE_DEPT').Value := ed_use_t.Text;

     CDset1.Active := True;

     vsenta_nm     := VarArrayCreate([0,CDSet1.RecordCount],VarOleStr);
     vmgtno        := VarArrayCreate([0,CDset1.RecordCount],VarOleStr);
     vmodel_nm     := VarArrayCreate([0,CDset1.RecordCount],VarOleStr);
     vsz           := VarArrayCreate([0,CDset1.RecordCount],VarOleStr);
     voper_nm      := VarArrayCreate([0,CDset1.RecordCount],VarOleStr);
     vuse_nm       := VarArrayCreate([0,CDset1.RecordCount],VarOleStr);
     vacq_dte      := VarArrayCreate([0,CDset1.RecordCount],VarOleStr);
     vacq_prc      := VarArrayCreate([0,CDset1.RecordCount],VarOleStr);

     j   := 0;
     iLp := 0;
     j   := strtoint(edit1.text) - 1;

     while Not(CDSet1.Eof) do begin
         vsenta_nm    [iLp] := CDSet1.FieldByName('lu_senta_nm').AsString;
         vmgtno       [iLp] := CDSet1.FieldByName('MGTNO').AsString;
         vmodel_nm    [iLp] := copy(CDSet1.FieldByName('MODEL_NM').AsString,1,32);
         vsz          [iLp] := CDSet1.FieldByName('SZ').AsString;
         voper_nm     [iLp] := CDSet1.FieldByName('lu_oper_nm').AsString;
         vuse_nm      [iLp] := CDSet1.FieldByName('lu_use_nm').AsString;
         sDate := CDSet1.FieldByName('ACQ_DTE').AsString;
   //      vacq_dte     [iLp] := FormatMaskText('9999-99-99;0;_', sDate);
         vacq_prc     [iLp] := formatcurr('#,##0', strtocurr(CDSet1.FieldByName('ACQ_PRC').AsString));
   (*
         if  strtoint(edit2.text) > iLp then begin
            if  iLp >= J then begin
                strTemp:= parallel_JEGO_label(
                          vartostr(vsenta_nm[iLp])
                         ,vartostr(vmgtno[iLp])
                         ,vartostr(vmodel_nm[iLp])
                         ,vartostr(vsz[iLp])
                         ,vartostr(voper_nm[iLp])
                         ,vartostr(vuse_nm[iLp])
                         ,vartostr(vacq_dte[iLp])
                         ,vartostr(vacq_prc[iLp]));

                writerawstringtoprinter('SATO CL 408',strTemp);
             end;
         end;
   *)
   (*      iLp := iLp + 1;
         //  J := J + 1;
         CDSet1.Next;
     end;
   *)
   Screen.Cursor := crDefault;

end;

procedure TGC7490S.BitBtn4Click(Sender : TObject);
begin

   Application.CreateForm(TGC7103S, GC7103S);
   GC7103S.ShowModal;
   // 인수를 받는다.
   ed_senta_f.Text := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
   DBLCBoxSentaF.KeyValue := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
   GC7103S.Close;

end;

procedure TGC7490S.BitBtn7Click(Sender : TObject);
begin
   Application.CreateForm(TGC7103S, GC7103S);
   GC7103S.ShowModal;
   // 인수를 받는다.
   ed_senta_t.Text := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
   DBLCBoxSentaT.KeyValue := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
   GC7103S.Close;
end;

procedure TGC7490S.BitBtn5Click(Sender : TObject);
begin

   Application.CreateForm(TGC7103S, GC7103S);
   GC7103S.ShowModal;
   // 인수를 받는다.

   ed_oper_f.Text := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
   DBLCBoxOperF.KeyValue := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;

   GC7103S.Close;

end;

procedure TGC7490S.BitBtn8Click(Sender : TObject);
begin
   Application.CreateForm(TGC7103S, GC7103S);
   GC7103S.ShowModal;
   // 인수를 받는다.

   ed_oper_t.Text := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
   DBLCBoxOperT.KeyValue := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;

   GC7103S.Close;

end;

procedure TGC7490S.BitBtn6Click(Sender : TObject);
begin
   Application.CreateForm(TGC7103S, GC7103S);
   GC7103S.ShowModal;
   // 인수를 받는다.
   ed_use_f.Text := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
   DBLCBoxUseF.KeyValue := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
   GC7103S.Close;

end;

procedure TGC7490S.BitBtn9Click(Sender : TObject);
begin
   Application.CreateForm(TGC7103S, GC7103S);
   GC7103S.ShowModal;
   // 인수를 받는다.
   ed_use_t.Text := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
   DBLCBoxUseT.KeyValue := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;

   GC7103S.Close;

end;

procedure TGC7490S.Btn_ExcelClick(Sender : TObject);
begin

   Screen.Cursor := crHourGlass;
   CDSet1.Active := False;
   (*
     EP1.SelectRPC.Params.ParamByName('I_COST_UNT').Value  := DBLCBoxCUFA.KeyValue;

     EP1.SelectRPC.Params.ParamByName('F_MGTNO').Value := ed_mgtno_f.Text;
     EP1.SelectRPC.Params.ParamByName('T_MGTNO').Value := ed_mgtno_t.Text;

     EP1.SelectRPC.Params.ParamByName('F_ASSET_SENTA_DEPT').Value := ed_senta_f.Text;
     EP1.SelectRPC.Params.ParamByName('T_ASSET_SENTA_DEPT').Value := ed_senta_t.Text;

     EP1.SelectRPC.Params.ParamByName('F_ASSET_OPER_DEPT').Value := ed_oper_f.Text;
     EP1.SelectRPC.Params.ParamByName('T_ASSET_OPER_DEPT').Value := ed_oper_t.Text;

     EP1.SelectRPC.Params.ParamByName('F_ASSET_USE_DEPT').Value := ed_use_f.Text;
     EP1.SelectRPC.Params.ParamByName('T_ASSET_USE_DEPT').Value := ed_use_t.Text;

     CDset1.Active := True;

     if CDSET1.RecordCount < 1 then begin
       MessageDlgTimer('자료가 없습니다.');
       Screen.Cursor := crDefault;
       exit;
     end;

     Screen.Cursor := crDefault;

     AddTitle(CDSet1);
     PutData(CDSet1, '고정자산라벨');
     if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
       ShellExecute(handle, PChar('OPEN'),PChar('고정자산라벨' + '.xls'), '','',SW_SHOW );
      *)
end;

procedure TGC7490S.Bbt_PrintClick(Sender : TObject);
var
   vsenta_nm, vmgtno, vmodel_nm, vsz, voper_nm,
      vuse_nm, vacq_dte, vacq_prc : variant;
   iLp : Integer;

   strTemp, sDate : string;
begin
   Screen.Cursor := crHourGlass;
   CDSet1.Active := False;
   (*
     EP1.SelectRPC.Params.ParamByName('I_COST_UNT').Value  := DBLCBoxCUFA.KeyValue;

     EP1.SelectRPC.Params.ParamByName('F_MGTNO').Value := ed_mgtno_f.Text;
     EP1.SelectRPC.Params.ParamByName('T_MGTNO').Value := ed_mgtno_t.Text;

     EP1.SelectRPC.Params.ParamByName('F_ASSET_SENTA_DEPT').Value := ed_senta_f.Text;
     EP1.SelectRPC.Params.ParamByName('T_ASSET_SENTA_DEPT').Value := ed_senta_t.Text;

     EP1.SelectRPC.Params.ParamByName('F_ASSET_OPER_DEPT').Value := ed_oper_f.Text;
     EP1.SelectRPC.Params.ParamByName('T_ASSET_OPER_DEPT').Value := ed_oper_t.Text;

     EP1.SelectRPC.Params.ParamByName('F_ASSET_USE_DEPT').Value := ed_use_f.Text;
     EP1.SelectRPC.Params.ParamByName('T_ASSET_USE_DEPT').Value := ed_use_t.Text;

     CDset1.Active := True;

     if CDSET1.RecordCount < 1 then begin
       MessageDlgTimer('자료가 없습니다.');
       Screen.Cursor := crDefault;
       exit;
     end;

     print.visible := true;
     edit1.Text := '1';
     edit2.Text := inttostr(CDSET1.RecordCount);
     edit3.Text := inttostr(CDSET1.RecordCount);
   *)
   Screen.Cursor := crDefault;

end;

end.
