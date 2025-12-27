unit GE8202T0;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Db,
   DBCtrls,
   StdCtrls,
   Buttons,
   ExtCtrls,
   Mask,
   ComCtrls,
   Grids,
   DBGrids,
   ADODB;

type
   TGE8202S0 = class(TForm)
      DBGrid1: TDBGrid;
      pc_Dealer: TPageControl;
      TabSheet1: TTabSheet;
      Label3: TLabel;
      Label4: TLabel;
      Label5: TLabel;
      Label6: TLabel;
      Label7: TLabel;
      Label8: TLabel;
      Label13: TLabel;
      Label14: TLabel;
      Label15: TLabel;
      Label16: TLabel;
      TabSheet2: TTabSheet;
      Label1: TLabel;
      Panel1: TPanel;
      Label9: TLabel;
      DBEdit1: TDBEdit;
      DBEdit3: TDBEdit;
      DBEdit4: TDBEdit;
      DBEdit5: TDBEdit;
      DBEdit6: TDBEdit;
      DBEdit7: TDBEdit;
      DBEdit9: TDBEdit;
      DBEdit11: TDBEdit;
      DBEdit12: TDBEdit;
      DBEdit13: TDBEdit;
      DBEdit14: TDBEdit;
      DBGrid2: TDBGrid;
      DS1: TDataSource;
      DS2: TDataSource;
      Label2: TLabel;
      DBEdit16: TDBEdit;
      Label10: TLabel;
      Panel2: TPanel;
      BitBtn1: TBitBtn;
      Label11: TLabel;
      Label12: TLabel;
      meDept: TMemo;
      CDSet1: TADOQuery;
      CDSet2: TADOQuery;
      CDSet4: TADOQuery;
      rdoMgt: TRadioGroup;
      Panel3: TPanel;
      Label17: TLabel;
      dblupDept: TDBLookupComboBox;
      edtCode: TEdit;
      edtName: TEdit;
      bbt_Query: TBitBtn;
      procedure bbt_ExitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure DBGrid1TitleClick(Column: TColumn);
      procedure bbt_QueryClick(Sender: TObject);
      procedure rdoMgtClick(Sender: TObject);
      procedure FormActivate(Sender: TObject);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure pc_DealerChange(Sender: TObject);
      procedure edtCodeKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DBGrid2TitleClick(Column: TColumn);
      procedure dblupDeptClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);

   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE8202S0: TGE8202S0;

implementation

uses
   DBT0,
   GEFunc,
   DBT1;

{$R *.DFM}

procedure TGE8202S0.FormActivate(Sender: TObject);
begin
   with DM1.CDSet_onlyMgtDept do
      if not (Active) then
         Open;
end;

procedure TGE8202S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM1.CDSet_onlyMgtDept.Close;

   Action := caFree;
   GE8202S0 := nil;
end;

procedure TGE8202S0.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE8202S0.DBGrid1TitleClick(Column: TColumn);
begin
   //   CDSet1.IndexNames := Column.FieldName;
end;

