unit GC8099T;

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
   StdCtrls,
   ExtCtrls,
   Buttons;

type
   TGC8099S = class(TForm)
      Panel2 : TPanel;
      BitBtnOK : TBitBtn;
      pl_approve1 : TPanel;
      Panel3 : TPanel;
      lbl_title1 : TLabel;
      Panel4 : TPanel;
      Label1 : TLabel;
      Label2 : TLabel;
      Label3 : TLabel;
      Label4 : TLabel;
      Label5 : TLabel;
      ComboBox1 : TComboBox;
      ComboBox2 : TComboBox;
      ComboBox3 : TComboBox;
      ComboBox4 : TComboBox;
      ComboBox5 : TComboBox;
      pl_approve3 : TPanel;
      Panel6 : TPanel;
      lbl_title3 : TLabel;
      Panel7 : TPanel;
      Label8 : TLabel;
      Label9 : TLabel;
      Label10 : TLabel;
      Label11 : TLabel;
      Label12 : TLabel;
      ComboBox21 : TComboBox;
      ComboBox22 : TComboBox;
      ComboBox23 : TComboBox;
      ComboBox24 : TComboBox;
      ComboBox25 : TComboBox;
      pl_approve2 : TPanel;
      Panel9 : TPanel;
      lbl_title2 : TLabel;
      Panel10 : TPanel;
      Label14 : TLabel;
      Label15 : TLabel;
      Label16 : TLabel;
      Label17 : TLabel;
      Label18 : TLabel;
      ComboBox11 : TComboBox;
      ComboBox12 : TComboBox;
      ComboBox13 : TComboBox;
      ComboBox14 : TComboBox;
      ComboBox15 : TComboBox;
      Label19 : TLabel;
      Label20 : TLabel;
      BitBtn1 : TBitBtn;
      procedure BitBtnOKClick(Sender : TObject);
      procedure ComboBox1KeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure FormShow(Sender : TObject);
      procedure BitBtn1Click(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC8099S : TGC8099S;

implementation

uses GC7121TR,
   GC7111TR,
   GC7110TR,
   GCCOMMON,
//// 2007-07-10 (+)
   GC7120TR;
/////////////

{$R *.DFM}

procedure TGC8099S.BitBtnOKClick(Sender : TObject);
var
   ls_Approver : string;
   i : integer;
begin

   try
      ls_Approver := intTostr(Self.ComboBox1.ItemIndex) + ',' +
         intTostr(Self.ComboBox2.ItemIndex) + ',' +
         intTostr(Self.ComboBox3.ItemIndex) + ',' +
         intTostr(Self.ComboBox4.ItemIndex) + ',' +
         intTostr(Self.ComboBox5.ItemIndex);

      ApproverLines(1, Self.Owner.Name, ls_Approver);

      ls_Approver := intTostr(Self.ComboBox11.ItemIndex) + ',' +
         intTostr(Self.ComboBox12.ItemIndex) + ',' +
         intTostr(Self.ComboBox13.ItemIndex) + ',' +
         intTostr(Self.ComboBox14.ItemIndex) + ',' +
         intTostr(Self.ComboBox15.ItemIndex);

      ApproverLines(2, Self.Owner.Name, ls_Approver);

      ls_Approver := intTostr(Self.ComboBox21.ItemIndex) + ',' +
         intTostr(Self.ComboBox22.ItemIndex) + ',' +
         intTostr(Self.ComboBox23.ItemIndex) + ',' +
         intTostr(Self.ComboBox24.ItemIndex) + ',' +
         intTostr(Self.ComboBox25.ItemIndex);

      ApproverLines(3, Self.Owner.Name, ls_Approver);
   except
   end;

   for i := 0 to GC8099S.ComponentCount - 1 do
   begin
      // 해당없음이 아닌 결재라인이 클릭되어있는 경우
      if (Components[i].ClassType = TComboBox) then
      begin
         // 해당없음이 아닌 결재라인이 클릭되어있는 경우
         if (TComboBox(Components[i]).ItemIndex >= 0) then
         begin
            if Self.Owner = GC7121SR then
            begin
               case TComboBox(Components[i]).Tag of
                  1 : GC7121SR.FFList.Add(TComboBox(Components[i]).Text);
                  2 : GC7121SR.FTList.Add(TComboBox(Components[i]).Text);
                  3 : GC7121SR.FMList.Add(TComboBox(Components[i]).Text);
               end;
            end
            else if Self.Owner = GC7111SR then
            begin
               case TComboBox(Components[i]).Tag of
                  1 : GC7111SR.FFList.Add(TComboBox(Components[i]).Text);
                  2 : GC7111SR.FTList.Add(TComboBox(Components[i]).Text);
                  3 : GC7111SR.FMList.Add(TComboBox(Components[i]).Text);
               end;
            end
            else
///////// 2007-07-10 (+)
               if Self.Owner = GC7110SR then
/////////////////////
            begin
               case TComboBox(Components[i]).Tag of
                  1 : GC7110SR.FFList.Add(TComboBox(Components[i]).Text);
                  2 : GC7110SR.FTList.Add(TComboBox(Components[i]).Text);
                  3 : GC7110SR.FMList.Add(TComboBox(Components[i]).Text);
               end;
            end
/////////////// 2007-07-10 (+)

            else if Self.Owner = GC7120SR then
            begin
               case TComboBox(Components[i]).Tag of
                  1 : GC7120SR.FFList.Add(TComboBox(Components[i]).Text);
                  2 : GC7120SR.FTList.Add(TComboBox(Components[i]).Text);
                  3 : GC7120SR.FMList.Add(TComboBox(Components[i]).Text);
               end;
            end

//////////////////////
         end
      end
   end;                                           // for

   self.ModalResult := mrOk;
end;

procedure TGC8099S.ComboBox1KeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if key = vk_Delete then
      TComboBox(Sender).ItemIndex := -1;
end;

procedure TGC8099S.FormShow(Sender : TObject);
var
   ls_Approver : string;
   ApproverList : TStringList;
   i : integer;
begin

   ApproverList := TStringList.Create;

   try
      if self.pl_approve1.Visible then
      begin
         ls_Approver := ApproverLines(1, Self.Owner.Name);
         ApproverList.Clear;
         ExtractStrings([','], [], pAnsiChar(ls_Approver), ApproverList);

         for i := 1 to 5 do
            TComboBox(FindComponent('ComboBox' + intTostr(i))).ItemIndex := StrToint(ApproverList.Strings[i - 1]);
      end;

      if self.pl_approve2.Visible then
      begin
         ls_Approver := ApproverLines(2, Self.Owner.Name);
         ApproverList.Clear;
         ExtractStrings([','], [], pAnsiChar(ls_Approver), ApproverList);
         for i := 1 to 5 do
            TComboBox(FindComponent('ComboBox1' + intTostr(i))).ItemIndex := StrToint(ApproverList.Strings[i - 1]);
      end;

      if self.pl_approve3.Visible then
      begin
         ls_Approver := ApproverLines(3, Self.Owner.Name);
         ApproverList.Clear;
         ExtractStrings([','], [], pAnsiChar(ls_Approver), ApproverList);
         for i := 1 to 5 do
            TComboBox(FindComponent('ComboBox2' + intTostr(i))).ItemIndex := StrToint(ApproverList.Strings[i - 1]);
      end;

   finally
      ApproverList.Clear;
      ApproverList.Free;
   end;
end;

procedure TGC8099S.BitBtn1Click(Sender : TObject);
begin
   self.ModalResult := mrCancel;
end;

end.
