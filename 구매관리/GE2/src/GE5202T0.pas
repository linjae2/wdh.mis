{==============================================================================
   화일이름 : GE5202T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 사용부서 약제부 사용부서 통계약품 실재고 관리
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 : 통계약품 : 물품코드정보의 약품관리구분(DRUG_MGT_CLS)이 1, 3, 6 인 것 포함
                                     공통코드정보테이블 := CODEGUBN = 166
 ==============================================================================}
unit GE5202T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Grids, DBGrids, DBCtrls, Db,
      QRCTRLS, variants,    
  ADODB, Dialogs;

type
  TGE5202S0 = class(TForm)
    Panel7: TPanel;
    Label1: TLabel;
    Panel1: TPanel;
    Label8: TLabel;
    stxType: TStaticText;
    dtpDate: TDateTimePicker;
    stxCnt: TStaticText;
    Label5: TLabel;
    btnClose: TBitBtn;
    btnSave: TBitBtn;
    btnDelete: TBitBtn;
    btn8204: TBitBtn;
    edtSeq: TEdit;
    dblupItem: TDBLookupComboBox;
    Label2: TLabel;
    bbtSearch: TBitBtn;
    DBNavigator1: TDBNavigator;
    dsr1: TDataSource;
    spdEdit: TSpeedButton;
    spdInsert: TSpeedButton;
    lstQty: TListBox;
    edtDept: TEdit;
    stxOut: TStaticText;
    stxYear: TStaticText;
    btnPrint: TBitBtn;
    btnPreview: TBitBtn;
    Panel3: TPanel;
    dbgrdData: TDBGrid;
    CDSet1: TADOQuery;
    CDSet2: TADOQuery;
    CDSet3: TADOQuery;
    CDTmp: TADOQuery;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure spdEditClick(Sender: TObject);
    procedure spdInsertClick(Sender: TObject);
    procedure bbtSearchClick(Sender: TObject);
    procedure btn8204Click(Sender: TObject);
    procedure dbgrdDataColExit(Sender: TObject);
    procedure CDSet11AfterOpen(DataSet: TDataSet);
    procedure CDSet11AfterPost(DataSet: TDataSet);
    procedure CDSet11BeforeClose(DataSet: TDataSet);
    procedure btnSaveClick(Sender: TObject);
    procedure CDSet11BeforePost(DataSet: TDataSet);
    procedure dtpDateChange(Sender: TObject);
    procedure edtDeptExit(Sender: TObject);
    procedure dsr1DataChange(Sender: TObject; Field: TField);
    procedure DBNavigator1BeforeAction(Sender: TObject;
      Button: TNavigateBtn);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbgrdDataKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbgrdDataEnter(Sender: TObject);
    procedure CDSet11BeforeCancel(DataSet: TDataSet);
    procedure CDSet11AfterDelete(DataSet: TDataSet);
    procedure btnPreviewClick(Sender: TObject);
    procedure edtSeqKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure CDSet1AfterEdit(DataSet: TDataSet);
    procedure dblupItemClick(Sender: TObject);
    procedure dblupItemKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    nLineNo : Integer;
    pMsgTitle : PChar;
    nQtyCheck: Integer;
    function ItemDupCheck(DataSet : TADOQuery) : Boolean;
  public
    { Public declarations }
  end;

var
  GE5202S0: TGE5202S0;

implementation

uses
   DBT3, GE8204T0, ge2_t_03_c, GEWait, GEFunc, DBT0, GE5202B0, GE5202B1, DBT1;

{$R *.DFM}

procedure TGE5202S0.FormCreate(Sender: TObject);
begin
   nQtyCheck := 0;
   edtDept.Text    := s_DeptCd;
   stxOut.Caption  := s_DeptNm;
   if FormatDateTime('YYYY-MM-DD', Date) > '2004-06-10' then
	   dtpDate.MinDate := EndDay(edtDept.Text, FormatDateTime('YYYY-MM-DD', Date));
   dtpDate.Date    := Date;
   stxYear.Caption := FormatDateTime('YYYY', Date);

   pMsgTitle := StrAlloc(256);
   StrPCopy(pMsgTitle, '통계약품 실재고 관리');
end;

procedure TGE5202S0.FormActivate(Sender: TObject);
var
   i, nPos : Integer;
   sSubCD, sAsset, sCD : String;
begin
   if not(DM3.CDCCDept.Active) then DM3.CDCCDept.Open;
   with DM0 do begin
      if not(CDS165.Active) then begin
         CDS165.Parameters.ParamByName('I_CODEGUBN').Value := '165';
         CDS165.Open;
         CDS165.InsertRecord(['', '전체']);
      end;
   end;

   if (GE8204S0 = nil) or (Self.Handle <> GE8204S0.hCallForm) then Exit;

   GE8204S0.hCallForm := 0;
   ShowWait(8, Self);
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

   HideWait(Self);
end;

procedure TGE5202S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM3.CDCCDept.Close;
   DM0.CDS165.Close;

   StrDispose(pMsgTitle);
   Action := caFree;
   GE5202S0 := nil;
end;

procedure TGE5202S0.btnCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE5202S0.spdEditClick(Sender: TObject);
var
   bEnabled : Boolean;