procedure TGE8202S0.bbt_QueryClick(Sender: TObject);
begin
   ShowWait(1);
   Application.ProcessMessages;

   CDSet1.Close;
   CDSet1.SQL.Clear;
   with CDSet1.SQL do
      begin
         ADD('    select                                     ');
         ADD('    A.VENDOR_CD             VENDOR_CD,     	  ');
         ADD('    A.VENDOR_NM             VENDOR_NM,      		');
         ADD('    A.BIZSNO                BIZSNO,      		 	');
         ADD('    A.PRESI                 PRESI,    			 		');
         ADD('    A.ZIPCODE               ZIPCODE,       	  ');
         ADD('    A.ADDR                  ADDR,     					');
         ADD('    A.PHONE1                PHONE1,       			');
         ADD('    A.PHONE2                PHONE2,     				');
         ADD('    A.FAX1                  FAX1,    					');
         ADD('    A.FAX2                  FAX2,    					');
         ADD('    A.BIZ_CLS               BIZ_CLS,      			');
         ADD('    A.BIZ_TYPE              BIZ_TYPE           ');
         ADD('  from  GEVNDIFT A, GEMDVNDT B               ');
         ADD(' where  A.VENDOR_CD        = B.VENDOR_CD    ');
         ADD('   and A.VENDOR_CD      like rtrim(''' + Trim(edtCode.Text) + ''') || ''%''     ');
         ADD('   and upper(A.VENDOR_NM)   like ''%'' || rtrim(upper(''' + Trim(edtName.Text) + ''')) || ''%'' ');
         if (rdoMgt.ItemIndex = 0) then
            begin
               if dblupDept.Hint = '' then
                  dblupDept.Hint := '%';
               ADD(' and B.MANA_DEPT_CD   like ''' + dblupDept.Hint + '''  ');
            end;
         ADD(' and (A.VALID <> ''N'' OR A.VALID IS NULL)  ');
         ADD(' order by A.VENDOR_NM                       ');
      end;

   CDSet1.Open;
   HideWait;
   if (CDSet1.RecordCount <= 0) then
      MessageBox(Self.Handle, '등록된 자료가 없습니다.', '확인', MB_ICONINFORMATION);
end;

procedure TGE8202S0.rdoMgtClick(Sender: TObject);
begin
   CDSet1.Close;
   CDSet2.Close;
   if (rdoMgt.ItemIndex = 0) then
      begin
         CDSet1.SQL.Clear;
         CDSet1.SQL.Text := ' select                                       '
            + '        A.VENDOR_CD             VENDOR_CD   , '
            + '        A.VENDOR_NM             VENDOR_NM   , '
            + '        A.BIZSNO                BIZSNO      , '
            + '        A.PRESI                 PRESI       , '
            + '        A.ZIPCODE               ZIPCODE     , '
            + '        A.ADDR                  ADDR        , '
            + '        A.PHONE1                PHONE1      , '
            + '        A.PHONE2                PHONE2      , '
            + '        A.FAX1                  FAX1        , '
            + '        A.FAX2                  FAX2        , '
            + '        A.BIZ_CLS               BIZ_CLS     , '
            + '        A.BIZ_TYPE              BIZ_TYPE      '
            + ' from                                         '
            + '        GEVNDIFT A, GEMDVNDT B                '
            + ' where                                        '
            + '         A.VENDOR_CD        = B.VENDOR_CD     '
            + '     and A.VENDOR_CD      like :VENDOR_CD     '
            + '     and A.VENDOR_NM      like :VENDOR_NM     '
            + '     and B.MANA_DEPT_CD   like :MANA_DEPT_CD  '
            + '     and (A.VALID <> ''N'' OR A.VALID IS NULL)';

         Panel3.Visible := True;
      end
   else
      begin
         CDSet1.SQL.Clear;
         CDSet1.SQL.Text := ' select                                       '
            + '        A.VENDOR_CD             VENDOR_CD   , '
            + '        A.VENDOR_NM             VENDOR_NM   , '
            + '        A.BIZSNO                BIZSNO      , '
            + '        A.PRESI                 PRESI       , '
            + '        A.ZIPCODE               ZIPCODE     , '
            + '        A.ADDR                  ADDR        , '
            + '        A.PHONE1                PHONE1      , '
            + '        A.PHONE2                PHONE2      , '
            + '        A.FAX1                  FAX1        , '
            + '        A.FAX2                  FAX2        , '
            + '        A.BIZ_CLS               BIZ_CLS     , '
            + '        A.BIZ_TYPE              BIZ_TYPE      '
            + ' from                                         '
            + '        GEVNDIFT A                            '
            + ' where   A.VENDOR_CD      like :VENDOR_CD     '
            + '     and A.VENDOR_NM      like :VENDOR_NM     '
            + '     and (A.VALID <> ''N'' OR A.VALID IS NULL)';
         Panel3.Visible := False;
      end;
end;

procedure TGE8202S0.DS1DataChange(Sender: TObject; Field: TField);
var
   sDept: string;
begin
   with CDSet4 do
      begin
         Close;
         SQL.Clear;
         SQL.Text := ' select  MANA_DEPT_CD               '
            + '   from  GEMDVNDT                   '
            + '  where  VENDOR_CD = :VENDOR_CD     ';

         Parameters.ParamByName('VENDOR_CD').Value := CDSet1.FieldByName('VENDOR_CD').AsString;

         Open;
         First;
         meDept.Clear;
         sDept := '';
         while not (EOF) do
            begin
               sDept := sDept + FieldByName('MANA_DEPT_CD').AsString + char(vk_Tab);
               Next;
            end;
         meDept.Lines.Add(sDept);
         Close;
      end;

   CDSet2.Close;
   if (CDSet1.RecordCount <= 0) or (pc_Dealer.ActivePage.TabIndex = 0) then
      Exit;
   (*물품코드정보 테이블을 KEY로 조회한다.*)
   CDSet2.SQL.Clear;
   CDSet2.SQL.Text := 'select  MTR_CD,                     '
      + '        MTR_SUBCD,                  '
      + '        MTR_NM_KOR,                 '
      + '        SZ,                         '
      + '        UNT                         '
      + '  from  GEMTCDIT                    '
      + ' where  VENDOR_CD  = :VENDOR_CD     '
      + '   and  BUY_REQ_YN = ''Y''          ';

   CDSet2.Parameters.ParamByName('VENDOR_CD').Value := CDSet1.FieldByName('VENDOR_CD').AsString;
   CDSet2.Open;
end;

procedure TGE8202S0.pc_DealerChange(Sender: TObject);
begin
   {
      if not(CDSet1.Active) or (CDSet1.RecordCount <= 0) then Exit;
      EP2.SelectRPC.Params.ParamByName('VENDOR_CD').Value :=
         CDSet1.FieldByName('VENDOR_CD').AsString;
      CDSet2.Active := (pc_Dealer.ActivePage.TabIndex = 1);
     }
end;

procedure TGE8202S0.edtCodeKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      bbt_QueryClick(bbt_Query);
end;

procedure TGE8202S0.DBGrid2TitleClick(Column: TColumn);
begin
   //   CDSet2.IndexNames := Column.FieldName;
end;

procedure TGE8202S0.dblupDeptClick(Sender: TObject);
begin
   with TDBLookupComboBox(Sender) do
      Hint := ListSource.DataSet.FieldByName(KeyField).AsString;
end;

procedure TGE8202S0.FormCreate(Sender: TObject);
begin
   with DM1.CDSet_onlyMgtDept do
      begin
         Close;
         Open;
      end;
end;

end.
