unit GA7501T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, StdCtrls, Buttons, ExtCtrls, DB, ADODB, Mask,
  DBCtrls;

type
  TGA7501S = class(TForm)
    pn_INSA: TPanel;
    btn_SAVE: TBitBtn;
    btn_CLOSE: TBitBtn;
    DBGrid1: TDBGrid;
    CDSet1: TADOQuery;
    CDSet1LIC_CD: TStringField;
    CDSet1LIC_ACQ_DTE: TStringField;
    CDSet1LIC_NO: TStringField;
    CDSet1Lu_ORGN_CD: TStringField;
    CDSet1ID: TStringField;
    CDSet1ORGN_CD: TStringField;
    CDSet1LIC_NM: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    DS1: TDataSource;
    Label1: TLabel;
    Label2: TLabel;
    tmp_Query: TADOQuery;
    cbb_Licen: TComboBox;
    btn_Add: TBitBtn;
    btn_Delete: TBitBtn;
    Label3: TLabel;
    lbl_REGIT_NO: TLabel;
    CDSetnm: TADOQuery;
    CDSetnmID: TStringField;
    CDSetnmNM: TStringField;
    CDSetnmENG_NM: TStringField;
    CDSetnmHANMUN_NM: TStringField;
    CDSetnmSSN: TStringField;
    CDSetnmBRTH: TStringField;
    CDSetnmBRTH_CLS: TStringField;
    CDSetnmSEX_CLS: TStringField;
    CDSetnmJOBTYPE_CD: TStringField;
    CDSetnmPOSRK_CD: TStringField;
    CDSetnmPYSTEP: TStringField;
    CDSetnmDUTY_CD1: TStringField;
    CDSetnmPOS_DTE1: TStringField;
    CDSetnmPOS_EDTE1: TStringField;
    CDSetnmDUTY_CD2: TStringField;
    CDSetnmPOS_DTE2: TStringField;
    CDSetnmPOS_EDTE2: TStringField;
    CDSetnmDUTY_CD3: TStringField;
    CDSetnmPOS_DTE3: TStringField;
    CDSetnmPOS_EDTE3: TStringField;
    CDSetnmDUTY_CD4: TStringField;
    CDSetnmPOS_DTE4: TStringField;
    CDSetnmPOS_EDTE4: TStringField;
    CDSetnmDUTY_CD5: TStringField;
    CDSetnmPOS_DTE5: TStringField;
    CDSetnmPOS_EDTE5: TStringField;
    CDSetnmJOB_CD: TStringField;
    CDSetnmJIK_CD: TStringField;
    CDSetnmBRANCH_CD: TStringField;
    CDSetnmCOST_UNT_CD: TStringField;
    CDSetnmENTR_CLS_CD: TStringField;
    CDSetnmPYSTEP_DTE: TStringField;
    CDSetnmIN_DTE: TStringField;
    CDSetnmBLN_DTE: TStringField;
    CDSetnmPOSRK_DTE: TStringField;
    CDSetnmBOHUN_CD: TStringField;
    CDSetnmBOHUN_NO: TStringField;
    CDSetnmBOHUN_ORG: TStringField;
    CDSetnmHDC_CD: TStringField;
    CDSetnmHDC_TYPE: TStringField;
    CDSetnmRET_DTE: TStringField;
    CDSetnmADDR1_CD: TStringField;
    CDSetnmHOUSE_HNM: TStringField;
    CDSetnmRELA_HCD: TStringField;
    CDSetnmHOUSEH_NAM: TStringField;
    CDSetnmBONKWAN: TStringField;
    CDSetnmRLIGN_NM: TStringField;
    CDSetnmHOBBY_CD: TStringField;
    CDSetnmHOUSING_YN: TStringField;
    CDSetnmMRY: TStringField;
    CDSetnmHGHT: TBCDField;
    CDSetnmBWT: TBCDField;
    CDSetnmABO: TStringField;
    CDSetnmADDR: TStringField;
    CDSetnmADDR_ZIP: TStringField;
    CDSetnmHOUSE_TEL: TStringField;
    CDSetnmDEPT_CD: TStringField;
    CDSetnmPA_DUTY_YN: TStringField;
    CDSetnmPA_PLACE_CD: TStringField;
    CDSetnmPA_FROM: TStringField;
    CDSetnmPA_TO: TStringField;
    CDSetnmSUSPN_YN: TStringField;
    CDSetnmSUSPN_FROM: TStringField;
    CDSetnmSUSPN_TO: TStringField;
    CDSetnmPPTIME_FROM: TStringField;
    CDSetnmPPTIME_TO: TStringField;
    CDSetnmINTEL: TStringField;
    CDSetnmPAGER_NO: TStringField;
    CDSetnmHPHONE_NO: TStringField;
    CDSetnmADDR2: TStringField;
    CDSetnmPREV_ID: TStringField;
    CDSetnmUNION_YN: TStringField;
    CDSetnmPTM_WKTM: TBCDField;
    CDSetnmLICNO: TStringField;
    CDSetnmREGIT_NO: TStringField;
    CDSetnmEMAIL_ADDR: TStringField;
    CDSetnmBLN_DP: TStringField;
    CDSetnmBLN_DP1: TStringField;
    CDSetnmBLN_DP2: TStringField;
    CDSetnmBLN_DP3: TStringField;
    CDSetnmPTR_ACT_YN: TStringField;
    CDSetnmCLNC_ACT_YN: TStringField;
    CDSetnmEDIT_DTE: TStringField;
    CDSetnmEDIT_ID: TStringField;
    CDSetnmPWD: TStringField;
    CDSetnmINSA_CLS: TStringField;
    CDSetnmPOS_SDTE1: TStringField;
    CDSetnmPOS_SDTE2: TStringField;
    CDSetnmPOS_SDTE3: TStringField;
    CDSetnmPOS_SDTE4: TStringField;
    CDSetnmPOS_SDTE5: TStringField;
    CDSetnmGUN_BO: TStringField;
    CDSetnmJOBTYPE_ENM: TStringField;
    CDSetnmDUTY_OLDCD1: TStringField;
    CDSetnmHOBBY: TStringField;
    CDSetnmGAUN: TStringField;
    CDSetnmGIJANG: TStringField;
    CDSetnmSOMEA: TStringField;
    lbl_ID: TLabel;
    lbl_NAME: TLabel;
    procedure cbb_LicenExit(Sender: TObject);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure DBGrid1ColExit(Sender: TObject);
    procedure DBGrid1ColEnter(Sender: TObject);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure cbb_LicenKeyPress(Sender: TObject; var Key: Char);
    procedure cbb_LicenKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btn_CLOSEClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btn_AddClick(Sender: TObject);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure btn_DeleteClick(Sender: TObject);
    procedure btn_SAVEClick(Sender: TObject);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    st_LicenCd : TStringList;

  public
    { Public declarations }
    iResult : String;
  end;

