unit UCount;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, cxGeometry, Vcl.Menus, cxButtons, dxPanel, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxSpinEdit, cxLabel, dxSkinWXI, dxFramedControl, Vcl.StdCtrls;

type
  TFCount = class(TForm)
    dxPanel1: TdxPanel;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    l1: TcxLabel;
    cxSpinEdit1: TcxSpinEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure cxSpinEdit1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FCount: TFCount;

implementation

{$R *.dfm}

procedure TFCount.cxSpinEdit1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = 13 then
    ModalResult := mrOk;
end;

procedure TFCount.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := cafree;
end;

procedure TFCount.FormDestroy(Sender: TObject);
begin
  FCount := nil;
end;

end.

