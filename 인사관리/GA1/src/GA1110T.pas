unit GA1110T;

interface

uses
     Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
     Dialogs, ExtCtrls, ComCtrls, StdCtrls, AdvCombo, ColCombo, Buttons, Grids,
     DB, ADODB, DBGrids, Menus, QuickRpt, QRCtrls;

type
     TGA1110S = class(TForm)
          StatusBar1: TStatusBar;
          Panel1: TPanel;
          Panel2: TPanel;
          RadioGroup1: TRadioGroup;
          Panel3: TPanel;
          cb_deptcd: TColumnComboBox;
          Edit1: TEdit;
          Edit2: TEdit;
          StaticText1: TStaticText;
          StaticText2: TStaticText;
          bbt_find: TBitBtn;
          bbt_Preview: TBitBtn;
          bbt_close: TBitBtn;
          CDSet_Temp: TADOQuery;
          CDSet1: TADOQuery;
          DataSource1: TDataSource;
          DBGrid1: TDBGrid;
          CDSet1ID: TStringField;
          CDSet1NM: TStringField;
          CDSet1SSN: TStringField;
          CDSet1JOBTYPE_CD: TStringField;
          CDSet1POSRK_CD: TStringField;
          CDSet1PYSTEP: TStringField;
          CDSet1COST_UNT_CD: TStringField;
          CDSet1DEPT_NAME: TStringField;
          CDSet1JOBTYPE_NAME: TStringField;
          CDSet1POSRK_NAME: TStringField;
          PopupMenu1: TPopupMenu;
          N1: TMenuItem;
          N2: TMenuItem;
          CheckBox1: TCheckBox;
          CDSet2: TADOQuery;
          bbt_print: TBitBtn;
          CDSet1DEPT_CD: TStringField;
          CheckBox2: TCheckBox;
          GAINSAMT_CDSet: TADOQuery;
          GAPHOTOT_CDSet: TADOQuery;
          GAQULICT_CDSet: TADOQuery;
          GAFAMLYT_CDSet: TADOQuery;
          GASCHOLT_CDSet: TADOQuery;
          GASCHOLT_CDSetLu_SCHOLAR_CLS_CD: TStringField;
          GASCHOLT_CDSetSCHOLAR_SDTE: TStringField;
          GASCHOLT_CDSetSCHOLAR_EDTE: TStringField;
          GASCHOLT_CDSetDAY_NHT_CD: TStringField;
          GASCHOLT_CDSetSCHOOL_NM_CD: TStringField;
          GASCHOLT_CDSetSUBJECT_CD: TStringField;
          GASCHOLT_CDSetMAJ2_CD: TStringField;
          GASCHOLT_CDSetSCHOLAR_CLS_CD: TStringField;
          GASCHOLT_CDSetSUBJECT_NM: TStringField;
          GASCHOLT_CDSetMAJ2_NM: TStringField;
          GASCHOLT_CDSetID: TStringField;
          GASCHOLT_CDSetLECTURE_DUE_DTE: TBCDField;
          GASCHOLT_CDSetEDIT_DTE: TStringField;
          GASCHOLT_CDSetEDIT_ID: TStringField;
          GAFAMLYT_CDSetFAMLY_NM: TStringField;
          GAFAMLYT_CDSetSSN: TStringField;
          GAFAMLYT_CDSetLu_FAMLY_CD: TStringField;
          GAFAMLYT_CDSetBRTH: TStringField;
          GAFAMLYT_CDSetLu_SCHOLAR_CD: TStringField;
          GAFAMLYT_CDSetID: TStringField;
          GAFAMLYT_CDSetSCHOLAR_CD: TStringField;
          GAFAMLYT_CDSetLu_JOB_CD: TStringField;
          GAFAMLYT_CDSetJOB_CD: TStringField;
          GAFAMLYT_CDSetFAMLY_CD: TStringField;
          GAFAMLYT_CDSetFSPRT_YN: TStringField;
          GAFAMLYT_CDSetMONY_DSC_YN: TStringField;
          GAFAMLYT_CDSetCRIPPLE_YN: TStringField;
          GAFAMLYT_CDSetOLD_SPRT_YN: TStringField;
          GAFAMLYT_CDSetINS_CRDNO: TStringField;
          GAFAMLYT_CDSetORGN_CD: TStringField;
          GAFAMLYT_CDSetJOB: TStringField;
          GAFAMLYT_CDSetEDIT_DTE: TStringField;
          GAFAMLYT_CDSetEDIT_ID: TStringField;
          GAQULICT_CDSetLIC_CD: TStringField;
          GAQULICT_CDSetLIC_ACQ_DTE: TStringField;
          GAQULICT_CDSetLIC_NO: TStringField;
          GAQULICT_CDSetLu_ORGN_CD: TStringField;
          GAQULICT_CDSetID: TStringField;
          GAQULICT_CDSetORGN_CD: TStringField;
          GAQULICT_CDSetLIC_NM: TStringField;
          GAQULICT_CDSetEDIT_DTE: TStringField;
          GAQULICT_CDSetEDIT_ID: TStringField;
          GAINSAMT_CDSetLu_ADDR_ZIP: TStringField;
          GAINSAMT_CDSetID: TStringField;
          GAINSAMT_CDSetNM: TStringField;
          GAINSAMT_CDSetENG_NM: TStringField;
          GAINSAMT_CDSetHANMUN_NM: TStringField;
          GAINSAMT_CDSetSSN: TStringField;
          GAINSAMT_CDSetBRTH: TStringField;
          GAINSAMT_CDSetSEX_CLS: TStringField;
          GAINSAMT_CDSetJOBTYPE_CD: TStringField;
          GAINSAMT_CDSetPOSRK_CD: TStringField;
          GAINSAMT_CDSetPYSTEP: TStringField;
          GAINSAMT_CDSetDUTY_CD1: TStringField;
          GAINSAMT_CDSetPOS_DTE1: TStringField;
          GAINSAMT_CDSetDUTY_CD2: TStringField;
          GAINSAMT_CDSetPOS_DTE2: TStringField;
          GAINSAMT_CDSetDUTY_CD3: TStringField;
          GAINSAMT_CDSetPOS_DTE3: TStringField;
          GAINSAMT_CDSetDUTY_CD4: TStringField;
          GAINSAMT_CDSetPOS_DTE4: TStringField;
          GAINSAMT_CDSetDUTY_CD5: TStringField;
          GAINSAMT_CDSetPOS_DTE5: TStringField;
          GAINSAMT_CDSetJOB_CD: TStringField;
          GAINSAMT_CDSetBRANCH_CD: TStringField;
          GAINSAMT_CDSetCOST_UNT_CD: TStringField;
          GAINSAMT_CDSetENTR_CLS_CD: TStringField;
          GAINSAMT_CDSetPYSTEP_DTE: TStringField;
          GAINSAMT_CDSetIN_DTE: TStringField;
          GAINSAMT_CDSetBLN_DTE: TStringField;
          GAINSAMT_CDSetPOSRK_DTE: TStringField;
          GAINSAMT_CDSetBOHUN_CD: TStringField;
          GAINSAMT_CDSetBOHUN_NO: TStringField;
          GAINSAMT_CDSetHDC_CD: TStringField;
          GAINSAMT_CDSetHDC_TYPE: TStringField;
          GAINSAMT_CDSetRET_DTE: TStringField;
          GAINSAMT_CDSetADDR1_CD: TStringField;
          GAINSAMT_CDSetHOUSE_HNM: TStringField;
          GAINSAMT_CDSetRELA_HCD: TStringField;
          GAINSAMT_CDSetHOUSEH_NAM: TStringField;
          GAINSAMT_CDSetBONKWAN: TStringField;
          GAINSAMT_CDSetRLIGN_NM: TStringField;
          GAINSAMT_CDSetHOBBY_CD: TStringField;
          GAINSAMT_CDSetHOUSING_YN: TStringField;
          GAINSAMT_CDSetMRY: TStringField;
          GAINSAMT_CDSetABO: TStringField;
          GAINSAMT_CDSetADDR: TStringField;
          GAINSAMT_CDSetADDR_ZIP: TStringField;
          GAINSAMT_CDSetHOUSE_TEL: TStringField;
          GAINSAMT_CDSetDEPT_CD: TStringField;
          GAINSAMT_CDSetPA_DUTY_YN: TStringField;
          GAINSAMT_CDSetPA_PLACE_CD: TStringField;
          GAINSAMT_CDSetPA_FROM: TStringField;
          GAINSAMT_CDSetPA_TO: TStringField;
          GAINSAMT_CDSetSUSPN_YN: TStringField;
          GAINSAMT_CDSetSUSPN_FROM: TStringField;
          GAINSAMT_CDSetSUSPN_TO: TStringField;
          GAINSAMT_CDSetPPTIME_FROM: TStringField;
          GAINSAMT_CDSetPPTIME_TO: TStringField;
          GAINSAMT_CDSetINTEL: TStringField;
          GAINSAMT_CDSetPAGER_NO: TStringField;
          GAINSAMT_CDSetHPHONE_NO: TStringField;
          GAINSAMT_CDSetADDR2: TStringField;
          GAINSAMT_CDSetPREV_ID: TStringField;
          GAINSAMT_CDSetUNION_YN: TStringField;
          GAINSAMT_CDSetLICNO: TStringField;
          GAINSAMT_CDSetREGIT_NO: TStringField;
          GAINSAMT_CDSetEMAIL_ADDR: TStringField;
          GAINSAMT_CDSetLu_HDC_CD: TStringField;
          GAINSAMT_CDSetLu_HDC_TYPE: TStringField;
          GAINSAMT_CDSetBOHUN_ORG: TStringField;
          GAINSAMT_CDSetJIK_CD: TStringField;
          GAINSAMT_CDSetLu_DUTY_CD1: TStringField;
          GAINSAMT_CDSetLu_DUTY_CD2: TStringField;
          GAINSAMT_CDSetLu_DUTY_CD3: TStringField;
          GAINSAMT_CDSetLu_DUTY_CD4: TStringField;
          GAINSAMT_CDSetLu_DUTY_CD5: TStringField;
          GAINSAMT_CDSetBRTH_CLS: TStringField;
          GAINSAMT_CDSetPOS_EDTE1: TStringField;
          GAINSAMT_CDSetPOS_EDTE2: TStringField;
          GAINSAMT_CDSetPOS_EDTE3: TStringField;
          GAINSAMT_CDSetPOS_EDTE4: TStringField;
          GAINSAMT_CDSetPOS_EDTE5: TStringField;
          GAINSAMT_CDSetPOS_SDTE1: TStringField;
          GAINSAMT_CDSetPOS_SDTE2: TStringField;
          GAINSAMT_CDSetPOS_SDTE3: TStringField;
          GAINSAMT_CDSetPOS_SDTE4: TStringField;
          GAINSAMT_CDSetPOS_SDTE5: TStringField;
          GAINSAMT_CDSetJOBTYPE_ENM: TStringField;
          GAINSAMT_CDSetHOBBY: TStringField;
          GAINSAMT_CDSetGAUN: TStringField;
          GAINSAMT_CDSetGIJANG: TStringField;
          GAINSAMT_CDSetSOMEA: TStringField;
          GAINSAMT_CDSetHGHT: TFloatField;
          GAINSAMT_CDSetBWT: TFloatField;
          GAINSAMT_CDSetPTM_WKTM: TFloatField;
          GAINSAMT_CDSetBLN_DP: TStringField;
          GAINSAMT_CDSetBLN_DP1: TStringField;
          GAINSAMT_CDSetBLN_DP2: TStringField;
          GAINSAMT_CDSetBLN_DP3: TStringField;
          GAINSAMT_CDSetPTR_ACT_YN: TStringField;
          GAINSAMT_CDSetCLNC_ACT_YN: TStringField;
          GAINSAMT_CDSetEDIT_DTE: TStringField;
          GAINSAMT_CDSetEDIT_ID: TStringField;
          GAINSAMT_CDSetPWD: TStringField;
          GAINSAMT_CDSetINSA_CLS: TStringField;
          GAINSAMT_CDSetGUN_BO: TStringField;
          GAINSAMT_CDSetDUTY_OLDCD1: TStringField;
          GAINSAMT_CDSetLU_JOBTYPE_CD: TStringField;
          GAINSAMT_CDSetDEPT_NAME: TStringField;
          GAINSAMT_CDSetRLIGN_CD_NAME: TStringField;
          GAINSAMT_CDSetHOBBY_NAME: TStringField;
          CDSet8: TADOQuery;
          CDSet8GIV_DTE: TStringField;
          CDSet8Lu_AWARD_CD: TStringField;
          CDSet8Lu_GIV_ORGN_CD: TStringField;
          CDSet8ADDPTS: TFloatField;
          CDSet8Lu_THN_POSRK_CD: TStringField;
          CDSet8Lu_THN_DEPT_CD: TStringField;
          CDSet8Lu_THN_JOBTYPE_CD: TStringField;
          CDSet8REM: TStringField;
          CDSet8ID: TStringField;
          CDSet8THN_JOBTYPE_CD: TStringField;
          CDSet8THN_DEPT_CD: TStringField;
          CDSet8THN_POSRK_CD: TStringField;
          CDSet8GIV_ORGN_CD: TStringField;
          CDSet8AWARD_CD: TStringField;
          CDSet8EDIT_DTE: TStringField;
          CDSet8EDIT_ID: TStringField;
          procedure bbt_closeClick(Sender: TObject);
          procedure FormShow(Sender: TObject);
          procedure FormClose(Sender: TObject; var Action: TCloseAction);
          procedure sg_GridDrawCell(Sender: TObject; ACol, ARow: Integer;  Rect: TRect; State: TGridDrawState);
          procedure RadioGroup1Click(Sender: TObject);
          procedure bbt_findClick(Sender: TObject);
          procedure Edit1KeyPress(Sender: TObject; var Key: Char);
          procedure N1Click(Sender: TObject);
          procedure N2Click(Sender: TObject);
          procedure bbt_PreviewClick(Sender: TObject);
          procedure bbt_printClick(Sender: TObject);
     private
          { Private declarations }
          procedure Select_GAINSA_Grid_Setting(ID, DEPT_CD: string);
          function Return_Master_CodeDate(skey, CDGUBN, CCD: string): string;
     public
          { Public declarations }
     end;

