unit GB6450T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, Grids, DBGridEH, StdCtrls, Buttons, ExtCtrls, Db, DBClient,
  Spin, ADODB, Excels;

type
  TGB6450S = class(TForm)
    Panel2: TPanel;
    spbt_SaveFile: TSpeedButton;
    bbt_Query: TBitBtn;
    bbt_Exit: TBitBtn;
    DBGridEH1: TDBGridEH;
    DS1: TDataSource;
    Svdlg_File: TSaveDialog;
    Label1: TLabel;
    sped_Year: TSpinEdit;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1PSE_RET_DT: TStringField;
    CDSet1ID: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1Lu_Jobtype_Nm: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1Lu_Job1Nm: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1Lu_PosrkNm: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1Lu_DeptNm: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1PA_CLS: TStringField;
    CDSet1PA_DT: TStringField;
    CDSet1T_SALARY: TFloatField;
    CDSet1T_PY_MON: TIntegerField;
    CDSet1T_B: TFloatField;
    CDSet1T_B_MON: TIntegerField;
    CDSet1AVR_SALARY: TFloatField;
    CDSet1HRET_ALW: TFloatField;
    CDSet1RET_ALW: TFloatField;
    CDSet1RET_PY: TFloatField;
    CDSet1RETMN_APP: TFloatField;
    CDSet1RET_ALW_APP: TIntegerField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    Memo1: TMemo;
    CDSet1RET_M_NY: TStringField;
    AdvExcel1: TAdvExcel;
    CDSet1A_MON1: TIntegerField;
    CDSet1A_MON2: TIntegerField;
    CDSet1W_MON1: TIntegerField;
    CDSet1W_MON2: TIntegerField;
    CDSet1T_MON1: TIntegerField;
    CDSet1T_MON2: TIntegerField;
    CDSet1RET_M_NY2: TStringField;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure spbt_SaveFileClick(Sender: TObject);
    procedure DBGridEH1TitleClick(Column: TColumnEH);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    procedure CDDataSet_CDSet1_Open_Procedure(m_Year : String);
  public
    { Public declarations }
  end;

var
  GB6450S: TGB6450S;

implementation

uses mUtils, GBDMT, GASPLHT;

{$R *.DFM}

procedure TGB6450S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  sped_Year.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value);
  GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB6450S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB6450S := nil;
  Action := caFree;
end;

procedure TGB6450S.bbt_ExitClick(Sender: TObject);
begin
  GB6450S.Close;
end;

procedure TGB6450S.bbt_QueryClick(Sender: TObject);
begin
     CDDataSet_CDSet1_Open_Procedure(sped_Year.Text);
     if CDSet1.RecordCount < 1 then {GBSALBCT에 직원 자료가 없다면}
     begin
          MessageDlg('퇴직금 산정 자료가 없습니다.', mtWarning, [mbOK],0 );
          DBGridEH1.Enabled  := False;
          spbt_SaveFile.Enabled := False;
          Exit;
     end;

     DBGridEH1.Enabled  := True;
     spbt_SaveFile.Enabled := True;
end;

procedure TGB6450S.spbt_SaveFileClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
  sDate,gJobtype : String;
  s_YMD, sOrder : String ;
  s_RepDt : String;
