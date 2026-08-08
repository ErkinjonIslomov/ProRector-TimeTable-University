unit UMaylimi;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, cxGeometry, cxContainer, cxEdit, cxLabel, dxGDIPlusClasses, cxImage, dxPanel,
  Vcl.Menus, cxButtons, dxSkinWXI, dxFramedControl, Vcl.StdCtrls;

type
  TFMaylimi = class(TForm)
    dxPanel1: TdxPanel;
    cxImage1: TcxImage;
    LMatn: TcxLabel;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FMaylimi: TFMaylimi;

implementation

{$R *.dfm}

procedure TFMaylimi.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := cafree;
end;

procedure TFMaylimi.FormDestroy(Sender: TObject);
begin
  FMaylimi := nil;
end;

end.

