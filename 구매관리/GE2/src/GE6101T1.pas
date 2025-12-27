{==============================================================================
   화일이름 : GE5203T0.PAS
   작 성 일 :
   작 성 자 :
   화일설명 : 구매/재고 약제부 임상시험 입고관리
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE6101T1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, DBCtrls,
  Grids, DBGrids, StdCtrls, Buttons, ComCtrls, ExtCtrls, Db, 
  Numedit, Mask, Menus, Dialogs,     Variants, ADODB, DBClient;

type
  TGE6101S1 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    btnClose: TBitBtn;
    btnSave: TBitBtn;
    btn8204: TBitBtn;
    dbgrdData: TDBGrid;
    DBNavigator1: TDBNavigator;
    dsr1: TDataSource;
    bbtSearch: TBitBtn;
    lstQty: TListBox;
    Label5: TLabel;
    stxName: TStaticText;
    btnInsert: TBitBtn;
    spbNum: TSpeedButton;
    lstProd: TListBox;
    gbx1: TGroupBox;
    Label8: TLabel;
    Label10: TLabel;
    spbDate: TSpeedButton;
    dtpDate: TDateTimePicker;
    dtpOrder: TDateTimePicker;
    dtpOrder_T: TDateTimePicker;
    spb1: TSpeedButton;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    DS_Won: TDataSource;
    Panel_Won: TPanel;
    dbgd_Won: TDBGrid;
    spb2: TSpeedButton;
    bbtProd: TBitBtn;
    pnProd: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label7: TLabel;
    stxType: TStaticText;
    edtDept: TEdit;
    edtSeq: TEdit;
    edtTo: TEdit;
    pnFr_To: TPanel;
    Label1: TLabel;
    DTP_F: TDateTimePicker;
    DTP_T: TDateTimePicker;
    edYear: TEdit;
    CDSetTmp: TADOQuery;
    CDSet1: TADOQuery;
    CDS_Won: TADOQuery;
    CDClone: TADOQuery;
    CDS_Dup: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure dbgrdDataColExit(Sender: TObject);
    procedure bbtSearchClick(Sender: TObject);
    procedure dsr1StateChange(Sender: TObject);
    procedure DBNavigator1BeforeAction(Sender: TObject;
      Button: TNavigateBtn);
    procedure btnDeleteClick(Sender: TObject);
    procedure btn8204Click(Sender: TObject);
    procedure edtSeqChange(Sender: TObject);
    procedure dtpDateChange(Sender: TObject);
    procedure edtDeptExit(Sender: TObject);
    procedure edtSeqExit(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure dbgrdDataKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbgrdDataEnter(Sender: TObject);
    procedure btnInsertClick(Sender: TObject);
    procedure spb1Click(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure spb2Click(Sender: TObject);
    procedure bbtProdClick(Sender: TObject);
    procedure spbNumClick(Sender: TObject);
    procedure CDSet1AfterOpen(DataSet: TDataSet);
    procedure CDSet1BeforeClose(DataSet: TDataSet);
    procedure CDSet1BeforeInsert(DataSet: TDataSet);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure CDSet1AfterEdit(DataSet: TDataSet);
    procedure CDSet1NewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    pMsgTitle : PChar;
  public
    { Public declarations }
  end;

var
  GE6101S1: TGE6101S1;

implementation

uses
  DBT1, DBT0, ge2_t_13_c, GE8204T0, GEFunc, GegValue, GE6101T0, GEWait;

{$R *.DFM}

procedure TGE6101S1.FormCreate(Sender: TObject);
begin
   dtpOrder.Date   := Date;
   dtpOrder_T.Date := Date;
   dtpDate.Date    := Date;

   DTP_F.Date      := Date; // 생산지시 기간으로 조회
   DTP_T.Date      := Date;

   edYear.Text     := FormatDateTime('YYYY', Date);

   edtDept.Text    := s_DeptCD;
   stxName.Caption := s_DeptNM;

   pMsgTitle := StrAlloc(256);
   StrPCopy(pMsgTitle, '원내제제 입고관리');

   Panel_Won.Height := 1;
end;

procedure TGE6101S1.FormActivate(Sender: TObject);
var
   i, nPos : Integer;
   sSubCD, sAsset, sCD : String;
begin
   if (GE8204S0 = nil) or (Self.Handle <> GE8204S0.hCallForm) then Exit;

   GE8204S0.hCallForm := 0;
   ShowWait(5);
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

      with CDSet1 do begin
         Insert;
         FieldByName('ASSET_CLS').AsString := sAsset;
         FieldByName('MTR_CD').AsString    := sCD;
         FieldByName('MTR_SUBCD').AsString := sSubCD;
         dbgrdDataColExit(dbgrdData);
         Post;
      end;
   end;

   HideWait;
end;

procedure TGE6101S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   StrDispose(pMsgTitle);
   Action   := caFree;
   GE6101S1 := nil;
end;

procedure TGE6101S1.btnCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE6101S1.dbgrdDataColExit(Sender: TObject);
var i : Integer;
   sAsset, sCd, sSub : String;

   function GetItemData : Boolean;
   var
      sAcctCd, sMsg : String;
      pMsg : PChar;
   begin
      Result := True;
      with CDSetTmp do
      begin
         //ge2_d_03.sql gem_sel_GEMTCDIT_20
         SQL.Clear;
         SQL.Text := ' select                                          '
                   + '        A.MTR_NM_KOR            A_MTR_NM_KOR,    '
                   + '        A.SZ                    A_SZ,            '
                   + '        A.MGT_DEPT              A_MGT_DEPT,      '
                   + '        B.UNT                   B_UNT,           '
                   + '        B.CONV_QTY              B_CONV_QTY,      '
                   + '        C.PROD_MAKE_WAY         C_PROD_MAKE_WAY, '
                   + '        C.PROD_AVAR             C_PROD_AVAR      '
                   + '   from                                          '
                   + '        GEMTCDIT A, GEUSDSTT B, GEPDTBMT C       '
                   + '  where                                          '
                   + '        A.ASSET_CLS      = :I_ASSET_CLS          '
                   + '    and A.MTR_CD         = :I_MTR_CD             '
                   + '    and A.MTR_SUBCD      = :I_MTR_SUBCD          '
                   + '    and A.BUY_REQ_YN     = ''Y''                 '
                   + '    and A.SELF_PROD_CD   = ''Y''                 '
                   + '    and B.ASSET_CLS      = A.ASSET_CLS           '
                   + '    and B.MTR_CD         = A.MTR_CD              '
                   + '    and B.MTR_SUBCD      = A.MTR_SUBCD           '
                   + '    and B.USE_DEPT_CD    = :I_USE_DEPT_CD        '
                   + '    and C.ASSET_CLS      = A.ASSET_CLS           '
                   + '    and C.PROD_CD        = A.MTR_CD              '
                   + '    and C.PROD_MTR_SUBCD = A.MTR_SUBCD           ' ;

         parameters.ParamByName('I_ASSET_CLS').Value   := sAsset;
         parameters.ParamByName('I_MTR_CD').Value      := sCd;
         parameters.ParamByName('I_MTR_SUBCD').Value   := sSub;
         parameters.ParamByName('I_USE_DEPT_CD').Value := edtDept.Text;

         Open;
         if (RecordCount > 0) then begin
            Result := False;
            CDSet1.FieldByName('B_MTR_NM_KOR').AsString    := FieldByName('A_MTR_NM_KOR').AsString;
            CDSet1.FieldByName('B_SZ').AsString            := FieldByName('A_SZ').AsString;
            CDSet1.FieldByName('C_UNT').AsString           := FieldByName('B_UNT').AsString;
            CDSet1.FieldByName('CONV_QTY').AsInteger       := FieldByName('B_CONV_QTY').AsInteger;
            CDSet1.FieldByName('B_MGT_DEPT').AsString      := FieldByName('A_MGT_DEPT').AsString;
            CDSet1.FieldByName('A_PROD_MAKE_WAY').AsString := FieldByName('C_PROD_MAKE_WAY').AsString;
            CDSet1.FieldByName('A_PROD_AVAR').AsString     := FieldByName('C_PROD_AVAR').AsString;
            CDSet1.FieldByName('A_PLAN_STCK').AsFloat      := 0;
            CDSet1.FieldByName('A_REAL_PROD').AsFloat      := 0;
            CDSet1.FieldByName('A_SEQ').AsInteger          := 0;
            CDSet1.FieldByName('RAW_OUT_NO').AsString      := '0';
            CDSet1.FieldByName('PROD_IN_NO').AsString      := '0';
            CDSet1.FieldByName('A_MAK_DTE').AsString       := FormatDateTime('yyyy-mm-dd', dtpOrder.Date);
            CDSet1.FieldByName('A_PROD_DTE').AsString      := FormatDateTime('yyyy-mm-dd', dtpDate.Date);
            CDSet1.FieldByName('A_LOSS_STCK').AsFloat      := 0;
         end; {if RecordCount end }
         Close;
      end; { with end }
   end;

begin
   if not(CDSet1.State in [dsEdit, dsInsert]) then Exit;

   case dbgrdData.SelectedIndex of
      0..1 : begin
         if CDSet1.FieldByName('A_ASSET_CLS').IsNull then
            CDSet1.FieldByName('A_ASSET_CLS').AsString := '1';
         if CDSet1.FieldByName('A_PROD_ODR_SUBCD').IsNull then
            CDSet1.FieldByName('A_PROD_ODR_SUBCD').AsString := '01';

         sAsset := CDSet1.FieldByName('A_ASSET_CLS').AsString;
         sCd    := CDSet1.FieldByName('A_PROD_ODR_CD').AsString;
         sSub   := CDSet1.FieldByName('A_PROD_ODR_SUBCD').AsString;

         CDClone.Clone(CDSet1);
         if CDClone.Locate('A_ASSET_CLS;A_PROD_ODR_CD;A_PROD_ODR_SUBCD',
                           VarArrayOf([sAsset, sCD, sSub]), []) then begin
            MessageBox(Self.Handle, '중복된 자료입니다.', pMsgTitle, MB_ICONWARNING);
            Abort;
            Exit;
         end;

         if GetItemData then begin
            MessageBox(Self.Handle, '해당 물품정보가 없습니다.', pMsgTitle, MB_ICONINFORMATION);
            Abort;
            Exit;
         end;

         // 중복을 점검한다.
         CDS_Dup.Close;
         with CDS_Dup do
         begin
            //ge2_d_03.sql  gep_sel_GEPDTORT_09
            SQL.Clear;
            SQL.Text := ' SELECT count(*) MTR_CNT            '
                      + '   FROM GEPDTORT                    '
                      + '  WHERE PROD_ODR_CD = :PROD_ODR_CD  '
                      + '    AND MAK_DTE     = :MAK_DTE      ';
            parameters.ParamByName('PROD_ODR_CD').Value := CDSet1.FieldByName('A_PROD_ODR_CD').AsString;
            parameters.ParamByName('MAK_DTE').Value     := FormatDateTime('YYYY-MM-DD',dtpOrder.Date);
         end;
         CDS_Dup.Open;
         if CDS_Dup.FieldByName('MTR_CNT').AsInteger > 0 then
            begin
               ShowMessage('해당 생산지시일에 이미 자료가 있습니다');
               CDS_Dup.Close;
               Exit;
            end;
         CDS_Dup.Close;

         dbgrdData.SelectedIndex := 6; // 생산지시량으로
      end; { 0..1 end }
      6 : begin
             if CDSet1.FieldByName('A_PLAN_STCK').AsInteger = 0 then
                begin
                   ShowMessage('생산지시 수량을 다시 입력하세요!!');
                   dbgrdData.SelectedIndex := 0;
                end;

             CDS_Won.Close;
             with CDS_Won do
             begin
                //ge2_d_03.sql gep_sel_GEPDTBST_04:
                SQL.Clear;
                SQL.Text := ' select  A.RAW_ASSET_CLS,                                       '
                          + '         A.RAW_MTR_CD,                                          '
                          + '         A.RAW_MTR_SUBCD,                                       '
                          + '         A.BASIC_USE,                                           '
                          + '         B.MGT_DEPT,                                            '
                          + '         B.MTR_NM_KOR,                                          '
                          + '         B.SZ,                                                  '
                          + '         C.B_M_STCK_QTY,                                        '
                          + '         (A.BASIC_USE * :UseQty )        REAL_QTY               '
                          + '   from  GEPDTBST A, GEMTCDIT B, GEUSDLDT C                     '
                          + '   where A.PROD_ASSET_CLS = :ASSET_CLS                          '
                          + '   and   A.PROD_CD        = :MTR_CD                             '
                          + '   and   A.PROD_MTR_SUBCD = :MTR_SUBCD                          '
                          + '   and   B.ASSET_CLS      = A.RAW_ASSET_CLS                     '
                          + '   and   B.MTR_CD         = A.RAW_MTR_CD                        '
                          + '   and   B.MTR_SUBCD      = A.RAW_MTR_SUBCD                     '
                          + '   and   C.USE_DEPT_CD    = :USE_DEPT_CD                        '
//2005-01-15                          + '   and   C.MANA_DEPT_CD   = B.MGT_DEPT                          '
                          + '   and   C.ASSET_CLS      = A.RAW_ASSET_CLS                     '
                          + '   and   C.MTR_CD         = A.RAW_MTR_CD                        '
                          + '   and   C.MTR_SUBCD      = A.RAW_MTR_SUBCD                     '
                          + '   and   C.DTE            =                                     '
                          + '                   (select max(EE.DTE)                          '
                          + '                     from   GEUSDLDT EE                         '
                          + '                     where  EE.USE_DEPT_CD    = C.USE_DEPT_CD   '
//2005-01-15                          + '                     and    EE.MANA_DEPT_CD   = B.MGT_DEPT      '
                          + '                     and    EE.ASSET_CLS      = A.RAW_ASSET_CLS '
                          + '                     and    EE.MTR_CD         = A.RAW_MTR_CD    '
                          + '                     and    EE.MTR_SUBCD      = A.RAW_MTR_SUBCD '
                          + '                     and    EE.DTE           <= :DTE  )         ';

                parameters.ParamByName('UseQty').Value      := CDSet1.FieldByName('A_PLAN_STCK').AsInteger;
                parameters.ParamByName('ASSET_CLS').Value   := CDSet1.FieldByName('A_ASSET_CLS').AsString;
                parameters.ParamByName('MTR_CD').Value      := CDSet1.FieldByName('A_PROD_ODR_CD').AsString;
                parameters.ParamByName('MTR_SUBCD').Value   := CDSet1.FieldByName('A_PROD_ODR_SUBCD').AsString;
                parameters.ParamByName('USE_DEPT_CD').Value := gsPHM;
                parameters.ParamByName('DTE').Value         := FormatDateTime('YYYY-MM-DD',dtpOrder.Date);
                Open;
             end;

             i := 0;
             if CDS_Won.RecordCount > 0 then
                begin
                   CDS_Won.First;
                   while not CDS_Won.Eof do
                   begin
                      if (CDS_Won.FieldByName('A_RAW_MTR_CD').AsString <> 'WDST') AND
                         (CDS_Won.FieldByName('REAL_QTY').AsFloat
                          > CDS_Won.FieldByName('C_B_M_STCK_QTY').AsFloat) then i := 1;

                      CDS_Won.Next
                   end;
                end
             else
                begin
                   Showmessage('생산 BOM_SUB를 먼저 등록하세요!!');
                   Exit;
                end;

             if i = 1 then
                begin
                   Showmessage('하단의 원료List에 현재고를 점검하세요');
                   dbgrdData.SelectedIndex := 0;
                   CDSet1.FieldByName('A_REAL_PROD').AsFloat := 0;
                   CDSet1.FieldByName('A_PLAN_STCK').AsFloat := 0;
                end
             else
                CDSet1.FieldByName('A_REAL_PROD').AsFloat := CDSet1.FieldByName('A_PLAN_STCK').AsFloat;

             // 원료list 판넬
             Panel_Won.Height := 80;
          end; { 5 end}
   end; { case end }
end;

procedure TGE6101S1.bbtSearchClick(Sender: TObject);
begin
   ShowWait(1);
   Application.ProcessMessages;

   with CDSet1 do
   begin
      Close;
      if spbNum.Caption = '생산지시번호' then
      begin  // 생산지시 번호 별로 조회 시 사용한다.
         //ge2_d_03.sql gep_sel_GEPDTORT_01--Ep1
         SQL.Clear;
         SQL.Text := ' select A.PROD_CLS                              A_PROD_CLS,       '
                   + '        A.DEPT_CD                               A_DEPT_CD,        '
                   + '        A.YR                                    A_YR,             '
                   + '        A.SEQ                                   A_SEQ,            '
                   + '        A.MAK_DTE                               A_MAK_DTE,        '
                   + '        A.PROD_DTE                              A_PROD_DTE,       '
                   + '        A.ASSET_CLS                             A_ASSET_CLS,      '
                   + '        A.PROD_ODR_CD                           A_PROD_ODR_CD,    '
                   + '        A.PROD_ODR_SUBCD                        A_PROD_ODR_SUBCD, '
                   + '        A.PLAN_STCK                             A_PLAN_STCK,      '
                   + '        A.LOSS_STCK                             A_LOSS_STCK,      '
                   + '        A.REAL_PROD                             A_REAL_PROD,      '
                   + '        substring(A.RAW_OUT_NO, 11, 5)          RAW_OUT_NO,       '
                   + '        substring(A.PROD_IN_NO, 11, 5)          PROD_IN_NO,       '
                   + '        A.PROD_MAKE_WAY                         A_PROD_MAKE_WAY,  '
                   + '        A.PROD_AVAR                             A_PROD_AVAR,      '
                   + '        A.WDST_IN_NO                            A_WDST_IN_NO,     '
                   + '        substring(A.WDST_IN_NO, 11, 5)          WDST_SEQ,         '
                   + '        B.MTR_NM_KOR                            B_MTR_NM_KOR,     '
                   + '        B.SZ                                    B_SZ,             '
                   + '        B.MGT_DEPT                              B_MGT_DEPT,       '
                   + '        C.UNT                                   C_UNT,            '
                   + '        C.CONV_QTY                              CONV_QTY,         '
                   + '        convert(varchar,'''')                   StateFlg          '
                   + '  from  GEPDTORT A, GEMTCDIT B, GEUSDSTT C                        '
                   + ' where  A.PROD_CLS      like    :PROD_CLS                         '
                   + '   and  A.DEPT_CD       like    :DEPT_CD                          '
                   + '   and  A.YR            like    :YR                               '
                   + '   and  A.SEQ           between :SEQ_F  and :SEQ_T                '
                   + '   and  A.MAK_DTE       between :DTE_F  and :DTE_T                '
                   + '   and  B.ASSET_CLS           = A.ASSET_CLS                       '
                   + '   and  B.MTR_CD              = A.PROD_ODR_CD                     '
                   + '   and  B.MTR_SUBCD           = A.PROD_ODR_SUBCD                  '
                   + '   and  C.USE_DEPT_CD         = A.DEPT_CD                         '
                   + '   and  C.ASSET_CLS           = A.ASSET_CLS                       '
                   + '   and  C.MTR_CD              = A.PROD_ODR_CD                     '
                   + '   and  C.MTR_SUBCD           = A.PROD_ODR_SUBCD                  ';

         parameters.ParamByName('PROD_CLS').Value := stxType.Caption;
         parameters.ParamByName('DEPT_CD').Value  := edtDept.Text;
         parameters.ParamByName('YR').Value       := edYear.Text;
         parameters.ParamByName('SEQ_F').Value    := StrToIntDef(edtSeq.Text,0);
         parameters.ParamByName('SEQ_T').Value    := StrToIntDef(edtTo.Text,0);
         parameters.ParamByName('DTE_F').Value    := FormatDateTime('yyyy-mm-dd', dtpOrder.MinDate);
         parameters.ParamByName('DTE_T').Value    := FormatDateTime('yyyy-mm-dd', dtpOrder_T.MaxDate);

      end
      else
      begin
         if DateToStr(DTP_F.Date) > DateToStr(DTP_T.Date) Then
         begin
            HideWait;
            ShowMessage('생산기간을 점검 후 작업 하세요!!');
            Exit;
         end;

         //ge2_d_03.sql  gep_sel_GEPDTORT_02:  --EP_FT
         SQL.Clear;
         SQL.Text := ' select A.PROD_CLS                                  A_PROD_CLS,       '     
                   + '        A.DEPT_CD                                   A_DEPT_CD,        '  
                   + '        A.YR                                        A_YR,             '  
                   + '        A.SEQ                                       A_SEQ,            '  
                   + '        A.MAK_DTE                                   A_MAK_DTE,        '  
                   + '        A.PROD_DTE                                  A_PROD_DTE,       '  
                   + '        A.ASSET_CLS                                 A_ASSET_CLS,      '  
                   + '        A.PROD_ODR_CD                               A_PROD_ODR_CD,    '  
                   + '        A.PROD_ODR_SUBCD                            A_PROD_ODR_SUBCD, '  
                   + '        A.PLAN_STCK                                 A_PLAN_STCK,      '  
                   + '        A.LOSS_STCK                                 A_LOSS_STCK,      '  
                   + '        A.REAL_PROD                                 A_REAL_PROD,      '  
                   + '        substring(A.RAW_OUT_NO, 11, 5)              RAW_OUT_NO,       '
                   + '        substring(A.PROD_IN_NO, 11, 5)              PROD_IN_NO,       '
                   + '        A.PROD_MAKE_WAY                             A_PROD_MAKE_WAY,  '
                   + '        A.PROD_AVAR                                 A_PROD_AVAR,      '
                   + '        A.WDST_IN_NO                                A_WDST_IN_NO,     '
                   + '        substring(A.WDST_IN_NO, 11, 5)              WDST_SEQ,         '
                   + '        B.MTR_NM_KOR                                B_MTR_NM_KOR,     '
                   + '        B.SZ                                        B_SZ,             '
                   + '        B.MGT_DEPT                                  B_MGT_DEPT,       '
                   + '        C.UNT                                       C_UNT,            '
                   + '        C.CONV_QTY                                  CONV_QTY,         '
                   + '        convert(varchar,'''')                       StateFlg          '
                   + '  from  GEPDTORT A, GEMTCDIT B, GEUSDSTT C                            '
                   + ' where  A.MAK_DTE       between :DTE_F  and :DTE_T                    '
                   + '   and  B.ASSET_CLS           = A.ASSET_CLS                           '
                   + '   and  B.MTR_CD              = A.PROD_ODR_CD                         '
                   + '   and  B.MTR_SUBCD           = A.PROD_ODR_SUBCD                      '
                   + '   and  C.USE_DEPT_CD         = A.DEPT_CD                             '
                   + '   and  C.ASSET_CLS           = A.ASSET_CLS                           '
                   + '   and  C.MTR_CD              = A.PROD_ODR_CD                         '
                   + '   and  C.MTR_SUBCD           = A.PROD_ODR_SUBCD                      ';

         parameters.ParamByName('DTE_F').Value    := FormatDateTime('YYYY-MM-DD',DTP_F.Date);
         parameters.ParamByName('DTE_T').Value    := FormatDateTime('YYYY-MM-DD',DTP_T.Date);
      end;
      Open;
   end;

   dbgrdData.SetFocus;
   HideWait;
end;

procedure TGE6101S1.dsr1StateChange(Sender: TObject);
begin
   btnSave.Enabled := True;
end;

procedure TGE6101S1.DBNavigator1BeforeAction(Sender: TObject;
  Button: TNavigateBtn);
begin
   with CDSet1 do begin
      if (State in [dsEdit, dsInsert]) then Exit;

      case Button of
         nbDelete :
            if (FieldByName('StateFlg').AsString <> '추가') then begin
               Edit;
               FieldByName('StateFlg').AsString := '삭제';
               Post;
               Abort;
            end;
         nbRefresh :
            if (FieldByName('StateFlg').AsString = '삭제') then begin
               Edit;
               FieldByName('StateFlg').AsString := '';
               Post;
               Abort;
            end;
      end; { case end }
   end;
end;

procedure TGE6101S1.btnDeleteClick(Sender: TObject);
var
  rv, nTot : LongInt;
  SEQ, ASSET_CLS, MTR_CD, MTR_SUBCD, MGT_DEPT, OUT_NO, IN_NO, MAKE_WAY, AVAR,
  MAK_DTE, PROD_DTE, PLAN, REAL, oldPLAN, oldREAL, StateFlg, LOSS_STCK,
  old_LOSS, WDST_SEQ, WDST_Flg, WDST_QTY : Variant;

  procedure CreateVariant;
  begin
    nTot      := CDSet1.RecordCount;

    SEQ       := VarArrayCreate([0, nTot], varOleStr);
    ASSET_CLS := VarArrayCreate([0, nTot], varOleStr);
    MTR_CD    := VarArrayCreate([0, nTot], varOleStr);
    MTR_SUBCD := VarArrayCreate([0, nTot], varOleStr);
    MGT_DEPT  := VarArrayCreate([0, nTot], varOleStr);
    OUT_NO    := VarArrayCreate([0, nTot], varOleStr);
    IN_NO     := VarArrayCreate([0, nTot], varOleStr);
    MAKE_WAY  := VarArrayCreate([0, nTot], varOleStr);
    AVAR      := VarArrayCreate([0, nTot], varOleStr);
    PLAN      := VarArrayCreate([0, nTot], varOleStr);
    REAL      := VarArrayCreate([0, nTot], varOleStr);
    oldPLAN   := VarArrayCreate([0, nTot], varOleStr);
    oldREAL   := VarArrayCreate([0, nTot], varOleStr);
    StateFlg  := VarArrayCreate([0, nTot], varOleStr);
    MAK_DTE   := VarArrayCreate([0, nTot], varOleStr);
    PROD_DTE  := VarArrayCreate([0, nTot], varOleStr);
    LOSS_STCK := VarArrayCreate([0, nTot], varOleStr);
    old_LOSS  := VarArrayCreate([0, nTot], varOleStr);
    WDST_SEQ  := VarArrayCreate([0, nTot], varOleStr);
    WDST_Flg  := VarArrayCreate([0, nTot], varOleStr);
    WDST_QTY  := VarArrayCreate([0, nTot], varOleStr);
  end;

begin
  if (CDSet1.State in [dsEdit, dsInsert]) then CDSet1.Cancel;

  ShowWait(2);
  Application.ProcessMessages;

  CreateVariant;
  nTot := 0;
  with CDSet1 do begin
    DisableControls;

    First;
    while not(EOF) do begin
      if (FieldByName('StateFlg').AsString <> '') then begin
        SEQ[nTot]       := FieldByName('A_SEQ').AsString;
//      ASSET_CLS[nTot] := FieldByName('A_ASST_CLS').AsString;
        ASSET_CLS[nTot] := '1';
        MTR_CD[nTot]    := FieldByName('A_PROD_ODR_CD').AsString;
        MTR_SUBCD[nTot] := FieldByName('A_PROD_ODR_SUBCD').AsString;
        MGT_DEPT[nTot]  := FieldByName('B_MGT_DEPT').AsString;
        OUT_NO[nTot]    := FieldByName('RAW_OUT_NO').AsString;
        IN_NO[nTot]     := FieldByName('PROD_IN_NO').AsString;
        MAKE_WAY[nTot]  := FieldByName('A_PROD_MAKE_WAY').AsString;
        AVAR[nTot]      := FieldByName('A_PROD_AVAR').AsString;
        PLAN[nTot]      := FieldByName('A_PLAN_STCK').AsString;
        REAL[nTot]      := FieldByName('A_REAL_PROD').AsString;
        oldPLAN[nTot]
          := lstProd.Items.Values[FieldByName('A_SEQ').AsString +
                                  FieldByName('A_PROD_ODR_CD').AsString +
                                  FieldByName('A_PROD_ODR_SUBCD').AsString];
        oldREAL[nTot]
          := lstQty.Items.Values[FieldByName('A_SEQ').AsString +
                                 FieldByName('A_PROD_ODR_CD').AsString +
                                 FieldByName('A_PROD_ODR_SUBCD').AsString];
        MAK_DTE[nTot]   := FieldByName('A_MAK_DTE').AsString;
        PROD_DTE[nTot]  := FieldByName('A_PROD_DTE').AsString;
        LOSS_STCK[nTot] := FloatToStr(FieldByName('A_PLAN_STCK').AsFloat -
                                      FieldByName('A_REAL_PROD').AsFloat);
        old_LOSS[nTot]  := FieldByName('A_LOSS_STCK').AsString;
        WDST_SEQ[nTot]  := FieldByName('WDST_SEQ').AsString;

        if (FieldByName('StateFlg').AsString = '삭제') then
          StateFlg[nTot] := 'D'
        else if (FieldByName('StateFlg').AsString = '추가') then begin
          StateFlg[nTot] := 'I';
          edYear.Text    := FormatDateTime('YYYY', dtpDate.Date);
        end
        else StateFlg[nTot] := 'E';
        //------------------------------------------------------------------
        CDS_Won.Close;
        with CDS_Won do
        begin
           //ge2_d_03.sql gep_sel_GEPDTBST_04:
           SQL.Clear;
           SQL.Text := ' select  A.RAW_ASSET_CLS,                                       '
                     + '         A.RAW_MTR_CD,                                          '
                     + '         A.RAW_MTR_SUBCD,                                       '
                     + '         A.BASIC_USE,                                           '
                     + '         B.MGT_DEPT,                                            '
                     + '         B.MTR_NM_KOR,                                          '
                     + '         B.SZ,                                                  '
                     + '         C.B_M_STCK_QTY,                                        '
                     + '         (A.BASIC_USE * :UseQty )        REAL_QTY               '
                     + '   from  GEPDTBST A, GEMTCDIT B, GEUSDLDT C                     '
                     + '   where A.PROD_ASSET_CLS = :ASSET_CLS                          '
                     + '   and   A.PROD_CD        = :MTR_CD                             '
                     + '   and   A.PROD_MTR_SUBCD = :MTR_SUBCD                          '
                     + '   and   B.ASSET_CLS      = A.RAW_ASSET_CLS                     '
                     + '   and   B.MTR_CD         = A.RAW_MTR_CD                        '
                     + '   and   B.MTR_SUBCD      = A.RAW_MTR_SUBCD                     '
                     + '   and   C.USE_DEPT_CD    = :USE_DEPT_CD                        '
//2005-01-15                     + '   and   C.MANA_DEPT_CD   = B.MGT_DEPT                          '
                     + '   and   C.ASSET_CLS      = A.RAW_ASSET_CLS                     '
                     + '   and   C.MTR_CD         = A.RAW_MTR_CD                        '
                     + '   and   C.MTR_SUBCD      = A.RAW_MTR_SUBCD                     '
                     + '   and   C.DTE            =                                     '
                     + '                   (select max(EE.DTE)                          '
                     + '                     from   GEUSDLDT EE                         '
                     + '                     where  EE.USE_DEPT_CD    = C.USE_DEPT_CD   '
//2005-01-15                     + '                     and    EE.MANA_DEPT_CD   = B.MGT_DEPT      '
                     + '                     and    EE.ASSET_CLS      = A.RAW_ASSET_CLS '
                     + '                     and    EE.MTR_CD         = A.RAW_MTR_CD    '
                     + '                     and    EE.MTR_SUBCD      = A.RAW_MTR_SUBCD '
                     + '                     and    EE.DTE           <= :DTE  )         ';

          parameters.ParamByName('UseQty').Value    := CDSet1.FieldByName('A_PLAN_STCK').AsFloat;
          parameters.ParamByName('ASSET_CLS').Value := CDSet1.FieldByName('A_ASSET_CLS').AsString;
          parameters.ParamByName('MTR_CD').Value    := CDSet1.FieldByName('A_PROD_ODR_CD').AsString;
          parameters.ParamByName('MTR_SUBCD').Value
                                    := CDSet1.FieldByName('A_PROD_ODR_SUBCD').AsString;
          parameters.ParamByName('USE_DEPT_CD').Value := gsPHM;
          parameters.ParamByName('DTE').Value         := FormatDateTime('YYYY-MM-DD',dtpOrder.Date);
        end; { with EP_Won end }
        CDS_Won.Open;
        CDS_Won.First;
        while not CDS_Won.Eof do begin
          if CDS_Won.FieldByName('A_RAW_MTR_CD').AsString = 'WDST' then begin // 자료가 있는 경우
            WDST_QTY[nTot] := CDS_Won.FieldByName('REAL_QTY').AsString;
            WDST_Flg[nTot] := StateFlg[nTot];
            break;
          end
          else begin // 자료가 없는 경우
            WDST_QTY[nTot] := '0';
            WDST_Flg[nTot] := 'E';
          end;

          CDS_Won.Next;
        end;

        Inc(nTot);
      end;
      Next;
    end;
    EnableControls;
  end;

  if (nTot <= 0) then begin
    HideWait;
    MessageBox(Self.Handle, '변경사항이 없습니다.', pMsgTitle, MB_ICONINFORMATION);
    Exit;
  end;

  rv := ge2_t_13_002(stxType.Caption,
                     edtDept.Text,
                     edYear.Text,
                     SEQ,
                     MAK_DTE,
                     PROD_DTE,
                     ASSET_CLS,
                     MTR_CD,
                     MTR_SUBCD,
                     MGT_DEPT,
                     OUT_NO,
                     IN_NO,
                     MAKE_WAY,
                     AVAR,
                     PLAN,
                     REAL,
                     LOSS_STCK,
                     oldPLAN,
                     oldREAL,
                     old_LOSS,
                     StateFlg,
                     nTot,
                     s_UserId,
                     FormatDateTime('YYYY-MM-DD', Date),
                     WDST_SEQ,
                     WDST_QTY,
                     WDST_Flg);
  HideWait;
  if (rv <= 0) then
  begin
    Exit;
  end;

  MessageBox(Self.Handle, '변경사항을 저장 완료했습니다.', pMsgTitle, MB_ICONINFORMATION);
  bbtSearchClick(bbtSearch);
end;

procedure TGE6101S1.btn8204Click(Sender: TObject);
begin
   GE8204S0 := ShowClientWindow(TGE8204S0, GE8204S0);
   GE8204S0.hCallForm := Self.Handle;
end;

procedure TGE6101S1.edtSeqChange(Sender: TObject);
begin
   if (TEdit(Sender).Name = 'edtSeq') then edtTo.Text := edtSeq.Text;
   if IsDigit(edtSeq.Text) then Exit;
   edtSeq.Text := '0';
   btn8204.Enabled := (edtSeq.Text = '0');
end;

procedure TGE6101S1.dtpDateChange(Sender: TObject);
begin
   if (TDateTimePicker(Sender).Name = 'dtpOrder') then dtpOrder_T.Date := dtpDate.Date;

   // 생산지시일 변경 시 생산일 변경 되게
   dtpDate.Date    := dtpOrder.Date;
   dtpOrder_T.Date := dtpOrder.Date;

   edYear.Text := FormatDateTime('YYYY', dtpDate.Date);   
end;

procedure TGE6101S1.edtDeptExit(Sender: TObject);
begin
   if (edtDept.Modified) then
      stxName.Caption := GetDeptNm(edtDept.Text);
end;

procedure TGE6101S1.edtSeqExit(Sender: TObject);
begin
   if IsDigit(edtSeq.Text) then Exit;
   edtSeq.Text := '0';
end;


procedure TGE6101S1.dbgrdDataKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   case Key of
      vk_Return : begin
         PostMessage(dbgrdData.Handle, wm_KeyDown, vk_Tab, 0);
         Key := 0;
      end;
      vk_Down :
         if (CDSet1.State = dsInsert) then Key := 0;
   end;
end;

procedure TGE6101S1.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (ActiveControl is TDBGrid) then Exit;
   if (Key = vk_Return) then SelectNext(ActiveControl, True, True);
end;

procedure TGE6101S1.dbgrdDataEnter(Sender: TObject);
begin
   if CDSet1.Active then Exit;
   bbtSearchClick(bbtSearch);
end;

procedure TGE6101S1.btnInsertClick(Sender: TObject);
begin
   edtSeq.Text     := '0';
   dtpOrder.Date   := Date;
   dtpOrder_T.Date := Date;
   dtpDate.Date    := Date;
   edtSeq.SetFocus;
   CDSet1.Close;
end;

procedure TGE6101S1.spb1Click(Sender: TObject);
begin // 생산지시일과 생산일 수정하는 box의 토글
   if gbx1.visible = True then gbx1.Visible := False
                          else gbx1.Visible := True;
end;

procedure TGE6101S1.N1Click(Sender: TObject);
begin // 생산지시 관리
   if GE6101S0 = nil then
      begin
         GE6101S0 := ShowClientWindow(TGE6101S0, GE6101S0);

      end
   else  BringWindowToTop(GE6101S0.Handle);
end;

procedure TGE6101S1.spb2Click(Sender: TObject);
begin // 제제에 대한 원료 코드list 판넬을 조정한다.
   if Panel_Won.Height = 1 then Panel_Won.Height := 80
                           else Panel_Won.Height := 1;
end;

procedure TGE6101S1.bbtProdClick(Sender: TObject);
begin // 생산지시서 관리

   GE6101S0 := ShowClientWindow(TGE6101S0, GE6101S0);

   if CDSet1.Active = True then
      begin
         GE6101S0.edtFrom.Text := CDSet1.FieldByName('A_SEQ').AsString;
         GE6101S0.edtTo.Text   := CDSet1.FieldByName('A_SEQ').AsString;

         GE6101S0.bbtProdClick(Sender);
      end;
// GE6101S0.hCallForm := Self.Handle;
end;

procedure TGE6101S1.spbNumClick(Sender: TObject);
begin
   if spbNum.Caption = '생산지시번호' then
      begin
         spbNum.Caption  := '생산지시기간';
         pnProd.Visible  := False;
         pnFr_To.Visible := True;
      end
   else
      begin
         spbNum.Caption  := '생산지시번호';
         pnFr_To.Visible := False;
         pnProd.Visible  := True;
      end;
end;

procedure TGE6101S1.CDSet1AfterOpen(DataSet: TDataSet);
begin
   if DataSet = CDS_Won then Exit;
   
   with DataSet do begin
      while not(EOF) do begin
         lstQty.Items.Add(FieldByName('A_SEQ').AsString +
                          FieldByName('A_PROD_ODR_CD').AsString +
                          FieldByName('A_PROD_ODR_SUBCD').AsString + '=' +
                          FieldByName('A_REAL_PROD').AsString);
         lstProd.Items.Add(FieldByName('A_SEQ').AsString +
                           FieldByName('A_PROD_ODR_CD').AsString +
                           FieldByName('A_PROD_ODR_SUBCD').AsString + '=' +
                           FieldByName('A_PLAN_STCK').AsString);
         Next;
      end;

      First;
   end;

   btn8204.Enabled := True;
end;

procedure TGE6101S1.CDSet1BeforeClose(DataSet: TDataSet);
begin
   btnSave.Enabled   := False;
// btnDelete.Enabled := False;
   btn8204.Enabled   := False;
   dtpDate.Enabled   := True;
   lstQty.Clear;
   lstProd.Clear;
end;

procedure TGE6101S1.CDSet1BeforeInsert(DataSet: TDataSet);
begin
   dbgrdData.SelectedIndex := 0;
end;

procedure TGE6101S1.CDSet1BeforePost(DataSet: TDataSet);
begin
   with CDSet1 do begin
      if (FieldByName('A_REAL_PROD').AsFloat > 9999999) or
            (FieldByName('A_PLAN_STCK').AsFloat > 9999999) then begin
         MessageBox(Self.Handle, '입고수량이 너무 큽니다.', pMsgTitle, mb_IconInformation);
         Abort;
         Exit;
      end;
      if (FieldByName('B_MTR_NM_KOR').AsString = '') then begin
         MessageBox(Self.Handle, '해당 물품정보가 없습니다.', pMsgTitle, MB_ICONINFORMATION);
         Abort;
         Exit;
      end;
      if (FieldByName('StateFlg').AsString = '수정') then
         FieldByName('A_LOSS_STCK').AsFloat := FieldByName('A_PLAN_STCK').AsFloat -
                                               FieldByName('A_REAL_PROD').AsFloat;

      if (FieldByName('A_LOSS_STCK').AsFloat < 0) then begin
         MessageBox(Self.Handle, '실생산량이 지시량을 초과합니다.', pMsgTitle, MB_ICONINFORMATION);
         Abort;
      end;
   end;
end;

procedure TGE6101S1.CDSet1AfterEdit(DataSet: TDataSet);
begin
   if (DataSet.FieldByName('StateFlg').AsString = '') then
      DataSet.FieldByName('StateFlg').AsString := '수정';
end;

procedure TGE6101S1.CDSet1NewRecord(DataSet: TDataSet);
begin
   DataSet.FieldByName('A_ASSET_CLS').AsString := '1';
   DataSet.FieldByName('StateFlg').AsString    := '추가';
end;

end.
