unit UGroup;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, cxGeometry, Vcl.Menus, cxButtons, dxPanel, cxContainer, cxEdit, cxTextEdit, cxDBEdit,
  cxLabel, cxMaskEdit, cxDropDownEdit, cxDBLookupComboBox, cxSpinEdit, dxSkinWXI, dxFramedControl, cxLookupEdit, cxDBLookupEdit, Vcl.StdCtrls;

type
  TFGroup = class(TForm)
    dxPanel1: TdxPanel;
    BOK: TcxButton;
    BNO: TcxButton;
    L1: TcxLabel;
    EName: TcxDBTextEdit;
    L2: TcxLabel;
    CMajor: TcxDBLookupComboBox;
    L3: TcxLabel;
    SSemester: TcxDBSpinEdit;
    L5: TcxLabel;
    SStudentCount: TcxDBSpinEdit;
    BWorkingHours: TcxButton;
    BAddMajor: TcxButton;
    SShift: TcxDBSpinEdit;
    L4: TcxLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure BWorkingHoursClick(Sender: TObject);
    procedure BOKClick(Sender: TObject);
    procedure BAddMajorClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FGroup: TFGroup;

implementation

uses
  UDM;

{$R *.dfm}

procedure TFGroup.BOKClick(Sender: TObject);
begin
  if not (DM.QGroups.FieldByName('MajorID').AsInteger > 0) then begin
    Dialog.Alert('Mutaxassislik tanlanmadi!');
    ModalResult := mrNone;
  end;

end;

procedure TFGroup.BWorkingHoursClick(Sender: TObject);
var
  res: TBytes;
begin
  res := DM.QGroups.FieldByName('WorkingHours').AsBytes;
  iv1 := TEncoding.GetEncoding(1252).GetString(res);
  if Dialog.WorkingHours(DM.QGroups.FieldByName('Name').AsString) then
    DM.QGroups.FieldByName('WorkingHours').AsBytes := TEncoding.GetEncoding(1252).GetBytes(iv1);
end;

procedure TFGroup.BAddMajorClick(Sender: TObject);
begin
  Dialog.NewMajor;
end;

procedure TFGroup.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := cafree;
end;

procedure TFGroup.FormDestroy(Sender: TObject);
begin
  FGroup := nil;
end;

end.

