unit UUstoz;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, cxGeometry, Vcl.Menus, cxContainer, cxEdit, cxCheckBox, cxDBEdit, cxMaskEdit,
  cxDropDownEdit, cxDBLookupComboBox, cxTextEdit, cxLabel, cxButtons, dxPanel, dxSkinWXI, dxFramedControl, cxLookupEdit, cxDBLookupEdit, Vcl.StdCtrls;

type
  TFUstoz = class(TForm)
    dxPanel1: TdxPanel;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    cxLabel1: TcxLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    CYunalish: TcxDBLookupComboBox;
    cxButton3: TcxButton;
    cxButton4: TcxButton;
    cxLabel5: TcxLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    cxLabel6: TcxLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBCheckBox1: TcxDBCheckBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure cxButton4Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FUstoz: TFUstoz;

implementation

uses
  UDM;

{$R *.dfm}

procedure TFUstoz.cxButton3Click(Sender: TObject);
begin
  iv1 := DM.FSUstoz.FieldByName('IV').AsString;
  if Muloqot.IshVaqt(DM.FSUstoz.FieldByName('Name').AsString) then
    DM.FSUstoz.FieldByName('IV').AsString := iv1;
end;

procedure TFUstoz.cxButton4Click(Sender: TObject);
begin
  Muloqot.NewKafedra;
end;

procedure TFUstoz.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TFUstoz.FormDestroy(Sender: TObject);
begin
  FUstoz := nil;
end;

end.

