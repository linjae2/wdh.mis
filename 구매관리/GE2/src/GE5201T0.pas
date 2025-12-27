{==============================================================================
   화일이름 : GE5201T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 사용부서 약제부 사용부서 통계약품 사용량 관리
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 : 통계약품 : 물품코드정보의 약품관리구분(DRUG_MGT_CLS)이 1, 3, 6 인 것 포함
                                     공통코드정보테이블 := CODEGUBN = 166
 ==============================================================================}
unit GE5201T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Grids, DBGrids, DBCtrls, Numedit,
  Db,     variants,     ADODB, Dialogs;

type
  TGE5201S0 = class(TForm)
    Panel7: TPanel;
    Label1: TLabel;
    Label9: TLabel;
    Label2: TLabel;
    Panel1: TPanel;
    btnClose: TBitBtn;
    btnSave: TBitBtn;
    btnDelete: TBitBtn;
    Label3: TLabel;
    Label4: TLabel;
    Label8: TLabel;
    stxType: TStaticText;
    btn8204: TBitBtn;
    dtpDate: TDateTimePicker;
    stxCnt: TStaticText;
    btn4415: TBitBtn;
    edtMtrCd: TEdit;
    Label6: TLabel;
    stxYear: TStaticText;
    edtSeq: TNumEdit;
    bbtSearch: TBitBtn;
    dblupItem: TDBLookupComboBox;
    Label5: TLabel;
    dblupOut: TDBLookupComboBox;
    DBNavigator1: TDBNavigator;
    spdLocate: TSpeedButton;
    dsr1: TDataSource;
    lstQty: TListBox;
    spdInsert: TSpeedButton;
    spdEdit: TSpeedButton;
    dbgrdData: TDBGrid;
    edtDept: TEdit;
    Label7: TLabel;
    edtUser: TEdit;
    stxDept: TStaticText;
    CDSet1: TADOQuery;
    CDTmp: TADOQuery;
    CDSet3: TADOQuery;
    CDSet2: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure btn4415Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure bbtSearchClick(Sender: TObject);
    procedure edtMtrCdChange(Sender: TObject);
    procedure spdLocateClick(Sender: TObject);
    procedure dbgrdDataColExit(Sender: TObject);
    procedure CDSet11AfterOpen(DataSet: TDataSet);
    procedure CDSet11BeforeClose(DataSet: TDataSet);
    procedure btnSaveClick(Sender: TObject);
    procedure btn8204Click(Sender: TObject);
    procedure dsr1StateChange(Sender: TObject);
    procedure spdEditClick(Sender: TObject);
    procedure spdInsertClick(Sender: TObject);
    procedure DBNavigator1BeforeAction(Sender: TObject;
      Button: TNavigateBtn);
    procedure CDSet11AfterPost(DataSet: TDataSet);
    procedure dtpDateChange(Sender: TObject);
    procedure edtSeqExit(Sender: TObject);
    procedure dblupItemClick(Sender: TObject);
    procedure dsr1DataChange(Sender: TObject; Field: TField);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet11BeforePost(DataSet: TDataSet);
    procedure dbgrdDataKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtUserExit(Sender: TObject);
    procedure dbgrdDataEnter(Sender: TObject);
    procedure CDSet11AfterDelete(DataSet: TDataSet);
    procedure CDSet11BeforeCancel(DataSet: TDataSet);
    procedure CDSet1NewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    nLineNo : Integer;
    pMsgTitle : PChar;
    function ItemDupCheck(DataSet : TADOQuery) : Boolean;
  public
    { Public declarations }
  end;

var
  GE5201S0: TGE5201S0;

implementation

uses
   DBT3, GE4415T0, GE8204T0, ge2_t_03_c, GEWait, GEFunc, DBT0, DBT1;

{$R *.DFM}

procedure TGE5201S0.FormCreate(Sender: TObject);
begin
   dtpDate.Date    := Date;
   stxYear.Caption := FormatDateTime('YYYY', Date);
   edtUser.Text    := s_DeptCd;
   edtDept.Text    := edtUser.Text;
   stxDept.Caption := s_DeptNm;
if FormatDateTime('yyyy-mm-dd', Dtpdate.Date) > '2004-06-02' then
   dtpDate.MinDate := EndDay(edtDept.Text, FormatDateTime('YYYY-MM-DD', Date));

   pMsgTitle := StrAlloc(256);
   StrPCopy(pMsgTitle, '통계약품 사용량 등록');
end;

