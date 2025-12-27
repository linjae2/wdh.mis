unit GE9600T0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, Grids, BaseGrid, AdvGrid, AdvCGrid, StdCtrls, Buttons,
  ExtCtrls, DB, ADODB,ActiveX,comobj, AdvObj;

type
  TGE9600S = class(TForm)
    Panel2: TPanel;
    gbox_RqPrd: TGroupBox;
    Label4: TLabel;
    Label5: TLabel;
    DTP_F: TDateTimePicker;
    DTP_T: TDateTimePicker;
    gbox_Rqno: TGroupBox;
    Label7: TLabel;
    Label10: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    cbDMD_CLS: TComboBox;
    Edit_seq_f: TEdit;
    Edit_seq_t: TEdit;
    RGp_work: TRadioGroup;
    Bbt_Query: TBitBtn;
    GroupBox1: TGroupBox;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    StringGrid1: TAdvColumnGrid;
    BtAll: TButton;
    PageControl2: TPageControl;
    TabSheet1: TTabSheet;
    Panel36: TPanel;
    TabSheet2: TTabSheet;
    Panel1: TPanel;
    StringGrid11: TAdvColumnGrid;
    CDSet_Cd: TADOQuery;
    CDSet_Prd: TADOQuery;
    CDSet_PrdDMD_CLS: TStringField;
    CDSet_PrdDEPT_CD: TStringField;
    CDSet_PrdASSET_CLS: TStringField;
    CDSet_PrdYR: TStringField;
    CDSet_PrdSEQ: TIntegerField;
    CDSet_PrdMTR_CD: TStringField;
    CDSet_PrdMTR_SUBCD: TStringField;
    CDSet_PrdMTR_NM_KOR: TStringField;
    CDSet_PrdSZ: TStringField;
    CDSet_PrdUNT: TStringField;
    CDSet_PrdDMD_QTY: TBCDField;
    CDSet_PrdTOUT_ACCU_QTY: TBCDField;
    CDSet_PrdUSER_REQ: TStringField;
    stc_dept: TEdit;
    stc_sys: TEdit;
    GroupBox2: TGroupBox;
    Label1: TLabel;
    combx_Dept: TComboBox;
    Combx_Deptnm: TComboBox;
    spb1: TSpeedButton;
    ed1: TEdit;
    StringGrid2: TAdvColumnGrid;
    CDSet_Prd1: TADOQuery;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    IntegerField1: TIntegerField;
    StringField5: TStringField;
    StringField6: TStringField;
    StringField7: TStringField;
    StringField8: TStringField;
    StringField9: TStringField;
    BCDField1: TBCDField;
    BCDField2: TBCDField;
    StringField10: TStringField;
    CDSet_PrdDMD_DTE: TStringField;
    CDSet_PrdDMD_NO: TStringField;
    CDSet_PrdDMD_YN: TStringField;
    Bbt_save: TBitBtn;
    b_Query: TADOQuery;
    StringField11: TStringField;
    StringField12: TStringField;
    StringField13: TStringField;
    StringField14: TStringField;
    IntegerField2: TIntegerField;
    StringField15: TStringField;
    StringField16: TStringField;
    StringField17: TStringField;
    StringField18: TStringField;
    StringField19: TStringField;
    BCDField3: TBCDField;
    BCDField4: TBCDField;
    StringField20: TStringField;
    GroupBox3: TGroupBox;
    rb_1: TCheckBox;
    rb_2: TCheckBox;
    btn_excel: TBitBtn;
    btn_close: TBitBtn;
    lb_count: TLabel;
    CDSet_Prd1DEPT_NM: TStringField;
    procedure Bbt_QueryClick(Sender: TObject);

    procedure BtAllClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure StringGrid1DblClick(Sender: TObject);
    procedure RGp_workClick(Sender: TObject);
    procedure combx_DeptChange(Sender: TObject);
    procedure combx_DeptExit(Sender: TObject);
    procedure combx_DeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure combx_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure Combx_DeptnmClick(Sender: TObject);
    procedure spb1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure PageControl2Change(Sender: TObject);
    procedure Bbt_saveClick(Sender: TObject);
    procedure btn_closeClick(Sender: TObject);
    procedure btn_excelClick(Sender: TObject);
    procedure StringGrid1GetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure StringGrid2GetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);



  private
    { Private declarations }
  public
    { Public declarations }
    isyn : boolean;
  end;

var
  GE9600S: TGE9600S;

