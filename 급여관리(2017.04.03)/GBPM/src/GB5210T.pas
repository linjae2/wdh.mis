unit GB5210T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Spin, ComCtrls, Mask, StdCtrls, Buttons, ExtCtrls, DBCtrls, Db;

type
  TGB5210S = class(TForm)
    bbt_Exit: TBitBtn;
    bbt_print: TBitBtn;
    bbt_Preview: TBitBtn;
    Panel1: TPanel;
    Panel2: TPanel;
    Label85: TLabel;
    Label6: TLabel;
    ed_ID: TEdit;
    rg_Print_Sel: TRadioGroup;
    gbx_3401B: TGroupBox;
    Label2: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    cbx_Nm: TCheckBox;
    cbx_ssn: TCheckBox;
    pn_Seq1: TPanel;
    pn_Seq2: TPanel;
    pn_Seq3: TPanel;
    pn_Seq4: TPanel;
    cbx_id: TCheckBox;
    cbx_jobtype_cd: TCheckBox;
    Label1: TLabel;
    sped_Year: TSpinEdit;
    Label3: TLabel;
    sped_Mon: TSpinEdit;
    Label4: TLabel;
    sped_Date: TSpinEdit;
    StatusBar1: TStatusBar;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure cbx_jobtype_cdClick(Sender: TObject);
  private
    { Private declarations }
    Index_String : String;
  public
    { Public declarations }
  end;

var
  GB5210S: TGB5210S;

implementation

uses GBDMT, GB5200B, GB5210B, mUtils, GASPLHT;

{$R *.DFM}

procedure TGB5210S.FormShow(Sender: TObject);
begin
//  dtp_Calcu.Date := Date;
  GBDMS.CDSet_Sysdate.Active := True;
  sped_Year.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value);
  sped_Mon.Value  := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value);
  sped_Date.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_D').Value);
  GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB5210S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB5210S := nil;
  Action := caFree;
end;

procedure TGB5210S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB5210S.Close;
end;

procedure TGB5210S.bbt_PreviewClick(Sender: TObject);
var
  s_YMD, sOrder : String ;
