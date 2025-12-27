unit GE8205T0;

interface

uses
     Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Mask,
     Db, DBCtrls, Grids, DBGrids, StdCtrls,
     Buttons, ExtCtrls, ADODB;

type
     TGE8205S0 = class (TForm)
          Panel1: TPanel;
          Panel2: TPanel;
          bbt_Exit: TBitBtn;
          GroupBox1: TGroupBox;
          Label44: TLabel;
          ed_dept1: TEdit;
          ed_mtrnm: TEdit;
          DBGrid1: TDBGrid;
          Label1: TLabel;
          Label3: TLabel;
          Label4: TLabel;
          Label6: TLabel;
          Label7: TLabel;
          Label8: TLabel;
          Label9: TLabel;
          Label14: TLabel;
          Label15: TLabel;
          Label30: TLabel;
          Label32: TLabel;
          Label33: TLabel;
          Label2: TLabel;
          DS1: TDataSource;
          DBEdit1: TDBEdit;
          DBEdit3: TDBEdit;
          DBEdit4: TDBEdit;
          DBEdit5: TDBEdit;
          DBEdit7: TDBEdit;
          DBEdit8: TDBEdit;
          DBEdit10: TDBEdit;
          DBEdit11: TDBEdit;
          DBEdit13: TDBEdit;
          DBEdit14: TDBEdit;
          DBEdit16: TDBEdit;
          DBEdit17: TDBEdit;
          bbt_Query: TBitBtn;
          Label10: TLabel;
          ed_mtrcd: TEdit;
          Label11: TLabel;
          CBDept: TComboBox;
          DS4: TDataSource;
          Bevel1: TBevel;
          Label5: TLabel;
          Label12: TLabel;
          stc_dept: TStaticText;
          DBEdit2: TDBEdit;
          DS2: TDataSource;
          stc_dept1: TStaticText;
          stc_acct: TStaticText;
          com_acct: TComboBox;
          DS3: TDataSource;
          Label13: TLabel;
          DBEdit6: TDBEdit;
          Memo1: TMemo;
          CDSet4: TADOQuery;
          CDSet1: TADOQuery;
          CDSet2: TADOQuery;
          CDSet1A_USE_DEPT_CD: TStringField;
          CDSet1A_MANA_DEPT_CD: TStringField;
          CDSet1B_ACCT_CD: TStringField;
          CDSet1B_MTR_CD: TStringField;
          CDSet1B_MTR_SUBCD: TStringField;
          CDSet1B_MTR_NM_KOR: TStringField;
          CDSet1B_MTR_FRCT_CLS: TStringField;
          CDSet1B_MTR_NM_ENG2: TStringField;
          CDSet1B_MTR_NM_ENG1: TStringField;
          CDSet1B_SZ: TStringField;
          CDSet1A_UNT: TStringField;
          CDSet1B_CASE_UNT: TStringField;
          CDSet1A_CONV_QTY: TBCDField;
          CDSet1A_SOME_STCK: TBCDField;
          CDSet1A_DMD_1: TBCDField;
          CDSet1A_PROT_STCK: TBCDField;
          CDSet1A_POSI_CD: TStringField;
          CDSet1C_CODNAME: TStringField;
          procedure bbt_ExitClick (Sender: TObject);
          procedure FormClose (Sender: TObject; var Action: TCloseAction);
          procedure bbt_QueryClick (Sender: TObject);
          procedure FormCreate (Sender: TObject);
          procedure ed_mtrnmChange (Sender: TObject);
          procedure DS4DataChange (Sender: TObject; Field: TField);
          procedure CBDeptClick (Sender: TObject);
          procedure ed_dept1KeyDown (Sender: TObject; var Key: Word;
               Shift: TShiftState);
          procedure FormShow (Sender: TObject);
          procedure com_acctClick (Sender: TObject);
          procedure CBDeptChange (Sender: TObject);
          procedure ed_dept1Exit (Sender: TObject);
          procedure com_acctChange (Sender: TObject);
          procedure ed_dept1Change (Sender: TObject);
          procedure FormKeyDown (Sender: TObject; var Key: Word;
               Shift: TShiftState);
     private
          { Private declarations }
          FClientDataSet: TADOQuery;
          procedure SetClientData (Value: TADOQuery);

     public
          { Public declarations }
          property pDataSet: TADOQuery read FClientDataSet write SetClientData;

     end;