begin
     Try
            AdvExcel1.Connect;
            if not AdvExcel1.Connected  then
            begin
              MessageDlg('Excel을 찾을수 없습니다.',mtError,[mbOk],0);
              Exit;
            end;


            AdvExcel1.StartTable;
            Screen.Cursor := crHourGlass;
            Application.ProcessMessages;

                with CDSet1 do
                begin
                        First;
                        DisableControls;
                        iRow := 1;
                        Cnt := 1;

                        for iCol := 0 to FieldCount-1 do
                        begin  //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
                            if (Fields[iCol].tag = 0) then
                            begin
                                // Title
                                AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayName);
                                Inc(Cnt);
                            end;
                        end;
                        iRow := 2;

                        First ;
                        while not EOF do
                        begin
                            Cnt := 1;
                            for iCol := 0 to FieldCount-1 do
                            begin
                                if (Fields[iCol].tag <> 0)  then
                                begin
                                  Continue;
                                end;

                                if (Pos('DTE',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                                    AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
                                else if (Pos('SSN',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                                    AdvExcel1.PutStrAt(iRow, Cnt,Copy(Fields[iCol].AsString,1,6)+'-'+Copy(Fields[iCol].AsString,7,7))
                                else
                                    AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].AsString);

                                Inc(Cnt);

                            end;
                            Next;
                            iRow := iRow + 1;  //다음 row로 이동
                        end;
                    end;  //with
     Finally
        AdvExcel1.EndTable;
        AdvExcel1.Disconnect;
        Screen.Cursor := crDefault;
     end;
end;

procedure TGB6450S.DBGridEH1TitleClick(Column: TColumnEH);
begin
  {calculated된 column은 정렬이 안된다.}
  if not ( Column.Field.Calculated or Column.Field.Lookup ) then
  begin
    //prProgressAct( GB6450S, pn_Progress, ani_Sort, lb_Sort );
    //CDSet1.IndexFieldNames := Column.Field.FieldName;
    DBGridEH1.ShowHint := False;
    //prProgressStop( pn_Progress, ani_Sort, lb_Sort );
  end
  else
  begin
    DBGridEH1.ShowHint := True;
    DBGridEH1.Hint := '정렬이 안됩니다.';
  end;
end;

(*#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBREMNCT                                    |
#|      Description     : 가상퇴직테이블을 조회한다.                          |
#|      Relational Table: GBREMNCT                                            |
#+----------------------------------------------------------------------------+*)
procedure TGB6450S.CDDataSet_CDSet1_Open_Procedure(m_Year : String);
begin
//EP1.SelectRPC.Params.ParamByName('PSE_RET_DT_i').Value := sped_Year.Text;
     with CDSet1 do
     begin
          Try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
               Sql.Clear;
               Sql.Add('   SELECT     /*가상퇴직일자*/	    PSE_RET_DT,       ');
               Sql.Add('   	  		   	/*개인번호*/		      A.ID,               ');
               Sql.Add('    			  	/*직종코드*/		      A.JOBTYPE_CD,       ');
               Sql.Add('   						/*성명*/		          A.NM,                    ');
               Sql.Add('   						/*주민등록번호*/	    A.SSN,              ');
               Sql.Add('   						/*직종구분*/		      A.JOBTYPE1_CD,      ');
               Sql.Add('   						/*직급코드*/		      A.POSRK_CD,         ');
               Sql.Add('   						/*책임회계단위코드*/	A.COST_UNT_CD, ');
               Sql.Add('   						/*최신호봉*/		      A.NEW_PYSTEP,       ');
               Sql.Add('   						/*입사일자*/		      A.IN_HOSPI_DT,      ');
               Sql.Add('   						/*파견구분*/		      PA_CLS,           ');
               Sql.Add('   						/*파견일자*/		      PA_DT,            ');
               Sql.Add('   						/*평균급여액*/		    T_SALARY,         ');
               Sql.Add('   						/*총급여월수*/		    T_PY_MON,         ');
               Sql.Add('   						/*평균상여액*/		    T_B,              ');
               Sql.Add('   						/*총상여월수*/		    T_B_MON,          ');
               Sql.Add('   						/*평균임금*/		      AVR_SALARY,       ');
               Sql.Add('   						/*누진년수*/		      A_YR,             ');
               Sql.Add('   						/*누진월수*/		      A_MON,            ');
               Sql.Add('   						/*누진년수*/		      W_YR,             ');
               Sql.Add('   						/*누진월수*/		      W_MON,            ');
               Sql.Add('   						/*누진월수*/		      D_MON,            ');
               Sql.Add('   						/*명예퇴직수당*/	    HRET_ALW,         ');
               Sql.Add('   						/*퇴직수당*/		      RET_ALW,          ');
               Sql.Add('   						/*퇴직급여*/		      RET_PY,           ');
               Sql.Add('   						/*퇴직금적용율*/	    RETMN_APP,        ');
               Sql.Add('   						/*퇴직수당지급율*/	  RET_ALW_APP,      ');
               Sql.Add('   						                      RET_M_NY,         ');
               Sql.Add('   						                      RET_M_NY2,         ');
               Sql.Add('   						/*수정일자*/		A.EDIT_DT,          ');
               Sql.Add('   									        	A.EDIT_ID           ');
               Sql.Add('     FROM 		GBREMNCT A, GBSALBCT B                              ');
               Sql.Add('    WHERE 		PSE_RET_DT  LIKE ' + '''' + Trim(m_Year) + '''' + '||''%''  ');
               Sql.Add('      AND A.ID = B.ID  ');
               //Sql.Add('      AND JOBTYPE1_CD = ISNULL($JOBTYPE1_CD_i[CHAR], JOBTYPE1_CD) ');
               //Sql.Add('      AND ID          = ISNULL($ID_i[CHAR], ID)                   ');
               memo1.Text := '';
               memo1.Text := Sql.Text;
               Open;
          Finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;
end;
procedure TGB6450S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

end.