implementation

uses    DBT1,  GEFunc,  GE8206T1, DBT2;

{$R *.dfm}

procedure TGE9600S.BtAllClick(Sender: TObject);
var  i : integer ;
gab    : string;
begin
 if  isyn = false  then
    begin
     gab :='Y'       ;
     isyn := true    ;
    end
 else
    begin
     gab :='N' ;
     isyn := false    ;
    end ;

 for i := 1 to StringGrid1.RowCount do begin
     StringGrid1.Cells[0, i] := gab;
 end;
end;


procedure TGE9600S.FormShow(Sender: TObject);
begin
    isyn :=false ;
{
   if sDeptCd <> '' then
   begin
      combx_Dept.text := sDeptCd;
      ed1.Text := sDeptCd;
   end
   else
   begin
      combx_Dept.text := s_DeptCD;
      ed1.Text := s_DeptCd;
   end;

   combx_DeptExit(Sender);
   combx_Dept.SetFocus;
}

   gbox_RqPrd.Visible := True;
   gbox_Rqno.Visible := False;
   DTP_F.Date := date;
   DTP_T.Date := date;
   stc_sys.Text:= copy(DateTostr(date),1,4);

   GroupBox1.Enabled := false ;
   CheckBox1.Enabled := false ;
   CheckBox2.Enabled := false ;


   RGp_work.SetFocus;

end;

procedure TGE9600S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
 Action := caFree;
end;

procedure TGE9600S.FormDestroy(Sender: TObject);
begin
     GE9600S := nil;
end;

procedure TGE9600S.Bbt_QueryClick(Sender: TObject);
var
 i : integer;
