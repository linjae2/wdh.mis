unit GA0600T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   StdCtrls, OleCtrls, printers, ExtCtrls, Grids, DBGrids, DBCtrls, Mask,
   Db, Buttons, ComCtrls, ADODB;

type
   TGA0600S = class(TForm)
      DS2: TDataSource;
      GB_1: TGroupBox;
      Label1: TLabel;
      Label5: TLabel;
      Label7: TLabel;
      Label10: TLabel;
      Label11: TLabel;
      Label19: TLabel;
      Label14: TLabel;
      Label6: TLabel;
      Bevel1: TBevel;
      dbed_NM: TDBEdit;
      dbed_SSN: TDBEdit;
      dbed_Lu_JOBTYPE_CD: TDBEdit;
      dbed_Lu_POSRK_CD: TDBEdit;
      dbed_Lu_JOB_CD: TDBEdit;
      dbed_IN_DTE: TDBEdit;
      dbed_Lu_DEPT_CD: TDBEdit;
      DBGrid1: TDBGrid;
      DSnm: TDataSource;
      Panel2: TPanel;
      PHOTO: TDBImage;
      Panel1: TPanel;
      bbt_close: TBitBtn;
      bbt_print: TBitBtn;
      bbt_input: TBitBtn;
      DSphoto: TDataSource;
      bbt_delete: TBitBtn;
      DTP1: TDateTimePicker;
      Label2: TLabel;
      DSphoto1: TDataSource;
      DS008: TDataSource;
      DSbt: TDataSource;
      GroupBox2: TGroupBox;
      DTP2: TDateTimePicker;
      RG_1: TRadioGroup;
      Edit1: TEdit;
      cbb_Dept: TComboBox;
      dblkcb_COST: TDBLookupComboBox;
      BitBtn2: TBitBtn;
      bbt_find: TBitBtn;
      DS1: TDataSource;
      Pnl_Progress: TPanel;
      PBar1: TProgressBar;
      StaticText1: TStaticText;
      BitBtn1: TBitBtn;
      dbed_Lu_COMP_NM: TDBEdit;
      BitBtn3: TBitBtn;
      PrinterSetupDialog1: TPrinterSetupDialog;
      DBLCBox005: TDBLookupComboBox;
      DBLCBox005Z: TDBLookupComboBox;
      CDSetphoto: TADOTable;
      CDSetphotoID: TStringField;
      CDSetphotoPHOTO: TBlobField;
      CDSetphotoEDIT_DTE: TStringField;
      CDSetphotoEDIT_ID: TStringField;
      CDSetnm: TADOQuery;
      CDSetnmLu_DEPT_CD: TStringField;
      CDSetnmLu_JOBTYPE_CD: TStringField;
      CDSetnmLu_POSRK_CD: TStringField;
      CDSetnmLu_JOB_CD: TStringField;
      CDSetnmLu_DUTY_CD1: TStringField;
      CDSetnmID: TStringField;
      CDSetnmNM: TStringField;
      CDSetnmENG_NM: TStringField;
      CDSetnmHANMUN_NM: TStringField;
      CDSetnmSSN: TStringField;
      CDSetnmJOBTYPE_CD: TStringField;
      CDSetnmPOSRK_CD: TStringField;
      CDSetnmDUTY_CD1: TStringField;
      CDSetnmJOB_CD: TStringField;
      CDSetnmDEPT_CD: TStringField;
      CDSetnmIN_DTE: TStringField;
      CDSetnmLu_ETC: TStringField;
      CDSetnmLu_CODNM2: TStringField;
      CDSetnmJOBTYPE_ENM: TStringField;
      CDSetnmDEPT_TEMP: TStringField;
      CDSetbt: TADOQuery;
      CDSetbtID: TStringField;
      CDSetbtNM: TStringField;
      CDSetbtENG_NM: TStringField;
      CDSetbtHANMUN_NM: TStringField;
      CDSetbtSSN: TStringField;
      CDSetbtJOBTYPE_CD: TStringField;
      CDSetbtDEPT_CD: TStringField;
      CDSetbtIN_DTE: TStringField;
      CDSetbtCOMP_NM: TStringField;
      CDSetbtLu_JOBTYPE_CD: TStringField;
      CDSetbtLu_DEPT_CD: TStringField;
      CDSetbtJOBTYPE_ENM: TStringField;
      CDSetbtDEPT_TEMP: TStringField;
      Image2: TImage;
      Image1: TImage;
      CDSetreport2: TADOQuery;
      CDSetreport2ID: TStringField;
      CDSetreport2NM: TStringField;
      CDSetreport2ENG_NM: TStringField;
      CDSetreport2HANMUN_NM: TStringField;
      CDSetreport2SSN: TStringField;
      CDSetreport2JOBTYPE_CD: TStringField;
      CDSetreport2DEPT_CD: TStringField;
      CDSetreport2IN_DTE: TStringField;
      CDSetreport2COMP_NM: TStringField;
      CDSetreport2Lu_DEPT_CD: TStringField;
      CDSetreport2JOBTYPE_ENM: TStringField;
      CDSetreport2DEPT_TEMP: TStringField;
      CDSet008: TADOQuery;
      CDSet008CCD: TStringField;
      CDSet008CODEGUBN: TStringField;
      CDSet008CODNAME: TStringField;
      CDSet008ETC: TStringField;
      CDSet008CODNM2: TStringField;
      CDSetphoto1: TADOTable;
      StringField1: TStringField;
      BlobField2: TBlobField;
      StringField5: TStringField;
      StringField6: TStringField;
      CDSetReport: TADOQuery;
      CDSetReportLu_DEPT_CD: TStringField;
      CDSetReportLu_DUTY_CD1: TStringField;
      CDSetReportCa_DUTY: TStringField;
      CDSetReportLu_ETC: TStringField;
      CDSetReportLu_CODNM2: TStringField;
      CDSetReportID: TStringField;
      CDSetReportNM: TStringField;
      CDSetReportENG_NM: TStringField;
      CDSetReportHANMUN_NM: TStringField;
      CDSetReportSSN: TStringField;
      CDSetReportJOBTYPE_CD: TStringField;
      CDSetReportPOSRK_CD: TStringField;
      CDSetReportDUTY_CD1: TStringField;
      CDSetReportJOB_CD: TStringField;
      CDSetReportDEPT_CD: TStringField;
      CDSetReportIN_DTE: TStringField;
      CDSetReportJOBTYPE_ENM: TStringField;
      CDSetReportDEPT_TEMP: TStringField;
      Label3: TLabel;
      Label4: TLabel;
      Label9: TLabel;
      CHK2: TCheckBox;
      ed_ID: TEdit;
      dbed_ID: TDBEdit;
      StatusBar1: TStatusBar;
      CheckBox1: TCheckBox;
      CDSetReportLu_JOBTYPE_CD: TStringField;
      CheckBox2: TCheckBox;
      CDSetReportLu_POSRK_CD: TStringField;
      CheckBox3: TCheckBox;
      StaticText2: TStaticText;
      DBGrid2: TDBGrid;
      CDSetreport2StringField2: TStringField;
      CDSetphoto2: TADOQuery;
      CDSetphoto2ID: TStringField;
      CDSetphoto2PHOTO: TBlobField;
      CDSetphoto2EDIT_DTE: TStringField;
      CDSetphoto2EDIT_ID: TStringField;
      CDSetbtPOSRK_CD: TStringField;
      CDSetreport2POSRK_CD: TStringField;
    DTP3: TDateTimePicker;
      procedure Button2Click(Sender: TObject);
      procedure ed_IDKeyPress(Sender: TObject; var Key: Char);
      procedure bbt_closeClick(Sender: TObject);
      procedure bbt_printClick(Sender: TObject);
      procedure bbt_inputClick(Sender: TObject);
      procedure CDSetReportCalcFields(DataSet: TDataSet);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_deleteClick(Sender: TObject);
      procedure RG_1Click(Sender: TObject);
      procedure dblkcb_COSTEnter(Sender: TObject);
      procedure cbb_DeptClick(Sender: TObject);
      procedure cbb_DeptExit(Sender: TObject);
      procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
      procedure bbt_findClick(Sender: TObject);
      procedure BitBtn2Click(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure DBGrid1DrawDataCell(Sender: TObject; const Rect: TRect;
         Field: TField; State: TGridDrawState);
      procedure DBGrid1DblClick(Sender: TObject);
      procedure BitBtn3Click(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure CheckBox2Click(Sender: TObject);
      procedure CheckBox3Click(Sender: TObject);

   private
      st_DeptCd: TStringList;
      Cnt: Integer;
      procedure gainsamtprint;
      procedure gainsabtprint;
      procedure DllInsaCardPrint_Insamt;
      procedure DllInsaCardPrint_Insabt;
      procedure CDSet_Potho_Open(ID: string);
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GA0600S: TGA0600S;

implementation

uses
   GADMCOT,
   mUtils
   ;

{$R *.DFM}

function CmOpen(sValue: string): boolean; stdcall; external '..\dll\cmobj10d.DLL';

function CmField(sValue, svalue2: string): boolean; stdcall; external '..\dll\cmobj10d.DLL';

function CmPrint(iValue: boolean): boolean; stdcall; external '..\dll\cmobj10d.DLL';

function CmClose(iValue: boolean): boolean; stdcall; external '..\dll\cmobj10d.DLL';

procedure TGA0600S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA0600S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   st_DeptCd.Destroy;
   GA0600S := nil;
   Action := CaFree;
end;

procedure TGA0600S.FormShow(Sender: TObject);
begin
   Cnt := 1;

   with GADMCOS do
   begin
      CDSet_Sysdate.Active := False;
      CDSet_Sysdate.Active := True;
      CDSet005.Active := False;
      CDSet005.Active := True;
      CDSet007.Active := False;
      CDSet007.Active := True;
      CDSet008.Active := False;
      CDSet008.Active := True;
      CDSet009.Active := False;
      CDSet009.Active := True;
      CDSet005Z.Active := False;
      CDSet005Z.Active := True;
      CDSet_dept.Active := False;
      CDSet_dept.Active := True;
      Lockup_Query.Active := False;
      Lockup_Query.Active := True;
   end;

   DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
   DTP3.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
   st_DeptCd := TStringList.Create;

   //----------------------------------------------------------------------
   // Description	: 공통부서테이블을 조회한다.(인사사용만)
   // Relational Table: CCDEPART
   //----------------------------------------------------------------------
   with GADMCOS.CDSet099 do
   begin
      First;
      while not Eof do
      begin
         cbb_Dept.Items.Add(FieldByName('CODNAME').AsString);
         st_DeptCd.Add(FieldByName('CCD').AsString);
         Next;
      end;
   end;

   CDSetnm.SQL.Text := ' SELECT '
      + '  ID,           '
      + '  NM,           '
      + '  ENG_NM,       '
      + '  JOBTYPE_ENM,  '
      + '  HANMUN_NM,    '
      + '  SSN,          '
      + '  JOBTYPE_CD,   '
      + '  POSRK_CD,     '
      + '  DUTY_CD1,     '
      + '  JOB_CD,       '
      + '  DEPT_CD,      '
      + '  IN_DTE,       '
      + '  SUBSTRING(EMAIL_ADDR,1,0) DEPT_TEMP '
      + 'FROM GAINSAMT WHERE ID = ''1''';
   CDSetnm.Open;

   //----------------------------------------------------------------------------
   //	RPC Name	: gaa_sel_GAINSABT0600					|
   //	Description	: 비직원테이블을 조회한다.				|
   //	Relational Table: GAINSAMT						|
   //----------------------------------------------------------------------------
   CDSetbt.SQL.Text := ' SELECT  '
      + '  ID,           '
      + '  NM,           '
      + '  ENG_NM,       '
      + '  JOBTYPE_ENM,  '
      + '  HANMUN_NM,    '
      + '  SSN,          '
      + '  JOBTYPE_CD,   '
      + '  POSRK_CD,     '
      + '  DEPT_CD,      '
      + '  IN_DTE,       '
      + '  COMP_NM,      '
      + '  SUBSTRING(EMAIL_ADDR,1,0) DEPT_TEMP '
      + ' FROM GAINSABT WHERE ID = ''1''';
   CDSetbt.Open;

   CDSetreport.SQL.Text := ' SELECT '
      + '  ID,           '
      + '  NM,           '
      + '  ENG_NM,       '
      + '  JOBTYPE_ENM,  '
      + '  HANMUN_NM,    '
      + '  SSN,          '
      + '  JOBTYPE_CD,   '
      + '  POSRK_CD,     '
      + '  DUTY_CD1,     '
      + '  JOB_CD,       '
      + '  DEPT_CD,      '
      + '  IN_DTE,       '
      + '  SUBSTRING(EMAIL_ADDR,1,0) DEPT_TEMP '
      + 'FROM GAINSAMT WHERE ID = ''1''';
   CDSetreport.Open;

   CDSetReport2.SQL.Text := 'SELECT  '
      + '  ID,           '
      + '  NM,           '
      + '  ENG_NM,       '
      + '  JOBTYPE_ENM,  '
      + '  HANMUN_NM,    '
      + '  SSN,          '
      + '  JOBTYPE_CD,   '
      + '  POSRK_CD,     '
      + '  DEPT_CD,      '
      + '  IN_DTE,       '
      + '  COMP_NM,      '
      + '  SUBSTRING(EMAIL_ADDR,1,0) DEPT_TEMP '
      + ' FROM GAINSABT WHERE ID = ''1''';
   CDSetReport2.Open;
end;

procedure TGA0600S.Button2Click(Sender: TObject);
begin
   Application.Terminate;
end;

procedure TGA0600S.ed_IDKeyPress(Sender: TObject; var Key: Char);
var
   sString: string;
begin
   if Key <> #13 then
      Exit;

   try
      Screen.Cursor := crSqlWait;
      //--------------------------------------------------------------------------
      //	RPC Name	: gaa_sel_GAPHOTOT01					|
      //	Description	: 인사사진정보테이블을 조회한다.			|
      //	Relational Table: GAPHOTOT						|
      //--------------------------------------------------------------------------
      //CDSetphoto.Active:= False;
      //CDSetphoto.Filter := 'ID = ''' + Trim(ed_ID.Text) + '''';
      //CDSetphoto.Active:= True;

      if RG_1.ItemIndex = 0 then
      begin
         //------------------------------------------------------------------------
         //	RPC Name	: gaa_sel_GAINSAMT0600					|
         //	Description	: 직원테이블을 조회한다.				|
         //	Relational Table: GAINSAMT						|
         //------------------------------------------------------------------------
         CDSetnm.SQL.Clear;
         CDSetnm.SQL.Text := 'SELECT '
            + '  ID,           '
            + '  NM,           '
            + '  ENG_NM,       '
            + '  JOBTYPE_ENM,  '
            + '  HANMUN_NM,    '
            + '  SSN,          '
            + '  JOBTYPE_CD,   '
            + '  POSRK_CD,     '
////2008.06.13 직책이 만료된 경우 나오지 않도록 하기 위한 조건 추가
//            + '  DUTY_CD1,     '
{            + ' (CASE POS_EDTE1 WHEN  NULL THEN  DUTY_CD1    '
            + '                 ELSE '''' END )  DUTY_CD1  , '
}
            + ' (CASE  WHEN ((POS_EDTE1 =  NULL) or(POS_EDTE1 = '''') or (POS_EDTE1 >= ''' + Trim(DateToStr2(DTP3.Date)) + ''' )) THEN  DUTY_CD1    '
            + '                 ELSE '''' END )  DUTY_CD1  , '
            + '  JOB_CD,       '
///2008.06.13 P0013김명진 교수님 경우 발령소속이 '33AO'이지만 직원증에는 원 소속과인 '12AO' 찍히도록 추가
//            + '  DEPT_CD,      '
            + ' (CASE ID WHEN ''P0013'' THEN ''12AO''      '
            + '          ELSE DEPT_CD END ) DEPT_CD,       '
            + '  IN_DTE,       '
            + '  SUBSTRING(EMAIL_ADDR,1,0) DEPT_TEMP '
            + ' FROM GAINSAMT  '
            + ' WHERE (ID LIKE ''' + Trim(ed_ID.Text) + '%'' '
            + '    OR NM LIKE ''' + Trim(ed_ID.Text) + '%'' )'
            + '    AND RET_DTE IS NULL ';

         CDSetnm.Open;

         if not CDSetnm.IsEmpty then
            bbt_inputClick(Sender)
         else
         begin
            Screen.Cursor := crDefault;
            ShowMessage('인사비직원정보에 등록된 사번이 아닙니다 !');
         end;
      end
      else
      begin
         //----------------------------------------------------------------------------
         //	RPC Name	: gaa_sel_GAINSABT0600					|
         //	Description	: 비직원테이블을 조회한다.				|
         //	Relational Table: GAINSAMT						|
         //----------------------------------------------------------------------------
         CDSetbt.SQL.Text := 'SELECT  '
            + '  ID,           '
            + '  NM,           '
            + '  ENG_NM,       '
            + '  JOBTYPE_ENM,  '
            + '  HANMUN_NM,    '
            + '  SSN,          '
            + '  JOBTYPE_CD,   '
            + '  DEPT_CD,      '
            + '  POSRK_CD,      '
            + '  IN_DTE,       '
            + '  COMP_NM,      '
            + '  SUBSTRING(EMAIL_ADDR,1,0) DEPT_TEMP '
            + ' FROM GAINSABT  '
            + ' WHERE (ID LIKE ''' + Trim(ed_ID.Text) + '%'' '
            + '    OR NM LIKE ''' + Trim(ed_ID.Text) + '%'' )';
         //+'    AND RET_DTE IS NULL ';

         CDSetbt.Open;

         if not CDSetbt.IsEmpty then
            bbt_inputClick(Sender)
         else
         begin
            Screen.Cursor := crDefault;
            ShowMessage('인사비직원정보에 등록된 사번이 아닙니다 !');
         end;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0600S.bbt_printClick(Sender: TObject);
begin
   if RG_1.ItemIndex = 0 then
   begin
      if CDSetReport.IsEmpty then
      begin
         ShowMessage('출력할 내용이 없습니다 !');
         Exit;
      end;

      if CheckBox1.Checked = False then
         gainsamtprint
      else
         DllInsaCardPrint_Insamt;
   end
   else
   begin
      if CDSetReport2.IsEmpty then
      begin
         ShowMessage('출력할 내용이 없습니다 !');
         Exit;
      end;

      //gainsabtprint;
      DllInsaCardPrint_Insabt;
   end;

   Inc(Cnt);
end;

procedure TGA0600S.DllInsaCardPrint_Insamt;
var
   CheckB, chk: Boolean;
   CPath, Imagepath, FileName: string;
   Hname1, Hname2, Hname3, Hname4, hname: string;
   sName, str1, str2, str3, sstring: string;
   nIdx: Integer;
begin
   CPath := GetCurrentDir();
   if CheckBox3.Checked = False then
      CheckB := CmOpen('..\cfg\CARD1.mgr')
   else
      CheckB := CmOpen('..\cfg\CARD2.mgr');
   if CheckB = False then
   begin
      ShowMessage('출력할 사원증 이미지 파일이 존재하지 않습니다.');
      Exit;
   end;
   Imagepath := CPath + '\image';
   if not DirectoryExists(Imagepath) then
   begin
      if not CreateDir(Imagepath) then
         raise Exception.Create('Cannot create ' + Imagepath);
   end;
   try
      Pnl_Progress.Visible := True;
      PBar1.Max := CDSetReport.RecordCount;
      PBar1.Position := 0;
      StaticText1.Repaint;
      CDSetReport.First;
      while not CDSetReport.Eof do
      begin
         FileName := '';
         if CheckBox3.Checked = False then
         begin
            Image1.Picture := nil;
            CDSet_Potho_Open(CDSetReport.FieldByName('ID').AsString);
            Image1.Picture.Assign(CDSetphoto2.FieldByName('PHOTO'));
            FileName := Imagepath + '\' + CDSetReport.FieldByName('ID').AsString + '.JPG';
            Image1.Picture.SaveToFile(FileName);

            CmField('IMAGE', FileName);
         end
         else
         begin
            // 이미지 인쇄시 CARD.MGR  파일이 존재하는 폴더에
            //  IMAGE  폴더가 있어야 하며 그곳에 이미지 파일이  위치해야
            //  CMFIELD('IMAGE',EDIT4.TEXT);  에서 전송된 이미지가 인쇄됨.
            //  예 )  CMFIELD('IMAGE',"사진.JPG")
            if pos('　', CDSetReport.fieldbyname('NM').asstring) > 0 then
            begin
               nIdx := pos('　', CDSetReport.fieldbyname('NM').asstring);
               hname := Copy(CDSetReport.fieldbyname('NM').asstring, 1, nIdx - 1);
            end
            else
               hname := CDSetReport.fieldbyname('NM').asstring;

            hname1 := copy(hname, 1, 2);
            hname2 := copy(hname, 3, 2);
            hname1 := hname1 + ' ' + hname2;

            hname3 := copy(hname, 5, 2);
            if length(hname3) > 0 then
               hname1 := hname1 + ' ' + hname3;

            hname4 := copy(hname, 7, 2);
            if length(hname4) > 0 then
               hname1 := hname1 + ' ' + hname4;

            showmessage(hname1);
            CmField('NAME', hname1);

            str2 := '';
            str1 := Trim(CDSetReport.FieldByName('ENG_NM').AsString);
            str2 := Copy(str1, 1, 1) + '. ';
            chk := False;
            while not Chk do
            begin
               str1 := Trim(Copy(str1, Pos(' ', str1), Length(str1)));
               str3 := Trim(Copy(str1, Pos(' ', str1), Length(str1)));

               if Pos(' ', str3) > 0 then
               begin
                  str2 := str2 + Copy(str1, 1, 1) + '. ';
               end
               else
               begin
                  if str1 <> str3 then
                  begin
                     str2 := str2 + Trim(Copy(str1, 1, 1)) + '. ';
                  end;
                  str2 := str2 + ' ' + str3;
                  Chk := True;
               end;
            end;

            sName := '';
            if Length(CDSetReport.FieldByName('Jobtype_ENM').AsString) > 0 then
            begin
               sName := ' ,' + CDSetReport.FieldByName('Jobtype_ENM').AsString;
            end
            else
            begin
               if (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '10') or
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '11') or
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '12') or
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '13') or
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '14') or
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '15') or
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '17') or
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '91') then
               begin
