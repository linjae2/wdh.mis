unit GB1120T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, ComCtrls, Buttons, ExtCtrls, Grids, DBGridEH, Spin,
  Db, DBGrids, DBClient, ADODB;

type
  TGB1120S = class(TForm)
    Panel: TPanel;
    bbt_Query: TBitBtn;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    Label1: TLabel;
    rg_Jobtype1: TRadioGroup;
    rg_Print_652: TRadioGroup;
    bbt_652: TBitBtn;
    dtp_End_Dt: TDateTimePicker;
    TabSheet2: TTabSheet;
    rg_Jobtype2: TRadioGroup;
    rg_Print_653: TRadioGroup;
    bbt_653: TBitBtn;
    Label3: TLabel;
    ed_Id: TEdit;
    DS1: TDataSource;
    DBGridEH1: TDBGridEH;
    bbt_Preview_653: TBitBtn;
    bbt_Preview_652: TBitBtn;
    Label5: TLabel;
    ed_Nm: TEdit;
    bbt_Exit: TBitBtn;
    bbt_Save: TBitBtn;
    bbt_Delete: TBitBtn;
    bbt_Insert: TBitBtn;
    gbx_652: TGroupBox;
    cbx_Bank: TCheckBox;
    cbx_Nm: TCheckBox;
    cbx_Id: TCheckBox;
    pn_Seq1: TPanel;
    pn_Seq2: TPanel;
    pn_Seq3: TPanel;
    Label6: TLabel;
    bbt_Cancel: TBitBtn;
    Label7: TLabel;
    Label8: TLabel;
    GroupBox1: TGroupBox;
    Label9: TLabel;
    cbx_Nm2: TCheckBox;
    cbx_Id2: TCheckBox;
    pn_Seq4: TPanel;
    pn_Seq5: TPanel;
    pn_Seq6: TPanel;
    bbt_Cancel2: TBitBtn;
    cbx_Jobtype1_Cd: TCheckBox;
    Label2: TLabel;
    Label10: TLabel;
    gbx_End_Setting: TGroupBox;
    Label4: TLabel;
    sped_Year: TSpinEdit;
    sped_Mon: TSpinEdit;
    Label11: TLabel;
    Label12: TLabel;
    bbt_Act: TBitBtn;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet_End: TADOQuery;
    CDSet_EndACOUNT: TIntegerField;
    CDSet1SEQ_NO: TStringField;
    CDSet1ID: TStringField;
    CDSet1SVG_CLS: TStringField;
    CDSet1BNK_CD: TStringField;
    CDSet1ACCNO: TStringField;
    CDSet1PY_YR: TStringField;
    CDSet1PY_SDT: TStringField;
    CDSet1EDT: TStringField;
    CDSet1CANCEL_DT: TStringField;
    CDSet1YR_PY_MONY: TBCDField;
    CDSet1MN_PY_MONY: TBCDField;
    CDSet1BOS_SUPP: TBCDField;
    CDSet1END_CLS: TStringField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    Memo1: TMemo;
    CDSet1SVG_NAME: TStringField;
    CDSet1BANK_NAME: TStringField;
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_652Click(Sender: TObject);
    procedure bbt_653Click(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure bbt_SaveClick(Sender: TObject);
    procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_IdExit(Sender: TObject);
    procedure bbt_InsertClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure DBGridEH1TitleClick(Column: TColumnEH);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure ed_NmKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbx_BankClick(Sender: TObject);
    procedure bbt_CancelClick(Sender: TObject);
    procedure cbx_Bank2Click(Sender: TObject);
    procedure bbt_Cancel2Click(Sender: TObject);
    procedure CDSet1IDChange(Sender: TField);
    procedure DBGridEH1ColExit(Sender: TObject);
    procedure bbt_ActClick(Sender: TObject);
    procedure DS1StateChange(Sender: TObject);
    procedure DBGridEH1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
//    sEnd_Yn : String; {종료자 포함여부를 묻기위한 변수}
    SeqCaption, SeqName : String;  {출력순서를 받기위한 변수}
    Table_State,iResult : String;

  public
    { Public declarations }
  end;

var
  GB1120S: TGB1120S;

implementation

uses GBDMT, mUtils, GB6521B, GB6531B, GASPLHT, PCLASS1, PCLASS2;

{$R *.DFM}

procedure TGB1120S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Bank1.Active := True;
  GBDMS.CDSet_Svg_Cls.Active := True;
  GBDMS.CDSet_Sysdate.Active := True;
  dtp_End_Dt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
  sped_Year.Text := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString;
  sped_Mon.Text  := GBDMS.CDSet_Sysdate.FieldByName('SYS_M').AsString;
end;

procedure TGB1120S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin

  with CDSet1 do
    if ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : begin
                    Post;
                end;
        mrCancel : Cancel;
    end;
  GBDMS.CDSet_Bank1.Active := False;
  GBDMS.CDSet_Svg_Cls.Active := False;
end;

procedure TGB1120S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB1120S := nil;
  Action := caFree;
end;

procedure TGB1120S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
    GB1120S.Close;
end;

procedure TGB1120S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = vk_F4 then
  begin
    ed_Id.Text := '';
    ed_Nm.Text := '';

    ed_Id.SetFocus;
  end;
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;end;

procedure TGB1120S.ed_IdExit(Sender: TObject);
begin
  if ( Length(ed_Id.Text) > 0 ) and ( Length(ed_Id.Text) < 5 ) then
  begin
    MessageDlg('개인번호 5자리를 정확히 입력하십시요',mtWarning,[mbOK],0);
    ed_Id.SetFocus;
  end;
end;

procedure TGB1120S.ed_IdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if  key = vk_Return then
    if Length(ed_Id.Text) = 5  then
     bbt_QueryClick(Sender);
end;

procedure TGB1120S.ed_NmKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = vk_Return then
    bbt_QueryClick(Sender);
end;

procedure TGB1120S.bbt_QueryClick(Sender: TObject);
begin
  Try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;
//#+---------------------------------------------------------------------------+
//#|      RPC Name        :
//#|      Description     : 재형저축 및 급여기본정보 테이블을 JOIN하여
//#|                        조회한다.-GB1120T에서 필요함.
//#|      Relational Table: GBSALBCT, GBJAEHYT
//#+---------------------------------------------------------------------------+       
       with  CDSet1 do
       begin
          memo1.text := '';
          Sql.Clear;
          Sql.Add('  SELECT   A.*  ,   ');
          {Sql.Add('  SELECT   /* 일련번호        */    A.SEQ_NO              SEQ_NO,     ');
          Sql.Add('           /* 개인번호        */    A.ID                  ID,         ');
          Sql.Add('           /* 저축구분        */    A.SVG_CLS             SVG_CLS,    ');
          Sql.Add('           /* 은행보험회사코드*/    A.BNK_CD              BNK_CD,     ');
          Sql.Add('           /* 구좌번호        */    A.ACCNO               ACCNO,      ');
          Sql.Add('           /* 불입년수        */    A.PY_YR               PY_YR,      ');
          Sql.Add('           /* 불입개시일자    */    A.PY_SDT              PY_SDT,     ');
          Sql.Add('           /* 만기일자        */    A.EDT                 EDT,        ');
          Sql.Add('           /* 해약일자        */    A.CANCEL_DT           CANCEL_DT,  ');
          Sql.Add('           /* 년간불입액      */    A.YR_PY_MONY          YR_PY_MONY, ');
          Sql.Add('           /* 월불입금        */    A.MN_PY_MONY          MN_PY_MONY, ');
          Sql.Add('           /* 장려금지급액    */    A.BOS_SUPP            BOS_SUPP,   ');
          Sql.Add('           /* 종료구분        */    A.END_CLS             END_CLS,    ');
          Sql.Add('           /* 수정일          */    A.EDIT_DT             EDIT_DT,    ');
          Sql.Add('           /* 수정자          */    A.EDIT_ID             EDIT_ID,    '); }
          Sql.Add('           /* 성명            */    B.NM                  NM,         ');
          Sql.Add('           /* 주민번호        */    B.SSN                 SSN         ');
          Sql.Add('     FROM GBJAEHYT A, GBSALBCT B                                      ');
          Sql.Add('   WHERE 1 = 1                                                        ');
          if Trim(ed_Nm.Text) <> '' then
               Sql.Add('     AND B.NM LIKE ISNULL( ' + '''' + Trim(ed_Nm.Text) + ''', B.NM)||''%''  ');
          Sql.Add('     AND A.ID = B.ID                                                  ');
          if Trim(ed_Id.Text) <> '' then
               Sql.Add('     AND A.ID = ISNULL( ' + '''' + Trim(ed_Id.Text) + ''',A.ID)  ');
          memo1.text := Sql.Text;
          open;
       end;
  Finally
      GASPLHS.Hide;
      GASPLHS.Free;
  end;
  if CDSet1.RecordCount < 1 then
  begin
    ShowMessage('해당 자료가 없습니다');
  end
  else
  begin
    bbt_Delete.Enabled := True;
    bbt_Save.Enabled := True;
  end;
end;

procedure TGB1120S.bbt_InsertClick(Sender: TObject);
begin
  if CDSet1.Active = False then
  begin
    ShowMessage('먼저 조회를 하시기 바랍니다.');
    Exit;
  end;
  bbt_Delete.Enabled := True;
  bbt_Save.Enabled := True;

  CDSet1.Append;
  DBGridEH1.FrozenCols := 0;
  DBGridEH1.EditorMode := True;
  DBGridEH1.SelectedIndex := 0;
  DBGridEH1.SetFocus;
end;

procedure TGB1120S.bbt_DeleteClick(Sender: TObject);
begin
  if MessageDlg('정말 삭제하시겠습니까?',mtWarning,[mbYES,mbNO],0) = mrYes then
  begin
     iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GBJAEHYT');
     if iResult = 'OK' then CDSet1.Delete;

    if CDSet1.RecordCount < 1 then
    begin
      bbt_Delete.Enabled := False;
      bbt_Save.Enabled := False;
    end
  end;
end;

procedure TGB1120S.bbt_SaveClick(Sender: TObject);
begin
  case MessageDlg('현재 내용을 저장하시겠습니까?',mtConfirmation,
                 [mbYes,mbNo],0) of
      mrYes : begin
                  CDSet1.Post;
              end;
    mrNo : CDSet1.Cancel;
  end;
end;

procedure TGB1120S.DBGridEH1TitleClick(Column: TColumnEH);
begin
(*
  if not Column.Field.Calculated then
  begin
    DBGridEH1.ShowHint := False;
    if not Column.Field.Lookup then
      CDSet1.IndexName := Column.Field.FieldName
    else {LookUp filed일 경우 key-field를 가지고 정렬한다.}
      CDSet1.IndexName := Column.Field.KeyFields;
  end
  else
  begin
    DBGridEH1.ShowHint := True;
    DBGridEH1.Hint := '정렬이 안됩니다.';
  end;
*)  
end;

procedure TGB1120S.CDSet1BeforePost(DataSet: TDataSet);
begin
     if CDSet1.State in [dsEdit,dsInsert] then
     begin
          CDSet1.FieldByName('EDIT_ID').AsString := Trim(s_UserId);
          GBDMS.CDSet_Sysdate.Active := True;
          CDSet1.FieldByName('EDIT_DT').Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
          GBDMS.CDSet_Sysdate.Active := False;
          if CDSet1.State in [dsInsert] then
               iResult := FAllTableFieldInsertQuery_I(CDSet1,'GBJAEHYT')
          else if CDSet1.State in [dsEdit] then
               iResult := FAllTableFieldUpDateQuery_I(CDSet1,'GBJAEHYT');
          if iResult <> 'OK' then  CDSet1.Cancel;
     end;
end;

{재형저축 및 장기저축 만기자 명세서 출력부분}
procedure TGB1120S.bbt_652Click(Sender: TObject);
var s_svg_kind, s_end_kind, s_job_kind : String;
    i_svg_kind : Integer;
begin

     s_end_kind := 'Y'; {만기자는  끝났으므로 종료구분이 'Y'임}
     i_svg_kind := rg_Print_652.ItemIndex;

     {출력대상직종을 체크하는 부분- mUtils.pas}
     s_job_kind := JobType1Check(rg_Jobtype1.ItemIndex);

     {저축구분을 체크하는 부분}
     if i_svg_kind = 0 then
          s_svg_kind := '1' {재형저축의 저축구분이 '1'임}
     else if i_svg_kind = 1 then
          s_svg_kind := '2' {장기저축의 저축구분이 '2'임}
     else
          s_svg_kind := '0';  

     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          GB6521R := TGB6521R.Create(Application);
          GB6521R.QuickRep1.PreviewInitialState := wsMaximized;
//#+---------------------------------------------------------------------------+
//#|      RPC Name        : 
//#|      Description     : 재형저축 및 급여기본정보 테이블을 JOIN하여 조회한다.
//#|                        GB6521B에서 필요함.(재형/장기저축 만기현황)
//#|      Relational Table: GBSALBCT, GBJAEHYT, GBCCODET
//#+---------------------------------------------------------------------------+
          with GB6521R do
          begin
               with CDSet1 do
               begin
                    memo1.text := '';
                    Sql.Clear;
                    Sql.Add('  SELECT  /* 개인번호        */    A.ID                   ID,          ');
                    Sql.Add('          /* 저축구분        */    A.SVG_CLS              SVG_CLS,     ');
                    Sql.Add('          /* 은행보험회사코드*/    A.BNK_CD               BNK_CD,      ');
                    Sql.Add('          /* 구좌번호        */    A.ACCNO                ACCNO,       ');
                    Sql.Add('          /* 불입년수        */    A.PY_YR                PY_YR,       ');
                    Sql.Add('          /* 불입개시일자    */    A.PY_SDT               PY_SDT,      ');
                    Sql.Add('          /* 만기일자        */    A.EDT                  EDT,         ');
                    Sql.Add('          /* 해약일자        */    A.CANCEL_DT            CANCEL_DT,   ');
                    Sql.Add('          /* 년간불입액      */    A.YR_PY_MONY           YR_PY_MONY,  ');
                    Sql.Add('          /* 월불입금        */    A.MN_PY_MONY           MN_PY_MONY,  ');
                    Sql.Add('          /* 장려금지급액    */    A.BOS_SUPP             BOS_SUPP,    ');
                    Sql.Add('          /* 종료구분        */    A.END_CLS              END_CLS,     ');
                    Sql.Add('          /* 수정일          */    A.EDIT_DT              EDIT_DT,     ');
                    Sql.Add('          /* 수정자          */    A.EDIT_ID              EDIT_ID,     ');
                    Sql.Add('          /* 성명            */    B.NM                   NM,          ');
                    Sql.Add('          /* 주민번호        */    B.SSN                  SSN,         ');
                    Sql.Add('          /* 직종코드        */    B.JOBTYPE_CD           JOBTYPE_CD,  ');
                    Sql.Add('          /* 직급            */    B.POSRK_CD             POSRK_CD,    ');
                    Sql.Add('          /* 최신호봉        */    B.NEW_PYSTEP           NEW_PYSTEP,  ');
                    Sql.Add('          /* 입사일          */    B.IN_HOSPI_DT          IN_HOSPI_DT, ');
                    Sql.Add('          /* 책임회계단위    */    B.COST_UNT_CD          COST_UNT_CD  ');
                    Sql.Add('    FROM  GBJAEHYT A, GBSALBCT B                                       ');
                    Sql.Add('   WHERE  1   =  1                                                     ');
                    Sql.Add('     AND  A.EDT LIKE SUBSTRING(' + '''' + Trim(DateToStr2(dtp_End_Dt.Date)) + ''',1,6)||''%'' ');
                    Sql.Add('     AND  ISNULL(A.END_CLS,''N'') =  ISNULL(' + '''' + Trim(s_end_kind) + ''',''Y'') ');
                    //  /* 종료구분(END_CLS_i)이 Y로 setting되어 온다면,만기자현황이고
                    //               null이거나 'N'으로 setting되어 온다면,가입자현황임.*/
                    Sql.Add('     AND  A.SVG_CLS  = ' + '''' + Trim(s_svg_kind) + '''       ');
                    //                 /* 저축구분이 '1'로 넘어오면 재형저축이고,
                    //                    저축구분이 '2'로 넘어오면 장기저축이다. */
                    Sql.Add('     AND  A.ID = B.ID                                                 ');
                    if Trim(s_job_kind) <> '' then
                    Sql.Add('     AND  B.JOBTYPE1_CD = ISNULL(' + '''' + Trim(s_job_kind) + ''',B.JOBTYPE1_CD) ');
                    // /*         and  B.RET_DT is null  -> 필요시 해제*/
                    // /*         and  B.RET_DT is null  -> 필요시 해제*/
                    memo1.text := Sql.Text;
                    open;
               end;
               {출력순서를 지정함}
               //CDSet1.IndexName := pn_Seq1.Hint + pn_Seq2.Hint + pn_Seq3.Hint;
               if CDSet1.RecordCount < 1 then
               begin
                    ShowMessage('자료가 없습니다.');
                    Exit;
               end;
          end;
          {system-date를 가져와서 레포트에 찍는 루틴}
          GBDMS.CDSet_Sysdate.Active := True;
          GB6521R.qrlb_Sysdate.Caption :=  GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE'];
          GBDMS.CDSet_Sysdate.Active := False;
          {출력순서를 레포트에 보여주는 부분}
          GB6521R.qrlb_Sequence.Caption := pn_Seq1.Caption+'  '
                                         + pn_Seq2.Caption+'  '
                                         + pn_Seq3.Caption;
          if TBitBtn(Sender).Name = 'bbt_Preview_652' then     // 미리보기 버튼 클릭...
               GB6521R.QuickRep1.Preview
          else
               GB6521R.QuickRep1.Print;

          GB6521R.Close;

          with GBDMS.CDSet_Svg_Cls do
          begin
               Filter := 'LARGRP_CD = ''D''';   // 저축종류을 다시 읽어오는 routine
               Filtered := True;
               Active := True;
          end;
     finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;

{재형저축 및 장기저축 가입자 명세서 출력부분}
procedure TGB1120S.bbt_653Click(Sender: TObject);
var s_svg_kind, s_end_kind, s_job_kind : String;
    i_svg_kind : Integer;
begin
     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          s_end_kind := 'N'; {가입자는 아직 끝나지 않았으므로 종료구분이 '!Y'임}
          i_svg_kind := rg_Print_653.ItemIndex;

          {출력대상직종을 체크하는 부분- mUtils.pas}
          s_job_kind := JobType1Check(rg_Jobtype2.ItemIndex);

          {저축구분을 체크하는 부분}
          if i_svg_kind = 0 then
               s_svg_kind := '1' {재형저축의 저축구분이 '1'임}
          else if i_svg_kind = 1 then
               s_svg_kind := '2' {장기저축의 저축구분이 '2'임}
          else
               s_svg_kind := '0';

          GB6531R := TGB6531R.Create(Application);
          GB6531R.QuickRep1.PreviewInitialState := wsMaximized;
     //#+---------------------------------------------------------------------------+
     //#|      RPC Name        :
     //#|      Description     : 재형저축 및 급여기본정보 테이블을 JOIN하여 조회한다.
     //#|                        GB6531R에서 필요함.(재형/장기저축 가입현황)
     //#|      Relational Table: GBSALBCT, GBJAEHYT
     //#+---------------------------------------------------------------------------+
          with GB6531R do
          begin
               with CDSet1 do
               begin
                    Memo1.text := '';
                    Sql.Clear;
                    Sql.Add('      SELECT     /* 개인번호  */    A.ID                 ID,          ');
                    Sql.Add('                 /* 저축구분  */    A.SVG_CLS            SVG_CLS,     ');
                    Sql.Add('                 /* 은행보험회사코드*/    A.BNK_CD       BNK_CD,      ');
                    Sql.Add('                 /* 구좌번호  */    A.ACCNO              ACCNO,       ');
                    Sql.Add('                 /* 불입년수  */    A.PY_YR              PY_YR,       ');
                    Sql.Add('                 /* 불입개시일자*/  A.PY_SDT             PY_SDT,      ');
                    Sql.Add('                 /* 만기일자  */    A.EDT                EDT,         ');
                    Sql.Add('                 /* 해약일자  */    A.CANCEL_DT          CANCEL_DT,   ');
                    Sql.Add('                 /* 년간불입액 */   A.YR_PY_MONY         YR_PY_MONY,  ');
                    Sql.Add('                 /* 월불입금  */    A.MN_PY_MONY         MN_PY_MONY,  ');
                    Sql.Add('                 /* 장려금지급액*/   A.BOS_SUPP          BOS_SUPP,    ');
                    Sql.Add('                 /* 종료구분  */    A.END_CLS            END_CLS,     ');
                    Sql.Add('                 /* 수정일    */    A.EDIT_DT            EDIT_DT,     ');
                    Sql.Add('                 /* 수정자    */    A.EDIT_ID            EDIT_ID,     ');
                    Sql.Add('                 /* 성명      */    B.NM                 NM,          ');
                    Sql.Add('                 /* 주민번호  */    B.SSN                SSN,         ');
                    Sql.Add('                 /* 직종코드  */    B.JOBTYPE_CD         JOBTYPE_CD,  ');
                    Sql.Add('                 /* 대분직종구분*/  B.JOBTYPE1_CD        JOBTYPE1_CD, ');
                    Sql.Add('                 /* 최신호봉  */    B.NEW_PYSTEP         NEW_PYSTEP,  ');
                    Sql.Add('                 /* 입사일    */    B.IN_HOSPI_DT        IN_HOSPI_DT  ');
                    Sql.Add('        FROM  GBJAEHYT A,  GBSALBCT B                                 ');
                    Sql.Add('       WHERE  1   =   1                                               ');
                    Sql.Add('         AND  ISNULL(A.END_CLS,''N'') =  ISNULL( ' + '''' + Trim(s_end_kind) + ''',''N'')    ');
                    //     /* 종료구분(END_CLS_i)이 Y로 setting되어 온다면,만기자현황이고          ');
                    //                null이거나 'N'으로 setting되어 온다면,가입자현황임.*/        ');
                    Sql.Add('         AND  A.SVG_CLS   = ' + '''' + Trim(s_svg_kind)  + '''  ');
                    //                  /* 저축구분이 '1'로 넘어오면 재형저축이고,                 ');
                    //                     저축구분이 '2'로 넘어오면 장기저축이다. */              ');
                    Sql.Add('         AND  B.ID = A.ID                                             ');
                    if Trim(s_job_kind) <> '' then
                    Sql.Add('         AND  B.JOBTYPE1_CD = ISNULL(' + '''' + Trim(s_job_kind) + ''',B.JOBTYPE1_CD) ');
                    ///*         and  B.RET_DT is null  -> 필요시 해제*/
                    memo1.text := Sql.text;
                    {출력순서를 지정함}
                    //CDSet1.IndexName := 'BNK_CD;'+
                    //                           pn_Seq4.Hint + pn_Seq5.Hint + pn_Seq6.Hint;
                    Open;
               end;
               if CDSet1.RecordCount < 1 then
               begin
                    ShowMessage('자료가 없습니다.');
                    Exit;
               end;

          end;

          {system-date를 가져와서 레포트에 찍는 루틴}
          GBDMS.CDSet_Sysdate.Active := True;
          GB6531R.qrlb_Sysdate.Caption := GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE'];
          GBDMS.CDSet_Sysdate.Active := false;

          {출력순서를 레포트에 보여주는 부분}
          GB6531R.qrlb_Sequence.Caption := pn_Seq4.Caption+'  '
                                         + pn_Seq5.Caption+'  '
                                         + pn_Seq6.Caption;

          if TBitBtn(Sender).Name = 'bbt_Preview_653' then     // 미리보기 버튼 클릭...
               GB6531R.QuickRep1.Preview
          else
               GB6531R.QuickRep1.Print;

          GB6531R.Close;

          with GBDMS.CDSet_Bank1 do
          begin
               Filter := 'LARGRP_CD = ''C''';   // 지급은행을 다시 읽어오는 routine
               Filtered := True;
               Active := True;
          end;

          with GBDMS.CDSet_Svg_Cls do
          begin
               Filter := 'LARGRP_CD = ''D''';   // 저축종류을 다시 읽어오는 routine
               Filtered := True;
               Active := True;
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;

procedure TGB1120S.cbx_BankClick(Sender: TObject);
begin
  SeqCaption := (Sender as TCheckBox).Caption;
  SeqName    := (Sender as TCheckBox).Hint;
  if ( (Sender as TCheckBox).Checked ) then
  begin
    if (pn_Seq1.Caption = '') then
    begin
        pn_Seq1.Caption := SeqCaption;
        pn_Seq1.Hint := SeqName;
    end
    else if (pn_Seq2.Caption = '') then
    begin
        pn_Seq2.Caption := SeqCaption;
        pn_Seq2.Hint := SeqName;
    end
    else
    begin
        pn_Seq3.Caption := SeqCaption;
        pn_Seq3.Hint := SeqName;
    end;
  end
  else
  begin
    if pn_Seq1.Caption = SeqCaption then
    begin
      pn_Seq1.Caption := '';
      pn_Seq1.Hint := '';
    end
    else if pn_Seq2.Caption = SeqCaption then
    begin
      pn_Seq2.Caption := '';
      pn_Seq2.Hint := '';
    end
    else if pn_Seq3.Caption = SeqCaption then
    begin
      pn_Seq3.Caption := '';
      pn_Seq3.Hint := '';
    end;
  end;
end;

procedure TGB1120S.bbt_CancelClick(Sender: TObject);
begin
  cbx_Bank.Checked := False;
  cbx_Bank.State   := cbUnchecked;
  cbx_Nm.Checked   := False;
  cbx_Nm.State     := cbUnchecked;
  cbx_Id.Checked   := False;
  cbx_Id.State     := cbUnchecked;
  pn_Seq1.Caption := '';
  pn_Seq1.Hint    := '';
  pn_Seq2.Caption := '';
  pn_Seq2.Hint    := '';
  pn_Seq3.Caption := '';
  pn_Seq3.Hint    := '';
end;

procedure TGB1120S.cbx_Bank2Click(Sender: TObject);
begin
  SeqCaption := (Sender as TCheckBox).Caption;
  SeqName    := (Sender as TCheckBox).Hint;
  if ( (Sender as TCheckBox).Checked ) then
  begin
    if (pn_Seq4.Caption = '') then
    begin
        pn_Seq4.Caption := SeqCaption;
        pn_Seq4.Hint := SeqName;
    end
    else if (pn_Seq5.Caption = '') then
    begin
        pn_Seq5.Caption := SeqCaption;
        pn_Seq5.Hint := SeqName;
    end
    else
    begin
        pn_Seq6.Caption := SeqCaption;
        pn_Seq6.Hint := SeqName;
    end;
  end
  else
  begin
    if pn_Seq4.Caption = SeqCaption then
    begin
      pn_Seq4.Caption := '';
      pn_Seq4.Hint := '';
    end
    else if pn_Seq5.Caption = SeqCaption then
    begin
      pn_Seq5.Caption := '';
      pn_Seq5.Hint := '';
    end
    else if pn_Seq6.Caption = SeqCaption then
    begin
      pn_Seq6.Caption := '';
      pn_Seq6.Hint := '';
    end;
  end;
end;

procedure TGB1120S.bbt_Cancel2Click(Sender: TObject);
begin
  cbx_Nm2.Checked := False;
  cbx_Nm2.State := cbUnchecked;
  cbx_Id2.Checked := False;
  cbx_Id2.State := cbUnchecked;
  cbx_Jobtype1_Cd.Checked := False;
  cbx_Jobtype1_Cd.State := cbUnchecked;
  pn_Seq4.Caption := '';
  pn_Seq4.Hint    := '';
  pn_Seq5.Caption := '';
  pn_Seq5.Hint    := '';
  pn_Seq6.Caption := '';
  pn_Seq6.Hint    := '';
end;

procedure TGB1120S.CDSet1IDChange(Sender: TField);
begin
  Screen.Cursor := crSqlWait;
  GBDMS.CDSet098.Active := True;
  GBDMS.CDSet005.Active := True;
  GBDMS.CDSet007.Active := True;
  GBDMS.CDSet_Comm_Open_Procedure(CDSet1ID.Value);
  Screen.Cursor := crArrow;

  if GBDMS.CDSet_Comm.RecordCount < 1 then  {급여마스터에 해당직원이 없다면}
  begin
    ShowMessage('해당 개인번호의 직원이 급여마스터에 없습니다');
    Abort;
    DBGridEH1.SelectedField := CDSet1ID;
    DBGridEH1.Setfocus;
    Exit;
  end
  else  {급여마스터에 해당 직원이 있을 경우}
  begin
    CDSet1NM.ReadOnly         := False;
    CDSet1NM.Value            := GBDMS.CDSet_CommNM.Value;
    CDSet1NM.ReadOnly         := True;

    CDSet1SSN.ReadOnly        := False;
    CDSet1SSN.Value           := GBDMS.CDSet_CommSSN.Value;
    CDSet1SSN.ReadOnly        := True;

  end;

  //DBGridEH1.SelectedField := CDSet1Lu_SvgNm;
  DBGridEH1.EditorMode := True;
  DBGridEH1.Setfocus;

end;

procedure TGB1120S.DBGridEH1ColExit(Sender: TObject);
var d_tmp : TDate;
    i_tmp : Integer;
begin
  if ( DBGridEH1.SelectedField = CDSet1PY_SDT ) and
     ( Length(CDSet1PY_SDT.Value ) > 0 ) then
  begin
    i_tmp := DBGridEH1.SelectedIndex;

    try
       d_tmp := StrToDate2( CDSet1PY_SDT.Value );
    except
       MessageDlg( '날짜 형식을 확인하십시요!', mtWarning,
                  [mbOK],0 );
       Abort;
    end; { try end }
    DBGridEH1.SelectedIndex := i_tmp;
  end; { if end }

  if ( DBGridEH1.SelectedField = CDSet1EDT ) and
     ( Length(CDSet1EDT.Value ) > 0 ) then
  begin
    i_tmp := DBGridEH1.SelectedIndex;

    try
       d_tmp := StrToDate2( CDSet1EDT.Value );
    except
       MessageDlg( '날짜 형식을 확인하십시요!', mtWarning,
                  [mbOK],0 );
       Abort;
    end; { try end }
    DBGridEH1.SelectedIndex := i_tmp;
  end; { if end }

  if ( DBGridEH1.SelectedField = CDSet1CANCEL_DT ) and
     ( Length(CDSet1CANCEL_DT.Value ) > 0 ) then
  begin
    i_tmp := DBGridEH1.SelectedIndex;

    try
       d_tmp := StrToDate2( CDSet1CANCEL_DT.Value );
    except
       MessageDlg( '날짜 형식을 확인하십시요!', mtWarning,
                  [mbOK],0 );
       Abort;
    end; { try end }
    DBGridEH1.SelectedIndex := i_tmp;
  end; { if end }
end;

procedure TGB1120S.bbt_ActClick(Sender: TObject);
var
   rc : integer;
   RpcErrorMsg: TPchar;
   s_Edt : String;
begin
  {만기자 정리 대상 년월}
  s_Edt := YmToYmm( sped_Year.Text, sped_Mon.Text );

  if MessageDlg('만기년월이 '+sped_Year.Text+'년 ' + sped_Mon.Text+
                '월 인 직원을 대상으로 '+#13+
                '만기자 정리를 실시하시겠습니까?',
                mtWarning,[mbYes,mbNo],0)= mrNo then
     Exit;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                              |
//#|      Description     : 재형저축테이블의 만기대상자를 조회한다.             |
//#|                        만기년월이 조건으로 주는 년월이면 조회한다.         |
//#|      Relational Table: GBJAEHYT                                            |
//#+----------------------------------------------------------------------------+
     with CDSet_End do
     begin
          //EP_End.SelectRPC.Params.ParamByName('EDT_i').Value := s_Edt;
          Parameters.ParamByName('EDT_IN').Value :=  s_Edt;
          Open;
     end;
     if CDSet_EndACOUNT.Value < 0 then
     begin
          MessageDlg('정리할 자료가 없습니다. 확인하십시요.',mtInformation,[mbOK],0);
     end
     else
     begin
          if MessageDlg('만기자 정리대상자가 '+IntToStr(CDSet_EndACOUNT.Value)+
                        '명 있습니다.'+#13+
                        '정리를 실시하시겠습니까?',
                         mtWarning,[mbYes,mbNo],0)= mrNo then  Exit;

          Try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료정리 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_upd_GBJAEHYT_endcls                             |
//#|      Description     : 재형저축테이블의 만기여부을 수정한다.               |
//#|                        만기년월이 조건으로 주는 년월이면 'Y'를 setting한다.|
//#|      Relational Table: GBJAEHYT                                            |
//#+----------------------------------------------------------------------------+
               rc := FGBJAEHYT_U2( s_Edt );

               if rc < 0 then
                    ShowMessage('재형저축 테이블의 만기자 수정에 실패하였습니다.'+#13+
                            '확인하십시요.')
              else
                    ShowMessage('만기자 정리를 완료하였습니다.');
          Finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;
end;

procedure TGB1120S.DS1StateChange(Sender: TObject);
begin
     if CDSet1.State in [dsEdit] then
          Table_State := 'E'
     else if CDSet1.State in [dsInsert] then
          Table_State := 'I'
     else Table_State := 'A';
end;

procedure TGB1120S.DBGridEH1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    SendMessage(DBGridEH1.Handle, WM_KEYDOWN, VK_TAB, 0 );
end;

end.