var
  GA7501S: TGA7501S;

implementation

uses
    GA7500T,
    GADMCOT,
    PCLASS2
    ;

{$R *.dfm}

procedure TGA7501S.btn_CLOSEClick(Sender: TObject);
begin
  Close;
end;

procedure TGA7501S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA7501S := nil;
   Action := caFree;
end;

procedure TGA7501S.cbb_LicenExit(Sender: TObject);
begin
  if (DBGrid1.SelectedIndex = 1) or (DBGrid1.SelectedIndex = 2) then
  begin
    //if cbb_Licen.Text <> CDSet1.FieldByName('LIC_NM').AsString then
    begin
      if Length(Trim(cbb_Licen.Text)) = 0 then
      begin
        CDSet1.Edit;
      end
      else
      begin
        if cbb_Licen.ItemIndex >= 0 then
        begin
          CDSet1.Edit;
          CDSet1.FieldByName('LIC_CD').AsString := st_LicenCd[cbb_Licen.ItemIndex];
          CDSet1.FieldByName('LIC_NM').AsString := cbb_Licen.Text;
        end;
      end;
    end;
  end;
end;

procedure TGA7501S.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Shift = [ssCtrl]) and (Key = VK_Control) then
  begin
    with DBGrid1 do
    if SelectedIndex < (FieldCount -1) then
      SelectedIndex := SelectedIndex + 1
    else
      SelectedIndex := 0;
    cbb_Licen.Visible := False;
  end;

  if (key = VK_delete) and (DBGrid1.SelectedIndex = 3) then
  begin
    CDSet1.Edit;
    CDSet1.FieldByName('ORGN_CD').Value := '';
  end;
end;

procedure TGA7501S.DBGrid1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if ( gdSelected in State ) and (DBGrid1.SelectedIndex = 0) and (Not tmp_Query.IsEmpty) then
  begin
    cbb_Licen.Text := CDSet1.FieldByName('LIC_NM').AsString;

    with cbb_Licen do begin
      Left    := Rect.Left   + DBGrid1.Left;
      Top     := Rect.Top    + DBGrid1.Top;
      Width   := Rect.Right  - Rect.Left+4;
      cbb_Licen.Visible := True;
      cbb_Licen.SetFocus;
    end;
  end;
end;

procedure TGA7501S.DBGrid1ColExit(Sender: TObject);
begin
  DBGrid1.Options := DBGrid1.Options+[dgAlwaysShowEditor];
  DBGrid1.Options := DBGrid1.Options-[dgAlwaysShowEditor];
end;

procedure TGA7501S.DBGrid1ColEnter(Sender: TObject);
begin
  if (DBGrid1.SelectedIndex <> 0) and (cbb_Licen.Visible) then
    cbb_Licen.Visible := False;
end;

procedure TGA7501S.cbb_LicenKeyPress(Sender: TObject; var Key: Char);
var
  S : array[0..255] of Char;
  sText, sString : String;
