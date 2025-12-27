unit Road;

interface

uses
  Windows , Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms ,
  Dialogs , xmldom  , XMLIntf , msxmldom, XMLDoc , BaseGrid, AdvGrid , AdvObj,
  AdvCGrid, StdCtrls, ExtCtrls, Grids   , HTTPApp,
  IdBaseComponent, IdComponent,IdTCPConnection, IdTCPClient, IdHTTP;

type
  TRoadU = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    btnFind: TButton;
    btnClose: TButton;
    rdgAddr: TRadioGroup;
    btnClipBoardCopy: TButton;
    edtAddr: TEdit;
    gdResult: TAdvColumnGrid;
    idHttp: TIdHTTP;
    XMLDocument: TXMLDocument;
    procedure btnFindClick(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure btnClipBoardCopyClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure gdResultDblClick(Sender: TObject);
    procedure edtAddrKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  RoadU: TRoadU;

implementation

uses GA1000T;

{$R *.dfm}

procedure TRoadU.btnFindClick(Sender: TObject);
var
    Code, Url, SearchWord, FindKeyWord,sUrl: string ;
    Data, DResult: TStringStream;
    OuterRoot, EntryNode: IXmlNode;
    i, j: Integer;
begin
    if Trim(edtAddr.Text) ='' then
    begin
        ShowMessage('검색할 구주소를 입력하십시오..');
        edtAddr.SetFocus;
        Exit;
    end;

    if rdgAddr.ItemIndex = 0 then
        FindKeyWord := 'roadAddr'
    else
        FindKeyWord := 'roadAddrPart1';

    DResult := TStringStream.Create('');

    try
        Screen.Cursor := crHourGlass;
        idHttp.Request.ContentType := 'application/json';

        //원소스Code :=  TNetEncoding.URL.Encode('발급받은 인증키를 입력하십시오...');
        //원소스SearchWord := TNetEncoding.URL.Encode(edtAddr.Text);
        //code  :='TESTJUSOGOKR';
        code  :='U01TX0FVVEgyMDE3MDYxNjE2MTUyNjIxOTI0' ;
        SearchWord := HttpEncode(UTF8Encode(edtAddr.text));
        Url:= 'http://www.juso.go.kr/addrlink/addrLinkApi.do';
        //IdHttp.Get(Url + '?confmKey=' + Code + '&keyword=' + SearchWord, DResult);
        IdHttp.Get(Url + '?currentPage='+ '1'+'&countPerPage='+'100'+'&keyword='+SearchWord +'&confmKey='+code, DResult);


         sUrl := Url + '?currentPage='+ '1'+'&countPerPage='+'100'+'&keyword='+SearchWord +'&confmKey='+code ;

        XMLDocument.LoadFromStream(DResult);
        XMLDocument.Active:=True;

        OuterRoot := XMLDocument.DocumentElement;
        if OuterRoot.ChildNodes.Count <= 1 then
        begin
            gdResult.ClearRows(gdResult.FixedRows, 1);
            gdResult.RowCount := 2;

            btnClipBoardCopy.Enabled := False;
            ShowMessage('해당하는 도로명 주소를 찾을 수가 없습니다...');
            edtAddr.SetFocus;
            Exit;
        end;

        with gdResult do
        begin
            RowCount := OuterRoot.ChildNodes.Count;
            ClearRows(FixedRows, RowCount - FixedRows);
            AutoNumberCol(0);
        end;

        for i := 0 to OuterRoot.ChildNodes.Count -1 do
        begin
            if OuterRoot.ChildNodes[i].NodeName = 'juso' then
            begin
                EntryNode := OuterRoot.ChildNodes[i];

                if EntryNode.ChildNodes.Count > 0 then
                begin
                    for j := 0 to EntryNode.ChildNodes.Count -1 do
                    begin
                        if EntryNode.ChildNodes[j].NodeName = 'zipNo' then
                            gdResult.Cells[1, i] := EntryNode.ChildNodes[j].Text
                        else if EntryNode.ChildNodes[j].NodeName = FindKeyWord then
                            gdResult.Cells[2, i] := EntryNode.ChildNodes[j].Text
                        else if EntryNode.ChildNodes[j].NodeName = 'jibunAddr' then
                            gdResult.Cells[3, i] := EntryNode.ChildNodes[j].Text
                        else if EntryNode.ChildNodes[j].NodeName = 'siNm' then
                            gdResult.Cells[4, i] := EntryNode.ChildNodes[j].Text
                        else if EntryNode.ChildNodes[j].NodeName = 'sggNm' then
                            gdResult.Cells[5, i] := EntryNode.ChildNodes[j].Text;
                    end;
                end
            end;
            gdResult.SetFocus;
            btnClipBoardCopy.Enabled := True;
        end;
    finally
        DResult.Free;
        Screen.Cursor := crDefault;
    end;
end;

procedure TRoadU.btnCloseClick(Sender: TObject);
begin
 Close;
end;

procedure TRoadU.btnClipBoardCopyClick(Sender: TObject);
begin
      if gdResult.Cells[2,gdResult.row] <> '' then begin
        GA1000S.ed_ADDR_ZIP.text   := gdResult.Cells[1,gdResult.row];
        GA1000S.dbed_ADDR_ZIP.text := gdResult.Cells[1,gdResult.row];
        GA1000S.ed_juso.text       := gdResult.Cells[2,gdResult.row];
        Close;
     end;

end;

procedure TRoadU.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     edtAddr.Text:= '';

     gdResult.Clear;
     gdResult.RowCount := 2;
end;

procedure TRoadU.gdResultDblClick(Sender: TObject);
begin
 btnClipBoardCopyClick(sender);
end;

procedure TRoadU.edtAddrKeyPress(Sender: TObject; var Key: Char);
begin
    if Key = #13 then
    begin
        btnFindClick(nil);
        Key := #0;
    end;
end;

end.