var
     GA1110S: TGA1110S;

implementation

{$R *.dfm}


uses mutils, GADMCOT, GA1101R, GA1102R, GA1103R, GA1104R, GA1105R, GA0000T,
     GA1100T, GA1106B;

procedure TGA1110S.bbt_closeClick(Sender: TObject);
begin
     Close;
end;

procedure TGA1110S.FormShow(Sender: TObject);
begin
     with GADMCOS do
     begin
          if CDSet001.Active = False then CDSet001.Active := True; // 학교
          if CDSet012.Active = False then CDSet012.Active := True; // 가족관계
          if CDSet013.Active = False then CDSet013.Active := True; // 군별
          if CDSet014.Active = False then CDSet014.Active := True; // 병과주특기
          if CDSet015.Active = False then CDSet015.Active := True; // 계급
          if CDSet016.Active = False then CDSet016.Active := True; // 제대구분
          if CDSet017.Active = False then CDSet017.Active := True; // 역종
          if CDSet018.Active = False then CDSet018.Active := True; // 미필사유
          if CDSet021.Active = False then CDSet021.Active := True; //학력구분
          if CDSet023.Active = False then CDSet023.Active := True; //전공학과구분
          if CDSet027.Active = False then CDSet027.Active := True; // 종교
          if CDSet028.Active = False then CDSet028.Active := True; // 취미
          if CDSet029.Active = False then CDSet029.Active := True; //
          if CDSet032.Active = False then CDSet032.Active := True; //
          if CDSet034.Active = False then CDSet034.Active := True; // 자격면허
          if CDSet040.Active = False then CDSet040.Active := True; // 원적
          if CDSet042.Active = False then CDSet042.Active := True; // 보훈대상자등급
          if CDSet043.Active = False then CDSet043.Active := True;
          if CDSet045.Active = False then CDSet045.Active := True;
          if CDSetZIP.Active = False then CDSetZIP.Active := True;
          if Lockup_Query.Active = False then Lockup_Query.Active := True;
     end;

     with CDSet_Temp do
     begin
          Sql.Clear;
          Sql.Add('  SELECT DEPT_CD, DEPT_NM FROM  CCDEPART  ');
          Sql.Add('  WHERE GA_YN IS NOT NULL ');
          Sql.Add('  ORDER BY CONVERT(INT,GA_YN),SEQ1 ');
          Open;

          cb_deptcd.ComboItems.Clear;
          First;
          while not Eof do
          begin
               with cb_deptcd.ComboItems.Add do
               begin
                    Strings.Add(FieldByName('DEPT_NM').AsString);
                    Strings.Add(FieldByName('DEPT_CD').AsString);
               end;
               Next;
          end;
     end;
     cb_deptcd.ItemIndex := cb_deptcd.ComboItems.IndexInColumnOf(1, s_UserDept);