//                  if (CDSetReport.FieldByName('ID').AsString = 'F0035') then
                 // 2008-02-29 F0035 현홍근 전임의 M.D 가 아니라 D.D.S 로 찍히게 해달라 .. 교육연구실 정창우 요청.
//                      sName := ', D.D.S.'
//                  else
                      sName := ', M.D.'; // Doctor of Medicine, Medical Doctor
               end
               else if CDSetReport.FieldByName('JOBTYPE_CD').AsString = '92' then
               begin
                  if not ((CDSetReport.FieldByName('POSRK_CD').AsString = '101') or
                     (CDSetReport.FieldByName('POSRK_CD').AsString = '102') or
                     (CDSetReport.FieldByName('POSRK_CD').AsString = '103') or
                     (CDSetReport.FieldByName('POSRK_CD').AsString = '95') or
                     (CDSetReport.FieldByName('POSRK_CD').AsString = '96')) then
                     sName := ', M.D.'
                  else if (CDSetReport.FieldByName('POSRK_CD').AsString = '95') or
                     (CDSetReport.FieldByName('POSRK_CD').AsString = '96') then
                     sName := ', RPh'
                  else if (CDSetReport.FieldByName('POSRK_CD').AsString = '101') or
                     (CDSetReport.FieldByName('POSRK_CD').AsString = '102') or
                     (CDSetReport.FieldByName('POSRK_CD').AsString = '103') then
                     sName := ', M.A.';
               end
               else if (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '20') or  // 겸직교수
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '23') or       // 임상교수
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '21') or       // 기초교수
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '22') or       // 외래교수
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '16') or       // 전공의
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '96') or       // 전공의(군위탁)
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '97') or       // 전임의
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '93') then     // 무급전임의
                  // 2008-03-04 전임의(무급전임의 포함)의 경우는 무조건 D.D.S. 로 찍어달라...총무과 및 교육연구부 협의후 결정.
               begin
                  sName := ', D.D.S.'; // Doctor of Dental Surgery
               end
               else if (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '24')  then  //촉탁 교수....
               begin
                  sName := ', D.S.';  // Dental Surgery
               end
               else if (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '33') or
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '73') then
               begin
                  sName := ', RPh';
               end
               else if (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '32') or
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '72') then
               begin
                  sName := ', RN';
               end;
            end;
            //2006-05-08 인사과 요청..(2007-01-24 인사계 재요청 마취과 교수들만 M.D.로 찍을수 있도록..)
           // if (CDSetReport.FieldByName('DEPT_CD').AsString = '13CA') and (Copy(Trim(ed_ID.Text),1,1) = 'P') then // 마취과...

