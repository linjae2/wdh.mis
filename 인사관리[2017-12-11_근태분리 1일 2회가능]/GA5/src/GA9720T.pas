//------------------------------------------------------------------------------
// 프로그램명 : 간호사관리(GA9720S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA9720T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Db, DBClient, Mask, DBCtrls, ComCtrls, Grids,
  DBGrids, Variants, ADODB;

type
  TGA9720S = class(TForm)
    Panel2: TPanel;
    bbt_close: TBitBtn;
    bbt_save: TBitBtn;
    bbt_find: TBitBtn;
    DSnm: TDataSource;
    Panel1: TPanel;
    Label18: TLabel;
    dbed_ID: TDBEdit;
    Label6: TLabel;
    dbed_NM: TDBEdit;
    Label34: TLabel;
    dbed_SSN: TDBEdit;
    Label5: TLabel;
    dbed_Lu_POSRK_CD: TDBEdit;
    dbed_PYSTEP: TDBEdit;
    Label12: TLabel;
    dbed_SUSPN_TO: TDBEdit;
    Label48: TLabel;
    Label47: TLabel;
    dbed_SUSPN_FROM: TDBEdit;
    dbed_IN_DTE: TDBEdit;
    dbed_RET_DTE: TDBEdit;
    Label27: TLabel;
    Label19: TLabel;
    Bevel1: TBevel;
    Panel3: TPanel;
    DBRadioGroup1: TDBRadioGroup;
    Label8: TLabel;
    Label7: TLabel;
    dbchbx_MRY: TDBCheckBox;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    dblcbx_MAS_NM: TDBLookupComboBox;
    dblcbx_MAS_MAJ: TDBLookupComboBox;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label13: TLabel;
    dblcbx_DOC_NM: TDBLookupComboBox;
    dblcbx_DOC_MAJ: TDBLookupComboBox;
    Bevel4: TBevel;
    Bevel2: TBevel;
    Panel4: TPanel;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    DBGrid10: TDBGrid;
    TabSheet2: TTabSheet;
    DBGrid11: TDBGrid;
    dgrdbtn_MAS_CLS: TDBRadioGroup;
    dgrdbtn_DOC_CLS: TDBRadioGroup;
    DS8: TDataSource;
    DS9: TDataSource;
    bbt_Delete: TBitBtn;
    dbmm_REM: TDBMemo;
    dbed_EXP_WKAT: TDBEdit;
    DS1: TDataSource;
    cbb_School: TComboBox;
    DS12: TDataSource;
    cbb_MAJ: TComboBox;
    cbb_School2: TComboBox;
    cbb_MAJ2: TComboBox;
    Label3: TLabel;
    dbed_DEPT_CD: TDBEdit;
    Label4: TLabel;
    dbed_COST_UNIT_CD: TDBEdit;
    TabSheet3: TTabSheet;
    DS11: TDataSource;
    DBGrid7: TDBGrid;
    Btn3000: TBitBtn;
    bbt_del11: TBitBtn;
    cbx_YN: TCheckBox;
    cbb_Dept: TComboBox;
    cbb_DEPT2: TComboBox;
    cbb_DEPT3: TComboBox;
    BitBtn1: TBitBtn;
    DS11_1: TDataSource;
    BitBtn2: TBitBtn;
    Label14: TLabel;
    DBEdit2: TDBEdit;
    Label15: TLabel;
    DTP1: TDateTimePicker;
    GroupBox2: TGroupBox;
    Label16: TLabel;
    DBEdit3: TDBEdit;
    DTP2: TDateTimePicker;
    DBEdit4: TDBEdit;
    DTP3: TDateTimePicker;
    Label17: TLabel;
    Label20: TLabel;
    DBEdit5: TDBEdit;
    GroupBox3: TGroupBox;
    dbed_6: TDBEdit;
    DTP4: TDateTimePicker;
    Label22: TLabel;
    dbed_7: TDBEdit;
    DTP5: TDateTimePicker;
    RG_1: TRadioGroup;
    cbb_DEPT4: TComboBox;
    dblkcb_PAST: TDBLookupComboBox;
    chk1: TCheckBox;
    chk2: TCheckBox;
    chk3: TCheckBox;
    chk4: TCheckBox;
    CDSetnm: TADOQuery;
    CDSetnmID: TStringField;
    CDSetnmNM: TStringField;
    CDSetnmDEPT_CD: TStringField;
    CDSetnmLu_DEPT_CD: TStringField;
    CDSetnmCOST_UNT_CD: TStringField;
    CDSetnmLu_COST_UNT_CD: TStringField;
    CDSetnmJOBTYPE_CD: TStringField;
    CDSetnmPOSRK_CD: TStringField;
    CDSetnmPYSTEP: TStringField;
    CDSetnmENTR_CLS_CD: TStringField;
    CDSetnmJOB_CD: TStringField;
    CDSetnmSSN: TStringField;
    CDSetnmLu_POSRK_CD: TStringField;
    CDSetnmMRY: TStringField;
    CDSetnmSUSPN_YN: TStringField;
    CDSetnmSUSPN_FROM: TStringField;
    CDSetnmRET_DTE: TStringField;
    CDSetnmSUSPN_TO: TStringField;
    CDSetnmIN_DTE: TStringField;
    CDSetnmDUTY_CD1: TStringField;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1SCHOOL_GRD: TStringField;
    CDSet1MAS_NM: TStringField;
    CDSet1MAS_MAJ: TStringField;
    CDSet1MAS_CLS: TStringField;
    CDSet1DOC_NM: TStringField;
    CDSet1DOC_MAJ: TStringField;
    CDSet1DOC_CLS: TStringField;
    CDSet1REM: TStringField;
    CDSet1EXP_WKAT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1PPTIME_FROM: TStringField;
    CDSet1PPTIME_TO: TStringField;
    CDSet1PAST_CD: TStringField;
    CDSet1CUR_DTE: TStringField;
    CDSet1RET_DTE: TStringField;
    CDSet1SUSPN_FROM: TStringField;
    CDSet1SUSPN_TO: TStringField;
    CDSet1SAN_FROM: TStringField;
    CDSet1SAN_TO: TStringField;
    CDSet1BUNG_FROM: TStringField;
    CDSet1BUNG_TO: TStringField;
    CDSet1Lu_PAST_CD: TStringField;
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
    CDSet9: TADOQuery;
    CDSet9DTE: TStringField;
    CDSet9Lu_CD: TStringField;
    CDSet9EDTE: TStringField;
    CDSet9Lu_DEPT_CD: TStringField;
    CDSet9Lu_POSRK_CD: TStringField;
    CDSet9CTNT: TStringField;
    CDSet9POSRK_CD: TStringField;
    CDSet9DEPT_CD: TStringField;
    CDSet9ID: TStringField;
    CDSet9CD: TStringField;
    CDSet11_1: TADOQuery;
    CDSet11_1Lu_CLS_CD: TStringField;
    CDSet11_1Lu_JOBTYPE_CD: TStringField;
    CDSet11_1Lu_POSRK_CD: TStringField;
    CDSet11_1Lu_DUTY_CD: TStringField;
    CDSet11_1Lu_BLN_CD: TStringField;
    CDSet11_1Lu_WKAT_CD: TStringField;
    CDSet11_1Lu_JOB_CD: TStringField;
    CDSet11_1ID: TStringField;
    CDSet11_1DTE: TStringField;
    CDSet11_1CLS_CD: TStringField;
    CDSet11_1JOBTYPE_CD: TStringField;
    CDSet11_1POSRK_CD: TStringField;
    CDSet11_1DUTY_CD: TStringField;
    CDSet11_1PYSTEP: TStringField;
    CDSet11_1BLN_CD: TStringField;
    CDSet11_1WKAT_CD: TStringField;
    CDSet11_1CTNT: TStringField;
    CDSet11_1EDTE: TStringField;
    CDSet11_1JOB_CD: TStringField;
    CDSet11: TADOQuery;
    CDSet11DTE: TStringField;
    CDSet11Lu_CLS_CD: TStringField;
    CDSet11Lu_JOBTYPE_CD: TStringField;
    CDSet11Lu_POSRK_CD: TStringField;
    CDSet11Lu_DUTY_CD: TStringField;
    CDSet11PYSTEP: TStringField;
    CDSet11Lu_BLN_CD: TStringField;
    CDSet11Lu_WKAT_CD: TStringField;
    CDSet11Lu_JOB_CD: TStringField;
    CDSet11CTNT: TStringField;
    CDSet11EDTE: TStringField;
    CDSet11DUTY_CD: TStringField;
    CDSet11WKAT_CD: TStringField;
    CDSet11BLN_CD: TStringField;
    CDSet11JOB_CD: TStringField;
    CDSet11ID: TStringField;
    CDSet11JOBTYPE_CD: TStringField;
    CDSet11CLS_CD: TStringField;
    CDSet11POSRK_CD: TStringField;
    CDSet12: TADOQuery;
    CDSet1PTM_WKTM: TBCDField;
    CDSet11_1EDIT_ID: TStringField;
    CDSet11_1EDIT_DTE: TStringField;
    CDSet9EDIT_ID: TStringField;
    CDSet9EDIT_DTE: TStringField;
    CDSet8EDIT_ID: TStringField;
    CDSet8EDIT_DTE: TStringField;
    CDSet11SEQ: TIntegerField;
    CDSet11EDIT_ID: TStringField;
    CDSet11EDIT_DTE: TStringField;
    CDSet11_1SEQ: TIntegerField;
    tmp_GETSEQ: TADOQuery;
    tmp_GETSEQSEQ: TIntegerField;
    CDSet1EDIT_DTE: TStringField;
    Btn107_I: TBitBtn;
    Btn107_D: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure bbt_closeClick(Sender: TObject);
    procedure CDSet8NewRecord(DataSet: TDataSet);
    procedure CDSet9NewRecord(DataSet: TDataSet);
    procedure Btn107_IClick(Sender: TObject);
    procedure Btn107_DClick(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure CDSet8CalcFields(DataSet: TDataSet);
    procedure CDSet9CalcFields(DataSet: TDataSet);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure cbb_SchoolKeyPress(Sender: TObject; var Key: Char);
    procedure dblcbx_MAS_NMEnter(Sender: TObject);
    procedure cbb_SchoolExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cbb_School2KeyPress(Sender: TObject; var Key: Char);
    procedure cbb_School2Exit(Sender: TObject);
    procedure dblcbx_DOC_NMEnter(Sender: TObject);
    procedure cbb_MAJKeyPress(Sender: TObject; var Key: Char);
    procedure cbb_MAJExit(Sender: TObject);
    procedure dblcbx_MAS_MAJEnter(Sender: TObject);
    procedure cbb_MAJ2KeyPress(Sender: TObject; var Key: Char);
    procedure cbb_MAJ2Exit(Sender: TObject);
    procedure dblcbx_DOC_MAJEnter(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure cbx_YNClick(Sender: TObject);
    procedure Btn3000Click(Sender: TObject);
    procedure cbb_DeptExit(Sender: TObject);
    procedure cbb_DeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure DBGrid7ColEnter(Sender: TObject);
    procedure DBGrid7DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure cbb_DEPT2Exit(Sender: TObject);
    procedure cbb_DEPT2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbb_DEPT2KeyPress(Sender: TObject; var Key: Char);
    procedure DBGrid10DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure DBGrid10ColEnter(Sender: TObject);
    procedure DBGrid10ColExit(Sender: TObject);
    procedure cbb_DEPT3Exit(Sender: TObject);
    procedure cbb_DEPT3KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbb_DEPT3KeyPress(Sender: TObject; var Key: Char);
    procedure DBGrid11ColEnter(Sender: TObject);
    procedure DBGrid11ColExit(Sender: TObject);
    procedure DBGrid11DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure PageControl1Change(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure bbt_del11Click(Sender: TObject);
    procedure CDSet11_1CalcFields(DataSet: TDataSet);
    procedure CDSet11CalcFields(DataSet: TDataSet);
    procedure BitBtn2Click(Sender: TObject);
    procedure CDSet11_1AfterScroll(DataSet: TDataSet);
    procedure RG_1Click(Sender: TObject);
    procedure DTP2CloseUp(Sender: TObject);
    procedure DTP2Enter(Sender: TObject);
    procedure DTP3Enter(Sender: TObject);
    procedure DTP3CloseUp(Sender: TObject);
    procedure DTP4Enter(Sender: TObject);
    procedure DTP5Enter(Sender: TObject);
    procedure DTP4CloseUp(Sender: TObject);
    procedure DTP5CloseUp(Sender: TObject);
    procedure DTP1CloseUp(Sender: TObject);
    procedure DTP1Enter(Sender: TObject);
    procedure dblkcb_PASTEnter(Sender: TObject);
    procedure cbb_DEPT4Click(Sender: TObject);
    procedure cbb_DEPT4Exit(Sender: TObject);
    procedure cbb_DEPT4KeyPress(Sender: TObject; var Key: Char);
    procedure chk1Click(Sender: TObject);
    procedure chk2Click(Sender: TObject);
    procedure chk3Click(Sender: TObject);
    procedure chk4Click(Sender: TObject);
    procedure dbed_NMKeyPress(Sender: TObject; var Key: Char);
    procedure CDSet8BeforePost(DataSet: TDataSet);
    procedure CDSet9BeforePost(DataSet: TDataSet);
    procedure CDSet11_1BeforePost(DataSet: TDataSet);
    procedure dbed_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbed_IDChange(Sender: TObject);
    procedure CDSet8BeforeDelete(DataSet: TDataSet);
    procedure CDSet9BeforeDelete(DataSet: TDataSet);
    procedure CDSet11_1NewRecord(DataSet: TDataSet);
    procedure CDSet11_1BeforeDelete(DataSet: TDataSet);
  private
    st_SchoolCd : TStringList;
    gb_Form : String;
    gb_DTE,gb_JOBTYPE_CD,gb_POSRK_CD,gb_DUTY_CD,gb_PYSTEP,gb_BLN_CD,gb_WKAT_CD,gb_CTNT : String;
    gb_EDTE,gb_JOB_CD : String;
    st_DeptCd : TStringList;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9720S: TGA9720S;

  procedure PostKeyEx( hWindow: HWnd; key: Word; Const shift: TShiftState; Specialkey: Boolean );

implementation

uses
    GA1000T,
    GA1001T,
    GADMCOT,
    PCLASS2,
    GALOGNT,
    mUtils
    ;

{$R *.DFM}


procedure TGA9720S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   st_SchoolCd.Destroy;
   st_DeptCd.Destroy;
   GA9720S := nil;
   Action := caFree;
end;

procedure TGA9720S.FormShow(Sender: TObject);
begin
  with GADMCOS do
  begin
    // 직종
    CDSet005.Active := False;
    CDSet005.Active := True;
    // 직급
    CDSet007.Active := False;
    CDSet007.Active := True;
    // 직책
    CDSet008.Active := False;
    CDSet008.Active := True;
    // 직무
    CDSet009.Active := False;
    CDSet009.Active := True;
    // 발령구분
    CDSet010.Active := False;
    CDSet010.Active := True;
    // 수여기관
    CDSet032.Active := False;
    CDSet032.Active := True;
    // 징계명
    CDSet033.Active := False;
    CDSet033.Active := True;
    // 상훈
    CDSet044.Active := False;
    CDSet044.Active := True;

    CDSet099.Active   := False;
    CDSet099.Active   := True;

    CDSet_dept.Active := False;
    CDSet_dept.Active := True;
  end;

    CDSetnm.Close;
    CDSetnm.SQL.Clear;
    CDSetnm.SQL.Text := ' SELECT * FROM GAINSAMT '
                       +' WHERE ID = ''1'' ';
    CDSetnm.Open;

  dbed_ID.SetFocus ;
end;

procedure TGA9720S.bbt_saveClick(Sender: TObject);
var
  max_Day,max_Day_Cost_Unit : String;
  Chk : Boolean;
begin
  Try
    Screen.Cursor := crHourGlass;

    with CDSet1 do
    begin
      if ( Modified ) or ( State in [dsEdit, dsInsert] ) then
        Post;
    end;

    with CDSet8 do
    begin
      if ( Modified ) or ( State in [dsEdit, dsInsert] ) then
        Post;
    end;

    with CDSet9 do
    begin
      if ( Modified ) or ( State in [dsEdit, dsInsert] ) then
      begin
        Post;
      end;
    end;

    with CDSet11_1 do
    begin
      Chk := False;
      if ( Modified ) or ( State in [dsEdit, dsInsert] ) then
      begin
        try
          First;
          DisableControls;
          While not eof do
          begin
            if (FieldByName('CLS_CD').AsString = '51') and
               (Length(FieldByName('WKAT_CD').AsString) = 0) then
            begin
              Chk := True;
              ShowMessage('근무지가 입력 않되었습니다.'+#13+'근무지를 입력하세요 !');
              Break;
            end;
            Next;
          end;

        finally
          EnableControls;
        end;

        if Chk then
        begin
          DBGrid7.SelectedIndex := 1;
          DBGrid7.SetFocus;
          Exit;
        end;

        Chk := True;

        Post;

        max_Day := '';
        max_Day_Cost_Unit := '';

        if cbx_YN.State = cbchecked  then
        begin
          CDSet11.Active := False;
          CDSet11.Parameters.ParamByName('IN_ID').Value := CDSetnm.FieldByName('ID').AsString;
          CDSet11.Active := True;

          //max_Day := CDSet11.FieldByName('DTE').AsString;
          //max_Day_Cost_Unit := CDSet11.FieldByName('WKAT_CD').AsString;

          try
            CDSet11.DisableControls;
            While not CDSet11.Eof do
            begin
              if (length(CDSet11.FieldByName('WKAT_CD').AsString) > 0) and
                 (max_Day < CDSet11.FieldByName('DTE').AsString) then
              begin
                max_Day := CDSet11.FieldByName('DTE').AsString;
                max_Day_Cost_Unit := CDSet11.FieldByName('WKAT_CD').AsString;
              end;
              {
              if (CDSet11.FieldByName('CLS_CD').AsString = '51') and
                 (max_Day < CDSet11.FieldByName('DTE').AsString) then
              begin
                max_Day := CDSet11.FieldByName('DTE').AsString;
                max_Day_Cost_Unit := CDSet11.FieldByName('WKAT_CD').AsString;
              end;
              }
              CDSet11.Next;
            end;

          finally
            CDSet11.EnableControls;
          end;
        end;

        if Length(max_Day_Cost_Unit) > 0 then
        begin
          if CDSetnm.FieldByName('COST_UNT_CD').AsString <> max_Day_Cost_Unit then
          begin
            if MessageDlg('인사기본정보와 발령사항의 근무지가 틀립니다 !'+#13+
               '근무지를 변경하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrYes then
            begin
              CDSetnm.Edit;
              CDSetnm.FieldByName('COST_UNT_CD').AsString := max_Day_Cost_Unit;
              Post;
            end;
          end;
        end;
      end;
    end;

    if Chk then
    begin
      if (cbx_YN.State = cbchecked) then
      begin
        CDSet11_1.Active := False;
        CDSet11_1.Parameters.ParamByName('IN_ID').Value := CDSetnm.FieldByName('ID').AsString;
        CDSet11_1.Active := True;
      end
      else
      begin
        CDSet11.Active := False;
        CDSet11.Parameters.ParamByName('IN_ID').Value := CDSetnm.FieldByName('ID').AsString;
        CDSet11.Active := True;
      end
    end;

    ShowMessage('저장 되었습니다 !');

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9720S.CDSet1BeforePost(DataSet: TDataSet);
begin
  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet1.FieldByName('EDIT_ID').Value  := s_UserID;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9720S.bbt_closeClick(Sender: TObject);
begin
   GA9720S.Close;
   GA9720S.Free;
end;

procedure TGA9720S.CDSet8NewRecord(DataSet: TDataSet);
begin
  CDSet8.FieldByName('ID').AsString := CDSetnm.FieldByName('ID').AsString;
end;

procedure TGA9720S.CDSet9NewRecord(DataSet: TDataSet);
begin
  CDSet9.FieldByName('ID').AsString := CDSetnm.FieldByName('ID').AsString;
end;

procedure TGA9720S.Btn107_IClick(Sender: TObject);
begin
  if PageControl1.ActivePage = TabSheet1 then
  begin
    CDSet8.Append;
  end
  else if PageControl1.ActivePage = TabSheet2 then
  begin
    CDSet9.Append;
  end;
end;

procedure TGA9720S.Btn107_DClick(Sender: TObject);
begin
  if PageControl1.ActivePage = TabSheet1 then
  begin
    if CDSet8.IsEmpty then
      Exit;

    CDSet8.Delete;
  end
  else if PageControl1.ActivePage = TabSheet2 then
  begin
    if CDSet9.IsEmpty then
      Exit;

    CDSet9.Delete;
  end
end;

procedure TGA9720S.bbt_DeleteClick(Sender: TObject);
begin
  with CDSet1 do
  begin
    if ( IsEmpty ) then
    begin
      ShowMessage('삭제할 내용이 없습니다 !');
      Exit;
    end;

    if ( not CDSet8.IsEmpty  ) or ( not CDSet9.IsEmpty  ) then
    begin
      if MessageDlg('자식데이타가 존재합니다 ! 삭제하시겠습니까 ?',
         mtConfirmation,[mbYes,mbNo],0) = mrNo then
      Exit;
    end;

    CDSet8.First;
    While not CDSet8.Eof do
    begin
      CDSet8.Delete;
    end;

    CDSet9.First;
    While not CDSet9.Eof do
    begin
      CDSet9.Delete;
    end;

    Delete;

    ShowMessage('삭제되었습니다 !');
  end;
end;

procedure TGA9720S.bbt_findClick(Sender: TObject);
var
  s_ID, sString : String;
begin
  Try
    Screen.Cursor := crHourGlass ;

    s_ID := Trim(dbed_ID.Text);
    //---------------------------------------------------------------------------
	  // Description	: 간호사테이블을 조회한다.
    // Relational Table: GANURSET
    //---------------------------------------------------------------------------
    CDSetnm.Close;
    CDSetnm.SQL.Clear;
    CDSetnm.SQL.Text := ' SELECT * FROM GAINSAMT '
                       +' WHERE ID = ''' + s_ID + ''' ';
    CDSetnm.Open;

    if (CDSetnm.IsEmpty)  then
    begin
      BitBtn2Click(Sender);
      ShowMessage('인사정보에 등록되지 않은 사번입니다 !');
      Exit;
    end;

    if not ((CDSetnm.FieldByName('DEPT_CD').AsString = 'NU') or
       (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '32') or
       (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '43') or
       (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '51') or
       (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '72')) then
    begin
      BitBtn2Click(Sender);
      ShowMessage('간호부직원이 아닙니다 !');
      Exit;
    end;

    if (dbed_NM.Text <> '')  then
    begin
      //------------------------------------------------------------------------
      // Description	: 간호사테이블을 조회한다.
      // Relational Table: GANURSET
      //------------------------------------------------------------------------
      CDSet1.Active:= False;
      CDSet1.Parameters.ParamByName('IN_ID').Value := s_ID;
      CDSet1.Active:= True;

      //------------------------------------------------------------------------
      // Description	: 간호사상훈사항테이블을 조회한다.
      // Relational Table: GAAWARNT
      //------------------------------------------------------------------------
      CDSet8.Active:= False;
      CDSet8.Parameters.ParamByName('IN_ID').Value := s_ID;
      CDSet8.Active:= True;

      //------------------------------------------------------------------------
      // Description	: 간호사징계사항테이블을 조회한다.
      // Relational Table: GAPUNSNT
      //------------------------------------------------------------------------
      CDSet9.Active:= False;
      CDSet9.Parameters.ParamByName('IN_ID').Value := s_ID;
      CDSet9.Active:= True;

      if (CDSet1.IsEmpty)  then
      begin
        CDSet1.Append;
        CDSet1.FieldByName('ID').AsString := s_ID;
      end;

      if cbx_YN.Checked then
      begin
        //------------------------------------------------------------------------
        // Description	: 발령사항테이블을 조회한다.
        // Relational Table: GAAPOINT
        //------------------------------------------------------------------------
        CDSet11_1.Active := False;
        CDSet11_1.Parameters.ParamByName('IN_ID').Value := CDSetnm.FieldByName('ID').AsString;
        CDSet11_1.Active := True;
      end
      else
      begin
        //------------------------------------------------------------------------
        // Description	: 발령사항테이블을 조회한다.
        // Relational Table: GAAPOINT
        //------------------------------------------------------------------------
        CDSet11.Active := False;
        CDSet11.Parameters.ParamByName('IN_ID').Value := CDSetnm.FieldByName('ID').AsString;
        CDSet11.Active := True;
      end;

      Panel3.Enabled := True;
      PageControl1.Enabled := True;
    end;

  finally
    Screen.Cursor := crDefault;
    dbed_ID.SelectAll;
  end;
end;

procedure TGA9720S.CDSet8CalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('SERIALNO').AsInteger := ABS(DataSet.RecNo);
end;

procedure TGA9720S.CDSet9CalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('SERIALNO').AsInteger := ABS(DataSet.RecNo);
end;

procedure TGA9720S.CDSet1NewRecord(DataSet: TDataSet);
begin
//  DataSet.FieldByName('ID').AsString := CDSetnm.FieldByName('ID').AsString;
end;

procedure PostKeyEx( hWindow: HWnd; key: Word; Const shift: TShiftState; Specialkey: Boolean );
type
  TBuffers = Array [0..1] of TKeyboardState;
var
  pKeyBuffers : ^TBuffers;
  lparam: LongInt;
begin
  if IsWindow( hWindow ) then
   begin
     pKeyBuffers := nil;
     lparam := MakeLong( 0, MapVirtualKey( key, 0 ) );
     if Specialkey then
        lparam := lparam or $1000000;
     New( pKeyBuffers );
     try
       GetKeyboardState( pKeyBuffers^[1] );
       FillChar( pKeyBuffers^[0],Sizeof( TKeyboardState ), 0 );
       if ssShift In shift then
          pKeyBuffers^[0][VK_SHIFT] := $80;
       if ssAlt In shift then
        begin
          pKeyBuffers^[0][VK_MENU] := $80;
          lparam := lparam or $20000000;
        end;
       if ssCtrl in shift then
          pKeyBuffers^[0][VK_CONTROL] := $80;
       if ssLeft in shift then
          pKeyBuffers^[0][VK_LBUTTON] := $80;
       If ssRight  in shift then
          pKeyBuffers^[0][VK_RBUTTON] := $80;
       if ssMiddle in shift then
          pKeyBuffers^[0][VK_MBUTTON] := $80;

       SetKeyboardState( pKeyBuffers^[0] );

       if ssAlt in shift then
        begin
          PostMessage( hWindow, WM_SYSKEYDOWN, key, lparam);
          PostMessage( hWindow, WM_SYSKEYUP, key, lparam or $C0000000);
        end
       else
        begin
          PostMessage( hWindow, WM_KEYDOWN, key, lparam);
          PostMessage( hWindow, WM_KEYUP, key, lparam or $C0000000);
        end;

        Application.ProcessMessages;
        SetKeyboardState( pKeyBuffers^[1] );
        
     finally
       if pKeyBuffers <> nil then
          Dispose( pKeyBuffers );
     end;
  end;
end;

procedure TGA9720S.FormCreate(Sender: TObject);
begin
  Screen.Cursor := crSqlWait;
  st_SchoolCd := TStringList.Create;

  st_DeptCd := TStringList.Create;

  if GADMCOS.CDSet_Sysdate.Active = False then
    GADMCOS.CDSet_Sysdate.Active := True;

  With GADMCOS.CDSet_dept do
  begin
    if Active = False then
      Active := True;
    First;
    While Not Eof do
    begin
      cbb_Dept.Items.Add(FieldByName('CODNAME').AsString);
      st_DeptCd.Add(FieldByName('CCD').AsString);
      Next;
    end;
    
    cbb_Dept2.Items := cbb_Dept.Items;
    cbb_Dept3.Items := cbb_Dept.Items;
    cbb_Dept4.Items := cbb_Dept.Items;
  end;
end;

procedure TGA9720S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
{  with CDSet1 do
    if (Modified) or ( changecount > 0 ) or ( State in [dsEdit, dsInsert] ) or
       (CDSet8.Modified) or ( CDSet8.changecount > 0 ) or ( CDSet8.State in [dsEdit, dsInsert] ) or
       (CDSet9.Modified) or ( CDSet9.changecount > 0 ) or ( CDSet9.State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : bbt_saveClick(Sender);
        mrCancel : CanClose := False;
    end;
}
end;

procedure TGA9720S.cbb_SchoolKeyPress(Sender: TObject; var Key: Char);
var
  sText, sString : String;
  S : array[0..255] of Char;
begin
  if Length(Trim(cbb_School.Text)) = 0 then
    Exit;

  if (Length(Trim(cbb_School.Text)) > 0) and (Key = #13) then
  begin
    if (cbb_School.ItemIndex >= 0) and (cbb_School.DroppedDown) then
    begin
      cbb_School.DroppedDown := False;
      cbb_School.Visible := False;
      Exit;
    end;

    sText := cbb_School.Text+'%';
    cbb_School.Clear;
    st_SchoolCd.Clear;

    //------------------------------------------------------------------------
    // Description	: 공통코드테이블을 조회한다.
    // Relational Table: CCCODEST
    //------------------------------------------------------------------------
    With CDSet12 do
    begin
      Close;
      Sql.Clear;

      sString := ' SELECT '
                +'    CCD,      '
                +'    CODEGUBN, '
                +'    CODNAME,  '
                +'    ETC       '
                +'FROM CCCODEST '
                +'WHERE CODEGUBN = ''001'' ';
          if Trim(sText) <> '' then
            sString := sString + ' AND CODNAME LIKE ''' + sText + ''' ';

      Sql.Text := sString;
      Open;

      While Not Eof do
      begin
        cbb_School.Items.Add(CDSet12.FieldByName('CODNAME').AsString);
        st_SchoolCd.Add(CDSet12.FieldByName('CCD').AsString);
        Next;
      end;
    end;

    if CDSet12.IsEmpty then
    begin
      cbb_School.Text := Copy(sText,1,Length(sText)-1);
      ShowMessage('검색대상이 없습니다 !');
      Exit;
    end;

    StrPCopy(S, cbb_School.Text);
    with cbb_School do
    begin
      ItemIndex := Perform(LB_SELECTSTRING, 0, LongInt(@S));
      cbb_School.Text := Items[ItemIndex];
    end;

    dblcbx_MAS_NM.KeyValue := st_SchoolCd[cbb_School.ItemIndex];
    cbb_School.DroppedDown := True;

    Key := #0;
  end;
end;

procedure TGA9720S.dblcbx_MAS_NMEnter(Sender: TObject);
begin
  if length(dblcbx_MAS_NM.Text) > 0  then
    cbb_School.Text := dblcbx_MAS_NM.Text
  else
    cbb_School.Text := '';

  cbb_School.Visible := True;
  dblcbx_MAS_NM.Visible := False;
  cbb_School.SetFocus;
end;

procedure TGA9720S.cbb_SchoolExit(Sender: TObject);
begin
    if cbb_School.ItemIndex >= 0 then
    begin
      dblcbx_MAS_NM.KeyValue := st_SchoolCd[cbb_School.ItemIndex];
      CDSet1.Edit;
      CDSet1.FieldByName('MAS_NM').AsString := st_SchoolCd[cbb_School.ItemIndex];
    end
    else
    begin
      dblcbx_MAS_NM.KeyValue := '';
      CDSet1.Edit;
      CDSet1.FieldByName('MAS_NM').AsString := '';
    end;

    cbb_School.Visible := False;
    dblcbx_MAS_NM.Visible := True;
end;

procedure TGA9720S.cbb_School2KeyPress(Sender: TObject; var Key: Char);
var
  sText, sString : String;
  S : array[0..255] of Char;
begin
  if Length(Trim(cbb_School2.Text)) = 0 then
    Exit;

  if (Length(Trim(cbb_School2.Text)) > 0) and (Key = #13) then
  begin
    if (cbb_School2.ItemIndex >= 0) and (cbb_School2.DroppedDown) then
    begin
      cbb_School2.DroppedDown := False;
      cbb_School2.Visible := False;
      Exit;
    end;

    sText := cbb_School2.Text+'%';
    cbb_School2.Clear;
    st_SchoolCd.Clear;

    With CDSet12 do
    begin
      Close;
      Sql.Clear;

      sString := ' SELECT '
                +'    CCD,      '
                +'    CODEGUBN, '
                +'    CODNAME,  '
                +'    ETC       '
                +'FROM CCCODEST '
                +'WHERE CODEGUBN = ''001'' ';
          if Trim(sText) <> '' then
            sString := sString + ' AND CODNAME LIKE ''' + sText + ''' ';

      Sql.Text := sString;
      Open;

      While Not Eof do
      begin
        cbb_School2.Items.Add(FieldByName('CODNAME').AsString);
        st_SchoolCd.Add(FieldByName('CCD').AsString);
        Next;
      end;
    end;

    if CDSet12.IsEmpty then
    begin
      cbb_School2.Text := Copy(sText,1,Length(sText)-1);
      ShowMessage('검색대상이 없습니다 !');
      Exit;
    end;

    StrPCopy(S, cbb_School2.Text);
    with cbb_School2 do
    begin
      ItemIndex := Perform(LB_SELECTSTRING, 0, LongInt(@S));
      cbb_School2.Text := Items[ItemIndex];
    end;

    dblcbx_DOC_NM.KeyValue := st_SchoolCd[cbb_School2.ItemIndex];
    cbb_School2.DroppedDown := True;

    Key := #0;
  end;
end;

procedure TGA9720S.cbb_School2Exit(Sender: TObject);
begin
    if cbb_School2.ItemIndex >= 0 then
    begin
      dblcbx_DOC_NM.KeyValue := st_SchoolCd[cbb_School2.ItemIndex];
      CDSet1.Edit;
      CDSet1.FieldByName('DOC_NM').AsString := st_SchoolCd[cbb_School2.ItemIndex];
    end
    else
    begin
      dblcbx_DOC_NM.KeyValue := '';
      CDSet1.Edit;
      CDSet1.FieldByName('DOC_NM').AsString := '';
    end;

    cbb_School2.Visible := False;
    dblcbx_DOC_NM.Visible := True;
end;

procedure TGA9720S.dblcbx_DOC_NMEnter(Sender: TObject);
begin
  if length(dblcbx_DOC_NM.Text) > 0 then
    cbb_School2.Text := dblcbx_DOC_NM.Text
  else
    cbb_School2.Text := '';

  cbb_School2.Visible := True;
  dblcbx_DOC_NM.Visible := False;
  cbb_School2.SetFocus;

end;

procedure TGA9720S.cbb_MAJKeyPress(Sender: TObject; var Key: Char);
var
  sText, sString : String;
  S : array[0..255] of Char;
begin
  if Length(Trim(cbb_MAJ.Text)) = 0 then
    Exit;

  if (Length(Trim(cbb_MAJ.Text)) > 0) and (Key = #13) then
  begin
    if (cbb_MAJ.ItemIndex >= 0) and (cbb_MAJ.DroppedDown) then
    begin
      cbb_MAJ.DroppedDown := False;
      cbb_MAJ.Visible := False;
      Exit;
    end;

    sText := cbb_MAJ.Text+'%';
    cbb_MAJ.Clear;
    st_SchoolCd.Clear;

    With CDSet12 do
    begin
      Close;
      Sql.Clear;

      sString := ' SELECT '
                +'    CCD,      '
                +'    CODEGUBN, '
                +'    CODNAME,  '
                +'    ETC       '
                +'FROM CCCODEST '
                +'WHERE CODEGUBN = ''023'' ';
          if Trim(sText) <> '' then
            sString := sString + ' AND CODNAME LIKE ''' + sText + ''' ';

      Sql.Text := sString;
      Open;

      While Not Eof do
      begin
        cbb_MAJ.Items.Add(FieldByName('CODNAME').AsString);
        st_SchoolCd.Add(FieldByName('CCD').AsString);
        Next;
      end;
    end;

    if CDSet12.IsEmpty then
    begin
      cbb_MAJ.Text := Copy(sText,1,Length(sText)-1);
      ShowMessage('검색대상이 없습니다 !');
      Exit;
    end;

    StrPCopy(S, cbb_MAJ.Text);
    // LB_SELECTSTRING message는 S(Edit1.Text)에 가장 근접한 list item의
    // index를 리턴한다
    with cbb_MAJ do
    begin
      ItemIndex := Perform(LB_SELECTSTRING, 0, LongInt(@S));
      cbb_MAJ.Text := Items[ItemIndex];
    end;

    dblcbx_MAS_MAJ.KeyValue := st_SchoolCd[cbb_MAJ.ItemIndex];
    cbb_MAJ.DroppedDown := True;

    Key := #0;
  end;
end;

procedure TGA9720S.cbb_MAJExit(Sender: TObject);
begin
  if Length(Trim(cbb_MAJ.Text)) = 0 then
  begin
    dblcbx_MAS_MAJ.KeyValue := '';
    CDSet1.Edit;
    CDSet1.FieldByName('MAS_MAJ').AsString := '';
  end
  else
  begin
    if cbb_MAJ.ItemIndex >= 0 then
    begin
      dblcbx_MAS_MAJ.KeyValue := st_SchoolCd[cbb_MAJ.ItemIndex];
      CDSet1.Edit;
      CDSet1.FieldByName('MAS_MAJ').AsString := st_SchoolCd[cbb_MAJ.ItemIndex];
    end;
  end;

  dblcbx_MAS_MAJ.Visible := True;
end;

procedure TGA9720S.dblcbx_MAS_MAJEnter(Sender: TObject);
begin
  if length(dblcbx_MAS_MAJ.Text) > 0 then
    cbb_MAJ.Text := dblcbx_MAS_MAJ.Text
  else
    cbb_MAJ.Text := '';

  cbb_MAJ.Visible := True;
  dblcbx_MAS_MAJ.Visible := False;
  cbb_MAJ.SetFocus;
end;

procedure TGA9720S.cbb_MAJ2KeyPress(Sender: TObject; var Key: Char);
var
  sText, sString : String;
  S : array[0..255] of Char;
begin
  if Length(Trim(cbb_MAJ2.Text)) = 0 then
    Exit;

  if (Length(Trim(cbb_MAJ2.Text)) > 0) and (Key = #13) then
  begin
    if (cbb_MAJ2.ItemIndex >= 0) and (cbb_MAJ2.DroppedDown) then
    begin
      cbb_MAJ2.DroppedDown := False;
      cbb_MAJ2.Visible := False;
      Exit;
    end;

    sText := cbb_MAJ2.Text+'%';
    cbb_MAJ2.Clear;
    st_SchoolCd.Clear;

    With CDSet12 do
    begin
      Close;
      Sql.Clear;

      sString := ' SELECT '
                +'    CCD,      '
                +'    CODEGUBN, '
                +'    CODNAME,  '
                +'    ETC       '
                +'FROM CCCODEST '
                +'WHERE CODEGUBN = ''023'' ';
          if Trim(sText) <> '' then
            sString := sString + ' AND CODNAME LIKE ''' + sText + ''' ';

      Sql.Text := sString;
      Open;

      While Not Eof do
      begin
        cbb_MAJ2.Items.Add(FieldByName('CODNAME').AsString);
        st_SchoolCd.Add(FieldByName('CCD').AsString);
        Next;
      end;
    end;

    if CDSet12.IsEmpty then
    begin
      cbb_MAJ2.Text := Copy(sText,1,Length(sText)-1);
      ShowMessage('검색대상이 없습니다 !');
      Exit;
    end;

    StrPCopy(S, cbb_MAJ2.Text);
    // LB_SELECTSTRING message는 S(Edit1.Text)에 가장 근접한 list item의
    // index를 리턴한다
    with cbb_MAJ2 do
    begin
      ItemIndex := Perform(LB_SELECTSTRING, 0, LongInt(@S));
      cbb_MAJ2.Text := Items[ItemIndex];
    end;

    dblcbx_DOC_MAJ.KeyValue := st_SchoolCd[cbb_MAJ2.ItemIndex];
    cbb_MAJ2.DroppedDown := True;

    Key := #0;
  end;
end;

procedure TGA9720S.cbb_MAJ2Exit(Sender: TObject);
begin
  if Length(Trim(cbb_MAJ2.Text)) = 0 then
  begin
    dblcbx_DOC_MAJ.KeyValue := '';
    CDSet1.Edit;
    CDSet1.FieldByName('DOC_MAJ').AsString := '';
  end
  else
  begin
    if cbb_MAJ2.ItemIndex >= 0 then
    begin
      dblcbx_DOC_MAJ.KeyValue := st_SchoolCd[cbb_MAJ2.ItemIndex];
      CDSet1.Edit;
      CDSet1.FieldByName('DOC_MAJ').AsString := st_SchoolCd[cbb_MAJ2.ItemIndex];
    end;
  end;
  dblcbx_DOC_MAJ.Visible := True;
end;

procedure TGA9720S.dblcbx_DOC_MAJEnter(Sender: TObject);
begin
  if length(dblcbx_DOC_MAJ.Text) > 0 then
    cbb_MAJ2.Text := dblcbx_DOC_MAJ.Text
  else
    cbb_MAJ2.Text := '';

  cbb_MAJ2.Visible := True;
  dblcbx_DOC_MAJ.Visible := False;
  cbb_MAJ2.SetFocus;
end;

procedure TGA9720S.FormActivate(Sender: TObject);
begin
  if gb_Form = 'T' then
    Exit;

  try
    Screen.Cursor := crHourGlass ;
    
    sysDelay(1);

    if GADMCOS.CDSet001.Active = False then
      GADMCOS.CDSet001.Active := True;

    if GADMCOS.CDSet023.Active = False then
      GADMCOS.CDSet023.Active := True;

  finally
    gb_Form := 'T';
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9720S.cbx_YNClick(Sender: TObject);
begin
  if cbx_YN.State  =  cbUnchecked  then
  begin
    CDSet11.Active := False;
    CDSet11.Parameters.ParamByName('IN_ID').Value := CDSetnm.FieldByName('ID').AsString;
    CDSet11.Active := True;
    DBGrid7.DataSource := DS11;

    Btn3000.Visible   := False;
    bbt_Del11.Visible := False;
    Btn3000.Enabled   := False;
    bbt_Del11.Enabled := False;
    DBGrid7.Options := DBGrid7.Options+[dgRowSelect];
    DBGrid7.Options := DBGrid7.Options+[dgAlwaysShowEditor];
  end
  else
  begin
    CDSet11_1.Active := False;
    CDSet11_1.Parameters.ParamByName('IN_ID').Value := CDSetnm.FieldByName('ID').AsString;
    CDSet11_1.Active := True;
    DBGrid7.DataSource := DS11_1;

    Btn3000.Visible   := True;
    bbt_Del11.Visible := True;
    Btn3000.Enabled   := True;
    bbt_Del11.Enabled := True;

    DBGrid7.Options := DBGrid7.Options-[dgRowSelect];
    DBGrid7.Options := DBGrid7.Options+[dgEditing];
    DBGrid7.Options := DBGrid7.Options-[dgAlwaysShowEditor];
  end;
end;

procedure TGA9720S.Btn3000Click(Sender: TObject);
begin
  CDSet11_1.Append;
end;

procedure TGA9720S.cbb_DeptExit(Sender: TObject);
begin

  if (DBGrid7.SelectedIndex = 2) then
  begin
    //if cbb_Dept.Text <> CDSet11.FieldByName('LIC_NM').AsString then
    begin
      if Length(Trim(cbb_Dept.Text)) = 0 then
      begin
        //if not (CDSet11.State in [dsEdit,dsInsert]) then
        CDSet11_1.Edit;
        CDSet11_1.FieldByName('WKAT_CD').AsString := '';
        CDSet11_1.FieldByName('Lu_WKAT_CD').AsString := '';
      end
      else
      begin
        if cbb_Dept.ItemIndex >= 0 then
        begin
          CDSet11_1.Edit;
          CDSet11_1.FieldByName('WKAT_CD').AsString := st_DeptCd[cbb_Dept.ItemIndex];
          CDSet11_1.FieldByName('Lu_WKAT_CD').AsString := cbb_Dept.Text;
        end;
      end;
      DBGrid7.SelectedIndex := 3;
    end;
  end;
  
end;

procedure TGA9720S.cbb_DeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Shift = [ssCtrl]) and (Key = VK_Control) then
  begin
    With CDSet11_1 do
    begin
      Edit;

      if (DBGrid7.SelectedIndex = 2) and (cbb_Dept.ItemIndex > 0) then
      begin
        FieldByName('WKAT_CD').AsString := st_DeptCd[cbb_Dept.ItemIndex];
        FieldByName('Lu_WKAT_CD').AsString := cbb_Dept.Text;
        if GADMCOS.CDSet_dept.Locate('CCD',st_DeptCd[cbb_Dept.ItemIndex],[loCaseInsensitive]) then
        //if GADMCOS.CDSet_dept.FindKey([st_DeptCd[cbb_Dept.ItemIndex]]) then
        begin
          if GADMCOS.CDSet_dept.FieldByName('YN').AsString <> 'Y' then
            ShowMessage('현재 사용하지 않는 부서입니다! 확인하십시오');
        end;
      end;
    end;

    cbb_Dept.DroppedDown := False;
    cbb_Dept.Visible := False;
    with DBGrid7 do
    if SelectedIndex < (FieldCount -1) then
      SelectedIndex := SelectedIndex + 1
    else
      SelectedIndex := 0;

    //SendMessage(cbb_Dept.Handle, CB_SHOWDROPDOWN, Integer(False), 0);
    DBGrid7.SetFocus;
  end;
end;

procedure TGA9720S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept.Text)) = 0 then
      Exit;

    if cbb_Dept.DroppedDown then
    begin
      if cbb_Dept.ItemIndex >= 0 then
      begin
        With CDSet11_1 do
        begin
          Edit;

          FieldByName('WKAT_CD').AsString := st_DeptCd[cbb_Dept.ItemIndex];
          FieldByName('Lu_WKAT_CD').AsString := cbb_Dept.Text;
          if GADMCOS.CDSet_dept.Locate('CCD',st_DeptCd[cbb_Dept.ItemIndex],[loCaseInsensitive]) then
          //if GADMCOS.CDSet_dept.FindKey([st_DeptCd[cbb_Dept.ItemIndex]]) then
          begin
            if GADMCOS.CDSet_dept.FieldByName('YN').AsString <> 'Y' then
              ShowMessage('현재 사용하지 않는 부서입니다! 확인하십시오');
          end;
        end;
      end;
      cbb_Dept.DroppedDown := False;
    end
    else
    begin
      cbb_Dept.DroppedDown := True;
      Key := #0;
    end;
  end;
end;

procedure TGA9720S.DBGrid7ColEnter(Sender: TObject);
begin
  if (DBGrid7.SelectedIndex <> 1) and (cbb_Dept.Visible) then
    cbb_Dept.Visible := False;
end;

procedure TGA9720S.DBGrid7DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
{
//  if Column.Field(5).AsString = '51' then
  if cbx_YN.Checked then
  begin
    if CDSet11_1.FieldByName('CLS_CD').AsString = '51' then
    begin
      if (Column.Index = 1) or (Column.Index = 2) or (Column.Index = 3) then
      begin
        with (Sender as TDBGrid).Canvas do begin
          Brush.Color := $00D0FFFF;
          FillRect(Rect);
          if Column.Index = 1 then
            TextOut(Rect.Left, Rect.Top, InsertBar(Column.Field.AsString))
          else
            TextOut(Rect.Left, Rect.Top, Column.Field.AsString);
        end;
      end;
    end
    else
    begin
      if (Column.Index = 1) or (Column.Index = 3) then
      begin
        with (Sender as TDBGrid).Canvas do begin
          Brush.Color := clSilver;
          FillRect(Rect);
          if Column.Index = 1 then
            TextOut(Rect.Left, Rect.Top, InsertBar(Column.Field.AsString))
          else
            TextOut(Rect.Left, Rect.Top, Column.Field.AsString);
        end;
      end
      else if (Column.Index = 2) then
      begin
        with (Sender as TDBGrid).Canvas do begin
          Brush.Color := $00D0FFFF;
          FillRect(Rect);
          TextOut(Rect.Left, Rect.Top, Column.Field.AsString);
        end;
      end;
    end;
  end;
  }
  if ( gdSelected in State ) and (DBGrid7.SelectedIndex = 2) and
     (not Column.ReadOnly) and (not CDSet11_1.IsEmpty) then
  begin
    cbb_Dept.Text := CDSet11_1.FieldByName('Lu_WKAT_CD').AsString;
    with cbb_Dept do begin
      Left    := Rect.Left   + DBGrid7.Left;
      Top     := Rect.Top    + DBGrid7.Top;
      Width   := Rect.Right  - Rect.Left+4;
      cbb_Dept.Visible := True;
      cbb_Dept.SetFocus;
    end;
  end;
end;

procedure TGA9720S.cbb_DEPT2Exit(Sender: TObject);
begin
  if (DBGrid10.SelectedIndex = 6) then
  begin
    //if cbb_Dept2.Text <> CDSet11.FieldByName('LIC_NM').AsString then
    begin
      if Length(Trim(cbb_Dept2.Text)) = 0 then
      begin
        //if not (CDSet11.State in [dsEdit,dsInsert]) then
        CDSet8.Edit;
        CDSet8.FieldByName('THN_DEPT_CD').AsString := '';
        CDSet8.FieldByName('Lu_THN_DEPT_CD').AsString := '';
      end
      else
      begin
        if cbb_Dept2.ItemIndex >= 0 then
        begin
          CDSet8.Edit;
          CDSet8.FieldByName('THN_DEPT_CD').AsString := st_DeptCd[cbb_Dept2.ItemIndex];
          CDSet8.FieldByName('Lu_THN_DEPT_CD').AsString := cbb_Dept2.Text;
        end;
      end;
    end;
    DBGrid10.SelectedIndex := 7;
  end;
end;

procedure TGA9720S.cbb_Dept2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Shift = [ssCtrl]) and (Key = VK_Control) then
  begin
    With CDSet8 do
    begin
      Edit;

      // 학교
      if (DBGrid10.SelectedIndex = 6) and (cbb_Dept2.ItemIndex > 0) then
      begin
        FieldByName('THN_DEPT_CD').AsString := st_DeptCd[cbb_Dept2.ItemIndex];
        FieldByName('Lu_THN_DEPT_CD').AsString := cbb_Dept2.Text;
      end;
    end;

    cbb_Dept2.DroppedDown := False;
    cbb_Dept2.Visible := False;
    with DBGrid10 do
    if SelectedIndex < (FieldCount -1) then
      SelectedIndex := SelectedIndex + 1
    else
      SelectedIndex := 0;

    //SendMessage(cbb_Dept2.Handle, CB_SHOWDROPDOWN, Integer(False), 0);
    DBGrid10.SetFocus;
  end;
end;

procedure TGA9720S.cbb_Dept2KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept2.Text)) = 0 then
      Exit;

    if cbb_Dept2.DroppedDown then
    begin
      if cbb_Dept2.ItemIndex >= 0 then
      begin
        With CDSet8 do
        begin
          Edit;
          FieldByName('THN_DEPT_CD').AsString := st_DeptCd[cbb_Dept2.ItemIndex];
          FieldByName('Lu_THN_DEPT_CD').AsString := cbb_Dept2.Text;
        end;
      end;
      cbb_Dept2.DroppedDown := False;
    end
    else
    begin
      cbb_Dept2.DroppedDown := True;
      Key := #0;
    end;
  end;
end;

procedure TGA9720S.DBGrid10DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if ( gdSelected in State ) and (DBGrid10.SelectedIndex = 6) and (not CDSet8.IsEmpty) then
  begin
    cbb_Dept2.Text := CDSet8.FieldByName('Lu_THN_DEPT_CD').AsString;
    with cbb_Dept2 do begin
      Left    := Rect.Left   + DBGrid10.Left;
      Top     := Rect.Top    + DBGrid10.Top;
      Width   := Rect.Right  - Rect.Left+4;
      cbb_Dept2.Visible := True;
      cbb_Dept2.SetFocus;
    end;
  end;
end;

procedure TGA9720S.DBGrid10ColEnter(Sender: TObject);
begin
  if (DBGrid10.SelectedIndex <> 1) and (cbb_Dept2.Visible) then
    cbb_Dept2.Visible := False;
end;

procedure TGA9720S.DBGrid10ColExit(Sender: TObject);
begin
  DBGrid10.Options := DBGrid10.Options+[dgAlwaysShowEditor];
  DBGrid10.Options := DBGrid10.Options-[dgAlwaysShowEditor];
end;

procedure TGA9720S.cbb_DEPT3Exit(Sender: TObject);
begin
  if (DBGrid11.SelectedIndex = 4) then
  begin
    //if cbb_Dept.Text <> CDSet9.FieldByName('LIC_NM').AsString then
    begin
      if Length(Trim(cbb_Dept3.Text)) = 0 then
      begin
        //if not (CDSet9.State in [dsEdit,dsInsert]) then
        CDSet9.Edit;
        CDSet9.FieldByName('DEPT_CD').AsString := '';
        CDSet9.FieldByName('Lu_DEPT_CD').AsString := '';
      end
      else
      begin
        if cbb_Dept3.ItemIndex >= 0 then
        begin
          CDSet9.Edit;
          CDSet9.FieldByName('DEPT_CD').AsString := st_DeptCd[cbb_Dept3.ItemIndex];
          CDSet9.FieldByName('Lu_DEPT_CD').AsString := cbb_Dept3.Text;
        end;
      end;
    end;
    DBGrid11.SelectedIndex := 5;
  end;
end;

procedure TGA9720S.cbb_Dept3KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Shift = [ssCtrl]) and (Key = VK_Control) then
  begin
    With CDSet9 do
    begin
      Edit;

      // 학교
      if (DBGrid11.SelectedIndex = 4) and (cbb_Dept3.ItemIndex > 0) then
      begin
        FieldByName('DEPT_CD').AsString := st_DeptCd[cbb_Dept3.ItemIndex];
        FieldByName('Lu_DEPT_CD').AsString := cbb_Dept3.Text;
      end;
    end;

    cbb_Dept3.DroppedDown := False;
    cbb_Dept3.Visible := False;
    with DBGrid11 do
    if SelectedIndex < (FieldCount -1) then
      SelectedIndex := SelectedIndex + 1
    else
      SelectedIndex := 0;

    //SendMessage(cbb_Dept3.Handle, CB_SHOWDROPDOWN, Integer(False), 0);
    DBGrid11.SetFocus;
  end;
end;

procedure TGA9720S.cbb_Dept3KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept3.Text)) = 0 then
      Exit;

    if cbb_Dept3.DroppedDown then
    begin
      if cbb_Dept3.ItemIndex >= 0 then
      begin
        With CDSet9 do
        begin
          Edit;

          // 자격면허
          FieldByName('DEPT_CD').AsString := st_DeptCd[cbb_Dept3.ItemIndex];
          FieldByName('Lu_DEPT_CD').AsString := cbb_Dept3.Text;
        end;
      end;
      cbb_Dept3.DroppedDown := False;
    end
    else
    begin
      cbb_Dept3.DroppedDown := True;
      Key := #0;
    end;
  end;
end;

procedure TGA9720S.DBGrid11ColEnter(Sender: TObject);
begin
  if (DBGrid11.SelectedIndex <> 1) and (cbb_Dept3.Visible) then
    cbb_Dept3.Visible := False;
end;

procedure TGA9720S.DBGrid11ColExit(Sender: TObject);
begin
  DBGrid11.Options := DBGrid11.Options+[dgAlwaysShowEditor];
  DBGrid11.Options := DBGrid11.Options-[dgAlwaysShowEditor];
end;

procedure TGA9720S.DBGrid11DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if ( gdSelected in State ) and (DBGrid11.SelectedIndex = 4) and (not CDSet8.IsEmpty) then
  begin
    cbb_Dept3.Text := CDSet8.FieldByName('Lu_THN_DEPT_CD').AsString;
    with cbb_Dept3 do begin
      Left    := Rect.Left   + DBGrid11.Left;
      Top     := Rect.Top    + DBGrid11.Top;
      Width   := Rect.Right  - Rect.Left+4;
      cbb_Dept3.Visible := True;
      cbb_Dept3.SetFocus;
    end;
  end;
end;

procedure TGA9720S.PageControl1Change(Sender: TObject);
begin
  if PageControl1.ActivePage = TabSheet3 then
  begin
    Btn107_I.Visible := False;
    Btn107_D.Visible := False;
  end
  else
  begin
    Btn107_I.Visible := True;
    Btn107_D.Visible := True;
  end;
end;

procedure TGA9720S.BitBtn1Click(Sender: TObject);
begin
   if CDSetnm.IsEmpty then
   begin
     ShowMessage('조회된 자료가 없습니다 !');
     Exit;
   end;

   if GA1000S = nil then
   begin
     GA1000S := TGA1000S.create(Application); //인사기본정보화면을 활성화

     if GA1000S.dbed_ID.Visible then
     begin
       GA1000S.CDSetnm.Active:= False;
       GA1000S.CDSetnm.Parameters.ParamByName('IN_ID').Value := CDSetnm.FieldByName('ID').AsString;
       GA1000S.CDSetnm.Active := True;
     end
     else
     begin
       GA1000S.ed_ID.Text := CDSetnm.FieldByName('ID').AsString;
     end;

     GA1000S.bbt_findClick(Sender);
     GA1000S.show;
   end
   else
   begin
     GA1000S.WindowState := wsNormal;

     if GA1000S.dbed_ID.Visible then
     begin
       GA1000S.CDSetnm.Active:= False;
       GA1000S.CDSetnm.Parameters.ParamByName('IN_ID').Value := CDSetnm.FieldByName('ID').AsString;
       GA1000S.CDSetnm.Active := True;
     end
     else
     begin
       GA1000S.ed_ID.Text := CDSetnm.FieldByName('ID').AsString;
     end;

     GA1000S.bbt_findClick(Sender);
     GA1000S.Show;
   end;
end;

procedure TGA9720S.bbt_del11Click(Sender: TObject);
begin
  with CDSet11_1 do
  begin
    if ( IsEmpty ) then
    begin
      ShowMessage('삭제할 내용이 없습니다 !');
      Exit;
    end;
    
    if MessageDlg('삭제하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
      Exit;

    Delete;
  end;
end;

procedure TGA9720S.CDSet11_1CalcFields(DataSet: TDataSet);
begin
//  DataSet.FieldByName('SERIALNO').AsInteger := ABS(DataSet.RecNo);
end;

procedure TGA9720S.CDSet11CalcFields(DataSet: TDataSet);
begin
//  DataSet.FieldByName('SERIALNO').AsInteger := ABS(DataSet.RecNo);
end;

procedure TGA9720S.BitBtn2Click(Sender: TObject);
begin
  chk1.Checked := False;
  chk2.Checked := False;
  chk3.Checked := False;
  chk4.Checked := False;

  dbed_ID.Clear;

  CDSetnm.Close;
  CDSetnm.SQL.Clear;
  CDSetnm.SQL.Text := ' SELECT * FROM GAINSAMT '
                     +' WHERE ID = ''1'' ';
  CDSetnm.Open;

  CDSet1.Active:= False;
  CDSet1.Parameters.ParamByName('IN_ID').Value := '1';
  CDSet1.Active:= True;

  CDSet8.Active:= False;
  CDSet8.Parameters.ParamByName('IN_ID').Value := '1';
  CDSet8.Active:= True;

  CDSet9.Active:= False;
  CDSet9.Parameters.ParamByName('IN_ID').Value := '1';
  CDSet9.Active:= True;

  if cbx_YN.Checked = False then
  begin
    CDSet11.Active:= False;
    CDSet11.Parameters.ParamByName('IN_ID').Value := '1';
    CDSet11.Active:= True;
  end
  else
  begin
    cbx_YN.Checked := False;
  end;

  dbed_ID.SetFocus;
end;

procedure TGA9720S.CDSet11_1AfterScroll(DataSet: TDataSet);
begin
  if CDSet11_1.FieldByName('CLS_CD').AsString = '51' then
  begin
    DBGrid7.Columns[1].ReadOnly := False;
    DBGrid7.Columns[2].ReadOnly := False;
    DBGrid7.Columns[3].ReadOnly := False;
  end
  else
  begin
    DBGrid7.Columns[1].ReadOnly := True;
    //DBGrid7.Columns[2].ReadOnly := True;
    DBGrid7.Columns[3].ReadOnly := True;
  end;

{
  if DataSet.FieldByName('CLS_CD').AsString = '51' then
  begin
    DBGrid7.Columns[1].ReadOnly := False;
    DBGrid7.Columns[2].ReadOnly := False;
    DBGrid7.Columns[3].ReadOnly := False;

    DBGrid7.Columns[1].Color := clWindow;
    DBGrid7.Columns[2].Color := clWindow;
    DBGrid7.Columns[3].Color := clWindow;
  end
  else
  begin
    DBGrid7.Columns[1].ReadOnly := True;
    DBGrid7.Columns[2].ReadOnly := True;
    DBGrid7.Columns[3].ReadOnly := True;

    DBGrid7.Columns[1].Color := clSilver;
    DBGrid7.Columns[2].Color := clSilver;
    DBGrid7.Columns[3].Color := clSilver;
  end;
  }
end;

procedure TGA9720S.RG_1Click(Sender: TObject);
begin
  dbed_7.Visible := True;
  DTP5.Visible := True;
  Label22.Visible := True;

  case RG_1.ItemIndex of
    0 : begin
          dbed_7.Visible := False;
          DTP5.Visible := False;
          Label22.Visible := False;

          dbed_6.DataField := 'RET_DTE';
        end;
    1 : begin
          dbed_6.DataField := 'SUSPN_FROM';
          dbed_7.DataField := 'SUSPN_TO';
        end;
    2 : begin
          dbed_6.DataField := 'SAN_FROM';
          dbed_7.DataField := 'SAN_TO';
        end;
    3 : begin
          dbed_6.DataField := 'BUNG_FROM';
          dbed_7.DataField := 'BUNG_TO';
        end;
  end;
end;

procedure TGA9720S.DTP2CloseUp(Sender: TObject);
begin
  CDSet1.Edit;
  CDSet1.FieldByName('PPTIME_FROM').AsString := DateToStr2(DTP2.Date);
end;

procedure TGA9720S.DTP2Enter(Sender: TObject);
begin
  if Length(CDSet1.FieldByName('PPTIME_FROM').AsString) = 8 then
    DTP2.Date := StrToDate2(CDSet1.FieldByName('PPTIME_FROM').AsString)
  else
    DTP2.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
end;

procedure TGA9720S.DTP3Enter(Sender: TObject);
begin
  if Length(CDSet1.FieldByName('PPTIME_TO').AsString) = 8 then
    DTP3.Date := StrToDate2(CDSet1.FieldByName('PPTIME_TO').AsString)
  else
    DTP3.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
end;

procedure TGA9720S.DTP3CloseUp(Sender: TObject);
begin
  CDSet1.Edit;
  CDSet1.FieldByName('PPTIME_TO').AsString := DateToStr2(DTP3.Date);
end;

procedure TGA9720S.DTP4Enter(Sender: TObject);
begin
  case RG_1.ItemIndex of
    0 : begin
           if Length(CDSet1.FieldByName('RET_DTE').AsString) = 8 then
             DTP4.Date := StrToDate2(CDSet1.FieldByName('RET_DTE').AsString)
           else
             DTP4.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
        end;
    1 : begin
           if Length(CDSet1.FieldByName('SUSPN_FROM').AsString) = 8 then
             DTP4.Date := StrToDate2(CDSet1.FieldByName('SUSPN_FROM').AsString)
           else
             DTP4.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
        end;
    2 : begin
           if Length(CDSet1.FieldByName('SAN_FROM').AsString) = 8 then
             DTP4.Date := StrToDate2(CDSet1.FieldByName('SAN_FROM').AsString)
           else
             DTP4.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
        end;
    3 : begin
           if Length(CDSet1.FieldByName('BUNG_FROM').AsString) = 8 then
             DTP4.Date := StrToDate2(CDSet1.FieldByName('BUNG_FROM').AsString)
           else
             DTP4.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
        end;
  end;
end;

procedure TGA9720S.DTP5Enter(Sender: TObject);
begin
  case RG_1.ItemIndex of
    0 : begin
        end;
    1 : begin
           if Length(CDSet1.FieldByName('SUSPN_TO').AsString) = 8 then
             DTP4.Date := StrToDate2(CDSet1.FieldByName('SUSPN_TO').AsString)
           else
             DTP4.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
        end;
    2 : begin
           if Length(CDSet1.FieldByName('SAN_TO').AsString) = 8 then
             DTP4.Date := StrToDate2(CDSet1.FieldByName('SAN_TO').AsString)
           else
             DTP4.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
        end;
    3 : begin
           if Length(CDSet1.FieldByName('BUNG_TO').AsString) = 8 then
             DTP4.Date := StrToDate2(CDSet1.FieldByName('BUNG_TO').AsString)
           else
             DTP4.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
        end;
  end;
end;

procedure TGA9720S.DTP4CloseUp(Sender: TObject);
begin
  CDSet1.Edit;

  if Chk1.Checked then
    CDSet1.FieldByName('RET_DTE').AsString := DateToStr2(DTP4.Date)
  else if Chk2.Checked then
    CDSet1.FieldByName('SUSPN_FROM').AsString := DateToStr2(DTP4.Date)
  else if Chk3.Checked then
    CDSet1.FieldByName('SAN_FROM').AsString := DateToStr2(DTP4.Date)
  else if Chk4.Checked then
    CDSet1.FieldByName('BUNG_FROM').AsString := DateToStr2(DTP4.Date);

  {
  case RG_1.ItemIndex of
    0 : begin
          CDSet1.FieldByName('RET_DTE').AsString := DateToStr2(DTP4.Date);
        end;
    1 : begin
          CDSet1.FieldByName('SUSPN_FROM').AsString := DateToStr2(DTP4.Date);
        end;
    2 : begin
           CDSet1.FieldByName('SAN_FROM').AsString := DateToStr2(DTP4.Date);
        end;
    3 : begin
           CDSet1.FieldByName('BUNG_FROM').AsString := DateToStr2(DTP4.Date);
        end;
  end;
  }
end;

procedure TGA9720S.DTP5CloseUp(Sender: TObject);
begin
  CDSet1.Edit;
  if Chk1.Checked then
    CDSet1.FieldByName('RET_DTE').AsString := DateToStr2(DTP5.Date)
  else if Chk2.Checked then
    CDSet1.FieldByName('SUSPN_TO').AsString := DateToStr2(DTP5.Date)
  else if Chk3.Checked then
    CDSet1.FieldByName('SAN_TO').AsString := DateToStr2(DTP5.Date)
  else if Chk4.Checked then
    CDSet1.FieldByName('BUNG_TO').AsString := DateToStr2(DTP5.Date);
{
  case RG_1.ItemIndex of
    0 : begin
          CDSet1.FieldByName('RET_DTE').AsString := DateToStr2(DTP5.Date);
        end;
    1 : begin
          CDSet1.FieldByName('SUSPN_TO').AsString := DateToStr2(DTP5.Date);
        end;
    2 : begin
           CDSet1.FieldByName('SAN_TO').AsString := DateToStr2(DTP5.Date);
        end;
    3 : begin
           CDSet1.FieldByName('BUNG_TO').AsString := DateToStr2(DTP5.Date);
        end;
  end;
  }
end;

procedure TGA9720S.DTP1CloseUp(Sender: TObject);
begin
  CDSet1.Edit;
  CDSet1.FieldByName('CUR_DTE').AsString := DateToStr2(DTP1.Date);
end;

procedure TGA9720S.DTP1Enter(Sender: TObject);
begin
  if Length(CDSet1.FieldByName('CUR_DTE').AsString) = 8 then
    DTP1.Date := StrToDate2(CDSet1.FieldByName('CUR_DTE').AsString)
  else
    DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
end;

procedure TGA9720S.dblkcb_PASTEnter(Sender: TObject);
begin
  if (dblkcb_PAST.KeyValue <> null) then
  begin
    cbb_Dept4.ItemIndex := st_DeptCd.IndexOf(dblkcb_PAST.KeyValue);
  end
  else
    cbb_Dept4.ItemIndex := -1;

  cbb_Dept4.Visible := True;
  dblkcb_PAST.Visible := False;
  cbb_Dept4.SetFocus;
end;

procedure TGA9720S.cbb_DEPT4Click(Sender: TObject);
begin
  if (cbb_Dept4.ItemIndex >= 0) then
  begin
    CDSet1.Edit;
    CDSet1.FieldByName('PAST_CD').AsString := st_DeptCD[cbb_Dept4.ItemIndex];

    dblkcb_PAST.KeyValue := st_DeptCD[cbb_Dept4.ItemIndex];
  end;
end;

procedure TGA9720S.cbb_DEPT4Exit(Sender: TObject);
begin
  if cbb_Dept4.ItemIndex >= 0 then
  begin
    CDSet1.Edit;
    CDSet1.FieldByName('PAST_CD').AsString := st_DeptCD[cbb_Dept4.ItemIndex];
    dblkcb_PAST.KeyValue := st_DeptCD[cbb_Dept4.ItemIndex];
  end
  else
  begin
    CDSet1.Edit;
    CDSet1.FieldByName('PAST_CD').AsString := '';
    dblkcb_PAST.KeyValue := '';
  end;

  cbb_Dept4.Visible := False;
  dblkcb_PAST.Visible := True;
end;

procedure TGA9720S.cbb_DEPT4KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept4.Text)) = 0 then
      Exit;

    if cbb_Dept4.DroppedDown then
    begin
      if cbb_Dept4.ItemIndex >= 0 then
      begin
        CDSet1.Edit;
        CDSet1.FieldByName('PAST_CD').AsString := st_DeptCD[cbb_Dept4.ItemIndex];

        dblkcb_PAST.KeyValue := st_DeptCD[cbb_Dept4.ItemIndex];
      end;
      cbb_Dept4.DroppedDown := False;
    end
    else
    begin
      cbb_Dept4.DroppedDown := True;
      Key := #0;
    end;
  end;
end;

procedure TGA9720S.chk1Click(Sender: TObject);
begin
  if chk1.Checked then
  begin
    dbed_6.Visible := True;
    DTP4.Visible := True;
    dbed_6.DataField := 'RET_DTE';

    dbed_7.Visible := False;
    DTP5.Visible := False;
    Label22.Visible := False;

    chk2.Checked := False;
    chk3.Checked := False;
    chk4.Checked := False;
  end;
  {
  else if chk2.Checked then
  begin
    dbed_6.Visible := True;
    dbed_7.Visible := True;
    DTP4.Visible := True;
    DTP5.Visible := True;
    Label22.Visible := True;
    dbed_6.DataField := 'SUSPN_FROM';
    dbed_7.DataField := 'SUSPN_TO';

    chk1.Checked := False;
    chk3.Checked := False;
    chk4.Checked := False;
  end
  else if chk3.Checked then
  begin
    dbed_6.Visible := True;
    dbed_7.Visible := True;
    DTP4.Visible := True;
    DTP5.Visible := True;
    Label22.Visible := True;
    dbed_6.DataField := 'SAN_FROM';
    dbed_7.DataField := 'SAN_TO';

    chk1.Checked := False;
    chk2.Checked := False;
    chk4.Checked := False;
  end
  else if chk4.Checked then
  begin
    dbed_6.Visible := True;
    dbed_7.Visible := True;
    DTP4.Visible := True;
    DTP5.Visible := True;
    Label22.Visible := True;
    dbed_6.DataField := 'BUNG_FROM';
    dbed_7.DataField := 'BUNG_TO';

    chk1.Checked := False;
    chk2.Checked := False;
    chk3.Checked := False;
  end;
  }
end;

procedure TGA9720S.chk2Click(Sender: TObject);
begin

{  if chk1.Checked then
  begin
    dbed_6.Visible := True;
    DTP4.Visible := True;
    dbed_6.DataField := 'RET_DTE';

    chk2.Checked := False;
    chk3.Checked := False;
    chk4.Checked := False;
  end;

  else} if chk2.Checked then
  begin
    dbed_6.Visible := True;
    dbed_7.Visible := True;
    DTP4.Visible := True;
    DTP5.Visible := True;
    Label22.Visible := True;
    dbed_6.DataField := 'SUSPN_FROM';
    dbed_7.DataField := 'SUSPN_TO';

    chk1.Checked := False;
    chk3.Checked := False;
    chk4.Checked := False;
  end;
  {
  else if chk3.Checked then
  begin
    dbed_6.Visible := True;
    dbed_7.Visible := True;
    DTP4.Visible := True;
    DTP5.Visible := True;
    Label22.Visible := True;
    dbed_6.DataField := 'SAN_FROM';
    dbed_7.DataField := 'SAN_TO';

    chk1.Checked := False;
    chk2.Checked := False;
    chk4.Checked := False;
  end
  else if chk4.Checked then
  begin
    dbed_6.Visible := True;
    dbed_7.Visible := True;
    DTP4.Visible := True;
    DTP5.Visible := True;
    Label22.Visible := True;
    dbed_6.DataField := 'BUNG_FROM';
    dbed_7.DataField := 'BUNG_TO';

    chk1.Checked := False;
    chk2.Checked := False;
    chk3.Checked := False;
  end;
  }
end;

procedure TGA9720S.chk3Click(Sender: TObject);
begin
  {
  if chk1.Checked then
  begin
    dbed_6.Visible := True;
    DTP4.Visible := True;
    dbed_6.DataField := 'RET_DTE';

    chk2.Checked := False;
    chk3.Checked := False;
    chk4.Checked := False;
  end;
  {
  else if chk2.Checked then
  begin
    dbed_6.Visible := True;
    dbed_7.Visible := True;
    DTP4.Visible := True;
    DTP5.Visible := True;
    Label22.Visible := True;
    dbed_6.DataField := 'SUSPN_FROM';
    dbed_7.DataField := 'SUSPN_TO';

    chk1.Checked := False;
    chk3.Checked := False;
    chk4.Checked := False;
  end
  else} if chk3.Checked then
  begin
    dbed_6.Visible := True;
    dbed_7.Visible := True;
    DTP4.Visible := True;
    DTP5.Visible := True;
    Label22.Visible := True;
    dbed_6.DataField := 'SAN_FROM';
    dbed_7.DataField := 'SAN_TO';

    chk1.Checked := False;
    chk2.Checked := False;
    chk4.Checked := False;
  end;
  {
  else if chk4.Checked then
  begin
    dbed_6.Visible := True;
    dbed_7.Visible := True;
    DTP4.Visible := True;
    DTP5.Visible := True;
    Label22.Visible := True;
    dbed_6.DataField := 'BUNG_FROM';
    dbed_7.DataField := 'BUNG_TO';

    chk1.Checked := False;
    chk2.Checked := False;
    chk3.Checked := False;
  end;
  }
end;

procedure TGA9720S.chk4Click(Sender: TObject);
begin
  {
  if chk1.Checked then
  begin
    dbed_6.Visible := True;
    DTP4.Visible := True;
    dbed_6.DataField := 'RET_DTE';

    chk2.Checked := False;
    chk3.Checked := False;
    chk4.Checked := False;
  end;
  {
  else if chk2.Checked then
  begin
    dbed_6.Visible := True;
    dbed_7.Visible := True;
    DTP4.Visible := True;
    DTP5.Visible := True;
    Label22.Visible := True;
    dbed_6.DataField := 'SUSPN_FROM';
    dbed_7.DataField := 'SUSPN_TO';

    chk1.Checked := False;
    chk3.Checked := False;
    chk4.Checked := False;
  end
  else if chk3.Checked then
  begin
    dbed_6.Visible := True;
    dbed_7.Visible := True;
    DTP4.Visible := True;
    DTP5.Visible := True;
    Label22.Visible := True;
    dbed_6.DataField := 'SAN_FROM';
    dbed_7.DataField := 'SAN_TO';

    chk1.Checked := False;
    chk2.Checked := False;
    chk4.Checked := False;
  end
  else} if chk4.Checked then
  begin
    dbed_6.Visible := True;
    dbed_7.Visible := True;
    DTP4.Visible := True;
    DTP5.Visible := True;
    Label22.Visible := True;
    dbed_6.DataField := 'BUNG_FROM';
    dbed_7.DataField := 'BUNG_TO';

    chk1.Checked := False;
    chk2.Checked := False;
    chk3.Checked := False;
  end;
end;

procedure TGA9720S.dbed_NMKeyPress(Sender: TObject; var Key: Char);
var
  sString : String;
begin
   if (Key = #13) and (Length(Trim(dbed_NM.Text)) > 0) then
   begin
      GA1001S := TGA1001S.Create(Self);
      GA1001S.CDSetnm.Close;
      GA1001S.CDSetnm.SQL.Clear;

      sString := ' SELECT '
                +'    ID,	        '    //*Y*/	/*개인번호*/
                +'    NM,		      '    //*성명*/
                +'    SSN,		    '    //*주민등록번호*/
                +'    JOBTYPE_CD,	'    //*현재직종코드*/
                +'    POSRK_CD,	  '    //*현재직급코드*/
                +'    DEPT_CD,    '
                +'    RET_DTE     '
                +'FROM GAINSAMT   '
                +'WHERE NM LIKE ''' + Trim(dbed_NM.Text)+'%''';

      GA1001S.CDSetnm.SQL.Text := sString;
      GA1001S.CDSetnm.Open;

      if GA1001S.CDSetnm.IsEmpty then
      begin
         ShowMessage('동일명이 없습니다 !');
         GA1001S.Free;
         Exit;
      end;

      //동명이인이 없을경우 조회한다
      if ( GA1001S.CDSetnm.RecordCount = 1 ) then
      begin
         dbed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
         bbt_findClick(Sender);
         GA1001S.Free;
         Exit;
      end;
      //동명이인이 있을 경우 화면을 띄운다
      if GA1001S.ShowModal = mrOk then
      begin
         dbed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
         GA1001S.Free;
         bbt_findClick(Sender);
      end;
   end;
end;


procedure TGA9720S.CDSet8BeforePost(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet8.FieldByName('EDIT_ID').Value := s_UserId;
    CDSet8.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString;
    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSet8.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet8,'GAAWARNT')
    else if CDSet8.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet8,'GAAWARNT');

    if iResult <> 'OK' then CDSet8.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9720S.CDSet8BeforeDelete(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    iResult := FAllTableFieldDeleteQuery_I(CDSet8,'GAAWARNT');

    if iResult <> 'OK' then CDSet8.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9720S.CDSet9BeforePost(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet9.FieldByName('EDIT_ID').Value := s_UserId;
    CDSet9.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString;
    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSet9.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet9,'GAPUNSNT')
    else if CDSet9.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet9,'GAPUNSNT');

    if iResult <> 'OK' then CDSet9.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9720S.CDSet9BeforeDelete(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    iResult := FAllTableFieldDeleteQuery_I(CDSet9,'GAPUNSNT');

    if iResult <> 'OK' then CDSet9.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9720S.CDSet11_1BeforePost(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet11_1.FieldByName('EDIT_ID').Value := s_UserId;
    CDSet11_1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString;
    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSet11_1.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet11_1,'GAAPOINT')
    else if CDSet11_1.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet11_1,'GAAPOINT');

    if iResult <> 'OK' then CDSet11_1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9720S.CDSet11_1BeforeDelete(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    iResult := FAllTableFieldDeleteQuery_I(CDSet11_1,'GAAPOINT');

    if iResult <> 'OK' then CDSet11_1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9720S.dbed_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = 13 then
  begin
    bbt_findClick(Sender);
  end;
end;

procedure TGA9720S.dbed_IDChange(Sender: TObject);
begin
  if cbx_YN.Checked then
  begin
    cbx_YN.Checked := False;
  end;
end;

procedure TGA9720S.CDSet11_1NewRecord(DataSet: TDataSet);
begin
  Try
    Screen.Cursor := crHourGlass;

    with tmp_GETSEQ do begin
      SQL.Clear;
      SQL.Text := 'SELECT ISNULL(MAX(SEQ), 0) + 1 SEQ FROM GAAPOINT WHERE ID = ''' + CDSetnm.FieldByName('ID').Value + ''' ';
      Open;
    end;

    with CDSet11_1 do
    begin
      FieldByName('ID').AsString           := CDSetnm.FieldByName('ID').Value;
      FieldByName('SEQ').AsString          := tmp_GETSEQ.FieldByName('SEQ').Value;

      if CDSetnm.FieldByName('JOBTYPE_CD').AsString <> '' then
        FieldByName('JOBTYPE_CD').AsString := Trim(CDSetnm.FieldByName('JOBTYPE_CD').Value);

      if CDSetnm.FieldByName('POSRK_CD').AsString <> '' then
        FieldByName('POSRK_CD').AsString   := Trim(CDSetnm.FieldByName('POSRK_CD').Value);

      if CDSetnm.FieldByName('DUTY_CD1').AsString <> '' then
        FieldByName('DUTY_CD').AsString    := Trim(CDSetnm.FieldByName('DUTY_CD1').Value);

      if CDSetnm.FieldByName('PYSTEP').AsString <> '' then
        FieldByName('PYSTEP').AsString     := Trim(CDSetnm.FieldByName('PYSTEP').Value);

      FieldByName('CLS_CD').AsString     := '51';

      if CDSetnm.FieldByName('DEPT_CD').AsString <> '' then
        FieldByName('BLN_CD').AsString     := Trim(CDSetnm.FieldByName('DEPT_CD').Value);

      if CDSetnm.FieldByName('JOB_CD').AsString <> '' then
        FieldByName('JOB_CD').AsString     := Trim(CDSetnm.FieldByName('JOB_CD').Value);

      DBGrid7.SelectedIndex := 0;
      DBGrid7.SetFocus;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;


end.
