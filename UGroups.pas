unit UGroups;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, cxStyles, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxCurrencyEdit,
  cxLabel, dxBar, cxClasses, cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxCalc,
  cxDBLookupComboBox, cxSpinEdit, dxSkinWXI, cxCustomData, cxFilter, cxData, dxDateRanges, dxScrollbarAnnotations, cxDropDownEdit, cxBarEditItem,
  cxTextEdit, cxMemo;

type
  TFGroups = class(TForm)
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
    GridSemester: TcxGridDBColumn;
    GridMajorID: TcxGridDBColumn;
    GridWorkingHours: TcxGridDBColumn;
    GridStudentCount: TcxGridDBColumn;
    BWorkingHours: TdxBarLargeButton;
    CWeek: TcxBarEditItem;
    BLeft: TdxBarButton;
    BRight: TdxBarButton;
    GridShift: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure BNewClick(Sender: TObject);
    procedure GridCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure BEditClick(Sender: TObject);
    procedure BWorkingHoursClick(Sender: TObject);
    procedure GridCellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
      var AHandled: Boolean);
    procedure BDelClick(Sender: TObject);
    procedure GridMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure GridKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure GridCellClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
      var AHandled: Boolean);
    procedure BExportClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BRightClick(Sender: TObject);
    procedure BLeftClick(Sender: TObject);
    procedure CWeekChange(Sender: TObject);
    procedure CWeekPropertiesChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FGroups: TFGroups;

implementation

uses
  UDM, UGroup;

{$R *.dfm}

procedure TFGroups.BDelClick(Sender: TObject);
begin
  Operation.DeleteSelectedRow(DM.QGroups);
end;

procedure TFGroups.BEditClick(Sender: TObject);
begin
  Dialog.EditGroup;
end;

procedure TFGroups.BExportClick(Sender: TObject);
begin
  Operation.ExportToExcel(cxGrid1);
end;

procedure TFGroups.BLeftClick(Sender: TObject);
begin
  if CWeek.ItemIndex > 0 then
    CWeek.ItemIndex := CWeek.ItemIndex - 1;
end;

procedure TFGroups.BNewClick(Sender: TObject);
begin
  Dialog.NewGroup;
end;

procedure TFGroups.BRightClick(Sender: TObject);
begin
  if Weeks.count - 1 > CWeek.ItemIndex then
    CWeek.ItemIndex := CWeek.ItemIndex + 1;
end;

procedure TFGroups.BWorkingHoursClick(Sender: TObject);
var
  Res: TBytes;
begin
  DM.QGroups.CachedUpdates := true;
  DM.QGroups.Edit;
  Res := DM.QGroups.FieldByName('WorkingHours').AsBytes;
  iv1 := TEncoding.GetEncoding(1252).GetString(Res);
  if Dialog.WorkingHours(DM.QGroups.FieldByName('Name').AsString) then begin
    DM.QGroups.FieldByName('WorkingHours').AsBytes := TEncoding.GetEncoding(1252).GetBytes(iv1);
    DM.TrWrite.StartTransaction;
    try
      DM.QGroups.Post;
      if DM.QGroups.ApplyUpdates = 0 then
        DM.QGroups.CommitUpdates;
      DM.TrWrite.Commit;
      DM.QGroups.Refresh;
    except
      DM.TrWrite.Rollback;
    end;
  end
  else
    DM.QGroups.Cancel;
end;

procedure TFGroups.CWeekChange(Sender: TObject);
begin
  Weeks.index := CWeek.ItemIndex;
  cxGrid1.Invalidate();
end;

procedure TFGroups.CWeekPropertiesChange(Sender: TObject);
begin
  Weeks.index := CWeek.ItemIndex;
  cxGrid1.Invalidate();
end;

procedure TFGroups.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
end;

procedure TFGroups.FormDestroy(Sender: TObject);
begin
  FGroups := nil;
end;

procedure TFGroups.FormShow(Sender: TObject);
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

procedure TFGroups.GridCellClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift:
  TShiftState; var AHandled: Boolean);
begin
  if (screen.Cursor = crHandPoint) and (ACellViewInfo.Item.Name = 'GridWorkingHours') then
    BWorkingHours.Click;
end;

procedure TFGroups.GridCellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift:
  TShiftState; var AHandled: Boolean);
begin
  BEdit.Click;
end;

procedure TFGroups.GridCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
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

procedure TFGroups.GridKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = 13 then
    BEditClick(BEdit);
end;

procedure TFGroups.GridMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  col, row: integer;
  rect: TRect;
begin
  DM.GridMouseToCell(Sender, X, Y, col, row, rect);
  screen.Cursor := crDefault;

  if (row >= 0) and (col = 6) then
    if (rect.Left + rect.Width - 30 <= X) and (rect.Left + rect.Width - 4 > X) and (rect.Top + 2 < Y) and (rect.Top + rect.Height - 2 > Y) then
      screen.Cursor := crHandPoint;
end;

end.

