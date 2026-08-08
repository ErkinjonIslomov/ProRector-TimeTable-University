unit USubjects;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, cxStyles, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxDBLookupComboBox,
  cxSpinEdit, dxBar, cxClasses, cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, dxColorEdit,
  dxSkinWXI, cxCustomData, cxFilter, cxData, dxDateRanges, dxScrollbarAnnotations;

type
  TFSubjects = class(TForm)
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
    GridColor: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure BExportClick(Sender: TObject);
    procedure BDelClick(Sender: TObject);
    procedure BPasteClick(Sender: TObject);
    procedure GridCellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
      var AHandled: Boolean);
    procedure BAddClick(Sender: TObject);
    procedure BNewClick(Sender: TObject);
    procedure BEditClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FSubjects: TFSubjects;

implementation

uses
  UDM;

{$R *.dfm}

procedure TFSubjects.BAddClick(Sender: TObject);
begin
  if Dialog.Count('Fanlar soni:') then begin
    try
      DM.TrWrite.StartTransaction;
      for var i := 1 to SelectedAmount do begin
        DM.Qsql.SQL.Clear;
        DM.Qsql.SQL.Append('insert into Subjects(name, short, color)');
        DM.Qsql.SQL.Append('values(:name, :short, :color)');
        DM.Qsql.ParamByName('name').AsString := 'Fan ¹ ' + i.ToString;
        DM.Qsql.ParamByName('short').AsString := i.ToString + '-fan';
        DM.Qsql.ParamByName('color').AsInteger := rgb(Random(125) + 125, Random(125) + 125, Random(125) + 125);
        DM.Qsql.ExecSQL;
      end;
    finally
      DM.TrWrite.Commit;
    end;
    DM.QSubjects.Refresh;
  end;
end;

procedure TFSubjects.BDelClick(Sender: TObject);
begin
  Operation.DeleteSelectedRow(DM.QSubjects);
end;

procedure TFSubjects.BEditClick(Sender: TObject);
begin
  Dialog.EditSubject;
end;

procedure TFSubjects.BExportClick(Sender: TObject);
begin
  Operation.ExportToExcel(cxGrid1);
end;

procedure TFSubjects.BNewClick(Sender: TObject);
begin
  Dialog.NewSubject;
end;

procedure TFSubjects.BPasteClick(Sender: TObject);
begin
  if Dialog.Bufer then begin
    try
      DM.TrWrite.StartTransaction;
      for var i := 0 to BuferList.Count - 1 do begin
        DM.Qsql.SQL.Clear;
        DM.Qsql.SQL.Append('insert into Subjects(name, short, color)');
        DM.Qsql.SQL.Append('values(:name, :short, :color)');
        DM.Qsql.ParamByName('name').AsString := BuferList.Strings[i];
        DM.Qsql.ParamByName('short').AsString := BuferList.Strings[i];
        DM.Qsql.ParamByName('color').AsInteger := rgb(Random(125) + 125, Random(125) + 125, Random(125) + 125);
        DM.Qsql.ExecSQL;
      end;
    finally
      DM.TrWrite.Commit;
    end;
    DM.QSubjects.Refresh;
  end;
end;

procedure TFSubjects.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := cafree;
end;

procedure TFSubjects.FormDestroy(Sender: TObject);
begin
  FSubjects := nil;
end;

procedure TFSubjects.GridCellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift:
  TShiftState; var AHandled: Boolean);
begin
  BEdit.Click;
end;

end.

