//------------------------------------------------------------------------------
// 프로그램명 : 상근비직원관리(GA9000S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA9000T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBClient, StdCtrls, Buttons, ExtCtrls, DBCtrls, Mask, Variants, ADODB,
  ComCtrls, AdvCombo, ColCombo, DBTables;

type
  TGA9000S = class(TForm)
    DSnm: TDataSource;
    pn_1: TGroupBox;
    Label10: TLabel;
    Label16: TLabel;
    Label19: TLabel;
    Label27: TLabel;
    Label44: TLabel;
    Label81: TLabel;
    Label82: TLabel;
    Label83: TLabel;
    Label84: TLabel;
    Label85: TLabel;
    Label86: TLabel;
    lb_brth: TLabel;
    CheckBox4: TCheckBox;
    pn_2: TGroupBox;
    Label8: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label55: TLabel;
    ed_dong: TEdit;
    bbt_zip: TBitBtn;
    DSphoto: TDataSource;
    Label3: TLabel;
    Label4: TLabel;
    Panel1: TPanel;
    bbt_input: TBitBtn;
    bbt_find: TBitBtn;
    bbt_Save: TBitBtn;
    bbt_close: TBitBtn;
    bbt_Clear: TBitBtn;
    Panel2: TPanel;
    PHOTO: TDBImage;
    GroupBox1: TGroupBox;
    Label6: TLabel;
    Label7: TLabel;
    Label9: TLabel;
    Label5: TLabel;
    CheckBox1: TCheckBox;
    Label11: TLabel;
    Label12: TLabel;
    DS007Z: TDataSource;
    Label13: TLabel;
    bbt_delete: TBitBtn;
    CDSetnm: TADOQuery;
    CDSet007Z: TADOQuery;
    CDSet007ZCCD: TStringField;
    CDSet007ZCODEGUBN: TStringField;
    CDSet007ZCODNAME: TStringField;
    CDSet007ZETC: TStringField;
    CDSet007ZYN: TStringField;
    CDSetphoto1: TADOQuery;
    CDSetphoto1ID2: TStringField;
    CDSetphoto1PHOTO: TBlobField;
    CDSetphoto1EDIT_DTE: TStringField;
    CDSetphoto1EDIT_ID: TStringField;
    CDSetnm2: TADOQuery;
    CDSet007ZSORT: TBCDField;
    StatusBar1: TStatusBar;
    Edit_SSN: TMaskEdit;
    Edit_IN_DTE: TMaskEdit;
    Edit_RET_DTE: TMaskEdit;
    Edit_ADM_DTE: TMaskEdit;
    Edit_NM: TEdit;
    Edit_BRTH: TMaskEdit;
    Edit_HANMUN: TEdit;
    Edit_ENG_NM: TEdit;
    Edit_JOBTYPE_EM: TEdit;
    Edit_COMP_NM: TEdit;
    Edit_ADDR_ZIP: TEdit;
    Edit_ADDRZIP: TEdit;
    Edit_ADDR: TEdit;
    Edit_ADDR2: TEdit;
    Edit_INTEL: TEdit;
    Edit_PAGER_NO: TEdit;
    Edit_REGIT_NO: TEdit;
    Edit_ACCNO: TEdit;
    Edit_HOUSE_TEL: TEdit;
    Edit_HPHONE_NO: TEdit;
    Edit_LICNO: TEdit;
    Edit_SUBJECT: TEdit;
    Edit_EMAIL_ADDR: TEdit;
    Edit_GAUN: TEdit;
    Edit_GIJANG: TEdit;
    Edit_SOMEA: TEdit;
    Edit_ID: TEdit;
    CDSetphoto: TADOTable;
    CDSetphotoID: TStringField;
    CDSetphotoPHOTO: TBlobField;
    CDSetphotoEDIT_DTE: TStringField;
    CDSetphotoEDIT_ID: TStringField;
    cb_Jobtypecd: TColumnComboBox;
    cd_Posrkcd: TColumnComboBox;
    cd_deptcd: TColumnComboBox;
    cd_costuntcd: TColumnComboBox;
    Memo1: TMemo;
    CDSetZIP: TADOQuery;
    DSZIP: TDataSource;
    CDSetnmID: TStringField;
    CDSetnmNM: TStringField;
    CDSetnmENG_NM: TStringField;
    CDSetnmHANMUN_NM: TStringField;
    CDSetnmSSN: TStringField;
    CDSetnmBRTH: TStringField;
    CDSetnmBRTH_CLS: TStringField;
    CDSetnmJOBTYPE_CD: TStringField;
    CDSetnmDEPT_CD: TStringField;
    CDSetnmCOST_UNT_CD: TStringField;
    CDSetnmIN_DTE: TStringField;
    CDSetnmRET_DTE: TStringField;
    CDSetnmADDR: TStringField;
    CDSetnmADDR_ZIP: TStringField;
    CDSetnmHOUSE_TEL: TStringField;
    CDSetnmINTEL: TStringField;
    CDSetnmPAGER_NO: TStringField;
    CDSetnmHPHONE_NO: TStringField;
    CDSetnmADDR2: TStringField;
    CDSetnmLICNO: TStringField;
    CDSetnmREGIT_NO: TStringField;
    CDSetnmEMAIL_ADDR: TStringField;
    CDSetnmBLN_DP: TStringField;
    CDSetnmBLN_DP1: TStringField;
    CDSetnmBLN_DP2: TStringField;
    CDSetnmBLN_DP3: TStringField;
    CDSetnmPTR_ACT_YN: TStringField;
    CDSetnmCLNC_ACT_YN: TStringField;
    CDSetnmACCNO: TStringField;
    CDSetnmCOMP_NM: TStringField;
    CDSetnmEDIT_DTE: TStringField;
    CDSetnmEDIT_ID: TStringField;
    CDSetnmGAUN: TStringField;
    CDSetnmGIJANG: TStringField;
    CDSetnmSOMEA: TStringField;
    CDSetnmCARD: TStringField;
    CDSetnmSINGUM: TStringField;
    CDSetnmJOBTYPE_ENM: TStringField;
    CDSetnmPOSRK_CD: TStringField;
    CDSetnmSUBJECT: TStringField;
    CDSetnmADM_DTE: TStringField;
    CDSetnmLu_Zip_Name: TStringField;
    CDuser: TADOQuery;
    Edit1: TEdit;
    Edit2: TEdit;
    CDuser1: TADOQuery;
    CDuser2: TADOQuery;
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_zipClick(Sender: TObject);
    procedure ed_dongKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DSnmDataChange(Sender: TObject; Field: TField);
    procedure dblcbx_JobTypeEnter(Sender: TObject);
    procedure CDSetnmNewRecord(DataSet: TDataSet);
    procedure bbt_ClearClick(Sender: TObject);
    procedure Edit_SSNExit(Sender: TObject);
    procedure Edit_NMKeyPress(Sender: TObject; var Key: Char);
    procedure dblcbx_posrkKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dblcbx_posrkEnter(Sender: TObject);
    procedure Edit_IN_DTEExit(Sender: TObject);
    procedure Edit_RET_DTEExit(Sender: TObject);
    procedure Edit_ADM_DTEExit(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure Edit_IDKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure ed_dongKeyPress(Sender: TObject; var Key: Char);
    procedure Edit_RET_DTEChange(Sender: TObject);
  private
    st_DeptCd, st_DeptCd2 : TStringList;
    sInsert_chk : String;
    procedure qry_Clear;
    procedure qry_find(sID : String;Sender :TObject);
    procedure Clear_Edit_Box;
    procedure DisPlay_Open_DataSet_Procedure;
    procedure Open_DataSet_Procedure(ID : String);
    procedure P_GAINSABT_DELETE(ID : String);
    procedure CDSet_Potho_Open(ID : String);
    procedure     P_GAINSABT_UPDATE( ID          : String ;
                                      NM          : String ;
                                      ENG_NM      : String ;
                                      HANMUN_NM   : String ;
                                      SSN         : String ;
                                      BRTH        : String ;
                                      BRTH_CLS    : String ;
                                      JOBTYPE_CD  : String ;
                                      DEPT_CD     : String ;
                                      COST_UNT_CD : String ;
                                      IN_DTE      : String ;
                                      RET_DTE     : String ;
                                      ADDR        : String ;
                                      ADDR_ZIP    : String ;
                                      HOUSE_TEL   : String ;
                                      INTEL       : String ;
                                      PAGER_NO    : String ;
                                      HPHONE_NO   : String ;
                                      ADDR2       : String ;
                                      LICNO       : String ;
                                      REGIT_NO    : String ;
                                      EMAIL_ADDR  : String ;
                                      ACCNO       : String ;
                                      COMP_NM     : String ;
                                      EDIT_DTE    : String ;
                                      EDIT_ID     : String ;
                                      GAUN        : String ;
                                      GIJANG      : String ;
                                      SOMEA       : String ;
                                      CARD        : String ;
                                      JOBTYPE_ENM : String ;
                                      POSRK_CD    : String ;
                                      SUBJECT     : String ;
                                      ADM_DTE     : String );
    procedure     P_GAINSABT_INSERT(  ID          : String ;
                                      NM          : String ;
                                      ENG_NM      : String ;
                                      HANMUN_NM   : String ;
                                      SSN         : String ;
                                      BRTH        : String ;
                                      BRTH_CLS    : String ;
                                      JOBTYPE_CD  : String ;
                                      DEPT_CD     : String ;
                                      COST_UNT_CD : String ;
                                      IN_DTE      : String ;
                                      RET_DTE     : String ;
                                      ADDR        : String ;
                                      ADDR_ZIP    : String ;
                                      HOUSE_TEL   : String ;
                                      INTEL       : String ;
                                      PAGER_NO    : String ;
                                      HPHONE_NO   : String ;
                                      ADDR2       : String ;
                                      LICNO       : String ;
                                      REGIT_NO    : String ;
                                      EMAIL_ADDR  : String ;
                                      ACCNO       : String ;
                                      COMP_NM     : String ;
                                      EDIT_DTE    : String ;
                                      EDIT_ID     : String ;
                                      GAUN        : String ;
                                      GIJANG      : String ;
                                      SOMEA       : String ;
                                      CARD        : String ;
                                      JOBTYPE_ENM : String ;
                                      POSRK_CD    : String ;
                                      SUBJECT     : String ;
                                      ADM_DTE     : String );
    { Private declarations }
  public
    Remove_Field : TField; {콤보박스의 내용을 지우기 위한 필드}
    { Public declarations }
  end;

var
  GA9000S: TGA9000S;

implementation

uses
    GA1001T,
    GA9810T,
    GADMCOT,
    mUtils
    ;

{$R *.DFM}


procedure TGA9000S.FormShow(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    //---------------------------------------------------------------------------
    // Description	: 공통코드테이블을 조회한다.(비직원직종)
    // Relational Table: CCCODEST
    //---------------------------------------------------------------------------
  With CDSetnm2 do
  begin
    Sql.Clear;
    Sql.Add('  SELECT ''1'' GBN,CCD  CCD,CODNAME  CODNAME FROM CCCODEST   ');
    Sql.Add('  WHERE CODEGUBN = ''005''                                   ');
    Sql.Add('  AND SUBSTRING(CCD,1,1) = ''Z''                             ');
    Sql.Add('  AND YN IN (''Y'', ''y'')                                   ');
    Sql.Add('  UNION ALL                                                  ');
    Sql.Add('  SELECT ''2'' GBN,DEPT_CD CCD, DEPT_NM CODNAME FROM  CCDEPART  ');
    Sql.Add('  WHERE GA_YN IS NOT NULL                                   ');
    Sql.Add('  UNION ALL                                                 ');
    Sql.Add('  SELECT ''3'' GBN,CCD   CCD,CODNAME  CODNAME               ');
    Sql.Add('  FROM CCCODEST                                             ');
    Sql.Add('  WHERE CODEGUBN = ''007''                                  ');
    Sql.Add('  AND SUBSTRING(CCD,1,1) = ''9''                            ');
    Sql.Add('  AND YN IN (''Y'', ''y'')                                  ');
    Open;

    cd_deptcd.ComboItems.Clear;
    cb_jobtypecd.ComboItems.Clear;
    cd_Posrkcd.ComboItems.Clear;
    cd_costuntcd.ComboItems.Clear;
    First;
    While Not Eof do
    begin
      if Trim(Fields[0].AsString) = '2' then
      begin
          with cd_deptcd.ComboItems.Add do
          begin
               Strings.Add(Fields[2].AsString);
               Strings.Add(Fields[1].AsString);
          end;
          with cd_costuntcd.ComboItems.Add do
          begin
               Strings.Add(Fields[2].AsString);
               Strings.Add(Fields[1].AsString);
          end;
      end
      else if Trim(Fields[0].AsString) = '1' then
      begin
          with cb_Jobtypecd.ComboItems.Add do
          begin
               Strings.Add(Fields[2].AsString);
               Strings.Add(Fields[1].AsString);
          end;
      end
      else if Trim(Fields[0].AsString) = '3' then
      begin
          with cd_Posrkcd.ComboItems.Add do
          begin
               Strings.Add(Fields[2].AsString);
               Strings.Add(Fields[1].AsString);
          end;
      end;

      Next;
    end;
  end;

    with GADMCOS do
    begin
      CDSet005Z.Active := False;   // 비직원직종
      CDSet005Z.Active := True;

      CDSet005.Active := False;    //
      CDSet005.Active := True;
    end;
    CDSetZIP.Active := False;    //
    CDSetZIP.Active := True;

    //---------------------------------------------------------------------------
    // Description	: 공통코드테이블을 조회한다.(직급)
    // Relational Table: CCCODEST
    //---------------------------------------------------------------------------
    CDSet007Z.Active := False;           // 비직원직급
    CDSet007Z.Active := True;


    lb_brth.Caption :='';
    Edit_ID.SetFocus;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9000S.FormClose(Sender: TObject; var Action: TCloseAction);
begin

  GA9000S := nil;
  Action := caFree;
end;

procedure TGA9000S.bbt_inputClick(Sender: TObject);
begin
  if (CDSetnm.Modified) or ( CDSetnm.State in [dsEdit, dsInsert] ) then
  begin
    MessageDlg('변경된 내용이 있습니다 ! 변경된 내용을 먼저 저장하세요...', mtWarning, [mbOk], 0);
    bbt_save.SetFocus;
    Exit;
  end;

  Edit_ID.Enabled := True;

  Edit_NM.SetFocus;
end;

procedure TGA9000S.bbt_findClick(Sender: TObject);
var
  sed_ID : String; 
begin
  if Length(Trim(Edit_ID.Text)) = 0  then
  begin
     MessageDlg('개인번호를 입력하세요 !', mtWarning, [mbOk], 0);
     Exit;
  end;

  if Length(Trim(Edit_ID.Text))  < 2  then
  begin
     MessageDlg('개인번호는 2자리 이상입니다 !', mtWarning, [mbOk], 0);
     Edit_ID.SelectAll;
     Edit_ID.SetFocus;
     Exit;
  end;

  Try
    Screen.Cursor := crHourGlass;

    sed_ID := Edit_ID.Text;

    qry_find(sed_ID,Sender);

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9000S.bbt_saveClick(Sender: TObject);
var
   mBRTH_CLS,mCARD : String;
   va_name :String ;
begin
   if Length(Trim(Edit_ID.Text)) = 0 then
   begin
      MessageDlg('개인번호를 입력하십시오 !', mtWarning, [mbOk], 0);
      Edit_ID.SetFocus;
      Exit;
   end;

   if Length(Trim(Edit_NM.Text)) = 0 then
   begin
      MessageDlg('성명을 입력하십시오 !', mtWarning, [mbOk], 0);
      Edit_NM.SetFocus;
      Exit;
   end;

   if Length(Trim(Edit_SSN.Text)) = 0 then
   begin
      MessageDlg('주민등록번호를 입력하십시오 !', mtWarning, [mbOk], 0);
      Edit_SSN.SetFocus;
      Exit;
   end;

   lb_brth.Caption := '';

   try
     Screen.Cursor := crHourGlass;

     if (sInsert_chk = 'Edit') or (sInsert_chk = 'Insert') then
     begin

       //양력음력구분
       if CheckBox4.State = cbChecked then
          mBRTH_CLS  := '음'
       else
          mBRTH_CLS  := '양';

       //신분증발급여부
       if CheckBox1.State = cbChecked then
          mCARD := 'Y'
       else
          mCARD := 'N';

       try

         if sInsert_chk = 'Edit' then
         begin
              P_GAINSABT_UPDATE(  Edit_ID.Text,
                                  Edit_NM.Text,
                                  Edit_ENG_NM.Text,
                                  Edit_HANMUN.Text,
                                  Edit_SSN.Text,         
                                  Edit_BRTH.Text,        
                                  mBRTH_CLS,
                                  Trim(cb_Jobtypecd.ColumnItems[cb_Jobtypecd.ItemIndex,1]),
                                  Trim(cd_Deptcd.ColumnItems[cd_Deptcd.ItemIndex,1]),
                                  Trim(cd_Costuntcd.ColumnItems[cd_CostUntcd.ItemIndex,1]),
                                  Edit_IN_DTE.Text,
                                  Edit_RET_DTE.Text,
                                  Edit_ADDR.Text,
                                  Edit_ADDR_ZIP.Text,
                                  Edit_HOUSE_TEL.Text,
                                  Edit_INTEL.Text,       
                                  Edit_PAGER_NO.Text,
                                  Edit_HPHONE_NO.Text,   
                                  Edit_ADDR2.Text,
                                  Edit_LICNO.Text,       
                                  Edit_REGIT_NO.Text,
                                  Edit_EMAIL_ADDR.Text,
                                  Edit_ACCNO.Text,       
                                  Edit_COMP_NM.Text,     
                                  DateToStr2(NOW),
                                  s_UserID,
                                  Edit_GAUN.Text,
                                  Edit_GIJANG.Text,      
                                  Edit_SOMEA.Text,       
                                  mCARD,
                                  Edit_JOBTYPE_EM.Text,
                                  Trim(cd_Posrkcd.ColumnItems[cd_Posrkcd.ItemIndex,1]),
                                  Edit_SUBJECT.Text,
                                  Edit_ADM_DTE.Text  );
         end
         else
         begin
              P_GAINSABT_INSERT(  Edit_ID.Text,
                                  Edit_NM.Text,
                                  Edit_ENG_NM.Text,
                                  Edit_HANMUN.Text,
                                  Edit_SSN.Text,
                                  Edit_BRTH.Text,
                                  mBRTH_CLS,
                                  Trim(cb_Jobtypecd.ColumnItems[cb_Jobtypecd.ItemIndex,1]),
                                  Trim(cd_Deptcd.ColumnItems[cd_Deptcd.ItemIndex,1]),
                                  Trim(cd_Costuntcd.ColumnItems[cd_CostUntcd.ItemIndex,1]),
                                  Edit_IN_DTE.Text,
                                  Edit_RET_DTE.Text,
                                  Edit_ADDR.Text,
                                  Edit_ADDR_ZIP.Text,
                                  Edit_HOUSE_TEL.Text,
                                  Edit_INTEL.Text,
                                  Edit_PAGER_NO.Text,
                                  Edit_HPHONE_NO.Text,
                                  Edit_ADDR2.Text,
                                  Edit_LICNO.Text,
                                  Edit_REGIT_NO.Text,
                                  Edit_EMAIL_ADDR.Text,
                                  Edit_ACCNO.Text,
                                  Edit_COMP_NM.Text,
                                  DateToStr2(NOW),
                                  s_UserID,
                                  Edit_GAUN.Text,
                                  Edit_GIJANG.Text,
                                  Edit_SOMEA.Text,
                                  mCARD,
                                  Edit_JOBTYPE_EM.Text,
                                  Trim(cd_Posrkcd.ColumnItems[cd_Posrkcd.ItemIndex,1]),
                                  Edit_SUBJECT.Text,
                                  Edit_ADM_DTE.Text  );
         end;


////2008.06.24원내생 입력시 OCS상에 입력해주기 위해서-START

///1.user table 입력 -start
      IF  COPY(TRIM(Edit_ID.Text),1,1) ='S' THEN  BEGIN

       if (strtoint(COPY(TRIM(Edit_ID.Text),3,3)) >= 0 ) and  (strtoint(COPY(TRIM(Edit_ID.Text),3,3)) < 10 ) then
            va_name :=  Edit_NM.Text + COPY(TRIM(Edit_ID.Text),5,1)
       else if  (strtoint(COPY(TRIM(Edit_ID.Text),3,3)) >= 10 ) and  (strtoint(COPY(TRIM(Edit_ID.Text),3,3)) < 100 ) then
            va_name :=  Edit_NM.Text + COPY(TRIM(Edit_ID.Text),4,2)
       else if  (strtoint(COPY(TRIM(Edit_ID.Text),3,3)) >= 100 )  then
            va_name :=  Edit_NM.Text + COPY(TRIM(Edit_ID.Text),3,3);



         Edit1.Text := va_name ;
         Edit2.Text := s_UserID;

         if (Edit_RET_DTE.Text = ' ')   then
            Edit_RET_DTE.Text :='29991231' ;



        with CDuser do begin

            Sql.Clear;
            Sql.Add('if not exists (                                     '
                  + '   select hname                                     '
                  + '   from jocs.dbo.cousermt                            '
                  + '   where userid  = ''' + Edit_ID.Text + ''' )      '
                  + 'begin                                               '
                  + '      insert into jocs.dbo.cousermt (                '
                  + '                                    userid  ,       '
                  + '                                    hname   ,       '
                  + '                                    hosptype,       '
                  + '                                    pwupdtt ,       '
                  + '                                    password,       '
                  + '                                    workdept,       '
                  + '                                    yyyymmdd,       '
                  + '                                    lsupsn  ,       '
                  + '                                    groupw  ,       '
                  + '                                    groupb  ,       '
                  + '                                    meddept ,       '
                  + '                                    seq1    ,       '
                  + '                                    seq2    ,       '
                  + '                                    seq3    ,       '
                  + '                                    seq4  )         '
                  + '      values (                                      '
                  + '              ''' + Trim(Edit_ID.Text) + '''  ,     '
                  + '              ''' + Trim(Edit1.Text) + '''    ,     '// ''' + Trim(Edit_NM.Text) + ''' ,      '   //이름+사번 뒷번호
                  + '              ''D0''                          ,     '
                  + '              getdate()                       ,     '
                  + '              ''' + Trim(Edit_ID.Text) + '''  ,     '
                  + '              ''11''                          ,     '
                  + '              ''' +Trim(Edit_RET_DTE.Text) + ''' ,  '
                  + '              ''' + Trim(Edit2.Text) + '''    ,     '
                  + '              ''DO''                          ,     '
                  + '              ''08''                          ,     '
                  + '              ''11''                          ,     '
                  + '               999                            ,     '
                  + '               999                            ,     '
                  + '               999                            ,     '
                  + '               999                            )     '
                  + '      return                                        '
                  + 'end                                                 '
                  + 'else begin                                          '
                  + '  update jocs.dbo.cousermt                           '
                  + '  set yyyymmdd = ''' +Trim(Edit_RET_DTE.Text) + ''','
                  + '      hname    = ''' + Trim(Edit1.Text) + '''      ,'
                  + '      lsupsn   = ''' + Trim(Edit2.Text) + '''      ,'
                  + '     pwupdtt  =   getdate()                         '
                  + '  where userid = ''' + Trim(Edit_ID.Text) + '''     '
                  + '     return                                         '
                  + 'end                                                 ');

                ExecSql;
         End ;
///1.user table 입력 -end

///2.OCS 에서 MDO사용 프로그램 등록  -start
          with CDuser1 do begin

            Sql.Clear;
            Sql.Add( 'if not exists (                                     '
                   + '   select userid                                    '
                   + '   from jocs.dbo.coexusrt                            '
                   + '   where userid =''' + Trim(Edit_ID.Text) + '''  )  '
                   + 'Begin                                               '
                   + 'insert into jocs.dbo.coexusrt ( userid               '
                   + '                      ,rtbl                         '
                   + '                      ,grade                        '
                   + '                      ,secret)                      '
                   + '          values(  ''' + Trim(Edit_ID.Text) + '''   '
                   + '                   ,''MDO''                         '
                   + '                   ,''01''                          '
                   + '                   ,''01'')                         '
                   + '     return                                         '
                   + 'End                                                 ');
         
                ExecSql;
         End ;
///2.OCS 에서 MDO사용 프로그램 등록 -end

///3.OCS 에서 진료실의사 등록 -start
            with CDuser2 do begin

            Sql.Clear;
            Sql.Add( 'delete from  jocs.dbo.apotuser                  '
                   + 'where userid = ''' + Trim(Edit_ID.Text) + '''  '
                   + '    and meddept  <> ''21''                     '
                   + 'insert into jocs.dbo.apotuser (meddept          '
                   + '                              ,userid          '
                   + '                              ,editid          '
                   + '                              ,editdate )      '
                   + '  values( ''11''                               '
                   + '         ,''' + Trim(Edit_ID.Text) + '''       '
                   + '         ,''' + Trim(Edit2.Text) + '''         '
                   + '         , getdate()                    )      ');

                ExecSql;
         End ;
///3.OCS 에서 진료실의사 등록 -end;

      END;

////2008.07.08원내생 입력시 OCS상에 입력해주기 위해서-END

       MessageDlg('저장되었습니다 !', mtWarning, [mbOk], 0);
       sInsert_chk := 'Abort';
      except
      end;
     END;
   finally
     Screen.Cursor := crDefault;
     Edit_ID.SelectAll;
     Edit_ID.SetFocus;
   end;

end;

procedure TGA9000S.bbt_closeClick(Sender: TObject);
begin
   GA9000S.Close;
end;

procedure TGA9000S.Edit_IDKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if Length(Trim(Edit_ID.Text)) = 0 then
      begin
         MessageDlg('개인번호를 입력하세요 !', mtWarning, [mbOk], 0);
         Exit;
      end;

      bbt_findClick(Sender);
   end;
end;

procedure TGA9000S.bbt_zipClick(Sender: TObject);
var
  sString : String;
begin
   if ( ed_dong.Text = '' ) then
   begin
     MessageDlg('해당 동을 입력하세요 !', mtWarning, [mbOk], 0);
     ed_dong.SetFocus;
     exit;
   end;
   
   Try
     Screen.Cursor := crHourGlass;

     GA9810S := TGA9810S.create(nil);

     GA9810S.CDSetzip.Close;
     GA9810S.CDSetzip.SQL.Clear;

     sString := ' SELECT ZIPCODE, ZIPNM FROM GAZIPNOT '
               +' WHERE ZIPNM LIKE ''%' + Trim(ed_dong.Text) + '%'' '
               +' ORDER BY ZIPNM';

     GA9810S.CDSetzip.SQL.Text := sString;
     GA9810S.CDSetzip.Open;

     Screen.Cursor := crDefault;

     if GA9810S.showModal = mrOk then
     begin
       Edit_ADDR_ZIP.Text := GA9810S.CDSetzip.FieldByName('ZIPCODE').Value ;
       Edit_ADDRZIP.Text := GA9810S.CDSetzip.FieldByName('ZIPNM').Value ;
       Edit_ADDR.SetFocus;
     end;

   finally
     GA9810S.Free;
     Screen.Cursor := crDefault;
   end;

end;

procedure TGA9000S.ed_dongKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   //enter 키 눌렀을때
   if ( key = vk_return )  then
     bbt_zipClick(Sender);
end;

procedure TGA9000S.DSnmDataChange(Sender: TObject; Field: TField);
var
   sBirth : string;
begin

   if (CDSetnm.FieldByName('BRTH_CLS').AsString  = '음' ) and
      (CheckBox4.State = cbChecked )                    then
   begin
      sBirth :=  '1999' + copy(CDSetnm.FieldByName('BRTH').AsString,5,4);
      sBirth :=  Copy(Lunar2Solar(sBirth,0),5,4);
      Insert('월 ', sBirth, 3);
      Insert('일', sBirth,8);
      lb_brth.Caption := sBirth;
   end;
end;

procedure TGA9000S.dblcbx_JobTypeEnter(Sender: TObject);
begin
  Remove_Field := (Sender as TDBLookupCombobox).Field;
end;

procedure TGA9000S.qry_find(sID : String;Sender :TObject);
var
   sed_ID : String;
begin
  try
    Screen.Cursor := crHourGlass;

    ed_dong.Clear;

    sed_ID := sID;

    Open_DataSet_Procedure(sed_ID);

    if (Length(sed_ID) > 0) and (CDSetnm.IsEmpty)  then
    begin
       if Messagedlg('직원이 없습니다. 신규 입력하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
       begin
         sInsert_chk := 'Abort';
         Edit_ID.Clear;
         Exit;
       end
       else
       begin
         bbt_inputClick(Sender);
         sed_ID := '';
         sInsert_chk := 'Insert';
         Exit;
       end;
    end
    else
    begin
      // 직종
      GADMCOS.CDSet005.Active := False;
      GADMCOS.CDSet005.Active := True;

      //-------------------------------------------------------------------------
      // Description	: 공통부서테이블을 조회한다.(인사사용만)
      // Relational Table: CCCODEST
      //-------------------------------------------------------------------------
      GADMCOS.CDSet099.Active := False;
      GADMCOS.CDSet099.Active := True;

      // 부서
      GADMCOS.CDSet_dept.Active := False;
      GADMCOS.CDSet_dept.Active := True;

      //---------------------------------------------------------------------------
      // Description	: 우편번호테이블을 조회한다.
      // Relational Table: GAZIPNOT
      //---------------------------------------------------------------------------
      GADMCOS.CDSetZIP.Active := False;
      GADMCOS.CDSetZIP.Active := True;
    end;

    DisPlay_Open_DataSet_Procedure;
    sInsert_chk := 'Edit';
//양력음력 조회시
   if CDSetnm.FieldByName('BRTH_CLS').AsString  = '양' then
   begin
      lb_brth.Caption := '';
   end;

   if CDSetnm.FieldByName('BRTH_CLS').AsString  = '' then
   begin
      lb_brth.Caption := '';
   end;

   if CDSetnm.FieldByName('BRTH_CLS').AsString  = '음' then
     CheckBox4.Checked := True
   else
     CheckBox4.Checked := False;

   //신분증발급여부
   if CDSetnm.FieldByName('CARD').AsString  = 'Y' then
     CheckBox1.Checked := True
   else
     CheckBox1.Checked := False;


   CDSet_Potho_Open(Edit_ID.Text);

       //사진정보를 Load한다.
(*
    //CDSetphoto.Active    := False;
    CDSetphoto.TableName := 'GAPHOTOT';
    CDSetphoto.Filter    := 'ID = ''' + sed_ID + '''';
    CDSetphoto.Filtered  := True;
    CDSetphoto.Active    := True;
*)
   finally
     Screen.Cursor := crDefault ;//모래시계끝
   end;
end;

procedure TGA9000S.qry_Clear;
var
   sed_ID : String;
begin
  try
    ed_dong.Clear;

    CheckBox4.Checked := False;

    Screen.Cursor := crHourGlass;

    CDSetnm.Active   := False;
    CDSetnm2.Active  := False;
    CDSetphoto.Active:= False;

   finally
     Screen.Cursor := crDefault ;//모래시계끝
   end;
end;



procedure TGA9000S.CDSet_Potho_Open(ID : String);
begin
    with CDSetphoto1 do
    begin
        Sql.Clear;
        Sql.Add('SELECT * FROM GAPHOTOT');
        Sql.Add(' WHERE ID = ' + '''' + Trim(ID) + ''' ');
        Open;
    end;
end;



procedure TGA9000S.CDSetnmNewRecord(DataSet: TDataSet);
begin

  Edit_RET_DTE.ReadOnly       := False;
  //Edit_IN_DTE.ReadOnly := False;


  Edit_RET_DTE.Color          := clWindow;
  //Edit_IN_DTE.Color := clWindow;


  Edit_RET_DTE.TabStop        := True;
end;

procedure TGA9000S.bbt_ClearClick(Sender: TObject);
begin
//keybd_event
  try
    Screen.Cursor := crHourGlass ;//모래시계시작
    Clear_Edit_Box;
    Edit_ID.SetFocus;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA9000S.Edit_SSNExit(Sender: TObject);
begin
   //주민등록번호의 유효성을 체크한다.
   if Trim(Edit_SSN.Text) <> '' then
   begin
     if SSNcheck(Edit_SSN.Text) then
     begin
         Edit_BRTH.Text := '19' + Copy(Edit_SSN.Text, 1, 6);
     end;
   end;
end;

procedure TGA9000S.Edit_NMKeyPress(Sender: TObject; var Key: Char);
begin
   if (Key = #13) and (Length(Trim(Edit_NM.Text)) > 0) then
   begin
     Try
       Screen.Cursor  := crHourGlass;

       GA1001S := TGA1001S.Create(Self);

       with GA1001S do
       begin
         //----------------------------------------------------------------------
         // Description	: 직원뷰를 조회한다
         // Relational Table: GAINSAMV
         //----------------------------------------------------------------------
         EPnmv.Active   := False;
         EPnmv.Filter   := 'NM LIKE ''%' + Trim(Edit_NM.Text) + '%''';
         EPnmv.Filtered := True;
         DSnm.DataSet   := EPnmv;
         EPnmv.Active   := True;

         if EPnmv.IsEmpty then
         begin
           MessageDlg('동일명이 없습니다 !', mtWarning, [mbOk], 0);
           Free;
           Exit;
         end;

         //동명이인이 없을경우 조회한다
         if ( EPnmv.RecordCount = 1 ) then
         begin
            Edit_ID.Text := GA1001S.EPnmv.FieldByName('ID').AsString;
            bbt_findClick(Sender);
            Free;
            Exit;
         end;

         Screen.Cursor  := crDefault;

         //동명이인이 있을 경우 화면을 띄운다
         if ShowModal = mrOk then
         begin
            Edit_ID.Text := GA1001S.EPnmv.FieldByName('ID').AsString;
            Free;
            bbt_findClick(Sender);
         end;
       end;

     finally
       Screen.Cursor  := crDefault;
     end;
   end;
end;

procedure TGA9000S.dblcbx_posrkKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
  begin
    CDSetnm.Edit;
    Remove_Field.Value := '';
  end;
end;

procedure TGA9000S.dblcbx_posrkEnter(Sender: TObject);
begin
  Remove_Field := (Sender as TDBLookupCombobox).Field;
end;

procedure TGA9000S.Edit_IN_DTEExit(Sender: TObject);
begin
   //날짜의 유효성을 체크한다.
   DATEcheck(Edit_IN_DTE.Text);
end;

procedure TGA9000S.Edit_RET_DTEExit(Sender: TObject);
begin
   //날짜의 유효성을 체크한다.
   DATEcheck(Edit_RET_DTE.Text);
end;

procedure TGA9000S.Edit_ADM_DTEExit(Sender: TObject);
begin
   //날짜의 유효성을 체크한다.
   DATEcheck(Edit_ADM_DTE.Text);
end;

procedure TGA9000S.bbt_deleteClick(Sender: TObject);
begin
   //recordcount가 0보다 큰경우 삭제가 이루어지도록 설정.
   if Trim(Edit_ID.Text) <> '' then
   begin
      case MessageDlg('상근비직원정보를 삭제하시겠습니까?' +#10#13+ '삭제하면 복구할 수 없습니다.', mtConfirmation, [mbYes, mbNo], 0) of
        mrYes :
          begin
            P_GAINSABT_DELETE(Edit_ID.Text);
            Clear_Edit_Box;
            MessageDlg('삭제되었습니다 !', mtWarning, [mbOk], 0);
          end;
      end;
   end;

end;



procedure TGA9000S.DisPlay_Open_DataSet_Procedure;
begin
  with  CDSetnm do
  begin
    Edit_ID.Text         := FieldByName('ID').AsString;
    Edit_SSN.Text        := FieldByName('SSN').AsString;
    Edit_HANMUN.Text     := FieldByName('HANMUN_NM').AsString;
    Edit_ENG_NM.Text     := FieldByName('ENG_NM').AsString;
    Edit_NM.Text         := FieldByName('NM').AsString;
    Edit_BRTH.Text       := FieldByName('BRTH').AsString;
    Edit_JOBTYPE_EM.Text := FieldByName('JOBTYPE_ENM').AsString;
    cd_deptcd.ItemIndex := cd_deptcd.ComboItems.IndexInColumnOf(1,FieldByName('DEPT_CD').AsString);
    cd_Posrkcd.ItemIndex := cd_Posrkcd.ComboItems.IndexInColumnOf(1,FieldByName('POSRK_CD').AsString);
    cd_costuntcd.ItemIndex := cd_costuntcd.ComboItems.IndexInColumnOf(1,FieldByName('COST_UNT_CD').AsString);
    cb_Jobtypecd.ItemIndex := cb_Jobtypecd.ComboItems.IndexInColumnOf(1,FieldByName('JOBTYPE_CD').AsString);

    Edit_COMP_NM.Text    := FieldByName('COMP_NM').AsString;
    Edit_IN_DTE.Text     := FieldByName('IN_DTE').AsString;
    Edit_RET_DTE.Text    := FieldByName('RET_DTE').AsString;
    Edit_ADDR_ZIP.Text   := FieldByName('ADDR_ZIP').AsString;
    Edit_ADDRZIP.Text   := FieldByName('Lu_Zip_Name').AsString;
    Edit_ADDR.Text       := FieldByName('ADDR').AsString;
    Edit_ADDR2.Text      := FieldByName('ADDR2').AsString;
    Edit_INTEL.Text      := FieldByName('INTEL').AsString;
    Edit_HOUSE_TEL.Text  := FieldByName('HOUSE_TEL').AsString;
    Edit_PAGER_NO.Text   := FieldByName('PAGER_NO').AsString;
    Edit_HPHONE_NO.Text  := FieldByName('HPHONE_NO').AsString;
    Edit_REGIT_NO.Text   := FieldByName('REGIT_NO').AsString;
    Edit_LICNO.Text      := FieldByName('LICNO').AsString;
    Edit_ACCNO.Text      := FieldByName('ACCNO').AsString;
    Edit_SUBJECT.Text    := FieldByName('SUBJECT').AsString;
    Edit_EMAIL_ADDR.Text := FieldByName('EMAIL_ADDR').AsString;
    Edit_GAUN.Text       := FieldByName('GAUN').AsString;
    Edit_GIJANG.Text     := FieldByName('GIJANG').AsString;
    Edit_SOMEA.Text      := FieldByName('SOMEA').AsString;
    sInsert_chk := 'Edit';
  end;
end;


procedure TGA9000S.Open_DataSet_Procedure(ID : String);
begin
  with  CDSetnm do
  begin
      Sql.Clear;
      Sql.Add('SELECT * FROM GAINSABT ');
      Sql.Add(' WHERE ID = ' + '''' + Trim(ID) + ''' ');
      Sql.Add('    OR NM = ' + '''' + Trim(ID) + ''' ');
      Open;
  end;
end;


procedure TGA9000S.Clear_Edit_Box;
var
  i : Integer;
  Temp : TComponent;
begin
  for i := 0 to ComponentCount - 1 do
  begin
    Temp := Components[i];
    if (Temp is TDBLookupComboBox) then
    begin
      (Temp as TDBLookupComboBox).KeyValue := '';
    end
    else if (Temp is TMaskEdit) then
    begin
      (Temp as TMaskEdit).Text := '';
    end
    else if (Temp is TColumnComboBox) then
    begin
      (Temp as TColumnComboBox).ItemIndex := -1;
    end
    else if (Temp is TEdit) then
    begin
      (Temp as TEdit).Text := '';
    end;
  end;
end;

procedure TGA9000S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (key = vk_F11)  then
  begin
    try
      Screen.Cursor := crHourGlass ;//모래시계시작
      qry_find('',Sender);

      Edit_ID.Clear;

    finally
      Screen.Cursor := crDefault ;//모래시계끝
    end;
  end
  else if (key = vk_F12)  then
  begin
    bbt_saveClick(Sender);
  end;
end;

procedure TGA9000S.P_GAINSABT_DELETE(ID : String);
begin
  with  CDSetnm2 do
  begin
    Sql.Clear;
    Sql.Add('DELETE FROM GAINSABT');
    Sql.Add('WHERE ID = ' + '''' + Trim(ID) + '''');
    ExecSql;
  end;
end;


procedure TGA9000S.P_GAINSABT_INSERT( ID          : String ;
                                      NM          : String ;
                                      ENG_NM      : String ;
                                      HANMUN_NM   : String ;
                                      SSN         : String ;
                                      BRTH        : String ;
                                      BRTH_CLS    : String ;
                                      JOBTYPE_CD  : String ;
                                      DEPT_CD     : String ;
                                      COST_UNT_CD : String ;
                                      IN_DTE      : String ;
                                      RET_DTE     : String ;
                                      ADDR        : String ;
                                      ADDR_ZIP    : String ;
                                      HOUSE_TEL   : String ;
                                      INTEL       : String ;
                                      PAGER_NO    : String ;
                                      HPHONE_NO   : String ;
                                      ADDR2       : String ;
                                      LICNO       : String ;
                                      REGIT_NO    : String ;
                                      EMAIL_ADDR  : String ;
                                      ACCNO       : String ;
                                      COMP_NM     : String ;
                                      EDIT_DTE    : String ;
                                      EDIT_ID     : String ;
                                      GAUN        : String ;
                                      GIJANG      : String ;
                                      SOMEA       : String ;
                                      CARD        : String ;
                                      JOBTYPE_ENM : String ;
                                      POSRK_CD    : String ;
                                      SUBJECT     : String ;
                                      ADM_DTE     : String );
begin
  begin_work(CDSetnm2);
  with  CDSetnm2 do
  begin
    Sql.Clear;
    Sql.Add('INSERT INTO GAINSABT (');
    Sql.Add(' ID          , ');
    Sql.Add(' NM          , ');
    Sql.Add(' ENG_NM      , ');
    Sql.Add(' HANMUN_NM   , ');
    Sql.Add(' SSN         , ');
    Sql.Add(' BRTH        , ');
    Sql.Add(' BRTH_CLS    , ');
    Sql.Add(' JOBTYPE_CD  , ');
    Sql.Add(' DEPT_CD     , ');
    Sql.Add(' COST_UNT_CD , ');
    Sql.Add(' IN_DTE      , ');
    Sql.Add(' RET_DTE     , ');
    Sql.Add(' ADDR        , ');
    Sql.Add(' ADDR_ZIP    , ');
    Sql.Add(' HOUSE_TEL   , ');
    Sql.Add(' INTEL       , ');
    Sql.Add(' PAGER_NO    , ');
    Sql.Add(' HPHONE_NO   , ');
    Sql.Add(' ADDR2       , ');
    Sql.Add(' LICNO       , ');
    Sql.Add(' REGIT_NO    , ');
    Sql.Add(' EMAIL_ADDR  , ');
    Sql.Add(' ACCNO       , ');
    Sql.Add(' COMP_NM     , ');
    Sql.Add(' EDIT_DTE    , ');
    Sql.Add(' EDIT_ID     , ');
    Sql.Add(' GAUN        , ');
    Sql.Add(' GIJANG      , ');
    Sql.Add(' SOMEA       , ');
    Sql.Add(' CARD        , ');
    Sql.Add(' JOBTYPE_ENM , ');
    Sql.Add(' POSRK_CD    , ');
    Sql.Add(' SUBJECT     , ');
    Sql.Add(' ADM_DTE     ) ');
    Sql.Add(' VALUES      ( ');
    Sql.Add(' ' + '''' + Trim(ID         ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(NM         ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(ENG_NM     ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(HANMUN_NM  ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(SSN        ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(BRTH       ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(BRTH_CLS   ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(JOBTYPE_CD ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(DEPT_CD    ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(COST_UNT_CD) + '''  , ');
    Sql.Add(' ' + '''' + Trim(IN_DTE     ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(RET_DTE    ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(ADDR       ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(ADDR_ZIP   ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(HOUSE_TEL  ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(INTEL      ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(PAGER_NO   ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(HPHONE_NO  ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(ADDR2      ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(LICNO      ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(REGIT_NO   ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(EMAIL_ADDR ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(ACCNO      ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(COMP_NM    ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(EDIT_DTE   ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(EDIT_ID    ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(GAUN       ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(GIJANG     ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(SOMEA      ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(CARD       ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(JOBTYPE_ENM) + '''  , ');
    Sql.Add(' ' + '''' + Trim(POSRK_CD   ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(SUBJECT    ) + '''  , ');
    Sql.Add(' ' + '''' + Trim(ADM_DTE    ) + '''  ) ');
    Memo1.Text := Sql.Text;
    ExecSql;
  end;
  commit_work(CDSetnm2);
end;


procedure TGA9000S.P_GAINSABT_UPDATE( ID          : String ;
                                      NM          : String ;
                                      ENG_NM      : String ;
                                      HANMUN_NM   : String ;
                                      SSN         : String ;
                                      BRTH        : String ;
                                      BRTH_CLS    : String ;
                                      JOBTYPE_CD  : String ;
                                      DEPT_CD     : String ;
                                      COST_UNT_CD : String ;
                                      IN_DTE      : String ;
                                      RET_DTE     : String ;
                                      ADDR        : String ;
                                      ADDR_ZIP    : String ;
                                      HOUSE_TEL   : String ;
                                      INTEL       : String ;
                                      PAGER_NO    : String ;
                                      HPHONE_NO   : String ;
                                      ADDR2       : String ;
                                      LICNO       : String ;
                                      REGIT_NO    : String ;
                                      EMAIL_ADDR  : String ;
                                      ACCNO       : String ;
                                      COMP_NM     : String ;
                                      EDIT_DTE    : String ;
                                      EDIT_ID     : String ;
                                      GAUN        : String ;
                                      GIJANG      : String ;
                                      SOMEA       : String ;
                                      CARD        : String ;
                                      JOBTYPE_ENM : String ;
                                      POSRK_CD    : String ;
                                      SUBJECT     : String ;
                                      ADM_DTE     : String );
begin
  Begin_work(CDSetnm2);
  with  CDSetnm2 do
  begin
    Sql.Clear;
    Sql.Add('UPDATE GAINSABT SET');
    Sql.Add(' NM          = ' + '''' + Trim(NM         ) + '''  , ');
    Sql.Add(' ENG_NM      = ' + '''' + Trim(ENG_NM     ) + '''  , ');
    Sql.Add(' HANMUN_NM   = ' + '''' + Trim(HANMUN_NM  ) + '''  , ');
    Sql.Add(' SSN         = ' + '''' + Trim(SSN        ) + '''  , ');
    Sql.Add(' BRTH        = ' + '''' + Trim(BRTH       ) + '''  , ');
    Sql.Add(' BRTH_CLS    = ' + '''' + Trim(BRTH_CLS   ) + '''  , ');
    Sql.Add(' JOBTYPE_CD  = ' + '''' + Trim(JOBTYPE_CD ) + '''  , ');
    Sql.Add(' DEPT_CD     = ' + '''' + Trim(DEPT_CD    ) + '''  , ');
    Sql.Add(' COST_UNT_CD = ' + '''' + Trim(COST_UNT_CD) + '''  , ');
    Sql.Add(' IN_DTE      = ' + '''' + Trim(IN_DTE     ) + '''  , ');
    Sql.Add(' RET_DTE     = ' + '''' + Trim(RET_DTE    ) + '''  , ');
    Sql.Add(' ADDR        = ' + '''' + Trim(ADDR       ) + '''  , ');
    Sql.Add(' ADDR_ZIP    = ' + '''' + Trim(ADDR_ZIP   ) + '''  , ');
    Sql.Add(' HOUSE_TEL   = ' + '''' + Trim(HOUSE_TEL  ) + '''  , ');
    Sql.Add(' INTEL       = ' + '''' + Trim(INTEL      ) + '''  , ');
    Sql.Add(' PAGER_NO    = ' + '''' + Trim(PAGER_NO   ) + '''  , ');
    Sql.Add(' HPHONE_NO   = ' + '''' + Trim(HPHONE_NO  ) + '''  , ');
    Sql.Add(' ADDR2       = ' + '''' + Trim(ADDR2      ) + '''  , ');
    Sql.Add(' LICNO       = ' + '''' + Trim(LICNO      ) + '''  , ');
    Sql.Add(' REGIT_NO    = ' + '''' + Trim(REGIT_NO   ) + '''  , ');
    Sql.Add(' EMAIL_ADDR  = ' + '''' + Trim(EMAIL_ADDR ) + '''  , ');
    Sql.Add(' ACCNO       = ' + '''' + Trim(ACCNO      ) + '''  , ');
    Sql.Add(' COMP_NM     = ' + '''' + Trim(COMP_NM    ) + '''  , ');
    Sql.Add(' EDIT_DTE    = ' + '''' + Trim(EDIT_DTE   ) + '''  , ');
    Sql.Add(' EDIT_ID     = ' + '''' + Trim(EDIT_ID    ) + '''  , ');
    Sql.Add(' GAUN        = ' + '''' + Trim(GAUN       ) + '''  , ');
    Sql.Add(' GIJANG      = ' + '''' + Trim(GIJANG     ) + '''  , ');
    Sql.Add(' SOMEA       = ' + '''' + Trim(SOMEA      ) + '''  , ');
    Sql.Add(' CARD        = ' + '''' + Trim(CARD       ) + '''  , ');
    Sql.Add(' JOBTYPE_ENM = ' + '''' + Trim(JOBTYPE_ENM) + '''  , ');
    Sql.Add(' POSRK_CD    = ' + '''' + Trim(POSRK_CD   ) + '''  , ');
    Sql.Add(' SUBJECT     = ' + '''' + Trim(SUBJECT    ) + '''  , ');
    Sql.Add(' ADM_DTE     = ' + '''' + Trim(ADM_DTE    ) + '''    ');
    Sql.Add(' WHERE  ID   = ' + '''' + Trim(ID    ) + '''    ');
    ExecSql;
  end;
  commit_work(CDSetnm2);
end;


procedure TGA9000S.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if ( key = #13 ) then
    begin
      SelectNext(ActiveControl as TWinControl, True, True );
      //key := #0;
    end;
end;

procedure TGA9000S.ed_dongKeyPress(Sender: TObject; var Key: Char);
begin
    if Key = #13 then
    begin
        bbt_zipClick(NIL);
    end;
end;

procedure TGA9000S.Edit_RET_DTEChange(Sender: TObject);
begin
 //       showmessage(''+Edit_RET_DTE.Text+'');
        if Edit_RET_DTE.Text ='' then
           Edit_RET_DTE.Text :='29991231';
end;

end.


