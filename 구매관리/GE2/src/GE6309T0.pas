//--------------------------------------------------------------------------------//
//  Form Id     :  GE6309S0
//  Description : 제제 출력관리 일자별 생산 내역 조회
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 2, 26
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE6309T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Grids,
  DBGrids, ComCtrls, StdCtrls, Db,     Buttons,
  ExtCtrls, Dialogs, ADODB ;

type
  TGE6309S0 = class(TForm)
    Panel1: TPanel;
    Exit: TBitBtn;
    Bbt_Print: TBitBtn;
    Bbt_Preview: TBitBtn;
    Panel2: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    DTP_F: TDateTimePicker;
    DTP_T: TDateTimePicker;
    Bbt_Srch: TBitBtn;
    DBGrid1: TDBGrid;
    DBGrid2: TDBGrid;
    rdoSort: TRadioGroup;
    DS_6309: TDataSource;
    CDS_6309: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure ExitClick(Sender: TObject);
    procedure Bbt_SrchClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure rdoSortClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE6309S0: TGE6309S0;

implementation

uses GE6309B0, DBT3, GEWait, GEFunc, DBT0, DBT1;

{$R *.DFM}

procedure TGE6309S0.FormCreate(Sender: TObject);
begin
   DTP_F.Date := Date;
   DTP_T.Date := Date;
end;

procedure TGE6309S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action   := caFree;
   GE6309S0 := nil;
end;

procedure TGE6309S0.Bbt_PreviewClick(Sender: TObject);
begin
   GE6309R0 := TGE6309R0.Create(Self);

   with GE6309R0 do
   begin
      CDS_6309.Close;
      with CDS_6309.SQL do begin
      	Clear;
        ADD('select                                                                                    ');
        ADD(' 		A.PROD_CLS || ''-'' || A.DEPT_CD || ''-'' || A.YR || ''-'' || convert(char, A.SEQ)	PRODNUM,  ');
        ADD(' 	   A.SEQ                       SEQ,           ');
        ADD(' 		A.PROD_ODR_CD							MTRCD,    ');
        ADD(' 		A.PROD_ODR_SUBCD						SUBCD,    ');
        ADD(' 		A.MAK_DTE							MAKDTE,   ');
        ADD(' 		A.PROD_DTE							PRODDTE,  ');
        ADD(' 	 A.PLAN_STCK							PLANSTCK, ');
        ADD(' 	 A.REAL_PROD							REALPROD, ');
        ADD(' 		B.MTR_NM_KOR							NMKOR,    ');
        ADD(' 	  B.SZ								SZ,               ');
        ADD(' 	  B.FRM_CLS							FRMCLS,           ');