begin
   if spdEdit.Down then begin
      bEnabled := False;
      if (dblupItem.Hint <> '') then
         CDSet1.Filter := 'B_DRUG_CLS = ''' + dblupItem.Hint + ''''
      else
         CDSet1.Filter := '';
   end else begin
      CDSet1.Filter := '';
      bEnabled := True;
   end;

   dblupItem.Enabled := bEnabled;
//   spdInsert.Enabled := bEnabled;
end;

function TGE5202S0.ItemDupCheck(DataSet : TADOQuery) : Boolean;
begin
   CDTmp.Clone(CDSet1);

   with DataSet do begin
      Result := CDTmp.Locate('A_ASSET_CLS;A_MTR_CD;A_MTR_SUBCD',
                        VarArrayOf([FieldByName('A_ASSET_CLS').AsString,
                                    FieldByName('A_MTR_CD').AsString,
                                    FieldByName('A_MTR_SUBCD').AsString]),
                        []);

      if not(Result) and (TADOQuery(DataSet).Name = 'CDSet3') then
         Result := not(FieldByName('A_DRUG_MGT_CLS').AsInteger in [1, 2, 3]); // 통계약품
   end;
end;

procedure TGE5202S0.spdInsertClick(Sender: TObject);
begin
   nQtyCheck := 1;
   if (CDSet1.Active) then
      if (CDSet1.State in [dsEdit, dsInsert]) then CDSet1.Cancel;
   try

      if (CDSet1.Active) then
      begin
         if (CDSet1.State in [dsEdit, dsInsert]) then CDSet1.Cancel;
         if (StrToIntDef(edtSeq.Text,0) > 0 ) and
            (CDSet1.RecordCount > 0 ) then
         begin
            (*2001-01-04무조건 새번호로 생성되던거를 현재번호에 추가되도록 수정 *)
            if MessageDlg(' 조회한 물품에 대해 새로운 등록번호를 생성하시겠습니까?' + chr(13) + chr(13) +
                         ' [YES-신규등록번호]   [NO-현재번호] ' , mtConfirmation , [mbYes]+[mbNo], 0) = mrYes then
            begin
              nLineNo   := 0;
              edtSeq.Text := '0';
              bbtSearchClick(Sender);
            end;
         end

      end
      else
      begin
           nLineNo   := 0;
           edtSeq.Text := '0';
           bbtSearchClick(Sender);
      end;



      ShowWait(10, Self);
      Application.ProcessMessages;



      with CDSet3 do
      begin
         CLose;
         SQL.Clear;
         SQL.Text := ' select  A.ASSET_CLS           A_ASSET_CLS                                                             '
                   + '       , A.MTR_CD              A_MTR_CD                                                                '
                   + '       , A.MTR_SUBCD           A_MTR_SUBCD                                                             '
                   + '       , C.B_M_STCK_QTY        C_B_M_STCK_QTY                                                          '
                   + '       , D.B_M_STCK_QTY        D_B_M_STCK_QTY                                                          '
                   + '       , A.MTR_NM_KOR          A_MTR_NM_KOR                                                            '
                   + '       , A.SZ                  A_SZ                                                                    '
                   + '       , A.UNT                 A_UNT                                                                   '
                   + '       , A.DRUG_CLS            A_DRUG_CLS                                                              '
                   + '       , A.MGT_DEPT            A_MGT_DEPT                                                              '
                   + '       , A.DRUG_MGT_CLS        A_DRUG_MGT_CLS                                                          '
                   + '   from  GEMTCDIT A, GEUSDLDT C, GEUSDLDT D                                                            '
                   + '  where  C.ASSET_CLS    = A.ASSET_CLS                                                                  '
                   + '     and C.MTR_CD       = A.MTR_CD                                                                     '
                   + '     and C.MTR_SUBCD    = A.MTR_SUBCD                                                                  '
//2005-01-15                   + '     and C.MANA_DEPT_CD = A.MGT_DEPT                                                                   '
                   + '     and C.USE_DEPT_CD  = '''+edtDept.Text+'''                                                         '
                   + '     and C.DTE          =  ( select max(E.DTE)                                                         '
                   + '                               from GEUSDLDT E                                                         '
                   + '                              where E.USE_DEPT_CD  = C.USE_DEPT_CD                                     '
//2005-01-15                   + '                                and E.MANA_DEPT_CD = A.MGT_DEPT                                        '
                   + '                                and E.ASSET_CLS    = A.ASSET_CLS                                       '
                   + '                                and E.MTR_CD       = A.MTR_CD                                          '
                   + '                                and E.MTR_SUBCD    = A.MTR_SUBCD                                       '
                   + '                                and E.DTE         <= '''+FormatDateTime('YYYY-MM-DD', dtpDate.Date)+''''
                   + '                            )                                                                          '
                   + '     and D.ASSET_CLS    = A.ASSET_CLS                                                                  '
                   + '     and D.MTR_CD       = A.MTR_CD                                                                     '
                   + '     and D.MTR_SUBCD    = A.MTR_SUBCD                                                                  '
//2005-01-15                   + '     and D.MANA_DEPT_CD = A.MGT_DEPT                                                                   '
                   + '     and D.USE_DEPT_CD  = '''+edtDept.Text+'''                                                         '
                   + '     and D.DTE          = (select max(EE.DTE)                                                          '
                   + '                             from GEUSDLDT EE                                                          '
                   + '                            where EE.USE_DEPT_CD  = C.USE_DEPT_CD                                      '
//2005-01-15                   + '                              and EE.MANA_DEPT_CD = A.MGT_DEPT                                         '
                   + '                              and EE.ASSET_CLS     = A.ASSET_CLS                                       '
                   + '                              and EE.MTR_CD       = A.MTR_CD                                           '
                   + '                              and EE.MTR_SUBCD    = A.MTR_SUBCD                                        '
                   + '                              and EE.DTE          < '''+FormatDateTime('YYYY-MM-DD', dtpDate.Date)+''' '
                   + '                           )                                                                           '
                   + '     and A.DRUG_CLS     = isnull(rtrim( '''+dblupItem.Hint+''' ), A.DRUG_CLS)                          '
                   + '     and A.BUY_REQ_YN   = ''Y''                                                                        '
                   (* 약품구분이 CCCODEST=166 참조 마약성 인것들만 조회  *)
                   + '     and A.DRUG_MGT_CLS IN (''1'',''2'',''3'')                                                         '
                   (* 소급하여 월말재고수정불가능하도록 현재일이후 실재고등록으로 인한 불출거래가 있을경우 조회에서 제외 *)
                   + '     and not exists (select ''Y''                                                                      '
                   + '                       from GEUSDODT  KK , GEUSDOCT JJ                                                 '
                   + '                      where JJ.TOUT_CLS  IN (''T'',''D'')                                              '
                   + '                        and JJ.TOUT_DTE  >= '''+FormatDateTime('YYYY-MM-DD', dtpDate.Date)+'''         '
                   + '                        and KK.TOUT_CLS  = JJ.TOUT_CLS                                                 '
                   + '                        and KK.DEPT_CD   = JJ.DEPT_CD                                                  '
                   + '                        and KK.YR        = JJ.YR                                                       '
                   + '                        and KK.SEQ       = JJ.SEQ                                                      '
                   + '                        and KK.ASSET_CLS = A.ASSET_CLS                                                 '
                   + '                        and KK.MTR_CD    = A.MTR_CD                                                    '
                   + '                        and KK.MTR_SUBCD = A.MTR_SUBCD                                                 '
                   + '                        and KK.DEPT_CD   = C.USE_DEPT_CD )                                             '
                   + '   order by A.MTR_CD                                                                                   ';
         Memo1.Lines.Text := SQL.Text;

         Open;

         CDSet1.DisableControls ;
         CDSet1.BeforePost := nil; //2004-08-19 CDSet11BeforePost

         while not(EOF) do begin
            CDSet1.Append;//Edit;
            CDSet1.FieldByName('A_ASSET_CLS').AsString    := FieldByName('A_ASSET_CLS').AsString;
            CDSet1.FieldByName('A_MTR_CD').AsString       := FieldByName('A_MTR_CD').AsString;
            CDSet1.FieldByName('A_MTR_SUBCD').AsString    := FieldByName('A_MTR_SUBCD').AsString;
            CDSet1.FieldByName('A_QTY').AsFloat           := 0;
            CDSet1.FieldByName('B_MTR_NM_KOR').AsString   := FieldByName('A_MTR_NM_KOR').AsString;
            CDSet1.FieldByName('B_SZ').AsString           := FieldByName('A_SZ').AsString;
            CDSet1.FieldByName('B_UNT').AsString          := FieldByName('A_UNT').AsString;
            CDSet1.FieldByName('B_MGT_DEPT').AsString     := FieldByName('A_MGT_DEPT').AsString;
            CDSet1.FieldByName('C_B_M_STCK_QTY').AsFloat  := FieldByName('C_B_M_STCK_QTY').AsFloat;
            CDSet1.FieldByName('F_B_M_STCK_QTY').AsFloat  := FieldByName('D_B_M_STCK_QTY').AsFloat;
            CDSet1.FieldByName('RealQty').AsFloat         := FieldByName('C_B_M_STCK_QTY').AsFloat;
            CDSet1.FieldByName('StateFlg').Value          := '추가';
            CDSet1.Post;
            if (CDSet1.State = dsInsert) then Break;
            Next;
         end;
         CDSet1.First;
         dbgrdData.SelectedIndex := 8; // 실재고량
         CDSet1.BeforePost := CDSet11BeforePost; //2004-08-19
         CDSet1.EnableControls ;


         Close;
      end;

   finally
      HideWait(Self);
   end;
end;

procedure TGE5202S0.bbtSearchClick(Sender: TObject);
begin
   if Sender = bbtSearch then
   begin
     ShowWait(1, Self);
     Application.ProcessMessages;
   end;

   if Trim(edtSeq.Text) = '' then edtSeq.Text := '0';

   CDSet1.Close;
   with CDSet1.SQL do
   begin
      	Clear;
       ADD(' select  D.SEQ                  D_SEQ,                                          ');
       ADD('         D.TOUT_DTE             D_TOUT_DTE,                                     ');
       ADD('         A.ASSET_CLS            A_ASSET_CLS,                                    ');
       ADD('         A.MTR_CD               A_MTR_CD,                                       ');
       ADD('         A.MTR_SUBCD            A_MTR_SUBCD,                                    ');
       ADD('         A.LINE_NO              A_LINE_NO,                                      ');
       ADD('         isnull(A.QTY,0)        A_QTY,                                          ');
       ADD('         isnull(A.REAL_STCK, 0) RealQty,                                        ');
       ADD('         B.MTR_NM_KOR           B_MTR_NM_KOR,                                   ');
       ADD('         B.SZ                   B_SZ,                                           ');
       ADD('         B.UNT                  B_UNT,                                          ');
       ADD('         B.MGT_DEPT             B_MGT_DEPT,                                     ');
       ADD('         B.DRUG_CLS             B_DRUG_CLS,                                     ');
       ADD('         F.B_M_STCK_QTY         F_B_M_STCK_QTY,                                 ');
       ADD('         isnull(A.QTY, 0) + isnull(A.REAL_STCK, 0)         C_B_M_STCK_QTY,      ');
       ADD('         isnull(A.QTY,0)        OLD_QTY,                                        ');                                
       ADD('         convert(varchar,'''')  StateFlg                                        ');            
       ADD('   from  GEUSDODT A, GEMTCDIT B, GEUSDLDT C, GEUSDOCT D, GEUSDLDT F             ');
       ADD('  where  B.ASSET_CLS    = A.ASSET_CLS                                           ');
       ADD('    and  B.MTR_CD       = A.MTR_CD                                              ');
       ADD('    and  B.MTR_SUBCD    = A.MTR_SUBCD                                           ');
       ADD('    and  B.BUY_REQ_YN     = ''Y''                                               ');
       ADD('    and  C.ASSET_CLS    = A.ASSET_CLS                                           ');
       ADD('    and  C.MTR_CD       = A.MTR_CD                                              ');
       ADD('    and  C.MTR_SUBCD    = A.MTR_SUBCD                                           ');
       ADD('    and  C.USE_DEPT_CD  = D.DEPT_CD                                             ');
