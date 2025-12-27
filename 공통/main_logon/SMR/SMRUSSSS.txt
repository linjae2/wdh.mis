unit SMRUSSSS;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, ExtCtrls;

type
  TSMRFSSSS = class(TForm)
    Edit1: TEdit;
    Edit2: TEdit;
    BitBtnClose: TBitBtn;
    BitBtn1: TBitBtn;
    BitBtn3: TBitBtn;
    PanelSUGA: TPanel;
    PanelENG: TPanel;
    Panel27: TPanel;
    Panel28: TPanel;
    Edit21: TEdit;
    DateTimePicker1: TDateTimePicker;
    BitBtn2: TBitBtn;
    Panel20: TPanel;
    ComboBox12: TComboBox;
    Panel21: TPanel;
    ComboBox13: TComboBox;
    Panel22: TPanel;
    ComboBox14: TComboBox;
    Image1: TImage;
    Image2: TImage;
    Panel1: TPanel;
    PanelMsg: TPanel;
    procedure BitBtnCloseClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure Edit1KeyDown(Sender: TObject; var Key: Word;
              Shift: TShiftState);
    procedure Image1Click(Sender: TObject);
    procedure Image2Click(Sender: TObject);
  private
    procedure StrToCombo(temp_str:string;Sender: TComboBox;pos:integer);
    { Private declarations }
  public
    procedure ClearALL;
    { Public declarations }
  end;

var
  SMRFSSSS: TSMRFSSSS;

implementation

{$R *.DFM}

uses smr_dta_server_c,SMRUCOMM, ComFunc;

procedure TSMRFSSSS.BitBtnCloseClick(Sender: TObject);
begin
    close;
end;

procedure TSMRFSSSS.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
    SMRFSSSS := nil;
end;

procedure TSMRFSSSS.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    release;
end;

procedure TSMRFSSSS.BitBtn2Click(Sender: TObject);
var rows:integer;
var va_suganame: Variant;
var va_sugagrp: Variant;
var va_recdtype: Variant;
var va_inputtyp: Variant;
var va_slipcode: Variant;
var va_meddept1: Variant;
var va_meddept2: Variant;
var va_ordyn: Variant;
var va_formgubn1: Variant;
var va_formgubn2: Variant;
var va_unitqty: Variant;
var va_icdtcode: Variant;
var va_efectcode: Variant;
var va_checkqty: Variant;
var va_abcino: Variant;
var va_dostype: Variant;
var va_drugtype: Variant;
var va_drugkind: Variant;
var va_opinion: Variant;
var va_prexamyn: Variant;
var va_spccode1: Variant;
var va_spccode2: Variant;
var va_unitpri: Variant;
var va_rsvyn: Variant;
var va_firstyn: Variant;
var va_secondyn: Variant;
var va_dentyn: Variant;
var va_appldate: Variant;
var va_count: Variant;
var va_emcyn: Variant;
var va_ctcode:Variant;
var va_seqct: Variant;
var va_slpitmyn: Variant;
var va_sutkflag: Variant;
var va_itemcode: Variant;
begin
    //처방수가존재여부 확인
    rows := suga_select(Edit1.Text,
	     va_suganame   , va_sugagrp  , va_recdtype  ,
	     va_inputtyp   , va_slipcode , va_meddept1  ,
	     va_meddept2   , va_ordyn    , va_formgubn1 ,
	     va_formgubn2  , va_unitqty  , va_icdtcode  ,
	     va_efectcode  , va_checkqty , va_abcino    ,
	     va_dostype    , va_drugtype , va_drugkind  ,
	     va_opinion    , va_prexamyn , va_spccode1  ,
	     va_spccode2   , va_unitpri  , va_rsvyn     ,
         va_firstyn    , va_secondyn , va_dentyn    ,
         va_appldate   , va_emcyn    , va_ctcode    ,
         va_seqct      , va_slpitmyn , va_sutkflag, va_itemcode);

    //화면에 보낸다.
    Edit2.Text      := va_suganame[0];
    Edit21.Text     := va_unitpri[0];
    StrToCombo(va_firstyn[0],ComboBox12,1);
    StrToCombo(va_secondyn[0],ComboBox13,1);
    StrToCombo(va_dentyn[0],ComboBox14,1);
    if va_appldate[0] = '' then DateTimePicker1.Date := Now()
    else DateTimePicker1.Date := StrToDate(va_appldate[0]);

    //수가그룹이 다른경우를 골라낸다.
    if (rows = 1) and (va_sugagrp[0] <> 'MDC') then ClearALL;
end;    


procedure TSMRFSSSS.FormCreate(Sender: TObject);
begin
    //화면을 지운다.
    ClearALL;
end;

//String값을 ComBoBox의 지정위치까지의 값과 비교후 하여 ComboBox를 선택한다.
procedure TSMRFSSSS.StrToCombo(temp_str:string;Sender: TComboBox;pos:integer);
var i:integer;
begin   
    for i := 0 to Sender.Items.Count -1 do
    begin
        if temp_str = copy(Sender.Items[i],1,pos) then
        begin
            Sender.Text := Sender.Items[i];
            exit;  
        end;
    end;
    Sender.Text := '';  
end;


