unit GB5100T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, BaseGrid, AdvGrid, AdvCGrid, ExtCtrls, RzPanel, RzRadGrp,
  StdCtrls, Buttons, Spin, DB, ADODB;

type
  TGB5100S = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    AdvColumnGrid2: TAdvColumnGrid;
    AdvColumnGrid1: TAdvColumnGrid;
    RzPanel1: TRzPanel;
    RzPanel2: TRzPanel;
    RzPanel3: TRzPanel;
    sedt_S_Y: TSpinEdit;
    Label1: TLabel;
    sedt_S_M: TSpinEdit;
    Label2: TLabel;
    sedt_P_Y: TSpinEdit;
    Label3: TLabel;
    sedt_P_M: TSpinEdit;
    Label4: TLabel;
    sedt_R_Y: TSpinEdit;
    Label5: TLabel;
    sedt_R_M: TSpinEdit;
    Label6: TLabel;
    BitBtn5: TBitBtn;
    BitBtn6: TBitBtn;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    bbt_clear: TBitBtn;
    BitBtn4: TBitBtn;
    rg_P_CLS: TRzRadioGroup;
    RzPanel4: TRzPanel;
    RzPanel5: TRzPanel;
    ck_END_YN: TCheckBox;
    lbl_END_YN: TLabel;
    CdSet1: TADOQuery;
    rg_G_CLS: TRzRadioGroup;
    Button1: TButton;
    BitBtn7: TBitBtn;
    Label7: TLabel;
    CheckBox1: TCheckBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure AdvColumnGrid1GetCellColor(Sender: TObject; ARow,
      ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure AdvColumnGrid1CanEditCell(Sender: TObject; ARow,
      ACol: Integer; var CanEdit: Boolean);
    procedure FormShow(Sender: TObject);
    procedure BitBtn6Click(Sender: TObject);
    procedure bbt_clearClick(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure AdvColumnGrid1EditCellDone(Sender: TObject; ACol,
      ARow: Integer);
    procedure BitBtn7Click(Sender: TObject);
  private
    { Private declarations }

    procedure InitControl;
    procedure DispyGridHeader;
    procedure DispyGridLeft;
    procedure InitGrid(aGrid: TAdvColumnGrid);

    procedure SetQry_GBDUCTTAX(aQry: TADOQuery);
    procedure SetQry_GBDUCTTAXD(aQry: TADOQuery);
    procedure Disp_GBDUCTTAX(aQry: TADOQuery; aGrid: TAdvColumnGrid);
    procedure Disp_GBDUCTTAXD(aQry: TADOQuery; aGrid: TAdvColumnGrid);
    function  IsExist(aQry: TAdoQuery; S_YM, P_YM, R_YM, RE_CLS, RP_CLS, aTBL_NM: String): Boolean; // 신고서제출마감일, 급여지급월, 귀속년월, 원천세신고구분(정기/수정), 구분(매월/반기)
    procedure DeleteData(aQry: TAdoQuery; S_YM, P_YM, R_YM, RE_CLS, RP_CLS, aTBL_NM: String);
    procedure Save_GBDUCTTAX(aQry: TADOQuery;  aGrid: TADVColumnGrid);
    procedure Save_GBDUCTTAXD(aQry: TADOQuery; aGrid: TADVColumnGrid);

    function  Rtn_CDToIdx(aGrid: TAdvColumnGrid; CD: String): Integer;
    procedure EXEC_END_CLS(aQry: TADOQuery; S_YM, P_YM, R_YM, RE_CLS, RP_CLS, IsEND: String);
    function  GetSysDate: String;

    procedure GetSG_Sal(PY_DT: String);
    procedure GetDW_Sql(PY_DT: String; IsSame: Boolean);
    procedure GetRT_Sal(PY_DT: String);
    procedure GetYE_Sal(PY_DT: String);

    procedure SetQryDW_D(PY_DT: String; aQry: TADOQuery);
    procedure SetQryDW_S(PY_DT: String; aQry: TADOQuery);


    procedure Calc_TOT_S(SCode: String);
    procedure Calc_TOT_S_B;
    procedure Calc_TOT_R;

  public
    { Public declarations }
  end;

var
  GB5100S: TGB5100S;

implementation

uses
   GBDMT, mUtils;

{$R *.dfm}

procedure TGB5100S.SetQry_GBDUCTTAX(aQry: TADOQuery);
begin
   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT SUBMIT_YM,                           ');
      SQL.Add('        PAY_YM,                              ');
      SQL.Add('        REVERT_YM,                           ');
      SQL.Add('        REG_CLS,                             ');
      SQL.Add('        RPT_CLS,                             ');
      SQL.Add('        REVERT_YR,                           ');
      SQL.Add('        SUB_YN,                              ');
      SQL.Add('        YRENDTAX_YN,                         ');
      SQL.Add('        WRITE_DTE,                           ');
      SQL.Add('        DL_INCM_YN,                          ');
      SQL.Add('        T_B_NRTN_TAX,                        ');
      SQL.Add('        T_RTN_TAX,                           ');
      SQL.Add('        T_SUBSTR_AMT,                        ');
      SQL.Add('        T_GRTN_AMT,                          ');
      SQL.Add('        T_TRT_PROT,                          ');
      SQL.Add('        T_ETC_AMT,                           ');
      SQL.Add('        T_ST_RTN_TAX,                        ');
      SQL.Add('        T_M_ST_RTN_TAX,                      ');
      SQL.Add('        T_S_ST_RTN_TAX,                      ');
      SQL.Add('        T_RTN_APP_AMT,                       ');
      SQL.Add('        END_CLS                              ');
      SQL.Add('   FROM GBDUCTTAX                            ');
      SQL.Add('  WHERE SUBMIT_YM  = :SUBMIT_YM              ');
      SQL.Add('    AND PAY_YM     = :PAY_YM                 ');
      SQL.Add('    AND REVERT_YM  = :REVERT_YM              ');
      SQL.Add('    AND REG_CLS    = :REG_CLS                ');
      SQL.Add('    AND RPT_CLS    = :RPT_CLS                ');

      Parameters.ParamByName('SUBMIT_YM').Value := IntToStr(sedt_S_Y.Value) + FormatFloat('00', sedt_S_M.Value);
      Parameters.ParamByName('PAY_YM').Value    := IntToStr(sedt_P_Y.Value) + FormatFloat('00', sedt_P_M.Value);
      Parameters.ParamByName('REVERT_YM').Value := IntToStr(sedt_R_Y.Value) + FormatFloat('00', sedt_R_M.Value);

      Parameters.ParamByName('REG_CLS').Value   := IntToStr(rg_P_CLS.ItemIndex + 1);     // 정기/수정
      Parameters.ParamByName('RPT_CLS').Value   := IntToStr(rg_G_CLS.ItemIndex + 1);     // 매월/반기

      Open;
   end;
end;

procedure TGB5100S.SetQry_GBDUCTTAXD(aQry: TADOQuery);
begin
   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT TAX_CD,                              ');
      SQL.Add('        PY_INCM_NM,                          ');
      SQL.Add('        PY_INCM_TAMT,                        ');
      SQL.Add('        CL_INCM_TAX,                         ');
      SQL.Add('        CL_FRM_S_TAX,                        ');
      SQL.Add('        CL_AD_TAX,                           ');
      SQL.Add('        M_ST_RTN_TAX,                        ');
      SQL.Add('        PY_INCM_TAX,                         ');
      SQL.Add('        PY_SFM_TAX, PY_RES_TAX               ');
      SQL.Add('   FROM GBDUCTTAXD                           ');
      SQL.Add('  WHERE SUBMIT_YM  = :SUBMIT_YM              ');
      SQL.Add('    AND PAY_YM     = :PAY_YM                 ');
      SQL.Add('    AND REVERT_YM  = :REVERT_YM              ');
      SQL.Add('    AND REG_CLS    = :REG_CLS                ');
      SQL.Add('    AND RPT_CLS    = :RPT_CLS                ');
      SQL.Add(' ORDER BY TAX_CD                             ');

      Parameters.ParamByName('SUBMIT_YM').Value := IntToStr(sedt_S_Y.Value) + FormatFloat('00', sedt_S_M.Value);
      Parameters.ParamByName('PAY_YM').Value    := IntToStr(sedt_P_Y.Value) + FormatFloat('00', sedt_P_M.Value);
      Parameters.ParamByName('REVERT_YM').Value := IntToStr(sedt_R_Y.Value) + FormatFloat('00', sedt_R_M.Value);

      Parameters.ParamByName('REG_CLS').Value   := IntToStr(rg_P_CLS.ItemIndex + 1);     // 정기/수정
      Parameters.ParamByName('RPT_CLS').Value   := IntToStr(rg_G_CLS.ItemIndex + 1);     // 매월/반기

      Open;
   end;
end;

procedure TGB5100S.Disp_GBDUCTTAX(aQry: TADOQuery; aGrid: TAdvColumnGrid);
begin
   if aQry.RecordCount < 1 then exit;

   with aGrid do
   begin
      Cells[0,4] := IntToStr(aQry.FieldByName('T_B_NRTN_TAX').AsInteger);     // 전월미환급 세액
      Cells[1,4] := IntToStr(aQry.FieldByName('T_RTN_TAX').AsInteger);        // 기환급 신청세액
      Cells[2,4] := IntToStr(aQry.FieldByName('T_SUBSTR_AMT').AsInteger);     // 차감잔액
      Cells[3,4] := IntToStr(aQry.FieldByName('T_GRTN_AMT').AsInteger);       // 일반환급
      Cells[4,4] := IntToStr(aQry.FieldByName('T_TRT_PROT').AsInteger);       // 신탁재산
      Cells[5,4] := IntToStr(aQry.FieldByName('T_ETC_AMT').AsInteger);        // 기타
      Cells[6,4] := IntToStr(aQry.FieldByName('T_ST_RTN_TAX').AsInteger);     // 조정대상
      Cells[7,4] := IntToStr(aQry.FieldByName('T_M_ST_RTN_TAX').AsInteger);   // 당월조정
      Cells[8,4] := IntToStr(aQry.FieldByName('T_S_ST_RTN_TAX').AsInteger);   // 차월이월 환급세액
      Cells[9,4] := IntToStr(aQry.FieldByName('T_RTN_APP_AMT').AsInteger);    // 환급신청액

      ck_END_YN.Checked := (AnsiCompareText(Trim(aQry.FieldByName('END_CLS').AsString), 'Y') = 0);

      lbl_END_YN.Visible := ck_END_YN.Checked;

   end;
end;

function TGB5100S.Rtn_CDToIdx(aGrid: TAdvColumnGrid; CD: String): Integer;
var
  i: Integer;
begin
   Result := 0;
   for i:=0 to aGrid.RowCount-1 do
   begin
      if AnsiCompareText(Trim(aGrid.Cells[2,i+1]), CD) = 0 then
      begin
         Result := i;
         exit;
      end;
   end;
end;

procedure TGB5100S.EXEC_END_CLS(aQry: TADOQuery; S_YM, P_YM, R_YM, RE_CLS, RP_CLS, IsEND: String);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;

      Sql.Add('UPDATE GBDUCTTAX SET                            ');
      SQL.Add('     END_CLS = :END_CLS,                        ');
      SQL.Add('     EDIT_DT = CONVERT(CHAR(8),GETDATE(),112),  ');
      SQL.Add('     EDIT_ID = :EDIT_ID                         ');
      SQL.Add('  WHERE SUBMIT_YM  = :SUBMIT_YM                 ');
      SQL.Add('    AND PAY_YM     = :PAY_YM                    ');
      SQL.Add('    AND REVERT_YM  = :REVERT_YM                 ');
      SQL.Add('    AND REG_CLS    = :REG_CLS                   ');
      SQL.Add('    AND RPT_CLS    = :RPT_CLS                   ');

      Parameters.ParamByName('END_CLS').Value   := IsEND;
      Parameters.ParamByName('SUBMIT_YM').Value := S_YM;
      Parameters.ParamByName('PAY_YM').Value    := P_YM;
      Parameters.ParamByName('REVERT_YM').Value := R_YM;
      Parameters.ParamByName('REG_CLS').Value   := RE_CLS;
      Parameters.ParamByName('RPT_CLS').Value   := RP_CLS;
      Parameters.ParamByName('EDIT_ID').Value   := s_UserId;

      ExecSql;
   end;
end;

procedure TGB5100S.Disp_GBDUCTTAXD(aQry: TADOQuery; aGrid: TAdvColumnGrid);
var
  i, RIdx: Integer;
begin
   if aQry.RecordCount < 1 then exit;

   aQry.First;
   for i:=0 to aQry.RecordCount-1 do
   begin
      RIdx := Rtn_CDToIdx(aGrid, Trim(aQry.FieldByName('TAX_CD').AsString));
      if RIdx <= 0 then Continue;

      with aGrid do
      begin
         Cells[3, RIdx+1]  := IntToStr(aQry.FieldByName('PY_INCM_NM').AsInteger);    // 인원(소득지급)
         Cells[4, RIdx+1]  := IntToStr(aQry.FieldByName('PY_INCM_TAMT').AsInteger);  // 총지급액(소득지급)
         Cells[5, RIdx+1]  := IntToStr(aQry.FieldByName('CL_INCM_TAX').AsInteger);   // 소득세등(징수세액)
         Cells[6, RIdx+1]  := IntToStr(aQry.FieldByName('CL_FRM_S_TAX').AsInteger);  // 농어촌특별세(징수세액)
         Cells[7, RIdx+1]  := IntToStr(aQry.FieldByName('CL_AD_TAX').AsInteger);     // 가산세(징수세액)
         Cells[8, RIdx+1]  := IntToStr(aQry.FieldByName('M_ST_RTN_TAX').AsInteger);  // 당월조정 환급세액
         Cells[9, RIdx+1]  := IntToStr(aQry.FieldByName('PY_INCM_TAX').AsInteger);   // 소득세등(가산세포함)
         Cells[10,RIdx+1] := IntToStr(aQry.FieldByName('PY_SFM_TAX').AsInteger);    // 농어촌 특별세
         Cells[11,RIdx+1] := IntToStr(aQry.FieldByName('PY_RES_TAX').AsInteger);    // 농어촌 특별세
      end;
      aQry.Next;
   end;

end;

function TGB5100S.IsExist(aQry: TAdoQuery; S_YM, P_YM, R_YM, RE_CLS, RP_CLS, aTBL_NM: String): Boolean; // 신고서제출마감일, 급여지급월, 귀속년월, 원천세신고구분(정기/수정), 구분(매월/반기)
begin
   Result := False;
   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT *                                    ');
      SQL.Add('   FROM ' + Trim(aTBL_NM) + '                ');
      SQL.Add('  WHERE SUBMIT_YM  = :SUBMIT_YM              ');
      SQL.Add('    AND PAY_YM     = :PAY_YM                 ');
      SQL.Add('    AND REVERT_YM  = :REVERT_YM              ');
      SQL.Add('    AND REG_CLS    = :REG_CLS                ');
      SQL.Add('    AND RPT_CLS    = :RPT_CLS                ');

//      Parameters.ParamByName('TBL_NM').Value    := aTBL_NM;
      Parameters.ParamByName('SUBMIT_YM').Value := S_YM;
      Parameters.ParamByName('PAY_YM').Value    := P_YM;
      Parameters.ParamByName('REVERT_YM').Value := R_YM;
      Parameters.ParamByName('REG_CLS').Value   := RE_CLS;
      Parameters.ParamByName('RPT_CLS').Value   := RP_CLS;

      Open;

      if RecordCount > 0 then
         Result := True;
   end;
end;

procedure TGB5100S.DeleteData(aQry: TAdoQuery; S_YM, P_YM, R_YM, RE_CLS, RP_CLS, aTBL_NM: String);
begin
   if not IsExist(aQry, S_YM, P_YM, R_YM, RE_CLS, RP_CLS, aTBL_NM) then exit;

   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' DELETE FROM ' + Trim(aTBL_NM) + '           ');
      SQL.Add('  WHERE SUBMIT_YM  = :SUBMIT_YM              ');
      SQL.Add('    AND PAY_YM     = :PAY_YM                 ');
      SQL.Add('    AND REVERT_YM  = :REVERT_YM              ');
      SQL.Add('    AND REG_CLS    = :REG_CLS                ');
      SQL.Add('    AND RPT_CLS    = :RPT_CLS                ');

//      Parameters.ParamByName('TBL_NM').Value    := aTBL_NM;
      Parameters.ParamByName('SUBMIT_YM').Value := S_YM;
      Parameters.ParamByName('PAY_YM').Value    := P_YM;
      Parameters.ParamByName('REVERT_YM').Value := R_YM;
      Parameters.ParamByName('REG_CLS').Value   := RE_CLS;
      Parameters.ParamByName('RPT_CLS').Value   := RP_CLS;

      ExecSQL;
   end;

end;

procedure TGB5100S.Save_GBDUCTTAX(aQry: TADOQuery;  aGrid: TADVColumnGrid);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' INSERT INTO GBDUCTTAX (  SUBMIT_YM,                         ');     
      Sql.Add('                          PAY_YM,                            ');     
      Sql.Add('                          REVERT_YM,                         ');     
      Sql.Add('                          REG_CLS,                           ');     
      Sql.Add('                          RPT_CLS,                           ');     
      Sql.Add('                          REVERT_YR,                         ');     
      Sql.Add('                          SUB_YN,                            ');     
      Sql.Add('                          YRENDTAX_YN,                       ');     
      Sql.Add('                          WRITE_DTE,                         ');     
      Sql.Add('                          DL_INCM_YN,                        ');     
      Sql.Add('                          T_B_NRTN_TAX,                      ');
      Sql.Add('                          T_RTN_TAX,                         ');     
      Sql.Add('                          T_SUBSTR_AMT,                      ');     
      Sql.Add('                          T_GRTN_AMT,                        ');     
      Sql.Add('                          T_TRT_PROT,                        ');     
      Sql.Add('                          T_ETC_AMT,                         ');     
      Sql.Add('                          T_ST_RTN_TAX,                      ');     
      Sql.Add('                          T_M_ST_RTN_TAX,                    ');     
      Sql.Add('                          T_S_ST_RTN_TAX,                    ');
      Sql.Add('                          T_RTN_APP_AMT,                    ');      
      Sql.Add('                          END_CLS,                           ');
      Sql.Add('                          EDIT_DT,                           ');
      Sql.Add('                          EDIT_ID                           )');
      Sql.Add('           VALUES      (  :SUBMIT_YM,                        ');
      Sql.Add('                          :PAY_YM,                           ');
      Sql.Add('                          :REVERT_YM,                        ');
      Sql.Add('                          :REG_CLS,                          ');
      Sql.Add('                          :RPT_CLS,                          ');
      Sql.Add('                          :REVERT_YR,                        ');
      Sql.Add('                          :SUB_YN,                           ');
      Sql.Add('                          :YRENDTAX_YN,                      ');
      Sql.Add('                          CONVERT(CHAR(8),GETDATE(),112),    ');
      Sql.Add('                          :DL_INCM_YN,                       ');
      Sql.Add('                          :T_B_NRTN_TAX,                     ');
      Sql.Add('                          :T_RTN_TAX,                        ');
      Sql.Add('                          :T_SUBSTR_AMT,                     ');
      Sql.Add('                          :T_GRTN_AMT,                       ');
      Sql.Add('                          :T_TRT_PROT,                       ');
      Sql.Add('                          :T_ETC_AMT,                        ');
      Sql.Add('                          :T_ST_RTN_TAX,                     ');
      Sql.Add('                          :T_M_ST_RTN_TAX,                   ');
      Sql.Add('                          :T_S_ST_RTN_TAX,                   ');
      Sql.Add('                          :T_RTN_APP_AMT,                    ');
      Sql.Add('                          :END_CLS,                          ');
      Sql.Add('                          CONVERT(CHAR(8),GETDATE(),112),    ');
      Sql.Add('                          :EDIT_ID                          )');

      Parameters.ParamByName('SUBMIT_YM').Value      := IntToStr(sedt_S_Y.Value) + FormatFloat('00', sedt_S_M.Value);
      Parameters.ParamByName('PAY_YM').Value         := IntToStr(sedt_P_Y.Value) + FormatFloat('00', sedt_P_M.Value);
      Parameters.ParamByName('REVERT_YM').Value      := IntToStr(sedt_R_Y.Value) + FormatFloat('00', sedt_R_M.Value);
      Parameters.ParamByName('REG_CLS').Value        := IntToStr(rg_P_CLS.ItemIndex + 1);     // 정기/수정
      Parameters.ParamByName('RPT_CLS').Value        := IntToStr(rg_G_CLS.ItemIndex + 1);     // 매월/반기
      Parameters.ParamByName('REVERT_YR').Value      := IntToStr(sedt_R_Y.Value);
      Parameters.ParamByName('SUB_YN').Value         := '';
