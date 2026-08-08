unit UClassroom;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, cxGeometry, Vcl.Menus, cxContainer, cxEdit, cxSpinEdit, cxDBEdit, cxMaskEdit,
  cxDropDownEdit, cxDBLookupComboBox, cxTextEdit, cxLabel, cxButtons, dxPanel, dxSkinWXI, dxFramedControl, cxLookupEdit, cxDBLookupEdit, Vcl.StdCtrls;

type
  TFClassroom = class(TForm)
    dxPanel1: TdxPanel;
    BOK: TcxButton;
    BNO: TcxButton;
    L1: TcxLabel;
    EName: TcxDBTextEdit;
    L2: TcxLabel;
    CDepartamentID: TcxDBLookupComboBox;
    L3: TcxLabel;
    SRoomCapacity: TcxDBSpinEdit;
    L4: TcxLabel;
    SBuilding: TcxDBSpinEdit;
    BWorkingHours: TcxButton;
    cxButton4: TcxButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure BWorkingHoursClick(Sender: TObject);
    procedure cxButton4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FClassroom: TFClassroom;

implementation

uses
  UDM;

{$R *.dfm}

procedure TFClassroom.BWorkingHoursClick(Sender: TObject);
var
  res: TBytes;
begin
  res := DM.QClassrooms.FieldByName('WorkingHours').AsBytes;
  iv1 := TEncoding.GetEncoding(1252).GetString(res);
  if Dialog.WorkingHours(DM.QClassrooms.FieldByName('Name').AsString) then
    DM.QClassrooms.FieldByName('WorkingHours').AsBytes := TEncoding.GetEncoding(1252).GetBytes(iv1);
end;

procedure TFClassroom.cxButton4Click(Sender: TObject);
begin
  Dialog.NewDepartment;
end;

procedure TFClassroom.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
end;

procedure TFClassroom.FormDestroy(Sender: TObject);
begin
  FClassroom := nil;
end;

end.