//2005-01-15       ADD('    and  C.MANA_DEPT_CD = B.MGT_DEPT                                            ');
       ADD('    and  C.DTE          =  (select max(E.DTE)                                   '); 
       ADD('                              from GEUSDLDT E                                   ');           
       ADD('                             where E.USE_DEPT_CD  = D.DEPT_CD                   '); 
//2005-01-15       ADD('                               and E.MANA_DEPT_CD = B.MGT_DEPT                  ');
       ADD('                               and E.ASSET_CLS    = A.ASSET_CLS                 '); 
       ADD('                               and E.MTR_CD       = A.MTR_CD                    '); 
       ADD('                               and E.MTR_SUBCD    = A.MTR_SUBCD                 '); 
       ADD('                               and E.DTE          <= D.TOUT_DTE                 '); 
       ADD('                           )                                                    '); 
       ADD('    and F.ASSET_CLS    = A.ASSET_CLS                                            ');
       ADD('    and F.MTR_CD       = A.MTR_CD                                               ');
       ADD('    and F.MTR_SUBCD    = A.MTR_SUBCD                                            ');
       ADD('    and F.USE_DEPT_CD  = D.DEPT_CD                                              ');
//2005-01-15       ADD('    and F.MANA_DEPT_CD = B.MGT_DEPT                                             ');
       ADD('    and F.DTE          = (select max(EE.DTE)                                    ');
       ADD('                            from GEUSDLDT EE                                    '); 
       ADD('                           where EE.USE_DEPT_CD  = D.DEPT_CD                    ');
