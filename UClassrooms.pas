unit UClassrooms;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, cxStyles, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxCurrencyEdit,
  dxBar, cxClasses, cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxSpinEdit, cxDBLookupComboBox,
  cxCalc, dxSkinWXI, cxCustomData, cxFilter, cxData, dxDateRanges, dxScrollbarAnnotations, cxTextEdit, cxDropDownEdit, cxBarEditItem, cxMemo;

type
  TFClassrooms = class(TForm)
    cxGrid1: TcxGrid;
    Grid: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    dxBarManager1: TdxBarManager;
    dxBarManager1Bar1: TdxBar;
    BNew: TdxBarLargeButton;
    BAdd: TdxBarLargeButton;
    BPaste: TdxBarLargeButton;
    BEdit: TdxBarLargeButton;
    BDel: TdxBarLargeButton;
    BExport: TdxBarLargeButton;
    GridID: TcxGridDBColumn;
    GridName: TcxGridDBColumn;
    GridRoomCapacity: TcxGridDBColumn;
    GridDepartmentID: TcxGridDBColumn;
    GridWorkingHours: TcxGridDBColumn;
    GridBuilding: TcxGridDBColumn;
    BWorkTime: TdxBarLargeButton;
    CWeek: TcxBarEditItem;
    BLeft: TdxBarButton;
    BRight: TdxBarButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure GridCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure GridKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure GridMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure GridCellClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
      var AHandled: Boolean);
    procedure BWorkTimeClick(Sender: TObject);
    procedure GridCellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
      var AHandled: Boolean);
    procedure BNewClick(Sender: TObject);
    procedure BDelClick(Sender: TObject);
    procedure BExportClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BRightClick(Sender: TObject);
    procedure BLeftClick(Sender: TObject);
    procedure CWeekChange(Sender: TObject);
    procedure BEditClick(Sender: TObject);
    procedure CWeekPropertiesChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FClassrooms: TFClassrooms;

implementation

uses
  UDM, UClassroom;

{$R *.dfm}

procedure TFClassrooms.BDelClick(Sender: TObject);
begin
  Operation.DeleteSelectedRow(DM.QGroups);
end;

procedure TFClassrooms.BEditClick(Sender: TObject);
begin
  Dialog.EditClassroom;
end;

procedure TFClassrooms.BExportClick(Sender: TObject);
begin
  Operation.ExportToExcel(cxGrid1);
end;

procedure TFClassrooms.BLeftClick(Sender: TObject);
begin
  if CWeek.ItemIndex > 0 then
    CWeek.ItemIndex := CWeek.ItemIndex - 1;
end;

procedure TFClassrooms.BNewClick(Sender: TObject);
begin
  Dialog.NewClassroom;
end;

procedure TFClassrooms.BRightClick(Sender: TObject);
begin
  if Weeks.count - 1 > CWeek.ItemIndex then
    CWeek.ItemIndex := CWeek.ItemIndex + 1;
end;

procedure TFClassrooms.BWorkTimeClick(Sender: TObject);
var
  Res: TBytes;
begin
  DM.QClassrooms.CachedUpdates := true;
  DM.QClassrooms.Edit;
  Res := DM.QClassrooms.FieldByName('WorkingHours').AsBytes;
  iv1 := TEncoding.GetEncoding(1252).GetString(Res);
  if Dialog.WorkingHours(DM.QClassrooms.FieldByName('Name').AsString) then begin
    DM.QClassrooms.FieldByName('WorkingHours').AsBytes := TEncoding.GetEncoding(1252).GetBytes(iv1);
    DM.TrWrite.StartTransaction;
    try
      DM.QClassrooms.Post;
      if DM.QClassrooms.ApplyUpdates = 0 then
        DM.QClassrooms.CommitUpdates;
      DM.TrWrite.Commit;
      DM.QClassrooms.Refresh;
    except
      DM.TrWrite.Rollback;
    end;
  end
  else
    DM.QClassrooms.Cancel;
end;

procedure TFClassrooms.CWeekChange(Sender: TObject);
begin
  Weeks.index := CWeek.ItemIndex;
  cxGrid1.Invalidate();
end;

procedure TFClassrooms.CWeekPropertiesChange(Sender: TObject);
begin
  Weeks.index := CWeek.ItemIndex;
  cxGrid1.Invalidate();
end;

procedure TFClassrooms.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
end;

procedure TFClassrooms.FormDestroy(Sender: TObject);
begin
  FClassrooms := nil;
end;

procedure TFClassrooms.FormShow(Sender: TObject);
var
  i: Integer;
begin
  with TcxComboBoxProperties(CWeek.Properties) do begin
    items.clear;
    for i := 0 to Weeks.count - 1 do
      Items.Append(weeks.Week[i].ToString + '   [' + (i + 1).ToString + ']');
    CWeek.ItemIndex := Weeks.index;
  end;
end;

procedure TFClassrooms.GridCellClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift:
  TShiftState; var AHandled: Boolean);
begin
  if (screen.Cursor = crHandPoint) and (ACellViewInfo.Item.Name = 'GridWorkingHours') then
    BWorkTime.Click;
end;

procedure TFClassrooms.GridCellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift:
  TShiftState; var AHandled: Boolean);
begin
  BEdit.Click;
end;

procedure TFClassrooms.GridCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  rekt: TRect;
  s, s1, s2: string;
begin
  if AViewInfo.Item.Name = 'GridWorkingHours' then begin
    rekt := AViewInfo.Bounds;
    s := AViewInfo.GridRecord.DisplayTexts[AViewInfo.Item.Index];
    s1 := Copy(s, Weeks.index * 6 + 1, 6);
    s2 := Calculate.OltiToBin(s1);
    if Length(s2) = 48 then begin
      Draw.WH(ACanvas.Canvas, rekt, s2, 1);
      ADone := True;
    end;
  end;
end;

procedure TFClassrooms.GridKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = 13 then
    BEditClick(BEdit);
end;

procedure TFClassrooms.GridMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  col, row: integer;
  rect: TRect;
begin
  DM.GridMouseToCell(Sender, X, Y, col, row, rect);
  screen.Cursor := crDefault;

  if (row >= 0) and (col = 5) then
    if (rect.Left + rect.Width - 30 <= X) and (rect.Left + rect.Width - 4 > X) and (rect.Top + 2 < Y) and (rect.Top + rect.Height - 2 > Y) then
      screen.Cursor := crHandPoint;
end;

end.

