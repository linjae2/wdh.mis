unit GC3110T;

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
   myDialogs,
   Grids,
   DBGrids,
   ComCtrls,
   StdCtrls,
   ExtCtrls,
   Buttons,
   Db,
   DBClient,
   DBCtrls,
   Mask,
   MaskUtils,
   ADODB;

type
   TGC3110S = class(TForm)
      pn_input: TPanel;
      lbl_cap: TLabel;
      pc_data: TPageControl;
      ts_1: TTabSheet;
      sgd_tmtlist: TStringGrid;
      ts_2: TTabSheet;
      sgd_misulist: TStringGrid;
      ts_3: TTabSheet;
      Panel3: TPanel;
      Label1: TLabel;
      Label3: TLabel;
      Label5: TLabel;
      Label6: TLabel;
      pn_tottmt: TPanel;
      pn_totija: TPanel;
      pn_tot: TPanel;
      pn_totmisu: TPanel;
      Panel2: TPanel;
      bbt_close: TBitBtn;
      Bevel1: TBevel;
      Label17: TLabel;
      Label2: TLabel;
      Label4: TLabel;
      Label7: TLabel;
      combx_accno: TComboBox;
      ed_Kind: TEdit;
      dblcombx_funds_knd: TDBLookupComboBox;
      ed_Save: TEdit;
      dblcombx_save: TDBLookupComboBox;
      ed_Bank: TEdit;
      dblcombx_Bank: TDBLookupComboBox;
      ed_Seqno: TEdit;
      bbt_sel: TBitBtn;
      sgd_accnolist: TStringGrid;
      procedure bbt_closeClick(Sender: TObject);
      procedure bbt_selClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure combx_accnoKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormShow(Sender: TObject);
      procedure sgd_tmtlistDrawCell(Sender: TObject; Col, Row: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure sgd_misulistDrawCell(Sender: TObject; Col, Row: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure ed_kindChange(Sender: TObject);
      procedure combx_accnoDropDown(Sender: TObject);
      procedure combx_accnoChange(Sender: TObject);
      procedure sgd_accnolistDblClick(Sender: TObject);
      procedure sgd_accnolistKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure ed_SaveChange(Sender: TObject);
      procedure ed_BankChange(Sender: TObject);
      procedure dblcombx_funds_kndClick(Sender: TObject);
      procedure dblcombx_saveClick(Sender: TObject);
      procedure dblcombx_BankClick(Sender: TObject);
      procedure sgd_accnolistExit(Sender: TObject);
      procedure FormCreate(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC3110S: TGC3110S;

implementation

uses GCCMNDMT,
   mUtils,
   GCCommon;

{$R *.DFM}

procedure TGC3110S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGC3110S.bbt_selClick(Sender: TObject);
var
   sPreAccno: string;
   dTotAmt: Single;
   wADOQUery: TADOQuery;
   i, iBunJa, iBunMo: Integer;
begin
   if (Trim(ed_kind.Text) <> '') and (Trim(ed_Save.Text) <> '') and
      (Trim(ed_Bank.Text) <> '') and (Trim(ed_Seqno.Text) <> '') then
   begin
      (* SelectAccnoList 위치 - mUtils.Pas *)
      sPreAccno := SelectAccnoList(combx_accno,
         Trim(ed_kind.Text),
         Trim(ed_save.Text),
         Trim(ed_bank.Text),
         ed_seqno.Text);

      if (sPreAccno <> Trim(combx_accno.Text)) and (sPreAccno <> '') and (Trim(combx_accno.Text) <> '') then
      begin
         if MessageDlg('해당관리번호는 ' + chr(13) + sPreAccno + chr(13) + '로 등록된 계좌입니다. 기존계좌로 조회하시겠습니까?'
            , mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
         begin
            combx_accno.SetFocus;
            Abort;
         end;
      end;

      if sPreAccno <> '' then
         combx_accno.Text := sPreAccno;
   end;

   if combx_accno.Text = '' then
   begin
      MessageDlg('계좌번호를 입력하십시오', mtInformation, [mbOK], 0);
      combx_accno.SetFocus;
      Abort;
   end;

   if ed_seqno.Text = '' then
   begin
      MessageDlg('계좌번호가 존재하지 않습니다.', mtInformation, [mbOK], 0);
      combx_accno.SetFocus;
      Abort;
   end;

   try
      Screen.Cursor := crHourGlass;

      //mUtils.pas에 사용자 정의 함수로 선언(그리드 Clear);
      ClearStringGrid(sgd_Tmtlist, 2);
      ClearStringGrid(sgd_misulist, 2);

      pn_tottmt.Caption := '0';
      pn_totija.Caption := '0';
      pn_tot.Caption := '0';
      pn_totmisu.Caption := '0';
      pc_data.ActivePage := ts_1;
      lbl_Cap.Caption := gSysDate_1 + ' 현재';

      // ADOQuery Create
      wADOQuery := TADOQuery.Create(Application);
      wADOQuery.Connection := GCCmnDMS.ADOConnection1;

      // 개요 : 월납입액이 있는 예금들의 납입액을 구함... (예금처리구분제한 - 불입(0), 인출(1), 대체(2))
      with wADOQuery do
      begin
         Close;
         Sql.Clear;
         SQL.TEXT := ' SELECT A.FIS_DTE              FIS_DTE,	       '
            + '  		   A.FIS_SEQNO            FIS_SEQNO,	     '
            + '  		   ISNULL(A.D_MONY, 0)    D_MONY ,         '
            + '    	   ISNULL(A.C_MONY, 0)    C_MONY ,         '
            + '  		   A.COMMENTS             COMMENTS,	       '
            + '  		   A.SVG_TRS_CD           SVG_TRS_CD,	     '
            + '  		   A.SLPNO	              SLPNO,	         '
            + '  		   A.ROWNO                ROWNO,           '
            + '        ISNULL(B.MONTH_PY, 0)  MONTH_PY         '
            + '   FROM GCMSVTMT  A, GCMSVMBT B	               '
            + '  WHERE A.FUNDS_KND_CD = rtrim(:i_FUNDS_KND_CD) '
            + '    AND A.SVG_CD       = rtrim(:i_SVG_CD)       '
            + '    AND A.BNK_CD       = rtrim(:i_BNK_CD)       '
            + '    AND A.SEQNO        = rtrim(:i_SEQNO)        '
            + '    AND A.FIS_DTE     <= rtrim(:i_FIS_DTE)      '
            //                + '    AND B.MONTH_PY    > 0                       '
         + '    AND A.SVG_TRS_CD   IN (''0'',''1'',''2'')   '
            + '    AND B.FUNDS_KND_CD = A.FUNDS_KND_CD         '
            + '    AND B.SVG_CD       = A.SVG_CD               '
            + '    AND B.BNK_CD       = A.BNK_CD               '
            + '    AND B.SEQNO        = A.SEQNO                '
            + '  ORDER BY A.FIS_DTE, A.FIS_SEQNO               ';

         Parameters.ParamByName('i_FUNDS_KND_CD').Value := ed_kind.Text;
         Parameters.ParamByName('i_SVG_CD').Value := ed_save.Text;
         Parameters.ParamByName('i_BNK_CD').Value := ed_bank.Text;
         Parameters.ParamByName('i_SEQNO').Value := ed_seqno.Text;
         Parameters.ParamByName('i_FIS_DTE').Value := gSysDate;
         Open;

         pn_tottmt.Caption := '0';
         if RecordCount > 0 then
         begin
            i := 1;
            dTotAmt := 0.0;
            while not eof do
            begin
               dTotAmt := dTotAmt + (FieldByName('D_MONY').AsFloat - FieldByName('C_MONY').AsFloat);
               sgd_Tmtlist.Cells[1, i] := FormatMaskText('####-##-##;0;', FieldByName('FIS_DTE').AsString);
               sgd_Tmtlist.Cells[2, i] := IntToStr(i);
               sgd_Tmtlist.Cells[3, i] := FormatFloat('#,##0', FieldByName('D_MONY').AsFloat);
               sgd_Tmtlist.Cells[4, i] := FormatFloat('#,##0', FieldByName('C_MONY').AsFloat);
               sgd_Tmtlist.Cells[5, i] := FormatFloat('#,##0', dTotAmt);

               // 월납입액이 없는 경우 최초 납입내역만 보여주기 위함 (04-11-29)
               if FieldByName('MONTH_PY').AsFloat <= 0 then
                  Break;
               Inc(i);
               Next;
            end;

            sgd_Tmtlist.RowCount := i + 1;
            //종합현황의 납입금액 누계 표시
            pn_tottmt.Caption := sgd_Tmtlist.Cells[5, sgd_Tmtlist.RowCount - 1];
         end;

         // 개요 : 미수이자 계상 내역을 select함..
         Close;
         Sql.Clear;
         SQL.Text := ' SELECT B.FIS_DTE              FIS_DTE,        '
            + '        C.SV_REMAINDER         SV_REMAINDER,   '
            + ' 	     B.SDTE                 SDTE,           '
            + ' 	     B.EDTE                 EDTE,           '
            + '        C.YR_RAT               YR_RAT,         '
            + '      	 B.D_MONY               MISU_IJA,	    	'
            + ' 	     ISNULL(B.VALID ,''Y'') VALID           '
            + '  	FROM GCMSVTMT B,  GCMSVMMT C                '
            + '  WHERE B.FUNDS_KND_CD *= C.FUNDS_KND_CD       '
            + '    AND B.SVG_CD       *= C.SVG_CD             '
            + '    AND B.BNK_CD       *= C.BNK_CD             '
            + '    AND B.SEQNO        *= C.SEQNO              '
            + '    AND B.SLPNO        *= C.OTHER3             '
            + '    AND B.SVG_TRS_CD   = ''8''                 '
            + '    AND B.FUNDS_KND_CD = :i_FUNDS_KND_CD       '
            + '    AND B.SVG_CD       = :i_SVG_CD             '
            + '    AND B.BNK_CD       = :i_BNK_CD             '
            + '    AND B.SEQNO        = :i_SEQNO              '
            + '    AND B.FIS_DTE     <= :i_FIS_DTE            '
            + '  ORDER BY B.FIS_DTE                           ';

         Parameters.ParamByName('i_FUNDS_KND_CD').Value := ed_kind.Text;
         Parameters.ParamByName('i_SVG_CD').Value := ed_save.Text;
         Parameters.ParamByName('i_BNK_CD').Value := ed_bank.Text;
         Parameters.ParamByName('i_SEQNO').Value := ed_seqno.Text;
         Parameters.ParamByName('i_FIS_DTE').Value := gSysDate;
         Open;

         if RecordCount > 0 then
         begin
            i := 1;
            dTotAmt := 0;
            iBunMo := 365;                        //분모는 고정
            pn_totmisu.Caption := '0';
            sgd_misulist.RowCount := RecordCount + 1;

            while not eof do
            begin
               //계상기간이 계상월의 1~말일이면 양편넣기
               //     "      특정기간이면       한편넣기
               iBunJa := Trunc(To_Number(FieldByName('EDTE').AsString) - To_Number(FieldByName('SDTE').AsString) + 1); //한편넣기

               //양편넣기
               if (Copy(FieldByName('SDTE').AsString, 8, 2) = '01') and (FieldByName('FIS_DTE').AsString = FieldByName('EDTE').AsString) then
                  iBunJa := iBunJa + 1;

               //미수이자 누계 계산
     //          if FieldByName('VALID').AsString <> 'N' then
               dTotAmt := dTotAmt + FieldByName('MISU_IJA').AsFloat;

               sgd_misulist.Cells[0, i] := IntToStr(i);
               sgd_misulist.Cells[1, i] := FormatMaskText('####-##-##;0;', FieldByName('FIS_DTE').AsString);
               sgd_misulist.Cells[2, i] := FormatMaskText('####-##-##;0;', FieldByName('SDTE').AsString);
               sgd_misulist.Cells[3, i] := FormatMaskText('####-##-##;0;', FieldByName('EDTE').AsString);
               sgd_misulist.Cells[4, i] := FormatFloat('#,##0', To_Number(FieldByName('SV_REMAINDER').AsString));
               sgd_misulist.Cells[5, i] := FormatFloat('#,##0.00', To_Number(FieldByName('YR_RAT').AsString));
               sgd_misulist.Cells[6, i] := IntToStr(iBunJa);
               sgd_misulist.Cells[7, i] := IntToStr(iBunMo);
               sgd_misulist.Cells[8, i] := FormatFloat('#,##0', To_Number(FieldByName('MISU_IJA').AsString));
               sgd_misulist.Cells[9, i] := FormatFloat('#,##0', dTotAmt);
               sgd_misulist.Cells[10, i] := FieldByName('VALID').AsString;

               Inc(i);
               Next;
            end;

            //종합현황의 미수이자 누계 표시
            pn_totmisu.Caption := sgd_misulist.Cells[9, sgd_misulist.RowCount - 1];
         end;

         // 개요 : 원금가산이자 누계 구하기
         Close;
         Sql.Clear;
         SQL.Text := ' SELECT ISNULL(SUM(C_MONY), 0)  IJA_AMT  '
            + '   FROM GCMSVTMT                         '
            + '  WHERE FUNDS_KND_CD = :i_FUNDS_KND_CD   '
            + '    AND SVG_CD       = :i_SVG_CD         '
            + '    AND BNK_CD       = :i_BNK_CD         '
            + '    AND SEQNO        = :i_SEQNO          '
            + '    AND SVG_TRS_CD   = ''5''             '
            + '    AND FIS_DTE     <= :i_FIS_DTE        ';

         Parameters.ParamByName('i_FUNDS_KND_CD').Value := ed_kind.Text;
         Parameters.ParamByName('i_SVG_CD').Value := ed_save.Text;
         Parameters.ParamByName('i_BNK_CD').Value := ed_bank.Text;
         Parameters.ParamByName('i_SEQNO').Value := ed_seqno.Text;
         Parameters.ParamByName('i_FIS_DTE').Value := gSysDate;
         Open;

         pn_totija.Caption := '0';

         if RecordCount > 0 then
            pn_totija.Caption := FormatFloat('#,##0', FieldByName('IJA_AMT').AsFloat);
      end;

      pn_tot.Caption := FormatFloat('#,##0', To_Number(sgd_tmtlist.Cells[5, sgd_tmtlist.RowCount - 1])
         + To_Number(pn_tot.Caption));
   finally
      wADOQuery.Destroy;
      combx_accno.SetFocus;
      Screen.Cursor := crDefault;
   end;
end;

procedure TGC3110S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
   GC3110S := nil;
end;

procedure TGC3110S.combx_accnoKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      bbt_SelClick(Sender);
end;

procedure TGC3110S.FormCreate(Sender: TObject);
begin
   with GCCmnDMS do
   begin
      CDSet01.Close;
      CDSet01.Open;
      CDSet08.Close;
      CDSet08.Open;
      CDSet09.Close;
      CDSet09.Open;
   end;
end;

procedure TGC3110S.FormShow(Sender: TObject);
begin
   with sgd_tmtlist do
   begin
      Cells[1, 0] := '납입일자';
      Cells[2, 0] := 'No';
      Cells[3, 0] := '차변금액';
      Cells[4, 0] := '대변금액';
      Cells[5, 0] := '누적금액';
   end;

   with sgd_misulist do
   begin
      Cells[0, 0] := '순번';
      Cells[1, 0] := '계상일자';
      Cells[2, 0] := '계상기간From';
      Cells[3, 0] := '계상기간To';
      Cells[4, 0] := '예치원금';
      Cells[5, 0] := '연이율';
      Cells[6, 0] := '분자';
      Cells[7, 0] := '분모';
      Cells[8, 0] := '미수이자계상액';
      Cells[9, 0] := '미수이자누계액';
      Cells[10, 0] := '유효여부';
   end;

   combx_accno.SetFocus;
   pc_Data.ActivePage := ts_1;
end;

procedure TGC3110S.sgd_tmtlistDrawCell(Sender: TObject; Col, Row: Integer; Rect: TRect; State: TGridDrawState);
var
   TW: integer;
begin
   (* 컬럼들의 left, center, right 정렬하기 *)
   with sgd_tmtlist.Canvas do
   begin
      FillRect(Rect);
      TW := TextWidth(sgd_tmtlist.Cells[Col, Row]);

      if Row = 0 then                             //title행은 중앙 정렬
         TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, sgd_tmtlist.Cells[Col, Row])
      else
      begin
         if Col in [3, 4, 5] then                 //차변/대변/누계는 오른쪽 정렬
            TextOut(Rect.Right - TW - 2, Rect.Top + 2, sgd_tmtlist.Cells[Col, Row])
         else                                     //날짜, 일련번호는 중앙정렬
            TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, sgd_tmtlist.Cells[Col, Row]);
      end;
   end;
end;

procedure TGC3110S.sgd_misulistDrawCell(Sender: TObject; Col, Row: Integer;
   Rect: TRect; State: TGridDrawState);
var
   TW: integer;
begin
   (* 컬럼들의 left, center, right 정렬하기 *)
   with sgd_misulist.Canvas do
   begin
      FillRect(Rect);
      TW := TextWidth(sgd_misulist.Cells[Col, Row]);

      if Row = 0 then                             //title행은 중앙 정렬
         TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, sgd_misulist.Cells[Col, Row])
      else
      begin
         if Col in [0, 4, 5, 6, 7, 8, 9] then     //숫자성필드 오른쪽 정렬
            TextOut(Rect.Right - TW - 2, Rect.Top + 2, sgd_misulist.Cells[Col, Row])
         else                                     //날짜는 중앙정렬
            TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, sgd_misulist.Cells[Col, Row]);
      end;
   end;