////2008.07.14 복지계 최은영선생님 요청 시스템 개선 요청서
              if (CDSetReport.FieldByName('DEPT_CD').AsString = '13CA') and            //마취과...
                 ((CDSetReport.FieldByName('JOBTYPE_CD').AsString = '97') or           //전임의
                  (COPY(CDSetReport.FieldByName('JOBTYPE_CD').AsString,1,1) = '2')) then // 교수(촉탁포함)
                   sName := ', M.D.';

            showmessage(str2 + sName);
            CmField('ENAME', str2 + sName);

            sstring := '';
            if CheckBox2.Checked = True then
               sstring := CDSetReport.FieldByName('LU_JOBTYPE_CD').AsString
            else
               sstring := CDSetReport.FieldByName('LU_POSRK_CD').AsString;

            if (CDSetReport.FieldByName('DEPT_CD').AsString = '23AO') then
            begin
               if CDSetReport.FieldByName('JOBTYPE_CD').AsString = '31' then
               begin
                  if Length(CDSetReport.FieldByName('DUTY_CD1').AsString) > 0 then
                     hname1 := CDSetReport.FieldByName('Lu_DUTY_CD1').AsString
                  else
                     hname1 := CDSetReport.FieldByName('Lu_DEPT_CD').AsString;
               end
               else if CDSetReport.FieldByName('POSRK_CD').AsString = '95' then
                  hname1 := '레지던트약사'
               else if CDSetReport.FieldByName('POSRK_CD').AsString = '96' then
                  hname1 := '인 턴 약 사'
               else
                  hname1 := '치 과 의 사';

               showmessage(hname1);
               CmField('DEPT1', hname1);

            end
            else
            begin
               if ((Length(Trim(CDSetReport.FieldByName('DUTY_CD1').AsString)) > 0) and (CheckBox2.Checked = True)) then
               begin
                  if (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '20') or
                     (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '21') or
                     (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '22') or
                     (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '23') then
                  begin
{
                     if CDSetReport.FieldByName('ID').AsString <> '00690' then
                        hname1 := CDSetReport.FieldByName('Lu_DEPT_CD').AsString + ' 교수'
                     else if CDSetReport.FieldByName('ID').AsString = '00690' then
                        hname1 := CDSetReport.FieldByName('Lu_DUTY_CD1').AsString;
}
                     // 2007-06-29 최진호 계장님 요청 : 겸직교수의 경우 보직이 있는사람들은 보직을 출력시킬것(보직이 없으면 => 부서명 + 교수)
                     if CDSetReport.FieldByName('Lu_DUTY_CD1').AsString <> '' then
                        hname1 := CDSetReport.FieldByName('Lu_DUTY_CD1').AsString
                     else
                        hname1 := CDSetReport.FieldByName('Lu_DEPT_CD').AsString + ' 교수';
                  end
                     //hname1 := CDSetReport.FieldByName('Lu_DEPT_CD').AsString + ' ' + sstring
                  else
                     hname1 := CDSetReport.FieldByName('Lu_DUTY_CD1').AsString;
                  //hname1 := CDSetReport.FieldByName('Lu_DEPT_CD').AsString + ' ' + CDSetReport.FieldByName('Lu_DUTY_CD1').AsString;
                  showmessage(hname1);
                  CmField('DEPT1', hname1);
                  //CmField('DEPT1',CDSetReport.FieldByName('Lu_CODNM2').AsString);
               end
               else
               begin
                  if (CDSetReport.FieldByName('DEPT_CD').AsString = '23AO') or
                     (CDSetReport.FieldByName('DEPT_CD').AsString = 'CRE') or
                     (CDSetReport.FieldByName('DEPT_CD').AsString = 'CRC') or
                     (CDSetReport.FieldByName('DEPT_CD').AsString = 'CRP') then
                     hname1 := '임상의학연구소'
                  else
                     hname1 := CDSetReport.FieldByName('Lu_DEPT_CD').AsString;

                  // 교수
                  if (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '20') or
                     (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '21') or
                     (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '22') or
                     (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '23') then
                  begin
                     if CDSetReport.FieldByName('ID').AsString = 'P0045' then
                     // 2008-03-11 마취과 김현정 교수 : 부교수로 직원증을 발급해달라는 요청에 의해 예외처리....
                     begin
                        hname1 := hname1 + ' 부교수';
                     end
                     else
                     begin
                        hname1 := hname1 + ' 교 수';
                     end;
                  end
                        //hname1 := hname1 + ' ' + sstring
                  else if (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '24') then
                      hname1 := hname1 + ' 임상교수'
                  else if (CDSetReport.FieldByName('JOBTYPE_CD').AsString = 'Z06') then
                     hname1 := '의과대학 의학과'
                  else if (CDSetReport.FieldByName('JOBTYPE_CD').AsString = 'Z07') then
                     hname1 := '치과대학 치의학과'
                  else if (CDSetReport.FieldByName('JOBTYPE_CD').AsString = 'Z11') then
                     hname1 := '간호대학 간호학과'
                  else if ((CDSetReport.FieldByName('JOBTYPE_CD').AsString = '93') or
                           (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '97') ) then
                     hname1 := hname1 + ' 임상강사'
                  else if (CDSetReport.FieldByName('POSRK_CD').AsString = '25') then
                     hname1 := '치 과 의 사 '
                  else
                  begin
                     if Length(hname1) < 9 then
                     begin
                        hname1 := copy(cdsetreport.fieldbyname('Lu_DEPT_CD').asstring, 1, 2);
                        hname2 := copy(cdsetreport.fieldbyname('Lu_DEPT_CD').asstring, 3, 2);
                        hname1 := hname1 + ' ' + hname2;

                        hname3 := copy(cdsetreport.fieldbyname('Lu_DEPT_CD').asstring, 5, 2);
                        if length(hname3) > 0 then
                           hname1 := hname1 + ' ' + hname3;

                        hname4 := copy(cdsetreport.fieldbyname('Lu_DEPT_CD').asstring, 7, 2);
                        if length(hname4) > 0 then
                           hname1 := hname1 + ' ' + hname4;
                     end;
                  end;
                  showmessage(hname1);
                  CmField('DEPT1', hname1);
               end;
            end;
         end;
         //CmField('DEPT2',Trim(CDSetReport.FieldByName('Lu_ETC').AsString) + ' . ' + CDSetReport.FieldByName('DEPT_CD').AsString);
         CmPrint(false);
         PBar1.Position := PBar1.Position + 1;
         CDSetReport.Next;
      end;
   finally
      Pnl_Progress.Visible := False;
   end;
   CmClose(false);

   if DirectoryExists(Imagepath) then
   begin
      MinDeleteFile(Imagepath, True);
   end;
end;