//2005-01-15       ADD('                             and EE.MANA_DEPT_CD = B.MGT_DEPT                   ');
       ADD('                             and EE.ASSET_CLS    = A.ASSET_CLS                  ');
       ADD('                             and EE.MTR_CD       = A.MTR_CD                     ');
       ADD('                             and EE.MTR_SUBCD    = A.MTR_SUBCD                  ');
       ADD('                             and EE.DTE          < D.TOUT_DTE                   ');
       ADD('                         )                                                      ');
       ADD('    and A.TOUT_CLS     = D.TOUT_CLS                                             ');
       ADD('    and A.DEPT_CD      = D.DEPT_CD                                              ');
       ADD('    and A.YR           = D.YR                                                   ');
       ADD('    and A.SEQ          = D.SEQ                                                  ');
       ADD('    and D.TOUT_CLS     = :TOUT_CLS                                              ');
       ADD('    and D.DEPT_CD      = :DEPT_CD                                               ');
       ADD('    and D.YR           = :YR                                                    ');
       ADD('    and D.SEQ          = :SEQ                                                   ');

      CDSet1.Parameters.ParamByName('TOUT_CLS').Value := stxType.Caption;
      CDSet1.Parameters.ParamByName('DEPT_CD').Value  := edtDept.Text;
      CDSet1.Parameters.ParamByName('YR').Value  			:= stxYear.Caption;
      CDSet1.Parameters.ParamByName('SEQ').Value  		:= StrToInt(edtSeq.Text);

   end;
   CDSet1.Open;
   if Sender = bbtSearch then
      HideWait(Self);
   if (CDSet1.RecordCount = 0 ) then
   begin
      if Sender = bbtSearch then
         MessageBox(Self.Handle, '해당 자료가 없습니다.', pMsgTitle, mb_IconInformation);
      edtSeq.Text := '0';
   end;

   dbgrdData.SetFocus;

end;

procedure TGE5202S0.btn8204Click(Sender: TObject);
begin
   GE8204S0 := ShowClientWindow(TGE8204S0, GE8204S0);
   GE8204S0.hCallForm := Self.Handle;
end;

procedure TGE5202S0.dbgrdDataColExit(Sender: TObject);

   function GetItemData : Boolean;
   begin
      Result := True;
      with CDSet2.SQL do begin
      	Clear;
        ADD(' select                                                                                               '); 
        ADD('       isnull(A.MTR_NM_KOR,A.MTR_NM_ENG2)         A_MTR_NM_KOR,                                       ');
        ADD('       A.SZ                 A_SZ,                                                                     ');
        ADD('       A.UNT                A_UNT,                                                                    ');
        ADD('       A.MGT_DEPT           A_MGT_DEPT,                                                               ');
        ADD('       A.DRUG_CLS           A_DRUG_CLS,                                                               ');
        ADD('       C.B_M_STCK_QTY       C_B_M_STCK_QTY,                                                           ');
        ADD('       B.B_M_STCK_QTY       B_B_M_STCK_QTY                                                            ');
        ADD('   from                                                                                               ');
        ADD('        GEMTCDIT A, GEUSDLDT B, GEUSDLDT C                                                            ');
        ADD('  where                                                                                               ');
        ADD('   B.ASSET_CLS    = A.ASSET_CLS                                                                       ');
        ADD('    and B.MTR_CD       = A.MTR_CD                                                                     ');
        ADD('    and B.MTR_SUBCD    = A.MTR_SUBCD                                                                  ');
