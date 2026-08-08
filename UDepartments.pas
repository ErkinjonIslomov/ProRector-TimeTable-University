unit UDepartments;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxSkinsCore,
  cxClasses, dxBar, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  cxGridLevel, cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxCurrencyEdit, dxSkinWXI, cxCustomData, cxFilter,
  cxData, dxDateRanges, dxScrollbarAnnotations;

type
  TFDepartments = class(TForm)
    dxBarManager1: TdxBarManager;
    dxBarManager1Bar1: TdxBar;
    BNew: TdxBarLargeButton;
    Grid: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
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
    procedure BAddClick(Sender: TObject);
    procedure BPasteClick(Sender: TObject);
    procedure GridCellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
      var AHandled: Boolean);
    procedure BExportClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FDepartments: TFDepartments;

implementation

uses
  UDM, UDepartment;

{$R *.dfm}

procedure TFDepartments.BNewClick(Sender: TObject);
begin
  Dialog.NewDepartment;
end;

procedure TFDepartments.BAddClick(Sender: TObject);
begin
  if Dialog.Count('Kafedralar soni:') then begin
    try
      DM.TrWrite.StartTransaction;
      for var i := 1 to SelectedAmount do begin
        DM.QSQl.SQL.Clear;
        DM.QSql.SQL.Append('insert into Departments(name, short)');
        DM.QSql.SQL.Append('values(:name, :short)');
        DM.QSql.ParamByName('name').AsString := 'Kafedra ¹ ' + i.ToString;
        DM.QSql.ParamByName('short').AsString := i.ToString + '-kafedra';
        DM.QSql.ExecSQL;
      end;
    finally
      DM.TrWrite.Commit;
    end;
    DM.QDepartments.Refresh;
  end;
end;

procedure TFDepartments.BPasteClick(Sender: TObject);
begin
  if Dialog.Bufer then begin
    try
      DM.TrWrite.StartTransaction;
      for var i := 0 to BuferList.Count - 1 do begin
        DM.QSql.SQL.Clear;
        DM.QSql.SQL.Append('insert into Departments(name, short)');
        DM.QSql.SQL.Append('values(:name, :short)');
        DM.QSql.ParamByName('name').AsString := BuferList.Strings[i];
        DM.QSql.ParamByName('short').AsString := BuferList.Strings[i];
        DM.QSql.ExecSQL;
      end;
    finally
      DM.TrWrite.Commit;
    end;
    DM.QDepartments.Refresh;
  end;
end;

procedure TFDepartments.BEditClick(Sender: TObject);
begin
  FDepartment := TFDepartment.Create(application);
  DM.QDepartments.CachedUpdates := true;
  DM.QDepartments.Edit;
  if FDepartment.ShowModal = MrOk then begin
    DM.TrWrite.StartTransaction;
    try
      DM.QDepartments.Post;
      if DM.QDepartments.ApplyUpdates = 0 then
        DM.QDepartments.CommitUpdates;
      DM.TrWrite.Commit;
      DM.QDepartments.Refresh;
    except
      DM.TrWrite.Rollback;
    end;
  end
  else
    DM.QDepartments.Cancel;
end;

procedure TFDepartments.BExportClick(Sender: TObject);
begin
  Operation.ExportToExcel(cxGrid1);
end;

procedure TFDepartments.BDelClick(Sender: TObject);
begin
  Operation.DeleteSelectedRow(DM.QDepartments);
end;

procedure TFDepartments.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
end;

procedure TFDepartments.FormDestroy(Sender: TObject);
begin
  FDepartments := nil;
end;

procedure TFDepartments.GridCellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift:
  TShiftState; var AHandled: Boolean);
begin
  BEdit.Click;
end;

end.