begin
/// 1.청구증 인수여부 -start
 IF   PageControl2.TabIndex  = 0  THEN
 BEGIN
 //체크값 초기화
  isyn := true;
  BtAllClick(Sender);
  //체크값 초기화

     WITH CDSet_cd DO
     BEGIN
      Close;
      With SQL Do
      Begin
         Clear;
         case RGp_work.ItemIndex of
              0:
                   begin //기간 별
                    ADD (' SELECT         ');
                    ADD ('    a.DMD_DTE   ');
                    ADD ('   ,b.DEPT_NM   ');
                    ADD ('   ,a.DMD_CLS||''-''||a.DEPT_CD||''-''||a.YR||''-''||convert(char, a.SEQ) DMD_NUM  ');
                    ADD ('   ,a.MTR_CNT   ');
                    ADD ('   ,a.DMD_CLS   ');
                    ADD ('   ,a.DEPT_CD   ');
                    ADD ('   ,a.YR        ');
                    ADD ('   ,a.SEQ       ');
                    ADD ('   ,a.RECE_DEPT_CD  ');
                    ADD ('   ,a.GW_STEP ');
                    ADD ('FROM GEREQCMT a, CCDEPART b ');
                    ADD ('WHERE a.DMD_DTE BETWEEN ''' + FormatDatetime ('yyyy-mm-dd', DTP_F.Date) + ''' AND ''' + FormatDatetime ('yyyy-mm-dd', DTP_T.Date) + ''' ');
                    ADD (' AND  isnull(a.MTR_CNT  ,0) <> 0  ');
                    if combx_Dept.Text <> '' then
                     begin
                     ADD (' AND a.DEPT_CD = ''' + combx_Dept.Text + '''                       ');
                     end;
                    ADD (' AND  a.DEPT_CD =b.DEPT_CD   ');

                    if (rb_1.Checked = true) and  (rb_2.Checked = false) then
                        begin
                        ADD ('  AND a.GW_STEP =''1''  ') ;
                        end
                    else if  (rb_1.Checked = false) and  (rb_2.Checked = true) then
                        begin
                        ADD ('  AND a.GW_STEP =''0''  ') ;
                        end  ;

                    ADD (' ORDER BY DMD_DTE,DMD_CLS,YR, SEQ ');
                   end;
              1:
                   begin // 번호 별
                    ADD (' SELECT         ');
                    ADD ('    a.DMD_DTE   ');
                    ADD ('   ,b.DEPT_NM   ');
                    ADD ('   ,a.DMD_CLS||''-''||a.DEPT_CD||''-''||a.YR||''-''||convert(char, a.SEQ) DMD_NUM  ');
                    ADD ('   ,a.MTR_CNT   ');
                    ADD ('   ,a.DMD_CLS   ');
                    ADD ('   ,a.DEPT_CD   ');
                    ADD ('   ,a.YR        ');
                    ADD ('   ,a.SEQ       ');
                    ADD ('   ,a.RECE_DEPT_CD  ');
                    ADD ('   ,a.GW_STEP ');
                    ADD ('FROM GEREQCMT a, CCDEPART b ');
                    ADD ('WHERE a.DMD_CLS = ''' + cbDMD_CLS.Text + '''   ');
                    ADD ('  AND a.DEPT_CD = ''' + stc_dept.Text + '''    ');
                    ADD ('  AND a.YR      = ''' + stc_sys.Text + '''     ');
                    ADD ('  AND a.SEQ     BETWEEN convert(integer, ''' + Edit_seq_f.Text + ''') AND convert(integer, ''' + Edit_seq_t.Text + ''')         ');
                    ADD ('  AND  a.DEPT_CD =b.DEPT_CD   ');
                    ADD ('  AND  isnull(a.MTR_CNT  ,0) <> 0  ');
                    if (rb_1.Checked = true) and  (rb_2.Checked = false) then
                        begin
                        ADD ('  AND a.GW_STEP =''1''  ') ;
                        end
                    else if  (rb_1.Checked = false) and  (rb_2.Checked = true) then
                        begin
                        ADD ('  AND a.GW_STEP =''0''  ') ;
                        end  ;

                    ADD (' ORDER BY a.DMD_DTE                            ');
                   end; //1 end;
         end; // case end
      End; // SQL end
      Open;
     END; // CDSET_cd end



     if CDSet_cd.RecordCount = 0 then
      begin
      showmessage('조회된 내용이 없습니다!');
      StringGrid1.row:=0;
      StringGrid1.ClearNormalCells;
      StringGrid1.RowCount:=2;
      lb_count.Caption :='건수';
      exit;
      end;

     if CDSet_cd.RecordCount > 0 then
        StringGrid1.RowCount := CDSet_cd.RecordCount + 1;

       for i:=0 to CDSet_cd.RecordCount-1 do
       begin
          StringGrid1.Cells[ 1, i+1] := CDSet_cd.FieldByName('DMD_DTE').Value;
          StringGrid1.Cells[ 2, i+1] := CDSet_cd.FieldByName('DEPT_NM').Value;
          StringGrid1.Cells[ 3, i+1] := CDSet_cd.FieldByName('DMD_NUM').Value;
          StringGrid1.Cells[ 4, i+1] := FloatToStr(CDSet_cd.FieldByName('MTR_CNT').Value);
          StringGrid1.Cells[ 5, i+1] := CDSet_cd.FieldByName('DMD_CLS').Value;
          StringGrid1.Cells[ 6, i+1] := CDSet_cd.FieldByName('DEPT_CD').Value;
          StringGrid1.Cells[ 7, i+1] := CDSet_cd.FieldByName('YR').Value;
          StringGrid1.Cells[ 8, i+1] := FloatToStr(CDSet_cd.FieldByName('SEQ').Value);
          StringGrid1.Cells[ 9, i+1] := CDSet_cd.FieldByName('RECE_DEPT_CD').Value;
          StringGrid1.Cells[11, i+1] := CDSet_cd.FieldByName('GW_STEP').Value;

          if CDSet_cd.FieldByName('GW_STEP').Value = '0' then
             StringGrid1.Cells[10, i+1] := '미승인'
          else
             StringGrid1.Cells[10, i+1] := '승인' ;
          CDSet_cd.Next;
       end;

    lb_count.Caption := IntToStr(StringGrid1.RowCount-1) +'건';
 END
/// 1.청구증 인수여부 -end

 ELSE
//2.청구 물품 인수현황 -start
 BEGIN

     //ShowWait (1);
     //Application.ProcessMessages;

     with CDSet_Prd1 do
     begin
          Close;
          with SQL do
          begin
               Clear;
               case RGp_work.ItemIndex of
                    0:
                         begin //기간 별
                                 ADD ('SELECT   C.DMD_DTE           DMD_DTE            ');
                                 ADD ('        , A.DMD_CLS || ''-'' || A.DEPT_CD || ''-'' || A.YR || ''-'' || CONVERT(VARCHAR, A.SEQ)  DMD_NO    ');
                                 ADD ('        , A.MTR_CD            MTR_CD             ');
                                 ADD ('        , A.MTR_SUBCD         MTR_SUBCD          ');
                                 ADD ('        , B.MTR_NM_KOR        MTR_NM_KOR         ');
                                 ADD ('        , isnull(B.SZ,'''')   SZ                 ');
                                 ADD ('        , isnull(B.UNT,'''')  UNT                ');
                                 ADD ('        , isnull(A.DMD_QTY,0) DMD_QTY            ');
                                 ADD ('        , isnull(A.TOUT_ACCU_QTY,0)     TOUT_ACCU_QTY      ');
                                 ADD ('        , isnull(A.USER_REQ,'''')   USER_REQ           ');
                                 ADD ('        , CASE WHEN (ISNULL(DMD_QTY, 0) - ISNULL(TOUT_ACCU_QTY, 0)) = 0 THEN ''N'' ELSE ''Y'' END DMD_YN  ');
                                 ADD ('        , A.DMD_CLS           DMD_CLS            ');
                                 ADD ('        , A.DEPT_CD           DEPT_CD            ');
                                 ADD ('        , A.ASSET_CLS         ASSET_CLS          ');
                                 ADD ('        , A.YR                YR                 ');
                                 ADD ('        , A.SEQ               SEQ                ');
                                 ADD ('        , D.DEPT_NM                              ');
                                 ADD ('  FROM GEREQDET A, GEMTCDIT B, GEREQCMT C,CCDEPART D  ');
                                 ADD (' WHERE A.ASSET_CLS    = B.ASSET_CLS              ');
                                 ADD ('   AND A.MTR_CD       = B.MTR_CD                 ');
                                 ADD ('   AND A.MTR_SUBCD    = B.MTR_SUBCD              ');
                                 ADD ('   AND A.DMD_CLS      = C.DMD_CLS                ');
                                 ADD ('   AND A.DEPT_CD      = C.DEPT_CD                ');
                                 ADD ('   AND A.YR           = C.YR                     ');
                                 ADD ('   AND A.SEQ          = C.SEQ                    ');
                                 ADD ('   AND C.DEPT_CD      = D.DEPT_CD                ');
                                 if   trim(combx_Dept.Text) <> '' then
                                 begin
                                 ADD ('   AND A.DEPT_CD = ''' + combx_Dept.Text + '''                       ');
                                 end;
                                 ADD ('   AND C.DMD_DTE BETWEEN ''' + FormatDatetime ('yyyy-mm-dd', DTP_F.Date) + ''' AND ''' + FormatDatetime ('yyyy-mm-dd', DTP_T.Date) + ''' ');

                                 IF ((CheckBox1.Checked = True)  AND (CheckBox2.Checked = True)) OR
                                    ((CheckBox1.Checked = False) AND (CheckBox2.Checked = False)) THEN
                                 BEGIN
                                     ADD ('   AND (ISNULL(DMD_QTY, 0) - ISNULL(TOUT_ACCU_QTY, 0) <> 0 OR ISNULL(DMD_QTY, 0) - ISNULL(TOUT_ACCU_QTY, 0) = 0) ');
                                 END
                                 ELSE IF (CheckBox1.Checked = True) AND (CheckBox2.Checked = False) THEN
                                 BEGIN
                                     ADD ('   AND ISNULL(DMD_QTY, 0) - ISNULL(TOUT_ACCU_QTY, 0) = 0  ');
                                 END
                                 ELSE
                                 BEGIN
                                     ADD ('   AND ISNULL(DMD_QTY, 0) - ISNULL(TOUT_ACCU_QTY, 0) <> 0 ');
                                 END;
                                 ADD ('   ORDER BY 1, 7  ');
                         end;
                    1:
                         begin // 번호 별
                                 ADD ('SELECT   C.DMD_DTE           DMD_DTE            ');
                                 ADD ('        , A.DMD_CLS || ''-'' || A.DEPT_CD || ''-'' || A.YR || ''-'' || CONVERT(VARCHAR, A.SEQ)  DMD_NO    ');
                                 ADD ('        , A.MTR_CD            MTR_CD             ');
                                 ADD ('        , A.MTR_SUBCD         MTR_SUBCD          ');
                                 ADD ('        , B.MTR_NM_KOR        MTR_NM_KOR         ');
                                 ADD ('        , isnull(B.SZ,'''')   SZ                 ');
                                 ADD ('        , isnull(B.UNT,'''')  UNT                ');
                                 ADD ('        , isnull(A.DMD_QTY,0) DMD_QTY            ');
                                 ADD ('        , isnull(A.TOUT_ACCU_QTY,0)     TOUT_ACCU_QTY      ');
                                 ADD ('        , isnull(A.USER_REQ,'''')   USER_REQ           ');
                                 ADD ('        , CASE WHEN (ISNULL(DMD_QTY, 0) - ISNULL(TOUT_ACCU_QTY, 0)) = 0 THEN ''N'' ELSE ''Y'' END DMD_YN  ');
                                 ADD ('        , A.DMD_CLS           DMD_CLS            ');
                                 ADD ('        , A.DEPT_CD           DEPT_CD            ');
                                 ADD ('        , A.ASSET_CLS         ASSET_CLS          ');
                                 ADD ('        , A.YR                YR                 ');
                                 ADD ('        , A.SEQ               SEQ                ');
                                 ADD ('        , D.DEPT_NM                              ');
                                 ADD ('  FROM GEREQDET A, GEMTCDIT B, GEREQCMT C,CCDEPART D  ');
                                 ADD (' WHERE A.ASSET_CLS    = B.ASSET_CLS               ');
                                 ADD ('   AND A.MTR_CD       = B.MTR_CD                  ');
                                 ADD ('   AND A.MTR_SUBCD    = B.MTR_SUBCD               ');
                                 ADD ('   AND A.DMD_CLS      = C.DMD_CLS                 ');
                                 ADD ('   AND A.DEPT_CD      = C.DEPT_CD                 ');
                                 ADD ('   AND A.YR           = C.YR                      ');
                                 ADD ('   AND A.SEQ          = C.SEQ                     ');
                                 ADD ('   AND A.DMD_CLS      = ''' + cbDMD_CLS.Text + '''                ');
                                 ADD ('   AND A.DEPT_CD      = ''' + stc_dept.Text  + '''                ');
                                 ADD ('   AND A.YR           = ''' + stc_sys.Text + '''                    ');
                                 ADD ('   AND A.SEQ          BETWEEN convert(integer, ''' + Edit_seq_f.Text + ''') AND convert(integer, ''' + Edit_seq_t.Text + ''')         ');
                                 ADD ('   AND C.DEPT_CD      = D.DEPT_CD                ');

                                 IF ((CheckBox1.Checked = True)  AND (CheckBox2.Checked = True)) OR
                                    ((CheckBox1.Checked = False) AND (CheckBox2.Checked = False)) THEN
                                 BEGIN
                                     ADD ('   AND (ISNULL(DMD_QTY, 0) - ISNULL(TOUT_ACCU_QTY, 0) <> 0 OR ISNULL(DMD_QTY, 0) - ISNULL(TOUT_ACCU_QTY, 0) = 0) ');
                                 END
                                 ELSE IF (CheckBox1.Checked = True) AND (CheckBox2.Checked = False) THEN
                                 BEGIN
                                     ADD ('   AND ISNULL(DMD_QTY, 0) - ISNULL(TOUT_ACCU_QTY, 0) = 0  ');
                                 END
                                 ELSE
                                 BEGIN
                                     ADD ('   AND ISNULL(DMD_QTY, 0) - ISNULL(TOUT_ACCU_QTY, 0) <> 0 ');
                                 END;
                                 ADD ('   ORDER BY 1, 7  ');
                         end; //1 end;
               end; // case end
          end; // SQL end
          Open;
     end; // CDSET_cd end

     if CDSet_Prd1.RecordCount = 0 then
      begin
      showmessage('조회된 내용이 없습니다!');
      StringGrid2.row:=0;
      StringGrid2.ClearNormalCells;
      StringGrid2.RowCount:=2;
      lb_count.Caption :='건수';
      exit;
      end;

     if CDSet_Prd1.RecordCount > 0 then
        StringGrid2.RowCount := CDSet_Prd1.RecordCount + 1;

       for i:=0 to CDSet_Prd1.RecordCount-1 do
       begin
          StringGrid2.Cells[ 0, i+1] := CDSet_Prd1.FieldByName('DMD_DTE').Value;
          StringGrid2.Cells[ 1, i+1] := CDSet_Prd1.FieldByName('DEPT_NM').Value;
          StringGrid2.Cells[ 2, i+1] := CDSet_Prd1.FieldByName('DMD_NO').Value;
          StringGrid2.Cells[ 3, i+1] := CDSet_Prd1.FieldByName('MTR_CD').Value;
          StringGrid2.Cells[ 4, i+1] := CDSet_Prd1.FieldByName('MTR_NM_KOR').Value;
          StringGrid2.Cells[ 5, i+1] := CDSet_Prd1.FieldByName('SZ').Value;
          StringGrid2.Cells[ 6, i+1] := CDSet_Prd1.FieldByName('UNT').Value;
          StringGrid2.Cells[ 7, i+1] := FloatToStr(CDSet_Prd1.FieldByName('DMD_QTY').Value);
          StringGrid2.Cells[ 8, i+1] := FloatToStr(CDSet_Prd1.FieldByName('TOUT_ACCU_QTY').Value);
          StringGrid2.Cells[ 9, i+1] := CDSet_Prd1.FieldByName('USER_REQ').Value;
          StringGrid2.Cells[10, i+1] := CDSet_Prd1.FieldByName('DMD_YN').Value;
          CDSet_Prd1.Next;
       end;
  lb_count.Caption := IntToStr(StringGrid2.RowCount-1) +'건';
   //  HideWait;
 END;
//2.청구 물품 인수현황 -end

end;

procedure TGE9600S.StringGrid1DblClick(Sender: TObject);
var
i :integer;
begin
     WITH CDSet_Prd DO
     BEGIN
       Close;
       with SQL do
       begin
            Clear;
            ADD ('SELECT                                      ');
            ADD ('          A.MTR_CD            MTR_CD        ');
            ADD ('        , A.MTR_SUBCD         MTR_SUBCD     ');
            ADD ('        , B.MTR_NM_KOR        MTR_NM_KOR    ');
            ADD ('        , isnull(B.SZ,'''')   SZ            ');
            ADD ('        , B.UNT               UNT           ');
            ADD ('        , isnull(A.DMD_QTY,0)        DMD_QTY       ');
            ADD ('        , isnull(A.TOUT_ACCU_QTY,0)  TOUT_ACCU_QTY ');
            ADD ('        , isnull(A.USER_REQ,'''')    USER_REQ      ');
            ADD ('        , A.DMD_CLS           DMD_CLS       ');
            ADD ('        , A.DEPT_CD           DEPT_CD       ');
            ADD ('        , A.ASSET_CLS         ASSET_CLS     ');
            ADD ('        , A.YR                YR            ');
            ADD ('        , A.SEQ               SEQ           ');
            ADD ('  FROM GEREQDET A, GEMTCDIT B               ');
            ADD (' WHERE A.ASSET_CLS    = B.ASSET_CLS         ');
            ADD ('   AND A.MTR_CD       = B.MTR_CD            ');
            ADD ('   AND A.MTR_SUBCD    = B.MTR_SUBCD         ');
            ADD ('   AND A.DMD_CLS      = ''' + StringGrid1.Cells[ 5, StringGrid1.row] + '''    ');
            ADD ('   AND A.DEPT_CD      = ''' + StringGrid1.Cells[ 6, StringGrid1.row]+ '''     ');
            ADD ('   AND A.YR           = ''' + StringGrid1.Cells[ 7, StringGrid1.row]+ '''         ');
            ADD ('   AND A.SEQ          = convert(integer, ''' +StringGrid1.Cells[ 8, StringGrid1.row] + ''') ');
       end;
       Open;
     END;

     if CDSet_Prd.RecordCount = 0 then
      begin
      showmessage('조회된 내용이 없습니다!');
      StringGrid11.row:=0;
      StringGrid11.ClearNormalCells;
      StringGrid11.RowCount:=2;
      exit;
      end;


     if CDSet_Prd.RecordCount > 0 then
        StringGrid11.RowCount := CDSet_Prd.RecordCount + 1;

       for i:=0 to CDSet_Prd.RecordCount-1 do
       begin
          StringGrid11.Cells[ 0, i+1] :=  CDSet_Prd.FieldByName('MTR_CD').Value;
          StringGrid11.Cells[ 1, i+1] :=  CDSet_Prd.FieldByName('MTR_SUBCD').Value;
          StringGrid11.Cells[ 2, i+1] :=  CDSet_Prd.FieldByName('MTR_NM_KOR').Value;
          if  CDSet_Prd.FieldByName('SZ').Value <> null then
          StringGrid11.Cells[ 3, i+1] :=  CDSet_Prd.FieldByName('SZ').Value
          else
          StringGrid11.Cells[ 3, i+1] :='';

         if  CDSet_Prd.FieldByName('UNT').Value <> null then
          StringGrid11.Cells[ 4, i+1] :=  CDSet_Prd.FieldByName('UNT').Value
         else
          StringGrid11.Cells[ 4, i+1] := '';
          StringGrid11.Cells[ 5, i+1] :=  FloatToStr(CDSet_Prd.FieldByName('DMD_QTY').Value);
          StringGrid11.Cells[ 6, i+1] :=  FloatToStr(CDSet_Prd.FieldByName('TOUT_ACCU_QTY').Value);
          StringGrid11.Cells[ 7, i+1] :=  CDSet_Prd.FieldByName('USER_REQ').Value;
          StringGrid11.Cells[ 8, i+1] :=  CDSet_Prd.FieldByName('DMD_CLS').Value;
          StringGrid11.Cells[ 9, i+1] :=  CDSet_Prd.FieldByName('DEPT_CD').Value;
          StringGrid11.Cells[10, i+1] :=  CDSet_Prd.FieldByName('ASSET_CLS').Value;
          StringGrid11.Cells[11, i+1] :=  CDSet_Prd.FieldByName('YR').Value;
          StringGrid11.Cells[12, i+1] :=  CDSet_Prd.FieldByName('SEQ').Value;

          CDSet_Prd.Next;
       end;

end;

procedure TGE9600S.RGp_workClick(Sender: TObject);
begin
     gbox_RqPrd.Visible := false;
     gbox_Rqno.Visible := false;

     case RGp_work.ItemIndex of
          0: gbox_RqPrd.Visible := true; {기간 별}
          1: gbox_Rqno.Visible := true; {번호 별}
     end;
end;

procedure TGE9600S.combx_DeptChange(Sender: TObject);
begin
   ed1.Text := combx_Dept.Text;
   stc_dept.Text := combx_Dept.Text;
end;

procedure TGE9600S.combx_DeptExit(Sender: TObject);
begin
  Combx_Deptnm.text := GetDeptNm(Combx_Dept.Text);
end;

procedure TGE9600S.combx_DeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = Vk_Return then
      Combx_Deptnm.text := GetDeptNm(combx_Dept.Text);
end;

procedure TGE9600S.combx_DeptKeyPress(Sender: TObject; var Key: Char);
begin
 combx_DeptExit(Sender);
end;

procedure TGE9600S.Combx_DeptnmClick(Sender: TObject);
begin
   Combx_Dept.itemindex := Combx_Deptnm.itemindex;


   ed1.Text      := combx_Dept.Text;
   stc_dept.Text := Combx_Dept.Text;
end;

procedure TGE9600S.spb1Click(Sender: TObject);
begin
  if GE8206S1 = Nil then Application.CreateForm(TGE8206S1, GE8206S1);
   GE8206S1.Show;
end;

procedure TGE9600S.FormCreate(Sender: TObject);
begin
   with DM2.CDS_Dept do
   begin
      if not (Active) then
         Open;

      First;
      while not EOF do
      begin
         combx_Dept.Items.Add(FieldbyName('DEPT_CD').AsString);
         combx_Deptnm.Items.Add(FieldbyName('DEPT_NM').AsString);
         Next;
      end;
   end;

end;

procedure TGE9600S.PageControl2Change(Sender: TObject);
begin
  if PageControl2.TabIndex  = 0 then
    begin
    GroupBox1.Enabled := false ;
    CheckBox1.Enabled := false ;
    CheckBox2.Enabled := false ;
    GroupBox3.Enabled := true;
    rb_1.Enabled:= true;
    rb_2.Enabled:= true;

    StringGrid2.row:=0;
    StringGrid2.ClearNormalCells;
    StringGrid2.RowCount:=2;
    lb_count.Caption :='건수';
    end
  else
    begin
    GroupBox1.Enabled := true  ;
    CheckBox1.Enabled := true ;
    CheckBox2.Enabled := true ;
    GroupBox3.Enabled := false;
    rb_1.Enabled:= false;
    rb_2.Enabled:= false;
    StringGrid1.row:=0;
    StringGrid1.ClearNormalCells;
    StringGrid1.RowCount:=2;
    StringGrid11.row:=0;
    StringGrid11.ClearNormalCells;
    StringGrid11.RowCount:=2;

    lb_count.Caption :='건수';
    end ;
end;

procedure TGE9600S.Bbt_saveClick(Sender: TObject);
var
v_GW_STEP:String ;
h,k,i : integer ;
begin

IF   PageControl2.TabIndex  = 0  THEN
BEGIN
  ////1.선택한 값이 몇개인지 카운트한다
  h := 0;
  k := 0;

       for h := 0 to StringGrid1.RowCount -1 do
        BEGIN
          if StringGrid1.Cells[0, h] = 'Y' then Begin
             inc(k);
          End;
        END;

   if k =0 then begin
     showmessage('선택된값이 없습니다. 선택하시고 저장하시기 바랍니다!');
     exit;
    end;

 ////1.선택한 값이 한개도 없으면 메세지 처리


 for i := 1 to StringGrid1.RowCount-1 do
  BEGIN
   If StringGrid1.Cells[0, i] = 'Y' THen
    BEgin
     if StringGrid1.Cells[11, i] = '0'  then
        v_GW_STEP := '1'
     else
         v_GW_STEP := '0' ;

      With b_Query Do
        Begin
          sql.Add('   UPDATE GEREQCMT                                             ');
          sql.Add('   SET  GW_STEP  = ''' +v_GW_STEP+ '''                         ');
          sql.Add('   WHERE DMD_CLS   = ''' + StringGrid1.Cells[ 5, i] + '''      ');
          sql.Add('   AND DEPT_CD   = ''' + StringGrid1.Cells[ 6, i]+ '''         ');
          sql.Add('   AND YR        = ''' + StringGrid1.Cells[ 7, i]+ '''         ');
          sql.Add('   AND SEQ       = convert(integer, ''' +StringGrid1.Cells[ 8, i] + ''') ');
         ExecSQL;
        End;
    ENd;
  END;
  Bbt_QueryClick(sender);

END;

end;

procedure TGE9600S.btn_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGE9600S.btn_excelClick(Sender: TObject);
var
   xl,   xlbook, xlsheet : Variant;
   ii, jj : Integer;
   sGrid : TStringGrid;
   Title : String;
const
     xlEdgeLeft   = 7;
     xlContinuous = 1;
     xlThin       = 2;
begin

    if  PageControl2.TabIndex  = 0  then
        sGrid := StringGrid1
    else
        sGrid := StringGrid2 ;

     if Trim(sGrid.Cells[1, 1]) = '' then begin
        showmessage('변환할 자료가 없습니다!');
        Exit;
     end;

     CoInitialize(nil);

     try
        xl:= CreateOleObject('Excel.Application');
        xlbook  := xl.WorkBooks.Add;
        xlsheet := xlbook.Sheets['sheet1'];

       if  PageControl2.TabIndex  = 0  then
        xlsheet.Name := '청구증 인수여부'
       else
         xlsheet.Name := '청구물품 인수현황' ;

        xl.Visible := True;
        xlsheet.Cells[1, 1]:= '';

        for jj := 1 to sGrid.ColCount  do begin
            xlsheet.Cells[2, jj] := sGrid.Cells[jj - 1, 0];
            xlsheet.Columns.Cells[2, jj].Interior.ColorIndex := 34;

        end;

        for ii := 1 to sGrid.RowCount - 1 do begin
            for jj := 2 to sGrid.ColCount  do
                if jj < 2 then
               xlsheet.Cells[ii + 2, jj] := ''''+ sGrid.Cells[jj - 1, ii]
                else  if jj < 16  then
                 xlsheet.Cells[ii + 2, jj] := sGrid.Cells[jj - 1, ii] ;
        end;

        xlsheet.Columns.EntireColumn.AutoFit;    //자동줄맞춤
        xlsheet.Columns.EntireColumn.HorizontalAlignment := -4108; // 가운데 정렬
        xlsheet.Cells.Font.Name :='굴림체';      //글자체설정
        xlsheet.Cells.Font.FontStyle :='보통';
        xlsheet.Cells.Font.Size := 9;
     except on E:EOleException do begin
               ShowMessage(E.Message);
               xlbook.Close;
               xl.Quit;
            end;
     end;
end;

procedure TGE9600S.StringGrid1GetCellColor(Sender: TObject; ARow,
  ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if StringGrid1.Cells[11, ARow]= '1' then
     begin
     AFont.Color := $00B5A40F;
     AFont.Style := [fsbold] ;
     end;
end;

procedure TGE9600S.StringGrid2GetCellColor(Sender: TObject; ARow,
  ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if StringGrid2.Cells[10, ARow]= 'Y' then
     begin
     AFont.Color := $00FF80FF;
     AFont.Style := [fsbold] ;
     end;
end;

end.