//2005-01-15        ADD('    and B.MANA_DEPT_CD = A.MGT_DEPT                                                                   ');
        ADD('    and B.USE_DEPT_CD  = '''+edtDept.Text+'''                                                         ');
        ADD('    and B.DTE          = (select max(E.DTE)                                                           ');
        ADD('                          from   GEUSDLDT E                                                           ');
        ADD('                          where                                                                       ');
        ADD('                                 E.USE_DEPT_CD  = '''+edtDept.Text+'''                                ');
//2005-01-15        ADD('                             and E.MANA_DEPT_CD = A.MGT_DEPT                                          ');
        ADD('                             and E.ASSET_CLS    = A.ASSET_CLS                                         ');
        ADD('                             and E.MTR_CD       = A.MTR_CD                                            ');
        ADD('                             and E.MTR_SUBCD    = A.MTR_SUBCD                                         ');
        ADD('                             and E.DTE          <= '''+FormatDateTime('YYYY-MM-DD', dtpDate.Date)+''' '); 
        ADD('                         )                                                                            ');
        ADD('    and C.ASSET_CLS    = A.ASSET_CLS                                                                  ');
        ADD('    and C.MTR_CD       = A.MTR_CD                                                                     ');
        ADD('    and C.MTR_SUBCD    = A.MTR_SUBCD                                                                  ');
//2005-01-15        ADD('    and C.MANA_DEPT_CD = A.MGT_DEPT                                                                   ');
        ADD('    and C.USE_DEPT_CD  = B.USE_DEPT_CD                                                                ');
        ADD('    and C.DTE          = (select max(EE.DTE)                                                          ');
        ADD('                          from   GEUSDLDT EE                                                          ');
        ADD('                          where                                                                       ');
        ADD('                                 EE.USE_DEPT_CD  = '''+edtDept.Text+'''                               ');
//2005-01-15        ADD('                             and EE.MANA_DEPT_CD = A.MGT_DEPT                                         ');
        ADD('                             and EE.ASSET_CLS    = A.ASSET_CLS                                        ');
        ADD('                             and EE.MTR_CD       = A.MTR_CD                                           ');
        ADD('                             and EE.MTR_SUBCD    = A.MTR_SUBCD                                        ');
        ADD('                             and EE.DTE          < '''+FormatDateTime('YYYY-MM-DD', dtpDate.Date)+''' '); 
        ADD('                         )                                                                            ');
        ADD('    and A.BUY_REQ_YN = ''Y''                                                                          ');
        ADD('    and A.ASSET_CLS    = '''+CDSet1.FieldByName('A_ASSET_CLS').AsString  +'''                         ');
        ADD('    and A.MTR_CD       = '''+CDSet1.FieldByName('A_MTR_CD').AsString     +'''                         '); 
        ADD('    and A.MTR_SUBCD    = '''+CDSet1.FieldByName('A_MTR_SUBCD').AsString  +'''                         ');

      end;

      with CDSet2 do begin
         Open;
         if ((dblupItem.Text = '')
               or (dblupItem.Hint = FieldByName('A_DRUG_CLS').AsString))
               and (RecordCount > 0) then begin
            Result := False;
            CDSet1.FieldByName('B_MTR_NM_KOR').AsString   := FieldByName('A_MTR_NM_KOR').AsString;
            CDSet1.FieldByName('B_SZ').AsString           := FieldByName('A_SZ').AsString;
            CDSet1.FieldByName('B_UNT').AsString          := FieldByName('A_UNT').AsString;
            CDSet1.FieldByName('B_MGT_DEPT').AsString     := FieldByName('A_MGT_DEPT').AsString;
            CDSet1.FieldByName('B_DRUG_CLS').AsString     := FieldByName('A_DRUG_CLS').AsString;
            CDSet1.FieldByName('C_B_M_STCK_QTY').AsFloat  := FieldByName('B_B_M_STCK_QTY').AsFloat;
            CDSet1.FieldByName('F_B_M_STCK_QTY').AsFloat  := FieldByName('C_B_M_STCK_QTY').AsFloat;
            CDSet1.FieldByName('RealQty').AsFloat         := FieldByName('B_B_M_STCK_QTY').AsFloat;
         end;
         Close;
      end;
   end;

begin
   if (CDSet1.State = dsBrowse) then Exit;

   case dbgrdData.SelectedIndex of
      0..1 : begin
         if CDSet1.FieldByName('A_MTR_SUBCD').IsNull then
            CDSet1.FieldByName('A_MTR_SUBCD').AsString := '01';

{         if ItemDupCheck(CDSet1) then begin
            HideWait(Self);
            MessageBox(Self.Handle, '중복된 자료입니다.', pMsgTitle, MB_ICONWARNING);
            Abort;
            Exit;
         end;
}
         if GetItemData then begin
            HideWait(Self);
            MessageBox(Self.Handle, '약품에 해당하는 물품정보가 없습니다.', pMsgTitle,
                       MB_ICONWARNING);
            Abort;
         end;
      end; { 0..1 end }
   end; { case end }
end;

procedure TGE5202S0.CDSet11AfterOpen(DataSet: TDataSet);
begin
   with DataSet do begin
      if RecordCount = 0 then Exit;
      DisableControls;
      while not(EOF) do begin
         lstQty.Items.Add(FieldByName('A_MTR_CD').AsString +
                          FieldByName('A_MTR_SUBCD').AsString + '=' +
                          FieldByName('A_QTY').AsString);
         Next;
      end;

      try
         edtSeq.Text  := FieldByName('D_SEQ').AsString;
         nLineNo      := FieldByName('A_LINE_NO').AsInteger;
         if Trim(FieldByName('D_TOUT_DTE').AsString) <> '' then
	         dtpDate.Date := StrToDate(FieldByName('D_TOUT_DTE').AsString);
         btnDelete.Enabled := True;
      except
         nLineNo      := 0;
//         dtpDate.Date := Date;
         btnDelete.Enabled := False;
      end;
      First;
      EnableControls;
   end;
   if edtSeq.Text = '' then edtSeq.Text := '0';
   spdInsert.Enabled := True;
   spdEdit.Enabled   := True;
   stxCnt.Caption    := IntToStr(DataSet.RecordCount);
end;

procedure TGE5202S0.CDSet11AfterPost(DataSet: TDataSet);
begin
   stxCnt.Caption := IntToStr(DataSet.RecordCount);
   btnSave.Enabled := True;
end;

procedure TGE5202S0.CDSet11BeforeClose(DataSet: TDataSet);
begin
   btnDelete.Enabled := False;
   btnSave.Enabled   := False;
   lstQty.Clear;
end;

procedure TGE5202S0.btnSaveClick(Sender: TObject);
var
   nTot, i : LongInt;
   sMstSave, sSeq : String;
   ASSET_CLS, MTR_CD, MTR_SUBCD, LINE_NO, MGT_DEPT, QTY, oldQTY,
   REAL_QTY, STATE_FLG, DMD_QTY : Variant;
   rv :String;
   liMtr_cnt : Integer;
   procedure CreateVariant;
   begin
      nTot := (CDSet1.RecordCount - 1);

      ASSET_CLS := VarArrayCreate([0, nTot], varOleStr);
      MTR_CD    := VarArrayCreate([0, nTot], varOleStr);
      MTR_SUBCD := VarArrayCreate([0, nTot], varOleStr);
      LINE_NO   := VarArrayCreate([0, nTot], varOleStr);
      MGT_DEPT  := VarArrayCreate([0, nTot], varOleStr);
      QTY       := VarArrayCreate([0, nTot], varOleStr);
      oldQTY    := VarArrayCreate([0, nTot], varOleStr);
      STATE_FLG := VarArrayCreate([0, nTot], varOleStr);
      DMD_QTY   := VarArrayCreate([0, nTot], varOleStr);
      REAL_QTY  := VarArrayCreate([0, nTot], varOleStr);
   end;

begin
   liMtr_cnt := 0;
   spdEdit.Down := False;
   if (CDSet1.State in [dsEdit, dsInsert]) then begin
      CDSet1.Post;
//      MessageBox(Self.Handle, '추가/수정을 완료하십시오.', pMsgTitle, mb_IconInformation);
//      dbgrdData.SetFocus;
//      Exit;
   end;
   
   if (StrToIntDef(edtSeq.Text,0) = 0) then sMstSave := 'I'
                                        else sMstSave := 'E';

   if (TBitBtn(Sender).Name = 'btnDelete') then begin

      if (MessageBox(Self.Handle, '조정번호에 해당하는 모든 자료를 삭제합니다.'#13 +
                  '삭제 작업을 계속할까요?', pMsgTitle,
                  MB_ICONQUESTION + MB_YESNO) = idNo) then Exit;
      sMstSave := 'D';
   end;

   ShowWait(2, Self);
   Application.ProcessMessages;

   spdEditClick(spdEdit);
   CreateVariant;
   i    := 0;
   nTot := 0;
   with CDSet1 do
   begin
      DisableControls;
      First;

      while not(EOF) do
      begin
         if (sMstSave = 'D') then break;
         if (Trim(FieldByName('StateFlg').AsString) <> '') then
         begin
            if  FieldByName('A_QTY').AsFloat = 0 then
            begin
               Next;
               Continue;
            end;

            ASSET_CLS[i] := FieldByName('A_ASSET_CLS').AsString;
            MTR_CD[i]    := FieldByName('A_MTR_CD').AsString;
            MTR_SUBCD[i] := FieldByName('A_MTR_SUBCD').AsString;
            LINE_NO[i]   := FieldByName('A_LINE_NO').AsString;
            MGT_DEPT[i]  := FieldByName('B_MGT_DEPT').AsString;
            QTY[i]       := FieldByName('A_QTY').AsString;
            DMD_QTY[i]   := '0';
            REAL_QTY[i]  := FieldByName('RealQty').AsString;
            oldQTY[i]    := FieldByName('OLD_QTY').AsString;

            if (sMstSave = 'D') or (FieldByName('StateFlg').AsString = '삭제') then
            begin
               STATE_FLG[i] := 'D';
               Inc(nTot);
               Dec(liMtr_cnt);
            end
            else if (FieldByName('StateFlg').AsString = '추가') then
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
   if (nTot > 0) and (CDSet1.RecordCount = 1) then sMstSave := 'D';

   if (i <= 0) and (sMstSave <> 'D') then
   begin
      HideWait(Self);
      MessageBox(Self.Handle,  '재고조정한  자료가 없습니다.', pMsgTitle, MB_ICONINFORMATION);
      Exit;
   end;

   if (Length(edtSeq.Text) <= 0) then sSeq := '0'
                                 else sSeq := edtSeq.Text;

   rv := ge2_t_03_019(stxType.Caption, edtDept.Text, stxYear.Caption, sSeq,
                      FormatDateTime('YYYY-MM-DD', dtpDate.Date),
                      'X',
                      'B',              // 통계
                      'Y',
                      liMtr_cnt,
                      i,
                      uInfo.s_UserId,          // 수정자
                      FormatDateTime('YYYY-MM-DD', Date),  // 수정일
                      sMstSave,
                      ASSET_CLS, MTR_CD, MTR_SUBCD, LINE_NO, MGT_DEPT, QTY,
                      oldQTY, REAL_QTY, DMD_QTY, STATE_FLG);

   HideWait(Self);
   if (StrToInt(rv) <= 0) then
   begin
      Exit;
   end;

   edtSeq.Text := rv;
   MessageBox(Self.Handle, '변경사항이 저장되었습니다.', pMsgTitle, MB_ICONINFORMATION);
   if (TBitBtn(Sender).Name = 'btnDelete') then
   begin
      edtSeq.Text := '';
   end;

   bbtSearchClick(bbtSearch);
end;

procedure TGE5202S0.CDSet11BeforePost(DataSet: TDataSet);
begin
   with DataSet do begin
      if (FieldByName('B_MTR_NM_KOR').AsString = '') then begin
         MessageBox(Self.Handle, '물품코드를 정확히 입력하세요.', pMsgTitle, mb_IconInformation);
         Abort;
         Exit;
      end;
      if (FieldByName('RealQty').AsFloat > 9999999999) then begin
         MessageBox(Self.Handle, '실재고량이 너무 큽니다.', pMsgTitle, mb_IconInformation);
         Abort;
         Exit;
      end;
{
      if nQtyCheck = 0 then begin // 처음 약품리스트를 조회할때에는    nQtyCheck := 1;
        if (FieldByName('RealQty').AsFloat > FieldByName('C_B_M_STCK_QTY').AsFloat) then begin

           MessageBox(Self.Handle, '실재고량이 현재고수량보다 큽니다.', pMsgTitle, mb_IconInformation);
           Abort;
           Exit;
        end;
      end;
}
      FieldByName('A_QTY').AsFloat := (FieldByName('C_B_M_STCK_QTY').AsFloat -
                                          FieldByName('RealQty').AsFloat);
   end;
end;

procedure TGE5202S0.dtpDateChange(Sender: TObject);
begin
   stxYear.Caption := FormatDateTime('YYYY', dtpDate.Date);
end;

procedure TGE5202S0.edtDeptExit(Sender: TObject);
begin
   stxOut.Caption := GetDeptNm(edtDept.Text);
   if (stxOut.Caption = '') then begin
      MessageBox(Self.Handle, '틀린 부서코드입니다.', pMsgTitle, mb_IconInformation);
      edtDept.Text;
   end;
end;

procedure TGE5202S0.dsr1DataChange(Sender: TObject; Field: TField);
var
   bTF : Boolean;
begin
   bTF := not((CDSet1.FieldByName('A_MTR_CD').AsString = '') or
              (CDSet1.FieldByName('StateFlg').AsString = '추가'));
   dbgrdData.Columns[0].ReadOnly := bTF;
   dbgrdData.Columns[1].ReadOnly := bTF;
   dbgrdData.Columns[8].ReadOnly := bTF;
end;

procedure TGE5202S0.DBNavigator1BeforeAction(Sender: TObject;
  Button: TNavigateBtn);
begin
   with CDSet1 do
      case Button of
         nbDelete :
            if (FieldByName('StateFlg').AsString <> '추가') then begin
               Edit;
               FieldByName('StateFlg').AsString := '삭제';
               Post;
               Abort;
            end;
         nbRefresh : begin
            if (FieldByName('StateFlg').AsString = '삭제') then begin
               Edit;
               FieldByName('StateFlg').AsString := '';
               Post;
            end;
            Abort;
         end;
      end;
end;

procedure TGE5202S0.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (ActiveControl is TDBGrid) then Exit;
   if (Key = vk_Return) then SelectNext(ActiveControl, True, True);
end;

procedure TGE5202S0.dbgrdDataKeyDown(Sender: TObject; var Key: Word;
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

procedure TGE5202S0.dbgrdDataEnter(Sender: TObject);
begin
   nQtyCheck := 0;

   if CDSet1.Active then Exit;
   bbtSearchClick(bbtSearch);
end;

procedure TGE5202S0.CDSet11BeforeCancel(DataSet: TDataSet);
begin
   if (DataSet.State = dsInsert) then Dec(nLineNo);
end;

procedure TGE5202S0.CDSet11AfterDelete(DataSet: TDataSet);
var
   nTot : Integer;
begin
   nTot := StrToInt(stxCnt.Caption);
   Dec(nTot);
   stxCnt.Caption := IntToStr(nTot);
end;

procedure TGE5202S0.btnPreviewClick(Sender: TObject);
var i : integer;
begin
{ 2004-08-19
   if dblupItem.Hint = '' then begin
     MessageBox(Self.Handle, '약품구분을 선택하십시요', '사용부서 통계약품 실재고 관리', mb_IconInformation);
     Exit;
   end;
 }
   ShowWait(1, Self);
   Application.ProcessMessages;

   GE5202R1 := TGE5202R1.Create(Application);

   with GE5202R1 do begin
     with CDSet3 do begin
       Close;
       with SQL do begin
       	Clear;
      ADD('select                                                    ');
      ADD('	A.ASSET_CLS          A_ASSET_CLS,                       ');
      ADD('	A.MTR_CD             A_MTR_CD,                          ');
      ADD('	A.MTR_SUBCD          A_MTR_SUBCD,                       ');
      ADD('	C.B_M_STCK_QTY       C_B_M_STCK_QTY,                   ');
      ADD('	D.B_M_STCK_QTY       D_B_M_STCK_QTY,                   ');
      ADD('	A.MTR_NM_KOR         A_MTR_NM_KOR,                      ');
      ADD('	A.SZ                 A_SZ,                              ');
      ADD('	A.UNT                A_UNT,                             ');
      ADD('	A.DRUG_CLS           A_DRUG_CLS,                        ');
      ADD('	A.MGT_DEPT           A_MGT_DEPT,                        ');
      ADD('	A.DRUG_MGT_CLS       A_DRUG_MGT_CLS                     ');
      ADD('from	                                                  ');
      ADD('	GEMTCDIT A, GEUSDLDT C, GEUSDLDT D                ');
      ADD('where                                                     ');
      ADD('	C.ASSET_CLS    = A.ASSET_CLS                      ');
      ADD('    and C.MTR_CD       = A.MTR_CD                         ');
      ADD('    and C.MTR_SUBCD    = A.MTR_SUBCD                      ');
//2005-01-15      ADD('    and C.MANA_DEPT_CD = A.MGT_DEPT                       ');
      ADD('    and	C.USE_DEPT_CD  = '''+GE5202S0.edtDept.Text+'''               ');
      ADD('    and C.DTE          =                                  ');
      ADD('		(select	max(E.DTE)                        ');
      ADD('		 from	GEUSDLDT E                        ');
      ADD('		 where                                    ');
      ADD('		 	E.USE_DEPT_CD  = C.USE_DEPT_CD    ');
//2005-01-15      ADD('		    and E.MANA_DEPT_CD = A.MGT_DEPT       ');
      ADD('		    and E.ASSET_CLS    = A.ASSET_CLS      ');
      ADD('		    and E.MTR_CD       = A.MTR_CD         ');
      ADD('		    and E.MTR_SUBCD    = A.MTR_SUBCD      ');
      ADD('		    and E.DTE         <= '''+FormatDateTime('YYYY-MM-DD', GE5202S0.dtpDate.Date)+'''       ');
      ADD('		)                                         ');
      ADD('    and D.ASSET_CLS    = A.ASSET_CLS                      ');
      ADD('    and D.MTR_CD       = A.MTR_CD                         ');
      ADD('    and D.MTR_SUBCD    = A.MTR_SUBCD                      ');
//2005-01-15      ADD('    and D.MANA_DEPT_CD = A.MGT_DEPT                       ');
      ADD('    and D.USE_DEPT_CD  = '''+GE5202S0.edtDept.Text+'''                      ');
      ADD('    and D.DTE          =                                  ');
      ADD('		(select	max(EE.DTE)                       ');
      ADD('		 from	GEUSDLDT EE                       ');
      ADD('		 where                                    ');	
      ADD('		 	EE.USE_DEPT_CD  = C.USE_DEPT_CD   ');
//2005-01-15      ADD('		    and EE.MANA_DEPT_CD = A.MGT_DEPT      ');
      ADD('		    and EE.ASSET_CLS     = A.ASSET_CLS    ');
      ADD('		    and EE.MTR_CD       = A.MTR_CD        ');
      ADD('		    and EE.MTR_SUBCD    = A.MTR_SUBCD     ');
      ADD('		    and EE.DTE          < '''+FormatDateTime('YYYY-MM-DD', GE5202S0.dtpDate.Date)+'''      ');
      ADD('		)                                         ');
      ADD('    and A.DRUG_CLS     = '''+GE5202S0.dblupItem.Hint+'''                  ');
      ADD('    and A.BUY_REQ_YN   = ''Y''                              ');
      ADD('    and A.DRUG_MGT_CLS IN (''1'',''2'',''3'')                   ');        
//          ParamByName('DRUG_CLS').Value    := GE5202S0.dblupItem.Hint;
//          ParamByName('USE_DEPT_CD').Value := GE5202S0.edtDept.Text;
//          ParamByName('DTE').Value         := FormatDateTime('YYYY-MM-DD', GE5202S0.dtpDate.Date);
       end;
       Open;
       HideWait(Self);
//       IndexFieldNames := 'A_MTR_CD';
       if (RecordCount > 0) then begin
          if (TBitBtn(Sender).Name = 'btnPreview') then QuickRep1.PreviewModal
                                                   else QuickRep1.Print;
       end else
          MessageBox(Self.Handle, '자료가 없습니다.', '사용부서 통계약품 실재고 관리', mb_IconInformation);
     end;
   end;
   GE5202R1.Close;


end;

procedure TGE5202S0.edtSeqKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then bbtSearchClick(bbtSearch);

end;

procedure TGE5202S0.CDSet1NewRecord(DataSet: TDataSet);
begin
   with CDSet1 do begin
      Inc(nLineNo);
      FieldByName('A_ASSET_CLS').AsString := '1';
      FieldByName('A_LINE_NO').AsInteger  := nLineNo;
      FieldByName('StateFlg').AsString    := '추가';
   end;
end;

procedure TGE5202S0.CDSet1AfterEdit(DataSet: TDataSet);
begin
   with DataSet do
   begin
      if (Trim(FieldByName('StateFlg').AsString) = '') then
              FieldByName('StateFlg').AsString := '수정';
   end;           
end;

procedure TGE5202S0.dblupItemClick(Sender: TObject);
begin
   with TDBLookupComboBox(Sender) do
      Hint := ListSource.DataSet.FieldByName(KeyField).AsString;
end;

procedure TGE5202S0.dblupItemKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (Key = VK_DELETE) or (Key = VK_BACK) then
   begin
      TDBLookupComboBox(Sender).KeyValue := '';
      TDBLookupComboBox(Sender).Hint     := '';
   end;
end;

end.
