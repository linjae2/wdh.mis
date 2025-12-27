//--------------------------------------------------------------------------------//
//  Form Id     : GE8203S0
//  Description : 제조회사 조회
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 2, 24
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE8203T0;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   StdCtrls,
   ComCtrls,
   Buttons,
   ExtCtrls,
   Grids,
   DBGrids,
   Db,
   ADODB;                                         //

type
   TGE8203S0 = class(TForm)
      DBGrid1: TDBGrid;
      Panel1: TPanel;
      rg_QuerySeq: TRadioGroup;
      bbt_Exit: TBitBtn;
      bbt_Query: TBitBtn;
      DBGrid2: TDBGrid;
      DS_Mak_Cd: TDataSource;
      DS_Mak_Nm: TDataSource;
      DS_Mtr: TDataSource;
      Edit_Srch: TEdit;
      CDSet_Mak_Cd: TADOQuery;
      CDSet_Mak_Nm: TADOQuery;
      CDSet_Mtr: TADOQuery;
      CDSet_Mak_CdMAKER_CD: TStringField;
      CDSet_Mak_CdMAKER_NM: TStringField;
      CDSet_Mak_CdNAT_YN: TStringField;
      CDSet_Mak_CdMGT_DEPT_CD: TStringField;
      CDSet_Mak_CdCalNatNm: TStringField;
      CDSet_MtrASSET_CLS: TStringField;
      CDSet_MtrMTR_CD: TStringField;
      CDSet_MtrMTR_SUBCD: TStringField;
      CDSet_MtrVENDOR_NM: TStringField;
      CDSet_MtrMTR_NM_KOR: TStringField;
      CDSet_MtrSZ: TStringField;
      CDSet_MtrUNT: TStringField;
      CDSet_MtrMtrCd: TStringField;
      CDSet_Mak_NmMAKER_CD: TStringField;
      CDSet_Mak_NmMAKER_NM: TStringField;
      CDSet_Mak_NmNAT_YN: TStringField;
      CDSet_Mak_NmMGT_DEPT_CD: TStringField;
      CDSet_Mak_NmCalNatNm: TStringField;
      procedure bbt_ExitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_QueryClick(Sender: TObject);
      procedure Edit_SrchKeyPress(Sender: TObject; var Key: Char);
      procedure DS_Mak_CdDataChange(Sender: TObject; Field: TField);
      procedure CDSet_MtrCalcFields(DataSet: TDataSet);
      procedure DS_Mak_NmDataChange(Sender: TObject; Field: TField);
      procedure rg_QuerySeqClick(Sender: TObject);
      procedure CDSet_Mak_CdCalcFields(DataSet: TDataSet);
      procedure CDSet_Mak_NmCalcFields(DataSet: TDataSet);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE8203S0: TGE8203S0;

implementation

uses DBT0,
   DBT1;

{$R *.DFM}

procedure TGE8203S0.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE8203S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GE8203S0 := nil;
   Action := caFree;
end;