var
     GE8205S0: TGE8205S0;

implementation

uses
     DBT1, DBT3, DBT0, GEFunc, GEWait;

{$R *.DFM}

procedure TGE8205S0.SetClientData (Value: TADOQuery);
begin
     FClientDataSet := Value;
     DS1.DataSet := Value;
end;

procedure TGE8205S0.bbt_ExitClick (Sender: TObject);
begin
     Close;
end;

procedure TGE8205S0.FormClose (Sender: TObject; var Action: TCloseAction);
begin
     CDSet1.Active := False;
     GE8205S0 := nil;
     Action := caFree;
end;

procedure TGE8205S0.bbt_QueryClick (Sender: TObject);
begin
     ShowWait (1);
     Application.ProcessMessages;

     DBGrid1.DataSource := DS1;
     with CDSet1 do
     begin
          Active := False;
          // ge2_d_02.sql  geu_sel_GEUSDSTT_04
          SQL.Clear;
          SQL.Text := 'select   A.USE_DEPT_CD          A_USE_DEPT_CD              ' //사용부서코드
          + '       , A.MANA_DEPT_CD         A_MANA_DEPT_CD             ' //관리부서코드
          + '       , B.ACCT_CD              B_ACCT_CD                  ' //계정과목코드
          + '       , B.MTR_CD               B_MTR_CD                   ' //물품코드
          + '       , B.MTR_SUBCD            B_MTR_SUBCD                ' //물품부코드
          + '       , B.MTR_NM_KOR           B_MTR_NM_KOR               ' //물품명
          + '       , B.MTR_FRCT_CLS         B_MTR_FRCT_CLS             ' //물품분류구분
          + '       , B.MTR_NM_ENG2          B_MTR_NM_ENG2              ' //물품명-영문
          + '       , B.MTR_NM_ENG1          B_MTR_NM_ENG1              ' //상품명-영문
          + '       , B.SZ                   B_SZ                       ' //규격
          + '       , A.UNT                  A_UNT                      ' //단위
          + '       , B.CASE_UNT             B_CASE_UNT                 ' //포장단위
          + '       , A.CONV_QTY             A_CONV_QTY                 ' //환산량
          + '       , A.SOME_STCK            A_SOME_STCK                ' //적정표준수량
          + '       , A.DMD_1                A_DMD_1                    ' //1회 청구량
          + '       , A.PROT_STCK            A_PROT_STCK                ' //안전재고량
          + '       , A.POSI_CD              A_POSI_CD                  '
               + '       , C.CODNAME              C_CODNAME                  '
               + '  from GEUSDSTT A, GEMTCDIT B ,                            '
               + '       (select CCD, CODNAME from CCCODEST where CODEGUBN = ''158'') C '
               + '  where B.ASSET_CLS    =   A.ASSET_CLS                     '
               + '    and B.MTR_CD       =   A.MTR_CD                        '
               + '    and B.MTR_SUBCD    =   A.MTR_SUBCD                     '
               + '    and C.CCD          =*   B.FRM_CLS                       '
               + '    and A.USE_DEPT_CD  =   :USE_DEPTCD_P                   '
               //2005-01-15                + '    and A.MANA_DEPT_CD =   :MANA_DEPTCD_P                  '
          + '    and B.ACCT_CD    like  rtrim( :ACCTCD_P    )  || ''%'' '
               + '    and B.MTR_CD     like  rtrim( :MTRCD_P     )  || ''%'' '
               + '    and B.MTR_NM_KOR like  rtrim( :MTR_NMKOR_P )  || ''%'' ';

          parameters.ParamByName ('USE_DEPTCD_P').Value := ed_dept1.Text;
          //2005-01-15      parameters.ParamByName('MANA_DEPTCD_P').Value := CBDept.Text;
          parameters.ParamByName ('ACCTCD_P').Value := Com_acct.Text;
          parameters.ParamByName ('MTRCD_P').Value := Trim (ed_mtrcd.Text);
          parameters.ParamByName ('MTR_NMKOR_P').Value := Trim (ed_mtrnm.Text);
          Active := True;
     end;
     HideWait;
end;

