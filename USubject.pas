unit USubject;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls,
  Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore,
  cxGeometry, Vcl.Menus,
  cxContainer, cxEdit, cxTextEdit, cxDBEdit, cxLabel, cxButtons, dxPanel, dxCore, cxMaskEdit,
  cxDropDownEdit, dxColorEdit, dxDBColorEdit, dxSkinWXI, dxFramedControl, Vcl.StdCtrls;

type
  TFSubject = class(TForm)
    dxPanel1: TdxPanel;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    cxLabel1: TcxLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    dxDBColorEdit1: TdxDBColorEdit;
    BColor: TcxButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure BColorClick(Sender: TObject);
    procedure cxDBTextEdit1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FSubject: TFSubject;

implementation

uses
  UDM;

{$R *.dfm}

procedure TFSubject.BColorClick(Sender: TObject);
begin
  DM.QSubjects.FieldByName('Color').AsInteger := rgb(Random(125) + 125, Random(125) + 125, Random(125) + 125);
end;

procedure TFSubject.cxDBTextEdit1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = 13 then
    ModalResult := mrOk;
end;

procedure TFSubject.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
end;

procedure TFSubject.FormDestroy(Sender: TObject);
begin
  FSubject := nil;
end;

end.