end;

procedure TGA1110S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     GA1110S := nil;
     Action := Cafree;
end;

procedure TGA1110S.sg_GridDrawCell(Sender: TObject; ACol, ARow: Integer;
     Rect: TRect; State: TGridDrawState);
begin
     if (ARow >= 0) then
     begin
          StringGrid_DrawCell2(Sender, ACol, ARow, Rect, 1);
     end;

end;

procedure TGA1110S.RadioGroup1Click(Sender: TObject);
begin
     case RadioGroup1.ItemIndex of
          0: begin
                    cb_deptcd.ItemIndex := -1;
                    cb_deptcd.Enabled   := false;
               end;
          1: begin
                    cb_deptcd.ItemIndex := -1;
                    cb_deptcd.Enabled   := False;
                    if CDSet1.Active = True then
                    begin
                         CDSet1.Active := False;
                         CDSet1.Active := True;
                    end;
               end;
          2: begin
                    cb_deptcd.Enabled := True;
                    if CDSet1.Active = True then
                    begin
                         CDSet1.Active := False;
                         CDSet1.Active := True;
                    end;
               end;
     end;
end;

procedure TGA1110S.bbt_findClick(Sender: TObject);
begin
     case RadioGroup1.ItemIndex of
          0: begin
                    if Trim(Edit1.Text) <> '' then
                    begin
                         Select_GAINSA_Grid_Setting(Trim(Edit1.Text), '');
                         Edit1.Text := Trim(CDSet_Temp.FieldByName('ID').AsString);
                         Edit2.Text := Trim(CDSet_Temp.FieldByName('NM').AsString);
                    end;
               end;
          1: begin
                    if CDSet1.Active = True then
                    begin
                         CDSet1.Active := False;
                         CDSet1.Active := True;
                    end;
                    Select_GAINSA_Grid_Setting('', '');
               end;
          2: begin
                    if CDSet1.Active = True then
                    begin
                         CDSet1.Active := False;
                         CDSet1.Active := True;
                    end;
                    Select_GAINSA_Grid_Setting('', Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]));
               end;
     end;
