unit UWorkload;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinWXI, cxGeometry,
  dxFramedControl, Vcl.Menus, Vcl.StdCtrls, cxButtons, dxPanel;

type
  TFWorkload = class(TForm)
    dxPanel1: TdxPanel;
    BOK: TcxButton;
    BCancel: TcxButton;
    cxButton1: TcxButton;
    procedure cxButton1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FWorkload: TFWorkload;

implementation

uses
  UDM;

{$R *.dfm}

procedure TFWorkload.cxButton1Click(Sender: TObject);
var
  NamedItem: TNamedItem;
begin
  ListNamedItem.Clear;
  DM.QGroups.First;
  for var i := 1 to DM.QGroups.RecordCount do begin
    NamedItem.Name := DM.QGroups.FieldByName('name').AsString;
    NamedItem.Short := DM.QGroups.FieldByName('Name').AsString;
    NamedItem.ID := DM.QGroups.FieldByName('ID').AsInteger;
    ListNamedItem.Add(NamedItem);
    DM.QGroups.Next;
  end;

  dialog.SelectedNamedItems;
end;

end.
