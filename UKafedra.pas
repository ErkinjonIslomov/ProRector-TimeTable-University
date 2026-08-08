unit UKafedra;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, cxGeometry, Vcl.Menus, cxButtons, dxPanel, cxContainer, cxEdit, cxLabel, cxTextEdit,
  cxDBEdit, dxSkinWXI, dxFramedControl, Vcl.StdCtrls;

type
  TFKafedra = class(TForm)
    dxPanel1: TdxPanel;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    cxLabel1: TcxLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    cxDBTextEdit2: TcxDBTextEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FKafedra: TFKafedra;

implementation



{$R *.dfm}

end.

