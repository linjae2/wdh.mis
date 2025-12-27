unit GA2210T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, DBCtrls, Mask, Variants;

type
  TGA2210S = class(TForm)
    GroupBox1: TGroupBox;
    bbt_save: TBitBtn;
    bbt_close: TBitBtn;
    Label4: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label9: TLabel;
    Label2: TLabel;
    cbb_Subject: TComboBox;
    cbb_School: TComboBox;
    EditNm: TEdit;
    MaskEditSn: TMaskEdit;
    DBLCBoxSchool: TDBLookupComboBox;
    DBLCBoxSubject: TDBLookupComboBox;
    DBLCBoxNec: TDBLookupComboBox;
    DBLCBoxSelect: TDBLookupComboBox;
    DBLCBoxEng: TDBLookupComboBox;
    CBoxBohun: TComboBox;
    MaskEditNo: TMaskEdit;
    CBoxAddpts: TComboBox;
    procedure bbt_closeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBLCBoxSchoolEnter(Sender: TObject);
    procedure DBLCBoxSubjectEnter(Sender: TObject);
    procedure cbb_SchoolExit(Sender: TObject);
    procedure cbb_SubjectExit(Sender: TObject);
    procedure cbb_SchoolKeyPress(Sender: TObject; var Key: Char);
    procedure cbb_SubjectKeyPress(Sender: TObject; var Key: Char);
    procedure bbt_saveClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    st_SchoolCd : TStringList;
  public
    { Public declarations }
  end;

var
  GA2210S: TGA2210S;

implementation

uses
    mUtils,
    GADMCOT,
    GA2200T
    ;

{$R *.DFM}

procedure TGA2210S.bbt_closeClick(Sender: TObject);
begin
   ModalResult := mrOk;
end;

procedure TGA2210S.FormShow(Sender: TObject);
begin

   MaskEditNo.Text := GA2200S.CDSet1.FieldByName('EXMNO').AsString;
   EditNm.Text := GA2200S.CDSet1.FieldByName('NM').AsString;
   MaskEditSn.Text := GA2200S.CDSet1.FieldByName('SSN_BIRTH').AsString;
   CBoxBohun.ItemIndex := CBoxBohun.Items.IndexOf(GA2200S.CDSet1.FieldByName('BOHUN_YN').AsString);
   CBoxAddpts.ItemIndex := CBoxAddpts.Items.IndexOf(GA2200S.CDSet1.FieldByName('ADDPTS').AsString);

   EditNm.SetFocus ;
end;

procedure TGA2210S.DBLCBoxSchoolEnter(Sender: TObject);
begin
  if ((Sender as TDBLookupCombobox).ReadOnly = False) then
  begin
    if (DBLCBoxSchool.KeyValue <> null) then
      cbb_School.Text := DBLCBoxSchool.Text;
    cbb_School.Visible := True;
    (Sender as TDBLookupCombobox).Visible := False;
    cbb_School.SetFocus;
  end;
end;

procedure TGA2210S.DBLCBoxSubjectEnter(Sender: TObject);
begin
  if ((Sender as TDBLookupCombobox).ReadOnly = False) then
  begin
    if (DBLCBoxSubject.KeyValue <> null) then
      cbb_Subject.Text := DBLCBoxSubject.Text;
    cbb_Subject.Visible := True;
    (Sender as TDBLookupCombobox).Visible := False;
    cbb_Subject.SetFocus;
  end;
end;

procedure TGA2210S.cbb_SchoolExit(Sender: TObject);
var
  sString : String;
begin
  if cbb_School.ItemIndex >= 0 then
  begin
    DBLCBoxSchool.KeyValue := st_SchoolCD[cbb_School.ItemIndex];
    sString := DBLCBoxSchool.KeyValue;
    GA2200S.CDSet1.Edit;
    GA2200S.CDSet1.FieldByName('LST_SCHOOL_NM').Value := sString;
  end;

  cbb_School.Visible := False;
  DBLCBoxSchool.Visible := True;
end;

procedure TGA2210S.cbb_SubjectExit(Sender: TObject);
var
  sString : String;
begin
  if cbb_Subject.ItemIndex >= 0 then
  begin
    DBLCBoxSubject.KeyValue := st_SchoolCD[cbb_Subject.ItemIndex];
    sString := DBLCBoxSubject.KeyValue;
    GA2200S.CDSet1.Edit;
    GA2200S.CDSet1.FieldByName('SUBJECT_CD').Value := sString;
  end;

  cbb_Subject.Visible := False;
  DBLCBoxSubject.Visible := True;
end;

procedure TGA2210S.cbb_SchoolKeyPress(Sender: TObject; var Key: Char);
var
  S : array[0..255] of Char;
  sText, sString : String;
