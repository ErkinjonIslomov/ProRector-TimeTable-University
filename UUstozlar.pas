unit UUstozlar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, cxStyles, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, dxBar, cxClasses, cxGridLevel, cxGridCustomView, cxGrid, cxCalc, cxDBLookupComboBox,
  cxCheckBox, dxSkinWXI, cxCustomData, cxFilter, cxData, dxDateRanges, dxScrollbarAnnotations;

type
  TFUstozlar = class(TForm)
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
    GridIV: TcxGridDBColumn;
    dxBarLargeButton1: TdxBarLargeButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure BNewClick(Sender: TObject);
    procedure GridCellClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
      var AHandled: Boolean);
    procedure GridCellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
      var AHandled: Boolean);
    procedure GridCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure GridKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure GridMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure BEditClick(Sender: TObject);
    procedure BDelClick(Sender: TObject);
    procedure BWorkTimeClick(Sender: TObject);
    procedure BExportClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FUstozlar: TFUstozlar;

implementation

uses
  UDM, UUstoz;

{$R *.dfm}

procedure TFUstozlar.BDelClick(Sender: TObject);
begin
  Amal.DeleteSelectedRow(DM.FSUstoz);
end;

procedure TFUstozlar.BEditClick(Sender: TObject);
begin
  FUstoz := TFUstoz.Create(application);
  DM.FSUstoz.CachedUpdates := true;
  DM.FSUstoz.Edit;
  if FUstoz.ShowModal = MrOk then begin
    DM.TrWrite.StartTransaction;
    try
      DM.FSUstoz.Post;
      if DM.FSUstoz.ApplyUpdates = 0 then
        DM.FSUstoz.CommitUpdates;
      DM.TrWrite.Commit;
      DM.FSUstoz.Refresh;
    except
      DM.TrWrite.Rollback;
    end;
  end
  else
    DM.FSUstoz.Cancel;
end;

procedure TFUstozlar.BExportClick(Sender: TObject);
begin
  Amal.ExcelgaExport(cxGrid1);
end;

procedure TFUstozlar.BNewClick(Sender: TObject);
begin
  Muloqot.NewUstoz;
end;

procedure TFUstozlar.BWorkTimeClick(Sender: TObject);
begin
  DM.FSUstoz.CachedUpdates := true;
  DM.FSUstoz.Edit;
  iv1 := DM.FSUstoz.FieldByName('IV').AsString;
  if Muloqot.IshVaqt(DM.FSUstoz.FieldByName('Name').AsString) then begin
    DM.FSUstoz.FieldByName('IV').AsString := iv1;
    DM.TrWrite.StartTransaction;
    try
      DM.FSUstoz.Post;
      if DM.FSUstoz.ApplyUpdates = 0 then
        DM.FSUstoz.CommitUpdates;
      DM.TrWrite.Commit;
      DM.FSUstoz.Refresh;
    except
      DM.TrWrite.Rollback;
    end;
  end
  else
    DM.FSUstoz.Cancel;
end;

procedure TFUstozlar.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
end;

procedure TFUstozlar.FormDestroy(Sender: TObject);
begin
  FUstozlar := nil;
end;

procedure TFUstozlar.GridCellClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift:
  TShiftState; var AHandled: Boolean);
begin
  if (screen.Cursor = crHandPoint) and (ACellViewInfo.Item.Caption = 'Ish vaqti') then
    BWorkTime.Click;
end;

procedure TFUstozlar.GridCellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift:
  TShiftState; var AHandled: Boolean);
begin
  BEdit.Click;
end;

procedure TFUstozlar.GridCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  rekt: TRect;
  row, col: integer;
  i, j: integer;
  s: string;
begin
  if AViewInfo.Item.Caption = 'Ish vaqti' then begin
    rekt := AViewInfo.Bounds;
    col := AViewInfo.Item.Index;
    s := AViewInfo.text;
    if Length(s) = 60 then begin
      Chiz.IV(ACanvas.canvas, rekt, s, 4);
      ADone := true;
    end;
  end;
end;

procedure TFUstozlar.GridKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = 13 then
    BEdit.Click;
end;

procedure TFUstozlar.GridMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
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

