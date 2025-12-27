//-------------------------------------------------------------------------------//
//  Form Id     : GE5105S0
//  Description : 월말 재고관리
//  Remark      : 물품코드조회 => 사용부서 재고물품에 등록되어있는 물품만 조회가능
//                                즉, 사용부서가 관리하는 물품만 입력, 조회 가능
//                셋팅:
//                  - 사용량 := 현재고량-실재고량 (사용수량= 불출수량)
//                  - 수신부서 = '',
//                  - 관리부서는 물품에 따라 정해지기때문에 물품코드정보에서 물품으로 단지 참조할 뿐이다.
//                     따라서, 사용부서불출공통/명세 테이블에 셋팅하는 것이 아님.
//                  - 실재고량을 자산관리부 불출물품명세테이블의 청구수량에 셋팅
//                  - 불출구분코드= '4'; // 사용부서 월말 재고관리
//  Table       : 전표 번호,
//                사용부서  불출 공통/명세,
//                사용부서 재고물품,
//                사용부서 일통계(32일자 UPDATE),
//                CDSet_adj의 C_UNT는 물품코드정보의 단위, E_UNT는 사용부서 재고물품의 단위
//
//--------------------------------------------------------------------------------//
unit GE5105T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db,
      StdCtrls, DBCtrls, Grids, DBGrids, ComCtrls,
  Buttons, ExtCtrls, ADODB, variants, Dialogs;