end;

procedure TGC3110S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   (* ENTER키를 TAB키처럼 이동 폼 전체에 영향을 미침 *)
   if Key = VK_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC3110S.ed_kindChange(Sender: TObject);
begin
   dblcombx_funds_knd.KeyValue := ed_kind.Text;
end;

procedure TGC3110S.combx_accnoDropDown(Sender: TObject);
begin
   ed_seqno.Text := '';

   (*자금종류, 계정과목, 예금종목, 예치기관입력에 해당되는
   모든 계좌번호를 계좌번호 콤보박스에 보여준다
   SelectAccnoList - 함수위치 : mUtils.pas *)
   SelectAccnoList(combx_accno,
      Trim(ed_kind.Text),
      Trim(ed_save.Text),
      Trim(ed_bank.Text),
      ed_seqno.Text);
end;

procedure TGC3110S.combx_accnoChange(Sender: TObject);
begin
   ed_seqno.Text := '';
   if Trim(combx_accno.Text) = '' then
   begin
      ed_kind.Text := '';
      ed_save.Text := '';
      ed_bank.Text := '';
      Exit;
   end;

   (*DisplayAccInfo 함수 - mUtil에 선언
     계좌번호에 대한 계좌 등록내역을 조회하여
     1건이면 바로 콤보박스에 셋팅하고, 여러건일 경우 그리드에 표시한다*)
   DisplayAccInfo(Self,
      combx_accno.Text,
      ed_kind,
      ed_Save,
      ed_Bank,
      ed_seqno,
      nil,
      sgd_accnolist,
      '',
      True);
