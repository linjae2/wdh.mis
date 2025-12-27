unit GB6600T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  AxCtrls, OleCtrls, vcf1, StdCtrls, FileCtrl, Mask, ComCtrls, Buttons,
  ExtCtrls, Grids, DBGridEH, Db, Spin, ADODB, Excels, RzPanel;

type
  TGB6600S = class(TForm)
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
    CDSet1: TADOQuery;
    CDSet1Ca_Serial: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1OLD_ID: TStringField;
    CDSet1OLD_RET_DT: TStringField;
    CDSet1JOB_CODE: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1CAREER_YN: TStringField;
    CDSet1KNOWPOWER: TStringField;
    CDSet1JUSOJUNG: TStringField;
    CDSet1RECRUIT_PTH: TStringField;
    CDSet1HDC_TYPE: TStringField;
    CDSet1HDC_CD: TStringField;
    CDSet1GO_GAIN_DT: TStringField;
    CDSet1GO_LOSE_DT: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1Lu_PosrkNm: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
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
  GB6600S: TGB6600S;

implementation

uses GBDMT, mUtils,GASPLHT;

{$R *.DFM}

procedure TGB6600S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  dtp_Fdt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
  dtp_Tdt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
  GBDMS.CDSet_Sysdate.Active := False;
  if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
end;

procedure TGB6600S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB6600S := nil;
  Action := caFree;
end;

procedure TGB6600S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB6600S.Close;
end;

procedure TGB6600S.bbt_QueryClick(Sender: TObject);
var
  s_fdt, s_tdt : String;
