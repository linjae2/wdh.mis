unit GB6112T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, ComCtrls, Grids, BaseGrid, AdvGrid, Gauges,
  ImgList, NumEdit, DB, ADODB, Menus, Math, AdvObj;

type
  TGB6112S = class(TForm)
    StatusBar1: TStatusBar;
    Panel5: TPanel;
    Image1: TImage;
    Label3: TLabel;
    Label4: TLabel;
    Label2: TLabel;
    bbt_Closes: TBitBtn;
    cb_year: TComboBox;
    cb_month: TComboBox;
    bbt_Select: TBitBtn;
    bbt_Update: TBitBtn;
    Panel1: TPanel;
    sg_Grid1: TAdvStringGrid;
    Panel2: TPanel;
    Panel3: TPanel;
    pn_inpdat: TPanel;
    pn_outdat: TPanel;
    pn_jobcnt: TPanel;
    Image2: TImage;
    Label1: TLabel;
    pn_sempno: TPanel;
    pn_krname: TPanel;
    Label5: TLabel;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    sg_Grid2: TAdvStringGrid;
    ImageList1: TImageList;
    TabSheet2: TTabSheet;
    bbt_Prints: TBitBtn;
    Panel4: TPanel;
    Panel6: TPanel;
    Panel7: TPanel;
    Panel8: TPanel;
    Panel9: TPanel;
    Panel10: TPanel;
    ne_13: TNumEdit;
    ne_14: TNumEdit;
    ne_15: TNumEdit;
    ne_16: TNumEdit;
    Panel11: TPanel;
    Panel12: TPanel;
    ne_17: TNumEdit;
    Panel13: TPanel;
    ne_20: TNumEdit;
    Panel14: TPanel;
    Panel15: TPanel;
    Panel16: TPanel;
    Panel17: TPanel;
    ne_21: TNumEdit;
    ne_22: TNumEdit;
    ne_23: TNumEdit;
    ne_24: TNumEdit;
    Panel18: TPanel;
    Panel19: TPanel;
    Panel20: TPanel;
    Panel21: TPanel;
    ne_25: TNumEdit;
    ne_26: TNumEdit;
    ne_27: TNumEdit;
    ne_28: TNumEdit;
    Panel22: TPanel;
    Panel23: TPanel;
    Panel24: TPanel;
    ne_29: TNumEdit;
    ne_30: TNumEdit;
    ne_31: TNumEdit;
    Gauge1: TGauge;
    Panel26: TPanel;
    pn_resnos: TPanel;
    Panel27: TPanel;
    pn_payday: TPanel;
    pn_frdate: TPanel;
    pn_todate: TPanel;
    pn_inpdat1: TPanel;
    pn_outdat1: TPanel;
    Panel28: TPanel;
    pn_addres: TPanel;
    bbt_Update1: TBitBtn;
    rgb_prtype: TRadioGroup;
    ADOQuery1: TADOQuery;
    CDSet1: TADOQuery;
    Panel25: TPanel;
    Memo1: TMemo;
    ADOQuery2: TADOQuery;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    BitBtn1: TBitBtn;
    Jobtype_cd: TPanel;
    POSRK_CD: TPanel;
    Panel29: TPanel;
    CheckBox1: TCheckBox;
    Label6: TLabel;
    CheckBox2: TCheckBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ClosesClick(Sender: TObject);
    procedure StatusBar1DrawPanel(StatusBar: TStatusBar;
              Panel: TStatusPanel; const Rect: TRect);
    procedure FormShow(Sender: TObject);
    procedure sg_Grid1GetAlignment(Sender: TObject; ARow,
              ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure sg_Grid2GetAlignment(Sender: TObject; ARow,
              ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure sg_Grid1GetCellColor(Sender: TObject; ARow,
              ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure sg_Grid2GetCellColor(Sender: TObject; ARow,
              ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure cb_yearClick(Sender: TObject);
    procedure cb_monthClick(Sender: TObject);
    procedure bbt_SelectClick(Sender: TObject);
    procedure sg_Grid1ClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure sg_Grid2CanEditCell(Sender: TObject; ARow,
              ACol: Integer; var CanEdit: Boolean);
    procedure sg_Grid2CheckBoxClick(Sender: TObject; ACol,
              ARow: Integer; State: Boolean);
    procedure sg_Grid2GetEditorType(Sender: TObject; ACol,
              ARow: Integer; var AEditor: TEditorType);
    procedure bbt_UpdateClick(Sender: TObject);
    procedure PageControl1Change(Sender: TObject);
    procedure bbt_Update1Click(Sender: TObject);
    procedure rgb_prtypeClick(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure bbt_PrintsClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);

  private
    { Private declarations }
    iResult,iRowNum : Integer;
    procedure AdvStringGrid1_Clear_Pro;
    procedure AdvStringGrid2_Clear_Pro;
    procedure AdvStringGrid2_Select_Pro;
    procedure AdvStringGrid3_Clear_Pro;
    procedure AdvStringGrid3_Select_Pro;
    procedure Ret_Person_Selected(YYYY,MM : String);
    procedure Ret_Person_GBMOSALT_Data(ID,RET_DT : String);
    Function  Delete_GBRETDTT(ID,RET_DT,ADJMT_DT : String) : Integer;
    Function  CDSet1_Open_Procedure(ID,RET_DT,ADJMT_DT,PY_DT : String) : Integer;
    Procedure Open_GBMOSALT(ID,PY_DT,ADJMT_DT,RET_DT : String);
    Procedure Open_BNS_GBMOSALT(ID,PY_DT,ADJMT_DT,RET_DT : String);
    Function  Open_Data_F_GBRETIRT(ID,RET_DT,ADJMT_DT : String) : Integer;
    procedure CDDataSet_GB6112R_CDSet1_Open_Procedure(ID,RET_DT,ADJMT_DT : String);
    Function  F_GunTea_One_Year(ID,RET_DT,ADJMT_DT : String) : Integer;
    Function  F_Return_Bo(ID : String) : Integer;
    procedure CDDataSet_GB6220R_CDSet1_Open_Procedure(ID,ADJMT : String);
    procedure CDDataSet_GB6220R_Procedure(ID,ADJMT : String);
    procedure Procedure_Auto_GBMOSALT_Create(ID,PY_DT,ADJMT_DT,RET_DT : String);
  public
    { Public declarations }
  end;

var
  GB6112S: TGB6112S;

implementation

uses GBDMT, mUtils, comfunc, gbr_p_01 , GB6112B, GB6220B;

{$R *.dfm}


procedure TGB6112S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     GB6112S := nil;
     Action := caFree;
end;

procedure TGB6112S.bbt_ClosesClick(Sender: TObject);
begin
     Close;
end;

procedure TGB6112S.StatusBar1DrawPanel(StatusBar: TStatusBar;
          Panel: TStatusPanel; const Rect: TRect);
begin
     With StatusBar.Canvas do begin
          Font.Style := Font.Style - [fsBold];
          Case Panel.ID of
            0: Font.Color := clBlue;
            1: Font.Color := clMaroon;
          end;
          FillRect(Rect);
          TextOut(Rect.Left+2, Rect.Top+2, Panel.Text);
     end;
end;

procedure TGB6112S.FormShow(Sender: TObject);
var II : LongInt;
begin
     if GBDMS.CDSet_Sysdate.Active = False then GBDMS.CDSet_Sysdate.Active := True;
     cb_year.ItemIndex  := cb_year.Items.IndexOf(GBDMS.CDSet_Sysdate.FieldValues['SYS_Y']);
     cb_month.ItemIndex := cb_month.Items.IndexOf(GBDMS.CDSet_Sysdate.FieldValues['SYS_M']);

     Ret_Person_Selected(GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'],GBDMS.CDSet_Sysdate.FieldValues['SYS_M']);
     if Trim(sg_Grid1.Cells[2,1]) <> '' then
     Ret_Person_GBMOSALT_Data(sg_Grid1.Cells[2,1],sg_Grid1.Cells[1,1]);
     PageControl1.ActivePageIndex := 0;
     bbt_select.OnClick(bbt_select);
     if GBDMS.CDSet_Sysdate.Active = True then GBDMS.CDSet_Sysdate.Active := False;
end;

//급여데이타 select...
procedure TGB6112S.Ret_Person_GBMOSALT_Data(ID,RET_DT : String);
var
  nRow : Integer;
  FDate,RDate : String;
begin
  FDate := '';
  RDate := DeleteBar(RET_DT);
  FDate := IntToStr(StrToInt(Copy(RDate,1,4)) - 1) + Copy(RDate,5,4);
  with ADOQuery1 do
  begin
      if Trim(jobtype_cd.Caption) = '61' then
      begin
        Sql.Clear;
        Sql.Add(' SELECT A.* FROM  GBMOSALT A, (SELECT ID, MAX(PY_DT) PY_DT FROM GBMOSALT WHERE ID = ' + '''' + Trim(ID) + ''' GROUP BY ID) B ');
        Sql.Add(' WHERE  A.ID = B.ID ');
        Sql.Add('    AND (A.PY_DT >= ' + '''' + Trim(FDate)  + ''' ');
        Sql.Add('    AND A.PY_DT <= B.PY_DT ) ');
        Sql.Add('    AND A.ID = ' + '''' + Trim(ID) + ''' ');
        Sql.Add(' ORDER BY A.PY_DT DESC ');
        Open;
      end
      else
      begin
        Sql.Clear;
        Sql.Add(' SELECT * FROM  GBMOSALT ');
        Sql.Add(' WHERE (PY_DT >= ' + '''' + Trim(FDate)  + ''' ');
        Sql.Add('    AND PY_DT <= ' + '''' + Trim(RDate) + ''') ');
        Sql.Add('    AND ID = ' + '''' + Trim(ID) + ''' ');
        Sql.Add(' ORDER BY PY_DT DESC ');
        Open;
      end;
      if RecordCount > 0 then
      begin
        nRow := 1;
        sg_Grid2.BeginUpdate;
        First;
        While Not Eof do
        begin
          with sg_Grid2 do
          begin
            Cells[0,nRow] := IntTostr(nRow);
            if Trim(FieldByName('PY_CD').AsString) =  '1' then
            Cells[1,nRow] := '일반급여'
            else
            Cells[1,nRow] := '특별급여';
            Cells[2,nRow] := InsertBar(FieldByName('PY_DT').AsString);
            Cells[3,nRow] := FormatFloat('#,##0',(FieldByName('PY_T_SUM').AsInteger));
            Cells[4,nRow] := FormatFloat('#,##0',(FieldByName('BNS').AsInteger +
                                                  FieldByName('PTRAIN_MN').AsInteger +
                                                  FieldByName('SPC_BNS').AsInteger));
            Cells[5,nRow] := FormatFloat('#,##0',(FieldByName('NOREST_ALW').AsInteger));
            Cells[7,nRow] := 'N';
            AddCheckBox(6,nRow,False,False);

            Cells[8,nRow] := '';

          end;
          INC(nRow);
          sg_Grid2.RowCount := nRow;
          Next;
        end;
        sg_Grid2.EndUpdate;
      end;
  end;
  for nRow := 0 to sg_Grid2.ColCount - 1 do
  begin
      AutoSizeGridColumnSync(sg_Grid2,nRow);
  end;
end;



procedure TGB6112S.Ret_Person_Selected(YYYY,MM : String);
var
  nRow : Integer;
begin
  with ADOQuery1 do
  begin
      Sql.Clear;
      Sql.Add(' SELECT ID,NM,RET_DT,IN_HOSPI_DT,ACCU_RET_M3_MON,ADJMT_DT,JOBTYPE_CD,POSRK_CD FROM  GBRETIRT ');
      Sql.Add(' WHERE ADJMT_DT LIKE ' + '''' + Trim(YYYY) + Trim(MM) + '%'' ');
      Sql.Add(' ORDER BY ID  ');
      //Sql.Add('   AND ID = ''12053'' ');
      Open;
      if RecordCount > 0 then
      begin
        nRow := 1;
        sg_Grid1.BeginUpdate;
        First;
        While Not Eof do
        begin
          with sg_Grid1 do
          begin
            Cells[0,nRow] := IntTostr(nRow);
            Cells[1,nRow] := InsertBar(FieldByName('RET_DT').AsString);
            Cells[2,nRow] := Trim(FieldByName('ID').AsString);
            Cells[3,nRow] := Trim(FieldByName('NM').AsString);
            Cells[4,nRow] := Trim(FieldByName('IN_HOSPI_DT').AsString);
            Cells[5,nRow] := Trim(FieldByName('ACCU_RET_M3_MON').AsString);
            Cells[6,nRow] := Trim(FieldByName('ADJMT_DT').AsString);
            Cells[7,nRow] := Trim(FieldByName('JOBTYPE_CD').AsString);
            Cells[8,nRow] := Trim(FieldByName('POSRK_CD').AsString);
          end;
          INC(nRow);
          sg_Grid1.RowCount := nRow;
          Next;
        end;
        sg_Grid1.EndUpdate;
        sg_Grid1.ColWidths[4] := 0;
        sg_Grid1.ColWidths[5] := 0;
        sg_Grid1.ColWidths[6] := 0;
      end;
  end;
end;


procedure TGB6112S.AdvStringGrid1_Clear_Pro;
var I, II : Integer;
begin
     With sg_Grid1 do begin
          For I := 0 To ColCount - 1 do begin
              For II := 1 To RowCount - 1 do begin
                  Cells[I,II] := '';
              end;
          end;
          RowCount  := 3; ColCount  := 9;
          FixedCols := 0; FixedRows := 1;
     end;

     pn_sempno.Caption := '';
     pn_krname.Caption := '';
     pn_inpdat.Caption := '';
     pn_outdat.Caption := '';
     pn_jobcnt.Caption := '';
end;

procedure TGB6112S.AdvStringGrid2_Clear_Pro;
var I, II : Integer;
begin
     With sg_Grid2 do begin
          For I := 0 To ColCount - 1 do begin
              For II := 1 To RowCount - 1 do begin
                  Cells[I,II] := '';
              end;
          end;
          RowCount  := 3; ColCount  := 7;
          FixedCols := 0; FixedRows := 1;
     end;
end;

procedure TGB6112S.AdvStringGrid3_Clear_Pro;
begin
     pn_resnos.Caption := '';
     pn_addres.Caption := '';
     pn_payday.Caption := '';

     pn_frdate.Caption  := '';
     pn_todate.Caption  := '';
     pn_inpdat1.Caption := '';
     pn_outdat1.Caption := '';

end;

procedure TGB6112S.sg_Grid1GetAlignment(Sender: TObject; ARow,
          ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
     With sg_Grid1 do begin
          if (ARow in [0]) Then
              HAlign := taCenter
          else begin
              HAlign := taLeftJustify;
              if ACol in [0,1,2] Then
                 HAlign := taCenter;
          end;
     end;
end;

procedure TGB6112S.sg_Grid2GetAlignment(Sender: TObject; ARow,
          ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
     With sg_Grid2 do begin
          if (ARow in [0]) Then
              HAlign := taCenter
          else begin
              HAlign := taRightJustify;
              if ACol in [0,1,2,6] Then
                 HAlign := taCenter;
          end;
     end;
end;

procedure TGB6112S.sg_Grid1GetCellColor(Sender: TObject; ARow,
          ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
     if ARow > 0 Then begin
        if ARow Mod 2 = 0 Then
           ABrush.Color := $00F3F3F3
        else
           ABrush.Color := clWindow;
     end;
end;

procedure TGB6112S.sg_Grid2GetCellColor(Sender: TObject; ARow,
          ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
     if ARow > 0 Then begin
        if ARow Mod 2 = 0 Then
           ABrush.Color := $00F3F3F3
        else
           ABrush.Color := clWindow;
     end;
end;

procedure TGB6112S.sg_Grid2CanEditCell(Sender: TObject; ARow,
          ACol: Integer; var CanEdit: Boolean);
begin
     CanEdit := False;
     if ARow > 0 Then begin
        if ACol = 6 Then CanEdit := True;
     end;
end;

procedure TGB6112S.sg_Grid2CheckBoxClick(Sender: TObject; ACol,
          ARow: Integer; State: Boolean);
begin
     if ARow > 0 Then begin
        if State = True Then
           sg_Grid2.Cells[7,ARow] := 'Y'
        else
           sg_Grid2.Cells[7,ARow] := 'N';
     end;
end;

procedure TGB6112S.sg_Grid2GetEditorType(Sender: TObject; ACol,
          ARow: Integer; var AEditor: TEditorType);
begin
     AEditor := edNormal;
     if ARow > 0 Then begin
        if ACol = 6 Then AEditor := edCheckBox;
     end;
end;

procedure TGB6112S.cb_yearClick(Sender: TObject);
begin
     bbt_select.OnClick(bbt_select);
end;

procedure TGB6112S.cb_monthClick(Sender: TObject);
begin
     bbt_select.OnClick(bbt_select);
end;

procedure TGB6112S.rgb_prtypeClick(Sender: TObject);
begin
     bbt_select.OnClick(bbt_select);
end;

procedure TGB6112S.bbt_SelectClick(Sender: TObject);
var II : LongInt;
begin
     Screen.Cursor := crHourGlass;
     StatusBar1.Panels.Items[0].Text := '';
     StatusBar1.Panels.Items[1].Text := '';
     Statusbar1.Update;

     bbt_Prints.Enabled  := False;
     bbt_Update.Enabled  := False;
     bbt_Update1.Enabled := False;

     AdvStringGrid1_Clear_Pro;
     AdvStringGrid2_Clear_Pro;
     AdvStringGrid3_Clear_Pro;

     Ret_Person_Selected(cb_year.Text,cb_month.Text);

     if ADOQuery1.RecordCount <= 0 then begin
        StatusBar1.Panels.Items[1].Text := '▶ 조회할 자료가 없습니다...';
        Screen.Cursor := crDefault;
        Exit;
     end;


     //sg_Grid1.OnClickCell(sg_Grid1,1,1);
     StatusBar1.Panels.Items[0].Text := '▶ 검색건수 : ' +  IntToStr(ADOQuery1.RecordCount) + ' 건';
     StatusBar1.Panels.Items[1].Text := '▶ 해당 자료가 조회 되었습니다...';
     Screen.Cursor := crDefault;
end;

procedure TGB6112S.sg_Grid1ClickCell(Sender: TObject; ARow, ACol: Integer);
begin
     if ARow = 0 Then Exit;
     if sg_Grid1.Cells[1,ARow] = '' Then Exit;

     pn_sempno.Caption := sg_Grid1.Cells[2,ARow];
     pn_krname.Caption := sg_Grid1.Cells[3,ARow];
     pn_outdat.Caption := sg_Grid1.Cells[1,ARow];
     pn_inpdat.Caption := sg_Grid1.Cells[4,ARow];
     pn_jobcnt.Caption := sg_Grid1.Cells[5,ARow];
     Panel25.Caption   := sg_Grid1.Cells[6,ARow];
     Jobtype_cd.Caption  := sg_Grid1.Cells[7,ARow];
     POSRK_CD.Caption  := sg_Grid1.Cells[8,ARow];
     PageControl1.ActivePageIndex := 0;
     PageControl1.OnChange(PageControl1);
end;

procedure TGB6112S.PageControl1Change(Sender: TObject);
begin
     if PageControl1.ActivePageIndex = 0 Then
        AdvStringGrid2_Select_Pro
     else
        AdvStringGrid3_Select_Pro;
end;


procedure TGB6112S.AdvStringGrid2_Select_Pro;
var II : LongInt;
begin
     Screen.Cursor := crHourGlass;
     StatusBar1.Panels.Items[1].Text := '';
     Statusbar1.Update;

     AdvStringGrid2_Clear_Pro;
     bbt_Prints.Enabled := False;
     bbt_Update.Enabled := False;

     Ret_Person_GBMOSALT_Data(pn_sempno.Caption,pn_outdat.Caption);

     if ADOQuery1.RecordCount <= 0 then
     begin
        StatusBar1.Panels.Items[1].Text := '▶ 조회할 자료가 없습니다...[퇴직정산대상]';
        Screen.Cursor := crDefault;
        Exit;
     end;

     bbt_Update.Enabled  := True;
     bbt_Update1.Enabled := True;
     StatusBar1.Panels.Items[1].Text := '▶ 해당자료가 조회 되었습니다...[퇴직정산대상]';
     Screen.Cursor := crDefault;
end;

Function TGB6112S.Open_Data_F_GBRETIRT(ID,RET_DT,ADJMT_DT : String) : Integer;
var
   iResult : Integer;
begin
    with ADOQuery1 do
    begin
      Sql.Clear;
      Sql.Add( ' SELECT * FROM GBRETIRT ');
      Sql.Add('  WHERE ID = ' + '''' + Trim(ID) + ''' ');
      Sql.Add('    AND  RET_DT = ' + '''' + Trim(RET_DT) + ''' ');
      Sql.Add('    AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
      Open;
      if RecordCount > 0 then iResult := 1
    end;
      Result := iResult;
end;



procedure TGB6112S.AdvStringGrid3_Select_Pro;
var ws_gubuns : String;
begin
     Screen.Cursor := crHourGlass;
     StatusBar1.Panels.Items[1].Text := '';
     Statusbar1.Update;
     bbt_Prints.Enabled := False;
     bbt_Update.Enabled := False;

     AdvStringGrid3_Clear_Pro;

     iRowNum :=  Open_Data_F_GBRETIRT(Trim(pn_sempno.Caption),
                                      DeleteBar(Trim(pn_outdat.Caption)),
                                      Trim(Panel25.Caption));
     if iRowNum <= 0 then begin
        StatusBar1.Panels.Items[1].Text := '▶ 조회할 자료가 없습니다...[퇴직정산내역]';
        Screen.Cursor := crDefault;
        Exit;
     end;

     // 인사기본사항 검색 //
     //퇴직소득지급일
     pn_resnos.Caption := Copy(ADOQuery1.FieldByName('SSN').AsString,1,6) + ' - ' +
                          Copy(ADOQuery1.FieldByName('SSN').AsString,7,7);

     pn_addres.Caption := ADOQuery1.FieldByName('ADDR').AsString;

     pn_payday.Caption := Copy(ADOQuery1.FieldByName('RET_DT').AsString,1,4) + '년 ' +
                          Copy(ADOQuery1.FieldByName('RET_DT').AsString,5,2) + '월 ' +
                          Copy(ADOQuery1.FieldByName('RET_DT').AsString,7,2) + '일 ';

     pn_frdate.Caption :=  Copy(ADOQuery1.FieldByName('IN_HOSPI_DT').AsString,1,4) + '년 ' +
                           Copy(ADOQuery1.FieldByName('IN_HOSPI_DT').AsString,5,2) + '월 ' +
                           Copy(ADOQuery1.FieldByName('IN_HOSPI_DT').AsString,7,2) + '일 부터';
     pn_todate.Caption :=  Copy(ADOQuery1.FieldByName('ADJMT_DT').AsString,1,4) + '년 ' +
                           Copy(ADOQuery1.FieldByName('ADJMT_DT').AsString,5,2) + '월 ' +
                           Copy(ADOQuery1.FieldByName('ADJMT_DT').AsString,7,2) + '일 까지';

     pn_inpdat1.Caption :=  Copy(ADOQuery1.FieldByName('IN_HOSPI_DT').AsString,1,4) + '.' +
                            Copy(ADOQuery1.FieldByName('IN_HOSPI_DT').AsString,5,2) + '.' +
                            Copy(ADOQuery1.FieldByName('IN_HOSPI_DT').AsString,7,2) ;
     pn_outdat1.Caption :=   Copy(ADOQuery1.FieldByName('RET_DT').AsString,1,4) + '. ' +
                             Copy(ADOQuery1.FieldByName('RET_DT').AsString,5,2) + '. ' +
                             Copy(ADOQuery1.FieldByName('RET_DT').AsString,7,2);

     //퇴직수당
     ne_14.Value := ADOQuery1.FieldByName('RET_ALW').AsInteger;
     //퇴직보험료
     ne_15.Value := ADOQuery1.FieldByName('RINSU_MONY').AsInteger;
     //계
     ne_16.Value := ADOQuery1.FieldByName('RET_ALW').AsInteger + ADOQuery1.FieldByName('RET_MONY').AsInteger;

     //근속개월수
     ne_17.Value := ADOQuery1.FieldByName('ACCU_MON').AsInteger;
     ne_20.Value := ADOQuery1.FieldByName('ACCU_RET_M3_YR').AsInteger;
     //퇴직급여
     ne_21.Value := ADOQuery1.FieldByName('RET_ALW').AsInteger + ADOQuery1.FieldByName('RET_MONY').AsInteger;
     ne_13.Value := ADOQuery1.FieldByName('RET_MONY').AsInteger;
     //퇴직소득공제
     ne_22.Value := (ADOQuery1.FieldByName('RET_INCM_D').AsInteger);
     //소득과세표준
     ne_23.Value := (ADOQuery1.FieldByName('RET_INCM_T').AsInteger);
     //연평균과세
     ne_24.Value := (ADOQuery1.FieldByName('AVR_TAXST').AsInteger);
     //연평균산출
     ne_25.Value := (ADOQuery1.FieldByName('EXP_WORKAT').AsInteger);
     //산출세액
     ne_26.Value := (ADOQuery1.FieldByName('COMPUT_TAX').AsInteger);
     //세액공제
     ne_27.Value := (ADOQuery1.FieldByName('TAXD').AsInteger);
     //경정세액
     ne_28.Value := (ADOQuery1.FieldByName('COMPUT_TAX').AsInteger - ADOQuery1.FieldByName('TAXD').AsInteger);
     //소득세
     ne_29.Value := (ADOQuery1.FieldByName('GATAX').AsInteger);
     //주민세
     ne_30.Value := (ADOQuery1.FieldByName('RES_TAX').AsInteger);
     //계
     ne_31.Value := (ADOQuery1.FieldByName('GATAX').AsInteger + ADOQuery1.FieldByName('RES_TAX').AsInteger);

     bbt_Prints.Enabled := True;
     StatusBar1.Panels.Items[1].Text := '▶ 해당자료가 조회 되었습니다...[퇴직정산내역]';
     Screen.Cursor := crDefault;
end;

procedure TGB6112S.bbt_UpdateClick(Sender: TObject);
var
  II, JJ : LongInt;
  Pay_Month,Last_Month : String;
begin
     if MessageBox(0,'퇴직금 작업을 하시겠습니까?',
        '퇴직산정',MB_YESNO + MB_ICONQUESTION + MB_TASKMODAL)= IDNO Then begin
        StatusBar1.Panels.Items[1].Text := '▶ 퇴직금 작업이 취소 되었습니다 ...';
        Screen.Cursor := crDefault; Exit;
     end;

     Screen.Cursor := crHourGlass;
     StatusBar1.Panels.Items[1].Text := '';
     Statusbar1.Update;

     // 퇴직금 상세 내역 내역 삭제 //
     iResult := Delete_GBRETDTT(Trim(pn_sempno.Caption),
                                DeleteBar(Trim(pn_outdat.Caption)),
                                Trim(Panel25.Caption));
     if iResult < 0 then begin
        StatusBar1.Panels.Items[1].Text := '▶ 퇴직금 삭제 작업중에 에러입니다...';
        Screen.Cursor := crDefault;
        Exit;
     end;


     CDSet1_Open_Procedure(Trim(pn_sempno.Caption),
                           DeleteBar(Trim(pn_outdat.Caption)),
                           Trim(Panel25.Caption),
                           '');
                           //Copy(Trim(sg_Grid2.Cells[2,II]),1,4) + Copy(Trim(sg_Grid2.Cells[2,II]),6,2));
     for II := 1 to sg_Grid2.RowCount - 1 do
     begin
        if sg_Grid2.Cells[7,II] = 'Y' then
        begin
            // 퇴직금 상세 내역 추가..
            if CheckBox1.Checked = True then
            begin
              Procedure_Auto_GBMOSALT_Create(Trim(pn_sempno.Caption),DeleteBar(Trim(sg_Grid2.Cells[2,II])),Panel25.Caption,DeleteBar(Trim(pn_outdat.Caption)));
              Break;
            end;
            Try
              Open_GBMOSALT(Trim(pn_sempno.Caption),DeleteBar(Trim(sg_Grid2.Cells[2,II])),Panel25.Caption,DeleteBar(Trim(pn_outdat.Caption)));

              if CDSet1.Locate('ID;ADJMT_DT;RET_DT;PY_YM', VarArrayOf([Trim(pn_sempno.Caption),
                                                                       DeleteBar(Trim(pn_outdat.Caption)),
                                                                       Trim(Panel25.Caption),
                                                                       Copy(Trim(sg_Grid2.Cells[2,II]),1,4) + Copy(Trim(sg_Grid2.Cells[2,II]),6,2)]),
                                                                       [loPartialKey])  then
              begin
                if Trim(jobtype_cd.Caption) = '16' then
                Continue
                else
                CDSet1.Edit
              end
              else
                CDSet1.Append;
              CDSet1.FieldByName('ID').AsString := Trim(pn_sempno.Caption);
              CDSet1.FieldByName('ADJMT_DT').AsString := Trim(Panel25.Caption);
              CDSet1.FieldByName('RET_DT').AsString := DeleteBar(Trim(pn_outdat.Caption));
              CDSet1.FieldByName('PY_YM').AsString := Copy(Trim(sg_Grid2.Cells[2,II]),1,4) + Copy(Trim(sg_Grid2.Cells[2,II]),6,2);
              if Trim(jobtype_cd.Caption) = '61' then
              begin
                  CDSet1.FieldByName('BASIC_PY').AsInteger      := CDSet1.FieldByName('BASIC_PY').AsInteger      +  ADOQuery1.FieldByName('PTM_PTMPY').AsInteger;
              end
              else
              begin
                  CDSet1.FieldByName('BASIC_PY').AsInteger      := CDSet1.FieldByName('BASIC_PY').AsInteger      +  ADOQuery1.FieldByName('PYMT_BON').AsInteger;
              end;
//              CDSet1.FieldByName('BASIC_PY').AsInteger      := CDSet1.FieldByName('BASIC_PY').AsInteger      +  ADOQuery1.FieldByName('PYMT_BON').AsInteger;
              CDSet1.FieldByName('DUTY_ALW').AsInteger      := CDSet1.FieldByName('DUTY_ALW').AsInteger      +  ADOQuery1.FieldByName('DUTY_ALW').AsInteger;
              CDSet1.FieldByName('JOB_ALW').AsInteger       := CDSet1.FieldByName('JOB_ALW').AsInteger       +  ADOQuery1.FieldByName('JOB_ALW').AsInteger;
              CDSet1.FieldByName('TECH_ALW').AsInteger      := CDSet1.FieldByName('TECH_ALW').AsInteger      +  ADOQuery1.FieldByName('TECH_ALW').AsInteger;
              CDSet1.FieldByName('LTERM_ALW').AsInteger     := CDSet1.FieldByName('LTERM_ALW').AsInteger     +  ADOQuery1.FieldByName('LTERM_ALW').AsInteger;
              CDSet1.FieldByName('SPEC_ALW').AsInteger      := CDSet1.FieldByName('SPEC_ALW').AsInteger      +  ADOQuery1.FieldByName('SPEC_ALW').AsInteger;
              CDSet1.FieldByName('DNGR_ALW').AsInteger      := CDSet1.FieldByName('DNGR_ALW').AsInteger      +  ADOQuery1.FieldByName('DNGR_ALW').AsInteger;
              CDSet1.FieldByName('TRAF_SPRT_M').AsInteger   := CDSet1.FieldByName('TRAF_SPRT_M').AsInteger   +  ADOQuery1.FieldByName('TRAF_SPRT_M').AsInteger;
              CDSet1.FieldByName('TRT_ALW').AsInteger       := CDSet1.FieldByName('TRT_ALW').AsInteger       +  ADOQuery1.FieldByName('TRT_ALW').AsInteger;
              CDSet1.FieldByName('PRTRT_ALW').AsInteger     := CDSet1.FieldByName('PRTRT_ALW').AsInteger     +  ADOQuery1.FieldByName('PRTRT_ALW').AsInteger;
              CDSet1.FieldByName('MEAL_SPRT_M').AsInteger   := CDSet1.FieldByName('MEAL_SPRT_M').AsInteger   +  ADOQuery1.FieldByName('MEAL_SPRT_M').AsInteger;
              CDSet1.FieldByName('LVSPRT_ALW').AsInteger    := CDSet1.FieldByName('LVSPRT_ALW').AsInteger    +  ADOQuery1.FieldByName('LVSPRT_ALW').AsInteger;
              CDSet1.FieldByName('FXMN_ALW').AsInteger      := CDSet1.FieldByName('FXMN_ALW').AsInteger      +  ADOQuery1.FieldByName('FXMN_ALW').AsInteger;
              CDSet1.FieldByName('HOLI_ALW').AsInteger      := CDSet1.FieldByName('HOLI_ALW').AsInteger      +  ADOQuery1.FieldByName('HOLI_ALW').AsInteger;
              CDSet1.FieldByName('OT_ALW').AsInteger        := CDSet1.FieldByName('OT_ALW').AsInteger        +  ADOQuery1.FieldByName('OT_ALW').AsInteger;
              CDSet1.FieldByName('NGT_ALW').AsInteger       := CDSet1.FieldByName('NGT_ALW').AsInteger       +  ADOQuery1.FieldByName('NGT_ALW').AsInteger;
              CDSet1.FieldByName('MNTR_ALW').AsInteger      := CDSet1.FieldByName('MNTR_ALW').AsInteger       +  ADOQuery1.FieldByName('MNTR_ALW').AsInteger;
              CDSet1.FieldByName('AUDT_ALW').AsInteger      := CDSet1.FieldByName('AUDT_ALW').AsInteger       +  ADOQuery1.FieldByName('AUDT_ALW').AsInteger;
              CDSet1.FieldByName('NNGT_ALW').AsInteger      := CDSet1.FieldByName('NNGT_ALW').AsInteger       +  ADOQuery1.FieldByName('NNGT_ALW').AsInteger;
              CDSet1.FieldByName('COO_TRT_ALW').AsInteger   := CDSet1.FieldByName('COO_TRT_ALW').AsInteger    +  ADOQuery1.FieldByName('COO_TRT_ALW').AsInteger;
              if ((Trim(Jobtype_cd.Caption) = '16') and (F_GunTea_One_Year(Trim(pn_sempno.Caption),DeleteBar(Trim(pn_outdat.Caption)),Trim(Panel25.Caption)) > 0)) then  //전공의 보건수당
                CDSet1.FieldByName('OTH2_ALW').AsInteger      := CDSet1.FieldByName('OTH2_ALW').AsInteger       +  F_Return_Bo(Trim(pn_sempno.Caption))
              else
                CDSet1.FieldByName('OTH2_ALW').AsInteger      := CDSet1.FieldByName('OTH2_ALW').AsInteger       +  ADOQuery1.FieldByName('OTH2_ALW').AsInteger;
              CDSet1.FieldByName('DWOO_ALW').AsInteger      := CDSet1.FieldByName('DWOO_ALW').AsInteger       +  ADOQuery1.FieldByName('DWOO_ALW').AsInteger;

              CDSet1.FieldByName('PROF_RSRCH').AsInteger      := CDSet1.FieldByName('PROF_RSRCH').AsInteger   +  ADOQuery1.FieldByName('PROF_RSRCH').AsInteger;
              CDSet1.FieldByName('OTH_D_MN2').AsInteger      := CDSet1.FieldByName('OTH_D_MN2').AsInteger     +  ADOQuery1.FieldByName('OTH_D_MN2').AsInteger;


              CDSet1.FieldByName('RSRCH_ALW').AsInteger      := CDSet1.FieldByName('RSRCH_ALW').AsInteger   +  ADOQuery1.FieldByName('RSRCH_ALW').AsInteger;
              CDSet1.FieldByName('TEXT_RSRCH').AsInteger      := CDSet1.FieldByName('TEXT_RSRCH').AsInteger     +  ADOQuery1.FieldByName('TEXT_RSRCH').AsInteger;
              CDSet1.FieldByName('NT_TEACH_S').AsInteger      := CDSet1.FieldByName('NT_TEACH_S').AsInteger   +  ADOQuery1.FieldByName('NT_TEACH_S').AsInteger;

              CDSet1.FieldByName('SP_P_ALW').AsInteger      := CDSet1.FieldByName('SP_P_ALW').AsInteger   +  ADOQuery1.FieldByName('SP_P_ALW').AsInteger;
              // 업무연구수당 포함 (2007-02-07)
              CDSet1.FieldByName('UNFEE_MN').AsInteger      := CDSet1.FieldByName('UNFEE_MN').AsInteger   +  ADOQuery1.FieldByName('UNFEE_MN').AsInteger;
              // 토요진료수당 추가 2007-03-07

              CDSet1.FieldByName('EDIT_DT').AsString        := DateToStr2(NOW);
              CDSet1.FieldByName('EDIT_ID').AsString        := s_UserId;
              CDSet1.Post;
            Except
                on E: Exception  do
                begin
                end;
            end;

        end;
     end;
     Last_Month := Copy(Trim(sg_Grid2.Cells[2,1]),1,4) + Copy(Trim(sg_Grid2.Cells[2,1]),6,2);

     Open_BNS_GBMOSALT(Trim(pn_sempno.Caption),DeleteBar(Trim(sg_Grid2.Cells[2,II])),Panel25.Caption,DeleteBar(Trim(pn_outdat.Caption)));
     with ADOQuery2 do
     begin
        Sql.Clear;
        Sql.Add(' UPDATE GBRETDTT SET ');
        Sql.Add('  BNS        =    :BNS        ,');
        Sql.Add('  SPC_BNS    =    :SPC_BNS    ,');
        Sql.Add('  PTRAIN_MN  =    :PTRAIN_MN  ,');
        Sql.Add('  ATT_ALW    =    :ATT_ALW    ,');
        Sql.Add('  TVAC_BON   =    :TVAC_BON   ,');
        Sql.Add('  FX_EDU_S   =    :FX_EDU_S   ,');
        Sql.Add('  TEXT_RSRCH =    :TEXT_RSRCH ,');
        Sql.Add('  OTH1_ALW   =    :OTH1_ALW ,');
        Sql.Add('  NPEN_DCSN  =    :NPEN_DCSN  ,');
        Sql.Add('  NOREST_ALW =    :NOREST_ALW ,');
        Sql.Add('  SP_C_ALW   =    :SP_C_ALW  ');  // 업무지원비 추가 2007-02-07
        Sql.Add('  WHERE ID = ' + '''' + Trim(pn_sempno.Caption) + ''' ');
        Sql.Add('    AND  RET_DT = ' + '''' + Trim(DeleteBar(Trim(pn_outdat.Caption))) + ''' ');
        Sql.Add('    AND  ADJMT_DT = ' + '''' + Trim(Panel25.Caption) + ''' ');
        Sql.Add('    AND  PY_YM = ' + '''' + Trim(Last_Month) + ''' ');
        Parameters.ParamByName('BNS'       ).Value  :=  ADOQuery1.FieldByName('BNS').AsInteger;
        Parameters.ParamByName('SPC_BNS'   ).Value  :=  ADOQuery1.FieldByName('SPC_BNS').AsInteger;
        Parameters.ParamByName('PTRAIN_MN' ).Value  :=  ADOQuery1.FieldByName('PTRAIN_MN').AsInteger;
        Parameters.ParamByName('ATT_ALW'   ).Value  :=  ADOQuery1.FieldByName('ATT_ALW').AsInteger;
        Parameters.ParamByName('TVAC_BON'  ).Value  :=  ADOQuery1.FieldByName('TVAC_BON').AsInteger;
        Parameters.ParamByName('FX_EDU_S'  ).Value  :=  ADOQuery1.FieldByName('FX_EDU_S').AsInteger;
        Parameters.ParamByName('TEXT_RSRCH').Value  :=  ADOQuery1.FieldByName('TEXT_RSRCH').AsInteger;
        Parameters.ParamByName('OTH1_ALW' ).Value   :=  ADOQuery1.FieldByName('OTH1_ALW').AsInteger;
        Parameters.ParamByName('NPEN_DCSN' ).Value  :=  ADOQuery1.FieldByName('NPEN_DCSN').AsInteger;
        Parameters.ParamByName('NOREST_ALW').Value  :=  ADOQuery1.FieldByName('NOREST_ALW').AsInteger;

        Parameters.ParamByName('SP_C_ALW').Value  :=  ADOQuery1.FieldByName('SP_C_ALW').AsInteger;
        // 업무지원비 추가 2007-02-07
        ExecSql;
     end;

     gbr_calc01_proc(    CDSet1.FieldByName('ADJMT_DT').AsString,  {일자}
                         s_UserId,
                         CDSet1.FieldByName('ID').AsString,
                         Memo1); {처리할 개인번호 배열}
     Screen.Cursor := crDefault;
     StatusBar1.Panels.Items[1].Text := '▶ 퇴직금작업이 완료 되었습니다...';
     StatusBar1.Update;
end;


Function TGB6112S.CDSet1_Open_Procedure(ID,RET_DT,ADJMT_DT,PY_DT : String) : Integer;
var
  iResult : Integer;
begin
    iResult := -1;
      with CDSet1 do
      begin
        Sql.Clear;
        Sql.Add(' SELECT * FROM GBRETDTT ');
        Sql.Add('  WHERE ID = ' + '''' + Trim(ID) + ''' ');
        Sql.Add('    AND  RET_DT = ' + '''' + Trim(RET_DT) + ''' ');
        Sql.Add('    AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
        if Trim(PY_DT) <> '' then
        Sql.Add('    AND  PY_YM = ' + '''' + Trim(PY_DT) + ''' ');
        Open;
        if RecordCount > 0 then iResult := 1
      end;
      Result := iResult;
end;



Function TGB6112S.F_GunTea_One_Year(ID,RET_DT,ADJMT_DT : String) : Integer;
var
  iResult : Integer;
begin
  iResult := -1;
  with ADOQuery2 do
  begin
    Sql.Clear;
    Sql.Add(' SELECT ACCU_RET_M3_YR FROM GBRETIRT ');
    Sql.Add('  WHERE ID = ' + '''' + Trim(ID) + ''' ');
    Sql.Add('    AND  RET_DT = ' + '''' + Trim(RET_DT) + ''' ');
    Sql.Add('    AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
    Open;
    if Fields[0].AsInteger >= 1 then iResult := 1;
  end;
  Result := iResult;
end;

Procedure TGB6112S.Open_GBMOSALT(ID,PY_DT,ADJMT_DT,RET_DT : String);
begin
      with ADOQuery1 do
      begin
        Sql.Clear;
        if CheckBox1.Checked = False then
        //if (Trim(Jobtype_cd.Caption) <> '16') and (Trim(Jobtype_cd.Caption) <> '97') then
        begin
            Sql.Add(' SELECT *  FROM GBMOSALT ');
            Sql.Add('  WHERE ID = ' + '''' + Trim(ID) + ''' ');
            if Trim(RET_DT) <> '' then
            Sql.Add('    AND  PY_DT = ' + '''' + Trim(PY_DT) + ''' ');
        end
        else
        begin
          if (F_GunTea_One_Year(ID,RET_DT,ADJMT_DT) < 0) then
          begin
            Sql.Add(' SELECT *  FROM GBMOSALT ');
            Sql.Add('  WHERE ID = ' + '''' + Trim(ID) + ''' ');
            if Trim(RET_DT) <> '' then
            Sql.Add('    AND  PY_DT = ' + '''' + Trim(PY_DT) + ''' ');
          end
          else
          begin
            Sql.Add(' SELECT *  FROM GBMOSALT_BASIC ');
            if (Trim(Jobtype_cd.Caption) = '16') or (Trim(Jobtype_cd.Caption) = '97') then
            begin
                Sql.Add('  WHERE JOBTYPE_CD = ' + '''' + Trim(Jobtype_cd.Caption) + ''' ');
                Sql.Add('    AND POSRK_CD = ' + '''' + Trim(POSRK_CD.Caption) + ''' ');
            end;
          end;
        end;
        Open;
      end;
end;



Procedure TGB6112S.Open_BNS_GBMOSALT(ID,PY_DT,ADJMT_DT,RET_DT : String);
var
   RET_FDTE : String;
begin
      RET_FDTE := '';
      RET_FDTE := Get_Pay_Befor_Year(RET_DT);
      with ADOQuery1 do
      begin
        Sql.Clear;
        if CheckBox1.Checked = False then
        //if (Trim(Jobtype_cd.Caption) <> '16') and (Trim(Jobtype_cd.Caption) <> '97') then
        begin
          Sql.Clear;
          Sql.Add('  SELECT  SUM(BNS)   BNS,    /* 상여금     */  ');
          Sql.Add('          SUM(NOREST_ALW) NOREST_ALW,  /* 연월차수당 */  ');
          Sql.Add('          SUM(SPC_BNS)    SPC_BNS,     /* 특별상여금 */  ');
          Sql.Add('          SUM(PTRAIN_MN)  PTRAIN_MN,   /* 체력단련비 */  ');
          Sql.Add('          SUM(ATT_ALW)    ATT_ALW,     /* 정근수당   */  ');
          Sql.Add('          SUM(NPEN_DCSN)  NPEN_DCSN,   /* 대민지원   */  ');
          Sql.Add('          SUM(FX_EDU_S)   FX_EDU_S,   /* 대민지원   */  ');
//          Sql.Add('          SUM(TEXT_RSRCH) TEXT_RSRCH,  /* 대민지원   */  ');
          Sql.Add('          0               TEXT_RSRCH,  /* 교재연구비   */  '); // 2007-02-20 교재연구비는 제외해달라(인사계 신정선)
          Sql.Add('          SUM(OTH1_ALW)   OTH1_ALW,    /* 대민지원   */  ');
          Sql.Add('          SUM(TVAC_BON)   TVAC_BON,     /* 명절휴가비 */ ');
          Sql.Add('          SUM(SP_C_ALW)   SP_C_ALW     /* 업무지원비 (35,0000)*/ ');
          Sql.Add('   FROM (                 ');
          Sql.Add('  SELECT  SUM(A.BNS + INCNTIV)    BNS,    /* 상여금     */  ');
          Sql.Add('          SUM(A.NOREST_ALW)  NOREST_ALW,  /* 연월차수당 */  ');
          Sql.Add('          SUM(A.SPC_BNS)     SPC_BNS,     /* 특별상여금 */  ');
          Sql.Add('          SUM(A.PTRAIN_MN)   PTRAIN_MN,   /* 체력단련비 */  ');
          Sql.Add('          SUM(A.ATT_ALW)     ATT_ALW,     /* 정근수당   */  ');
          Sql.Add('          SUM(A.NPEN_DCSN)  NPEN_DCSN,   /* 대민지원   */  ');
          Sql.Add('          SUM(A.FX_EDU_S)   FX_EDU_S,   /* 대민지원   */  ');
//          Sql.Add('          SUM(A.TEXT_RSRCH) TEXT_RSRCH,  /* 대민지원   */  ');
          Sql.Add('          0                 TEXT_RSRCH,  /* 교재연구비   */  '); // 2007-02-20 교재연구비는 제외해달라(인사계 신정선)
          Sql.Add('          SUM(A.OTH1_ALW)   OTH1_ALW,    /* 대민지원   */  ');
          Sql.Add('          SUM(A.TVAC_BON)    TVAC_BON,     /* 명절휴가비 */ ');
          Sql.Add('          SUM(A.SP_C_ALW)   SP_C_ALW     /* 업무지원비 (35,0000)*/ ');
          Sql.Add('   FROM  GBMOSALT  A                  ');
          Sql.Add('   WHERE  A.ID       = ' + '''' + Trim(ID) + '''        ');
          if CheckBox1.Checked = False then  //if (Trim(Jobtype_cd.Caption) <> '16') and (Trim(Jobtype_cd.Caption) <> '97') then
          begin
            Sql.Add('     AND  A.PY_DT <> ''20050228''  ');
            Sql.Add('     AND  PY_DT > ' + '''' + Trim(RET_FDTE) + '''  AND PY_DT <= ' + '''' + Trim(RET_DT) + ''' ');
          end;
          Sql.Add('   GROUP BY A.ID                   ');
          if CheckBox1.Checked = False then//if (Trim(Jobtype_cd.Caption) <> '16') and (Trim(Jobtype_cd.Caption) <> '97') then
          begin
              sql.add('   UNION ALL  ');
              Sql.Add('  SELECT   0  BNS,    /* 상여금     */  ');
              Sql.Add('           0  NOREST_ALW,  /* 연월차수당 */  ');
              Sql.Add('           0  SPC_BNS,     /* 특별상여금 */  ');
              Sql.Add('           0  PTRAIN_MN,   /* 체력단련비 */  ');
              Sql.Add('           0  ATT_ALW,     /* 정근수당   */  ');
              Sql.Add('          SUM(A.NPEN_DCSN)  NPEN_DCSN,   /* 대민지원   */  ');
              Sql.Add('          SUM(A.FX_EDU_S)   FX_EDU_S,   /* 대민지원   */  ');
//              Sql.Add('          SUM(A.TEXT_RSRCH) TEXT_RSRCH,  /* 대민지원   */  ');
              Sql.Add('          0                 TEXT_RSRCH,  /* 교재연구비   */  ');  // 2007-02-20 교재연구비는 제외해달라(인사계 신정선)
              Sql.Add('          SUM(A.OTH1_ALW)   OTH1_ALW,    /* 대민지원   */  ');
              Sql.Add('          0   TVAC_BON,     /* 명절휴가비 */ ');
              Sql.Add('          0   SP_C_ALW     /* 업무지원비 (35,0000)*/ ');
              Sql.Add('   FROM  GBMOSALT  A                  ');
              Sql.Add('   WHERE  A.ID       = ' + '''' + Trim(ID) + '''        ');
              Sql.Add('     AND  A.PY_DT = ''20050228''  ');
              Sql.Add('     AND  PY_DT > ' + '''' + Trim(RET_FDTE) + '''  AND PY_DT <= ' + '''' + Trim(RET_DT) + ''' ');
              Sql.Add('   GROUP BY A.ID                   ');
          end;
          sql.add('   UNION ALL  ');
          Sql.Add('  SELECT  SUM(A.BNS)   BNS,    /* 상여금     */  ');
          Sql.Add('          0 NOREST_ALW,  /* 연월차수당 */  ');
          Sql.Add('          SUM(A.SPC_BNS)    SPC_BNS,     /* 특별상여금 */  ');
          Sql.Add('          SUM(A.PTRAIN_MN)  PTRAIN_MN,   /* 체력단련비 */  ');
          Sql.Add('          SUM(A.ATT_ALW)    ATT_ALW,     /* 정근수당   */  ');
          Sql.Add('          0  NPEN_DCSN,   /* 대민지원   */  ');
          Sql.Add('          0   FX_EDU_S,   /* 대민지원   */  ');
          Sql.Add('          0 TEXT_RSRCH,  /* 교재연구비   */  ');
          Sql.Add('          0   OTH1_ALW,    /* 대민지원   */  ');
          Sql.Add('          SUM(A.TVAC_BON)   TVAC_BON,    /* 명절휴가비 */ ');
          Sql.Add('          0   SP_C_ALW     /* 업무지원비 (35,0000)*/ ');
          Sql.Add('   FROM  GBMOSALT_BNS  A                  ');
          Sql.Add('   WHERE  A.ID       = ' + '''' + Trim(ID) + '''        ');
          Sql.Add('   GROUP BY A.ID                   ');
          if CheckBox2.Checked = True then//if (Trim(Jobtype_cd.Caption) <> '16') and (Trim(Jobtype_cd.Caption) <> '97') then
          // 직전년도 설 효도휴가비는 어떻게 될지 모른다.. 선택할수 있게 해줘야 한다.(2007-02-20 신정선 요청)
          begin
              sql.add('   UNION ALL  ');
              Sql.Add('  SELECT   0  BNS,    /* 상여금     */  ');
              Sql.Add('           0  NOREST_ALW,  /* 연월차수당 */  ');
              Sql.Add('           0  SPC_BNS,     /* 특별상여금 */  ');
              Sql.Add('           0  PTRAIN_MN,   /* 체력단련비 */  ');
              Sql.Add('           0  ATT_ALW,     /* 정근수당   */  ');
              Sql.Add('           0  NPEN_DCSN,   /* 대민지원   */  ');
              Sql.Add('           0  FX_EDU_S,   /* 대민지원   */  ');
              Sql.Add('           0  TEXT_RSRCH,  /* 교재연구비   */  ');  // 2007-02-20 교재연구비는 제외해달라(인사계 신정선)
              Sql.Add('           0  OTH1_ALW,    /* 대민지원   */  ');
              Sql.Add('           SUM(A.TVAC_BON)  TVAC_BON,     /* 명절휴가비 */ ');
              Sql.Add('           0  SP_C_ALW     /* 업무지원비 (35,0000)*/ ');
              Sql.Add('   FROM  GBMOSALT  A                  ');
              Sql.Add('   WHERE  A.ID       = ' + '''' + Trim(ID) + '''        ');
              Sql.Add('     AND  PY_DT >= ' + '''' + Copy(Trim(RET_FDTE),1,4) + '0101' + '''  AND PY_DT <= ' + '''' + Trim(RET_FDTE) + ''' ');
              Sql.Add('   GROUP BY A.ID                   ');
          end;
          Sql.Add('   ) A  ');
        end
        else
        begin
          if (F_GunTea_One_Year(ID,RET_DT,ADJMT_DT) < 0) then
          begin
              Sql.Clear;
              Sql.Add('  SELECT  SUM(BNS)   BNS,    /* 상여금     */  ');
              Sql.Add('          SUM(NOREST_ALW) NOREST_ALW,  /* 연월차수당 */  ');
              Sql.Add('          SUM(SPC_BNS)    SPC_BNS,     /* 특별상여금 */  ');
              Sql.Add('          SUM(PTRAIN_MN)  PTRAIN_MN,   /* 체력단련비 */  ');
              Sql.Add('          SUM(ATT_ALW)    ATT_ALW,     /* 정근수당   */  ');
              Sql.Add('          SUM(NPEN_DCSN)  NPEN_DCSN,   /* 대민지원   */  ');
              Sql.Add('          SUM(FX_EDU_S)   FX_EDU_S,   /* 대민지원   */  ');
//              Sql.Add('          SUM(TEXT_RSRCH) TEXT_RSRCH,  /* 대민지원   */  ');
              Sql.Add('          0               TEXT_RSRCH,  /* 교재연구비   */  ');   // 2007-02-20 교재연구비는 제외해달라(인사계 신정선)
              Sql.Add('          SUM(OTH1_ALW)   OTH1_ALW,    /* 대민지원   */  ');
              Sql.Add('          SUM(TVAC_BON)   TVAC_BON,    /* 명절휴가비 */ ');
              Sql.Add('          SUM(SP_C_ALW)   SP_C_ALW     /* 업무지원비 (35,0000)*/ ');
              Sql.Add('   FROM (                 ');
              Sql.Add('  SELECT  SUM(A.BNS + INCNTIV)    BNS,    /* 상여금     */  ');
              Sql.Add('          SUM(A.NOREST_ALW)  NOREST_ALW,  /* 연월차수당 */  ');
              Sql.Add('          SUM(A.SPC_BNS)     SPC_BNS,     /* 특별상여금 */  ');
              Sql.Add('          SUM(A.PTRAIN_MN)   PTRAIN_MN,   /* 체력단련비 */  ');
              Sql.Add('          SUM(A.ATT_ALW)     ATT_ALW,     /* 정근수당   */  ');
              Sql.Add('          SUM(A.NPEN_DCSN)  NPEN_DCSN,   /* 대민지원   */  ');
              Sql.Add('          SUM(A.FX_EDU_S)   FX_EDU_S,    /* 대민지원   */  ');
//              Sql.Add('          SUM(A.TEXT_RSRCH) TEXT_RSRCH,  /* 대민지원   */  ');
              Sql.Add('          0                 TEXT_RSRCH,  /* 교재연구비   */  ');   // 2007-02-20 교재연구비는 제외해달라(인사계 신정선)
              Sql.Add('          SUM(A.OTH1_ALW)   OTH1_ALW,    /* 대민지원   */  ');
              Sql.Add('          SUM(A.TVAC_BON)   TVAC_BON,    /* 명절휴가비 */ ');
              Sql.Add('          SUM(SP_C_ALW)     SP_C_ALW     /* 업무지원비 (35,0000)*/ ');
              Sql.Add('   FROM  GBMOSALT  A                  ');
              Sql.Add('   WHERE  A.ID       = ' + '''' + Trim(ID) + '''        ');
              if (Trim(Jobtype_cd.Caption) <> '16') and (Trim(Jobtype_cd.Caption) <> '97') then
              begin
                Sql.Add('     AND  A.PY_DT <> ''20050228''  ');
                Sql.Add('     AND  PY_DT > ' + '''' + Trim(RET_FDTE) + '''  AND PY_DT <= ' + '''' + Trim(RET_DT) + ''' ');
              end;
              Sql.Add('   GROUP BY A.ID                   ');
              if (Trim(Jobtype_cd.Caption) <> '16') and (Trim(Jobtype_cd.Caption) <> '97') then
              begin
                  sql.add('   UNION ALL  ');
                  Sql.Add('  SELECT   0  BNS,    /* 상여금     */  ');
                  Sql.Add('           0  NOREST_ALW,  /* 연월차수당 */  ');
                  Sql.Add('           0  SPC_BNS,     /* 특별상여금 */  ');
                  Sql.Add('           0  PTRAIN_MN,   /* 체력단련비 */  ');
                  Sql.Add('           0  ATT_ALW,     /* 정근수당   */  ');
                  Sql.Add('          SUM(A.NPEN_DCSN)  NPEN_DCSN,   /* 대민지원   */  ');
                  Sql.Add('          SUM(A.FX_EDU_S)   FX_EDU_S,   /* 대민지원   */  ');
//                  Sql.Add('          SUM(A.TEXT_RSRCH) TEXT_RSRCH,  /* 대민지원   */  ');
                  Sql.Add('          0                 TEXT_RSRCH,  /* 교재연구비   */  '); // 2007-02-20 교재연구비는 제외해달라(인사계 신정선)
                  Sql.Add('          SUM(A.OTH1_ALW)   OTH1_ALW,    /* 대민지원   */  ');
                  Sql.Add('          0   TVAC_BON,    /* 명절휴가비 */ ');
                  Sql.Add('          0   SP_C_ALW     /* 업무지원비 (35,0000)*/ ');
                  Sql.Add('   FROM  GBMOSALT  A                  ');
                  Sql.Add('   WHERE  A.ID       = ' + '''' + Trim(ID) + '''        ');
                  Sql.Add('     AND  A.PY_DT = ''20050228''  ');
                  Sql.Add('   GROUP BY A.ID                   ');
              end;
              sql.add('   UNION ALL  ');
              Sql.Add('  SELECT  SUM(A.BNS)   BNS,    /* 상여금     */  ');
              Sql.Add('          0 NOREST_ALW,  /* 연월차수당 */  ');
              Sql.Add('          SUM(A.SPC_BNS)    SPC_BNS,     /* 특별상여금 */  ');
              Sql.Add('          SUM(A.PTRAIN_MN)  PTRAIN_MN,   /* 체력단련비 */  ');
              Sql.Add('          SUM(A.ATT_ALW)    ATT_ALW,     /* 정근수당   */  ');
              Sql.Add('          0  NPEN_DCSN,   /* 대민지원   */  ');
              Sql.Add('          0   FX_EDU_S,   /* 대민지원   */  ');
              Sql.Add('          0 TEXT_RSRCH,  /* 교재연구비   */  ');
              Sql.Add('          0   OTH1_ALW,    /* 대민지원   */  ');
              Sql.Add('          SUM(A.TVAC_BON)   TVAC_BON,    /* 명절휴가비 */ ');
              Sql.Add('          0   SP_C_ALW     /* 업무지원비 (35,0000)*/ ');
              Sql.Add('   FROM  GBMOSALT_BNS  A                  ');
              Sql.Add('   WHERE  A.ID       = ' + '''' + Trim(ID) + '''        ');
              Sql.Add('   GROUP BY A.ID                   ');
              Sql.Add('   ) A  ');
          end
          else
          begin
            Sql.Add(' SELECT SUM(PYMT_BON    )  PYMT_BON    ,      ');
            Sql.Add('        SUM(TRT_ALW     )  TRT_ALW     ,      ');
            Sql.Add('        SUM(PRTRT_ALW   )  PRTRT_ALW   ,      ');
            Sql.Add('        SUM(DNGR_ALW    )  DNGR_ALW    ,      ');
            Sql.Add('        SUM(MEAL_SPRT_M )  MEAL_SPRT_M ,      ');
            Sql.Add('        SUM(LVSPRT_ALW  )  LVSPRT_ALW  ,      ');
            Sql.Add('        SUM(TECH_ALW    )  TECH_ALW    ,      ');
            Sql.Add(' 	     SUM(MNTR_ALW    )  MNTR_ALW    ,      ');
            Sql.Add('        SUM(TRAF_SPRT_M )  TRAF_SPRT_M ,      ');
            Sql.Add('        SUM(BNS         )  BNS         ,      ');
            Sql.Add('        SUM(SPC_BNS     )  SPC_BNS     ,      ');
            Sql.Add('        SUM(ATT_ALW     )  ATT_ALW     ,      ');
            Sql.Add('        SUM(TVAC_BON    )  TVAC_BON    ,      ');
            Sql.Add('        SUM(PTRAIN_MN   )  PTRAIN_MN   ,      ');
            Sql.Add('        SUM(OTH1_ALW    )  OTH1_ALW    ,      ');
            Sql.Add('        SUM(FX_EDU_S    )  FX_EDU_S    ,      ');
//            Sql.Add('        SUM(TEXT_RSRCH  )  TEXT_RSRCH  ,      ');
            Sql.Add('        0                  TEXT_RSRCH  ,      '); // 2007-02-20 교재연구비는 제외해달라(인사계 신정선)
            Sql.Add('        SUM(NPEN_DCSN   )  NPEN_DCSN   ,   /* 대민지원   */  ');
            Sql.Add('        SUM(NOREST_ALW  )  NOREST_ALW  ,      ');
            Sql.Add('        SUM(SP_C_ALW    )  SP_C_ALW     /* 업무지원비 (35,0000)*/ ');
            Sql.Add('   FROM (                      ');
            Sql.Add(' SELECT SUM(ISNULL(PYMT_BON    ,0))  PYMT_BON            ,');
            Sql.Add('        SUM(ISNULL(TRT_ALW     ,0))  TRT_ALW             ,');
            Sql.Add('        SUM(ISNULL(PRTRT_ALW   ,0))  PRTRT_ALW           ,');
            Sql.Add('        SUM(ISNULL(DNGR_ALW    ,0))  DNGR_ALW            ,');
            Sql.Add('        SUM(ISNULL(MEAL_SPRT_M ,0))  MEAL_SPRT_M         ,');
            Sql.Add('        SUM(ISNULL(LVSPRT_ALW  ,0))  LVSPRT_ALW          ,');
            Sql.Add('        SUM(ISNULL(TECH_ALW    ,0))  TECH_ALW            ,');
            Sql.Add(' 	     SUM(ISNULL(MNTR_ALW    ,0))  MNTR_ALW            ,');
            Sql.Add('        SUM(ISNULL(TRAF_SPRT_M ,0))  TRAF_SPRT_M         ,');
            Sql.Add('        SUM(ISNULL(BNS         ,0))  BNS                 ,');
            Sql.Add('        SUM(ISNULL(SPC_BNS     ,0))  SPC_BNS             ,');
            Sql.Add('        SUM(ISNULL(ATT_ALW     ,0))  ATT_ALW             ,');
            Sql.Add('        SUM(ISNULL(TVAC_BON    ,0))  TVAC_BON            ,');
            Sql.Add('        SUM(ISNULL(PTRAIN_MN   ,0))  PTRAIN_MN           ,');
            Sql.Add('        SUM(ISNULL(OTH1_ALW    ,0))  OTH1_ALW            ,');
            Sql.Add('        0                            FX_EDU_S           ,');
            Sql.Add('        0                            TEXT_RSRCH    ,      ');
            Sql.Add('        0                            NPEN_DCSN   ,   /* 대민지원   */  ');
            Sql.Add('        0                            NOREST_ALW  ,         ');
            Sql.Add('        SUM(ISNULL(SP_C_ALW    ,0))  SP_C_ALW     /* 업무지원비 (35,0000)*/ ');
            Sql.Add('        FROM GBMOSALT_BASIC    ');
            if (Trim(Jobtype_cd.Caption) <> '') then
            begin
              Sql.Add('  WHERE JOBTYPE_CD = ' + '''' + Trim(Jobtype_cd.Caption) + ''' ');
              Sql.Add('    AND POSRK_CD = ' + '''' + Trim(POSRK_CD.Caption) + ''' ');
            end;
            Sql.Add(' UNION ALL                     ');
            Sql.Add(' SELECT 0   PYMT_BON,         ');
            Sql.Add('        0   TRT_ALW,          ');
            Sql.Add('        0   PRTRT_ALW,        ');
            Sql.Add('        0   DNGR_ALW,         ');
            Sql.Add('        0   MEAL_SPRT_M,      ');
            Sql.Add('        0   LVSPRT_ALW,       ');
            Sql.Add('        0   TECH_ALW,         ');
            Sql.Add(' 	     0   MNTR_ALW,         ');
            Sql.Add('        0   TRAF_SPRT_M,      ');
            Sql.Add('        0   BNS,              ');
            Sql.Add('        0   SPC_BNS,          ');
            Sql.Add('        0   ATT_ALW,          ');
            Sql.Add('        0   TVAC_BON,         ');
            Sql.Add('        0   PTRAIN_MN,        ');
            Sql.Add('        0   OTH1_ALW,         ');
            Sql.Add('        0   FX_EDU_S,         ');
            Sql.Add('        0   TEXT_RSRCH    ,   ');
            Sql.Add('        0   NPEN_DCSN   ,     ');
            Sql.Add('        SUM(ISNULL(NOREST_ALW,0)) NOREST_ALW, ');
            Sql.Add('        0                  SP_C_ALW     /* 업무지원비 (35,0000)*/ ');
            Sql.Add('   FROM  GBMOSALT                    ');
            Sql.Add('   WHERE  ID       = ' + '''' + Trim(ID) + '''        ');
            Sql.Add('     AND  PY_DT > ' + '''' + Trim(RET_FDTE) + '''  AND PY_DT <= ' + '''' + Trim(RET_DT) + ''' ');
            Sql.Add('   GROUP BY ID   ) A                ');
          end;
        end;
        Memo1.text := ADOQuery1.Sql.Text;
        Open;
      end;
end;




Function TGB6112S.Delete_GBRETDTT(ID,RET_DT,ADJMT_DT : String) : Integer;
var
  iResult : Integer;
begin
  iResult := 0;
  Try
      with ADOQuery1 do
      begin
        Sql.Clear;
        Sql.Add(' DELETE FROM GBRETDTT ');
        Sql.Add('  WHERE ID = ' + '''' + Trim(ID) + ''' ');
        Sql.Add('    AND  RET_DT = ' + '''' + Trim(RET_DT) + ''' ');
        Sql.Add('    AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
        ExecSql;
      end;
  Except
   on E: Exception  do begin
      iResult := -1;
   end;
  end;
  Result := iResult;
end;

procedure TGB6112S.bbt_Update1Click(Sender: TObject);
var II, JJ : LongInt;
begin
     if MessageBox(0,'퇴직정산 작업을 하시겠습니까?',
        '퇴직정산',MB_YESNO + MB_ICONQUESTION + MB_TASKMODAL)= IDNO Then begin
        StatusBar1.Panels.Items[1].Text := '▶ 퇴직정산 작업이 취소 되었습니다 ...';
        Screen.Cursor := crDefault; Exit;
     end;

     Screen.Cursor := crHourGlass;
     StatusBar1.Panels.Items[1].Text := '';
     Statusbar1.Update;

     StatusBar1.Panels.Items[1].Text := '▶ 퇴직정산작업이 완료 되었습니다...';
     Screen.Cursor := crDefault;
end;

procedure TGB6112S.CDDataSet_GB6112R_CDSet1_Open_Procedure(ID,RET_DT,ADJMT_DT : String);
begin
  with ADOQuery2 do
  begin
    Sql.Clear;
    Sql.Add('SELECT A.*, B.ADDR_ZIP, B.ADDR1, B.ADDR2 FROM GBRETIRT A, GBYRADJMT B,                      ');
    Sql.Add('      (SELECT MAX(ADJMT_DT) ADJMT_DT FROM GBYRADJMT WHERE ID = ' + '''' + Trim(ID) + ''' ) C ');
    Sql.Add(' WHERE A.ID = ' + '''' + Trim(ID) + ''' ');
    Sql.Add('   AND A.ID = B.ID ');
    Sql.Add('   AND A.RET_DT = ' + '''' + Trim(RET_DT) + ''' ');
    Sql.Add('   AND A.ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
    Sql.Add('   AND B.ADJMT_DT = C.ADJMT_DT   ');
    Open;
  end;
end;


procedure TGB6112S.N2Click(Sender: TObject);
begin
          GB6112R := TGB6112R.Create(Application);
          GB6112R.QuickRep1.PreviewInitialState := wsMaximized;

          CDDataSet_GB6112R_CDSet1_Open_Procedure(Trim(pn_sempno.Caption),
                                                  DeleteBar(Trim(pn_outdat.Caption)),
                                                  Trim(Panel25.Caption));
          if ADOQuery2.RecordCount < 1 then
          begin
               ShowMessage('자료가 없습니다.');
               GB6112R.Close;
               Exit;
          end;

          with GB6112R do
          begin
            QRLabel46.Caption := ADOQuery2.FieldByName('ID').AsString;
            h_krname.Caption := ADOQuery2.FieldByName('NM').AsString;
            h_resnos.Caption := Copy(ADOQuery2.FieldByName('SSN').AsString, 1, 6) + '-' + Copy(ADOQuery2.FieldByName('SSN').AsString, 7, 7);
            h_paddrs.Caption := ADOQuery2.FieldByName('ADDR1').AsString + ' ' + ADOQuery2.FieldByName('ADDR2').AsString;
//            h_frdate.Caption := StrToGuString(ADOQuery2.FieldByName('IN_HOSPI_DT').AsString, ADOQuery2.FieldByName('RET_DT').AsString);
            if Copy(ADOQuery2.FieldByName('RET_DT').AsString, 1, 4) + '0101' > ADOQuery2.FieldByName('IN_HOSPI_DT').AsString then
            begin
               h_frdate.Caption := Copy(ADOQuery2.FieldByName('RET_DT').AsString, 1, 4) + '년 ' + '01월 ' + '01일 부터   ' +
                                   Copy(ADOQuery2.FieldByName('RET_DT').AsString, 1, 4) + '년 ' +
                                   Copy(ADOQuery2.FieldByName('RET_DT').AsString, 5, 2) + '월 ' +
                                   Copy(ADOQuery2.FieldByName('RET_DT').AsString, 7, 2) + '일 까지';
            end
            else
            begin
               h_frdate.Caption := Copy(ADOQuery2.FieldByName('IN_HOSPI_DT').AsString, 1, 4) + '년 ' +
                                   Copy(ADOQuery2.FieldByName('IN_HOSPI_DT').AsString, 5, 2) + '월 ' +
                                   Copy(ADOQuery2.FieldByName('IN_HOSPI_DT').AsString, 7, 4) + '일 부터   ' +
                                   Copy(ADOQuery2.FieldByName('RET_DT').AsString, 1, 4) + '년 ' +
                                   Copy(ADOQuery2.FieldByName('RET_DT').AsString, 5, 2) + '월 ' +
                                   Copy(ADOQuery2.FieldByName('RET_DT').AsString, 7, 2) + '일 까지';
            end;
            h_113.Caption      := FormatFloat('#,##0',(RoundTo(ADOQuery2.FieldByName('RET_ALW').AsInteger, 1) + RoundTo(ADOQuery2.FieldByName('RET_MONY').AsInteger, 1)));
            h_143.Caption      := h_113.Caption;
            h_t13.Caption  := h_113.Caption;
            h_tt.Caption  := h_113.Caption;
            h_inpdat1.Caption := StrToGuString1(ADOQuery2.FieldByName('IN_HOSPI_DT').AsString);
            h_outdat1.Caption := StrToGuString1(ADOQuery2.FieldByName('RET_DT').AsString);
            h_jobcnt1.Caption := ADOQuery2.FieldByName('ACCU_MON').AsString;
            h_yercnt.Caption := ADOQuery2.FieldByName('ACCU_RET_M3_YR').AsString;
            h_jobcnt2.Caption := '';
            h_jobcnt3.Caption := '';

//            h_21.Caption    := FormatFloat('#,##0',ADOQuery2.FieldByName('RET_ALW').AsInteger + ADOQuery2.FieldByName('RET_MONY').AsInteger);
            h_21.Caption    := FormatFloat('#,##0',(RoundTo(ADOQuery2.FieldByName('RET_ALW').AsInteger, 1) + RoundTo(ADOQuery2.FieldByName('RET_MONY').AsInteger, 1)));
            h_22.Caption    := FormatFloat('#,##0',ADOQuery2.FieldByName('RET_INCM_D').AsInteger);
            h_23.Caption    := FormatFloat('#,##0',ADOQuery2.FieldByName('RET_INCM_T').AsInteger);
            h_24.Caption    := FormatFloat('#,##0',ADOQuery2.FieldByName('AVR_TAXST').AsInteger);
            h_25.Caption    := FormatFloat('#,##0',ADOQuery2.FieldByName('EXP_WORKAT').AsInteger);

            h_26.Caption    := FormatFloat('#,##0',ADOQuery2.FieldByName('COMPUT_TAX').AsInteger);
            h_28.Caption    := FormatFloat('#,##0',(ADOQuery1.FieldByName('COMPUT_TAX').AsInteger - ADOQuery1.FieldByName('TAXD').AsInteger));
            h_291.Caption    := FormatFloat('#,##0',ADOQuery2.FieldByName('GATAX').AsInteger);
            h_292.Caption    := FormatFloat('#,##0',ADOQuery2.FieldByName('RES_TAX').AsInteger);
            //h_294.Caption    := FormatFloat('#,##0',ADOQuery2.FieldByName('RES_TAX').AsInteger + ADOQuery2.FieldByName('GATAX').AsInteger);

            h_311.Caption    := FormatFloat('#,##0',ADOQuery2.FieldByName('GATAX').AsInteger);
            h_312.Caption    := FormatFloat('#,##0',ADOQuery2.FieldByName('RES_TAX').AsInteger);
            h_314.Caption    := FormatFloat('#,##0',ADOQuery2.FieldByName('RES_TAX').AsInteger + ADOQuery2.FieldByName('GATAX').AsInteger);
            GBDMS.CDSet_Sysdate.Active := True;
            h_prtdat.Caption :=  GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value + '년 '
                               + GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value + '월 '
                               + GBDMS.CDSet_Sysdate.FieldByName('SYS_D').Value + '일';
            GBDMS.CDSet_Sysdate.Active := False;

          end;

          GB6112R.QuickRep1.Preview;
          GB6112R.Close;

end;

procedure TGB6112S.N1Click(Sender: TObject);
var
   nTemp,nTemp1 : Integer;
begin
          GB6220R := TGB6220R.Create(Application);
          GB6220R.QuickRep1.PreviewInitialState := wsMaximized;
          (*#+----------------------------------------------------------------------------+
          #|      RPC Name        : gba_sel_GBRETIRT6220                                |
          #|      Description     : 퇴직내역테이블을 조회한다.                          |
          #|                        퇴직금 산출내역서 레포트에서 필요                   |
          #|      Relational Table: GBRETIRT, GBRETMIT, GBRETDTT, GBYRADJT              |
          #+----------------------------------------------------------------------------+*)
          CDDataSet_GB6220R_Procedure(Trim(pn_sempno.Caption),Trim(Panel25.Caption));
          if ADOQuery1.RecordCount < 1 then
          begin
               ShowMessage('자료가 없습니다.');
               GB6220R.Close;
               Exit;
          end;
          CDDataSet_GB6220R_CDSet1_Open_Procedure(Trim(pn_sempno.Caption),Trim(Panel25.Caption));
          with  GB6220R do
          begin
            QRLabel42.Caption := ADOQuery1.FieldByName('ID').AsString;
            QRLabel43.Caption := ADOQuery1.FieldByName('NM').AsString;
            QRLabel44.Caption := Copy(ADOQuery1.FieldByName('SSN').AsString,1,6) + '-' + Copy(ADOQuery1.FieldByName('SSN').AsString,7,8);
            QRLabel49.Caption := ADOQuery1.FieldByName('COST_UNT_NAME').AsString;
            QRLabel52.Caption := ADOQuery1.FieldByName('JOBTYPE_NAME').AsString;
            QRLabel53.Caption := ADOQuery1.FieldByName('POSRK_NAME').AsString + '/' + ADOQuery1.FieldByName('PYSTEP').AsString ;
            QRLabel54.Caption := ADOQuery1.FieldByName('ADDR1').AsString+ ADOQuery1.FieldByName('ADDR2').AsString;
            QRLabel79.Caption := ADOQuery1.FieldByName('PY_BOOK_1').AsString;

            nTemp := StrToInt(ADOQuery1.FieldByName('ACCU_MON').AsString) mod 12;
            nTemp1 := Trunc(StrToInt(ADOQuery1.FieldByName('ACCU_MON').AsString) / 12);
            QRLabel45.Caption := InsertComma1(ADOQuery1.FieldByName('IN_HOSPI_DT').AsString) + ' ~ '
                              +  InsertComma1(ADOQuery1.FieldByName('RET_DT').AsString) + '(' + IntToStr(nTemp1) + '년 ' + IntToStr(nTemp) + '개월 => '
                              +  ADOQuery1.FieldByName('ACCU_YR').AsString + '년, ' + ADOQuery1.FieldByName('ACCU_RET_M3_MON').AsString + '개월 )';
                                 ;
            // 2007-02-26 신정선 요청 중간정산일자가 없을시에는 "해당없음"으로 표기
            if Trim(ADOQuery1.FieldByName('MID_RET_DT').AsString) = '' then
            begin
                QRLabel46.Caption := '해당없음';
            end
            else
            begin
                QRLabel46.Caption := InsertComma1(ADOQuery1.FieldByName('MID_RET_DT').AsString);
            end;

            //퇴직누진적용기간
            nTemp := StrToInt(ADOQuery1.FieldByName('ACCU_RET_M2_MON').AsString) mod 12;

            if Trim(ADOQuery1.FieldByName('HALF_DATE').AsString) <> '' then
            QRLabel47.Caption := InsertComma1(ADOQuery1.FieldByName('IN_HOSPI_DT').AsString) + '~'
                               + InsertComma1(ADOQuery1.FieldByName('HALF_DATE').AsString)  + '('
                               + ADOQuery1.FieldByName('ACCU_RET_M2_YR').AsString + '년' + IntToStr(nTemp) + '개월  => '
                               + ADOQuery1.FieldByName('ACCU_RET_M2_MON').AsString + '개월)'
            else
            QRLabel47.Caption := '해당없음';



            nTemp1 := StrToInt(ADOQuery1.FieldByName('ACCU_MON').AsString) - StrToInt(ADOQuery1.FieldByName('ACCU_RET_M2_MON').AsString);
            nTemp := nTemp1 mod 12;

            if Trim(ADOQuery1.FieldByName('HALF_DATE').AsString) <> '' then
              QRLabel48.Caption := InsertComma1(ADOQuery1.FieldByName('HALF_DATE').AsString)
            else
              QRLabel48.Caption := InsertComma1(ADOQuery1.FieldByName('IN_HOSPI_DT').AsString);
            QRLabel48.Caption := QRLabel48.Caption +  '~'
                               + InsertComma1(ADOQuery1.FieldByName('RET_DT').AsString)  + '('
                               + ADOQuery1.FieldByName('ACCU_RET_M1_YR').AsString + '년 ' + IntToStr(nTemp) + '개월, ' + IntToStr(nTemp1) + '개월 '
                               + ' => ' + ADOQuery1.FieldByName('ACCU_RET_M1_MON').AsString + '개월) ';

            QRLabel59.Caption :=  FormatFloat('#,##0',ADOQuery1.FieldByName('TSUDANG_ALW').AsInteger);
            QRLabel60.Caption :=  FormatFloat('#,##0',ADOQuery1.FieldByName('TBNS_ALW').AsInteger);


            QRLabel67.Caption := '{' + QRLabel59.Caption + ' + '  + '(' + QRLabel60.Caption + '/4) /3} = '
                                 + FormatFloat('#,##0',ADOQuery1.FieldByName('AVR_SALARY').AsInteger);
            QRLabel68.Caption := FormatFloat('#,##0',ADOQuery1.FieldByName('RET_MONY').AsInteger);

            //누진퇴직금
            if ADOQuery1.FieldByName('RPT_BORA_RET_MONY').AsInteger = 0 then  QRChildBand5.Height := 0;
            QRLabel69.Caption := FormatFloat('#,##0',ADOQuery1.FieldByName('AVR_SALARY').AsInteger) + ' * '
                               + FormatFloat('#,###,##',ADOQuery1.FieldByName('RETMN_APP').AsFloat) + ' = '
                               + FormatFloat('#,##0',ADOQuery1.FieldByName('RPT_BORA_RET_MONY').AsInteger);

            //nTemp1 := StrToInt(ADOQuery1.FieldByName('ACCU_RET_M3_YR').AsString) - StrToInt(ADOQuery1.FieldByName('ACCU_RET_M2_YR').AsString);
            nTemp1 := StrToInt(ADOQuery1.FieldByName('ACCU_MON').AsString) - StrToInt(ADOQuery1.FieldByName('ACCU_RET_M2_MON').AsString);
            nTemp1 := nTemp1 mod 12;
            nTemp1 := StrToInt(ADOQuery1.FieldByName('ACCU_RET_M2_MON').AsString) mod 12;
            //잔여개월퇴직금
            if ADOQuery1.FieldByName('RPT_MON_MONY').AsInteger = 0 then QRChildBand6.Height := 0;

            QRLabel70.Caption := FormatFloat('#,##0',ADOQuery1.FieldByName('AVR_SALARY').AsInteger) + ' * '  + IntToStr(nTemp1) + '/12 * '
                               + FormatFloat('#,###.##',ADOQuery1.FieldByName('NU_JAN_REL').AsFloat) + ' = '
                               + FormatFloat('#,##0',ADOQuery1.FieldByName('RPT_MON_MONY').AsInteger);

            //누진퇴직금
            if ADOQuery1.FieldByName('RPT_BORA_RET_ALW').AsInteger = 0 then QRChildBand7.Height := 0;

            if (ADOQuery1.FieldByName('ACCU_RET_M1_MON').AsInteger mod 12) > 5 then
            begin
              QRLabel71.Caption := FormatFloat('#,##0',ADOQuery1.FieldByName('AVR_SALARY').AsInteger) + ' * '
                                 + FormatFloat('#,##0',ADOQuery1.FieldByName('ACCU_YR').AsInteger) + ' = '
                                 + FormatFloat('#,##0',ADOQuery1.FieldByName('RPT_BORA_RET_ALW').AsInteger);
            end
            else
            begin
              QRLabel71.Caption := FormatFloat('#,##0',ADOQuery1.FieldByName('AVR_SALARY').AsInteger) + ' * '
                                 + FormatFloat('#,##0',ADOQuery1.FieldByName('ACCU_RET_M1_MON').AsInteger) + '/12 = '
                                 + FormatFloat('#,##0',ADOQuery1.FieldByName('RPT_BORA_RET_ALW').AsInteger);
            end;

            //퇴직수당
            {
            QRLabel72.Caption := '(' + FormatFloat('#,##0',ADOQuery1.FieldByName('AVR_SALARY').AsInteger) + ' * '
                               + ADOQuery1.FieldByName('ACCU_MON').AsString + '/12 * ' + ADOQuery1.FieldByName('RPT_RET_ALW_APP').AsString + '%) * 90% = '
                               + FormatFloat('#,##0',ADOQuery1.FieldByName('RET_ALW').AsInteger);
            }
            QRLabel72.Caption := FormatFloat('#,##0',ADOQuery1.FieldByName('AVR_SALARY').AsInteger) + ' * '
                               + ADOQuery1.FieldByName('ACCU_MON').AsString + '/12 * ' + ADOQuery1.FieldByName('RPT_RET_ALW_APP').AsString + '% = '
                               + FormatFloat('#,##0',ADOQuery1.FieldByName('RET_ALW').AsInteger);

            QRLabel75.Caption := '퇴직금 '+ FormatFloat('#,##0',RoundTo(ADOQuery1.FieldByName('RPT_BORA_RET_ALW').AsInteger, 1)) +
                                 ' + 퇴직수당 ' + FormatFloat('#,##0',RoundTo(ADOQuery1.FieldByName('RET_ALW').AsInteger, 1));
            // QRLabel75.Caption := '퇴직금 '+ QRLabel68.Caption + ' 퇴직수당 ' + FormatFloat('#,##0',ADOQuery1.FieldByName('RPT_BORA_RET_ALW').AsInteger);
            if ADOQuery1.FieldByName('NPEN_BON').AsInteger <> 0 then
            QRLabel75.Caption := QRLabel75.Caption + ' -  퇴직전환금 ' + FormatFloat('#,##0',ADOQuery1.FieldByName('NPEN_BON').AsInteger) +
                              ' = ' + FormatFloat('#,##0',ADOQuery1.FieldByName('RET_ALW').AsInteger + ADOQuery1.FieldByName('RET_MONY').AsInteger - ADOQuery1.FieldByName('NPEN_BON').AsInteger)
            else
            // QRLabel75.Caption := QRLabel75.Caption + ' = ' + FormatFloat('#,##0',ADOQuery1.FieldByName('RET_ALW').AsInteger + ADOQuery1.FieldByName('RET_MONY').AsInteger);
            QRLabel75.Caption :=  QRLabel75.Caption + ' = ' + FormatFloat('#,##0', RoundTo(ADOQuery1.FieldByName('RPT_BORA_RET_ALW').AsInteger, 1) +
                                  RoundTo(ADOQuery1.FieldByName('RET_ALW').AsInteger, 1));
          end;

          {system-date를 가져와서 레포트에 찍는 루틴}
          GBDMS.CDSet_Sysdate.Active := True;
          //GB6220R.qrlb_Sysdate.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value + '년 '
          //                              + GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value + '월 '
          //                              + GBDMS.CDSet_Sysdate.FieldByName('SYS_D').Value + '일';
          GBDMS.CDSet_Sysdate.Active := False;
          GB6220R.QuickRep1.Preview;
          GB6220R.Close;
end;


procedure TGB6112S.CDDataSet_GB6220R_CDSet1_Open_Procedure(ID,ADJMT : String);
begin
  with GB6220R do
  begin
      with CDSet1 do
      begin
        Sql.Clear;
        Sql.Add('SELECT * FROM GBRETDTT ');
        Sql.Add('   WHERE  ID = ' + '''' + Trim(ID) + ''' ');
        Sql.Add('     AND  ADJMT_DT = ' + '''' + Trim(ADJMT) + ''' ');
        Sql.Add(' ORDER BY PY_YM DESC  ');    
        Open;
      end;
  end;
end;

procedure TGB6112S.CDDataSet_GB6220R_Procedure(ID,ADJMT : String);
begin
  with ADOQuery1 do
  begin
    Sql.Clear;
//    Sql.Add('SELECT A.*, B.COST_UNT_NAME, B.JOBTYPE_NAME, B.POSRK_NAME, D.PY_BOOK_1, (C.ADDR1 + C.ADDR2) ADDR FROM GBRETIRT A, ');
    Sql.Add('SELECT A.*, B.COST_UNT_NAME, B.JOBTYPE_NAME, B.POSRK_NAME, D.PY_BOOK_1, C.ADDR1, C.ADDR2 FROM GBRETIRT A, ');
    Sql.Add('       GAINSAMT_VIEW B, GBYRADJMT C, GBSALBCT D, (SELECT ID, MAX(ADJMT_DT) ADJMT_DT FROM GBYRADJMT C ');
    Sql.Add('                                                   WHERE ID = ' + '''' + Trim(ID) + ''' GROUP BY ID) E');
    Sql.Add(' WHERE 1=1 ');
    Sql.Add('   AND A.ID = ' + '''' + Trim(ID) + ''' ');
    Sql.Add('   AND A.ID = B.ID ');
    Sql.Add('   AND A.ID = C.ID ');
    Sql.Add('   AND A.ID = D.ID ');
    Sql.Add('   AND A.ID = E.ID ');
    Sql.Add('   AND B.ID = C.ID ');
    Sql.Add('   AND B.ID = D.ID ');
    Sql.Add('   AND B.ID = E.ID ');
    Sql.Add('   AND C.ID = D.ID ');
    Sql.Add('   AND C.ID = E.ID ');
    Sql.Add('   AND D.ID = E.ID ');
    Sql.Add('   AND C.ADJMT_DT = E.ADJMT_DT  ');
    Sql.Add('   AND A.ADJMT_DT = ' + '''' + Trim(ADJMT) + '''   ');
    Open;
  end;
{
  with ADOQuery1 do
  begin
    Sql.Clear;
    Sql.Add('SELECT A.*,COST_UNT_NAME,JOBTYPE_NAME,POSRK_NAME FROM GBRETIRT   A,GAINSAMT_VIEW B');
    Sql.Add('   WHERE  A.ID = ' + '''' + Trim(ID) + ''' ');
    Sql.Add('     AND  A.ID = B.ID ');
    Sql.Add('    AND  ADJMT_DT = ' + '''' + Trim(ADJMT) + ''' ');
    Open;
  end;
}
end;



procedure TGB6112S.BitBtn1Click(Sender: TObject);
begin
  with ADOQuery2 do
  begin
    Sql.Clear;
    Sql.Add(' SELECT * FROM  GBRETIRT ');
    Sql.Add(' WHERE 1 = 1  ');
    Sql.Add('   AND ADJMT_DT LIKE ' + QuotedStr(cb_year.Text) + ' ');
    Sql.Add('   AND ID  = ' + QuotedStr(sg_Grid1.Cells[2,sg_Grid1.Row]) + ' ');
    Open;
    if RecordCount > 0 then
    begin
    end;
  end;
end;

procedure TGB6112S.bbt_PrintsClick(Sender: TObject);
begin
//  PopupMenu1.Popup(GB6112S.ClientRect.Left + bbt_Prints.Left + 10,GB6112S.ClientRect.Top + bbt_Prints.Top + 90);
  PopupMenu1.Popup(mouse.CursorPos.X,mouse.CursorPos.Y);
end;


Function TGB6112S.F_Return_Bo(ID : String) : Integer;
var
  iResult : Integer;
begin
  iResult := 0;
  with ADOQuery2 do
  begin
    Sql.Clear;
    Sql.Add(' SELECT WOBO_MN FROM GBSALBCT ');
    Sql.Add('  WHERE ID = ' + '''' + Trim(ID) + ''' ');
    Open;
    iResult := Fields[0].AsInteger;
  end;
  Result := iResult;
end;


procedure TGB6112S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F12 then
  begin
    if Memo1.Visible = False then Memo1.Visible := True else Memo1.Visible := False;
  end;
end;



procedure TGB6112S.Procedure_Auto_GBMOSALT_Create(ID,PY_DT,ADJMT_DT,RET_DT : String);
var
  i,nTemp : Integer;
  sMonth : String;
begin
  nTemp := 0;
  sMonth := '';
  sMonth := PY_DT ;
  For i := 0 to 2 do
  begin
    if i > 0 then
    sMonth := Get_Pay_Before_Month(sMonth + '01');
    sMonth := Copy(sMonth,1,6);
    Open_GBMOSALT(ID,sMonth,ADJMT_DT,RET_DT);
    if CDSet1.Locate('ID;ADJMT_DT;RET_DT;PY_YM', VarArrayOf([ID,
                                                             ADJMT_DT,
                                                             RET_DT,
                                                             sMonth]),
                                                              [loPartialKey])  then
      CDSet1.Edit
    else
    CDSet1.Append;
    CDSet1.FieldByName('ID').AsString := ID;
    CDSet1.FieldByName('ADJMT_DT').AsString := ADJMT_DT;
    CDSet1.FieldByName('RET_DT').AsString := RET_DT;
    CDSet1.FieldByName('PY_YM').AsString := sMonth;
    if Trim(jobtype_cd.Caption) = '61' then
    begin
        CDSet1.FieldByName('BASIC_PY').AsInteger      := CDSet1.FieldByName('BASIC_PY').AsInteger      +  ADOQuery1.FieldByName('PTM_PTMPY').AsInteger;
    end
    else
    begin
        CDSet1.FieldByName('BASIC_PY').AsInteger      := CDSet1.FieldByName('BASIC_PY').AsInteger      +  ADOQuery1.FieldByName('PYMT_BON').AsInteger;
    end;
//    CDSet1.FieldByName('BASIC_PY').AsInteger      := CDSet1.FieldByName('BASIC_PY').AsInteger      +  ADOQuery1.FieldByName('PYMT_BON').AsInteger;
    CDSet1.FieldByName('DUTY_ALW').AsInteger      := CDSet1.FieldByName('DUTY_ALW').AsInteger      +  ADOQuery1.FieldByName('DUTY_ALW').AsInteger;
    CDSet1.FieldByName('JOB_ALW').AsInteger       := CDSet1.FieldByName('JOB_ALW').AsInteger       +  ADOQuery1.FieldByName('JOB_ALW').AsInteger;
    CDSet1.FieldByName('TECH_ALW').AsInteger      := CDSet1.FieldByName('TECH_ALW').AsInteger      +  ADOQuery1.FieldByName('TECH_ALW').AsInteger;
    CDSet1.FieldByName('LTERM_ALW').AsInteger     := CDSet1.FieldByName('LTERM_ALW').AsInteger     +  ADOQuery1.FieldByName('LTERM_ALW').AsInteger;
    CDSet1.FieldByName('SPEC_ALW').AsInteger      := CDSet1.FieldByName('SPEC_ALW').AsInteger      +  ADOQuery1.FieldByName('SPEC_ALW').AsInteger;
    CDSet1.FieldByName('DNGR_ALW').AsInteger      := CDSet1.FieldByName('DNGR_ALW').AsInteger      +  ADOQuery1.FieldByName('DNGR_ALW').AsInteger;
    CDSet1.FieldByName('TRAF_SPRT_M').AsInteger   := CDSet1.FieldByName('TRAF_SPRT_M').AsInteger   +  ADOQuery1.FieldByName('TRAF_SPRT_M').AsInteger;
    CDSet1.FieldByName('TRT_ALW').AsInteger       := CDSet1.FieldByName('TRT_ALW').AsInteger       +  ADOQuery1.FieldByName('TRT_ALW').AsInteger;
    CDSet1.FieldByName('PRTRT_ALW').AsInteger     := CDSet1.FieldByName('PRTRT_ALW').AsInteger     +  ADOQuery1.FieldByName('PRTRT_ALW').AsInteger;
    CDSet1.FieldByName('MEAL_SPRT_M').AsInteger   := CDSet1.FieldByName('MEAL_SPRT_M').AsInteger   +  ADOQuery1.FieldByName('MEAL_SPRT_M').AsInteger;
    CDSet1.FieldByName('LVSPRT_ALW').AsInteger    := CDSet1.FieldByName('LVSPRT_ALW').AsInteger    +  ADOQuery1.FieldByName('LVSPRT_ALW').AsInteger;
    CDSet1.FieldByName('FXMN_ALW').AsInteger      := CDSet1.FieldByName('FXMN_ALW').AsInteger      +  ADOQuery1.FieldByName('FXMN_ALW').AsInteger;
    CDSet1.FieldByName('HOLI_ALW').AsInteger      := CDSet1.FieldByName('HOLI_ALW').AsInteger      +  ADOQuery1.FieldByName('HOLI_ALW').AsInteger;
    CDSet1.FieldByName('OT_ALW').AsInteger        := CDSet1.FieldByName('OT_ALW').AsInteger        +  ADOQuery1.FieldByName('OT_ALW').AsInteger;
    CDSet1.FieldByName('NGT_ALW').AsInteger       := CDSet1.FieldByName('NGT_ALW').AsInteger       +  ADOQuery1.FieldByName('NGT_ALW').AsInteger;
    CDSet1.FieldByName('MNTR_ALW').AsInteger      := CDSet1.FieldByName('MNTR_ALW').AsInteger       +  ADOQuery1.FieldByName('MNTR_ALW').AsInteger;
    CDSet1.FieldByName('AUDT_ALW').AsInteger      := CDSet1.FieldByName('AUDT_ALW').AsInteger       +  ADOQuery1.FieldByName('AUDT_ALW').AsInteger;
    CDSet1.FieldByName('NNGT_ALW').AsInteger      := CDSet1.FieldByName('NNGT_ALW').AsInteger       +  ADOQuery1.FieldByName('NNGT_ALW').AsInteger;
    CDSet1.FieldByName('COO_TRT_ALW').AsInteger   := CDSet1.FieldByName('COO_TRT_ALW').AsInteger    +  ADOQuery1.FieldByName('COO_TRT_ALW').AsInteger;
    if (((Trim(Jobtype_cd.Caption) = '16') or (Trim(Jobtype_cd.Caption) = '97'))
          and (F_GunTea_One_Year(ID,RET_DT,ADJMT_DT) > 0)) then  //전공의 보건수당
      CDSet1.FieldByName('OTH2_ALW').AsInteger      := CDSet1.FieldByName('OTH2_ALW').AsInteger       +  F_Return_Bo(Trim(ID))
    else
      CDSet1.FieldByName('OTH2_ALW').AsInteger      := CDSet1.FieldByName('OTH2_ALW').AsInteger       +  ADOQuery1.FieldByName('OTH2_ALW').AsInteger;
    CDSet1.FieldByName('DWOO_ALW').AsInteger      := CDSet1.FieldByName('DWOO_ALW').AsInteger       +  ADOQuery1.FieldByName('DWOO_ALW').AsInteger;

    CDSet1.FieldByName('PROF_RSRCH').AsInteger      := CDSet1.FieldByName('PROF_RSRCH').AsInteger   +  ADOQuery1.FieldByName('PROF_RSRCH').AsInteger;
    CDSet1.FieldByName('OTH_D_MN2').AsInteger      := CDSet1.FieldByName('OTH_D_MN2').AsInteger     +  ADOQuery1.FieldByName('OTH_D_MN2').AsInteger;


    CDSet1.FieldByName('RSRCH_ALW').AsInteger      := CDSet1.FieldByName('RSRCH_ALW').AsInteger   +  ADOQuery1.FieldByName('RSRCH_ALW').AsInteger;
    CDSet1.FieldByName('TEXT_RSRCH').AsInteger      := CDSet1.FieldByName('TEXT_RSRCH').AsInteger     +  ADOQuery1.FieldByName('TEXT_RSRCH').AsInteger;
    CDSet1.FieldByName('NT_TEACH_S').AsInteger      := CDSet1.FieldByName('NT_TEACH_S').AsInteger   +  ADOQuery1.FieldByName('NT_TEACH_S').AsInteger;

    CDSet1.FieldByName('SP_P_ALW').AsInteger      := CDSet1.FieldByName('SP_P_ALW').AsInteger   +  ADOQuery1.FieldByName('SP_P_ALW').AsInteger;
    CDSet1.FieldByName('UNFEE_MN').AsInteger      := CDSet1.FieldByName('UNFEE_MN').AsInteger   +  ADOQuery1.FieldByName('UNFEE_MN').AsInteger;
    // 2007-03-07 토요진료수당 추가    

    CDSet1.FieldByName('EDIT_DT').AsString        := DateToStr2(NOW);
    CDSet1.FieldByName('EDIT_ID').AsString        := s_UserId;
    CDSet1.Post;
  end;
end;
end.
