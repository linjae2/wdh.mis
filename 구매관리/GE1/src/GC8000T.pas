unit GC8000T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   StdCtrls, ExtCtrls, Inifiles, Buttons;

type
   TGC8000S = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      BitBtnOK: TBitBtn;
      GBX_1: TGroupBox;
      rbt_11: TRadioButton;
      rbt12: TRadioButton;
      GBX_2: TGroupBox;
      rbt_21: TRadioButton;
      rbtn_22: TRadioButton;
      rbtn_27: TRadioButton;
      rbtn_26: TRadioButton;
      GBX_3: TGroupBox;
      rbtn_31: TRadioButton;
      rbtn_32: TRadioButton;
      rbtn_36: TRadioButton;
      rbtn_35: TRadioButton;
      GBX_5: TGroupBox;
      rbtn_51: TRadioButton;
      rbtn_53: TRadioButton;
      GBX_6: TGroupBox;
      rbtn_61: TRadioButton;
      rbtn_62: TRadioButton;
      GBX_7: TGroupBox;
      rbtn_71: TRadioButton;
      rbtn_38: TRadioButton;
      rbtn_37: TRadioButton;
      rbtn_None2: TRadioButton;
      rbtn_None1: TRadioButton;
      rbtn_None3: TRadioButton;
      rbtn_None5: TRadioButton;
      rbtn_None6: TRadioButton;
      rbtn_None7: TRadioButton;
      LSB_Line: TListBox;
      LSB_Agre: TListBox;
      GBX_8: TGroupBox;
      cbx_1: TCheckBox;
      cbx_2: TCheckBox;
      cbx_3: TCheckBox;
      cbx_None: TCheckBox;
      RadioButton2: TRadioButton;
      Panel3: TPanel;
      Panel4: TPanel;
      Panel5: TPanel;
      Panel7: TPanel;
      Panel8: TPanel;
      Panel9: TPanel;
      Label2: TLabel;
      Label3: TLabel;
      Label5: TLabel;
      rbtn_72: TRadioButton;
      RadioButton6: TRadioButton;
      rbtn_24: TRadioButton;
      rbtn_52: TRadioButton;
      Label4: TLabel;
      RadioButton7: TRadioButton;
      Label6: TLabel;
      RadioButton4: TRadioButton;
      Label1: TLabel;
      Label7: TLabel;
      RadioButton1: TRadioButton;
      rbt13: TRadioButton;
      RadioButton3: TRadioButton;
      Label8: TLabel;
      RadioButton5: TRadioButton;
      procedure BitBtnOKClick(Sender: TObject);
      procedure cbx_1Click(Sender: TObject);
      procedure cbx_NoneClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
   private
      { Private declarations }
      procedure Approval_Setting;
   public
      { Public declarations }
   end;

var
   GC8000S: TGC8000S;

implementation

{$R *.DFM}

uses GeFunc;

procedure TGC8000S.BitBtnOKClick(Sender: TObject);
var
   i: Integer;
begin
   LSB_Line.Items.Clear;
   LSB_Agre.Items.Clear;

   for i := 0 to GC8000S.ComponentCount - 1 do
   begin
      // 해당없음이 아닌 결재라인이 클릭되어있는 경우
      if (Components[i].ClassName = 'TRadioButton') then
      begin
         // 해당없음이 아닌 결재라인이 클릭되어있는 경우
         if (TRadioButton(Components[i]).Checked) and
            (Copy(TRadioButton(Components[i]).Name, 1, 9) <> 'rbtn_None') then
         begin
            LSB_Line.Items.Add(TRadioButton(Components[i]).Caption);
         end
      end
      else if (Components[i].ClassName = 'TCheckBox') then
      begin
         // 해당없음이 아닌 합의라인이 클릭되어있는 경우
         if (TCheckBOX(Components[i]).Checked) and
            (TCheckBOX(Components[i]).Name <> 'cbx_None') then
            LSB_Agre.Items.Add(TCheckBOX(Components[i]).Caption);
      end;
   end; // for
   Approval_Setting;
   Close;
end;

procedure TGC8000S.Approval_Setting;
var
   i: Integer;
   GAINI: TIniFile;
   nTempString: string;
begin
   try
      GAINI := TIniFile.Create('..\cfg\GE.INI');

      st_ApprovalA.Clear;
      st_ApprovalB.Clear;
      
      GaIni.EraseSection('APPROVALA');
      GaIni.EraseSection('APPROVALB');
      if LSB_Line.Items.Count > 0 then
      begin
         GaIni.EraseSection('APPROVALA');
         for i := 0 to LSB_Line.Items.Count - 1 do
         begin
            nTempString := '';
            nTempString := DeleteSpace(LSB_Line.Items.Strings[i]);
            GaIni.WriteString('APPROVALA', nTempString, '');
            st_ApprovalA.Add(nTempString);
         end;
      end;
      if LSB_Agre.Items.Count > 0 then
      begin
         GaIni.EraseSection('APPROVALB');
         for i := 0 to LSB_Agre.Items.Count - 1 do
         begin
            nTempString := '';
            nTempString := DeleteSpace(LSB_Agre.Items.Strings[i]);
            GaIni.WriteString('APPROVALB', nTempString, '');
            st_ApprovalB.Add(nTempString);
         end;
      end;
   finally
      GAINI.Free;
   end;
end;

procedure TGC8000S.cbx_1Click(Sender: TObject);
begin
   if TCheckBox(Sender).Checked then
      cbx_None.Checked := False;
end;

procedure TGC8000S.cbx_NoneClick(Sender: TObject);
begin
   if cbx_None.Checked then
   begin
      cbx_1.Checked := False;
      cbx_2.Checked := False;
      cbx_3.Checked := False;
   end;
end;

procedure TGC8000S.FormShow(Sender: TObject);
var
   i, j: Integer;
begin
   try
      if st_ApprovalA.Count > 0 then
      begin
         for j := 0 to st_ApprovalA.Count - 1 do
         begin
            for i := 0 to ComponentCount - 1 do
            begin
               // 해당없음이 아닌 결재라인이 클릭되어있는 경우
               if (Components[i].ClassName = 'TRadioButton') then
               begin
                  // 해당없음이 아닌 결재라인이 클릭되어있는 경우
                  if DeleteSpace(TRadioButton(Components[i]).Caption) = st_ApprovalA.Strings[j] then
                     TRadioButton(Components[i]).Checked := True;
               end
            end; // for
         end;
      end;
      if st_ApprovalB.Count > 0 then
      begin
         for j := 0 to st_ApprovalB.Count - 1 do
         begin
            for i := 0 to ComponentCount - 1 do
            begin
               // 해당없음이 아닌 결재라인이 클릭되어있는 경우
               if (Components[i].ClassName = 'TCheckBOX') then
               begin
                  // 해당없음이 아닌 결재라인이 클릭되어있는 경우
                  if DeleteSpace(TCheckBOX(Components[i]).Caption) = st_ApprovalB.Strings[j] then
                     TCheckBOX(Components[i]).Checked := True;
               end
            end; // for
         end;
      end;
   finally

   end;
end;

end.

