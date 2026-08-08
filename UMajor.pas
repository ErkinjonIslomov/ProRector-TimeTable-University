unit UMajor;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, cxGeometry, Vcl.Menus, cxContainer, cxEdit, cxTextEdit, cxDBEdit, cxLabel, cxButtons,
  dxPanel, dxSkinWXI, dxFramedControl, Vcl.StdCtrls;

type
  TFMajor = class(TForm)
    dxPanel1: TdxPanel;
    BOK: TcxButton;
    BCancel: TcxButton;
    cxLabel1: TcxLabel;
    EName: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    EShort: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    EShifr: TcxDBTextEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FMajor: TFMajor;

implementation



{$R *.dfm}

procedure TFMajor.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := cafree;
end;

procedure TFMajor.FormDestroy(Sender: TObject);
begin
  FMajor := nil;
end;

end.