begin
  if Length(Trim(cbb_Licen.Text)) = 0 then
    Exit;

  if (Length(Trim(cbb_Licen.Text)) > 0) and (Key = #13) then
  begin
    if (cbb_Licen.ItemIndex >= 0) and (cbb_Licen.DroppedDown) then
    begin
      cbb_Licen.DroppedDown := False;
      cbb_Licen.Visible := False;
      DBGrid1.SelectedIndex := 1;
      DBGrid1.SetFocus;
      Exit;
    end;            

    sText := cbb_Licen.Text+'%';
    cbb_Licen.Clear;
    st_LicenCd.Clear;

    With tmp_Query do
    begin
      Sql.Clear;
      sString := ' SELECT '
                +'    CCD,      '
                +'    CODEGUBN, '
                +'    CODNAME,  '
                +'    ETC       '
                + 'FROM CCCODEST '
                + 'WHERE CODEGUBN = ''024'' ';
      if Trim(sText) <> '' then
        sString := sString + ' AND CODNAME LIKE ''' + sText + ''' ';

      sString := sString + ' ORDER BY CODNAME';

      Sql.Text := sString;
      Open;

      While Not Eof do
      begin
        cbb_Licen.Items.Add(FieldByName('CODNAME').AsString);
        st_LicenCd.Add(FieldByName('CCD').AsString);
        Next;
      end;
    end;

    if tmp_Query.IsEmpty then
    begin
      cbb_Licen.Text := Copy(sText,1,Length(sText)-1);
      ShowMessage('검색대상이 없습니다 !');
      Exit;
    end;

    StrPCopy(S, cbb_Licen.Text);
    // LB_SELECTSTRING message는 S(Edit1.Text)에 가장 근접한 list item의
    // index를 리턴한다
    with cbb_Licen do
    begin
      ItemIndex := Perform(LB_SELECTSTRING, 0, LongInt(@S));
      cbb_Licen.Text := Items[ItemIndex];
    end;

    With CDSet1 do
    begin
      Edit;
      // 자격면허
      FieldByName('LIC_CD').AsString := st_LicenCd[cbb_Licen.ItemIndex];
      FieldByName('LIC_NM').AsString := cbb_Licen.Text;
    end;

    SendMessage(cbb_Licen.Handle, CB_SHOWDROPDOWN, Integer(True), 0);
    Key := #0;
  end;
end;

procedure TGA7501S.cbb_LicenKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Shift = [ssCtrl]) and (Key = VK_Control) then
  begin
    With CDSet1 do
    begin
      Edit;

      if (DBGrid1.SelectedIndex = 1) and (cbb_Licen.ItemIndex > 0) then
      begin
        FieldByName('LIC_CD').AsString := st_LicenCD[cbb_Licen.ItemIndex];
        FieldByName('LIC_NM').AsString := cbb_Licen.Text;
      end;
    end;

    cbb_Licen.DroppedDown := False;
    cbb_Licen.Visible := False;

    with DBGrid1 do
    if SelectedIndex < (FieldCount -1) then
      SelectedIndex := SelectedIndex + 1
    else
      SelectedIndex := 0;

    DBGrid1.SetFocus;
  end;  
end;

procedure TGA7501S.btn_AddClick(Sender: TObject);
begin
  CDSet1.Append;
end;

procedure TGA7501S.CDSet1NewRecord(DataSet: TDataSet);
begin
  CDSet1.FieldByName('ID').Value := lbl_ID.Caption;
  CDSet1.FieldByName('ORGN_CD').Value := '323';
end;

procedure TGA7501S.btn_DeleteClick(Sender: TObject);
begin
  if (CDSet1.Active) and (CDSet1.RecordCount > 0) then
  begin
    case MessageDlg('삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
      mrYes :
      begin
        iResult := FAllTableFieldInsertQuery_I(CDSet1,'GAQULICT');

        if iResult = 'OK' then CDset1.Delete;
      end;
    end;
  end;
end;

procedure TGA7501S.btn_SAVEClick(Sender: TObject);
var
  sString : String;
begin
  if Trim(lbl_REGIT_NO.Caption) <> '' then
  begin
    if CDSetnm.FieldByName('ID').Value = lbl_ID.Caption then
    begin
      CDSetnm.Close;
      CDSetnm.SQL.Clear;
      sString := ' UPDATE GAINSAMT SET REGIT_NO =''' + lbl_REGIT_NO.Caption + ''', '
                +'                     EDIT_DTE = CONVERT(VARCHAR(8), GETDATE(), 112), '
                +'                     EDIT_ID  = ''' + s_UserID + ''' '
                +' WHERE ID = ''' + lbl_ID.Caption + ''' ';
      CDSetnm.SQL.Text := sString;
      CDSetnm.ExecSQL;
    end;
  end;

  if CDSet1.State in [dsEdit, dsInsert] then
  begin
    CDSet1.Post;
    ShowMessage('저장하였습니다.');
  end;  
end;

procedure TGA7501S.CDSet1BeforePost(DataSet: TDataSet);
begin
  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSet1.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet1,'GAQULICT')
    else if CDSet1.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GAQULICT');

    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;



procedure TGA7501S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    SendMessage(DBGrid1.Handle, WM_KEYDOWN, VK_TAB, 0 );
end;

end.