begin

  if ( StrToInt( sped_Mon.Text ) = 0 ) then
    s_YMD := sped_Year.Text
  else
  begin
    if ( StrToInt( sped_Date.Text ) = 0 ) then
      s_YMD := YmToYmm(sped_Year.Text, sped_Mon.Text)
    else
      s_YMD := YmdToYmmdd( sped_Year.Text, sped_Mon.Text, sped_Date.Text );
  end;

  Try
          GASPLHS := TGASPLHS.Create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 출력 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

       if rg_Print_Sel.ItemIndex = 0 then
       begin
         //연말정산용 주소 및 부양가족 명세서
         GB5200R := TGB5200R.Create(Application);
         GB5200R.QuickRep1.PreviewInitialState := wsMaximized;
         with GB5200R do
         begin
           CDSET_1.Active := False;
           CDSET_1.Sql.Clear;
           CDSET_1.Sql.Add('select                                                          '); 
           CDSET_1.Sql.Add('       ID,                                                      ');
           CDSET_1.Sql.Add('       JOBTYPE_CD,                                              ');
           CDSET_1.Sql.Add('       NM,                                                      ');
           CDSET_1.Sql.Add('       SSN,                                                     ');
           CDSET_1.Sql.Add('       ADDR_ZIP,                                                ');
           CDSET_1.Sql.Add('       ADDR2,                                                   ');
           CDSET_1.Sql.Add('       ADDR,                                                    ');
           CDSET_1.Sql.Add('       SPSE,                                                    ');
           CDSET_1.Sql.Add('       DTAX_SPRT,                                               ');
           CDSET_1.Sql.Add('       SPRT,                                                    ');
           CDSET_1.Sql.Add('       ROLD_SPRT,                                               ');
           CDSET_1.Sql.Add('       CRIPPLE,                                                 ');
           CDSET_1.Sql.Add('       F_HUSEH                                                  ');
           CDSET_1.Sql.Add('  from  GBYRADJT                                                ');
           CDSET_1.Sql.Add('where ID                   = isnull(ltrim(rtrim('''+ed_ID.Text+''')), ID)       ');
           CDSET_1.Sql.Add('and   ADJMT_DT  like  '''+s_YMD+''' || ''%''                                 ');
           if Index_String <> '' then
           CDSET_1.Sql.Add('ORDER BY ' + Index_String);
     //      CDSET_1.Sql.Add('order
           //출력순서를 지정함
     //      CDSet_1.IndexFieldNames := pn_Seq1.Hint+pn_Seq2.Hint
     //                              +pn_Seq3.Hint+pn_Seq4.Hint;
           CDSet_1.Active := True;

           if CDSet_1.RecordCount < 1 then
           begin
             ShowMessage('자료가 없습니다.');
             Exit;
           end;
         end;


         {system-date를 가져와서 레포트에 찍는 루틴}
         GBDMS.CDSet_Sysdate.Active := True;
         GB5200R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
         GBDMS.CDSet_Sysdate.Active := False;

         {출력순서를 레포트에 보여주는 부분}
         GB5200R.qrlb_Sequence.Caption := pn_Seq1.Caption+'  '
                                         +pn_Seq2.Caption+'  '
                                         +pn_Seq3.Caption+'  '
                                         +pn_Seq4.Caption;
         if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
           GB5200R.QuickRep1.Preview
         else
           GB5200R.QuickRep1.Print;

         GB5200R.Close;
       end
       else
       begin
         // 연말정산용 공제자료 금액 명세서
         GB5210R := TGB5210R.Create(Application);
         GB5210R.QuickRep1.PreviewInitialState := wsMaximized;
         with GB5210R do
         begin
           CDSET1.Active := False;

           CDSET1.Sql.Clear;
           CDSET1.Sql.Add('select                                                 ');
           CDSET1.Sql.Add('        A.ID           as ID,                          ');
           CDSET1.Sql.Add('        A.JOBTYPE_CD   as JOBTYPE_CD,                  ');
           CDSET1.Sql.Add('        A.NM           as NM,                          ');
           CDSET1.Sql.Add('        A.SSN          as SSN,                         ');
           CDSET1.Sql.Add('        A.SPSE         as SPSE,                        ');
           CDSET1.Sql.Add('        A.DTAX_SPRT    as DTAX_SPRT,                   ');
           CDSET1.Sql.Add('        A.SPRT         as SPRT,                        ');
           CDSET1.Sql.Add('        A.ROLD_SPRT    as ROLD_SPRT,                   ');
           CDSET1.Sql.Add('        A.CRIPPLE      as CRIPPLE,                     ');
           CDSET1.Sql.Add('        A.F_HUSEH      as F_HUSEH,                     ');
           CDSET1.Sql.Add('        A.NEW_PYSTEP   as NEW_PYSTEP,                  ');
           CDSET1.Sql.Add('        A.IN_HOSPI_DT  as IN_HOSPI_DT,                 ');
           CDSET1.Sql.Add('        B.INS_MONY     as INS_MONY,                    ');
           CDSET1.Sql.Add('        B.CARE_COST    as CARE_COST,                   ');
           CDSET1.Sql.Add('        B.ROLD_CARE    as ROLD_CARE,                   ');
           CDSET1.Sql.Add('        B.EDU_COST     as EDU_COST,                    ');
           CDSET1.Sql.Add('        B.HOUSE_FUND   as HOUSE_FUND,                  ');
           CDSET1.Sql.Add('        B.DONAT_MONY   as DONAT_MONY,                  ');
           CDSET1.Sql.Add('        B.PRIVT_DONA   as PRIVT_DONA,                  ');
           CDSET1.Sql.Add('        B.ALL_DONA     as ALL_DONA,                    ');
           CDSET1.Sql.Add('        B.PSN_PEN      as PSN_PEN,                     ');
           CDSET1.Sql.Add('        B.FUND_OUTGO   as FUND_OUTGO,                  ');
           CDSET1.Sql.Add('        B.STOCK_SVG    as STOCK_SVG,                   ');
           CDSET1.Sql.Add('        B.NOTSLD_HSE   as NOTSLD_HSE                   ');
           CDSET1.Sql.Add('  from  GBYRADJT A, GBYRGJDT B                         ');
           CDSET1.Sql.Add(' where A.ADJMT_DT  like '''+s_YMD+''' || ''%''                      ');
           CDSET1.Sql.Add('   and B.ID        = isnull(ltrim(rtrim('''+ed_ID.Text+''')), B.ID)    ');
           CDSET1.Sql.Add('   and B.ADJMT_YR  = substring(A.ADJMT_DT,1,4)         ');
           CDSET1.Sql.Add('   and A.ID        = B.ID                              ');
           if Index_String <> '' then
           CDSET1.Sql.Add('ORDER BY ' + Index_String);
           CDSet1.Active := True;

           if CDSet1.RecordCount < 1 then
           begin
             ShowMessage('자료가 없습니다.');
             Exit;
           end;
         end;


         {system-date를 가져와서 레포트에 찍는 루틴}
         GBDMS.CDSet_Sysdate.Active := True;
         GB5210R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
         GBDMS.CDSet_Sysdate.Active := False;

         {출력순서를 레포트에 보여주는 부분}
         GB5210R.qrlb_Sequence.Caption := pn_Seq1.Caption+'  '
                                         +pn_Seq2.Caption+'  '
                                         +pn_Seq3.Caption+'  '
                                         +pn_Seq4.Caption;

         if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
           GB5210R.QuickRep1.Preview
         else
           GB5210R.QuickRep1.Print;

         GB5210R.Close;
       end;
     finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;

procedure TGB5210S.cbx_jobtype_cdClick(Sender: TObject);
var
  SeqCaption, SeqName : String;  {출력순서를 받기위한 변수}
  i,j : Shortint;
  arr_Pn : Array[1..4, 1..2] of String; {출력순서를 저장하는 배열}
begin
  SeqCaption := (Sender as TCheckBox).Caption;
  SeqName    := (Sender as TCheckBox).Hint;
  arr_Pn[1,1]:=pn_Seq1.Caption;
  arr_Pn[1,2]:=pn_Seq1.Hint;
  arr_Pn[2,1]:=pn_Seq2.Caption;
  arr_Pn[2,2]:=pn_Seq2.Hint;
  arr_Pn[3,1]:=pn_Seq3.Caption;
  arr_Pn[3,2]:=pn_Seq3.Hint;
  arr_Pn[4,1]:=pn_Seq4.Caption;
  arr_Pn[4,2]:=pn_Seq4.Hint;

  if ( (Sender as TCheckBox).Checked ) then
  begin
    {선택된 출력순서를 배열에 저장}
    for i:=1 to 4 do
      if arr_Pn[i,1]='' then
      begin
        arr_Pn[i,1]:=SeqCaption;
        arr_Pn[i,2]:=SeqName;

        break;
      end;

      if i=5 then
        (Sender as TCheckBox).Checked := False;
  end
  else
  begin
    {선택 취소된 출력순서를 배열에서 제거 및 중간의 공백 제거(뒤의 순서를 앞으로 당김)}
    for i:=1 to 4 do
      if arr_Pn[i,1]=SeqCaption then
      begin
        for j:=i to 3 do
        begin
          arr_Pn[j,1]:=arr_Pn[j+1,1];
          arr_Pn[j,2]:=arr_Pn[j+1,2];
        end;

        arr_Pn[4,1]:='';
        arr_Pn[4,2]:='';

        break;
      end;
  end;

  pn_Seq1.Caption := arr_Pn[1,1];
  pn_Seq1.Hint    := arr_Pn[1,2];
  pn_Seq2.Caption := arr_Pn[2,1];
  pn_Seq2.Hint    := arr_Pn[2,2];
  pn_Seq3.Caption := arr_Pn[3,1];
  pn_Seq3.Hint    := arr_Pn[3,2];
  pn_Seq4.Caption := arr_Pn[4,1];
  pn_Seq4.Hint    := arr_Pn[4,2];
  Index_String := '';
  for i :=1 to 4 do
  begin
          if  (i < 4 ) and (arr_Pn[i + 1 ,2] <> '') then
               Index_String := Index_String + arr_Pn[i ,2] + ','
          else
               Index_String := Index_String + arr_Pn[i ,2];
  end;
end;

end.
