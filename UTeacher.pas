unit UTeacher;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, cxGeometry, Vcl.Menus, cxContainer, cxEdit, cxCheckBox, cxDBEdit, cxMaskEdit,
  cxDropDownEdit, cxDBLookupComboBox, cxTextEdit, cxLabel, cxButtons, dxPanel, dxSkinWXI, dxFramedControl, cxLookupEdit, cxDBLookupEdit, Vcl.StdCtrls;

type
  TFTeacher = class(TForm)
    dxPanel1: TdxPanel;
    BOK: TcxButton;
    BCancel: TcxButton;
    L1: TcxLabel;
    EName: TcxDBTextEdit;
    L4: TcxLabel;
    CDepartament: TcxDBLookupComboBox;
    BWorkingHours: TcxButton;
    cxButton4: TcxButton;
    L2: TcxLabel;
    EShort: TcxDBTextEdit;
    L3: TcxLabel;
    ENote: TcxDBTextEdit;
    CFreePeriod: TcxDBCheckBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure cxButton4Click(Sender: TObject);
    procedure BWorkingHoursClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FTeacher: TFTeacher;

implementation

uses
  UDM;

{$R *.dfm}

procedure TFTeacher.BWorkingHoursClick(Sender: TObject);
var
  res: TBytes;
begin
  res := DM.QTeachers.FieldByName('WorkingHours').AsBytes;
  iv1 := TEncoding.GetEncoding(1252).GetString(res);
  if Dialog.WorkingHours(DM.QTeachers.FieldByName('Name').AsString) then
    DM.QTeachers.FieldByName('WorkingHours').AsBytes := TEncoding.GetEncoding(1252).GetBytes(iv1);
end;

procedure TFTeacher.cxButton4Click(Sender: TObject);
begin
  Dialog.NewDepartment;
end;

procedure TFTeacher.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TFTeacher.FormDestroy(Sender: TObject);
begin
  FTeacher := nil;
end;

end.

