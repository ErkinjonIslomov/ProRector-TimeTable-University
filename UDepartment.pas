unit UDepartment;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, cxGeometry, Vcl.Menus, cxButtons, dxPanel, cxContainer, cxEdit, cxLabel, cxTextEdit,
  cxDBEdit, dxSkinWXI, dxFramedControl, Vcl.StdCtrls;

type
  TFDepartment = class(TForm)
    dxPanel1: TdxPanel;
    BOK: TcxButton;
    BCancel: TcxButton;
    L1: TcxLabel;
    EName: TcxDBTextEdit;
    L2: TcxLabel;
    EShort: TcxDBTextEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FDepartment: TFDepartment;

implementation



{$R *.dfm}

end.