procedure TGE8205S0.FormCreate (Sender: TObject);
begin
     ed_dept1.Text := GetDeptNm (s_UserId);
     pDataSet := CDSet1;

     ed_dept1.Text := s_DeptCD;
     stc_dept1.Caption := s_DeptNM;

     // ge2_d_01.sql gem_sel_GEMGTACT02
     with CDSet4 do
     begin
          Close;
          SQL.Clear;
          SQL.Text := ' select  distinct                       '
               + '        A.MGT_DEPT_CD    A_MGT_DEPT_CD  '
               + '     ,  B.DEPT_NM        B_DEPT_NM      '
               + '  from  GEMGTACT A, CCDEPART B          '
               + ' where  B.DEPT_CD = A.MGT_DEPT_CD       ';

          Open;
          First;
          while not (Eof) do
          begin
               CBDept.Items.Add (FieldByName ('A_MGT_DEPT_CD').AsString);
               Next;
          end;
          First;
     end;
     CBDept.ItemIndex := 0;
end;

procedure TGE8205S0.ed_mtrnmChange (Sender: TObject);
begin
     //   bbt_Query.Enabled := (ed_mtrnm.Text <> '') and (ed_mtrcd.Text <> '') and
     //                      (CBDept.Text <> '');

     if (Sender is TComboBox) then
     begin
          CDSet4.First;
          CDSet4.MoveBy (CBDept.ItemIndex);
     end;
end;

procedure TGE8205S0.DS4DataChange (Sender: TObject; Field: TField);
begin
     ed_mtrcd.Clear;
     ed_mtrnm.Clear;
end;

procedure TGE8205S0.CBDeptClick (Sender: TObject);
begin
     stc_dept.Caption := GetDeptNm (CBdept.Text);
     com_acct.Text := '';
end;

procedure TGE8205S0.ed_dept1KeyDown (Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     if key = vk_return then
     begin
          stc_dept1.Caption := GetDeptNm (ed_dept1.Text);
          //      SelectNext(Sender as TWinControl, True, True);
     end;
end;

procedure TGE8205S0.FormShow (Sender: TObject);
begin
     ed_dept1.SetFocus;
     stc_dept1.Caption := GetDeptNm (ed_dept1.Text);
end;

procedure TGE8205S0.com_acctClick (Sender: TObject);
begin
     with CDSet2 do
     begin
          Close;
          SQL.Clear;
          // ge2_d_02.sql gca_sel_GCCACCTT_10
          SQL.Text := ' select distinct              '
               + '        ACCT_NM,              '
               + '        ACCT_CD               '
               + '   from GCCACCTT              '
               + '  where ACCT_CD = :ACCTCD_P1  ';

          parameters.ParamByName ('ACCTCD_P1').Value := Trim (com_acct.Text);
          Open;
     end;
     stc_acct.Caption := CDSet2.Fields[0].AsString;
end;

procedure TGE8205S0.CBDeptChange (Sender: TObject);
begin
     Memo1.Lines.Clear;
     stc_dept.Caption := GetDeptNm (CBDept.Text);
     with DM3, CDAcctNM do
     begin
          parameters.ParamByName ('I_MGT_DEPT_CD').Value := CBDept.Text; // 계정과목
          parameters.ParamByName ('I_ASSET_CLS').Value := '1'; // 자산구분
          Open;
          com_acct.Clear;
          stc_acct.Caption := '';
          while not (EOF) do
          begin
               com_acct.Items.Add (FieldByName ('ACCT_CD').AsString);
               Memo1.Lines.Add (FieldByName ('ACCT_NM').AsString);
               Next;
          end;
          Close;
     end;

end;

procedure TGE8205S0.ed_dept1Exit (Sender: TObject);
begin
     stc_dept1.Caption := GetDeptNm (ed_dept1.Text);
end;

procedure TGE8205S0.com_acctChange (Sender: TObject);
begin
     if (com_acct.Text <> '') then
          stc_acct.Caption := Memo1.Lines.Strings[com_acct.Items.IndexOf (com_acct.Text)];
     if com_acct.Text = '' then
          stc_acct.Caption := '';
end;

procedure TGE8205S0.ed_dept1Change (Sender: TObject);
begin
     if ed_dept1.Text = '' then
          stc_dept1.Caption := '';
end;

procedure TGE8205S0.FormKeyDown (Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     // showmessage('keydown');
     if Key = vk_return then
          PostMessage (ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

end.
