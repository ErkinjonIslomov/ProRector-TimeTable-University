unit UTeachers;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, cxStyles, cxDataStorage, cxEdit,
  cxNavigator, Data.DB, cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, dxBar, cxClasses, cxGridLevel,
  cxGridCustomView, cxGrid, cxCalc, cxDBLookupComboBox, cxCheckBox, dxSkinWXI, cxCustomData, cxFilter, cxData, dxDateRanges,
  dxScrollbarAnnotations, cxTextEdit, cxDropDownEdit, cxBarEditItem, cxMemo;

type
  TFTeachers = class(TForm)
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
    BWorkTime: TdxBarLargeButton;
    GridID: TcxGridDBColumn;
    GridName: TcxGridDBColumn;
    GridShort: TcxGridDBColumn;
    GridIzoh: TcxGridDBColumn;
    GridKafedraID: TcxGridDBColumn;
    GridDarcha: TcxGridDBColumn;
    GridWorkingHours: TcxGridDBColumn;
    dxBarLargeButton1: TdxBarLargeButton;
    CWeek: TcxBarEditItem;
    BRight: TdxBarButton;
    BLeft: TdxBarButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure BNewClick(Sender: TObject);
    procedure GridCellClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton:
      TMouseButton; AShift: TShiftState; var AHandled: Boolean);
    procedure GridCellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton:
      TMouseButton; AShift: TShiftState; var AHandled: Boolean);
    procedure GridCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure GridKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure GridMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure BDelClick(Sender: TObject);
    procedure BWorkTimeClick(Sender: TObject);
    procedure BExportClick(Sender: TObject);
    procedure BEditClick(Sender: TObject);
    procedure CWeekChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BRightClick(Sender: TObject);
    procedure BLeftClick(Sender: TObject);
    procedure CWeekPropertiesChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FTeachers: TFTeachers;

implementation

uses
  UDM;

{$R *.dfm}

procedure TFTeachers.BDelClick(Sender: TObject);
begin
  Operation.DeleteSelectedRow(DM.QTeachers);
end;

procedure TFTeachers.BEditClick(Sender: TObject);
begin
  Dialog.EditTeacher;
end;

procedure TFTeachers.BExportClick(Sender: TObject);
begin
  Operation.ExportToExcel(cxGrid1);
end;

procedure TFTeachers.BLeftClick(Sender: TObject);
begin
  if CWeek.ItemIndex > 0 then
    CWeek.ItemIndex := CWeek.ItemIndex - 1;
end;

procedure TFTeachers.BNewClick(Sender: TObject);
begin
  Dialog.NewTeacher;
end;

procedure TFTeachers.BRightClick(Sender: TObject);
begin
  if Weeks.count - 1 > CWeek.ItemIndex then
    CWeek.ItemIndex := CWeek.ItemIndex + 1;
end;

procedure TFTeachers.BWorkTimeClick(Sender: TObject);
var
  Res: TBytes;
begin
  DM.QTeachers.CachedUpdates := true;
  DM.QTeachers.Edit;
  Res := DM.QTeachers.FieldByName('WorkingHours').AsBytes;
  iv1 := TEncoding.GetEncoding(1252).GetString(Res);
  if Dialog.WorkingHours(DM.QTeachers.FieldByName('Name').AsString) then begin
    DM.QTeachers.FieldByName('WorkingHours').AsBytes := TEncoding.GetEncoding(1252).GetBytes(iv1);
    DM.TrWrite.StartTransaction;
    try
      DM.QTeachers.Post;
      if DM.QTeachers.ApplyUpdates = 0 then
        DM.QTeachers.CommitUpdates;
      DM.TrWrite.Commit;
      DM.QTeachers.Refresh;
    except
      DM.TrWrite.Rollback;
    end;
  end
  else
    DM.QTeachers.Cancel;
end;

procedure TFTeachers.CWeekChange(Sender: TObject);
begin
  Weeks.index := CWeek.ItemIndex;
  cxGrid1.Invalidate();
end;

procedure TFTeachers.CWeekPropertiesChange(Sender: TObject);
begin
  Weeks.index := CWeek.ItemIndex;
  cxGrid1.Invalidate();
end;

procedure TFTeachers.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
end;

procedure TFTeachers.FormDestroy(Sender: TObject);
begin
  FTeachers := nil;
end;

procedure TFTeachers.FormShow(Sender: TObject);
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

procedure TFTeachers.GridCellClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton:
  TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  if (screen.Cursor = crHandPoint) and (ACellViewInfo.Item.Name = 'GridWorkingHours') then
    BWorkTime.Click;
end;

procedure TFTeachers.GridCellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton:
  TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  BEdit.Click;
end;

procedure TFTeachers.GridCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo:
  TcxGridTableDataCellViewInfo; var ADone: Boolean);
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

procedure TFTeachers.GridKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = 13 then
    BEdit.Click;
end;

procedure TFTeachers.GridMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  col, row: integer;
  rect: TRect;
begin
  DM.GridMouseToCell(Sender, X, Y, col, row, rect);
  screen.Cursor := crDefault;

  if (row >= 0) and (col = 6) then
    if (rect.Left + rect.Width - 30 <= X) and (rect.Left + rect.Width - 4 > X) and (rect.Top + 2 < Y) and (rect.Top + rect.Height
      - 2 > Y) then
      screen.Cursor := crHandPoint;
end;

end.