procedure TSMRFSSSS.BitBtn1Click(Sender: TObject);
var rows:integer;
var va_count:Variant;
var v_appldate:string;
var va_suganame,va_sugagrp,va_recdtype,va_inputtyp,va_slipcode,va_meddept1  :Variant;
var va_meddept2,va_ordyn,va_formgubn1,va_formgubn2,va_unitqty,va_icdtcode   :Variant;
var va_efectcode,va_checkqty,va_abcino,va_dostype,va_drugtype,va_drugkind   :Variant;
var va_slpitmyn,va_opinion,va_prexamyn,va_spccode1,va_spccode2,va_unitpri,va_rsvyn:Variant;
var va_sutkflag,va_firstyn,va_secondyn,va_dentyn,va_appldate,va_emcyn,va_ctcode,va_seqct,va_itemcode:Variant; 
begin
    //오늘날짜를 가져온다.
    v_appldate := FormatDateTime('yyyy/mm/dd',DateTimePicker1.Date);
    
    //비어있는 값을 Check한다.
    if ( Edit1.Text = '' ) or 
       ( Edit2.Text = '' ) or
       ( Edit21.Text = '' ) then
    begin
        ShowMessage('누락된 항목을 채워야 합니다!');
        exit;
    end;   

    //현재 존재여부를 가져온다.
    rows := suga_select(Edit1.Text,
                va_suganame  , va_sugagrp   , va_recdtype  , va_inputtyp   , 
                va_slipcode  , va_meddept1  , va_meddept2  , va_ordyn      , 
                va_formgubn1 , va_formgubn2 , va_unitqty   , va_icdtcode   ,
	            va_efectcode , va_checkqty  , va_abcino    , va_dostype    , 
                va_drugtype  , va_drugkind  , va_opinion   , va_prexamyn   , 
                va_spccode1  , va_spccode2  , va_unitpri   , va_rsvyn      ,
                va_firstyn   , va_secondyn  , va_dentyn    , va_appldate   , 
                va_emcyn     , va_ctcode    , va_seqct     , va_slpitmyn   , 
                va_sutkflag  , va_itemcode  );
    
    if IsRpcError('suga_select',rows) then Exit;

    //없으면 입력,있으면 수정한다.
    if  rows < 0 then Exit
    else if  rows = 0 then
    begin
        rows := suga_insert(
                Edit1.Text , 
                Edit2.Text ,
                'MDC','','',
                '','','','N',
                '','','','' ,
                '','','','' ,
                '','','','' ,'','',
                Edit21.Text,'', 
                'Y',
                'Y',
                'Y',
                v_appldate);                       
        if IsRpcError('suga_insert',rows) then Exit;
    end 
    else
    begin
        rows := suga_update(
                Edit2.Text ,
                'MDC','','',
                '','','','N',
                '','','','' ,
                '','','','' ,
                '','','','','','',
                Edit21.Text,'', 
                'Y',//copy(ComboBox12.Text,1,1),
                'Y',//copy(ComboBox13.Text,1,1),
                'Y',//copy(ComboBox14.Text,1,1),
                v_appldate,Edit1.Text);                       
        if IsRpcError('suga_update',rows) then Exit;
    end;                 

    if rows = 1 then ShowMessage('정상적으로 처리되었습니다.')
end;  


procedure TSMRFSSSS.BitBtn3Click(Sender: TObject);
var rows :integer;
begin
    rows := suga_delete(Edit1.Text);
    if rows > 0 then ShowMessage('정상적으로 처리되었습니다.')
    else if rows = 0 then ShowMessage('존재하지 않는 코드입니다.') 
    else ShowMessage('시스템에 문제가 있습니다.'); 
end;

procedure TSMRFSSSS.Edit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
    if key = 13 then  BitBtn2Click(Sender);
end;


procedure TSMRFSSSS.ClearALL;
begin
    //화면을 지운다.
    Edit2.Text  := '';
    Edit21.Text := '';
    //ComboBox12.Text := '';
    //ComboBox13.Text := '';
    //ComboBox14.Text := '';
    DateTimePicker1.Date := Now();
end;

procedure TSMRFSSSS.Image1Click(Sender: TObject);
var rows ,rows1     : integer;
var va_sugacode     : Variant;
begin

    PanelMsg.Caption := '';
    rows := suga_before(Edit1.Text,va_sugacode);
    if va_sugacode[0] = '' then
    begin
        rows1 := suga_last(va_sugacode);
        if IsRpcError('suga_last',rows1) then Exit;
        if rows1 < 0 then 
        begin
            PanelMsg.Caption := '더이상 자료가 없읍니다';
            exit;
        end;
    end;

    Edit1.Text := va_sugacode[0];    
    ClearALL;

    BitBtn2Click(Sender);
end;
    
procedure TSMRFSSSS.Image2Click(Sender: TObject);
var rows,rows1  :integer;
var va_sugacode : Variant;
begin
    PanelMsg.Caption := '';
    rows := suga_after(Edit1.Text,va_sugacode);

    if va_sugacode[0] = '' then
    begin
        rows1 := suga_first(va_sugacode);
        if IsRpcError('suga_first',rows1) then Exit;
        if rows1 < 0 then 
        begin
            PanelMsg.Caption := '더이상 자료가 없읍니다';
            exit;
        end;
    end;

    Edit1.Text := va_sugacode[0];    
    ClearALL;
    BitBtn2Click(Sender);//조회버튼    
end;
    

end.




