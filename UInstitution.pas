unit UInstitution;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxSkinsCore,
  cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxControls, cxContainer, cxEdit, cxTextEdit, cxLabel, dxSkinWXI, Vcl.ExtCtrls,
  cxDBEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, Vcl.StdCtrls, cxButtons, Data.db;

type
  TFInstitution = class(TForm)
    L1: TcxLabel;
    GridPanel1: TGridPanel;
    pnl1: TPanel;
    E1: TcxDBTextEdit;
    L2: TcxLabel;
    D1: TcxDBDateEdit;
    E2: TcxDBTextEdit;
    l3: TcxLabel;
    L4: TcxLabel;
    D2: TcxDBDateEdit;
    cxButton1: TcxButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FInstitution: TFInstitution;

implementation

uses
  UDM;

{$R *.dfm}

procedure TFInstitution.cxButton1Click(Sender: TObject);
begin
  with dm.FSInstitution do begin
    // 1) Maʼlumotlar ochilganini tekshiring
    if not Active then
      Open;

    // 2) Jadval bo‘sh yoki yo‘qligini aniqlang
    if IsEmpty then
      Append    // bo‘sh bo‘lsa — yangi qator
    else
      Edit;     // mavjud bo‘lsa — o‘sha qatorni tahrirlash

    // 4) O‘zgartirishni saqlang
    Post;
    ApplyUpdates(0);
    Close;
    Open();
  end;
  Calculate.Week;
end;

procedure TFInstitution.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := Cafree;
end;

procedure TFInstitution.FormDestroy(Sender: TObject);
begin
  FInstitution := nil;
end;

end.