//      Parameters.ParamByName('YRENDTAX_YN').Value    := 'N';  // 연말정산 여부

      if (StrToIntDef(Trim(aGrid.Cells[3,6]),0)  +
          StrToIntDef(Trim(aGrid.Cells[3,10]),0) +
          StrToIntDef(Trim(aGrid.Cells[3,14]),0) +
          StrToIntDef(Trim(aGrid.Cells[4,6]),0)  +
          StrToIntDef(Trim(aGrid.Cells[4,10]),0) +
          StrToIntDef(Trim(aGrid.Cells[4,14]),0) ) > 0 then
         Parameters.ParamByName('YRENDTAX_YN').Value    := 'Y'
      else
         Parameters.ParamByName('YRENDTAX_YN').Value    := 'N';  // 연말정산 여부

//      Parameters.ParamByName('WRITE_DTE').Value      :=
      if (IntToStr(sedt_P_Y.Value) + FormatFloat('00', sedt_P_M.Value) =
          IntToStr(sedt_R_Y.Value) + FormatFloat('00', sedt_R_M.Value)) then
         Parameters.ParamByName('DL_INCM_YN').Value  := 'N'
      else
         Parameters.ParamByName('DL_INCM_YN').Value  := 'Y';

      Parameters.ParamByName('T_B_NRTN_TAX').Value   := StrToIntDef(Trim(aGrid.Cells[0,4]),0);
      Parameters.ParamByName('T_RTN_TAX').Value      := StrToIntDef(Trim(aGrid.Cells[1,4]),0);
      Parameters.ParamByName('T_SUBSTR_AMT').Value   := StrToIntDef(Trim(aGrid.Cells[2,4]),0);
      Parameters.ParamByName('T_GRTN_AMT').Value     := StrToIntDef(Trim(aGrid.Cells[3,4]),0);
      Parameters.ParamByName('T_TRT_PROT').Value     := StrToIntDef(Trim(aGrid.Cells[4,4]),0);
      Parameters.ParamByName('T_ETC_AMT').Value      := StrToIntDef(Trim(aGrid.Cells[5,4]),0);
      Parameters.ParamByName('T_ST_RTN_TAX').Value   := StrToIntDef(Trim(aGrid.Cells[6,4]),0);
      Parameters.ParamByName('T_M_ST_RTN_TAX').Value := StrToIntDef(Trim(aGrid.Cells[7,4]),0);
      Parameters.ParamByName('T_S_ST_RTN_TAX').Value := StrToIntDef(Trim(aGrid.Cells[8,4]),0);
      Parameters.ParamByName('T_RTN_APP_AMT').Value  := StrToIntDef(Trim(aGrid.Cells[9,4]),0);

      Parameters.ParamByName('END_CLS').Value        := 'N';
      Parameters.ParamByName('EDIT_ID').Value        := s_UserId;

      ExecSql;

   end;

