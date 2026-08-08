unit UDarsTuri;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, cxGeometry, Vcl.Menus, cxContainer, cxEdit, cxTextEdit, cxDBEdit, cxLabel, cxButtons,
  dxPanel, dxSkinWXI, dxFramedControl, Vcl.StdCtrls;

type
  TFDarsTuri = class(TForm)
    dxPanel1: TdxPanel;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    cxLabel1: TcxLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FDarsTuri: TFDarsTuri;

implementation



{$R *.dfm}

procedure TFDarsTuri.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := TCloseAction.caFree;
end;

procedure TFDarsTuri.FormDestroy(Sender: TObject);
begin
  FDarsTuri := nil;
end;

end.

