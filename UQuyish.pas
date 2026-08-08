unit UQuyish;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxCheckBox,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, cxContainer, cxEdit, cxCheckListBox, cxGeometry, Vcl.Menus, cxLabel,
  cxButtons, dxPanel, Clipbrd, dxSkinWXI, dxFramedControl, Vcl.StdCtrls, cxCustomListBox;

type
  TFQuyish = class(TForm)
    C1: TcxCheckListBox;
    dxPanel1: TdxPanel;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FQuyish: TFQuyish;

implementation

{$R *.dfm}

procedure TFQuyish.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := cafree;
end;

procedure TFQuyish.FormDestroy(Sender: TObject);
begin
  FQuyish := nil;
end;

procedure TFQuyish.FormShow(Sender: TObject);
var
  s, s2: string;
  i: Integer;
begin
  c1.Items.Clear;
  s := clipboard.AsText;
  for i := Low(s) to High(s) do
    if s[i] = chr(13) then begin
      if s2 <> '' then begin
        s2 := TrimLeft(s2);
        with c1.Items.Add do begin
          Text := s2;
          Checked := true;
        end;
        s2 := '';
      end
    end
    else
      s2 := s2 + s[i];
  if s2 <> '' then begin
    s2 := TrimLeft(s2);
    with c1.Items.Add do begin
      Text := s2;
      Checked := true;
    end;
  end;
end;

end.