end;

procedure TGB5100S.Save_GBDUCTTAXD(aQry: TADOQuery; aGrid: TADVColumnGrid);
var
  i: Integer;
begin
   with aQry do
   begin
      Close;
      for i:=0 to aGrid.RowCount-4 do
      begin
         Sql.Clear;
         Sql.Add(' INSERT INTO GBDUCTTAXD (SUBMIT_YM,                           ');         
         Sql.Add('                         PAY_YM,                              ');         
         Sql.Add('                         REVERT_YM,                           ');         
         Sql.Add('                         REG_CLS,                             ');         
         Sql.Add('                         RPT_CLS,                             ');         
         Sql.Add('                         TAX_CD,                              ');         
         Sql.Add('                         PY_INCM_NM,                          ');         
         Sql.Add('                         PY_INCM_TAMT,                        ');         
         Sql.Add('                         CL_INCM_TAX,                         ');         
         Sql.Add('                         CL_FRM_S_TAX,                        ');         
         Sql.Add('                         CL_AD_TAX,                           ');         
         Sql.Add('                         M_ST_RTN_TAX,                        ');         
         Sql.Add('                         PY_INCM_TAX,                         ');         
         Sql.Add('                         PY_SFM_TAX, PY_RES_TAX,              ');
         Sql.Add('                         EDIT_DT,                             ');         
         Sql.Add('                         EDIT_ID     )                        ');
         Sql.Add('               VALUES  ( :SUBMIT_YM,                          ');
         Sql.Add('                         :PAY_YM,                             ');
         Sql.Add('                         :REVERT_YM,                          ');
         Sql.Add('                         :REG_CLS,                            ');
         Sql.Add('                         :RPT_CLS,                            ');
         Sql.Add('                         :TAX_CD,                             ');
         Sql.Add('                         :PY_INCM_NM,                         ');
         Sql.Add('                         :PY_INCM_TAMT,                       ');
         Sql.Add('                         :CL_INCM_TAX,                        ');
         Sql.Add('                         :CL_FRM_S_TAX,                       ');
         Sql.Add('                         :CL_AD_TAX,                          ');
         Sql.Add('                         :M_ST_RTN_TAX,                       ');
         Sql.Add('                         :PY_INCM_TAX,                        ');
         Sql.Add('                         :PY_SFM_TAX,  :PY_RES_TAX,           ');
         Sql.Add('                         CONVERT(CHAR(8),GETDATE(),112),      ');
         Sql.Add('                         :EDIT_ID     )                       ');

         Parameters.ParamByName('SUBMIT_YM').Value     := IntToStr(sedt_S_Y.Value) + FormatFloat('00', sedt_S_M.Value);
         Parameters.ParamByName('PAY_YM').Value        := IntToStr(sedt_P_Y.Value) + FormatFloat('00', sedt_P_M.Value);
         Parameters.ParamByName('REVERT_YM').Value     := IntToStr(sedt_R_Y.Value) + FormatFloat('00', sedt_R_M.Value);
         Parameters.ParamByName('REG_CLS').Value       := IntToStr(rg_P_CLS.ItemIndex + 1);     // 정기/수정
         Parameters.ParamByName('RPT_CLS').Value       := IntToStr(rg_G_CLS.ItemIndex + 1);     // 매월/반기

         Parameters.ParamByName('TAX_CD').Value        := Trim(aGrid.Cells[2, i+3]);
         Parameters.ParamByName('PY_INCM_NM').Value    := StrToIntDef(Trim(aGrid.Cells[3, i+3]),0);
         Parameters.ParamByName('PY_INCM_TAMT').Value  := StrToIntDef(Trim(aGrid.Cells[4, i+3]),0);
         Parameters.ParamByName('CL_INCM_TAX').Value   := StrToIntDef(Trim(aGrid.Cells[5, i+3]),0);
         Parameters.ParamByName('CL_FRM_S_TAX').Value  := StrToIntDef(Trim(aGrid.Cells[6, i+3]),0);
         Parameters.ParamByName('CL_AD_TAX').Value     := StrToIntDef(Trim(aGrid.Cells[7, i+3]),0);
         Parameters.ParamByName('M_ST_RTN_TAX').Value  := StrToIntDef(Trim(aGrid.Cells[8, i+3]),0);
         Parameters.ParamByName('PY_INCM_TAX').Value   := StrToIntDef(Trim(aGrid.Cells[9, i+3]),0);
         Parameters.ParamByName('PY_SFM_TAX').Value    := StrToIntDef(Trim(aGrid.Cells[10,i+3]),0);
         Parameters.ParamByName('PY_RES_TAX').Value    := StrToIntDef(Trim(aGrid.Cells[11,i+3]),0);
         Parameters.ParamByName('EDIT_ID').Value       := s_UserId;

         ExecSql;
      end;
   end;
