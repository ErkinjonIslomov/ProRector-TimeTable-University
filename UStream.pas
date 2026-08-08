unit UStream;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, cxGeometry, Vcl.Menus, cxButtons, dxPanel, cxContainer, cxEdit, cxTextEdit, cxDBEdit,
  cxLabel, cxMaskEdit, cxDropDownEdit, cxDBLookupComboBox, cxSpinEdit, dxSkinWXI, dxFramedControl, cxLookupEdit, cxDBLookupEdit, Vcl.StdCtrls,
  cxCheckBox, cxCheckComboBox;

type
  TFStream = class(TForm)
    dxPanel1: TdxPanel;
    BOK: TcxButton;
    BNO: TcxButton;
    L1: TcxLabel;
    cxLabel1: TcxLabel;
    CGroups: TcxCheckComboBox;
    EName: TcxDBTextEdit;
    procedure FormDestroy(Sender: TObject);
    procedure BAddMajorClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FStream: TFStream;

implementation

uses
  UDM;

{$R *.dfm}

procedure TFStream.BAddMajorClick(Sender: TObject);
begin
  Dialog.NewMajor;
end;

procedure TFStream.FormDestroy(Sender: TObject);
begin
  FStream := nil;
end;

end.

