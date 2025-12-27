unit GB6610T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   AxCtrls, OleCtrls, vcf1, StdCtrls, FileCtrl, Mask, ComCtrls, Buttons,
   ExtCtrls, ADODB, DB, Grids, DBGridEH, Excels, RzPanel;

type
   TGB6610S = class(TForm)
      Panel2: TPanel;
      bbt_Query: TBitBtn;
      DS1: TDataSource;
      DBGridEH1: TDBGridEH;
      Svdlg_File: TSaveDialog;
      bbt_Exit: TBitBtn;
      gbx_Date: TGroupBox;
      dtp_Fdt: TDateTimePicker;
      dtp_Tdt: TDateTimePicker;
      Label3: TLabel;
      pn_Save: TPanel;
      Timer_Save: TTimer;
      CDSet1: TADOQuery;
      CDSet1Ca_Serial: TStringField;
      CDSet1ID: TStringField;
      CDSet1NM: TStringField;
      CDSet1SSN: TStringField;
      CDSet1HOUSE_TEL: TStringField;
      CDSet1JOB_CODE: TStringField;
      CDSet1INFORMATION: TStringField;
      CDSet1ADDR_ZIP: TStringField;
      CDSet1Lu_ZipNm: TStringField;
      CDSet1ADDR: TStringField;
      CDSet1REASON: TStringField;
      CDSet1DAECHE: TStringField;
      CDSet1SANGSILIL: TStringField;
      CDSet1GO_GAIN_DT: TStringField;
      CDSet1GO_LOSE_DT: TStringField;
      ADOQuery1: TADOQuery;
      StatusBar1: TStatusBar;
      Memo1: TMemo;
      BitBtn1: TBitBtn;
      AdvExcel1: TAdvExcel;
    RzPanel1: TRzPanel;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_ExitClick(Sender: TObject);
      procedure bbt_QueryClick(Sender: TObject);
      procedure DBGridEH1TitleClick(Column: TColumnEH);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure CDSet1BeforeInsert(DataSet: TDataSet);
      procedure FormShow(Sender: TObject);
      procedure CDSet1GO_GAIN_DTChange(Sender: TField);
      procedure Timer_SaveTimer(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure BitBtn1Click(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GB6610S: TGB6610S;

implementation

uses GBDMT, mUtils, GASPLHT;

{$R *.DFM}

procedure TGB6610S.FormShow(Sender: TObject);
begin
   GBDMS.CDSet_Sysdate.Active := True;
   dtp_Fdt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
   dtp_Tdt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
   GBDMS.ZipCode_Open_Procedure('', '');
   (*
     GBDMS.CDSet_Sysdate.Active := False;
     if GBDMS.CDSet_Zip.Active = False then
     begin
        GBDMS.CDSet_Zip.Parameters.ParamByName('ZIPNM_IN').Value := '%';
        GBDMS.CDSet_Zip.Parameters.ParamByName('ZIPCODE_IN').Value := '%';
        GBDMS.CDSet_Zip.Active := True;
     end;
   *)
end;

procedure TGB6610S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB6610S := nil;
   Action := caFree;
end;

procedure TGB6610S.bbt_ExitClick(Sender: TObject);
begin
   // 폼을 닫는다.
   GB6610S.Close;
end;

procedure TGB6610S.bbt_QueryClick(Sender: TObject);
var
   s_fdt, s_tdt: string;
begin
   if dtp_Fdt.Date > dtp_Tdt.Date then
   begin
      MessageDlg('조건의 종료일이 시작일보다 작습니다.', mtWarning, [mbOK], 0);
      dtp_Fdt.Date := dtp_Tdt.Date;
      dtp_Tdt.SetFocus;
      Exit;
   end;

   s_fdt := DateToStr2(dtp_Fdt.Date);
   s_tdt := DateToStr2(dtp_Tdt.Date);
   ///*#+----------------------------------------------------------------------------+ */
   ///*#|      RPC Name        : gba_sel_GBGOYONT6610                                | */
   ///*#|      Description     : 급여기본정보테이블, 인사마스터테이블을 JOIN하여     | */
   ///*#|                        조회한다. (상실신고용)(GB6610T에서 필요함)          | */
   ///*#|      Relational Table: GBSALBCT, GAINSAMT                                  | */
   ///*#+----------------------------------------------------------------------------+ */
   with CDSet1 do
   begin
      try
         GASPLHS := TGASPLHS.create(Application);
         GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
         GASPLHS.Show;
         GASPLHS.Refresh;
         Sql.Clear;
         Sql.Add('  SELECT       /* Y */ /*개인번호*/   A.ID             ID         ,   ');
         Sql.Add('               /*성명            */   A.NM             NM         ,   ');
         Sql.Add('               /*주민번호        */   A.SSN            SSN        ,   ');
         Sql.Add('               /*(인사)전화번호  */   B.HOUSE_TEL      HOUSE_TEL  ,   ');
         Sql.Add('               /*직종            */   A.JOB_CODE       JOB_CODE   ,   ');
         Sql.Add('               /*안내여부        */   ''1''            INFORMATION,   ');
         Sql.Add('               /*우편번호        */   B.ADDR_ZIP       ADDR_ZIP   ,   ');
         Sql.Add('               /*주소            */   B.ADDR           ADDR       ,   ');
         Sql.Add('               /*상실사유        */   B.REASON         REASON     ,   ');
         Sql.Add('               /*대체인력        */   ''1''            DAECHE     ,   ');
         Sql.Add('               /*상실일          */   A.SANGSILIL      SANGSILIL  ,   ');
         Sql.Add('               /*자격취득신고일자*/   A.GO_GAIN_DT     GO_GAIN_DT ,   ');
         Sql.Add('               /*자격상실신고일자*/   A.GO_LOSE_DT     GO_LOSE_DT     ');
         Sql.Add('    FROM  ( SELECT ID          ,  /*  개인번호              */        ');
         Sql.Add('                   NM          ,  /*  성명                  */        ');
         Sql.Add('                   SSN         ,  /*  주민번호              */        ');
         Sql.Add('                   CASE  JOBTYPE_CD  WHEN   ''04'' THEN  ''1''  WHEN   ''13'' THEN  ''2'' ');
         Sql.Add('                                     WHEN   ''80'' THEN  ''2''  WHEN   ''23'' THEN  ''2'' ');
         Sql.Add('                                     WHEN   ''14'' THEN  ''2''  WHEN   ''15'' THEN  ''2'' ');
         Sql.Add('                                     WHEN   ''16'' THEN  ''2''  WHEN   ''17'' THEN  ''2'' ');
         Sql.Add('                                     WHEN   ''32'' THEN  ''2''  WHEN   ''33'' THEN  ''2'' ');
         Sql.Add('                                     WHEN   ''34'' THEN  ''2''  WHEN   ''35'' THEN  ''2'' ');
         Sql.Add('                                     WHEN   ''36'' THEN  ''2''  WHEN   ''37'' THEN  ''2'' ');
         Sql.Add('                                     WHEN   ''72'' THEN  ''2''  WHEN   ''73'' THEN  ''2'' ');
         Sql.Add('                                     WHEN   ''74'' THEN  ''2''  WHEN   ''75'' THEN  ''2'' ');
         Sql.Add('                                     WHEN   ''76'' THEN  ''2''  WHEN   ''77'' THEN  ''2'' ');
         Sql.Add('                                     WHEN   ''45'' THEN  ''2''  WHEN   ''46'' THEN  ''2'' ');
         Sql.Add('                                     WHEN   ''31'' THEN  ''4''  WHEN   ''71'' THEN  ''4'' ');
         Sql.Add('                                     WHEN   ''38'' THEN  ''4''  WHEN   ''47'' THEN  ''4'' ');
         Sql.Add('                                     WHEN   ''40'' THEN  ''9''  WHEN   ''43'' THEN  ''9'' ');
         Sql.Add('                                     WHEN   ''48'' THEN  ''9''  WHEN   ''61'' THEN  ''9'' ');
         Sql.Add('                                     WHEN   ''62'' THEN  ''9''  WHEN   ''63'' THEN  ''9'' ');
         Sql.Add('                                     WHEN   ''81'' THEN  ''9''  ELSE   ''?'' END    JOB_CODE, ');
         Sql.Add('                   CONVERT(VARCHAR(08), DATEADD(DAY, + 1, CONVERT(DATE, RET_DT)),112)  SANGSILIL,    '); //변환 확인바람..
         //Sql.Add('                   TO_CHAR( TO_DATE(RET_DT,''YYYYMMDD'') + 1 ,''YYYYMMDD'')  SANGSILIL,    ');
         //Sql.Add('                    /*상실일:퇴직일+1일*/                      ');
         Sql.Add('                   GO_GAIN_DT ,  /*  고용보험취득신고일자  */ ');
         Sql.Add('                   GO_LOSE_DT    /*  고용보험상실신고일자  */ ');
         Sql.Add('              FROM GBSALBCT  ');
         Sql.Add('             WHERE JOBTYPE_CD NOT IN ( ''01'',''10'',''11'',''12'',''20'',''21'') ');
         //Sql.Add('                   /* 01:원장, 10:겸직교수, 11:기초교수, 12:외래교수, 20:치과겸직교수, 21:치과기초교수는 제외*/  ');
         Sql.Add('               AND RET_DT IS NOT NULL            ');
         Sql.Add('               AND RET_DT BETWEEN ' + '''' + s_fdt + '''    ');
         Sql.Add('                              AND ' + '''' + s_tdt + '''    ');
         Sql.Add('           ) A ,                                 ');
         Sql.Add('           ( SELECT C.ID                             ID,         ');
         Sql.Add('                    C.RET_DTE                        RET_DTE,    ');
         Sql.Add('                    C.HOUSE_TEL                      HOUSE_TEL,  ');
         Sql.Add('                    C.ADDR                           ADDR,    ');
         Sql.Add('                    C.ADDR_ZIP                       ADDR_ZIP,  ');
         Sql.Add('                    D.CLS_CD                         RET_CD,     ');
         Sql.Add('                    CASE  D.CLS_CD WHEN ''44'' THEN ''31'' ELSE ''16'' END  REASON  ');
         Sql.Add('              FROM GAINSAMT C, GAAPOINT D     ');
         Sql.Add('              WHERE C.RET_DTE IS NOT NULL     ');
         Sql.Add('                AND C.RET_DTE BETWEEN ' + '''' + s_Fdt + '''              ');
         Sql.Add('                                  AND ' + '''' + s_tdt + '''              ');
         Sql.Add('                AND D.ID  = C.ID                  ');
         Sql.Add('                AND D.DTE = C.RET_DTE             ');
         Sql.Add('           ) B                                    ');
         Sql.Add('   WHERE  B.ID  =*  A.ID                          ');
         Memo1.Text := Sql.Text;
         Open;
      finally
         GASPLHS.Hide;
         GASPLHS.Free;
      end;
   end;
   if CDSet1.RecordCount < 1 then
   begin
      ShowMessage('해당 자료가 없습니다');
      Screen.Cursor := crArrow;
   end;
end;

procedure TGB6610S.DBGridEH1TitleClick(Column: TColumnEH);
begin
   {calculated 된 column은 정렬이 안된다.}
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
end;

procedure TGB6610S.CDSet1CalcFields(DataSet: TDataSet);
begin
   if DataSet.RecNo > 0 then
      DataSet.FieldByName('Ca_Serial').Value := DataSet.RecNo
   else
      DataSet.FieldByName('Ca_Serial').Value := DataSet.RecordCount + 1;
end;

procedure TGB6610S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
   //  MessageDlg('추가 하실 수 없습니다.', mtInformation,[mbOK],0);
   Abort;
end;

procedure TGB6610S.CDSet1GO_GAIN_DTChange(Sender: TField);
var
   rc: integer;
   RpcErrorMsg: TPchar;
begin
   if MessageDlg('급여기본정보의 고용보험 신고일을 수정하시겠습니까?',
      mtWarning, [mbYes, mbNo], 0) = mrNo then
      Exit;
   (*
 #+----------------------------------------------------------------------------+
 #|      RPC Name        : gba_upd_GBSALBCT1340_careno                         |
 #|      Description     : 급여기본정보 테이블의 의료보험증번호를 수정한다.    |
 #|      Relational Table: GBSALBCT                                            |
 #+----------------------------------------------------------------------------+
 *)
   with ADOQuery1 do
   begin
      Sql.Clear;
      Sql.Add(' UPDATE  GBSALBCT ');
      Sql.Add(' SET ');
      Sql.Add('   GO_GAIN_DT   = ' + '''' + CDSet1GO_GAIN_DT.NewValue + '''  ,  /* 고용보험 취득신고 일자 */ ');
      Sql.Add('   GO_LOSE_DT   = ' + '''' + CDSet1GO_LOSE_DT.NewValue + '''     /* 고용보험 상실신고 일자 */ ');
      Sql.Add(' WHERE  ID  = ' + '''' + CDSet1ID.Value + ''' ');
      ExecSql;
   end;

   {조건에 해당하는 자료 추가}
   //rc := gba_upd_GBSALBCT6610_dt( CDSet1GO_GAIN_DT.NewValue,
   //                               CDSet1GO_LOSE_DT.NewValue,
   //                               CDSet1ID.Value);

   //if not RpcCallNoError(upd,rc,'gba_upd_GBSALBCT6610_dt',RpcErrorMsg) then
   //  ShowMessage('급여기본정보의 고용보험 신고일 수정에 실패하였습니다.'+#13+
   //              '확인하십시요.')
   //else
   //  Timer_save.Enabled := True;
 //    ShowMessage('고용보험 신고일을 수정하였습니다.');
end;

procedure TGB6610S.Timer_SaveTimer(Sender: TObject);
begin
   pn_Save.Visible := True;

   if Timer_Save.Interval = 1000 then
   begin
      pn_Save.Visible := False;
      Timer_Save.Enabled := False;
      Timer_Save.Interval := 1;
   end
   else
      Timer_Save.Interval := 1000;
end;

procedure TGB6610S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if GBDMS.CDSet_Zip.Active = True then
      GBDMS.CDSet_Zip.Active := False;
end;

procedure TGB6610S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_F12) then
   begin
      if Memo1.Visible = True then
         Memo1.Visible := False
      else
         Memo1.Visible := True;
   end;
end;

procedure TGB6610S.BitBtn1Click(Sender: TObject);
var
   i: LongInt;
   iRow, iCol: integer;
   Cnt: Integer;
begin
   if CDSet1.IsEmpty then
      exit;
   CDSToExcel(CDSet1);
end;

end.