//        ADD(' 		C.NM								NM,       ');
        ADD(' 	  D.UNT								UNT               ');
        ADD('from                                                                                      ');
        ADD('	GEPDTORT A, GEMTCDIT B, GEUSDSTT D                                    ');
        ADD('where                                                                                     ');
        ADD('        A.DEPT_CD     = '''+s_DeptCd+'''                                                           ');
        ADD('    And A.PROD_DTE between '''+FormatDateTime('yyyy-mm-dd', DTP_F.Date)+''' and '''+FormatDateTime('yyyy-mm-dd', DTP_T.Date)+'''                                              ');
        ADD('    And B.ASSET_CLS   = A.ASSET_CLS                                                       ');
        ADD('    And B.MTR_CD      = A.PROD_ODR_CD                                                     ');
        ADD('    And B.MTR_SUBCD   = A.PROD_ODR_SUBCD                                                  ');
//        ADD('    And C.ID          = A.PROD_MGT_PERS                                                   ');
        ADD('    And D.USE_DEPT_CD = A.DEPT_CD                                                         ');
        ADD('    And D.ASSET_CLS   = A.ASSET_CLS                                                       ');
        ADD('    And D.MTR_CD      = A.PROD_ODR_CD                                                     ');
        ADD('    And D.MTR_SUBCD   = A.PROD_ODR_SUBCD                                                  ');
				ADD(' order by PRODDTE, SEQ        ');
//         ParamByName('DEPTCD').value   := {'PHMAM'; //}uInfo.s_DeptCd;
//         ParamByName('DTE_F').value := FormatDateTime('yyyy-mm-dd', DTP_F.Date);
//         ParamByName('DTE_T').value := FormatDateTime('yyyy-mm-dd', DTP_T.Date);
      end;
      CDS_6309.Open;

//      CDS_6309.IndexFieldNames := 'PRODDTE;SEQ';

      QRLabel4.Caption := '출력기간 : '
                        + FormatDateTime('yyyy-mm-dd', DTP_F.Date)
                        + ' ~ '
                        + FormatDateTime('yyyy-mm-dd', DTP_T.Date);

      if (TBitBtn(Sender).Name = 'Bbt_Preview') then QuickRep1.PreviewModal
                                                else QuickRep1.Print;

      CDS_6309.Close;
      Free;
   end;
end;

procedure TGE6309S0.ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE6309S0.Bbt_SrchClick(Sender: TObject);
begin
   ShowWait(1, Self);
   Application.ProcessMessages;

   with CDS_6309 do
   begin
      Close;
      with SQL do begin
      	Clear;
        ADD('select                                                                                    ');
        ADD(' 		A.PROD_CLS || ''-'' || A.DEPT_CD || ''-'' || A.YR || ''-'' || convert(char, A.SEQ)	PRODNUM,  ');
        ADD(' 	   A.SEQ                       SEQ,           ');
        ADD(' 		A.PROD_ODR_CD							MTRCD,    ');
        ADD(' 		A.PROD_ODR_SUBCD						SUBCD,    ');
        ADD(' 		A.MAK_DTE							MAKDTE,   ');
        ADD(' 		A.PROD_DTE							PRODDTE,  ');
        ADD(' 	 A.PLAN_STCK							PLANSTCK, ');
        ADD(' 	 A.REAL_PROD							REALPROD, ');
        ADD(' 		B.MTR_NM_KOR							NMKOR,    ');
        ADD(' 	  B.SZ								SZ,               ');
        ADD(' 	  B.FRM_CLS							FRMCLS,           ');
//        ADD(' 		C.NM								NM,       ');
        ADD(' 	  D.UNT								UNT               ');
        ADD('from                                                                                      ');
        ADD('	GEPDTORT A, GEMTCDIT B, GEUSDSTT D                                    ');
        ADD('where                                                                                     ');
        ADD('        A.DEPT_CD     = '''+s_DeptCd+'''                                                           ');
        ADD('    And A.PROD_DTE between '''+FormatDateTime('yyyy-mm-dd', DTP_F.Date)+''' and '''+FormatDateTime('yyyy-mm-dd', DTP_T.Date)+'''                                              ');
        ADD('    And B.ASSET_CLS   = A.ASSET_CLS                                                       ');
        ADD('    And B.MTR_CD      = A.PROD_ODR_CD                                                     ');
        ADD('    And B.MTR_SUBCD   = A.PROD_ODR_SUBCD                                                  ');
//        ADD('    And C.ID          = A.PROD_MGT_PERS                                                   ');
        ADD('    And D.USE_DEPT_CD = A.DEPT_CD                                                         ');
        ADD('    And D.ASSET_CLS   = A.ASSET_CLS                                                       ');
        ADD('    And D.MTR_CD      = A.PROD_ODR_CD                                                     ');
        ADD('    And D.MTR_SUBCD   = A.PROD_ODR_SUBCD                                                  ');
				ADD(' order by PRODDTE, SEQ        ');
//         ParamByName('DEPTCD').value   := {'PHMAM'; //}uInfo.s_DeptCd;
//         ParamByName('DTE_F').value := FormatDateTime('yyyy-mm-dd', DTP_F.Date);
//         ParamByName('DTE_T').value := FormatDateTime('yyyy-mm-dd', DTP_T.Date);
      end;
      Open;
//      IndexFieldNames := 'PRODDTE;SEQ';

      DBGrid2.Visible     := (RecordCount > 0);

      Bbt_Preview.Enabled := (RecordCount > 0);
      Bbt_Print.Enabled   := (RecordCount > 0);
   end;

   HideWait(Self);

   if CDS_6309.RecordCount < 1 then
      begin
         Showmessage('자료가 없습니다, 확인 후 다시 하세요!!');
      end;
end;

procedure TGE6309S0.rdoSortClick(Sender: TObject);
begin
{   if (rdoSort.ItemIndex = 1) then CDSet1.IndexFieldNames := 'FRMCLS;MTRCD;PRODDTE'
                              else CDSet1.IndexFieldNames := 'MTRCD;PRODDTE';}
end;

end.