end;

function TGB5100S.GetSysDate: String;
begin
   if GBDMS.CDSet_Sysdate.Active then
      GBDMS.CDSet_Sysdate.Close;
   GBDMS.CDSet_Sysdate.Open;
   Result := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
end;

procedure TGB5100S.InitControl;
begin
   DispyGridHeader;
   DispyGridLeft;

   sedt_S_Y.Text := Copy(GetSysDate,1,4);
   sedt_S_M.Text := Copy(GetSysDate,5,2);

   sedt_P_Y.Text := FormatDateTime('YYYY', IncMonth(StrToDate2(GetSysDate),-1));//Copy(GetSysDate,1,4);
   sedt_P_M.Text := FormatDateTime('MM', IncMonth(StrToDate2(GetSysDate),-1));//Copy(GetSysDate,5,2);

   sedt_R_Y.Text := FormatDateTime('YYYY', IncMonth(StrToDate2(GetSysDate),-1));//Copy(GetSysDate,1,4)//Copy(GetSysDate,1,4);
   sedt_R_M.Text := FormatDateTime('MM', IncMonth(StrToDate2(GetSysDate),-1));//Copy(GetSysDate,5,2);//Copy(GetSysDate,5,2);
end;

procedure TGB5100S.DispyGridHeader;
begin
   with AdvColumnGrid1 do
   begin
      MergeCells(0,0,2,3);
      Cells[0,0] := #13#10 + '소득자 소득구분';

      MergeCells(2,0,1,3);
      Cells[2,0] := #13#10 + '코드';

      MergeCells(3,0,5,1);
      Cells[3,0] := '원천징수내역';
      MergeCells(3,1,2,1);
      Cells[3,1] := '소득지급(과세미달,비과세)';
      Cells[3,2] := '(4)인원';
      Cells[4,2] := '(5)총지급액';

      MergeCells(5,1,3,1);
      Cells[5,1] := '징 수 세 액';
      Cells[5,2] := '(6)소득세 등';
      Cells[6,2] := '(7)농특세';
      Cells[7,2] := '(8)가산세';

      MergeCells(8,0,1,3);
      Cells[8,0] := #13#10 + '(9)당월조정' + #13#10 + '환급세액';

      MergeCells(9,0,2,1);
      Cells[9,0] := '납부세액';

      MergeCells(9,1,1,2);
      Cells[9,1]  := '(10)소득세등' + #13#10 + '(가산세포함)';
      MergeCells(10,1,1,2);
      Cells[10,1] := '(11)농어촌'   + #13#10 + '특별세';

      MergeCells(11,0,1,3);
      Cells[11,0] := #13#10 + '' + #13#10 + '주민세';
   end;
end;

procedure TGB5100S.DispyGridLeft;
begin
   InitGrid(AdvColumnGrid1);
   InitGrid(AdvColumnGrid2);

   with AdvColumnGrid1 do
   begin
      MergeCells(0,3,1,5);
      Cells[0,3] := #13#10 + #13#10 + '근로' + #13#10 + #13#10 + '소득';
      Cells[1,3] := '간 이 세 액';
      Cells[2,3] := 'A01';
      Cells[1,4] := '중 도 퇴 사';
      Cells[2,4] := 'A02';
      Cells[1,5] := '일 용 근 로';
      Cells[2,5] := 'A03';
      Cells[1,6] := '연 말 정 산';
      Cells[2,6] := 'A04';
      Cells[1,7] := '가   감  계';
      Cells[2,7] := 'A10';

      MergeCells(0,8,2,1);
      Cells[0,8] := '퇴 직 소 득';
      Cells[2,8] := 'A20';

      MergeCells(0,9,1,3);
      Cells[0,9]  := #13#10 + '사업' + #13#10 + '소득';
      Cells[1,9]  := '매 월 징 수';
      Cells[2,9]  := 'A25';
      Cells[1,10] := '연 말 정 산';
      Cells[2,10] := 'A26';
      Cells[1,11] := '가   감  계';
      Cells[2,11] := 'A30';

      MergeCells(0,12,2,1);
      Cells[0,12] := '기 타 소 득';
      Cells[2,12] := 'A40';

      MergeCells(0,13,1,3);
      Cells[0,13] := #13#10 + '연금' + #13#10 + '소득';
      Cells[1,13] := '매 월 징 수';
      Cells[2,13] := 'A45';
      Cells[1,14] := '연 말 정 산';
      Cells[2,14] := 'A46';
      Cells[1,15] := '가   감  계';
      Cells[2,15] := 'A47';

      MergeCells(0,16,2,1);
      Cells[0,16] := '이 자 소 득';
      Cells[2,16] := 'A50';

      MergeCells(0,17,2,1);
      Cells[0,17] := '배 당 소 득';
      Cells[2,17] := 'A60';

      MergeCells(0,18,2,1);
      Cells[0,18] := '저축해지추징세액';
      Cells[2,18] := 'A69';

      MergeCells(0,19,2,1);
      Cells[0,19] := '양 도 소 득';
      Cells[2,19] := 'A70';

      MergeCells(0,20,2,1);
      Cells[0,20] := '법 인 원 천';
      Cells[2,20] := 'A80';

      MergeCells(0,21,2,1);
      Cells[0,21] := '수정신고(세액)';
      Cells[2,21] := 'A90';

      MergeCells(0,22,2,1);
      Cells[0,22] := '총 합 계';
      Cells[2,22] := 'A99';
   end;

   with AdvColumnGrid2 do
   begin
      MergeCells(0,0,3,1);
      MergeCells(3,0,3,1);

      MergeCells(0,1,1,3);
      MergeCells(1,1,1,3);
      MergeCells(2,1,1,3);
      MergeCells(3,1,1,3);
      MergeCells(4,1,1,3);
      MergeCells(5,1,1,3);

      MergeCells(6,0,1,4);
      MergeCells(7,0,1,4);
      MergeCells(8,0,1,4);
      MergeCells(9,0,1,4);

      Cells[0,0] := '전월 미환급 세액의 계산';
      Cells[3,0] := '당월 발생 환급세액';

      Cells[0,1] := '(12)' + #13#10 + '전  월'   + #13#10 + '미환급' + #13#10 + '세  액';
      Cells[1,1] := '(13)' + #13#10 + '기환급'   + #13#10 + '신  청' + #13#10 + '세  액';
      Cells[2,1] := '(14)' + #13#10 + '차  감'   + #13#10 + '잔  액' + #13#10 + '(12-13)';
      Cells[3,1] := '(15)' + #13#10 + '일  반'   + #13#10 + '환  급';
      Cells[4,1] := '(16)' + #13#10 + '신탁재산' + #13#10 + '(금융기관)';
      Cells[5,1] := '(17)' + #13#10 + '기  타' ;
      Cells[6,1] := '(18)' + #13#10 + '조정대상' + #13#10 + '환급세액' + #13#10 + '(14+15+16+17)';
      Cells[7,1] := '(19)' + #13#10 + '당월조정' + #13#10 + '환급세액' + #13#10 + '계';
      Cells[8,1] := '(20)' + #13#10 + '차월이월' + #13#10 + '환급세액' + #13#10 + '(18-19)';
      Cells[9,1] := '(21)' + #13#10 + '환  급'   + #13#10 + '신청액';

   end;
