unit UHabar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, cxGeometry, Vcl.Menus, cxContainer, cxEdit, cxLabel, dxGDIPlusClasses, cxImage,
  cxButtons, dxPanel, dxSkinWXI, dxFramedControl, Vcl.StdCtrls;

type
  TFHabar = class(TForm)
    dxPanel1: TdxPanel;
    cxButton1: TcxButton;
    cxImage1: TcxImage;
    LMatn: TcxLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FHabar: TFHabar;

implementation

{$R *.dfm}

procedure TFHabar.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := cafree;
end;

procedure TFHabar.FormDestroy(Sender: TObject);
begin
  FHabar := nil;
end;

end.