end;


procedure TGA1110S.Select_GAINSA_Grid_Setting(ID, DEPT_CD: string);
var
     nCol, nRow: Integer;
begin

     with CDSet_Temp do
     begin
          Sql.Clear;
          Sql.ADD(' SELECT ID,NM,SSN,DEPT_CD,COST_UNT_CD,JOBTYPE_CD,POSRK_CD,PYSTEP FROM GAINSAMT ');
          Sql.ADD(' WHERE 1  =   1  ');
          if Trim(ID) <> '' then
               Sql.ADD('   AND (ID = ''' + Trim(ID) + '''  OR NM LIKE ''%' + Trim(ID) + '%'') ');
          if Trim(DEPT_CD) <> '' then
               Sql.ADD('   AND DEPT_CD = ''' + Trim(DEPT_CD) + ''' ');
          if CheckBox1.Checked = False then
               Sql.ADD('   AND LTRIM(RTRIM(RET_DTE)) IS NULL ');
          Open;
          First;
          while not Eof do
          begin
               if CDSet1.Active = False then CDSet1.Active := True;
               if CDSet1.Locate('ID', Trim(FieldByName('ID').AsString), []) = False then
               begin
                    with CDSet1 do
                    begin
                         Append;
                         for nCol := 0 to CDSet_Temp.FieldCount - 1 do
                         begin
                              CDSet1.Fields.Fields[nCol].AsVariant := CDSet_Temp.Fields.Fields[nCol].AsVariant;
                         end;
                         Post;
                    end;
               end;
               Next;
          end;
     end;
end;



procedure TGA1110S.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
     if Key = #13 then
     begin
          bbt_findClick(nil);
     end;
end;


function TGA1110S.Return_Master_CodeDate(skey, CDGUBN, CCD: string): string;
var
     wADOQuery: TADOQuery;
     iResult: string;
begin
     iResult := '';
     wADOQuery := TADOQuery.Create(Application);
     wADOQuery.Connection := GADMCOS.ADOConn;
     with wADOQuery do
     begin
          Sql.Clear;
          if skey = '2' then
          begin
               Sql.Add(' SELECT CCD,	CODNAME FROM CCCODEST ');
               Sql.Add(' WHERE 1 = 1 ');
               Sql.Add('   AND CODEGUBN = ''' + Trim(CDGUBN) + ''' ');
               Sql.Add('   AND CCD = ''' + Trim(CCD) + ''' ');
               Sql.Add(' AND YN IN (''Y'', ''y'') ');
               Sql.Add(' ORDER BY CCD,CODNAME ');
          end
          else
          begin
               Sql.Add(' SELECT DEPT_CD,DEPT_NM FROM CCDEPART ');
               Sql.Add(' WHERE 1 = 1 ');
               Sql.Add('   AND DEPT_CD = ''' + Trim(CCD) + ''' ');
          end;
          Open;
          iResult := Fields[1].AsString;
     end;
     wADOQuery.Destroy;
     Result := iResult;
end;




procedure TGA1110S.N1Click(Sender: TObject);
begin
     if CDSet1.Active = False then CDSet1.Active := True;
     if CDSet1.RecordCount > 0 then CDSet1.Delete;
end;

procedure TGA1110S.N2Click(Sender: TObject);
begin
     if CDSet1.Active = True then
     begin
          CDSet1.Active := False;
          CDSet1.Active := True;
     end;
end;

procedure TGA1110S.bbt_PreviewClick(Sender: TObject);
var
     n, nCnt: Integer;
begin
     if CDSet1.RecordCount > 0 then
     begin

          with CDSet1 do
          begin
               if CheckBox2.Checked = True then
               begin
                    GA1102B := TGA1102B.create(Application);
               end
               else
               begin
                    GA1106R := TGA1106R.create(Application);
               end;

               if CheckBox2.Checked = True then
               begin
                    //발령..
                    with GA1102B do
                    begin
                         with GA1102B_CDSet1 do
                         begin
                              Sql.Clear;
                              Sql.Add('SELECT * FROM GAAPOINT ');
                              Sql.Add('WHERE ID = ''' + Trim(CDSet1.FieldByName('ID').AsString) + ''' ');
                              Sql.Add('ORDER BY DTE ,SEQ');
                              Open;
                         end;
                    end;
               end
               else
               begin
                    with GAINSAMT_CDSet do
                    begin
                         Sql.Clear;
                         Sql.Add('SELECT * FROM GAINSAMT');
                         Sql.Add('WHERE ID = ''' + Trim(CDSet1.FieldByName('ID').AsString) + ''' ');
                         Open;

                         if RecordCount > 0 then
                         begin
                              with GA1106R do
                              begin
                                   with GAINSAMT_CDSet do
                                   begin
                                        i_ID.Caption       := FieldByName('ID').AsString;
                                        i_NM.Caption       := FieldByName('NM').AsString;
                                        i_HANMUN_NM.Caption:= FieldByName('HANMUN_NM').AsString;
                                        i_SSN.Caption      := Copy(FieldByName('SSN').AsString, 1, 6) + '-' + Copy(FieldByName('SSN').AsString, 7, 15);
                                        i_BRTH.Caption     := InsertBar(FieldByName('BRTH').AsString);
                                        i_ADDR2.Caption    := FieldByName('ADDR2').AsString;
                                        i_ADDR.Caption     := FieldByName('Lu_ADDR_ZIP').AsString + '  ' + FieldByName('ADDR').AsString;
                                        i_BONKWAN.Caption  := FieldByName('BONKWAN').AsString;
                                        i_DEPT_CD.Caption  := FieldByName('DEPT_NAME').AsString;
                                        i_HGHT.Caption     := FieldByName('HGHT').AsString;
                                        i_BWT.Caption      := FieldByName('BWT').AsString;
                                        QRLabel277.Caption := FieldByName('RLIGN_CD_NAME').AsString;
                                        QRLabel155.Caption := FieldByName('HOUSEH_NAM').AsString;
                                        QRLabel279.Caption := FieldByName('HOBBY_NAME').AsString;

                                        QRLabel273.Caption := '';
                                        QRLabel274.Caption := '';
                                        QRLabel275.Caption := '';
                                        QRLabel276.Caption := '';
                                        QRLabel278.Caption := '';
                                        QRLabel280.Caption := '';
                                        QRLabel271.Caption := '';
                                        QRLabel272.Caption := '';
                                   end;
                              end;
                         end;
                    end;
                    with GAPHOTOT_CDSet do
                    begin
                         Sql.Clear;
                         Sql.Add('SELECT PHOTO FROM GAPHOTOT ');
                         Sql.Add('WHERE ID = ''' + Trim(CDSet1.FieldByName('ID').AsString) + ''' ');
                         Open;
                    end;

                    with GA1106R do
                    begin
                         QRLabel107.Caption := ''; QRLabel196.Caption := ''; QRLabel197.Caption := ''; QRLabel198.Caption := ''; QRLabel199.Caption := '';
                         QRLabel108.Caption := ''; QRLabel204.Caption := ''; QRLabel205.Caption := ''; QRLabel206.Caption := ''; QRLabel207.Caption := '';
                         QRLabel110.Caption := ''; QRLabel200.Caption := ''; QRLabel201.Caption := ''; QRLabel202.Caption := ''; QRLabel203.Caption := '';
                         QRLabel116.Caption := ''; QRLabel208.Caption := ''; QRLabel209.Caption := ''; QRLabel210.Caption := ''; QRLabel211.Caption := '';
                    end;
                    //학위...
                    with GASCHOLT_CDSet do
                    begin
                         Sql.Clear;
                         Sql.Add('SELECT * FROM GASCHOLT ');
                         Sql.Add('WHERE ID = ''' + Trim(CDSet1.FieldByName('ID').AsString) + ''' ');
                         Sql.Add('ORDER BY SCHOLAR_SDTE DESC ');
                         Open;
                         if RecordCount > 0 then
                         begin
                              n := 1;
                              First;
                              while not Eof do
                              begin
                                   with GA1106R do
                                   begin
                                        with GASCHOLT_CDSet do
                                        begin
                                             case n of
                                                  1: begin
                                                            QRLabel107.Caption := InsertBar(FieldByName('SCHOLAR_SDTE').AsString) + ' ~ ' + InsertBar(FieldByName('SCHOLAR_EDTE').AsString);
                                                            QRLabel196.Caption := FieldByName('SCHOOL_NM_CD').AsString;
                                                            QRLabel197.Caption := '';
                                                            QRLabel198.Caption := FieldByName('SUBJECT_NM').AsString;
                                                            QRLabel199.Caption := FieldByName('MAJ2_NM').AsString;
                                                       end;
                                                  2: begin
                                                            QRLabel108.Caption := InsertBar(FieldByName('SCHOLAR_SDTE').AsString) + ' ~ ' + InsertBar(FieldByName('SCHOLAR_EDTE').AsString);
                                                            QRLabel204.Caption := FieldByName('SCHOOL_NM_CD').AsString;
                                                            QRLabel205.Caption := '';
                                                            QRLabel206.Caption := FieldByName('SUBJECT_NM').AsString;
                                                            QRLabel207.Caption := FieldByName('MAJ2_NM').AsString;
                                                       end;
                                                  3: begin
                                                            QRLabel110.Caption := InsertBar(FieldByName('SCHOLAR_SDTE').AsString) + ' ~ ' + InsertBar(FieldByName('SCHOLAR_EDTE').AsString);
                                                            QRLabel200.Caption := FieldByName('SCHOOL_NM_CD').AsString;
                                                            QRLabel201.Caption := '';
                                                            QRLabel202.Caption := FieldByName('SUBJECT_NM').AsString;
                                                            QRLabel203.Caption := FieldByName('MAJ2_NM').AsString;
                                                       end;
                                                  4: begin
                                                            QRLabel116.Caption := InsertBar(FieldByName('SCHOLAR_SDTE').AsString) + ' ~ ' + InsertBar(FieldByName('SCHOLAR_EDTE').AsString);
                                                            QRLabel208.Caption := FieldByName('SCHOOL_NM_CD').AsString;
                                                            QRLabel209.Caption := '';
                                                            QRLabel210.Caption := FieldByName('SUBJECT_NM').AsString;
                                                            QRLabel211.Caption := FieldByName('MAJ2_NM').AsString;
                                                       end;
                                             end;
                                        end;
                                   end;
                                   Inc(n);
                                   Next;
                              end;

                         end;
                    end;

                    with GA1106R do
                    begin
                         i_FAMLY_CD1.Caption := ''; i_FAMLY_NM1.Caption := ''; i_FSSN1.Caption := ''; i_SCHORLAR_CD1.Caption := ''; i_JOB_CD1.Caption := '';
                         i_FAMLY_CD2.Caption := ''; i_FAMLY_NM2.Caption := ''; i_FSSN2.Caption := ''; i_SCHORLAR_CD2.Caption := ''; i_JOB_CD2.Caption := '';
                         i_FAMLY_CD3.Caption := ''; i_FAMLY_NM3.Caption := ''; i_FSSN3.Caption := ''; i_SCHORLAR_CD3.Caption := ''; i_JOB_CD3.Caption := '';
                         i_FAMLY_CD4.Caption := ''; i_FAMLY_NM4.Caption := ''; i_FSSN4.Caption := ''; i_SCHORLAR_CD4.Caption := ''; i_JOB_CD4.Caption := '';
                         i_FAMLY_CD5.Caption := ''; i_FAMLY_NM5.Caption := ''; i_FSSN5.Caption := ''; i_SCHORLAR_CD5.Caption := ''; i_JOB_CD5.Caption := '';
                         i_FAMLY_CD6.Caption := ''; i_FAMLY_NM6.Caption := ''; i_FSSN6.Caption := ''; i_SCHORLAR_CD6.Caption := ''; i_JOB_CD6.Caption := '';
                    end;
                    //가족사항
                    with GAFAMLYT_CDSet do
                    begin
                         Sql.Clear;
                         Sql.Add('SELECT * FROM GAFAMLYT ');
                         Sql.Add('WHERE ID = ''' + Trim(CDSet1.FieldByName('ID').AsString) + ''' ');
                         Sql.Add('ORDER BY FAMLY_CD ');
                         Open;
                         if RecordCount > 0 then
                         begin
                              n := 1;
                              First;
                              while not Eof do
                              begin
                                   with GA1106R do
                                   begin
                                        with GAFAMLYT_CDSet do
                                        begin
                                             case n of
                                                  1: begin
                                                            i_FAMLY_CD1.Caption := FieldByName('FAMLY_CD_NAME').AsString; i_FAMLY_NM1.Caption := FieldByName('FAMLY_NM').AsString; i_FSSN1.Caption := Copy(FieldByName('SSN').AsString, 1, 6) + '-' + Copy(FieldByName('SSN').AsString, 7, 10); i_SCHORLAR_CD1.Caption := FieldByName('Lu_SCHOLAR_CD').AsString; i_JOB_CD1.Caption := FieldByName('Lu_JOB_CD').AsString;
                                                       end;
                                                  2: begin
                                                            i_FAMLY_CD2.Caption := FieldByName('FAMLY_CD_NAME').AsString; i_FAMLY_NM2.Caption := FieldByName('FAMLY_NM').AsString; i_FSSN2.Caption := Copy(FieldByName('SSN').AsString, 1, 6) + '-' + Copy(FieldByName('SSN').AsString, 7, 10); i_SCHORLAR_CD2.Caption := FieldByName('Lu_SCHOLAR_CD').AsString; i_JOB_CD2.Caption := FieldByName('Lu_JOB_CD').AsString;
                                                       end;
                                                  3: begin
                                                            i_FAMLY_CD3.Caption := FieldByName('FAMLY_CD_NAME').AsString; i_FAMLY_NM3.Caption := FieldByName('FAMLY_NM').AsString; i_FSSN3.Caption := Copy(FieldByName('SSN').AsString, 1, 6) + '-' + Copy(FieldByName('SSN').AsString, 7, 10); i_SCHORLAR_CD3.Caption := FieldByName('Lu_SCHOLAR_CD').AsString; i_JOB_CD3.Caption := FieldByName('Lu_JOB_CD').AsString;
                                                       end;
                                                  4: begin
                                                            i_FAMLY_CD4.Caption := FieldByName('FAMLY_CD_NAME').AsString; i_FAMLY_NM4.Caption := FieldByName('FAMLY_NM').AsString; i_FSSN4.Caption := Copy(FieldByName('SSN').AsString, 1, 6) + '-' + Copy(FieldByName('SSN').AsString, 7, 10); i_SCHORLAR_CD4.Caption := FieldByName('Lu_SCHOLAR_CD').AsString; i_JOB_CD4.Caption := FieldByName('Lu_JOB_CD').AsString;
                                                       end;
                                                  5: begin
                                                            i_FAMLY_CD5.Caption := FieldByName('FAMLY_CD_NAME').AsString; i_FAMLY_NM5.Caption := FieldByName('FAMLY_NM').AsString; i_FSSN5.Caption := Copy(FieldByName('SSN').AsString, 1, 6) + '-' + Copy(FieldByName('SSN').AsString, 7, 10); i_SCHORLAR_CD5.Caption := FieldByName('Lu_SCHOLAR_CD').AsString; i_JOB_CD5.Caption := FieldByName('Lu_JOB_CD').AsString;
                                                       end;
                                                  6: begin
                                                            i_FAMLY_CD6.Caption := FieldByName('FAMLY_CD_NAME').AsString; i_FAMLY_NM6.Caption := FieldByName('FAMLY_NM').AsString; i_FSSN6.Caption := Copy(FieldByName('SSN').AsString, 1, 6) + '-' + Copy(FieldByName('SSN').AsString, 7, 10); i_SCHORLAR_CD6.Caption := FieldByName('Lu_SCHOLAR_CD').AsString; i_JOB_CD6.Caption := FieldByName('Lu_JOB_CD').AsString;
                                                       end;
                                             end;
                                        end;
                                   end;
                                   Inc(n);
                                   Next;
                              end;

                         end;
                    end;


                    //자격면허
                    with GA1106R do
                    begin
                         i_LIC_CD1.Caption := ''; i_LIC_NO1.Caption := ''; i_LIC_ACQ_DTE1.Caption := ''; i_ORGN_CD1.Caption := '';
                         i_LIC_CD2.Caption := ''; i_LIC_NO2.Caption := ''; i_LIC_ACQ_DTE2.Caption := ''; i_ORGN_CD2.Caption := '';
                         i_LIC_CD3.Caption := ''; i_LIC_NO3.Caption := ''; i_LIC_ACQ_DTE3.Caption := ''; i_ORGN_CD3.Caption := '';
                         i_LIC_CD4.Caption := ''; i_LIC_NO4.Caption := ''; i_LIC_ACQ_DTE4.Caption := ''; i_ORGN_CD4.Caption := '';
                    end;
                    with GAQULICT_CDSet do
                    begin
                         Sql.Clear;
                         Sql.Add('SELECT * FROM GAQULICT ');
                         Sql.Add('WHERE ID = ''' + Trim(CDSet1.FieldByName('ID').AsString) + ''' ');
                         Open;
                         if RecordCount > 0 then
                         begin
                              n := 1;
                              First;
                              while not Eof do
                              begin
                                   with GA1106R do
                                   begin
                                        with GAQULICT_CDSet do
                                        begin
                                             case n of
                                                  1: begin
                                                            i_LIC_CD1.Caption := FieldByName('LIC_NM').AsString; i_LIC_NO1.Caption := FieldByName('LIC_NO').AsString; i_LIC_ACQ_DTE1.Caption := InsertBar(FieldByName('LIC_ACQ_DTE').AsString); i_ORGN_CD1.Caption := FieldByName('Lu_ORGN_CD').AsString;
                                                       end;
                                                  2: begin
                                                            i_LIC_CD2.Caption := FieldByName('LIC_NM').AsString; i_LIC_NO2.Caption := FieldByName('LIC_NO').AsString; i_LIC_ACQ_DTE2.Caption := InsertBar(FieldByName('LIC_ACQ_DTE').AsString); i_ORGN_CD2.Caption := FieldByName('Lu_ORGN_CD').AsString;
                                                       end;
                                                  3: begin
                                                            i_LIC_CD3.Caption := FieldByName('LIC_NM').AsString; i_LIC_NO3.Caption := FieldByName('LIC_NO').AsString; i_LIC_ACQ_DTE3.Caption := InsertBar(FieldByName('LIC_ACQ_DTE').AsString); i_ORGN_CD3.Caption := FieldByName('Lu_ORGN_CD').AsString;
                                                       end;
                                                  4: begin
                                                            i_LIC_CD4.Caption := FieldByName('LIC_NM').AsString; i_LIC_NO4.Caption := FieldByName('LIC_NO').AsString; i_LIC_ACQ_DTE4.Caption := InsertBar(FieldByName('LIC_ACQ_DTE').AsString); i_ORGN_CD4.Caption := FieldByName('Lu_ORGN_CD').AsString;
                                                       end;
                                             end;
                                        end;
                                   end;
                                   Inc(n);
                                   Next;
                              end;
                         end;
                    end;
               //상벌
               with GA1106R do
               begin
                    i_GIV_DTE1.Caption := ''; i_AWARD_CD1.Caption := ''; i_REM1.Caption := ''; i_GIV_ORGN_CD1.Caption := '';
                    i_GIV_DTE2.Caption := ''; i_AWARD_CD2.Caption := ''; i_REM2.Caption := ''; i_GIV_ORGN_CD2.Caption := '';
                    i_GIV_DTE3.Caption := ''; i_AWARD_CD3.Caption := ''; i_REM3.Caption := ''; i_GIV_ORGN_CD3.Caption := '';
                    i_GIV_DTE4.Caption := ''; i_AWARD_CD4.Caption := ''; i_REM4.Caption := ''; i_GIV_ORGN_CD4.Caption := '';
                    i_GIV_DTE5.Caption := ''; i_AWARD_CD5.Caption := ''; i_REM5.Caption := ''; i_GIV_ORGN_CD5.Caption := '';
               end;

               with CDSet8 do
               begin
                    Sql.Clear;
                    Sql.Add('SELECT * FROM GAAWARDT ');
                    Sql.Add('WHERE ID = ''' + Trim(CDSet1.FieldByName('ID').AsString) + ''' ');
                    Sql.Add('ORDER BY GIV_DTE DESC ');
                    Open;
                         if RecordCount > 0 then
                         begin
                              n := 1;
                              First;
                              while not Eof do
                              begin
                                   with GA1106R do
                                   begin
                                        with CDSet8 do
                                        begin
                                             case n of
                                                  1: begin
                                                            i_GIV_DTE1.Caption := InsertBar(FieldByName('GIV_DTE').AsString); i_AWARD_CD1.Caption := FieldByName('Lu_AWARD_CD').AsString; i_REM1.Caption := FieldByName('REM').AsString; i_GIV_ORGN_CD1.Caption := FieldByName('Lu_GIV_ORGN_CD').AsString;
                                                       end;
                                                  2: begin
                                                            i_GIV_DTE2.Caption := InsertBar(FieldByName('GIV_DTE').AsString); i_AWARD_CD2.Caption := FieldByName('Lu_AWARD_CD').AsString; i_REM2.Caption := FieldByName('REM').AsString; i_GIV_ORGN_CD2.Caption := FieldByName('Lu_GIV_ORGN_CD').AsString;
                                                       end;
                                                  3: begin
                                                            i_GIV_DTE3.Caption := InsertBar(FieldByName('GIV_DTE').AsString); i_AWARD_CD3.Caption := FieldByName('Lu_AWARD_CD').AsString; i_REM3.Caption := FieldByName('REM').AsString; i_GIV_ORGN_CD3.Caption := FieldByName('Lu_GIV_ORGN_CD').AsString;
                                                       end;
                                                  4: begin
                                                            i_GIV_DTE4.Caption := InsertBar(FieldByName('GIV_DTE').AsString); i_AWARD_CD4.Caption := FieldByName('Lu_AWARD_CD').AsString; i_REM4.Caption := FieldByName('REM').AsString; i_GIV_ORGN_CD4.Caption := FieldByName('Lu_GIV_ORGN_CD').AsString;
                                                       end;
                                                  5: begin
                                                            i_GIV_DTE5.Caption := InsertBar(FieldByName('GIV_DTE').AsString); i_AWARD_CD5.Caption := FieldByName('Lu_AWARD_CD').AsString; i_REM5.Caption := FieldByName('REM').AsString; i_GIV_ORGN_CD5.Caption := FieldByName('Lu_GIV_ORGN_CD').AsString;
                                                       end;
                                             end;
                                        end;
                                   end;
                                   Inc(n);
                                   Next;
                              end;
                         end;

               end;

               //연수
               with GA1106R do
               begin
                    QRLabel115.Caption := ''; QRLabel212.Caption := ''; QRLabel213.Caption := '';
                    QRLabel112.Caption := ''; QRLabel216.Caption := ''; QRLabel217.Caption := '';
                    QRLabel119.Caption := ''; QRLabel214.Caption := ''; QRLabel215.Caption := '';
                    QRLabel120.Caption := ''; QRLabel218.Caption := ''; QRLabel219.Caption := '';
               end;


               // 외 국 시 찰 및 수 학
               with GA1106R do
               begin
                    QRLabel123.Caption := ''; QRLabel261.Caption := ''; QRLabel262.Caption := '';
                    QRLabel125.Caption := ''; QRLabel265.Caption := ''; QRLabel266.Caption := '';
                    QRLabel126.Caption := ''; QRLabel263.Caption := ''; QRLabel264.Caption := '';
                    QRLabel129.Caption := ''; QRLabel267.Caption := ''; QRLabel268.Caption := '';
               end;
               end;


               if CheckBox2.Checked = True then
               begin
                  if Sender.ClassName = 'bbt_print' then
                    GA1102B.QuickRep1.Print
                  else
                    GA1102B.QuickRep1.Preview;
                    GA1102B.Free;
               end
               else
               begin
                  if Sender.ClassName = 'bbt_print' then
                    GA1106R.QuickRep1.Print
                  else
                    GA1106R.QuickRep1.Preview;
                    GA1106R.Free;
               end;
          end; //with
     end;
end;

procedure TGA1110S.bbt_printClick(Sender: TObject);
begin
  bbt_PreviewClick(bbt_print);
end;

end.

