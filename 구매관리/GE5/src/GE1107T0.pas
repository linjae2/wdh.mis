unit GE1107T0;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   ComCtrls,
   Spin,
   StdCtrls,
   ExtCtrls,
   Buttons,
   Grids,
   DBGrids,
   ADODB,
   Dialogs;

type
   TGE1107S0 = class(TForm)
      Panel1: TPanel;
      bbtExit: TBitBtn;
      bbt_Print: TBitBtn;
      bbt_Preview: TBitBtn;
      Label1: TLabel;
      Label2: TLabel;
      Label3: TLabel;
      Label6: TLabel;
      stxRName: TStaticText;
      Bevel1: TBevel;
      rdoTitle: TRadioButton;
      rdoOut: TRadioButton;
      edtOutDte: TEdit;
      edtOut: TEdit;
      Label12: TLabel;
      rdoType: TRadioGroup;
      edtDept: TEdit;
      stxName: TStaticText;
      rdoCase: TRadioGroup;
      pnlNum: TPanel;
      Label7: TLabel;
      Label8: TLabel;
      Label9: TLabel;
      Label10: TLabel;
      Label4: TLabel;
      spnYear: TSpinEdit;
      edtSeqF: TEdit;
      stxDept: TStaticText;
      edtSeqT: TEdit;
      pnlDate: TPanel;
      Label11: TLabel;
      Label5: TLabel;
      dtpDateF: TDateTimePicker;
      dtpDateT: TDateTimePicker;
      rdoName: TRadioGroup;
      edPrintCopy: TEdit;
      UpDown1: TUpDown;
      edtRDept: TEdit;
      cbDMD_CLS: TComboBox;
      bbt_GWApprove: TBitBtn;
      procedure rdoCaseClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbtExitClick(Sender: TObject);
      procedure bbt_PreviewClick(Sender: TObject);
      procedure edtSeqFChange(Sender: TObject);
      procedure rdoTypeClick(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
      vtg: string;
      UList: TStringList;
   end;

var
   GE1107S0: TGE1107S0;

implementation

uses
   DBT3,
   GE1107B0,
   GE1107B1,
   GE1107B2,
   GeFunc,
   DBT1,
   GEgValue,
   GEWait,
   GC8000T,
   GWFuncs;

{$R *.DFM}

procedure TGE1107S0.FormCreate(Sender: TObject);
begin
   vtg := '';
   dtpDateF.Date := Date;
   dtpDateT.Date := Date;
   if s_DeptCD = gsHIT then
      edtDept.ReadOnly := False;
end;

procedure TGE1107S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE1107S0 := nil;
end;

procedure TGE1107S0.bbtExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE1107S0.rdoCaseClick(Sender: TObject);
var
   bVisible: Boolean;
begin
   bVisible := (rdoCase.ItemIndex = 0);
   pnlNum.Visible := bVisible;
   pnlDate.Visible := not (bVisible);
end;

procedure TGE1107S0.bbt_PreviewClick(Sender: TObject);
var
   sField: string;
   i: Integer;

   procedure SetParams(bTF: Boolean);
   begin
      with DM3.CDSet1107.Parameters do
         case rdoCase.ItemIndex of
            0:
               begin
                  ParamByName('DMD_CLS').Value := cbDMD_CLS.Text;
                  ParamByName('DEPT_CD').Value := stxDept.Caption;
                  ParamByName('YR').Value := IntToStr(spnYear.Value);
                  ParamByName('SEQ_F').Value := StrToIntDef(edtSeqF.Text, 0);
                  ParamByName('SEQ_T').Value := StrToIntDef(edtSeqT.Text, 0);
                  ParamByName('DTE_F').Value := '1800-01-01';
                  ParamByName('DTE_T').Value := '2500-12-31';
               end;
            1:
               begin
                  ParamByName('DMD_CLS').Value := cbDMD_CLS.Text;
                  ParamByName('DEPT_CD').Value := edtDept.Text;
                  ;
                  ParamByName('YR').Value := '%';
                  ParamByName('SEQ_F').Value := 1;
                  ParamByName('SEQ_T').Value := 99999;
                  ParamByName('DTE_F').Value := FormatDateTime('YYYY-MM-DD', dtpDateF.Date);
                  ParamByName('DTE_T').Value := FormatDateTime('YYYY-MM-DD', dtpDateT.Date);
               end;
         end;

   end;

begin
  ShowWait(1);
  try
    Application.ProcessMessages;

    //  if rdoOut.Checked then DM3.CDSet1107.ProviderName := 'EP1107'
    //                    else DM3.CDSet1107.ProviderName := 'EP1107A';
    if (rdoName.ItemIndex = 0) then
      sField := 'MtrKor'
    else
      sField := 'MtrEng';

    with DM3.CDSet1107 do begin
         Close;
         SetParams(rdoOut.Checked);
         Open;

         if (RecordCount <= 0) then
         begin
            Close;
            HideWait;
            MessageBox(Self.Handle, '해당 자료가 없습니다.',
               '물품청구 및 불출증 출력', mb_IconInformation);
            Exit;
         end;

         if Sender = bbt_GWApprove then
         begin
            if not SameText(Trim(edtSeqF.Text), Trim(edtSeqT.Text)) then
            begin
               ShowMessage('그룹웨어 결재요청은 1건씩 조회후 작업하십시오.');
               Exit;
            end;

            if rdoCase.ItemIndex > 0 then
            begin
               ShowMessage('그룹웨어 결재요청은 청구번호로 조회후 작업하십시오.');
               Exit;
            end;

            GWFuncs.ReportSend2GW('WANT', DM3.CDSet1107, 'GEREQCMT'); //  DM3.CDSet1107.SaveToFile('c:\test.xml', pfXML);
            Exit;
         end;

      end;
      {
           try
                UList := TStringList.Create;

                GC8000S := TGC8000S.Create(Application);
                GC8000S.ShowModal;
                // 결재라인을 세팅.
                for i := 0 to GC8000S.LSB_Line.Items.Count - 1 do begin
                     UList.Add(GC8000S.LSB_Line.Items[i]);
                end;

           finally
                GC8000S.Free;
           end;

      }
      case rdoType.ItemIndex of
         0:
            begin
               GE1107R0 := TGE1107R0.Create(Self);
               GE1107R0.QuickRep1.PreviewInitialState := wsMaximized;

               GE1107R0.fUList := TStringList.Create;
               {
                                   for i := 0 to UList.Count - 1 do begin
                                        GE1107R0.fUList.Add(UList.Strings[i]);
                                   end;
               }

               with GE1107R0 do
               begin
                  if vtg = 'B' then
                  begin
                     QRLabel32.Caption := '불 출 증';
                  end;
                  QRDBT3.DataField := sField;
                  QRDBT7.Enabled := rdoOut.Checked;
                  //      QRDBT8.Enabled    := rdoOut.Checked;
                  QRLabel1.Caption := edtOutDte.Text;
                  // QRDBText2.Caption := edtOutDte.Text; // 2007-08-14 조예란 (불출증에서 DATE 는 불출일자를 찍히게 해달라.)
                  QRLabel5.Caption    := edtOutDte.Text; // 2007-08-14 조예란 (불출증에서 DATE 는 불출일자를 찍히게 해달라.)
                  QRDBText2.Visible   := False;
                  QRL1.Caption        := stxName.Caption; // 청구(받는애)
                  //QRLabel3.Caption    := stxName.Caption;
                  //ReceDeptCd
                  QRL2.Caption := DM3.CDSet1107.fieldByName('ReceDept').AsString;
                  QRLabel2.Caption := '불출 번호 : ' + edtOut.Text;
                  QuickRep1.PrinterSettings.Copies := StrToIntDef(edPrintCopy.Text, 2);

                  {//의공실,원무과는 결재란을 보인다. 2005-07-08 종진실 홍종란 확인...
                  if ((Trim(DM3.CDSet1107.fieldByName('ReceDeptCd').AsString) = '22BB') or
                      (Trim(DM3.CDSet1107.fieldByName('ReceDeptCd').AsString) = '21CA')) then
                  begin
                    //QRLabel3.Enabled :=False;//True;
                    // QRShape4.Enabled :=False;// True;
                     //QRShape1.Enabled :=False;// True;
                  end
                  else
                  begin
                     //QRLabel3.Enabled := False;
                    // QRShape4.Enabled := False;
                    // QRShape1.Enabled := False;
                  end;
                  }

                  //2020.01.21 간호팀,진료메인,보건팀,이동,방사선 은 팀장으로 출력 -start
                  if (GE1107S0.stxDept.Caption ='11AM') or (GE1107S0.stxDept.Caption ='23AA') or (GE1107S0.stxDept.Caption ='17AA') or
                     (GE1107S0.stxDept.Caption ='11A0') or (GE1107S0.stxDept.Caption ='16AA') or
                     (GE1107S0.stxDept.Caption ='22BA') or (GE1107S0.stxDept.Caption ='22BB') then   // 2020.06.08 총무팀, 원무팀 추가....문정은 팀장님 요청~
                     begin
                      QRLabel40.Caption :='팀장' ;
                     end
                  else
                     begin
                      QRLabel40.Caption :='진료의' ;
                    end;
                  //2020.01.21 간호팀,진료메인,보건팀,이동,방사선 은 팀장으로 출력 -end


                  HideWait;
                  if TBitBtn(Sender).Name = 'bbt_Preview' then
                     QuickRep1.PreviewModal
                  else
                     QuickRep1.Print;
                  Free;
               end;

            end;
         1:
            begin
               GE1107R1 := TGE1107R1.Create(Self);
               with GE1107R1 do
               begin
                  if (rdoTitle.Checked) then
                  begin
                     QRLabel1.Caption := '물품청구 및 불출증 ';
                  end;
                  QRDBT3.DataField := sField;
                  QRDBT7.Enabled := rdoOut.Checked;
                  //            QRDBT8.Enabled    := rdoOut.Checked;
                  QRLabel3.Caption := edtOutDte.Text;
                  QRL1.Caption := stxName.Caption;
                  QRL2.Caption := DM3.CDSet1107.fieldByName('ReceDept').AsString;
                  QRLabel5.Caption := '불출 번호 : ' + edtOut.Text;
                  QuickRep1.PrinterSettings.Copies := StrToIntDef(edPrintCopy.Text, 2);
                  HideWait;
                  if TBitBtn(Sender).Name = 'bbt_Preview' then
                     QuickRep1.PreviewModal
                  else
                     QuickRep1.Print;
                  Free;
               end;
            end;

         2:
            begin
               GE1107R2 := TGE1107R2.Create(Self);
               with GE1107R2 do
               begin
                  if vtg = 'B' then
                  begin
                     qrlblTITLE.Caption := '불 출 증 (반납) ';
                  end;

                  QRDBT3.DataField := sField;
                  QRDBT7.Enabled := rdoOut.Checked;
                  //            QRDBT8.Enabled    := rdoOut.Checked;
                  QRLabel1.Caption := edtOutDte.Text;
                  QRL1.Caption := stxName.Caption;
                  QRL2.Caption := DM3.CDSet1107.fieldByName('ReceDept').AsString;
                  QRLabel2.Caption := '승인 번호 : ' + edtOut.Text;
                  QuickRep1.PrinterSettings.Copies := StrToIntDef(edPrintCopy.Text, 2);
                  HideWait;
                  if TBitBtn(Sender).Name = 'bbt_Preview' then
                     QuickRep1.PreviewModal
                  else
                     QuickRep1.Print;
                  Free;
               end;

            end;
      end;
      DM3.CDSet1107.Close;

   finally
      HideWait;
   end;
end;

procedure TGE1107S0.edtSeqFChange(Sender: TObject);
begin
   edtSeqT.Text := edtSeqF.Text;
end;

procedure TGE1107S0.rdoTypeClick(Sender: TObject);
begin
   cbDMD_CLS.ItemIndex := 0;
   if rdoType.ItemIndex = 2 then
      cbDMD_CLS.ItemIndex := 1;
end;

end.