procedure TGA0600S.CDSet_Potho_Open(ID: string);
begin
   with CDSetphoto2 do
   begin
      Sql.Clear;
      Sql.Add('SELECT * FROM GAPHOTOT');
      Sql.Add(' WHERE ID = ' + '''' + Trim(ID) + ''' ');
      Open;
   end;
end;

procedure TGA0600S.DllInsaCardPrint_Insabt;
var
   CheckB, chk: Boolean;
   CPath, Imagepath, FileName: string;
   Hname1, Hname2, Hname3, Hname4, hname: string;
   sName, str1, str2, str3: string;
   nIdx: Integer;
begin
   CPath := GetCurrentDir();
   CheckB := False;
   if CheckBox3.Checked = False then
      CheckB := CmOpen('..\cfg\CARD1.mgr')
   else
      CheckB := CmOpen('..\cfg\CARD2.mgr');
   if CheckB = False then
   begin
      ShowMessage('출력할 사원증 이미지 파일이 존재하지 않습니다.');
      Exit;
   end;
   Imagepath := CPath + '\image';
   if not DirectoryExists(Imagepath) then
   begin
      if not CreateDir(Imagepath) then
         raise Exception.Create('Cannot create ' + Imagepath);
   end;

   try
      Pnl_Progress.Visible := True;
      PBar1.Max := CDSetReport2.RecordCount;
      PBar1.Position := 0;
      StaticText1.Repaint;
      CDSetReport2.First;
      while not CDSetReport2.Eof do
      begin

         if CheckBox3.Checked = False then
         begin
            Image1.Picture := nil;
            (*
                        CDSetphoto1.Active:= False;
                        CDSetphoto1.Filter := 'ID = ''' + CDSetReport2.FieldByName('ID').AsString + '''';
                        CDSetphoto1.Active:= True;
            *)

            Image1.Picture.Assign(CDSetphoto2.FieldByName('PHOTO'));
            FileName := Imagepath + '\' + CDSetReport2.FieldByName('ID').AsString + '.JPG';
            Image1.Picture.SaveToFile(FileName);

            CmField('IMAGE', FileName);
         end
         else
         begin
            // 이미지 인쇄시 CARD.MGR  파일이 존재하는 폴더에
           //  IMAGE  폴더가 있어야 하며 그곳에 이미지 파일이  위치해야
           //  CMFIELD('IMAGE',EDIT4.TEXT);  에서 전송된 이미지가 인쇄됨.
           //  예 )  CMFIELD('IMAGE',"사진.JPG")
            if pos('　', CDSetReport2.fieldbyname('NM').asstring) > 0 then
            begin
               nIdx := pos('　', CDSetReport2.fieldbyname('NM').asstring);
               hname := Copy(CDSetReport2.fieldbyname('NM').asstring, 1, nIdx - 1);
            end
            else
               hname := CDSetReport2.fieldbyname('NM').asstring;

            hname1 := copy(hname, 1, 2);
            hname2 := copy(hname, 3, 2);
            hname1 := hname1 + ' ' + hname2;

            hname3 := copy(hname, 5, 2);
            if length(hname3) > 0 then
               hname1 := hname1 + ' ' + hname3;

            hname4 := copy(hname, 7, 2);
            if length(hname4) > 0 then
               hname1 := hname1 + ' ' + hname4;

            showmessage(hname1);
            CmField('NAME', hname1);

            str1 := Trim(CDSetReport2.FieldByName('ENG_NM').AsString);
            str2 := Copy(str1, 1, 1) + '. ';
            chk := False;
            while not Chk do
            begin
               str1 := Trim(Copy(str1, Pos(' ', str1), Length(str1)));
               str3 := Trim(Copy(str1, Pos(' ', str1), Length(str1)));

               if Pos(' ', str3) > 0 then
               begin
                  str2 := str2 + Copy(str1, 1, 1) + '. ';
               end
               else
               begin
                  if str1 <> str3 then
                  begin
                     str2 := str2 + Trim(Copy(str1, 1, 1)) + '. ';
                  end;
                  str2 := str2 + ' ' + str3;
                  Chk := True;
               end;
            end;

            showmessage(str2);
            CmField('ENAME', str2);

            (*        if Length(CDSetReport2.FieldByName('DEPT_TEMP').AsString) > 0 then
                    begin
                      hname1 := CDSetReport2.FieldByName('DEPT_TEMP').AsString;
                      if Length(hname1) < 9 then
                      begin
                        hname1 := copy(CDSetreport2.fieldbyname('DEPT_TEMP').asstring,1,2);
                        hname2 := copy(CDSetreport2.fieldbyname('DEPT_TEMP').asstring,3,2);
                        hname1 := hname1+' '+hname2;

                        hname3 := copy(CDSetreport2.fieldbyname('DEPT_TEMP').asstring,5,2);
                        if length(hname3) > 0 then
                          hname1 := hname1+ ' '+hname3;

                        hname4 := copy(CDSetreport2.fieldbyname('DEPT_TEMP').asstring,7,2);
                        if length(hname4) > 0 then
                          hname1 := hname1+ ' '+hname4;
                      end;

                      CmField('DEPT1',hname1);
                    end
                    else
            *)
            if (Trim(CDSetreport2.FieldByName('COMP_NM').AsString) > '') and
               (Trim(CDSetReport2.FieldByName('JOBTYPE_CD').AsString) <> 'Z01') then
            begin
               hname1 := CDSetreport2.FieldByName('COMP_NM').AsString;
               if Length(hname1) < 9 then
               begin
                  hname1 := copy(CDSetreport2.fieldbyname('COMP_NM').asstring, 1, 2);
                  hname2 := copy(CDSetreport2.fieldbyname('COMP_NM').asstring, 3, 2);
                  hname1 := hname1 + ' ' + hname2;

                  hname3 := copy(CDSetreport2.fieldbyname('COMP_NM').asstring, 5, 2);
                  if length(hname3) > 0 then
                     hname1 := hname1 + ' ' + hname3;

                  hname4 := copy(CDSetreport2.fieldbyname('COMP_NM').asstring, 7, 2);
                  if length(hname4) > 0 then
                     hname1 := hname1 + ' ' + hname4;
               end;
               showmessage(hname1);
               CmField('DEPT1', hname1);
            end
            else
            begin
               if CheckBox2.Checked = False then
               begin
                  if (CDSetReport2.FieldByName('JOBTYPE_CD').AsString = 'Z06') then
                     hname1 := '의과대학 의학과'
                  else if (CDSetReport2.FieldByName('JOBTYPE_CD').AsString = 'Z07') then
                  begin
                     if (CDSetReport2.FieldByName('POSRK_CD').AsString = '991') then
                        hname1 := '치과대학 치의학과'
                     else
                        hname1 := '▶ 치과대학 치의학과 ◀'
                  end
                  else if (CDSetReport2.FieldByName('JOBTYPE_CD').AsString = 'Z11') then
                     hname1 := '간호대학 간호학과'
                  else
                     hname1 := CDSetreport2.FieldByName('Lu_DEPT_CD').AsString;

                  if Length(hname1) < 9 then
                  begin
                     hname1 := copy(CDSetreport2.fieldbyname('Lu_DEPT_CD').asstring, 1, 2);
                     hname2 := copy(CDSetreport2.fieldbyname('Lu_DEPT_CD').asstring, 3, 2);
                     hname1 := hname1 + ' ' + hname2;

                     hname3 := copy(CDSetreport2.fieldbyname('Lu_DEPT_CD').asstring, 5, 2);
                     if length(hname3) > 0 then
                        hname1 := hname1 + ' ' + hname3;

                     hname4 := copy(CDSetreport2.fieldbyname('Lu_DEPT_CD').asstring, 7, 2);
                     if length(hname4) > 0 then
                        hname1 := hname1 + ' ' + hname4;
                  end
               end
               else
               begin
                  if (CDSetReport2.FieldByName('JOBTYPE_CD').AsString = 'Z07') then
                  begin
                     if (CDSetReport2.FieldByName('POSRK_CD').AsString = '991') then
                        hname1 := '치과대학 치의학과'
                     else
                        hname1 := '▶ 치과대학 치의학과 ◀';
                  end
                  else
                     hname1 := CDSetreport2.fieldbyname('Lu_JOBTYPE_CD').asstring;
               end;

               showmessage(hname1);
               CmField('DEPT1', hname1);
            end;
         end;
         //CmField('DEPT1',CDSetReport2.FieldByName('Lu_DEPT_CD').AsString);
         //CmField('DEPT2',Trim(CDSetReport2.FieldByName('COMP_NM').AsString) + '.' + CDSetReport2.FieldByName('DEPT_CD').AsString);

         CmPrint(false);

         PBar1.Position := PBar1.Position + 1;
         CDSetReport2.Next;
      end;
   finally
      Pnl_Progress.Visible := False;
   end;
   CmClose(false);
   if DirectoryExists(Imagepath) then
   begin
      MinDeleteFile(Imagepath, True);
   end;
end;

procedure TGA0600S.gainsamtprint;
var
   Rect: TRect;
   Hname1: string;
   Hname2: string;
   Hname3: string;
   Hname4: string;
   Ename: string;
   hname: string;
   nIdx, nTop, TW: integer;
   sName, str1, str2, str3: string;
   chk: Boolean;
begin
   with Printer do
   begin
      orientation := poPortrait;
      title := 'ID카드';

      BeginDoc;

      try
         Pnl_Progress.Visible := True;
         sysDelay(1);
         PBar1.Max := CDSetreport.RecordCount;
         PBar1.Position := 0;

         CDSetReport.First;
         while not CDSetReport.Eof do
         begin

            Image1.Picture := nil;
            (*
                    CDSetphoto1.Active:= False;
                    CDSetphoto1.Filter := 'ID = ''' + CDSetReport.FieldByName('ID').AsString + '''';
                    CDSetphoto1.Active:= True;
            *)
            Image1.Picture.Assign(CDSetphoto2.FieldByName('PHOTO'));

            (*        Rect.Top := 100;
                    Rect.Left := 120;
                    Rect.Right := 510 ;
                    Rect.Bottom := 550;
                    Canvas.Rectangle(120,100,510,550);

                    Rect.Top := 100;
                    Rect.Left := 120;
                    Rect.Right := 510 ;
                    Rect.Bottom := 550;
                    Canvas.StretchDraw(Rect, Image1.Picture.Graphic);
            *)
            Rect.Top := 400;
            Rect.Left := 200;
            Rect.Right := 500;
            Rect.Bottom := 750;
            Canvas.Rectangle(400, 200, 500, 750);

            Rect.Top := 400;
            Rect.Left := 200;
            Rect.Right := 50;
            Rect.Bottom := 750;
            Canvas.StretchDraw(Rect, Image1.Picture.Graphic);

            //canvas.font.name := 'Track 1 - Magnetic stripe'  ;
            //canvas.font.size := 4;
            //canvas.TextOut (100,100,CDSetReport.FieldByName('ID').AsString) ;

            // 임시부서가 입력된 사람
            if Length(CDSetReport.FieldByName('DEPT_TEMP').AsString) > 0 then
            begin
               canvas.Font.Name := '굴림체';
               canvas.Font.Style := [fsBold];
               canvas.Font.Size := 16;
               (*
                         Rect.Left := 0;
                         Rect.Top := 770;
                         Rect.Right:= 640;
                         Rect.Bottom := 670;
               *)
               Rect.Left := 0;
               Rect.Top := 770;
               Rect.Right := 640;
               Rect.Bottom := 850;
               Canvas.FillRect(Rect);
               hname1 := CDSetReport.FieldByName('DEPT_TEMP').AsString;
               if Length(hname1) < 9 then
               begin
                  hname1 := copy(cdsetreport.fieldbyname('DEPT_TEMP').asstring, 1, 2);
                  hname2 := copy(cdsetreport.fieldbyname('DEPT_TEMP').asstring, 3, 2);
                  hname1 := hname1 + ' ' + hname2;

                  hname3 := copy(cdsetreport.fieldbyname('DEPT_TEMP').asstring, 5, 2);
                  if length(hname3) > 0 then
                     hname1 := hname1 + ' ' + hname3;

                  hname4 := copy(cdsetreport.fieldbyname('DEPT_TEMP').asstring, 7, 2);
                  if length(hname4) > 0 then
                     hname1 := hname1 + ' ' + hname4;
               end;
               TW := Canvas.TextWidth(hname1);

               Canvas.TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, hname1);
               nTop := 850;
            end
               // 부서가 교육연구부인사람
            else if (CDSetReport.FieldByName('DEPT_CD').AsString = 'RTO') then
               //   (CDSetReport.FieldByName('POSRK_CD').AsString = '25') then
            begin
               canvas.Font.Name := '굴림체';
               canvas.Font.Style := [fsBold];
               canvas.Font.Size := 16;

               Rect.Left := 0;
               Rect.Top := 770;
               Rect.Right := 640;
               Rect.Bottom := 800;
               Canvas.FillRect(Rect);

               if CDSetReport.FieldByName('POSRK_CD').AsString = '95' then
                  hname1 := '레지던트약사'
               else if CDSetReport.FieldByName('POSRK_CD').AsString = '96' then
                  hname1 := '인 턴 약 사'
               else
                  hname1 := '의  사';

               TW := Canvas.TextWidth(hname1);

               Canvas.TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, hname1);
               nTop := 790;
            end
            else
            begin
               if Length(CDSetReport.FieldByName('DUTY_CD1').AsString) > 0 then
               begin
                  canvas.Font.Name := '굴림체';
                  canvas.Font.Style := [fsBold];

                  if Length(CDSetReport.FieldByName('Lu_ETC').AsString) <= 8 then
                     canvas.Font.Size := 16
                  else
                     canvas.Font.Size := 12;

                  Rect.Left := 0;
                  Rect.Top := 770;
                  Rect.Right := 640;
                  Rect.Bottom := 800;
                  Canvas.FillRect(Rect);
                  TW := Canvas.TextWidth(CDSetReport.FieldByName('Lu_ETC').AsString);

                  Canvas.TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2,
                     CDSetReport.FieldByName('Lu_ETC').AsString);

                  Rect.Left := 0;
                  Rect.Top := 770;
                  Rect.Right := 640;
                  Rect.Bottom := 800;
                  Canvas.FillRect(Rect);
                  TW := Canvas.TextWidth(CDSetReport.FieldByName('Lu_CODNM2').AsString);

                  Canvas.TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2,
                     CDSetReport.FieldByName('Lu_CODNM2').AsString);
                  nTop := 790;
               end
               else
               begin
                  canvas.Font.Name := '굴림체';
                  canvas.Font.Style := [fsBold];
                  canvas.Font.Size := 16;

                  Rect.Left := 0;
                  Rect.Top := 770;
                  Rect.Right := 640;
                  Rect.Bottom := 800;
                  Canvas.FillRect(Rect);

                  if (CDSetReport.FieldByName('DEPT_CD').AsString = 'CRP4') or
                     (CDSetReport.FieldByName('DEPT_CD').AsString = 'CRE') or
                     (CDSetReport.FieldByName('DEPT_CD').AsString = 'CRC') or
                     (CDSetReport.FieldByName('DEPT_CD').AsString = 'CRP') then
                     hname1 := '임상의학연구소'
                  else
                     hname1 := CDSetReport.FieldByName('Lu_DEPT_CD').AsString;

                  // 교수
                  if (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '10') or
                     (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '13') or
                     (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '20') or
                     (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '23') then
                     hname1 := hname1 + ' 교수'
                  else if (CDSetReport.FieldByName('JOBTYPE_CD').AsString = 'Z06') then
                     hname1 := '의과대학 의학과'
                  else if (CDSetReport.FieldByName('JOBTYPE_CD').AsString = 'Z07') then
                     hname1 := '치과대학 치의학과'
                  else if (CDSetReport.FieldByName('JOBTYPE_CD').AsString = 'Z11') then
                     hname1 := '간호대학 간호학과'
                  else
                  begin
                     if Length(hname1) < 9 then
                     begin
                        hname1 := copy(cdsetreport.fieldbyname('Lu_DEPT_CD').asstring, 1, 2);
                        hname2 := copy(cdsetreport.fieldbyname('Lu_DEPT_CD').asstring, 3, 2);
                        hname1 := hname1 + ' ' + hname2;

                        hname3 := copy(cdsetreport.fieldbyname('Lu_DEPT_CD').asstring, 5, 2);
                        if length(hname3) > 0 then
                           hname1 := hname1 + ' ' + hname3;

                        hname4 := copy(cdsetreport.fieldbyname('Lu_DEPT_CD').asstring, 7, 2);
                        if length(hname4) > 0 then
                           hname1 := hname1 + ' ' + hname4;
                     end;
                  end;

                  TW := Canvas.TextWidth(hname1);

                  Canvas.TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, hname1);
                  nTop := 800;
               end;
            end;

            if pos('　', cdsetreport.fieldbyname('nm').asstring) > 0 then
            begin
               nIdx := pos('　', cdsetreport.fieldbyname('nm').asstring);
               hname := Copy(cdsetreport.fieldbyname('nm').asstring, 1, nIdx - 1);
            end
            else
               hname := cdsetreport.fieldbyname('nm').asstring;

            hname1 := copy(hname, 1, 2);
            hname2 := copy(hname, 3, 2);
            hname1 := hname1 + ' ' + hname2;

            hname3 := copy(hname, 5, 2);
            if length(hname3) > 0 then
               hname1 := hname1 + ' ' + hname3;

            hname4 := copy(hname, 7, 2);
            if length(hname4) > 0 then
               hname1 := hname1 + ' ' + hname4;

            canvas.Font.Name := '휴먼명조';
            canvas.Font.Style := [fsBold];

            if nTop <> 710 then
               canvas.Font.Size := 22
            else
               canvas.Font.Size := 20;

            Rect.Left := 0;
            Rect.Top := nTop; //670;
            Rect.Right := 640;
            Rect.Bottom := nTop + 100;
            Canvas.FillRect(Rect);
            TW := Canvas.TextWidth(hname1);

            Canvas.TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, hname1);

            canvas.Font.Name := 'Times New Roman';
            canvas.Font.Style := [fsBold];
            canvas.Font.Size := 12;

            str1 := Trim(CDSetReport.FieldByName('ENG_NM').AsString);
            str2 := Copy(str1, 1, 1) + '. ';
            chk := False;
            while not Chk do
            begin
               str1 := Trim(Copy(str1, Pos(' ', str1), Length(str1)));
               str3 := Trim(Copy(str1, Pos(' ', str1), Length(str1)));

               if Pos(' ', str3) > 0 then
               begin
                  str2 := str2 + Copy(str1, 1, 1) + '. ';
               end
               else
               begin
                  if str1 <> str3 then
                  begin
                     str2 := str2 + Trim(Copy(str1, 1, 1)) + '. ';
                  end;
                  str2 := str2 + ' ' + str3;
                  Chk := True;
               end;
            end;

            sName := '';
            if Length(CDSetReport.FieldByName('Jobtype_ENM').AsString) > 0 then
            begin
               sName := ' ,' + CDSetReport.FieldByName('Jobtype_ENM').AsString;
            end
            else
            begin
               if (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '10') or
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '11') or
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '12') or
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '13') or
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '14') or
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '15') or
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '17') or
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '91') then
               begin
                  sName := ', M.D.';
               end
               else if CDSetReport.FieldByName('JOBTYPE_CD').AsString = '92' then
               begin
                  if not ((CDSetReport.FieldByName('POSRK_CD').AsString = '101') or
                     (CDSetReport.FieldByName('POSRK_CD').AsString = '102') or
                     (CDSetReport.FieldByName('POSRK_CD').AsString = '103') or
                     (CDSetReport.FieldByName('POSRK_CD').AsString = '95') or
                     (CDSetReport.FieldByName('POSRK_CD').AsString = '96')) then
                     sName := ', M.D.'
                  else if (CDSetReport.FieldByName('POSRK_CD').AsString = '95') or
                     (CDSetReport.FieldByName('POSRK_CD').AsString = '96') then
                     sName := ', RPh'
                  else if (CDSetReport.FieldByName('POSRK_CD').AsString = '101') or
                     (CDSetReport.FieldByName('POSRK_CD').AsString = '102') or
                     (CDSetReport.FieldByName('POSRK_CD').AsString = '103') then
                     sName := ', M.A.';
               end
               else if (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '20') or
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '23') or
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '21') or
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '22') or
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '16') or
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '96') then
               begin
                  sName := ', D.D.S.';
               end
               else if (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '33') or
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '73') then
               begin
                  sName := ', RPh';
               end
               else if (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '32') or
                  (CDSetReport.FieldByName('JOBTYPE_CD').AsString = '72') then
               begin
                  sName := ', RN';
               end;
            end;

            Rect.Left := 0;
            Rect.Top := 950;
            Rect.Right := 640;
            Rect.Bottom := 1050;
            Canvas.FillRect(Rect);
            TW := Canvas.TextWidth(str2 + sName);

            Canvas.TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, str2 + sName);

            NewPage;
            (*
                    canvas.Font.Name:= '굴림체' ;
                    canvas.Font.Size:= 10 ;
                    canvas.textout (380,400,hname1);

                    canvas.Font.Name:= '굴림체' ;
                    canvas.Font.Size:= 10 ;
                    canvas.textout (380,450,CDSetReport.FieldByName('ID').AsString);

                    canvas.Font.Name:= '굴림체' ;
                    canvas.Font.Size:= 10 ;
                    canvas.textout (380,500,Copy(CDSetReport.FieldByName('SSN').AsString,1,6));

                    canvas.Font.Name:= '굴림체' ;
                    canvas.Font.Size:= 10 ;
                    canvas.textout (400,550,'-'+Copy(CDSetReport.FieldByName('SSN').AsString,7,7));

                    canvas.font.name:='굴림체';
                    canvas.font.size:=10;
                    canvas.Font.Style := [fsBold];

                    canvas.textout(300,650,Copy(DateToStr2(DTP1.Date),1,4)+'.'+
                                           Copy(DateToStr2(DTP1.Date),5,2)+'.'+
                                           Copy(DateToStr2(DTP1.Date),7,2)+'.');
            *)
            PBar1.Position := PBar1.Position + 1;
            CDSetReport.Next;

            if not CDSetReport.Eof then
               NewPage;
         end;
         EndDoc;
      finally
         Pnl_Progress.Visible := False;
      end;
   end;
end;

procedure TGA0600S.gainsabtprint;
var
   Rect: TRect;
   Hname1: string;
   Hname2: string;
   Hname3: string;
   Hname4: string;
   Ename: string;
   hname: string;
   nIdx, nTop, TW: integer;
   sName, str1, str2, str3: string;
   chk: Boolean;
begin
   with Printer do
   begin
      orientation := poPortrait;
      title := 'ID카드';
      BeginDoc;

      try
         Pnl_Progress.Visible := True;
         sysDelay(1);
         PBar1.Max := CDSetreport2.RecordCount;
         PBar1.Position := 0;

         CDSetreport2.First;
         while not CDSetReport2.Eof do
         begin
            Image1.Picture := nil;
            (*
                    CDSetphoto1.Active:= False;
                    CDSetphoto1.Filter := 'ID = ''' + CDSetreport2.FieldByName('ID').AsString + '''';
                    CDSetphoto1.Active:= True;
            *)
            Image1.Picture.Assign(CDSetphoto1.FieldByName('PHOTO'));

            Rect.Top := 100;
            Rect.Left := 120;
            Rect.Right := 510;
            Rect.Bottom := 550;
            Canvas.Rectangle(120, 100, 510, 550);

            Rect.Top := 100;
            Rect.Left := 120;
            Rect.Right := 510;
            Rect.Bottom := 550;
            Canvas.StretchDraw(Rect, Image1.Picture.Graphic);

            canvas.font.name := 'Track 1 - Magnetic stripe';
            canvas.font.size := 4;
            canvas.TextOut(100, 100, CDSetreport2.FieldByName('ID').AsString);

            canvas.Font.Name := '굴림체';
            canvas.Font.Style := [fsBold];
            canvas.Font.Size := 16;

            // 임시부서가 입력된 사람
            if Length(CDSetReport2.FieldByName('DEPT_TEMP').AsString) > 0 then
            begin
               Rect.Left := 0;
               Rect.Top := 570;
               Rect.Right := 640;
               Rect.Bottom := 670;
               Canvas.FillRect(Rect);
               hname1 := CDSetReport2.FieldByName('DEPT_TEMP').AsString;
               if Length(hname1) < 9 then
               begin
                  hname1 := copy(CDSetreport2.fieldbyname('DEPT_TEMP').asstring, 1, 2);
                  hname2 := copy(CDSetreport2.fieldbyname('DEPT_TEMP').asstring, 3, 2);
                  hname1 := hname1 + ' ' + hname2;

                  hname3 := copy(CDSetreport2.fieldbyname('DEPT_TEMP').asstring, 5, 2);
                  if length(hname3) > 0 then
                     hname1 := hname1 + ' ' + hname3;

                  hname4 := copy(CDSetreport2.fieldbyname('DEPT_TEMP').asstring, 7, 2);
                  if length(hname4) > 0 then
                     hname1 := hname1 + ' ' + hname4;
               end;
               TW := Canvas.TextWidth(hname1);

               Canvas.TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, hname1);
               nTop := 670;
            end
            else if Length(CDSetreport2.FieldByName('COMP_NM').AsString) > 0 then
            begin
               Rect.Left := 0;
               Rect.Top := 570;
               Rect.Right := 640;
               Rect.Bottom := 670;
               hname1 := CDSetreport2.FieldByName('COMP_NM').AsString;

               if Length(hname1) >= 20 then
                  Canvas.Font.Size := 14
               else
                  Canvas.Font.Size := 16;

               Canvas.FillRect(Rect);

               if Length(hname1) < 9 then
               begin
                  hname1 := copy(CDSetreport2.fieldbyname('COMP_NM').asstring, 1, 2);
                  hname2 := copy(CDSetreport2.fieldbyname('COMP_NM').asstring, 3, 2);
                  hname1 := hname1 + ' ' + hname2;

                  hname3 := copy(CDSetreport2.fieldbyname('COMP_NM').asstring, 5, 2);
                  if length(hname3) > 0 then
                     hname1 := hname1 + ' ' + hname3;

                  hname4 := copy(CDSetreport2.fieldbyname('COMP_NM').asstring, 7, 2);
                  if length(hname4) > 0 then
                     hname1 := hname1 + ' ' + hname4;
               end;
               TW := Canvas.TextWidth(hname1);

               Canvas.TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, hname1);
               nTop := 670;
            end
            else
            begin
               Rect.Left := 0;
               Rect.Top := 570;
               Rect.Right := 640;
               Rect.Bottom := 670;
               Canvas.FillRect(Rect);
               if (CDSetReport2.FieldByName('JOBTYPE_CD').AsString = 'Z06') then
                  hname1 := '의과대학 의학과'
               else if (CDSetReport2.FieldByName('JOBTYPE_CD').AsString = 'Z07') then
                  hname1 := '치과대학 치의학과'
               else if (CDSetReport2.FieldByName('JOBTYPE_CD').AsString = 'Z11') then
                  hname1 := '간호대학 간호학과'
               else
                  hname1 := CDSetreport2.FieldByName('Lu_DEPT_CD').AsString;

               if Length(hname1) < 9 then
               begin
                  hname1 := copy(CDSetreport2.fieldbyname('Lu_DEPT_CD').asstring, 1, 2);
                  hname2 := copy(CDSetreport2.fieldbyname('Lu_DEPT_CD').asstring, 3, 2);
                  hname1 := hname1 + ' ' + hname2;

                  hname3 := copy(CDSetreport2.fieldbyname('Lu_DEPT_CD').asstring, 5, 2);
                  if length(hname3) > 0 then
                     hname1 := hname1 + ' ' + hname3;

                  hname4 := copy(CDSetreport2.fieldbyname('Lu_DEPT_CD').asstring, 7, 2);
                  if length(hname4) > 0 then
                     hname1 := hname1 + ' ' + hname4;
               end;
               TW := Canvas.TextWidth(hname1);

               Canvas.TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, hname1);
               nTop := 670;
            end;

            if pos('　', CDSetreport2.fieldbyname('nm').asstring) > 0 then
            begin
               nIdx := pos('　', CDSetreport2.fieldbyname('nm').asstring);
               hname := Copy(CDSetreport2.fieldbyname('nm').asstring, 1, nIdx);
            end
            else
               hname := CDSetreport2.fieldbyname('nm').asstring;

            hname1 := copy(hname, 1, 2);
            hname2 := copy(hname, 3, 2);
            hname1 := hname1 + ' ' + hname2;

            hname3 := copy(hname, 5, 2);
            if length(hname3) > 0 then
               hname1 := hname1 + ' ' + hname3;

            hname4 := copy(hname, 7, 2);
            if length(hname4) > 0 then
               hname1 := hname1 + ' ' + hname4;

            canvas.Font.Name := '휴먼명조';
            canvas.Font.Style := [fsBold];
            canvas.Font.Size := 24;

            Rect.Left := 0;
            Rect.Top := nTop; //670;
            Rect.Right := 640;
            Rect.Bottom := nTop + 100;
            Canvas.FillRect(Rect);
            TW := Canvas.TextWidth(hname1);

            Canvas.TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, hname1);

            canvas.Font.Name := 'Times New Roman';
            canvas.Font.Style := [fsBold];
            canvas.Font.Size := 12;

            str1 := Trim(CDSetreport2.FieldByName('ENG_NM').AsString);
            str2 := Copy(str1, 1, 1) + '. ';
            chk := False;
            while not Chk do
            begin
               str1 := Trim(Copy(str1, Pos(' ', str1), Length(str1)));
               str3 := Trim(Copy(str1, Pos(' ', str1), Length(str1)));

               if Pos(' ', str3) > 0 then
               begin
                  str2 := str2 + Copy(str1, 1, 1) + '. ';
               end
               else
               begin
                  if str1 <> str3 then
                  begin
                     str2 := str2 + Trim(Copy(str1, 1, 1)) + '. ';
                  end;
                  str2 := str2 + ' ' + str3;
                  Chk := True;
               end;
            end;

            sName := '';
            if Length(CDSetreport2.FieldByName('Jobtype_ENM').AsString) > 0 then
            begin
               sName := ' ,' + CDSetreport2.FieldByName('Jobtype_ENM').AsString;
            end;

            Rect.Left := 0;
            Rect.Top := 800;
            Rect.Right := 640;
            Rect.Bottom := 900;
            Canvas.FillRect(Rect);
            TW := Canvas.TextWidth(str2 + sName);

            Canvas.TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, str2 + sName);

            NewPage;
            (*
                    canvas.Font.Name:= '굴림체' ;
                    canvas.Font.Size:= 10 ;
                    canvas.textout (380,400,hname1);

                    canvas.Font.Name:= '굴림체' ;
                    canvas.Font.Size:= 10 ;
                    canvas.textout (380,450,CDSetreport2.FieldByName('ID').AsString);

                    canvas.Font.Name:= '굴림체' ;
                    canvas.Font.Size:= 10 ;
                    canvas.textout (380,500,Copy(CDSetreport2.FieldByName('SSN').AsString,1,6));

                    canvas.Font.Name:= '굴림체' ;
                    canvas.Font.Size:= 10 ;
                    canvas.textout (400,550,'-'+Copy(CDSetreport2.FieldByName('SSN').AsString,7,7));

                    canvas.font.name:='굴림체';
                    canvas.font.size:=10;
                    canvas.Font.Style := [fsBold];

                    canvas.textout(300,650,Copy(DateToStr2(DTP1.Date),1,4)+'.'+
                                           Copy(DateToStr2(DTP1.Date),5,2)+'.'+
                                           Copy(DateToStr2(DTP1.Date),7,2)+'.');
            *)
            PBar1.Position := PBar1.Position + 1;
            CDSetreport2.Next;

            if not CDSetreport2.Eof then
               NewPage;
         end;
         EndDoc;
      finally
         Pnl_Progress.Visible := False;
      end;
   end;
end;

procedure TGA0600S.bbt_inputClick(Sender: TObject);
begin
   if RG_1.ItemIndex = 0 then
   begin
      CDSetnm.First;
      while not CDSetnm.Eof do
      begin
         CDSetReport.Append;
         CDSetReport.FieldByName('ID').AsString := CDSetnm.FieldByName('ID').AsString;
         CDSetReport.FieldByName('NM').AsString := CDSetnm.FieldByName('NM').AsString;
         CDSetReport.FieldByName('ENG_NM').AsString := CDSetnm.FieldByName('ENG_NM').AsString;
         CDSetReport.FieldByName('JOBTYPE_CD').AsString := CDSetnm.FieldByName('JOBTYPE_CD').AsString;
         CDSetReport.FieldByName('POSRK_CD').AsString := CDSetnm.FieldByName('POSRK_CD').AsString;
         CDSetReport.FieldByName('JOBTYPE_ENM').AsString := CDSetnm.FieldByName('JOBTYPE_ENM').AsString;
         CDSetReport.FieldByName('SSN').AsString := CDSetnm.FieldByName('SSN').AsString;
         CDSetReport.FieldByName('DEPT_CD').AsString := CDSetnm.FieldByName('DEPT_CD').AsString;
         CDSetReport.FieldByName('DUTY_CD1').AsString := CDSetnm.FieldByName('DUTY_CD1').AsString;
         CDSetReport.Post;
         CDSetnm.Next;
      end;
      CDSet_Potho_Open(CDSetReport.FieldByName('ID').AsString);

      dbed_ID.SelectAll;
      dbed_ID.SetFocus;
   end
   else
   begin
      CDSetbt.First;
      while not CDSetbt.Eof do
      begin
         CDSetReport2.Append;
         CDSetReport2.FieldByName('ID').AsString := CDSetbt.FieldByName('ID').AsString;
         CDSetReport2.FieldByName('NM').AsString := CDSetbt.FieldByName('NM').AsString;
         CDSetReport2.FieldByName('ENG_NM').AsString := CDSetbt.FieldByName('ENG_NM').AsString;
         CDSetReport2.FieldByName('JOBTYPE_CD').AsString := CDSetbt.FieldByName('JOBTYPE_CD').AsString;
         CDSetReport2.FieldByName('JOBTYPE_ENM').AsString := CDSetbt.FieldByName('JOBTYPE_ENM').AsString;
         CDSetReport2.FieldByName('POSRK_CD').AsString := CDSetbt.FieldByName('POSRK_CD').AsString;
         CDSetReport2.FieldByName('SSN').AsString := CDSetbt.FieldByName('SSN').AsString;
         CDSetReport2.FieldByName('DEPT_CD').AsString := CDSetbt.FieldByName('DEPT_CD').AsString;
         CDSetReport2.FieldByName('COMP_NM').AsString := CDSetbt.FieldByName('COMP_NM').AsString;
         CDSetReport2.Post;
         CDSetbt.Next;
      end;

      CDSet_Potho_Open(CDSetReport2.FieldByName('ID').AsString);

      dbed_ID.SelectAll;
      dbed_ID.SetFocus;
   end;
end;

procedure TGA0600S.CDSetReportCalcFields(DataSet: TDataSet);
begin
   if Length(DataSet.FieldByName('DUTY_CD1').AsString) > 0 then
      DataSet.FieldByName('Ca_DUTY').AsString := DataSet.FieldByName('Lu_DUTY_CD1').AsString
   else
      DataSet.FieldByName('Ca_DUTY').AsString := DataSet.FieldByName('Lu_DEPT_CD').AsString;
end;

procedure TGA0600S.bbt_deleteClick(Sender: TObject);
begin
   if RG_1.ItemIndex = 0 then
   begin
      if (CDSetReport.Active = False) or (CDSetReport.IsEmpty) then
      begin
         ShowMessage('삭제할 내용이 없습니다 !');
         Exit;
      end;

      CDSetReport.Delete;
   end
   else
   begin
      if (CDSetReport2.Active = False) or (CDSetReport2.IsEmpty) then
      begin
         ShowMessage('삭제할 내용이 없습니다 !');
         Exit;
      end;

      CDSetReport2.Delete;
   end;
end;

procedure TGA0600S.RG_1Click(Sender: TObject);
begin
   if RG_1.ItemIndex = 0 then
   begin
      DBLCBox005.Visible := true;
      DBLCBox005Z.Visible := false;

      GB_1.Caption := '직원 개인입력';

      DBGrid1.DataSource := DS2;

      DBGrid1.Columns[4].FieldName := 'Lu_ETC';
      DBGrid1.Columns[5].FieldName := 'Lu_CODNM2';
      DBGrid1.Columns[5].Visible := True;

      dbed_ID.DataSource := DSnm;
      dbed_NM.DataSource := DSnm;
      dbed_SSN.DataSource := DSnm;
      dbed_Lu_JOBTYPE_CD.DataSource := DSnm;
      dbed_Lu_POSRK_CD.DataSource := DSnm;
      dbed_Lu_JOB_CD.DataSource := DSnm;
      dbed_IN_DTE.DataSource := DSnm;
      dbed_Lu_DEPT_CD.DataSource := DSnm;

      Label11.Caption := '직    급';
      dbed_Lu_POSRK_CD.Visible := True;
      dbed_Lu_COMP_NM.Visible := False;
      Label14.Visible := True;
      dbed_Lu_JOB_CD.Visible := True;
      DBGrid2.Visible := False;
      DBGrid1.Visible := True;
      dbed_ID.SetFocus;
   end
   else
   begin
      DBGrid2.Visible := True;
      DBGrid1.Visible := False;

      DBLCBox005.Visible := false;
      DBLCBox005Z.Visible := true;

      Edit1.Visible := True;
      GB_1.Caption := '비직원 개인입력';

      DBGrid1.DataSource := DS1;

      DBGrid1.Columns[4].FieldName := 'COMP_NM';
      DBGrid1.Columns[5].Visible := False;

      dbed_ID.DataSource := DSbt;
      dbed_NM.DataSource := DSbt;
      dbed_SSN.DataSource := DSbt;
      dbed_Lu_JOBTYPE_CD.DataSource := DSbt;
      dbed_IN_DTE.DataSource := DSbt;
      dbed_Lu_DEPT_CD.DataSource := DSbt;

      Label11.Caption := '회    사';
      dbed_Lu_POSRK_CD.Visible := False;
      dbed_Lu_COMP_NM.Visible := True;

      Label14.Visible := False;
      dbed_Lu_JOB_CD.Visible := False;
      dbed_ID.SetFocus;
   end;
end;

procedure TGA0600S.dblkcb_COSTEnter(Sender: TObject);
begin
   if Trim(dblkcb_COST.Text) <> '' then
   begin
      cbb_Dept.ItemIndex := st_DeptCd.IndexOf(dblkcb_COST.KeyValue);
   end
   else
      cbb_Dept.ItemIndex := -1;

   //cbb_Dept.Visible := True;
   //dblkcb_COST.Visible := False;
   cbb_Dept.SetFocus;
end;

procedure TGA0600S.cbb_DeptClick(Sender: TObject);
begin
   if (cbb_Dept.ItemIndex >= 0) then
   begin
      dblkcb_COST.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
   end;
end;

procedure TGA0600S.cbb_DeptExit(Sender: TObject);
begin
   if cbb_Dept.ItemIndex >= 0 then
   begin
      dblkcb_COST.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
   end;
   //cbb_Dept.Visible := False;
   //dblkcb_COST.Visible := True;
end;

procedure TGA0600S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if Length(Trim(cbb_Dept.Text)) = 0 then
         Exit;

      if cbb_Dept.DroppedDown then
      begin
         if cbb_Dept.ItemIndex >= 0 then
         begin
            dblkcb_COST.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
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

procedure TGA0600S.bbt_findClick(Sender: TObject);
var
   sString: string;
begin
   try
      if RG_1.ItemIndex = 0 then
      begin
         Screen.Cursor := crSqlWait;
         CDSetnm.SQL.Clear;
         sString := ' SELECT '
            + '  ID,           '
            + '  NM,           '
            + '  ENG_NM,       '
            + '  JOBTYPE_ENM,  '
            + '  HANMUN_NM,    '
            + '  SSN,          '
            + '  JOBTYPE_CD,   '
            + '  POSRK_CD,     '
            + '  DUTY_CD1,     '
            + '  JOB_CD,       '
            + '  DEPT_CD,      '
            + '  IN_DTE,       '
            + '  SUBSTRING(EMAIL_ADDR,1,0) DEPT_TEMP '
            + ' FROM GAINSAMT  '
            + ' WHERE 1 = 1 '
            + '   AND RET_DTE IS NULL ';

         if Trim(dblkcb_COST.Text) <> '' then
            sString := sString + 'AND DEPT_CD = ''' + st_DeptCD[cbb_Dept.ItemIndex] + ''' ';

         if CHK2.Checked then
            sString := sString + 'AND IN_DTE = ''' + DateToStr2(DTP2.Date) + ''' ';

         if Trim(DBLCBox005.Text) <> '' then
            sString := sString + 'AND JOBTYPE_CD = ''' + DBLCBox005.KeyValue + '''';

         CDSetnm.SQL.Text := sString;
         CDSetnm.Open;

         if CDSetnm.IsEmpty then
         begin
            Screen.Cursor := crDefault;
            ShowMessage('조회결과가 없습니다 !');
            Exit;
         end
         else
         begin
            Screen.Cursor := crDefault;
            ShowMessage(IntToStr(CDSetnm.RecordCount) + '건 조회되었습니다 !');
         end;
      end
      else
      begin
         Screen.Cursor := crSqlWait;

         CDSetbt.SQL.Clear;
         sString := ' SELECT  '
            + '  ID,           '
            + '  NM,           '
            + '  ENG_NM,       '
            + '  JOBTYPE_ENM,  '
            + '  HANMUN_NM,    '
            + '  SSN,          '
            + '  JOBTYPE_CD,   '
            + '  DEPT_CD,      '
            + '  IN_DTE,       '
            + '  COMP_NM,      '
            + '  SUBSTRING(EMAIL_ADDR,1,0) DEPT_TEMP '
            + ' FROM GAINSABT '
            + ' WHERE 1 = 1 ';

         if Trim(dblkcb_COST.Text) <> '' then
            sString := sString + 'AND DEPT_CD = ''' + st_DeptCD[cbb_Dept.ItemIndex] + ''' ';

         if CHK2.Checked then
            sString := sString + 'AND IN_DTE = ''' + DateToStr2(DTP2.Date) + ''' ';

         if Trim(Edit1.Text) <> '' then
            sString := sString + 'AND COMP_NM = ''' + Edit1.Text + ''' ';

         if Trim(DBLCBox005.Text) <> '' then
            sString := sString + 'AND JOBTYPE_CD = ''' + DBLCBox005z.KeyValue + ''' ';

         CDSetbt.SQL.Text := sString;
         CDSetbt.Open;

         if CDSetbt.IsEmpty then
         begin
            Screen.Cursor := crDefault;
            ShowMessage('조회결과가 없습니다 !');
            Exit;
         end
         else
         begin
            Screen.Cursor := crDefault;
            ShowMessage(IntToStr(CDSetbt.RecordCount) + '건 조회되었습니다 !');
         end;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0600S.BitBtn2Click(Sender: TObject);
begin
   if RG_1.ItemIndex = 0 then
   begin
      if CDSetnm.IsEmpty then
      begin
         ShowMessage('입력할 내용이 없습니다 !');
         Exit;
      end;

      try
         Pnl_Progress.Visible := True;
         Screen.Cursor := crHourGlass;

         sysDelay(1);
         PBar1.Max := CDSetnm.RecordCount;
         PBar1.Position := 0;

         CDSetnm.First;

         while not CDSetnm.Eof do
         begin
            CDSetReport.Append;
            CDSetReport.FieldByName('ID').AsString := CDSetnm.FieldByName('ID').AsString;
            CDSetReport.FieldByName('NM').AsString := CDSetnm.FieldByName('NM').AsString;
            CDSetReport.FieldByName('ENG_NM').AsString := CDSetnm.FieldByName('ENG_NM').AsString;
            CDSetReport.FieldByName('JOBTYPE_CD').AsString := CDSetnm.FieldByName('JOBTYPE_CD').AsString;
            CDSetReport.FieldByName('JOBTYPE_ENM').AsString := CDSetnm.FieldByName('JOBTYPE_ENM').AsString;
            CDSetReport.FieldByName('SSN').AsString := CDSetnm.FieldByName('SSN').AsString;
            CDSetReport.FieldByName('DEPT_CD').AsString := CDSetnm.FieldByName('DEPT_CD').AsString;
            CDSetReport.FieldByName('DUTY_CD1').AsString := CDSetnm.FieldByName('DUTY_CD1').AsString;
            CDSetReport.Post;

            PBar1.Position := PBar1.Position + 1;
            CDSetnm.Next;
         end;

      finally
         Pnl_Progress.Visible := False;
         Screen.Cursor := crDefault;
      end;
   end
   else
   begin
      if CDSetbt.IsEmpty then
      begin
         ShowMessage('입력할 내용이 없습니다 !');
         Exit;
      end;

      try
         Pnl_Progress.Visible := True;
         Screen.Cursor := crHourGlass;
         sysDelay(1);
         PBar1.Max := CDSetbt.RecordCount;
         PBar1.Position := 0;

         CDSetbt.First;
         while not CDSetbt.Eof do
         begin
            CDSetReport2.Append;
            CDSetReport2.FieldByName('ID').AsString := CDSetbt.FieldByName('ID').AsString;
            CDSetReport2.FieldByName('NM').AsString := CDSetbt.FieldByName('NM').AsString;
            CDSetReport2.FieldByName('ENG_NM').AsString := CDSetbt.FieldByName('ENG_NM').AsString;
            CDSetReport2.FieldByName('JOBTYPE_CD').AsString := CDSetbt.FieldByName('JOBTYPE_CD').AsString;
            CDSetReport2.FieldByName('JOBTYPE_ENM').AsString := CDSetbt.FieldByName('JOBTYPE_ENM').AsString;
            CDSetReport2.FieldByName('SSN').AsString := CDSetbt.FieldByName('SSN').AsString;
            CDSetReport2.FieldByName('DEPT_CD').AsString := CDSetbt.FieldByName('DEPT_CD').AsString;
            CDSetReport2.FieldByName('COMP_NM').AsString := CDSetbt.FieldByName('COMP_NM').AsString;
            CDSetReport2.Post;

            CDSetbt.Next;
         end;

      finally
         Screen.Cursor := crDefault;
         Pnl_Progress.Visible := False;
      end;
   end;
end;

procedure TGA0600S.BitBtn1Click(Sender: TObject);
begin
   try
      Screen.Cursor := crSqlWait;

      ed_ID.Clear;

      if RG_1.ItemIndex = 0 then
      begin
         CDSetnm.SQL.Clear;
         CDSetnm.SQL.Text := ' SELECT '
            + '  ID,           '
            + '  NM,           '
            + '  ENG_NM,       '
            + '  JOBTYPE_ENM,  '
            + '  HANMUN_NM,    '
            + '  SSN,          '
            + '  JOBTYPE_CD,   '
            + '  POSRK_CD,     '
            + '  DUTY_CD1,     '
            + '  JOB_CD,       '
            + '  DEPT_CD,      '
            + '  IN_DTE,       '
            + '  SUBSTRING(EMAIL_ADDR,1,0) DEPT_TEMP '
            + ' FROM GAINSAMT WHERE ID = ''1''';
         CDSetnm.Open;

         CDSetreport.SQL.Clear;
         CDSetreport.SQL.Text := ' SELECT '
            + '  ID,           '
            + '  NM,           '
            + '  ENG_NM,       '
            + '  JOBTYPE_ENM,  '
            + '  HANMUN_NM,    '
            + '  SSN,          '
            + '  JOBTYPE_CD,   '
            + '  POSRK_CD,     '
            + '  DUTY_CD1,     '
            + '  JOB_CD,       '
            + '  DEPT_CD,      '
            + '  IN_DTE,       '
            + '  SUBSTRING(EMAIL_ADDR,1,0) DEPT_TEMP '
            + 'FROM GAINSAMT WHERE ID = ''1''';
         CDSetreport.Open;
      end
      else
      begin
         CDSetbt.SQL.Clear;
         CDSetbt.SQL.Text := ' SELECT  '
            + '  ID,           '
            + '  NM,           '
            + '  ENG_NM,       '
            + '  JOBTYPE_ENM,  '
            + '  HANMUN_NM,    '
            + '  SSN,          '
            + '  JOBTYPE_CD,   '
            + '  DEPT_CD,      '
            + '  IN_DTE,       '
            + '  COMP_NM,      '
            + '  SUBSTRING(EMAIL_ADDR,1,0) DEPT_TEMP '
            + ' FROM GAINSABT '
            + ' WHERE ID = ''1'' ';
         CDSetbt.Open;

         CDSetreport2.SQL.Clear;
         CDSetreport2.SQL.Text := ' SELECT  '
            + '  ID,           '
            + '  NM,           '
            + '  ENG_NM,       '
            + '  JOBTYPE_ENM,  '
            + '  HANMUN_NM,    '
            + '  SSN,          '
            + '  JOBTYPE_CD,   '
            + '  DEPT_CD,      '
            + '  IN_DTE,       '
            + '  COMP_NM,      '
            + '  SUBSTRING(EMAIL_ADDR,1,0) DEPT_TEMP '
            + ' FROM GAINSABT '
            + ' WHERE ID = ''1'' ';
         CDSetreport2.Open;
      end;

      CDSetphoto1.Active := False;
      CDSetphoto1.Filter := 'ID = ''1''';
      CDSetphoto1.Active := True;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0600S.DBGrid1DrawDataCell(Sender: TObject; const Rect: TRect;
   Field: TField; State: TGridDrawState);
var
   SRect, DRect: TRect;
begin
   {
     (Sender as TStringGrid).Canvas.FillRect(Rect);
     if (Col = 1) and (Row > 0) then // 1번 컬럼만 그림을 올린다
     begin
       SRect := Classes.Rect(0, 0, Image1.Picture.Bitmap.Width, Image1.Picture.Bitmap.Height);
       DRect.Left := Rect.Left + 3;
       DRect.Top  := Rect.Top + (Rect.Bottom - Rect.Top - Image1.Picture.Bitmap.Height) div 2;
       DRect.Right  := DRect.Left + SRect.Right+1;
       DRect.Bottom := DRect.Top + SRect.Bottom+1;
       (Sender as TStringGrid).Canvas.BrushCopy(DRect, Image1.Picture.Bitmap, SRect,clOlive);
     end;
   }
end;

procedure TGA0600S.DBGrid1DblClick(Sender: TObject);
begin
   if RG_1.ItemIndex = 0 then
   begin
      CDSetnm.SQL.Clear;
      CDSetnm.SQL.Text := ' SELECT '
         + '  ID,           '
         + '  NM,           '
         + '  ENG_NM,       '
         + '  JOBTYPE_ENM,  '
         + '  HANMUN_NM,    '
         + '  SSN,          '
         + '  JOBTYPE_CD,   '
         + '  POSRK_CD,     '
         + '  DUTY_CD1,     '
         + '  JOB_CD,       '
         + '  DEPT_CD,      '
         + '  IN_DTE,       '
         + '  SUBSTRING(EMAIL_ADDR,1,0) DEPT_TEMP '
         + ' FROM GAINSAMT WHERE ID = ''' + CDSetreport.FieldByName('ID').AsString + '''';
      //SHOWMESSAGE(CDSetreport.FieldByName('ID').AsString);
      CDSetnm.Open;
      (*
          CDSetreport.SQL.Clear;
          CDSetreport.SQL.Text := ' SELECT '
                                 +'  ID,           '
                                 +'  NM,           '
                                 +'  ENG_NM,       '
                                 +'  JOBTYPE_ENM,  '
                                 +'  HANMUN_NM,    '
                                 +'  SSN,          '
                                 +'  JOBTYPE_CD,   '
                                 +'  POSRK_CD,     '
                                 +'  DUTY_CD1,     '
                                 +'  JOB_CD,       '
                                 +'  DEPT_CD,      '
                                 +'  IN_DTE,       '
                                 +'  SUBSTRING(EMAIL_ADDR,1,0) DEPT_TEMP '
                                 +' FROM GAINSAMT WHERE ID = ''' + CDSetreport.FieldByName('ID').AsString + '''';
          CDSetreport.Open;
      *)
      CDSet_Potho_Open(CDSetreport.FieldByName('ID').AsString);

   end
   else
   begin
      CDSetbt.SQL.Clear;
      CDSetbt.SQL.Text := ' SELECT  '
         + '  ID,           '
         + '  NM,           '
         + '  ENG_NM,       '
         + '  JOBTYPE_ENM,  '
         + '  HANMUN_NM,    '
         + '  SSN,          '
         + '  JOBTYPE_CD,   '
         + '  DEPT_CD,      '
         + '  IN_DTE,       '
         + '  COMP_NM,      '
         + '  SUBSTRING(EMAIL_ADDR,1,0) DEPT_TEMP '
         + ' FROM GAINSABT '
         + ' WHERE ID = ''' + CDSetreport2.FieldByName('ID').AsString + '''';
      CDSetbt.Open;
      (*
          CDSetreport2.SQL.Clear;
          CDSetreport2.SQL.Text := ' SELECT  '
                                 +'  ID,           '
                                 +'  NM,           '
                                 +'  ENG_NM,       '
                                 +'  JOBTYPE_ENM,  '
                                 +'  HANMUN_NM,    '
                                 +'  SSN,          '
                                 +'  JOBTYPE_CD,   '
                                 +'  DEPT_CD,      '
                                 +'  IN_DTE,       '
                                 +'  COMP_NM,      '
                                 +'  SUBSTRING(EMAIL_ADDR,1,0) DEPT_TEMP '
                                 +' FROM GAINSABT '
                                 +' WHERE ID = ''' + CDSetreport2.FieldByName('ID').AsString + '''';
          CDSetreport2.Open;
         *)
      CDSet_Potho_Open(CDSetreport2.FieldByName('ID').AsString);
   end;
end;

procedure TGA0600S.BitBtn3Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      PrinterSetupDialog1.Execute;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0600S.CheckBox2Click(Sender: TObject);
begin
   if CheckBox2.Checked then
      CheckBox2.Caption := '직급 출력'
   else
      CheckBox2.Caption := '부서 출력';
end;

procedure TGA0600S.CheckBox3Click(Sender: TObject);
begin
   if CheckBox3.Checked then
      CheckBox3.Caption := '텍스트 출력'
   else
      CheckBox3.Caption := '사진 출력';
end;

end.