procedure TGE5201S0.FormActivate(Sender: TObject);
var
   i, nPos : Integer;
   sSubCD, sAsset, sCD : String;
begin
   with DM0 do begin
      if not(CDS176.Active) then begin
         CDS176.Parameters.ParamByName('I_CODEGUBN').Value := '176';
         CDS176.Open;
      end;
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

procedure TGE5201S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   with DM0 do begin
      CDS176.Close;
      CDS165.Close;
      CDS182.Close;
   end;

   StrDispose(pMsgTitle);
   Action   := caFree;
   GE5201S0 := nil;
end;

procedure TGE5201S0.btnCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE5201S0.btn4415Click(Sender: TObject);
begin
   if (GE4415S0 = nil) then Application.CreateForm(TGE4415S0, GE4415S0)
                       else BringWindowToTop(GE4415S0.Handle);
end;

procedure TGE5201S0.spdEditClick(Sender: TObject);
var
   bEnabled : Boolean;
begin
   if spdEdit.Down then begin
      bEnabled := False;
      CDSet1.Filter   := 'B_DRUG_CLS = ''' + dblupItem.Hint + '''';
      CDSet1.Filtered := True;
   end else begin
      CDSet1.Filter   := '';
      CDSet1.Filtered := False;
      bEnabled := True;
   end;

   dblupItem.Enabled := bEnabled;
   spdInsert.Enabled := bEnabled;
end;

procedure TGE5201S0.bbtSearchClick(Sender: TObject);
begin
   ShowWait(1, Self);
   Application.ProcessMessages;

   if Trim(edtSeq.Text) = '' then edtSeq.Text := '0';
   CDSet1.Close;
   with CDSet1.SQL do begin
   	Clear;
      ADD('select	                                                                ');
      ADD('	  A.LINE_NO          A_LINE_NO,                                               ');
      ADD('	  A.ASSET_CLS        A_ASSET_CLS,                                              ');
      ADD('	  A.MTR_CD           A_MTR_CD,                                                 ');
      ADD('	  A.MTR_SUBCD        A_MTR_SUBCD,                                              ');
      ADD('	  A.QTY              A_QTY,                                             ');
      ADD('	  B.MTR_NM_KOR       B_MTR_NM_KOR,                                             ');
      ADD('	  B.SZ               B_SZ,                                                     ');
      ADD('	  B.UNT              B_UNT,                                                    ');
      ADD('	  B.MGT_DEPT         B_MGT_DEPT,                                               ');
      ADD('	  B.DRUG_CLS         B_DRUG_CLS,                                               ');
      ADD('	  F.B_M_STCK_QTY     F_B_M_STCK_QTY,                                    ');
      ADD('	  C.B_M_STCK_QTY     C_B_M_STCK_QTY,                                    ');
      ADD('	  D.TOUT_DTE         D_TOUT_DTE,                                               ');
      ADD('	  D.TOUT_CLS_CD      D_TOUT_CLS_CD,                                            ');
      ADD('	  ''    '' StateFlg                                                   ');
      ADD(' from                                                                    ');
      ADD(' 	GEUSDODT A, GEMTCDIT B, GEUSDOCT D, GEUSDLDT C, GEUSDLDT F      ');
      ADD(' where                                                                   ');
      ADD(' 	B.ASSET_CLS    = A.ASSET_CLS                                    ');
      ADD('    and	B.MTR_CD       = A.MTR_CD                                       ');
      ADD('    and	B.MTR_SUBCD    = A.MTR_SUBCD                                    ');
      ADD('    and B.BUY_REQ_YN = ''Y''                                              ');
      ADD('    and	D.TOUT_CLS     = A.TOUT_CLS                                     ');
      ADD('    and	D.DEPT_CD      = A.DEPT_CD                                      ');
      ADD('    and	D.YR           = A.YR                                           ');	
      ADD('    and	D.SEQ          = A.SEQ                                          ');
//2005-01-15      ADD('    and	C.MANA_DEPT_CD = B.MGT_DEPT                                     ');
      ADD('    and	C.USE_DEPT_CD  = A.DEPT_CD                                      ');
      ADD('    and	C.ASSET_CLS    = A.ASSET_CLS                                    ');
      ADD('    and	C.MTR_CD       = A.MTR_CD                                       ');
      ADD('    and	C.MTR_SUBCD    = A.MTR_SUBCD                                    ');
      ADD('    and	C.DTE          =                                                ');
      ADD('		(select	max(E.DTE)                                                  ');
      ADD('		 from	GEUSDLDT E                                                    ');
      ADD('		 where                                                              ');
      ADD('		 	E.USE_DEPT_CD  = A.DEPT_CD                                        ');
//2005-01-15      ADD('		    and E.MANA_DEPT_CD = B.MGT_DEPT                                 ');
      ADD('		    and E.ASSET_CLS    = A.ASSET_CLS                                ');
      ADD('		    and E.MTR_CD       = A.MTR_CD                                   ');
      ADD('		    and E.MTR_SUBCD    = A.MTR_SUBCD                                ');
      ADD('		    and E.DTE          <= D.TOUT_DTE                                ');
      ADD('		)                                                                   ');
//2005-01-15      ADD('    and	F.MANA_DEPT_CD = B.MGT_DEPT                                     ');
      ADD('    and	F.USE_DEPT_CD  = A.DEPT_CD                                      ');
      ADD('    and	F.ASSET_CLS    = A.ASSET_CLS                                    ');
      ADD('    and	F.MTR_CD       = A.MTR_CD                                       ');	
      ADD('    and	F.MTR_SUBCD    = A.MTR_SUBCD                                    ');
      ADD('    and	F.DTE          =                                                ');
      ADD('		(select	max(EE.DTE)                                     ');
      ADD('		 from	GEUSDLDT EE                                     ');
      ADD('		 where                                                  ');
      ADD('		 	EE.USE_DEPT_CD  = A.DEPT_CD                          ');
//2005-01-15      ADD('		    and EE.MANA_DEPT_CD = B.MGT_DEPT                    ');
      ADD('		    and EE.ASSET_CLS    = A.ASSET_CLS                   ');
      ADD('		    and EE.MTR_CD       = A.MTR_CD                      ');
      ADD('		    and EE.MTR_SUBCD    = A.MTR_SUBCD                   ');
      ADD('		    and EE.DTE          < D.TOUT_DTE                    ');
      ADD('		)                                                       ');
      ADD('    and D.BACK_YN      like :BACK_YN                                    ');
      ADD('    and	A.TOUT_CLS     = :TOUT_CLS                                      ');
      ADD('    and	A.DEPT_CD      = :DEPT_CD                                       ');
      ADD('    and	A.YR           = :YR                                            ');
      ADD('    and	A.SEQ          = :SEQ                                           ');    
      CDSet1.Parameters.ParamByName('BACK_YN').Value     := 'B';
      CDSet1.Parameters.ParamByName('TOUT_CLS').Value    := stxType.Caption;
      CDSet1.Parameters.ParamByName('DEPT_CD').Value     := edtDept.Text;
      CDSet1.Parameters.ParamByName('YR').Value          := stxYear.Caption;
      CDSet1.Parameters.ParamByName('SEQ').Value         := StrToInt(edtSeq.Text);
   end;
   CDSet1.Open;

   HideWait(Self);
   dbgrdData.SetFocus;
   if (CDSet1.Fields[0].AsString = '') then begin
      MessageBox(Self.Handle, '해당 자료가 없습니다.', pMsgTitle, mb_IconInformation);
      edtSeq.Text := '0'
   end;

end;

procedure TGE5201S0.edtMtrCdChange(Sender: TObject);
begin
   spdLocate.Enabled := (edtMtrCd.Text <> '');
end;

procedure TGE5201S0.spdLocateClick(Sender: TObject);
begin
   with CDSet1 do
      if Active then
         if Locate('A_MTR_CD', edtMtrCd.Text, []) then Exit;

   MessageBox(Self.Handle, '해당 물품이 없습니다.', pMsgTitle, MB_ICONINFORMATION);
end;

function TGE5201S0.ItemDupCheck(DataSet : TADOQuery) : Boolean;
begin
   CDTmp.Clone(CDSet1);

   with DataSet do begin
      Result := CDTmp.Locate('A_ASSET_CLS;A_MTR_CD;A_MTR_SUBCD',
                        VarArrayOf([FieldByName('A_ASSET_CLS').AsString,
                                    FieldByName('A_MTR_CD').AsString,
                                    FieldByName('A_MTR_SUBCD').AsString]),
                        []);

      //if not(Result) and (TClientDataSet(DataSet).Name = 'CDSet3') then
      if not(Result) and (TADOQuery(DataSet).Name = 'CDSet3') then
         Result := not(FieldByName('A_DRUG_MGT_CLS').AsInteger in [1, 2, 3]);
   end;
end;

procedure TGE5201S0.dbgrdDataColExit(Sender: TObject);

   function GetItemData : Boolean;
   begin
      Result := True;
      with CDSet2.SQL do begin
      	Clear;
        ADD(' select                                                       ');
        ADD('	A.MTR_NM_KOR       A_MTR_NM_KOR,                               ');
        ADD('	A.SZ               A_SZ,                                       ');
        ADD('	A.UNT              A_UNT,                                      ');
        ADD('	A.MGT_DEPT         A_MGT_DEPT,                                 ');
        ADD('	A.DRUG_CLS         A_DRUG_CLS,                                 ');
        ADD('	C.B_M_STCK_QTY     C_B_M_STCK_QTY,                            ');
        ADD('	B.B_M_STCK_QTY     B_B_M_STCK_QTY                             ');
        ADD('   from                                                       ');
        ADD('        GEMTCDIT A, GEUSDLDT B, GEUSDLDT C                    ');
        ADD('  where                                                       ');
        ADD('  			 B.ASSET_CLS    = A.ASSET_CLS                          ');
        ADD('    and B.MTR_CD       = A.MTR_CD                             ');
        ADD('    and B.MTR_SUBCD    = A.MTR_SUBCD                          ');
//2005-01-15        ADD('    and B.MANA_DEPT_CD = A.MGT_DEPT                           ');
        ADD('    and B.USE_DEPT_CD  = '''+edtDept.Text+'''                 ');
        ADD('    and B.DTE          =                                      ');
        ADD('		(select	max(E.DTE)                            ');
        ADD('		 from	GEUSDLDT E                            ');
        ADD('		 where                                        ');
        ADD('		 				E.USE_DEPT_CD  = '''+edtDept.Text+'''   ');
//2005-01-15        ADD('		    and E.MANA_DEPT_CD = A.MGT_DEPT           ');
        ADD('		    and E.ASSET_CLS    = A.ASSET_CLS          ');
        ADD('		    and E.MTR_CD       = A.MTR_CD             ');	
        ADD('		    and E.MTR_SUBCD    = A.MTR_SUBCD          ');
        ADD('		    and E.DTE          <= '''+FormatDateTime('YYYY-MM-DD', dtpDate.Date)+'''          ');
        ADD('		)                                             ');
        ADD('    and C.ASSET_CLS    = A.ASSET_CLS                          ');
        ADD('    and C.MTR_CD       = A.MTR_CD                             ');
        ADD('    and C.MTR_SUBCD    = A.MTR_SUBCD                          ');
//2005-01-15        ADD('    and C.MANA_DEPT_CD = A.MGT_DEPT                           ');
        ADD('    and C.USE_DEPT_CD  = B.USE_DEPT_CD                        ');
        ADD('    and C.DTE          =                                      ');
        ADD('		(select	max(EE.DTE)                           ');
        ADD('		 from	GEUSDLDT EE                           ');
        ADD('		 where                                        ');
        ADD('		 				EE.USE_DEPT_CD  = '''+edtDept.Text+'''  ');
//2005-01-15        ADD('		    and EE.MANA_DEPT_CD = A.MGT_DEPT          ');
        ADD('		    and EE.ASSET_CLS    = A.ASSET_CLS         ');
        ADD('		    and EE.MTR_CD       = A.MTR_CD            ');
        ADD('		    and EE.MTR_SUBCD    = A.MTR_SUBCD         ');
        ADD('		    and EE.DTE          < B.DTE               ');
        ADD('		)                                             ');
        ADD('    and A.ASSET_CLS    = '''+CDSet1.FieldByName('A_ASSET_CLS').AsString+'''                   ');
        ADD('    and A.MTR_CD       = '''+CDSet1.FieldByName('A_MTR_CD').AsString+'''                      ');	
        ADD('    and A.MTR_SUBCD    = '''+CDSet1.FieldByName('A_MTR_SUBCD').AsString+'''                   ');
        ADD('    and A.BUY_REQ_YN = ''Y''                                    ');
{         CDSet2.Parameters.ParamByName('USE_DEPT_CD').Value   := edtDept.Text;
         CDSet2.Parameters.ParamByName('I_ASSET_CLS').Value   := CDSet1.FieldByName('A_ASSET_CLS').AsString;
         CDSet2.Parameters.ParamByName('I_MTR_CD').Value      := CDSet1.FieldByName('A_MTR_CD').AsString;
         CDSet2.Parameters.ParamByName('I_MTR_SUBCD').Value   := CDSet1.FieldByName('A_MTR_SUBCD').AsString;
         CDSet2.Parameters.ParamByName('I_USE_DEPT_CD').Value := edtDept.Text;
         CDSet2.Parameters.ParamByName('DTE').Value           := FormatDateTime('YYYY-MM-DD', dtpDate.Date);
         }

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
            CDSet1.FieldByName('A_QTY').AsFloat           := 0;
         end;
         Close;
      end;
   end;

var
   sSub : String;
begin
   if (CDSet1.State = dsBrowse) then Exit;

   case dbgrdData.SelectedIndex of
      0..1 : begin
         if CDSet1.FieldByName('A_MTR_SUBCD').IsNull then
            CDSet1.FieldByName('A_MTR_SUBCD').AsString := '01';
         sSub := CDSet1.FieldByName('A_MTR_SUBCD').AsString;

         if ItemDupCheck(CDSet1) then begin
            HideWait(Self);
            MessageBox(Self.Handle, '중복된 자료입니다.', pMsgTitle, MB_ICONWARNING);
            Abort;
            Exit;
         end;

         if GetItemData then begin
            HideWait(Self);
            MessageBox(Self.Handle, '약품에 해당하는 물품정보가 없습니다.', pMsgTitle,
                       MB_ICONWARNING);
            Abort;
            Exit;
         end;
      end; { 0..1 end }
      7 : begin
 

      end; // 7 end
   end; { case end }
end;

procedure TGE5201S0.CDSet11AfterOpen(DataSet: TDataSet);
begin
   with DataSet do begin
      DisableControls;
      while not(EOF) do begin
         lstQty.Items.Add(FieldByName('A_MTR_CD').AsString +
                          FieldByName('A_MTR_SUBCD').AsString + '=' +
                          FieldByName('A_QTY').AsString);
         Next;
      end;

      try
         dblupOut.KeyValue := FieldByName('D_TOUT_CLS_CD').AsString;
         dblupOut.Hint := FieldByName('D_TOUT_CLS_CD').AsString;
         dblupItemClick(dblupItem);
         nLineNo           := FieldByName('A_LINE_NO').AsInteger;
//         dtpDate.Date := StrToDate(FieldByName('D_TOUT_DTE').AsString);
      except
         nLineNo      := 0;
         dtpDate.Date := Date;
      end;
      First;

      btnDelete.Enabled := (RecordCount > 0);
      EnableControls;
   end;

   spdInsert.Enabled := True;
   spdEdit.Enabled   := True;
   btn8204.Enabled   := True;
   stxCnt.Caption    := IntToStr(DataSet.RecordCount);
end;

procedure TGE5201S0.CDSet11BeforeClose(DataSet: TDataSet);
begin
   btn8204.Enabled   := False;
   btnDelete.Enabled := False;
   btnSave.Enabled   := False;
   lstQty.Clear;
end;

procedure TGE5201S0.btnSaveClick(Sender: TObject);
var
   nTot, i : LongInt;
   sMstSave: String;
   ASSET_CLS, MTR_CD, MTR_SUBCD, LINE_NO, MGT_DEPT, QTY, oldQTY,
   STATE_FLG, REAL_QTY, DMD_QTY : Variant;
   rv :String;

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
   spdEdit.Down := False;
{   if (CDSet1.State in [dsEdit, dsInsert]) then begin
      MessageBox(Self.Handle, '추가/수정을 완료하십시오.', pMsgTitle, mb_IconInformation);
      dbgrdData.SetFocus;
      Exit;
   end;
   }
   if Trim(stxCnt.Caption) = '0' then begin
			showmessage('물품건수가 0입니다. 수량을 입력후 엔터를 누르세요!!!');
      exit;
   end;
   if (Trim(edtSeq.Text) = '0') then sMstSave := 'I'
                          else sMstSave := 'E';
   if (TBitBtn(Sender).Name = 'btnDelete') then begin
      if (MessageBox(Self.Handle, '입고번호에 해당하는 모든 자료를 삭제합니다.'#13 +
                  '삭제 작업을 계속할까요?', pMsgTitle,
                  MB_ICONQUESTION + MB_YESNO) = idNo) then Exit;
      sMstSave := 'D';
   end;
   if (dblupOut.Hint = '') then begin
      MessageBox(Self.Handle, '불출구분을 선택하세요.', pMsgTitle, mb_IconInformation);
      Exit;
   end;

   ShowWait(2, Self);
   Application.ProcessMessages;

   spdEditClick(spdEdit);
   CreateVariant;
   i    := 0;
   nTot := 0;
   with CDSet1 do begin
      DisableControls;
      First;

      while not(EOF) do begin
         if (sMstSave <> 'E') or (Trim(FieldByName('StateFlg').AsString) <> '') then begin
            ASSET_CLS[i] := FieldByName('A_ASSET_CLS').AsString;
            MTR_CD[i]    := FieldByName('A_MTR_CD').AsString;
            MTR_SUBCD[i] := FieldByName('A_MTR_SUBCD').AsString;
            LINE_NO[i]   := FieldByName('A_LINE_NO').AsString;
            MGT_DEPT[i]  := FieldByName('B_MGT_DEPT').AsString;
            QTY[i]       := FieldByName('A_QTY').AsString;
            DMD_QTY[i]   := '0';
            REAL_QTY[i]  := '0';
            oldQTY[i]    := lstQty.Items.Values[FieldByName('A_MTR_CD').AsString +
                                                FieldByName('A_MTR_SUBCD').AsString];

            oldQTY[i] := '0';
            if (sMstSave = 'D') or (FieldByName('StateFlg').AsString = '삭제') then begin
               STATE_FLG[i] := 'D';
               Inc(nTot);
            end else if (FieldByName('StateFlg').AsString = '추가') then
               STATE_FLG[i] := 'I'
            else
               STATE_FLG[i] := 'E';
            Inc(i);
         end;
         Next;
      end;
      EnableControls;
   end;
   if (StrToInt(stxCnt.Caption) = nTot) then sMstSave := 'D';

   if (i <= 0) then begin
      HideWait(Self);
      MessageBox(Self.Handle, '선택된 자료가 없습니다.', pMsgTitle, MB_ICONINFORMATION);
      Exit;
   end;

   rv := ge2_t_03_019(stxType.Caption, edtDept.Text, stxYear.Caption, edtSeq.Text,
                      FormatDateTime('YYYY-MM-DD', dtpDate.Date),
                      dblupOut.Hint,
                      'B',              // 통계
                      'N',
                      StrToInt(stxCnt.Caption),
                      i,
                      s_UserId,          // 수정자
                      FormatDateTime('YYYY-MM-DD', Date),  // 수정일
                      sMstSave,
                      ASSET_CLS, MTR_CD, MTR_SUBCD, LINE_NO, MGT_DEPT,
                      QTY, oldQTY, REAL_QTY, DMD_QTY, STATE_FLG);

   HideWait(Self);
//   if (strtoint(rv) <= 0) then begin
//      CheckServer(Self.Handle, 'ge2_t_03', rv, pMsgTitle);
//      Exit;
//   end;

   edtSeq.Text := rv;

   if (TBitBtn(Sender).Name = 'btnDelete') then begin
      edtSeq.Clear;
      btnDelete.Enabled := False;
      with CDSet1 do begin
         DisableControls;
         First;
         while not(EOF) do Delete;
         EnableControls;
      end;
      lstQty.Clear;
   end else
      btnDelete.Enabled := True;

(*
   edtSeq.Enabled  := True;
   btnSave.Enabled := False;
   with CDSet1 do begin
      DisableControls;
      FlagClear(CDSet1, 'StateFlg');
      EnableControls;
   end;
*)
   MessageBox(Self.Handle, '변경사항을 저장 완료했습니다.', pMsgTitle, MB_ICONINFORMATION);
   bbtSearchClick(bbtSearch);
end;

procedure TGE5201S0.btn8204Click(Sender: TObject);
begin
   GE8204S0 := ShowClientWindow(TGE8204S0, GE8204S0);
   GE8204S0.hCallForm := Self.Handle;
end;

procedure TGE5201S0.dsr1StateChange(Sender: TObject);
begin
   with CDSet1 do
      case CDSet1.State of
         dsEdit   :
            if (Trim(FieldByName('StateFlg').AsString) = '') then
               FieldByName('StateFlg').AsString := '수정';
{         dsInsert : begin
            Inc(nLineNo);
            FieldByName('A_ASSET_CLS').AsString := '1';
            FieldByName('A_LINE_NO').AsInteger  := nLineNo;
            FieldByName('StateFlg').AsString    := '추가';
         end;
         }
//         else Exit;
      end;

   edtSeq.Enabled  := False;
   btnSave.Enabled := True;
end;

procedure TGE5201S0.spdInsertClick(Sender: TObject);
begin
   if (MessageBox(Self.Handle, '물품을 조회하는데 시간이 걸릴수도 있습니다.'#13 +
                  '작업을 계속할까요?.', pMsgTitle, mb_IconQuestion + mb_YesNo) = idNo) then
      Exit;

   if (CDSet1.State in [dsEdit, dsInsert]) then CDSet1.Cancel;

   ShowWait(10, Self);
   Application.ProcessMessages;

   with CDSet3.SQL do begin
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
      ADD('    and	C.USE_DEPT_CD  = '''+edtDept.Text+'''               ');
      ADD('    and C.DTE          =                                  ');
      ADD('		(select	max(E.DTE)                        ');
      ADD('		 from	GEUSDLDT E                        ');
      ADD('		 where                                    ');
      ADD('		 	E.USE_DEPT_CD  = C.USE_DEPT_CD    ');
//2005-01-15      ADD('		    and E.MANA_DEPT_CD = A.MGT_DEPT       ');
      ADD('		    and E.ASSET_CLS    = A.ASSET_CLS      ');
      ADD('		    and E.MTR_CD       = A.MTR_CD         ');
      ADD('		    and E.MTR_SUBCD    = A.MTR_SUBCD      ');
      ADD('		    and E.DTE         <= '''+FormatDateTime('YYYY-MM-DD', dtpDate.Date)+'''       ');
      ADD('		)                                         ');
      ADD('    and D.ASSET_CLS    = A.ASSET_CLS                      ');
      ADD('    and D.MTR_CD       = A.MTR_CD                         ');
      ADD('    and D.MTR_SUBCD    = A.MTR_SUBCD                      ');
//2005-01-15      ADD('    and D.MANA_DEPT_CD = A.MGT_DEPT                       ');
      ADD('    and D.USE_DEPT_CD  = C.USE_DEPT_CD                    ');
      ADD('    and D.DTE          =                                  ');
      ADD('		(select	max(EE.DTE)                       ');
      ADD('		 from	GEUSDLDT EE                       ');
      ADD('		 where                                    ');	
      ADD('		 	EE.USE_DEPT_CD  = C.USE_DEPT_CD   ');
//2005-01-15      ADD('		    and EE.MANA_DEPT_CD = A.MGT_DEPT      ');
      ADD('		    and EE.ASSET_CLS     = A.ASSET_CLS    ');
      ADD('		    and EE.MTR_CD       = A.MTR_CD        ');
      ADD('		    and EE.MTR_SUBCD    = A.MTR_SUBCD     ');
      ADD('		    and EE.DTE          < '''+FormatDateTime('YYYY-MM-DD', dtpDate.Date)+'''      ');
      ADD('		)                                         ');
      ADD('    and	A.DRUG_CLS     = '''+dblupItem.Hint+'''                  ');
      ADD('    and A.BUY_REQ_YN   = ''Y''                              ');
      ADD('    and A.DRUG_MGT_CLS IN (''1'',''2'',''3'')                   ');
          
//      ParamByName('DTE').Value         := FormatDateTime('YYYY-MM-DD', dtpDate.Date);
//      ParamByName('DRUG_CLS').Value    := dblupItem.Hint;
//      ParamByName('USE_DEPT_CD').Value := edtDept.Text;
   end;

   with CDSet3 do begin
      Open;
      while not(EOF) do begin
         if ItemDupCheck(CDSet3) then begin
            Next;
            Continue;
         end;
         CDSet1.Insert;
         CDSet1.FieldByName('A_ASSET_CLS').AsString    := FieldByName('A_ASSET_CLS').AsString;
         CDSet1.FieldByName('A_MTR_CD').AsString       := FieldByName('A_MTR_CD').AsString;
         CDSet1.FieldByName('A_MTR_SUBCD').AsString    := FieldByName('A_MTR_SUBCD').AsString;
         CDSet1.FieldByName('A_QTY').AsFloat           := 0;
         CDSet1.FieldByName('B_MTR_NM_KOR').AsString   := FieldByName('A_MTR_NM_KOR').AsString;
         CDSet1.FieldByName('B_SZ').AsString           := FieldByName('A_SZ').AsString;
         CDSet1.FieldByName('B_UNT').AsString          := FieldByName('A_UNT').AsString;
         CDSet1.FieldByName('B_MGT_DEPT').AsString     := FieldByName('A_MGT_DEPT').AsString;
         CDSet1.FieldByName('B_DRUG_CLS').AsString     := dblupItem.Hint;
         CDSet1.FieldByName('C_B_M_STCK_QTY').AsFloat  := FieldByName('C_B_M_STCK_QTY').AsFloat;
         CDSet1.FieldByName('F_B_M_STCK_QTY').AsFloat  := FieldByName('D_B_M_STCK_QTY').AsFloat;
         CDSet1.Post;
         if (CDSet1.State = dsInsert) then begin
            HideWait(Self);
            Close;
            MessageBox(Self.Handle, '틀린 물품코드가 있습니다.', pMsgTitle, mb_IconInformation);
            Exit;
         end;
         Next;
      end;
      Close;
   end;

   HideWait(Self);
   MessageBox(Self.Handle, '모든 자료를 찾았습니다.', pMsgTitle, mb_IconInformation);
end;

procedure TGE5201S0.DBNavigator1BeforeAction(Sender: TObject;
  Button: TNavigateBtn);
begin
   with CDSet1 do
      case Button of
         nbDelete :
            if (Trim(FieldByName('StateFlg').AsString) <> '추가') then begin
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

procedure TGE5201S0.CDSet11AfterPost(DataSet: TDataSet);
begin
   stxCnt.Caption := IntToStr(DataSet.RecordCount);
end;

procedure TGE5201S0.dtpDateChange(Sender: TObject);
begin
   stxYear.Caption := FormatDateTime('YYYY', dtpDate.Date);
end;

procedure TGE5201S0.edtSeqExit(Sender: TObject);
begin
   if IsDigit(Trim(edtSeq.Text)) then Exit;
   edtSeq.Text := '0';
end;

procedure TGE5201S0.dblupItemClick(Sender: TObject);
begin
   with TDBLookupComboBox(Sender) do
      Hint := ListSource.DataSet.FieldByName(KeyField).AsString;
end;

procedure TGE5201S0.dsr1DataChange(Sender: TObject; Field: TField);
var
   bTF : Boolean;
begin
   bTF := not((CDSet1.FieldByName('A_MTR_CD').AsString = '') or
              (CDSet1.FieldByName('StateFlg').AsString = '추가'));
   dbgrdData.Columns[0].ReadOnly := bTF;
   dbgrdData.Columns[1].ReadOnly := bTF;
end;

procedure TGE5201S0.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (ActiveControl is TDBGrid) then Exit;
   if (Key = vk_Return) then SelectNext(ActiveControl, True, True);
end;

procedure TGE5201S0.CDSet11BeforePost(DataSet: TDataSet);
begin
   with DataSet do begin
      if (FieldByName('B_MTR_NM_KOR').AsString = '') then begin
         MessageBox(Self.Handle, '물품코드를 정확히 입력하세요.', pMsgTitle, mb_IconInformation);
         Abort;
         Exit;
      end;
      if (FieldByName('A_QTY').AsFloat > 9999999999) then begin
         MessageBox(Self.Handle, '사용량이 너무 큽니다.', pMsgTitle, mb_IconInformation);
         Abort;
      end;
   end;
end;

procedure TGE5201S0.dbgrdDataKeyDown(Sender: TObject; var Key: Word;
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

procedure TGE5201S0.edtUserExit(Sender: TObject);
begin
   stxDept.Caption := GetDeptNm(edtUser.Text);
   if (stxDept.Caption = '') then begin
      MessageBox(Self.Handle, '틀린 부서코드입니다.', pMsgTitle, mb_IconInformation);
      edtUser.SetFocus;
   end;
   edtDept.Text := edtUser.Text;
end;

procedure TGE5201S0.dbgrdDataEnter(Sender: TObject);
begin
   if CDSet1.Active then Exit;
   bbtSearchClick(bbtSearch);
end;

procedure TGE5201S0.CDSet11AfterDelete(DataSet: TDataSet);
var
   nTot : Integer;
begin
   nTot := StrToInt(stxCnt.Caption);
   Dec(nTot);
   stxCnt.Caption := IntToStr(nTot);
end;

procedure TGE5201S0.CDSet11BeforeCancel(DataSet: TDataSet);
begin
   if (DataSet.State = dsInsert) then Dec(nLineNo);
end;

procedure TGE5201S0.CDSet1NewRecord(DataSet: TDataSet);
begin
   with CDSet1 do begin
      Inc(nLineNo);
      FieldByName('A_ASSET_CLS').AsString := '1';
      FieldByName('A_LINE_NO').AsInteger  := nLineNo;
      FieldByName('StateFlg').AsString    := '추가';
   end;
end;

end.
