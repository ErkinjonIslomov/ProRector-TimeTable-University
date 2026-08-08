unit UKafedralar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxSkinsCore,
  cxClasses, dxBar, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  cxGridLevel, cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxCurrencyEdit, dxSkinWXI, cxCustomData, cxFilter,
  cxData, dxDateRanges, dxScrollbarAnnotations;

type
  TFKafedralar = class(TForm)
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
  FKafedralar: TFKafedralar;

implementation

uses
  UDM, UKafedra;

{$R *.dfm}

procedure TFKafedralar.BNewClick(Sender: TObject);
begin
  Muloqot.NewKafedra;
end;

procedure TFKafedralar.BAddClick(Sender: TObject);
begin
  if Muloqot.Miqdor('Kafedralar soni:') then begin
    try
      DM.TrWrite.StartTransaction;
      for var i := 1 to TanlanganMiqdor do begin
        DM.FSSQl.SQL.Clear;
        DM.FSSQl.SQL.Append('insert into kafedra(name, short)');
        DM.FSSQl.SQL.Append('values(:name, :short)');
        DM.FSSQl.ParamByName('name').AsString := 'Kafedra ¹ ' + i.ToString;
        DM.FSSQl.ParamByName('short').AsString := i.ToString + '-kafedra';
        DM.FSSql.ExecSQL;
      end;
    finally
      DM.TrWrite.Commit;
    end;
    DM.FSKafedra.Refresh;
  end;
end;

procedure TFKafedralar.BPasteClick(Sender: TObject);
begin
  if Muloqot.Bufer then begin
    try
      DM.TrWrite.StartTransaction;
      for var i := 0 to BuferList.Count - 1 do begin
        DM.FSSQl.SQL.Clear;
        DM.FSSQl.SQL.Append('insert into kafedra(name, short)');
        DM.FSSQl.SQL.Append('values(:name, :short)');
        DM.FSSQl.ParamByName('name').AsString := BuferList.Strings[i];
        DM.FSSQl.ParamByName('short').AsString := BuferList.Strings[i];
        DM.FSSql.ExecSQL;
      end;
    finally
      DM.TrWrite.Commit;
    end;
    DM.FSKafedra.Refresh;
  end;
end;

procedure TFKafedralar.BEditClick(Sender: TObject);
begin
  FKafedra := TFKafedra.Create(application);
  DM.FSKafedra.CachedUpdates := true;
  DM.FSKafedra.Edit;
  if FKafedra.ShowModal = MrOk then begin
    DM.TrWrite.StartTransaction;
    try
      DM.FSKafedra.Post;
      if DM.FSKafedra.ApplyUpdates = 0 then
        DM.FSKafedra.CommitUpdates;
      DM.TrWrite.Commit;
      DM.FSKafedra.Refresh;
    except
      DM.TrWrite.Rollback;
    end;
  end
  else
    DM.FSKafedra.Cancel;
end;

procedure TFKafedralar.BExportClick(Sender: TObject);
begin
  Amal.ExcelgaExport(cxGrid1);
end;

procedure TFKafedralar.BDelClick(Sender: TObject);
begin
  Amal.DeleteSelectedRow(DM.FSKafedra);
end;

procedure TFKafedralar.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
end;

procedure TFKafedralar.FormDestroy(Sender: TObject);
begin
  FKafedralar := nil;
end;

procedure TFKafedralar.GridCellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift:
  TShiftState; var AHandled: Boolean);
begin
  BEdit.Click;
end;

end.

