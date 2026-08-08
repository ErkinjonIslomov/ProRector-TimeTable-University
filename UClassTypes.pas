unit UClassTypes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, cxStyles, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxCurrencyEdit,
  cxLabel, dxBar, cxClasses, cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, dxSkinWXI, cxCustomData,
  cxFilter, cxData, dxDateRanges, dxScrollbarAnnotations;

type
  TFClassTypes = class(TForm)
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
    GridShort: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure BNewClick(Sender: TObject);
    procedure BEditClick(Sender: TObject);
    procedure BDelClick(Sender: TObject);
    procedure BPasteClick(Sender: TObject);
    procedure BAddClick(Sender: TObject);
    procedure GridCellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
      var AHandled: Boolean);
    procedure BExportClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FClassTypes: TFClassTypes;

implementation

uses
  UDM, UClassType;

{$R *.dfm}

procedure TFClassTypes.BAddClick(Sender: TObject);
begin
  if Dialog.Count('Dars turlari soni:') then begin
    try
      DM.TrWrite.StartTransaction;
      for var i := 1 to SelectedAmount do begin
        DM.Qsql.SQL.Clear;
        DM.Qsql.SQL.Append('insert into ClassTypes(name, short)');
        DM.Qsql.SQL.Append('values(:name, :short)');
        DM.Qsql.ParamByName('name').AsString := 'Dars turi ¹ ' + i.ToString;
        DM.Qsql.ParamByName('short').AsString := i.ToString + '-dars turi';
        DM.Qsql.ExecSQL;
      end;
    finally
      DM.TrWrite.Commit;
    end;
    DM.QClassTypes.Refresh;
  end;
end;

procedure TFClassTypes.BDelClick(Sender: TObject);
begin
  Operation.DeleteSelectedRow(DM.QClassTypes);
end;

procedure TFClassTypes.BEditClick(Sender: TObject);
begin
  FClassType := TFClassType.Create(application);
  DM.QClassTypes.CachedUpdates := true;
  DM.QClassTypes.Edit;
  if FClassType.ShowModal = MrOk then begin
    DM.TrWrite.StartTransaction;
    try
      DM.QClassTypes.Post;
      if DM.QClassTypes.ApplyUpdates = 0 then
        DM.QClassTypes.CommitUpdates;
      DM.TrWrite.Commit;
      DM.QClassTypes.Refresh;
    except
      DM.TrWrite.Rollback;
    end;
  end
  else
    DM.QClassTypes.Cancel;
end;

procedure TFClassTypes.BExportClick(Sender: TObject);
begin
  Operation.ExportToExcel(cxGrid1);
end;

procedure TFClassTypes.BNewClick(Sender: TObject);
begin
  Dialog.NewClassType;
end;

procedure TFClassTypes.BPasteClick(Sender: TObject);
begin
  if Dialog.Bufer then begin
    try
      DM.TrWrite.StartTransaction;
      for var i := 0 to BuferList.Count - 1 do begin
        DM.Qsql.SQL.Clear;
        DM.Qsql.SQL.Append('insert into ClassTypes(name, short)');
        DM.Qsql.SQL.Append('values(:name, :short)');
        DM.Qsql.ParamByName('name').AsString := BuferList.Strings[i];
        DM.Qsql.ParamByName('short').AsString := BuferList.Strings[i];
        DM.Qsql.ExecSQL;
      end;
    finally
      DM.TrWrite.Commit;
    end;
    DM.QClassTypes.Refresh;
  end;
end;

procedure TFClassTypes.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := TCloseAction.caFree;
end;

procedure TFClassTypes.FormDestroy(Sender: TObject);
begin
  FClassTypes := nil;
end;

procedure TFClassTypes.GridCellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift:
  TShiftState; var AHandled: Boolean);
begin
  BEdit.Click;
end;

end.

