unit UClassType;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, cxGeometry, Vcl.Menus, cxContainer, cxEdit, cxTextEdit, cxDBEdit, cxLabel, cxButtons,
  dxPanel, dxSkinWXI, dxFramedControl, Vcl.StdCtrls;

type
  TFClassType = class(TForm)
    dxPanel1: TdxPanel;
    BOK: TcxButton;
    BCancel: TcxButton;
    L1: TcxLabel;
    EName: TcxDBTextEdit;
    L2: TcxLabel;
    EShort: TcxDBTextEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FClassType: TFClassType;

implementation



{$R *.dfm}

procedure TFClassType.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := TCloseAction.caFree;
end;

procedure TFClassType.FormDestroy(Sender: TObject);
begin
  FClassType := nil;
end;

end.

