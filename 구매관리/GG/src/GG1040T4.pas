unit GG1040T4;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, Db, DBClient, Provider, EntProv, StdCtrls, Buttons,
  ExtCtrls;

type
  TGG1040S4 = class(TForm)
    DBGrid1: TDBGrid;
    Panel2: TPanel;
    Btn_Select: TBitBtn;
    BitBtn2: TBitBtn;
    Label1: TLabel;
    st_chkdte: TStaticText;
    procedure BitBtn2Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Btn_SelectClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GG1040S4: TGG1040S4;

implementation
uses GGDMT, GG1040T, GGFunc;
{$R *.DFM}


procedure TGG1040S4.BitBtn2Click(Sender: TObject);
begin
 

  GG1040S4.Close;
end;

procedure TGG1040S4.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GG1040S4 := nil;
  Action := caFree;
end;

procedure TGG1040S4.Btn_SelectClick(Sender: TObject);
var
i : INTEGER;
begin
  with GGDMS do
  begin
  with GG1040S0 do
  begin
  st_equipno.Caption := CDSet_CHKDTE.FieldByName('EQUIP_MGTNO').asstring;
  st_equipnm.Caption := CDSet_CHKDTE.FieldByName('MODEL_NM').asstring;
  st_deptcd.Caption  := CDSet_CHKDTE.FieldByName('ASSET_OPER_DEPT').asstring;
  st_deptnm.Caption  := CDSet_CHKDTE.FieldByName('DEPT_NM').asstring;
  ed_wkma1.Text      := CDSet_CHKDTE.FieldByName('WKMA_1').asstring;
  st_wkma1.Caption   := GetPsNm(GG1040S0.ed_wkma1.Text);
  ed_wkma2.Text      := CDSet_CHKDTE.FieldByName('WKMA_2').asstring;
  st_wkma2.Caption   := GetPsNm(GG1040S0.ed_wkma2.Text);
  ed_wkma3.Text      := CDSet_CHKDTE.FieldByName('WKMA_3').asstring;
  st_wkma3.Caption   := GetPsNm(GG1040S0.ed_wkma3.Text);
  ed_wkma1Exit(Sender);

  ned_ChkTime1.Text  := inttostr(CDSet_CHKDTE.FieldByName('WKHR_1').value);
  ned_ChkTime2.Text  := inttostr(CDSet_CHKDTE.FieldByName('WKHR_2').value);
  ned_ChkTime3.Text  := inttostr(CDSet_CHKDTE.FieldByName('WKHR_3').value);

  pn_ChkTimeSum.Caption := inttostr(GGDMS.CDSet_CHKDTE.FieldByName('WKHR_1').asinteger + GGDMS.CDSet_CHKDTE.FieldByName('WKHR_2').asinteger + GGDMS.CDSet_CHKDTE.FieldByName('WKHR_3').asinteger);

  if CDSet_CHKDTE.FieldByName('CHK_DTE').asstring <> '' then
     dtp_chkdte1.Date := StrToDate2(CDSet_CHKDTE.FieldByName('CHK_DTE').asstring)
  else
     dtp_chkdte1.Date := Date;

  GG1040S0.ed_remk.Text := CDSet_CHKDTE.FieldByName('REMK').asstring;

  end;
  end;



  with GGDMS do
    begin
    CDSet_PRE.Active := False;
    CDSet_PRE.Parameters.ParamByName('I_CODEGUBN').value    := '141';
    CDSet_PRE.Parameters.ParamByName('I_EQUIP_MGTNO').value := CDSet_CHKDTE.FieldByName('EQUIP_MGTNO').asstring;
    CDSet_PRE.Parameters.ParamByName('I_CHK_SCHDTE').value  := DateToStr2(strtodate(st_chkdte.Caption));
    CDSet_PRE.Active := True;
    if CDSet_PRE.RecordCount < 1 then

    /////장비번호 와 점검예정일이 예방정비실적명세 존재하지 않을 경우CDSET_PRE1 ===> CDSET_PRE
    begin
    cflag := 'I';
    CDSet_PRE1.Active := False;
    CDSet_PRE1.Parameters.ParamByName('I_CODEGUBN').value    := '141';
    CDSet_PRE1.Parameters.ParamByName('I_EQUIP_MGTNO').value := CDSet_CHKDTE.FieldByName('EQUIP_MGTNO').asstring;
    CDSet_PRE1.Active := True;

      if CDSet_PRE1.RecordCount <> 0 then
      begin
      CDSet_PRE1.First;
      i := 0;
      while not CDSET_PRE1.EOF do
      begin
        inc(i);
        CDSET_PRE.Append;
        CDSet_PRE.FieldByName('EQUIP_MGTNO').value := CDSet_PRE1.FieldByName('EQUIP_MGTNO').Asstring;//장비관리번호
        CDSet_PRE.FieldByName('CHK_SCHDTE').value := CDSet_CHKDTE.FieldByName('CHK_DTE').asstring; //접검예정일
        CDSet_PRE.FieldByName('PM_CD').value := CDSet_PRE1.FieldByName('PM_CD').Asstring; //PM코드
        CDSet_PRE.FieldByName('CODNAME').value := CDSet_PRE1.FieldByName('CODNAME').Asstring; //PM코드명
        CDSet_PRE.FieldByName('CHK_RSLT').value := 'N';  //점검결과 N으로 SETTING
        CDSet_PRE.FieldByName('lineno').value      := inttostr(i);
        CDSET_PRE1.Next;
      end;
      end;

    end
    else
    begin
    cflag := 'E';
    i := 0;
      CDSet_PRE.First;
      while not CDSet_PRE.EOF do
       begin
         CDSet_PRE.Edit;
         INC(i);
         CDSet_PRE.FieldByName('lineno').Value := inttostr(i);
         CDSet_PRE.Next;
       end;


    end;
    end;
    ////////////////////////////

  Close;
end;

procedure TGG1040S4.DBGrid1DblClick(Sender: TObject);
begin
  Btn_SelectClick(Sender);
end;

end.