end;

procedure TGC3110S.sgd_accnolistDblClick(Sender: TObject);
begin
   with sgd_accnolist do
   begin
      ed_kind.Text := Cells[6, Row];
      ed_save.Text := Cells[8, Row];
      ed_bank.Text := Cells[9, Row];
      ed_seqno.Text := Cells[5, Row];
      sgd_accnolist.Visible := False;
   end;
   bbt_selClick(Sender);
end;

procedure TGC3110S.sgd_accnolistKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      sgd_accnolistDblClick(Sender);
end;

procedure TGC3110S.ed_SaveChange(Sender: TObject);
begin
   dblcombx_save.KeyValue := ed_Save.Text;
end;

procedure TGC3110S.ed_BankChange(Sender: TObject);
begin
   dblcombx_bank.KeyValue := ed_Bank.Text;
end;

procedure TGC3110S.dblcombx_funds_kndClick(Sender: TObject);
begin
   ed_kind.Text := dblcombx_funds_knd.KeyValue;
end;

procedure TGC3110S.dblcombx_saveClick(Sender: TObject);
begin
   ed_Save.Text := dblcombx_save.KeyValue;
end;

procedure TGC3110S.dblcombx_BankClick(Sender: TObject);
begin
   ed_Bank.Text := dblcombx_Bank.KeyValue;
end;

procedure TGC3110S.sgd_accnolistExit(Sender: TObject);
begin
   sgd_accnoList.Visible := False;
end;

end.