type
  TGE5105S0 = class(TForm)
    Panel1: TPanel;
    btnClose: TBitBtn;
    btnSave: TBitBtn;
    btnDelete: TBitBtn;
    btn8204: TBitBtn;
    btn4408: TBitBtn;
    DS_Adj: TDataSource;
    Panel2: TPanel;
    Label1: TLabel;
    Label8: TLabel;
    dtp_Dte: TDateTimePicker;
    stx_MtrCnt: TStaticText;
    bbt_AdjSearch: TBitBtn;
    DBNavigator1: TDBNavigator;
    Label7: TLabel;
    Label11: TLabel;
    Label23: TLabel;
    Label20: TLabel;
    stx_PutinCls: TStaticText;
    ed_Seq: TEdit;
    edtDept: TEdit;
    stxYear: TStaticText;
    edtUse: TEdit;
    Label2: TLabel;
    stxDept: TStaticText;
    spdMtr: TSpeedButton;
    Label3: TLabel;
    cboAcct: TComboBox;
    Panel4: TPanel;
    dbgd_Adj: TDBGrid;
    CDSet_MtrQry: TADOQuery;
    CDSet_Cloned: TADOQuery;
    CDSet_Adj: TADOQuery;
    CDSetAll: TADOQuery;
    Memo1: TMemo;
    DataSource1: TDataSource;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure btn8204Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure dbgd_AdjColExit(Sender: TObject);
    procedure bbt_AdjSearchClick(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
    procedure ed_SeqExit(Sender: TObject);
    procedure btn4408Click(Sender: TObject);
    procedure DBNavigator1BeforeAction(Sender: TObject;
      Button: TNavigateBtn);
    procedure CDSet_AdjBeforeClose(DataSet: TDataSet);
    procedure dbgd_AdjKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet_AdjAfterPost(DataSet: TDataSet);
    procedure CDSet_AdjBeforePost(DataSet: TDataSet);
    procedure DS_AdjDataChange(Sender: TObject; Field: TField);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtUseExit(Sender: TObject);
    procedure dbgd_AdjEnter(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure spdMtrClick(Sender: TObject);
    procedure CDSet_AdjAfterDelete(DataSet: TDataSet);
    procedure dtp_DteChange(Sender: TObject);
    procedure ed_SeqKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet_AdjNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    iRecCount : Integer;
    pMsgTitle : PChar;
    procedure getMtrQry(aMTR_CD, aMTR_SUBCD : String);
  public
    { Public declarations }
  end;

var
  GE5105S0: TGE5105S0;

implementation

uses  GE8204T0, GeFunc, DBT0,DBT3, GEWait, GegValue, ge2_t_03_c, GE4408T0, DBT1;

{$R *.DFM}

(*-----------------------------------------------
함수명 : getMtrQry
개요   : 재고조정 대상 물품정보를 읽어온다.
특기사항: 소급하여 월말재고수정불가능하도록 현재일이후 실재고등록으로 인한 불출거래가 있을경우 조회에서 제외
-----------------------------------------------*)
procedure TGE5105S0.getMtrQry(aMTR_CD, aMTR_SUBCD : String);
begin
   with CDSet_MtrQry do
   begin
      Close;
      SQL.Clear;
      SQL.Text := ' select    A.ASSET_CLS                     A_ASSET_CLS                        '#13#10
                + '         , A.MTR_CD                        A_MTR_CD                           '#13#10
                + '         , A.MTR_SUBCD                     A_MTR_SUBCD                        '#13#10
                + '         , isnull(B.MTR_NM_KOR,B.MTR_NM_ENG2)    A_MTR_NM_KOR                 '#13#10
                + '         , B.SZ                            B_SZ                               '#13#10
                + '         , A.UNT                           A_UNT                              '#13#10
                + '         , isnull(C.B_M_STCK_QTY, 0)       STCKQTY                            '#13#10
                + '         , B.FRM_CLS                       B_FRM_CLS                          '#13#10
                + '         , B.MGT_DEPT                      A_MGT_DEPT                         '#13#10
                + '    from   GEUSDSTT A, GEMTCDIT B, GEUSDLDT C                                 '#13#10
                + '   where   B.ASSET_CLS    = A.ASSET_CLS                                       '#13#10
                + '     and   B.MTR_CD       = A.MTR_CD                                          '#13#10
                + '     and   B.MTR_SUBCD    = A.MTR_SUBCD                                       '#13#10
                + '     and   C.USE_DEPT_CD  = A.USE_DEPT_CD                                     '#13#10
                + '     and   C.MANA_DEPT_CD = A.MANA_DEPT_CD                                    '#13#10
                + '     and   C.ASSET_CLS    = A.ASSET_CLS                                       '#13#10
                + '     and   C.MTR_CD       = A.MTR_CD                                          '#13#10
                + '     and   C.MTR_SUBCD    = A.MTR_SUBCD                                       '#13#10
                + '     and   C.DTE          =                                                   '#13#10
                + '            (select max(CC.DTE)                                               '#13#10
                + '               from GEUSDLDT CC                                               '#13#10
                + '              where CC.USE_DEPT_CD  = A.USE_DEPT_CD                           '#13#10
                + '                and CC.MANA_DEPT_CD = A.MANA_DEPT_CD                          '#13#10
                + '                and CC.ASSET_CLS    = A.ASSET_CLS                             '#13#10
                + '                and CC.MTR_CD       = A.MTR_CD                                '#13#10
                + '                and CC.MTR_SUBCD    = A.MTR_SUBCD                             '#13#10
                + '                and CC.DTE          <= :DTE                                   '#13#10
                + '            )                                                                 '#13#10
                + '     and   A.USE_DEPT_CD  = :I_USE_DEPT_CD                                    '#13#10
                + '     and   A.ASSET_CLS   = ''1''                                              '#13#10
                + '     and   A.MTR_CD      = isnull(rtrim('''+ aMTR_CD    + '''), A.MTR_CD)     '#13#10
                + '     and   A.MTR_SUBCD   = isnull(rtrim('''+ aMTR_SUBCD + '''), A.MTR_SUBCD)  '#13#10
                + '     and   B.ACCT_CD = isnull(rtrim( :I_ACCT_CD ), B.ACCT_CD)                 '#13#10
                (* 약품구분이 CCCODEST=166 참조 마약성이 아닌것들만 조회  *)
                + '     and   (B.DRUG_MGT_CLS NOT IN (''1'',''2'',''3'') OR B.DRUG_MGT_CLS IS NULL) '#13#10
                (* 소급하여 월말재고수정불가능하도록 현재일이후 실재고등록으로 인한 불출거래가 있을경우 조회에서 제외 *)
                + '     and   not exists (select ''Y''                                           '#13#10
                + '                         from GEUSDODT  KK , GEUSDOCT JJ                      '#13#10
                + '                        where JJ.TOUT_CLS  IN (''T'',''D'')                   '#13#10
                + '                          and JJ.TOUT_DTE  = :DTE2                            '#13#10
                + '                          and KK.TOUT_CLS  = JJ.TOUT_CLS                      '#13#10
                + '                          and KK.DEPT_CD   = JJ.DEPT_CD                       '#13#10
                + '                          and KK.YR        = JJ.YR                            '#13#10
                + '                          and KK.SEQ       = JJ.SEQ                           '#13#10
                + '                          and KK.ASSET_CLS = B.ASSET_CLS                      '#13#10
                + '                          and KK.MTR_CD    = B.MTR_CD                         '#13#10
                + '                          and KK.MTR_SUBCD = B.MTR_SUBCD                      '#13#10
                + '                          and KK.DEPT_CD   = A.USE_DEPT_CD)                   '#13#10
//                + '     order by B.ACCT_CD,   B.MTR_CD                                         ';
                // 물품의 코드 정보 정렬을 물품코드, 물품부 코드로 정리한다.
                + '     order by B.MTR_CD, B.MTR_SUBCD                                           ';


      parameters.ParamByName('DTE').Value           := FormatDateTime('YYYY-MM-DD', dtp_Dte.Date);
      parameters.ParamByName('DTE2').Value          := FormatDateTime('YYYY-MM-DD', dtp_Dte.Date);
      parameters.ParamByName('I_USE_DEPT_CD').Value := edtUse.Text;
      parameters.ParamByName('I_ACCT_CD').Value     := cboAcct.Text;
{$IFDEF DEBUG}
//    Memo1.Visible := True;
    Memo1.Text := SQL.Text;
{$ENDIF}

      Open;
   end;
end;



procedure TGE5105S0.FormCreate(Sender: TObject);
begin

//   if edtDept.Text = '' then exit;
   edtUse.Text     := s_DeptCd;
   edtUseExit(Sender);
   edtDept.Text    := edtUse.Text;
   dtp_dte.MaxDate := Date;
   dtp_dte.MinDate := EndDay(edtDept.Text, FormatDateTime('YYYY-MM-DD', Date));
   dtp_Dte.Date    := Date;
   stxYear.Caption := FormatDateTime('YYYY', Date);

   pMsgTitle := StrAlloc(256);
   StrPCopy(pMsgTitle, '일반약품 실재고등록');
end;

procedure TGE5105S0.FormActivate(Sender: TObject);
var
   i, nPos : Integer;
   sSubCD, sAsset, sCD : String;
begin
   if (GE8204S0 = nil) or (Self.Handle <> GE8204S0.hCallForm) then Exit;

   GE8204S0.hCallForm := 0;
   ShowWait(5,Self);
   Application.ProcessMessages;

   for i := 0 to (GE8204S0.slMarkItem.Count - 1) do begin    // 담아온 내용을 수행
      sSubCD := GE8204S0.slMarkItem.Strings[i];              // 자산구분을 가져온다.
      nPos   := Pos(':', sSubCD);
      sAsset := Copy(sSubCD, 1, (nPos - 1));
      Delete(sSubCD, 1, nPos);

      nPos   := Pos(':', sSubCD);               // 물품코드 7자리
      sCD    := Copy(sSubCD, 1, (nPos - 1));
      Delete(sSubcd, 1, nPos);
      // 0:0:0 이므로 나머지는 자동으로 부코드로 들어간다.

      with CDSet_Adj do begin
         Insert;
         FieldByName('ASSET_CLS').AsString := sAsset;
         FieldByName('MTR_CD').AsString    := sCD;
         FieldByName('MTR_SUBCD').AsString := sSubCD;
         dbgd_AdjColExit(dbgd_Adj);
         Post;
      end;
   end;

   HideWait(Self);
end;

procedure TGE5105S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   StrDispose(pMsgTitle);
   Action   := caFree;
   GE5105S0 := nil;
end;

procedure TGE5105S0.btnCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE5105S0.btn8204Click(Sender: TObject);
begin
   GE8204S0 := ShowClientWindow(TGE8204S0, GE8204S0);
   GE8204S0.hCallForm := Self.Handle;
end;

procedure TGE5105S0.dbgd_AdjColExit(Sender: TObject);
var
   sAssetCls, sMtrCd, sSubCd : String;
begin
   if not(CDSet_Adj.State in [dsEdit, dsInsert]) then Exit;

   case dbgd_Adj.SelectedIndex of
      0..1 : begin
         sAssetCls := '1';
         sMtrCd    := CDSet_Adj.FieldByName('B_MTR_CD').AsString;
         if (CDSet_Adj.FieldByName('B_MTR_SUBCD').AsString = '') then
            CDSet_Adj.FieldByName('B_MTR_SUBCD').AsString := '01';
         sSubCd := CDSet_Adj.FieldByName('B_MTR_SUBCD').AsString;

         CDSet_Cloned.Clone(CDSet_Adj);
         if CDSet_Cloned.Locate('B_ASSET_CLS;B_MTR_CD;B_MTR_SUBCD',
                                 VarArrayOf([sAssetCls, sMtrCd, sSubCd]), []) then begin
            MessageBox(Self.Handle, '중복되는 물품코드가 있습니다.', pMsgTitle,
                       mb_IconWarning);
            Abort;
         end;

         //getMtrQry('','');   //재고조정 대상 물품정보를 읽어온다.
         getMtrQry(sMtrCd,'');   //재고조정 대상 물품정보를 읽어온다.

         if (CDSet_MtrQry.RecordCount <= 0) then
         begin
            MessageBox(Self.Handle, '해당부서에 재고조정 대상 물품코드가 없습니다.',pMsgTitle, mb_IconInformation);
            Abort;
         end;

         with CDSet_Adj do begin
            FieldByName('B_ASSET_CLS').AsString   := sAssetCls;
            FieldByName('C_MTR_NM_KOR').AsString  := CDSet_MtrQry.FieldByName('A_MTR_NM_KOR').AsString;
            FieldByName('C_MGT_DEPT').AsString    := CDSet_MtrQry.FieldByName('A_MGT_DEPT').AsString;
            FieldByName('C_SZ').AsString          := CDSet_MtrQry.FieldByName('B_SZ').AsString;
            FieldByName('E_UNT').AsString         := CDSet_MtrQry.FieldByName('A_UNT').AsString;
            FieldByName('C_FRM_CLS').AsString     := CDSet_MtrQry.FieldByName('B_FRM_CLS').AsString;
            FieldByName('CURR_STCK_QTY').AsFloat  := CDSet_MtrQry.FieldByName('STCKQTY').AsFloat;
            FieldByName('REAL_STCK').AsFloat      := CDSet_MtrQry.FieldByName('STCKQTY').AsFloat;
            FieldByName('StateFlag').AsString     := '추가'
         end;
         dbgd_Adj.SelectedIndex := 6; // 실재고량
      end;
   end; // case ends....
end;

procedure TGE5105S0.bbt_AdjSearchClick(Sender: TObject);
begin
   if Sender = bbt_AdjSearch then
   begin
     ShowWait(1, Self);
     Application.ProcessMessages;
   end;

   with CDSet_Adj do begin
      SQL.Clear;
      SQL.Text := ' Select A.TOUT_DTE  A_TOUT_DTE,           '+
                  '        Convert(Int,A.MTR_CNT) A_MTR_CNT, '+
                  '        Convert(Int,B.LINE_NO) B_LINE_NO, '+
                  '        B.ASSET_CLS B_ASSET_CLS,          '+
                  '        B.MTR_CD  B_MTR_CD,               '+
                  '        B.MTR_SUBCD B_MTR_SUBCD,          '+
                  '        Isnull(Convert(numeric(12,2),B.QTY), 0) QTY, '+
                  '        Isnull(Convert(numeric(12,2),B.REAL_STCK),0) REAL_STCK, '+
                  '        C.MTR_NM_KOR C_MTR_NM_KOR,         '+
                  '        C.FRM_CLS    C_FRM_CLS,            '+
                  '        C.MGT_DEPT   C_MGT_DEPT,           '+
                  '        C.SZ         C_SZ,                 '+
                  '      	 C.UNT        C_UNT,                '+
                  '        E.UNT        E_UNT,                '+
                  '        Isnull(Convert(numeric(12,2),isnull(B.QTY, 0) + isnull(B.REAL_STCK, 0)),0)  CURR_STCK_QTY, '+
                  '        Isnull(Convert(numeric(12,2),B.QTY), 0) OLD_QTY, '+                  
                  '	       convert(char, '''')			 StateFlag   '+
                  ' From GEUSDOCT A, GEUSDODT B, GEMTCDIT C, GEUSDLDT D, GEUSDSTT E  '+
                  ' Where A.TOUT_CLS     = B.TOUT_CLS  '+
                  '   And A.DEPT_CD      = B.DEPT_CD   '+
                  '   And A.YR           = B.YR        '+
                  '   And A.SEQ          = B.SEQ       '+
                  '   And B.ASSET_CLS    = C.ASSET_CLS '+
                  '   And B.MTR_CD       = C.MTR_CD    '+
                  '   And B.MTR_SUBCD    = C.MTR_SUBCD '+
                  '   And C.BUY_REQ_YN   = ''Y''       '+
                  '   And D.ASSET_CLS    = B.ASSET_CLS '+
                  '   And D.MTR_CD       = B.MTR_CD    '+
                  '   And D.MTR_SUBCD    = B.MTR_SUBCD '+
                  '   And D.USE_DEPT_CD  = A.DEPT_CD   '+
                  '   And D.MANA_DEPT_CD = C.MGT_DEPT  '+
                  '   And D.ASSET_CLS    = E.ASSET_CLS '+
                  '   And D.MTR_CD       = E.MTR_CD    '+
                  '   And D.MTR_SUBCD    = E.MTR_SUBCD '+
                  '   And D.USE_DEPT_CD  = E.USE_DEPT_CD'+
                  '   And D.MANA_DEPT_CD = E.MANA_DEPT_CD '+
                  '   And D.DTE          = ( Select	max(E.DTE) from	GEUSDLDT E '+
                  '                      		 where E.USE_DEPT_CD  = A.DEPT_CD  '+
                  '		                         And E.MANA_DEPT_CD = C.MGT_DEPT '+
                  '               		         And E.ASSET_CLS    = B.ASSET_CLS'+
                  '		                         And E.MTR_CD       = B.MTR_CD   '+
                  '		                         And E.MTR_SUBCD    = B.MTR_SUBCD'+
                  '		                         And E.DTE         <= A.TOUT_DTE )'+
                  '   And A.BACK_YN      = ''A''        '+
                  '   And A.TOUT_CLS     = :I_TOUT_CLS  '+
                  '   And A.DEPT_CD      = :I_DEPT_CD   '+
                  '   And A.YR           = :I_YR        '+
                  '   And A.SEQ          = :I_SEQ       '+
                  ' Order by B.MTR_CD                   ';
      parameters.ParamByName('I_DEPT_CD').value  := edtDept.Text;
      parameters.ParamByName('I_YR').value       := stxYear.Caption;
      parameters.ParamByName('I_SEQ').value      := StrToIntDef(ed_Seq.Text,0);
      parameters.ParamByName('I_TOUT_CLS').value := stx_PutinCls.Caption;
      Open;
   end;

   if Sender = bbt_AdjSearch then
   begin
      HideWait(Self);
   end;   
   if (CDSet_Adj.RecordCount  = 0) then begin
      if Sender = bbt_AdjSearch then
        MessageBox(Self.Handle, '해당 자료가 없습니다.', pMsgTitle, mb_IconInformation);
      ed_seq.Text := '0';
      Exit;
   end;


   with CDSet_Adj do begin
      try
         //iRecCount    := FieldByName('B_LINE_NO').AsInteger;
         iRecCount    := CDSet_Adj.RecordCount;
         if FieldByName('A_TOUT_DTE').AsString <> '' Then
           dtp_Dte.Date := StrToDate(FieldByName('A_TOUT_DTE').AsString);
         stx_MtrCnt.Caption := IntToStr(iRecCount);
         btnDelete.Enabled  := True;
      except
         iRecCount   := 0;
         ed_Seq.Text := '0';
         stx_MtrCnt.Caption := '0';
         btnDelete.Enabled  := False;
      end;
      First;
      EnableControls;
   end;

   spdMtr.Enabled  := True;
   btn8204.Enabled := True;


   dbgd_Adj.SetFocus;
end;


procedure TGE5105S0.btnSaveClick(Sender: TObject);
var
   rv, i, nTot : integer;
   Mst_Save,NextSEQ : String;
   ASSET_CLS, MTR_CD, MTR_SUBCD, LINE_NO, MGT_DEPT, QTY,
   oldQTY, REAL_QTY, DMD_QTY, STATE_FLG : Variant;
   liMtr_cnt : Integer;
   procedure VariantCreate;
   begin
      nTot      := CDSet_Adj.RecordCount - 1;
      ASSET_CLS := VarArrayCreate([0, nTot], VarOleStr);
      MTR_CD    := VarArrayCreate([0, nTot], VarOleStr);
      MTR_SUBCD := VarArrayCreate([0, nTot], VarOleStr);
      LINE_NO   := VarArrayCreate([0, nTot], VarOleStr);
      MGT_DEPT  := VarArrayCreate([0, nTot], VarOleStr);
      QTY       := VarArrayCreate([0, nTot], VarOleStr);
      oldQTY    := VarArrayCreate([0, nTot], VarOleStr);
      REAL_QTY  := VarArrayCreate([0, nTot], VarOleStr);
      DMD_QTY   := VarArrayCreate([0, nTot], VarOleStr);
      STATE_FLG := VarArrayCreate([0, nTot], VarOleStr);
   end;

begin
   liMtr_cnt := 0;
   if (CDSet_Adj.State in [dsEdit, dsInsert]) then
   begin
      CDSet_Adj.Post;
   {  2004-08-19
      MessageBox(Self.Handle, '추가/수정을 완료하십시오.', pMsgTitle, mb_IconInformation);
      dbgd_Adj.SetFocus;
      Exit;
      }
   end;
   if (StrToIntDef(ed_Seq.Text,0) = 0) then Mst_Save := 'I'
                          else Mst_Save := 'E';
                          
   if (TBitBtn(Sender).Name = 'btnDelete') then
   begin
      if (MessageBox(Self.Handle, '조정번호에 해당하는 모든 자료를 삭제합니다.'#13 +
                     '삭제 작업을 계속할까요?', pMsgTitle,
                     MB_ICONQUESTION + MB_YESNO) = idNo) then Exit;
      Mst_Save := 'D';
   end;

   ShowWait(2, Self);
   Application.ProcessMessages;

   VariantCreate;
   i := 0;
   nTot := 0;
   with CDSet_Adj do
   begin
      DisableControls;
      First;
      while not(EOF) do
      begin
         if (Mst_Save = 'D') then break;


         if (Trim(FieldByName('StateFlag').AsString) <> '') then
         begin
            if  FieldByName('QTY').AsFloat = 0 then
            begin
               Next;
               Continue;
            end;

            ASSET_CLS[i] := FieldByName('B_ASSET_CLS').AsString;
            MTR_CD[i]    := FieldByName('B_MTR_CD').AsString;
            MTR_SUBCD[i] := FieldByName('B_MTR_SUBCD').AsString;
            LINE_NO[i]   := FieldByName('B_LINE_NO').AsString;
            MGT_DEPT[i]  := FieldByName('C_MGT_DEPT').AsString;
            QTY[i]       := FieldByName('QTY').AsString;
            oldQTY[i]    := FieldByName('OLD_QTY').AsString;
            if (oldQTY[i] = '') then oldQTY[i] := '0';
            REAL_QTY[i]  := FieldByName('REAL_STCK').AsString;
            DMD_QTY[i]   := '0';

            if (Mst_Save = 'D') or (TrimRight(FieldByName('StateFlag').AsString) = '삭제') then
            begin
               STATE_FLG[i] := 'D';
               Inc(nTot);
               Dec(liMtr_cnt);
            end
            else if (TrimRight(FieldByName('StateFlag').AsString) = '추가' ) then
               STATE_FLG[i] := 'I'
            else
               STATE_FLG[i] := 'E';

            Inc(i);
         end;
         inc(liMtr_cnt);
         Next;
      end; { while end }
      EnableControls;
   end;

   if (nTot > 0) and (CDSet_Adj.RecordCount = 1) then Mst_Save := 'D';

   if (i <= 0) and (Mst_Save <> 'D') then
   begin
      HideWait(Self);
      MessageBox(Self.Handle, '재고조정한  자료가 없습니다.', pMsgTitle, MB_ICONINFORMATION);
      Exit;
   end;

   NextSEQ := ge2_t_03_019(stx_PutinCls.Caption, edtDept.Text, stxYear.Caption, ed_Seq.Text,
                      FormatDateTime('YYYY-MM-DD', dtp_Dte.Date),
                      'X', 'A', 'Y',
                      liMtr_cnt, // 명세수량
                      i,    // 명세 수정 수량
                      uInfo.s_UserId,// '12345', // 수정자
                      FormatDateTime('YYYY-MM-DD', Now), // 수정일
                      Mst_Save,
                      ASSET_CLS, MTR_CD, MTR_SUBCD, LINE_NO,
                      MGT_DEPT, QTY, oldQTY, REAL_QTY, DMD_QTY, STATE_FLG);

   HideWait(Self);
   if StrToIntDef(NextSEQ,0) <= 0 then
      Exit;
   ed_Seq.Text := NextSEQ;
   MessageBox(Self.Handle, '변경사항이 저장되었습니다.', pMsgTitle, mb_IconInformation);
   if (TBitBtn(Sender).Name = 'btnDelete') then
   begin
      ed_Seq.Text := '';
   end;
   bbt_AdjSearchClick(Sender);
//   FlagClear(CDSet_Adj, 'StateFlag');

end;

procedure TGE5105S0.ed_SeqExit(Sender: TObject);
begin
   if IsDigit(ed_Seq.Text) then Exit;
   ed_Seq.Text := '0';
end;

procedure TGE5105S0.btn4408Click(Sender: TObject);
begin
   if (GE4408S0 = nil) then Application.CreateForm(TGE4408S0, GE4408S0)
                       else BringWindowToTop(GE4408S0.Handle);
end;

procedure TGE5105S0.DBNavigator1BeforeAction(Sender: TObject;
  Button: TNavigateBtn);
begin
   with CDSet_Adj do
      case Button of
         nbDelete : begin
            if (Trim(FieldByName('StateFlag').AsString) = '추가') then Exit;

            Edit;
            FieldByName('StateFlag').AsString := '삭제';
            Post;
            Abort;
         end;
         nbRefresh : begin
            if (Trim(FieldByName('StateFlag').AsString) = '삭제') then begin
               Edit;
               FieldByName('StateFlag').AsString := '';
               Post;
            end;
            Abort;
         end;
      end;
end;

procedure TGE5105S0.CDSet_AdjBeforeClose(DataSet: TDataSet);
begin
//   spdMtr.Enabled    := False;
   btn8204.Enabled   := False;
   btnDelete.Enabled := False;
   btnSave.Enabled   := False;

   stx_MtrCnt.Caption := '0';
end;

procedure TGE5105S0.dbgd_AdjKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   case Key of
      vk_Return : begin
         PostMessage(dbgd_Adj.Handle, wm_KeyDown, vk_Tab, 0);
         Key := 0;
      end;
      vk_Down :
         if (CDSet_Adj.State = dsInsert) then Key := 0;
   end;
end;

procedure TGE5105S0.CDSet_AdjAfterPost(DataSet: TDataSet);
begin
   btnSave.Enabled := True;
end;

procedure TGE5105S0.CDSet_AdjBeforePost(DataSet: TDataSet);
begin
   with DataSet do begin
      if (FieldByName('C_MTR_NM_KOR').AsString = '') then begin
         HideWait(Self);
         MessageBox(Self.Handle, '물품코드를 정확히 입력하세요.', pMsgTitle, mb_IconInformation);
         Abort;
         Exit;
      end;

      if (FieldByName('REAL_STCK').AsFloat > 999999999) then begin
         HideWait(Self);
         MessageBox(Self.Handle, '실재고량이 너무 큽니다.', pMsgTitle, mb_IconInformation);
         Abort;
         Exit;
      end;
      FieldByName('QTY').AsFloat := FieldByName('CURR_STCK_QTY').AsFloat -
                                    FieldByName('REAL_STCK').AsFloat;
          { 2004-08-19 BeforInsert로 이동
      if (State = dsInsert) then begin
         Inc(iRecCount);
         FieldByName('B_LINE_NO').AsInteger := iRecCount;
         stx_MtrCnt.Caption := IntToStr(iRecCount);
      end; }
   end;
end;

procedure TGE5105S0.DS_AdjDataChange(Sender: TObject; Field: TField);
var  bTF : Boolean;
begin
   bTF := not((CDSet_Adj.FieldByName('B_MTR_CD').AsString = '') or
              (Trim(   CDSet_Adj.FieldByName('StateFlag').AsString) = '추가'));
   dbgd_Adj.Columns[0].ReadOnly := bTF;
   dbgd_Adj.Columns[1].ReadOnly := bTF;
   dbgd_Adj.Columns[6].ReadOnly := bTF;
end;

procedure TGE5105S0.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (Key = vk_Return) then
   begin
    if (ActiveControl is TDBGrid) then Exit;
    SelectNext(ActiveControl, True, True);
   end
   else if (Key = vk_F12) then
   begin
    if Memo1.Visible  then
      Memo1.Visible := False
    else
      Memo1.Visible := True;
   end;
end;

procedure TGE5105S0.edtUseExit(Sender: TObject);
begin
   if Trim(edtUse.Text) = '' then Exit;
   stxDept.Caption := GetDeptNm(edtUse.Text);
   if (stxDept.Caption = '') then begin
      MessageBox(Self.Handle, '틀린 부서코드입니다.', pMsgTitle, mb_IconInformation);
      edtUse.SetFocus;
   end;
   edtDept.Text := edtUse.Text;

   Memo1.Lines.Clear;
   with DM3.CDAcctNM do begin
      parameters.ParamByName('I_MGT_DEPT_CD').Value := gsPHM;
      parameters.ParamByName('I_ASSET_CLS').Value := '1';
      Open;
      while not(EOF) do begin
         cboAcct.Items.Add(FieldByName('ACCT_CD').AsString);
         Memo1.Lines.Add(FieldByName('ACCT_NM').AsString);
         Next;
      end;
      Close;
   end;
end;

procedure TGE5105S0.dbgd_AdjEnter(Sender: TObject);
begin
   if CDSet_Adj.Active then Exit;

   if (edtDept.Text = '') then begin
      MessageBox(Self.Handle, '부서를 입력하세요.', pMsgTitle, mb_IconInformation);
      edtUse.SetFocus;
      Exit;
   end;
  // bbt_AdjSearchClick(bbt_AdjSearch);
end;

procedure TGE5105S0.spdMtrClick(Sender: TObject);
begin
   if cboAcct.Text = '' then
     if (MessageBox(Self.Handle, '모든 계정과목 물품들을 조회하십니까?', pMsgTitle, mb_IconQuestion + mb_YesNo) = idNo) then Exit;

   if (CDSet_Adj.Active) then
      if (CDSet_Adj.State in [dsEdit, dsInsert]) then CDSet_Adj.Cancel;

   try
      if (CDSet_Adj.Active) then
      begin
         if (CDSet_Adj.State in [dsEdit, dsInsert]) then CDSet_Adj.Cancel;
         if (StrToIntDef(ed_Seq.Text,0) > 0 ) and
            (CDSet_Adj.RecordCount > 0 ) then
         begin
            (*2001-01-04무조건 새번호로 생성되던거를 현재번호에 추가되도록 수정 *)
            if MessageDlg(' 조회한 물품에 대해 새로운 등록번호를 생성하시겠습니까?' + chr(13) + chr(13) +
                         ' [YES-신규등록번호]   [NO-현재번호] ' , mtConfirmation , [mbYes]+[mbNo], 0) = mrYes then
            begin
              iRecCount   := 0;
              ed_Seq.Text := '0';
              bbt_AdjSearchClick(Sender);
            end;
         end
         else
         begin
             iRecCount   := 0;
             ed_Seq.Text := '0';
             bbt_AdjSearchClick(Sender);
         end;
      end
      else
      begin
           iRecCount   := 0;
           ed_Seq.Text := '0';
           bbt_AdjSearchClick(Sender);
      end;

      ShowWait(10, Self);
      Application.ProcessMessages;

      with CDSet_MtrQry do
      begin
         getMtrQry('','');   //재고조정 대상 물품정보를 읽어온다.
         CDSet_Adj.DisableControls ;
         CDSet_Adj.BeforePost := nil; //2004-08-19 CDSet_AdjBeforePost
         while not(EOF) do
         begin
            CDSet_Adj.Append;
            CDSet_Adj.FieldByName('B_ASSET_CLS').AsString   := FieldByName('A_ASSET_CLS').AsString;
            CDSet_Adj.FieldByName('B_MTR_CD').AsString      := FieldByName('A_MTR_CD').AsString;
            CDSet_Adj.FieldByName('B_MTR_SUBCD').AsString   := FieldByName('A_MTR_SUBCD').AsString;
            CDSet_Adj.FieldByName('C_MTR_NM_KOR').AsString  := FieldByName('A_MTR_NM_KOR').AsString;
            CDSet_Adj.FieldByName('C_MGT_DEPT').AsString    := FieldByName('A_MGT_DEPT').AsString;
            CDSet_Adj.FieldByName('C_SZ').AsString          := FieldByName('B_SZ').AsString;
            CDSet_Adj.FieldByName('E_UNT').AsString         := FieldByName('A_UNT').AsString;
            CDSet_Adj.FieldByName('C_FRM_CLS').AsString     := FieldByName('B_FRM_CLS').AsString;
            CDSet_Adj.FieldByName('CURR_STCK_QTY').AsFloat  := FieldByName('STCKQTY').AsFloat;
            CDSet_Adj.FieldByName('REAL_STCK').AsFloat      := FieldByName('STCKQTY').AsFloat;
            CDSet_Adj.FieldByName('StateFlag').AsString     := '추가';
   //         dbgd_AdjColExit(dbgd_Adj);            2004-08-19 물품에 대한 정보를 이미 조회했는데...colexit에서 다시 조회해서 시간이 오래걸림.
            CDSet_Adj.Post;
            if (CDSet_Adj.State = dsInsert) then Break;
            Next;
         end;
         CDSet_Adj.First;
         dbgd_Adj.SelectedIndex := 6; // 실재고량
         CDSet_Adj.BeforePost := CDSet_AdjBeforePost; //2004-08-19       
         CDSet_Adj.EnableControls ;
         Close;
      end;
   finally
      HideWait(Self);
   end;
end;

procedure TGE5105S0.CDSet_AdjAfterDelete(DataSet: TDataSet);
begin
   Dec(iRecCount);
   stx_MtrCnt.Caption := IntToStr(iRecCount);
end;

procedure TGE5105S0.dtp_DteChange(Sender: TObject);
begin
  stxYear.Caption := Copy(DateToStr(dtp_Dte.Date),1,4);
end;

procedure TGE5105S0.ed_SeqKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then bbt_AdjSearchClick(bbt_AdjSearch);
end;

procedure TGE5105S0.CDSet_AdjNewRecord(DataSet: TDataSet);
begin
   dbgd_Adj.SelectedIndex := 0;
   with DataSet do
   begin
      Inc(iRecCount);
      FieldByName('B_LINE_NO').AsInteger := iRecCount;
      stx_MtrCnt.Caption := IntToStr(iRecCount);
   end;
end;

end.