end;

procedure TGB5100S.InitGrid(aGrid: TAdvColumnGrid);
begin
   aGrid.ClearRows(aGrid.FixedRows, aGrid.RowCount-aGrid.FixedRows);
end;


procedure TGB5100S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB5100S := nil;
   Action := caFree;
end;

procedure TGB5100S.AdvColumnGrid1GetCellColor(Sender: TObject; ARow,
  ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
var
  aColor: TColor;
begin
  if (ARow <> 0) and (ACol = 11) then ABrush.Color := $0044EEEE
  else begin
   if not (ACol in [3,4,6,8,9,10]) then
      exit;

   aColor := $00FAEBDE;

   case ACol of
     3:
        begin
           if ARow in [21] then
              ABrush.Color := aColor;
        end;
     4:
        begin
           if ARow in [18, 21] then
              ABrush.Color := aColor;
        end;
     6:
        begin
           if ARow in [5,8,9,12,13,14,15,18,19,20] then
              ABrush.Color := aColor;
        end;
     8,9:
        begin
           if ARow in [3,4,5,6,9,10,13,14] then
              ABrush.Color := aColor;
        end;
     10:
        begin
           if ARow in [3,4,5,6,8,9,10,12,13,14,15,18,19,20] then
              ABrush.Color := aColor;
        end;
   end;
  end;
end;

procedure TGB5100S.AdvColumnGrid1CanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
   if ck_END_YN.Checked then
      CanEdit := False;

   CanEdit := True;

   if ((ACol in [9..10]) OR (ARow in [7,11,15,22])) then
   begin
      CanEdit := False;
      exit;
   end;

   case ACol of
     3:
        begin
           if ARow in [21] then
              CanEdit := False;
        end;
     4:
        begin
           if ARow in [18, 21] then
              CanEdit := False;
        end;
     6:
        begin
           if ARow in [5,8,9,12,13,14,15,18,19,20] then
              CanEdit := False;
        end;
     8,9:
        begin
           if ARow in [3,4,5,6,9,10,13,14] then
              CanEdit := False;
        end;
     10:
        begin
           if ARow in [3,4,5,6,8,9,10,12,13,14,15,18,19,20] then
              CanEdit := False;
        end;
   end;
end;

procedure TGB5100S.FormShow(Sender: TObject);
begin
   InitControl;
end;

procedure TGB5100S.BitBtn6Click(Sender: TObject);
begin
   Close;
end;

procedure TGB5100S.GetSG_Sal(PY_DT: String);
var
  PCNT, MSal, MTax, RSTAX: Integer;
begin
   with CdSet1 do
   begin
      Close;
      Sql.Clear;

      //Sql.Add('SELECT  PY_DT, ');
      //Sql.Add('        JOBTYPE1_CD, ');
      //Sql.Add('        COUNT(*) CNT, ');
      //Sql.Add('        SUM(PY_T_SUM)  TMSAL,  ');
      //Sql.Add('        SUM(PY_GATAX)               TMGTAX  ');
      //Sql.Add('  FROM GBMOSALT                             ');
      //Sql.Add(' WHERE SUBSTRING(PY_DT,1,6) = :PY_DT        ');
      //Sql.Add('   AND JOBTYPE1_CD in (''1'', ''6'')         ');
      //Sql.Add(' GROUP BY PY_DT, JOBTYPE1_CD                ');


      Sql.Add('SELECT  COUNT(*)                    CNT, '       );
      Sql.Add('        SUM(PY_T_SUM)               TMSAL,  '    );
      Sql.Add('        SUM(PY_GATAX_C)               TMGTAX,'     );
      Sql.Add('        SUM(isNull(PY_RES_TAX, 0) + isNull(BNS_RES_TAX, 0)) PY_RES_TAX'  );
      Sql.Add('  FROM GBMOSALT                             ');
      Sql.Add(' WHERE PY_DT like :PY_DT        ');
      Sql.Add('   AND JOBTYPE1_CD in (''1'', ''5'', ''6'')         ');
      Sql.Add(' GROUP BY ID                ');

      Parameters.ParamByName('PY_DT').Value := PY_DT + '%';
      Open;


      First;
      MSal := 0; MTax := 0; PCnt := 0; RSTAX := 0;
      while Not Eof do begin
         Inc(PCnt);// := PCnt + FieldByName('CNT').AsInteger;
         MSal := MSal + FieldByName('TMSAL').AsInteger;
         MTax := MTax + FieldByName('TMGTAX').AsInteger;
         RSTAX := RSTAX + FieldByName('PY_RES_TAX').AsInteger;
         Next;
      end;
      AdvColumnGrid1.Cells[ 3,3] := IntToStr(PCnt);
      AdvColumnGrid1.Cells[ 4,3] := IntToStr(MSal);
      AdvColumnGrid1.Cells[ 5,3] := IntToStr(MTax);
      AdvColumnGrid1.Cells[11,3] := IntToStr(RSTAX);
   end;
end;

procedure TGB5100S.SetQryDW_D(PY_DT: String; aQry: TADOQuery);
begin
   with aQry do
   begin
      {
      Sql.Add(' SELECT  PY_DT,                             ');
      Sql.Add('         JOBTYPE1_CD,                       ');
      Sql.Add('         COUNT(*)                    CNT,   ');
      Sql.Add('         SUM(PYMT_BON            +          ');
      Sql.Add('             DUTY_ALW            +          ');
      Sql.Add('             OTH5_ALW            +          ');
      Sql.Add('             ISNULL(BNS_ALW,0)   +          ');
      Sql.Add('             ISNULL(SDAY_ALW,0)  +          ');
      Sql.Add('             FAMLY_ALW           +          ');
      Sql.Add('             OT_ALW              +          ');
      Sql.Add('             HOLI_ALW             )  TMSAL, ');
      Sql.Add('         SUM(PY_GATAX)               TMGTAX ');
      Sql.Add('   FROM GBMOSALT                            ');
      Sql.Add('  WHERE SUBSTRING(PY_DT,1,6) = :PY_DT       ');
//      Sql.Add('    AND SUBSTRING(PY_DT,7,2) = ''05''       ');
      Sql.Add('    AND JOBTYPE1_CD in (''4'')              ');
      Sql.Add('  GROUP BY PY_DT, JOBTYPE1_CD               ');
      Sql.Add('                                            ');
      Sql.Add(' UNION ALL                                  ');
      Sql.Add('                                            ');
      Sql.Add(' SELECT  PY_DT,                             ');
      Sql.Add('         JOBTYPE1_CD,                       ');
      Sql.Add('         COUNT(*)                    CNT,   ');
      Sql.Add('         SUM(PYMT_BON            +          ');
      Sql.Add('             DUTY_ALW            +          ');
      Sql.Add('             OTH5_ALW            +          ');
      Sql.Add('             ISNULL(BNS_ALW,0)   +          ');
      Sql.Add('             ISNULL(SDAY_ALW,0)  +          ');
      Sql.Add('             FAMLY_ALW           +          ');
      Sql.Add('             OT_ALW              +          ');
      Sql.Add('             HOLI_ALW             )  TMSAL, ');
      Sql.Add('         SUM(PY_GATAX)               TMGTAX ');
      Sql.Add('   FROM GBMOSALT                            ');
      Sql.Add('  WHERE SUBSTRING(PY_DT,1,6) = :PY_DT1      ');
      Sql.Add('    AND JOBTYPE1_CD in (''5'')              ');
      Sql.Add('  GROUP BY PY_DT, JOBTYPE1_CD               ');
      PY_T_SUM }


      Sql.Add(' SELECT  PY_DT,                             ');
      Sql.Add('         JOBTYPE1_CD,                       ');
      Sql.Add('         COUNT(*)                    CNT,   ');
      Sql.Add('         SUM(PY_T_SUM)  TMSAL, ');
      Sql.Add('         SUM(PY_GATAX_C)               TMGTAX,');
      Sql.Add('        SUM(isNull(PY_RES_TAX, 0) + isNull(BNS_RES_TAX, 0)) PY_RES_TAX'  );
      Sql.Add('   FROM GBMOSALT                            ');
      Sql.Add('  WHERE SUBSTRING(PY_DT,1,6) = :PY_DT       ');
      Sql.Add('    AND SUBSTRING(PY_DT,7,2) >= ''01''      ');
      Sql.Add('    AND SUBSTRING(PY_DT,7,2) <= ''15''      ');
      Sql.Add('    AND JOBTYPE1_CD in (''4'')              ');
      Sql.Add('  GROUP BY PY_DT, JOBTYPE1_CD               ');
      SQL.Add('  HAVING  SUM(PY_T_SUM) <> 0                ');
      Sql.Add('                                            ');
      Sql.Add(' UNION ALL                                  ');
      Sql.Add('                                            ');
      Sql.Add(' SELECT  PY_DT,                             ');
      Sql.Add('         JOBTYPE1_CD,                       ');
      Sql.Add('         COUNT(*)                    CNT,   ');
      Sql.Add('         SUM(PY_T_SUM)  TMSAL, ');
      Sql.Add('         SUM(PY_GATAX_C)               TMGTAX,');
      Sql.Add('        SUM(isNull(PY_RES_TAX, 0) + isNull(BNS_RES_TAX, 0)) PY_RES_TAX'  );
      Sql.Add('   FROM GBMOSALT                            ');
      Sql.Add('  WHERE SUBSTRING(PY_DT,1,6) = :PY_DT1      ');
      Sql.Add('    AND JOBTYPE1_CD in (''5'')              ');
      Sql.Add('  GROUP BY PY_DT, JOBTYPE1_CD               ');
      SQL.Add('  HAVING  SUM(PY_T_SUM) <> 0 ');


      Parameters.ParamByName('PY_DT').Value := PY_DT;
      Parameters.ParamByName('PY_DT1').Value := PY_DT;

      Open;
   end;
end;

procedure TGB5100S.SetQryDW_S(PY_DT: String; aQry: TADOQuery);
begin
   with aQry do
   begin
      Sql.Add(' SELECT  PY_DT,                                     ');
      Sql.Add('         JOBTYPE1_CD,                               ');
      Sql.Add('         COUNT(*)                    CNT,           ');
      Sql.Add('         SUM(PY_T_SUM )  TMSAL,                     ');
      Sql.Add('         SUM(PY_GATAX_C)               TMGTAX,      ');
      Sql.Add('        SUM(isNull(PY_RES_TAX, 0) + isNull(BNS_RES_TAX, 0)) PY_RES_TAX'  );
      Sql.Add('   FROM GBMOSALT                                    ');
      Sql.Add('  WHERE SUBSTRING(PY_DT,1,6) = :PY_DT               ');
      //Sql.Add('    AND SUBSTRING(PY_DT,7,2) >= ''16''      ');
      //Sql.Add('    AND SUBSTRING(PY_DT,7,2) <= ''31''      ');
      Sql.Add('    AND JOBTYPE1_CD in (''4'')                      ');
      Sql.Add('  GROUP BY PY_DT, JOBTYPE1_CD                       ');
      SQL.Add('  HAVING  SUM(PY_T_SUM) <> 0                        ');
      Sql.Add('                                                    ');
      //Sql.Add(' UNION ALL                                          ');
      //Sql.Add('                                                    ');
      //Sql.Add(' SELECT  PY_DT,                                     ');
      //Sql.Add('         JOBTYPE1_CD,                               ');
      //Sql.Add('         COUNT(*)                           CNT,    ');
      //Sql.Add('         SUM(PY_T_SUM             )         TMSAL,  ');
      //Sql.Add('         SUM(CASE WHEN PY_GATAX < 1000              ');
      //Sql.Add('                  THEN 0 ELSE PY_GATAX END) TMGTAX, ');
      //Sql.Add('        SUM(isNull(PY_RES_TAX, 0) + isNull(BNS_RES_TAX, 0)) PY_RES_TAX'  );
      //Sql.Add('   FROM GBMOSALT                                    ');
      //Sql.Add('  WHERE SUBSTRING(PY_DT,1,6) = :PY_DT1              ');
      //Sql.Add('    AND JOBTYPE1_CD in (''5'')                      ');
      //Sql.Add('  GROUP BY PY_DT, JOBTYPE1_CD                       ');
      //SQL.Add('  HAVING  SUM(PY_T_SUM) <> 0                        ');

      Parameters.ParamByName('PY_DT').Value := PY_DT;
      //Parameters.ParamByName('PY_DT1').Value := PY_DT;

      Open;
   end;
end;

procedure TGB5100S.Calc_TOT_S(SCode: String);
var
  i, j: Integer;
  sidx, eidx, vidx: Integer;
  tmpAmt: Integer;
begin
   if Trim(SCode) = '' then exit;
   if AnsiCompareText(SCode, 'A10') = 0  then
   begin
      sidx := 3; eidx := 6; vidx := 7;
   end
   else if AnsiCompareText(SCode, 'A30') = 0  then
   begin
      sidx := 9; eidx := 10; vidx := 11;
   end
   else if AnsiCompareText(SCode, 'A47') = 0  then
   begin
      sidx := 13; eidx := 14; vidx := 15;
   end;

   for j:=3 to 5 do begin
      tmpAmt := 0;
      for i:=sidx to eidx do begin
         tmpAmt := tmpAmt + StrToIntDef(Trim(AdvColumnGrid1.Cells[j, i]),0);
      end;
      AdvColumnGrid1.Cells[j, vidx] := IntToStr(tmpAmt);
   end;

      tmpAmt := 0;
      for i:=sidx to eidx do begin
         tmpAmt := tmpAmt + StrToIntDef(Trim(AdvColumnGrid1.Cells[11, i]),0);
      end;
      AdvColumnGrid1.Cells[11, vidx] := IntToStr(tmpAmt);
end;

procedure TGB5100S.Calc_TOT_R;
var
  j: Integer;
  tmpAmt: Integer;
  tmp1, tmp2, tmp3: Integer;
begin

  tmp1:=0; tmp2:=0; tmp3:=0;
  for j:=3 to 21 do begin
    if (j in [7,8,11,12,15..21]) then begin
      tmpAmt := 0;
      if StrToIntDef(Trim(AdvColumnGrid1.Cells[5, j]),0) > 0 then
        tmpAmt := StrToIntDef(Trim(AdvColumnGrid1.Cells[5, j]),0);

      AdvColumnGrid1.Cells[9,  j] := IntToStr(tmpAmt +
                                              StrToIntDef(Trim(AdvColumnGrid1.Cells[7, j]),0) -
                                              StrToIntDef(Trim(AdvColumnGrid1.Cells[8, j]),0) );
      AdvColumnGrid1.Cells[10, j] := IntToStr(StrToIntDef(Trim(AdvColumnGrid1.Cells[6, j]),0));

      tmp1 := tmp1 + StrToIntDef(Trim(AdvColumnGrid1.Cells[8,  j]),0);
      tmp2 := tmp2 + StrToIntDef(Trim(AdvColumnGrid1.Cells[9,  j]),0);
      tmp3 := tmp3 + StrToIntDef(Trim(AdvColumnGrid1.Cells[10, j]),0);
    end;
  end;

  AdvColumnGrid1.Cells[8,  22] := IntToStr(tmp1);
  AdvColumnGrid1.Cells[9,  22] := IntToStr(tmp2);
  AdvColumnGrid1.Cells[10, 22] := IntToStr(tmp3);
end;


procedure TGB5100S.Calc_TOT_S_B;
   procedure GetVal(Val:Integer; var MAmt: Integer; var PAmt: Integer);
   begin
      if Val > 0 then
         PAmt := PAmt + Val
      else
         MAmt := MAmt + Val;
   end;

   function OffSetTax(Val, MAmt, Row, Col: Integer): Integer;
   begin
      Result := MAmt;
      if Val <= 0 then exit;

      if MAmt > Val then
         AdvColumnGrid1.Cells[Col, Row] := IntToStr(Val)
      else AdvColumnGrid1.Cells[Col, Row] := IntToStr(MAmt);

      Result := MAmt - Val;
   end;

var
  i: Integer;
  tmpMAmt, tmpAmt: Integer;
begin
   tmpMAmt  := 0;  tmpAmt := 0;
   with AdvColumnGrid1 do begin
      for i:=3 to AdvColumnGrid1.ColCount-6 do begin // 소득지급에 대한 총합계
         if i<>5 then begin
            Cells[i,22] := IntToStr( StrToIntDef(Trim(Cells[i,7]) ,0) + // 근로소득
                                     StrToIntDef(Trim(Cells[i,8]) ,0) + // 퇴직소득
                                     StrToIntDef(Trim(Cells[i,11]),0) + // 사업소득
                                     StrToIntDef(Trim(Cells[i,12]),0) + // 기타소득
                                     StrToIntDef(Trim(Cells[i,15]),0) + // 연금소득
                                     StrToIntDef(Trim(Cells[i,16]),0) + // 이자소득
                                     StrToIntDef(Trim(Cells[i,17]),0) + // 배당소득
                                     StrToIntDef(Trim(Cells[i,18]),0) + // 저축해지
                                     StrToIntDef(Trim(Cells[i,19]),0) + // 비거주자양도소득
                                     StrToIntDef(Trim(Cells[i,20]),0) + // 내외국법인원천
                                     StrToIntDef(Trim(Cells[i,21]),0)) ; // 수정신고
         end
         else begin
            GetVal(StrToIntDef(Trim(Cells[i,7]),0),  tmpMAmt, tmpAmt);
            GetVal(StrToIntDef(Trim(Cells[i,8]),0),  tmpMAmt, tmpAmt);
            GetVal(StrToIntDef(Trim(Cells[i,11]),0), tmpMAmt, tmpAmt);
            GetVal(StrToIntDef(Trim(Cells[i,12]),0), tmpMAmt, tmpAmt);
            GetVal(StrToIntDef(Trim(Cells[i,15]),0), tmpMAmt, tmpAmt);
            GetVal(StrToIntDef(Trim(Cells[i,16]),0), tmpMAmt, tmpAmt);
            GetVal(StrToIntDef(Trim(Cells[i,17]),0), tmpMAmt, tmpAmt);
            GetVal(StrToIntDef(Trim(Cells[i,18]),0), tmpMAmt, tmpAmt);
            GetVal(StrToIntDef(Trim(Cells[i,19]),0), tmpMAmt, tmpAmt);
            GetVal(StrToIntDef(Trim(Cells[i,20]),0), tmpMAmt, tmpAmt);
            GetVal(StrToIntDef(Trim(Cells[i,21]),0), tmpMAmt, tmpAmt);

            Cells[i,22] := IntToStr(tmpAmt);

            if tmpMAmt <> 0 then begin
            //if abs(tmpMAmt) > 0 then begin
               if tmpAmt = 0 then begin
                  AdvColumnGrid2.Cells[3,4] := IntToStr(abs(tmpMAmt));
                  AdvColumnGrid2.Cells[6,4] := IntToStr(abs(tmpMAmt));
                  AdvColumnGrid2.Cells[8,4] := IntToStr(abs(tmpMAmt));
               end
               else if abs(tmpMAmt) > tmpAmt then begin
                  AdvColumnGrid2.Cells[3,4] := IntToStr(abs(tmpMAmt));
                  AdvColumnGrid2.Cells[6,4] := IntToStr(tmpAmt);
                  AdvColumnGrid2.Cells[8,4] := IntToStr(abs(tmpMAmt)-tmpAmt);
               end;
              AdvColumnGrid2.Ints[3, 4] := abs(tmpMAmt);
              AdvColumnGrid2.Ints[6, 4] := AdvColumnGrid2.Ints[3, 4] + AdvColumnGrid2.Ints[4, 4] + AdvColumnGrid2.Ints[5, 4];
              AdvColumnGrid2.Ints[7, 4] := tmpAmt;
              AdvColumnGrid2.Ints[8, 4] := AdvColumnGrid2.Ints[6, 4] - AdvColumnGrid2.Ints[7, 4];
              AdvColumnGrid2.Ints[9, 4] := AdvColumnGrid2.Ints[8, 4];

               tmpMAmt := abs(tmpMAmt);

               tmpMAmt := OffSetTax(StrToIntDef(Trim(Cells[i,7]),0),   tmpMAmt, 7 , 8);
               if tmpMAmt <= 0 then exit;
               tmpMAmt := OffSetTax(StrToIntDef(Trim(Cells[i,8]),0),   tmpMAmt, 8 , 8);
               if tmpMAmt <= 0 then exit;
               tmpMAmt := OffSetTax(StrToIntDef(Trim(Cells[i,11]),0),  tmpMAmt, 11, 8);
               if tmpMAmt <= 0 then exit;
               tmpMAmt := OffSetTax(StrToIntDef(Trim(Cells[i,12]),0),  tmpMAmt, 12, 8);
               if tmpMAmt <= 0 then exit;
               tmpMAmt := OffSetTax(StrToIntDef(Trim(Cells[i,15]),0),  tmpMAmt, 15, 8);
               if tmpMAmt <= 0 then exit;
               tmpMAmt := OffSetTax(StrToIntDef(Trim(Cells[i,16]),0),  tmpMAmt, 16, 8);
               if tmpMAmt <= 0 then exit;
               tmpMAmt := OffSetTax(StrToIntDef(Trim(Cells[i,17]),0),  tmpMAmt, 17, 8);
               if tmpMAmt <= 0 then exit;
               tmpMAmt := OffSetTax(StrToIntDef(Trim(Cells[i,18]),0),  tmpMAmt, 18, 8);
               if tmpMAmt <= 0 then exit;
               tmpMAmt := OffSetTax(StrToIntDef(Trim(Cells[i,19]),0),  tmpMAmt, 19, 8);
               if tmpMAmt <= 0 then exit;
               tmpMAmt := OffSetTax(StrToIntDef(Trim(Cells[i,20]),0),  tmpMAmt, 20, 8);
               if tmpMAmt <= 0 then exit;
               tmpMAmt := OffSetTax(StrToIntDef(Trim(Cells[i,21]),0),  tmpMAmt, 21, 8);
               if tmpMAmt <= 0 then exit;
            end;
         end;
      end;
            Cells[11,22] := IntToStr( StrToIntDef(Trim(Cells[11,7]) ,0) + // 근로소득
                                      StrToIntDef(Trim(Cells[11,8]) ,0) + // 퇴직소득
                                      StrToIntDef(Trim(Cells[11,11]),0) + // 사업소득
                                      StrToIntDef(Trim(Cells[11,12]),0) + // 기타소득
                                      StrToIntDef(Trim(Cells[11,15]),0) + // 연금소득
                                      StrToIntDef(Trim(Cells[11,16]),0) + // 이자소득
                                      StrToIntDef(Trim(Cells[11,17]),0) + // 배당소득
                                      StrToIntDef(Trim(Cells[11,18]),0) + // 저축해지
                                      StrToIntDef(Trim(Cells[11,19]),0) + // 비거주자양도소득
                                      StrToIntDef(Trim(Cells[11,20]),0) + // 내외국법인원천
                                      StrToIntDef(Trim(Cells[11,21]),0)) ; // 수정신고
   end;
end;

procedure TGB5100S.GetDW_Sql(PY_DT: String; IsSame: Boolean);   // 희망근로, 마취과
var
  PCNT, MSal, MTax, RSTAX: Integer;
begin
   with CdSet1 do
   begin
      Close;
      Sql.Clear;

      if IsSame then SetQryDW_S(PY_DT, CdSet1)
      else SetQryDW_D(PY_DT, CdSet1);
      Open;

      if RecordCount < 1 then exit;

      First;
      MSal := 0; MTax := 0; PCnt := 0; RSTAX := 0;

      while Not Eof do
      begin
         PCnt := PCnt + FieldByName('CNT').AsInteger;
         MSal := MSal + FieldByName('TMSAL').AsInteger;
         MTax := MTax + FieldByName('TMGTAX').AsInteger;
         RSTAX := RSTAX + FieldByName('PY_RES_TAX').AsInteger;
         Next;
      end;

      AdvColumnGrid1.Cells[3,5] := IntToStr(PCnt);
      AdvColumnGrid1.Cells[4,5] := IntToStr(MSal);
      AdvColumnGrid1.Cells[5,5] := IntToStr(MTax);
      AdvColumnGrid1.Cells[11,5] := IntToStr(RSTAX);
   end;
end;

procedure TGB5100S.GetRT_Sal(PY_DT: String);
var
  i: Integer;
  PCNT,
  MSal,
  MTax: Integer;
begin
   with CdSet1 do begin
      Close;
      Sql.Clear;

      Sql.Add(' SELECT COUNT(*)      CNT,                      ');
      Sql.Add('        SUM(RET_MONY) RET_MONY,                 ');
      Sql.Add('        SUM(GATAX)    GATAX                     ');
      Sql.Add('   FROM (                                       ');
      Sql.Add('                                                ');
      Sql.Add(' 	   SELECT SUBSTRING(ADJMT_DT,1,6) ADJMT_DT,  ');
      Sql.Add(' 	          ID,                                ');
      Sql.Add(' 	          NM,                                ');
      Sql.Add(' 	          RET_MONY,                          ');
      Sql.Add(' 	          GATAX                              ');
      Sql.Add(' 	     FROM GBRETIRT                           ');
      Sql.Add(' 	    WHERE SUBSTRING(ADJMT_DT,1,6) =:ADJMT_DT ');//-- 퇴직내역
      Sql.Add('                                                ');
      Sql.Add(' 	   UNION ALL                                 ');
      Sql.Add('                                                ');
      Sql.Add(' 	   SELECT SUBSTRING(ADJMT_DT,1,6) ADJMT_DT,  ');
      Sql.Add(' 	          ID,                                ');
      Sql.Add(' 	          NM,                                ');
      Sql.Add(' 	          RET_MONY,                          ');
      Sql.Add(' 	          GATAX                              ');
      Sql.Add(' 	     FROM GBRETMIT                           ');
      Sql.Add(' 	    WHERE SUBSTRING(ADJMT_DT,1,6) =:ADJMT_DT1');//-- 중간퇴직
      Sql.Add('         ) A                                    ');


      Parameters.ParamByName('ADJMT_DT').Value  := PY_DT;
      Parameters.ParamByName('ADJMT_DT1').Value := PY_DT;

      Open;

      if RecordCount < 1 then exit;

      First;

      MSal := 0;
      MTax := 0;
      PCnt := 0;

      for i:=0 to RecordCount-1 do begin
         PCnt := PCnt + FieldByName('CNT').AsInteger;
         MSal := MSal + FieldByName('RET_MONY').AsInteger;
         MTax := MTax + FieldByName('GATAX').AsInteger;

         Next;
      end;

      AdvColumnGrid1.Cells[3,8] := IntToStr(PCnt);
      AdvColumnGrid1.Cells[4,8] := IntToStr(MSal);
      AdvColumnGrid1.Cells[5,8] := IntToStr(MTax);
   end;
end;

procedure TGB5100S.GetYE_Sal(PY_DT: String);
var
  PCNT, MSal, MTax, RSTAX: Integer;
begin
   with CdSet1 do
   begin
      Close;
      Sql.Clear;

      Sql.Add(' SELECT COUNT(*)      CNT,                      ');
      Sql.Add('        SUM(WK_P_SUM) RET_MONY,                 ');
      Sql.Add('        SUM(GAP_JITAX)    GATAX,                ');
      Sql.Add('        SUM(GAP_JSTAX)    JSTAX                 ');
      Sql.Add('   FROM GBYRADJMT                               ');
      Sql.Add(' WHERE ADJMT_DT = :PYDT'                         );
      Sql.Add(' GROUP BY ID'                                    );
      Parameters.ParamByName('PYDT').Value  := PY_DT + '1231';
      Open;

      if RecordCount < 1 then exit;

      First;
      MSal := 0; MTax := 0; PCnt := 0; RSTAX := 0;
      while Not Eof do begin
         Inc(PCnt);
         MSal := MSal + FieldByName('RET_MONY').AsInteger;
         MTax := MTax + FieldByName('GATAX').AsInteger;
         RSTAX:= RSTAX + FieldByName('JSTAX').AsInteger;
         Next;
      end;

      AdvColumnGrid1.Cells[ 3,6] := IntToStr(PCnt);
      AdvColumnGrid1.Cells[ 4,6] := IntToStr(MSal);
      AdvColumnGrid1.Cells[ 5,6] := IntToStr(MTax);
      AdvColumnGrid1.Cells[11,6] := IntToStr(RSTAX);
   end;
end;

procedure TGB5100S.bbt_clearClick(Sender: TObject);
var
   Pydt, GPydt: String;
begin
     DispyGridLeft;

     // 귀속년월 = 지급년월: 일반직(일반직, 특수치료직), 일용근로(마취과(20일 급여지급분: 1-15), 희망근로)
     // 귀속년월 < 지급년월: 일용근로(마취과 (05일 급여지급분: 16-30일), 아르바이트)

     Pydt  := sedt_P_Y.Text + FormatFloat('00',sedt_P_M.Value);                 //지급년월
     GPydt := sedt_R_Y.Text + FormatFloat('00',sedt_R_M.Value);                 //귀속년월


     //-----------------------------------
     //급여자료 불러오기
     //-----------------------------------
     if Pydt = GPydt then begin
        GetSG_Sal(Pydt);   //일반직 및 특수치료직 급여
     end;


     GetDW_Sql(Pydt, (Pydt = GPydt));

     if Pydt = GPydt then
        GetRT_Sal(Pydt);

     if (Pydt = GPydt) and (CheckBox1.Checked) then begin
      GetYE_Sal(IntToStr(StrToInt(Copy(pydt, 1, 4)) - 1));
     end;

     //-----------------------------------
     //-----------------------------------
     Calc_TOT_S('A10');
     Calc_TOT_S('A30');
     Calc_TOT_S('A47');

     Calc_TOT_S_B;
     Calc_TOT_R;
end;

procedure TGB5100S.BitBtn5Click(Sender: TObject);
begin
   lbl_END_YN.Visible := False;
   ck_END_YN.Checked  := False;

   DispyGridLeft;
   SetQry_GBDUCTTAX(CdSet1);
   Disp_GBDUCTTAX(CdSet1, AdvColumnGrid2);
   SetQry_GBDUCTTAXD(CdSet1);
   Disp_GBDUCTTAXD(CdSet1, AdvColumnGrid1);
end;

procedure TGB5100S.BitBtn1Click(Sender: TObject);
begin
   //  연말정산에 데이터가있는지 확인할것...
   DeleteData (CdSet1,
               IntToStr(sedt_S_Y.Value) + FormatFloat('00', sedt_S_M.Value),
               IntToStr(sedt_P_Y.Value) + FormatFloat('00', sedt_P_M.Value),
               IntToStr(sedt_R_Y.Value) + FormatFloat('00', sedt_R_M.Value),
               IntToStr(rg_P_CLS.ItemIndex + 1),
               IntToStr(rg_G_CLS.ItemIndex + 1),
               'GBDUCTTAX');

   DeleteData (CdSet1,
               IntToStr(sedt_S_Y.Value) + FormatFloat('00', sedt_S_M.Value),
               IntToStr(sedt_P_Y.Value) + FormatFloat('00', sedt_P_M.Value),
               IntToStr(sedt_R_Y.Value) + FormatFloat('00', sedt_R_M.Value),
               IntToStr(rg_P_CLS.ItemIndex + 1),
               IntToStr(rg_G_CLS.ItemIndex + 1),
               'GBDUCTTAXD');

   Save_GBDUCTTAX(CdSet1, AdvColumnGrid2);
   Save_GBDUCTTAXD(CdSet1, AdvColumnGrid1);
end;

procedure TGB5100S.BitBtn3Click(Sender: TObject);
begin
   EXEC_END_CLS(CdSet1,
                IntToStr(sedt_S_Y.Value) + FormatFloat('00', sedt_S_M.Value),
                IntToStr(sedt_P_Y.Value) + FormatFloat('00', sedt_P_M.Value),
                IntToStr(sedt_R_Y.Value) + FormatFloat('00', sedt_R_M.Value),
                IntToStr(rg_P_CLS.ItemIndex + 1),
                IntToStr(rg_G_CLS.ItemIndex + 1),
                'Y');
end;

procedure TGB5100S.BitBtn2Click(Sender: TObject);
begin
   EXEC_END_CLS(CdSet1,
                IntToStr(sedt_S_Y.Value) + FormatFloat('00', sedt_S_M.Value),
                IntToStr(sedt_P_Y.Value) + FormatFloat('00', sedt_P_M.Value),
                IntToStr(sedt_R_Y.Value) + FormatFloat('00', sedt_R_M.Value),
                IntToStr(rg_P_CLS.ItemIndex + 1),
                IntToStr(rg_G_CLS.ItemIndex + 1),
                'N');
end;


procedure TGB5100S.AdvColumnGrid1EditCellDone(Sender: TObject; ACol,
  ARow: Integer);
begin
   Calc_TOT_S('A10');
   Calc_TOT_S('A30');
   Calc_TOT_S('A47');
   Calc_TOT_S_B;
   Calc_TOT_R;
end;

procedure TGB5100S.BitBtn7Click(Sender: TObject);
begin
   DispyGridLeft;
end;

end.