begin

   if Key <> #13 then
      Exit;

   if Length(Trim(cbb_School.Text)) = 0 then
      Exit;

   if cbb_School.DroppedDown then
   begin
    //if find_School(cbb_School.ItemIndex) then
    //  cbb_School.DroppedDown := False;
   end
   else
   begin
       if (Length(Trim(cbb_School.Text)) > 0) and (Key = #13) then
          begin
            sText := cbb_School.Text+'%';
            cbb_School.Clear;
            st_SchoolCd.Clear;

         With GA2200S.CDSet12 do
         begin
           Close;
           SQL.Clear;

           //-------------------------------------------------------------------
           //	RPC Name	: gaa_sel_CCCODESTGASCHOLT				|
           //	Description	: 공통코드테이블을 조회한다. 				|
           //	Relational Table: CCCODEST						|
           //-------------------------------------------------------------------
           sString := ' SELECT CCD, CODEGUBN, CODNAME, ETC '
                     +' FROM CCCODEST '
                     +' WHERE CODEGUBN = ''001'' '
                     +' AND CODNAME LIKE ''' + sText + ''' ';

           SQL.Text := sString;
           Open;

           While Not Eof do
           begin
             cbb_School.Items.Add(FieldByName('CODNAME').AsString);
             st_SchoolCd.Add(FieldByName('CCD').AsString);
             Next;
           end;
         end;

         if GA2200S.CDSet12.IsEmpty then
         begin
           cbb_School.Text := Copy(sText,1,Length(sText)-1);
           ShowMessage('검색대상이 없습니다 !');
           Exit;
         end;

         StrPCopy(S, cbb_School.Text);
         // LB_SELECTSTRING message는 S(Edit1.Text)에 가장 근접한 list item의
         // index를 리턴한다
         with cbb_School do
         begin
           ItemIndex := Perform(LB_SELECTSTRING, 0, LongInt(@S));

           DBLCBoxSchool.KeyValue := st_SchoolCd[ItemIndex];
           cbb_School.Text := Items[ItemIndex];
           //find_School(ItemIndex);
         end;

         SendMessage(cbb_School.Handle, CB_SHOWDROPDOWN, Integer(True), 0);

         Key := #0;
       end;
   end;
end;

procedure TGA2210S.cbb_SubjectKeyPress(Sender: TObject; var Key: Char);
var
  S : array[0..255] of Char;
  sText, sString : String;
begin
  if Key <> #13 then
    Exit;

  if Length(Trim(cbb_Subject.Text)) = 0 then
    Exit;

  if cbb_Subject.DroppedDown then
  begin
    //if find_Subject(cbb_Subject.ItemIndex) then
    //  cbb_Subject.DroppedDown := False;
  end
  else
  begin
    if (Length(Trim(cbb_Subject.Text)) > 0) and (Key = #13) then
    begin
      sText := cbb_Subject.Text+'%';
      cbb_Subject.Clear;
      st_SchoolCd.Clear;

      With GA2200S.CDSet12 do
      begin
        Close;
        SQL.Clear;

        //-------------------------------------------------------------------
        //	RPC Name	: gaa_sel_CCCODESTGASCHOLT				|
        //	Description	: 공통코드테이블을 조회한다. 				|
        //	Relational Table: CCCODEST						|
        //-------------------------------------------------------------------
        sString := ' SELECT CCD, CODEGUBN, CODNAME, ETC '
                  +' FROM CCCODEST '
                  +' WHERE CODEGUBN = ''023'' '
                  +' AND CODNAME LIKE ''' + sText + ''' ';

        SQL.Text := sString;
        Open;

        While Not Eof do
        begin
          cbb_Subject.Items.Add(FieldByName('CODNAME').AsString);
          st_SchoolCd.Add(FieldByName('CCD').AsString);
          Next;
        end;
      end;

      if GA2200S.CDSet12.IsEmpty then
      begin
        cbb_Subject.Text := Copy(sText,1,Length(sText)-1);
        ShowMessage('검색대상이 없습니다 !');
        Exit;
      end;

      StrPCopy(S, cbb_Subject.Text);
      // LB_SELECTSTRING message는 S(Edit1.Text)에 가장 근접한 list item의
      // index를 리턴한다
      with cbb_Subject do
      begin
        ItemIndex := Perform(LB_SELECTSTRING, 0, LongInt(@S));

        DBLCBoxSubject.KeyValue := st_SchoolCd[ItemIndex];
        cbb_Subject.Text := Items[ItemIndex];
        //find_Subject(ItemIndex);
      end;

      SendMessage(cbb_Subject.Handle, CB_SHOWDROPDOWN, Integer(True), 0);

      Key := #0;
    end;
  end;
end;

procedure TGA2210S.bbt_saveClick(Sender: TObject);
begin
   GA2200S.CDSet1.Edit;
   GA2200S.CDSet1.FieldByName('NM').Value         := EditNm.Text;
   GA2200S.CDSet1.FieldByName('SSN_BIRTH').Value  := MaskEditSn.Text;
   GA2200S.CDSet1.FieldByName('BOHUN_YN').Value   := CBoxBohun.Text;
   GA2200S.CDSet1.FieldByName('ADDPTS').Value     := CBoxAddpts.Text;
   GA2200S.CDSet1.Post;

   bbt_closeClick(Sender);
end;

procedure TGA2210S.FormCreate(Sender: TObject);
begin
  st_SchoolCd := TStringList.Create;
end;

end.