begin
     if dtp_Fdt.Date > dtp_Tdt.Date then
     begin
          MessageDlg('조건의 종료일이 시작일보다 작습니다.',mtWarning,[mbOK],0);
          dtp_Fdt.Date := dtp_Tdt.Date;
          dtp_Tdt.SetFocus;
          Exit;
     end;
     s_fdt := DateToStr2( dtp_Fdt.Date );
     s_tdt := DateToStr2( dtp_Tdt.Date );
     with CDSet1 do
     begin
          Try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
               Sql.Clear;
               Sql.Add(' SELECT  /*개인번호*/   A.ID             ID   ,                    ');
               Sql.Add(' /*이전 개인번호   */   A.OLD_ID         OLD_ID     ,              ');
               Sql.Add(' /*이전 개인번호 퇴직일*/   R.RET_DT     OLD_RET_DT ,              ');
               Sql.Add(' /*성명            */   A.NM             NM         ,              ');
               Sql.Add(' /*주민번호        */   A.SSN            SSN        ,              ');
               Sql.Add(' /*직종            */   A.JOB_CODE       JOB_CODE   ,              ');
               Sql.Add(' /*입사일자        */   A.IN_HOSPI_DT    IN_HOSPI_DT,              ');
               //Sql.Add('    /*경력            */                                           ');
               Sql.Add('  CASE  ISNULL(D.CAREER_CNT,0) WHEN 0 THEN  ''1''                  ');
               Sql.Add('                                      ELSE ''2'' END    CAREER_YN, ');
               Sql.Add('    /*학력            */   B.KNOWPOWER      KNOWPOWER  ,           ');
               Sql.Add('    /*주소정근로시간  */                                           ');
               Sql.Add('  CASE  A.JOBTYPE1_CD WHEN ''4'' THEN  A.JUSOJUNG                  ');
               Sql.Add('                      ELSE ''44'' END    JUSOJUNG   ,              ');
               //Sql.Add('    /*채용경로        */                                           ');
               //Sql.Add('    /* CASE A.JOBTYPE_CD WHEN ''61'' THEN ''5''  */              ');
               Sql.Add('    CASE A.JOB_CODE   WHEN ''61'' THEN ''5''                       ');
               Sql.Add('                      WHEN ''62'' THEN ''5''                       ');
               Sql.Add('                      WHEN ''63'' THEN ''5''                       ');
               Sql.Add('                      WHEN ''71'' THEN ''5''                       ');
               Sql.Add('                      WHEN ''72'' THEN ''5''                       ');
               Sql.Add('                      WHEN ''73'' THEN ''5''                       ');
               Sql.Add('                      WHEN ''74'' THEN ''5''                       ');
               Sql.Add('                      WHEN ''75'' THEN ''5''                       ');
               Sql.Add('                      WHEN ''76'' THEN ''5''                       ');
               Sql.Add('                      WHEN ''77'' THEN ''5''                       ');
               Sql.Add('                      WHEN ''81'' THEN ''5''                       ');
               Sql.Add('                      ELSE ''1'' END        RECRUIT_PTH   ,        ');
               Sql.Add('    /*장애유형        */   C.HDC_TYPE       HDC_TYPE      ,        ');
               Sql.Add('    /*장애등급        */   C.HDC_CD         HDC_CD        ,        ');
               Sql.Add('    /*자격취득신고일자*/   A.GO_GAIN_DT     GO_GAIN_DT    ,        ');
               Sql.Add('    /*자격상실신고일자*/   A.GO_LOSE_DT     GO_LOSE_DT    ,        ');
               Sql.Add('    /*직급            */   A.POSRK_CD       POSRK_CD      ,        ');
               Sql.Add('    /*호봉            */   A.NEW_PYSTEP     NEW_PYSTEP             ');
               Sql.Add('   FROM  ( SELECT E.ID       ID     ,  /*  개인번호    */          ');
               Sql.Add('         E.OLD_ID            OLD_ID ,  /*  이전 개인번호         */');
               Sql.Add('         E.NM                NM     ,  /*  성명                  */');
               Sql.Add('         E.SSN               SSN    ,  /*  주민번호              */');
               Sql.Add('         E.IN_HOSPI_DT       IN_HOSPI_DT    ,  /*  입사일자      */');
               Sql.Add('         E.JOBTYPE_CD        JOBTYPE_CD     ,  /*  직종코드      */');
               Sql.Add('         CASE E.JOBTYPE_CD WHEN ''04'' THEN ''1''                  ');
               Sql.Add('                           WHEN ''31'' THEN ''4''                  ');
               Sql.Add('                           WHEN ''71'' THEN ''4''                  ');
               Sql.Add('                           WHEN ''38'' THEN ''4''                  ');
               Sql.Add('                           WHEN ''47'' THEN ''4''                  ');
               Sql.Add('                           WHEN ''40'' THEN ''9''                  ');
               Sql.Add('                           WHEN ''43'' THEN ''9''                  ');
               Sql.Add('                           WHEN ''48'' THEN ''9''                  ');
               Sql.Add('                           WHEN ''61'' THEN ''9''                  ');
               Sql.Add('                           WHEN ''62'' THEN ''9''                  ');
               Sql.Add('                           WHEN ''63'' THEN ''9''                  ');
               Sql.Add('                           WHEN ''81'' THEN ''9''                  ');
               Sql.Add('                           ELSE  ''2'' END          JOB_CODE,      ');
               Sql.Add('         E.JOBTYPE1_CD     /* 파트  */             JOBTYPE1_CD ,   ');
               Sql.Add('         CASE F.PTM_WKTM WHEN 170 THEN ''42''                      ');
               Sql.Add('                         WHEN 150 THEN ''37''                      ');
               Sql.Add('                         WHEN 125 THEN ''31''                      ');
               Sql.Add('                         WHEN  35 THEN  ''1''                      ');
               Sql.Add('                         WHEN  25 THEN  ''1''                      ');
               Sql.Add('                         ELSE  CONVERT(CHAR,CEILING(ROUND(F.PTM_WKTM/30,0))) END  JUSOJUNG, ');
               Sql.Add('         E.POSRK_CD                                POSRK_CD,       ');
               Sql.Add('         E.NEW_PYSTEP                              NEW_PYSTEP,     ');
               Sql.Add('         E.GO_GAIN_DT                              GO_GAIN_DT,     ');
               Sql.Add('         E.GO_LOSE_DT                              GO_LOSE_DT      ');
               Sql.Add('    FROM GBSALBCT E ,                                              ');
               Sql.Add('         GAINSAMT F                                                ');
               Sql.Add('   WHERE E.JOBTYPE_CD NOT IN ( ''01'',''10'',''11'',''12'',''20'',''21'')     ');
               //Sql.Add('/* 01:원장, 10:겸직교수, 11:기초교수, 12:외래교수, 20:치과겸직교수, 21:치과기초교수는 제외*/ ');
               Sql.Add('     AND E.IN_HOSPI_DT IS NOT NULL                                 ');
               Sql.Add('     AND E.IN_HOSPI_DT BETWEEN ' + '''' + s_fdt + '''              ');
               Sql.Add('                           AND ' + '''' + s_tdt + '''              ');
               Sql.Add('       AND F.ID = E.ID                                             ');
               Sql.Add('   ) A ,                                                           ');
               Sql.Add('   ( SELECT C.ID           ID,                                     ');
               Sql.Add('     SCHOOL_NAME           KNOWPOWER                               ');
(*
               Sql.Add('     CASE ISNULL(C.SCHOLAR_CLS_CD,''89'')  WHEN ''10'' THEN ''1''  ');
               Sql.Add('                                         WHEN ''11'' THEN ''1''    ');
               Sql.Add('                                         WHEN ''13'' THEN ''1''    ');
               Sql.Add('                                         WHEN ''14'' THEN ''1''    ');
               Sql.Add('                                         WHEN ''21'' THEN ''2''    ');
               Sql.Add('                                         WHEN ''22'' THEN ''2''    ');
               Sql.Add('                                         WHEN ''23'' THEN ''2''    ');
               Sql.Add('                                         WHEN ''24'' THEN ''2''    ');
               Sql.Add('                                         WHEN ''31'' THEN ''3''    ');
               Sql.Add('                                         WHEN ''32'' THEN ''3''    ');
               Sql.Add('                                         WHEN ''33'' THEN ''3''    ');
               Sql.Add('                                         WHEN ''34'' THEN ''3''    ');
               Sql.Add('                                         WHEN ''41'' THEN ''4''    ');
               Sql.Add('                                         WHEN ''42'' THEN ''4''    ');
               Sql.Add('                                         WHEN ''43'' THEN ''4''    ');
               Sql.Add('                                         WHEN ''44'' THEN ''4''    ');
               Sql.Add('                                         WHEN ''51'' THEN ''4''    ');
               Sql.Add('                                         WHEN ''52'' THEN ''4''    ');
               Sql.Add('                                         WHEN ''53'' THEN ''4''    ');
               Sql.Add('                                         WHEN ''54'' THEN ''4''    ');
               Sql.Add('                                         WHEN ''61'' THEN ''5''    ');
               Sql.Add('                                         WHEN ''62'' THEN ''5''    ');
               Sql.Add('                                         WHEN ''63'' THEN ''5''    ');
               Sql.Add('                                         WHEN ''64'' THEN ''5''    ');
               Sql.Add('                                         WHEN ''71'' THEN ''5''    ');
               Sql.Add('                                         WHEN ''72'' THEN ''5''    ');
               Sql.Add('                                         WHEN ''73'' THEN ''5''    ');
               Sql.Add('                                         WHEN ''81'' THEN ''6''    ');
               Sql.Add('                                         WHEN ''82'' THEN ''5''    ');
               Sql.Add('                                         WHEN ''83'' THEN ''6''    ');
               Sql.Add('                                         WHEN ''84'' THEN ''6''    ');
               Sql.Add('                                         WHEN ''89'' THEN ''6''    ');
               Sql.Add('                                         ELSE ''?''  END       KNOWPOWER                   ');
*)
               Sql.Add('   FROM  (                                                                                 ');
               Sql.Add('             SELECT A.ID     ID,                                                           ');
               Sql.Add('                    A.SCHOLAR_CLS_CD   SCHOLAR_CLS_CD,                                     ');
               Sql.Add('                    C.CODNAME          SCHOOL_NAME,                                        ');
               Sql.Add('                    B.SCHOLAR_SDTE     SCHOLAR_SDTE                                        ');
               Sql.Add('               FROM GASCHOLT A,(SELECT * FROM CCCODEST WHERE CODEGUBN = ''021'' ) C,       ');
               Sql.Add('                    (SELECT ID,MAX(SCHOLAR_SDTE) SCHOLAR_SDTE FROM GASCHOLT GROUP BY ID) B ');
               Sql.Add('              WHERE A.ID = B.ID AND A.SCHOLAR_SDTE = B.SCHOLAR_SDTE                        ');
               Sql.Add('                AND A.SCHOLAR_CLS_CD *= C.CCD                                              ');
               Sql.Add('           ) C                                                                             ');
               Sql.Add('   ) B , /* 학력부분 SUB-QUERY */                                                          ');
               Sql.Add('   (                                                                                       ');
               Sql.Add('    SELECT A.ID              ID,                             ');
               //Sql.Add('           A.HDC_CD          HDC_CD,                         ');
               //Sql.Add('           CAST( CAST(A.HDC_TYPE AS INT) AS CHAR ) HDC_TYPE  ');
               Sql.Add('           B.CODNAME          HDC_CD,                         ');
               Sql.Add('           C.CODNAME          HDC_TYPE  ');
               Sql.Add('      FROM GAINSAMT A,(SELECT * FROM CCCODEST WHERE CODEGUBN = ''043'' ) B,(SELECT * FROM CCCODEST WHERE CODEGUBN = ''045'' ) C ');
               Sql.Add('     WHERE A.HDC_TYPE IS NOT NULL                            ');
               Sql.Add('       AND A.HDC_CD *= B.CCD                                 ');
               Sql.Add('       AND A.HDC_TYPE *= C.CCD                                 ');
               Sql.Add('       AND A.IN_DTE IS NOT NULL                              ');
               Sql.Add('       AND A.IN_DTE BETWEEN ' + '''' + s_fdt + '''              ');
               Sql.Add('                        AND ' + '''' + s_tdt + '''              ');
               Sql.Add('   ) C , /* 장애유형,주 소정 근로시간부분 SUB-QUERY */       ');
               Sql.Add('   ( SELECT ID,                                              ');
               Sql.Add('         COUNT(ID)     CAREER_CNT                            ');
               Sql.Add('    FROM GAWOIWKT                                            ');
               Sql.Add('   WHERE WKAT_NM NOT LIKE ''군복무%''                        ');
               Sql.Add('     AND WKAT_NM NOT LIKE ''군복무%''                        ');
               Sql.Add('     AND WKAT_NM NOT LIKE ''육　군%''                        ');
               Sql.Add('     AND WKAT_NM NOT LIKE ''육군%''                          ');
               Sql.Add('     AND WKAT_NM NOT LIKE ''공군%''                          ');
               Sql.Add('     AND WKAT_NM NOT LIKE ''군경력%''                        ');
               Sql.Add('     AND WKAT_NM NOT LIKE ''군복%''                          ');
               Sql.Add('     AND WKAT_NM NOT LIKE ''국방부%''                        ');
               Sql.Add('     GROUP BY ID                                             ');
               Sql.Add('   ) D ,     /* 경력사항 테이블 */                           ');
               Sql.Add('   GBSALBCT R                                                ');
               Sql.Add('   WHERE  B.ID  =*  A.ID                                     ');
               Sql.Add('     AND  C.ID  =*  A.ID                                     ');
               Sql.Add('     AND  D.ID  =*  A.ID                                     ');
               Sql.Add('     AND  R.ID  =*  A.OLD_ID                                 ');
               memo1.Text :=  Sql.Text;
               open;
       Finally
          GASPLHS.hide;
          GASPLHS.Free;
       end;
     end;


     if CDSet1.RecordCount < 1 then
     begin
          ShowMessage('해당 자료가 없습니다');
     end;
end;

procedure TGB6600S.DBGridEH1TitleClick(Column: TColumnEH);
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

procedure TGB6600S.CDSet1CalcFields(DataSet: TDataSet);
begin
  if DataSet.RecNo > 0 then
    DataSet.FieldByName('Ca_Serial').Value := DataSet.RecNo
  else
    DataSet.FieldByName('Ca_Serial').Value := DataSet.RecordCount + 1;
end;

procedure TGB6600S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
  MessageDlg('조회만 하실 수 있습니다.', mtInformation,[mbOK],0);
  Abort;
end;

procedure TGB6600S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if GBDMS.Lockup_Query.Active = True then GBDMS.Lockup_Query.Active := False;
end;

procedure TGB6600S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB6600S.BitBtn1Click(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then
    exit;

    CDSToExcel(CDSet1);
end;

end.