procedure TGE8203S0.bbt_QueryClick(Sender: TObject);
begin
   if Edit_Srch.Text = '' then
   begin
      Showmessage('조회조건을 입력하세요!!');
      exit;
   end
   else
   begin
      case rg_QuerySeq.ItemIndex of
         0:
            begin
               CDSet_Mak_Cd.Active := False;
               with CDSet_Mak_Cd.SQL do
               begin
                  Clear;
                  ADD('SELECT A.MAKER_CD,A.MAKER_NM,          ');
                  ADD('	     A.NAT_YN,B.MGT_DEPT_CD   			  ');
                  ADD('from GEMANCOT A, GEMDMKRT B            ');
                  ADD('Where A.MAKER_CD *= B.MAKER_CD          ');
                  ADD(' And  A.MAKER_CD like ''' + Edit_Srch.Text + ''' || ''%''     ');
                  ADD('order by 1                             ');
               end;
               //              CDSet_Mak_Cd.Parameters.ParamByName('I_MAKER_CD').value := Edit_Srch.Text+'%';
               DBGrid1.DataSource := DS_Mak_Cd;
               CDSet_Mak_Cd.Active := True;
            end;
         1:
            begin
               CDSet_Mak_Nm.Active := False;
               with CDSet_Mak_Nm.SQL do
               begin
                  Clear;
                  ADD('SELECT A.MAKER_CD,	A.MAKER_NM,          ');
                  ADD('       A.NAT_YN,		B.MGT_DEPT_CD          ');
                  ADD('from GEMANCOT A, GEMDMKRT B            ');
                  ADD('Where  A.MAKER_CD *= B.MAKER_CD         ');
                  ADD('  And  A.MAKER_NM like ''%'' || ''' + Edit_Srch.Text + ''' || ''%''    ');
                  ADD(' order by 2                            ');
                  ADD('                                       ');
               end;
               //              CDSet_Mak_Nm.Parameters.ParamByName('I_MAKER_NM').value := Edit_Srch.Text+'%';
               DBGrid1.DataSource := DS_Mak_Nm;
               CDSet_Mak_Nm.Active := True;
            end;
      end;
   end;
end;

procedure TGE8203S0.Edit_SrchKeyPress(Sender: TObject; var Key: Char);
begin
   if key = #13 then
      bbt_QueryClick(Sender);
end;

procedure TGE8203S0.DS_Mak_CdDataChange(Sender: TObject; Field: TField);
begin
   if CDSet_Mak_Cd.RecordCount = 0 then
      exit;

   CDSet_Mtr.Active := False;
   with CDSet_Mtr.SQL do
   begin
      Clear;
      ADD(' select  A.ASSET_CLS,A.MTR_CD,A.MTR_SUBCD,  ');
      ADD('        C.VENDOR_NM,A.MTR_NM_KOR,A.SZ,A.UNT  ');
      ADD(' from GEMTCDIT A, GEMANCOT B, GEVNDIFT C    ');
      ADD('  Where	A.MAKER_CD  = B.MAKER_CD           ');
      ADD('   And  A.BUY_REQ_YN = ''Y''                  ');
      ADD('   And  A.VENDOR_CD = C.VENDOR_CD        		  ');
      ADD('   And  A.MAKER_CD  = ''' + CDSet_Mak_Cd.FieldByName('MAKER_CD').Value + '''           ');
   end;
   //   CDSet_Mtr.Parameters.ParamByName('I_MAKER_CD').value := CDSet_Mak_Cd.FieldByName('MAKER_CD').Value;
   CDSet_Mtr.Active := True;
end;

procedure TGE8203S0.CDSet_MtrCalcFields(DataSet: TDataSet);
begin
   with DataSet do
   begin
      FieldByName('MtrCd').Value := FieldByName('ASSET_CLS').Value
         + FieldByName('MTR_CD').Value;
   end;
end;

procedure TGE8203S0.DS_Mak_NmDataChange(Sender: TObject; Field: TField);
begin
   if CDSet_Mak_Nm.RecordCount = 0 then
      exit;
   CDSet_Mtr.Active := False;
   with CDSet_Mtr.SQL do
   begin
      Clear;
      ADD(' select  A.ASSET_CLS,A.MTR_CD,A.MTR_SUBCD,  ');
      ADD('        C.VENDOR_NM,A.MTR_NM_KOR,A.SZ,A.UNT  ');
      ADD(' from GEMTCDIT A, GEMANCOT B, GEVNDIFT C    ');
      ADD('  Where	A.MAKER_CD  = B.MAKER_CD           ');
      ADD('   And  A.BUY_REQ_YN = ''Y''                  ');
      ADD('   And  A.VENDOR_CD = C.VENDOR_CD        		  ');
      ADD('   And  A.MAKER_CD  = ''' + CDSet_Mak_Nm.FieldByName('MAKER_CD').Value + '''           ');
   end;
   CDSet_Mtr.Active := True;

end;

procedure TGE8203S0.rg_QuerySeqClick(Sender: TObject);
begin
   case rg_QuerySeq.ItemIndex of
      0: Edit_Srch.MaxLength := 5;
      1: Edit_Srch.MaxLength := 0;
   end;

   Edit_Srch.SelectAll;
   Edit_Srch.SetFocus;
end;

procedure TGE8203S0.CDSet_Mak_CdCalcFields(DataSet: TDataSet);
begin
   with DataSet do
   begin
      if FieldByName('NAT_YN').Value = '1' then
         FieldByName('CalNatNm').Value := '국내'
      else
         FieldByName('CalNatNm').Value := '국외';
   end;
end;

procedure TGE8203S0.CDSet_Mak_NmCalcFields(DataSet: TDataSet);
begin
   with DataSet do
   begin
      if FieldByName('NAT_YN').Value = '1' then
         FieldByName('CalNatNm').Value := '국내'
      else
         FieldByName('CalNatNm').Value := '국외';
   end;

end;

end.
