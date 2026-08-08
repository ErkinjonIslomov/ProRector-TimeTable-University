unit UMajors;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, cxStyles, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxCurrencyEdit,
  dxBar, cxClasses, cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxLabel, dxSkinWXI, cxCustomData,
  cxFilter, cxData, dxDateRanges, dxScrollbarAnnotations;

type
  TFMajors = class(TForm)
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
    GridShifr: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure BNewClick(Sender: TObject);
    procedure BAddClick(Sender: TObject);
    procedure BPasteClick(Sender: TObject);
    procedure BEditClick(Sender: TObject);
    procedure BDelClick(Sender: TObject);
    procedure GridCellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
      var AHandled: Boolean);
    procedure BExportClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FMajors: TFMajors;

implementation

uses
  UDM, UMajor;

{$R *.dfm}

procedure TFMajors.BAddClick(Sender: TObject);
begin
  if Dialog.Count('Mutaxassisliklar soni:') then begin
    try
      DM.TrWrite.StartTransaction;
      for var i := 1 to SelectedAmount do begin
        DM.Qsql.SQL.Clear;
        DM.Qsql.SQL.Append('insert into Majors(name, short, shifr)');
        DM.Qsql.SQL.Append('values(:name, :short, :shifr)');
        DM.Qsql.ParamByName('name').AsString := 'Mutaxassislik ¹ ' + i.ToString;
        DM.Qsql.ParamByName('short').AsString := i.ToString + '-mutaxassislik';
        DM.Qsql.ParamByName('shifr').AsString := '';
        DM.Qsql.ExecSQL;
      end;
    finally
      DM.TrWrite.Commit;
    end;
    DM.QMajors.Refresh;
  end;
end;

procedure TFMajors.BDelClick(Sender: TObject);
begin
  Operation.DeleteSelectedRow(DM.QMajors);
end;

procedure TFMajors.BEditClick(Sender: TObject);
begin
  FMajor := TFMajor.Create(application);
  DM.QMajors.CachedUpdates := true;
  DM.QMajors.Edit;
  if FMajor.ShowModal = MrOk then begin
    DM.TrWrite.StartTransaction;
    try
      DM.QMajors.Post;
      if DM.QMajors.ApplyUpdates = 0 then
        DM.QMajors.CommitUpdates;
      DM.TrWrite.Commit;
      DM.QMajors.Refresh;
    except
      DM.TrWrite.Rollback;
    end;
  end
  else
    DM.QMajors.Cancel;
end;

procedure TFMajors.BExportClick(Sender: TObject);
begin
  Operation.ExportToExcel(cxGrid1);
end;

procedure TFMajors.BNewClick(Sender: TObject);
begin
  Dialog.NewMajor;
end;

procedure TFMajors.BPasteClick(Sender: TObject);
begin
  if Dialog.Bufer then begin
    try
      DM.TrWrite.StartTransaction;
      for var i := 0 to BuferList.Count - 1 do begin
        DM.Qsql.SQL.Clear;
        DM.Qsql.SQL.Append('insert into yunalish(name, short, shifr)');
        DM.Qsql.SQL.Append('values(:name, :short, :shifr)');
        DM.Qsql.ParamByName('name').AsString := BuferList.Strings[i];
        DM.Qsql.ParamByName('short').AsString := BuferList.Strings[i];
        DM.Qsql.ParamByName('shifr').AsString := '';
        DM.Qsql.ExecSQL;
      end;
    finally
      DM.TrWrite.Commit;
    end;
    DM.QMajors.Refresh;
  end;
end;

procedure TFMajors.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := cafree;
end;

procedure TFMajors.FormDestroy(Sender: TObject);
begin
  FMajors := nil;
end;

procedure TFMajors.GridCellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift:
  TShiftState; var AHandled: Boolean);
begin
  BEdit.Click;
end;

end.

