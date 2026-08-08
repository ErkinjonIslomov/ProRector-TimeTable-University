unit UDarsTurlari;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, cxStyles, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxCurrencyEdit,
  cxLabel, dxBar, cxClasses, cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, dxSkinWXI, cxCustomData,
  cxFilter, cxData, dxDateRanges, dxScrollbarAnnotations;

type
  TFDarsTurlari = class(TForm)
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
  FDarsTurlari: TFDarsTurlari;

implementation

uses
  UDM, UDarsTuri;

{$R *.dfm}

procedure TFDarsTurlari.BAddClick(Sender: TObject);
begin
  if Muloqot.Miqdor('Dars turlari soni:') then begin
    try
      DM.TrWrite.StartTransaction;
      for var i := 1 to TanlanganMiqdor do begin
        DM.FSSQl.SQL.Clear;
        DM.FSSQl.SQL.Append('insert into DarsTuri(name, short)');
        DM.FSSQl.SQL.Append('values(:name, :short)');
        DM.FSSQl.ParamByName('name').AsString := 'Dars turi ¹ ' + i.ToString;
        DM.FSSQl.ParamByName('short').AsString := i.ToString + '-dars turi';
        DM.FSSql.ExecSQL;
      end;
    finally
      DM.TrWrite.Commit;
    end;
    DM.FSDarsTuri.Refresh;
  end;
end;

procedure TFDarsTurlari.BDelClick(Sender: TObject);
begin
  Amal.DeleteSelectedRow(DM.FSDarsTuri);
end;

procedure TFDarsTurlari.BEditClick(Sender: TObject);
begin
  FDarsTuri := TFDarsTuri.Create(application);
  DM.FSDarsTuri.CachedUpdates := true;
  DM.FSDarsTuri.Edit;
  if FDarsTuri.ShowModal = MrOk then begin
    DM.TrWrite.StartTransaction;
    try
      DM.FSDarsTuri.Post;
      if DM.FSDarsTuri.ApplyUpdates = 0 then
        DM.FSDarsTuri.CommitUpdates;
      DM.TrWrite.Commit;
      DM.FSDarsTuri.Refresh;
    except
      DM.TrWrite.Rollback;
    end;
  end
  else
    DM.FSDarsTuri.Cancel;
end;

procedure TFDarsTurlari.BExportClick(Sender: TObject);
begin
  Amal.ExcelgaExport(cxGrid1);
end;

procedure TFDarsTurlari.BNewClick(Sender: TObject);
begin
  Muloqot.NewDarsTuri;
end;

procedure TFDarsTurlari.BPasteClick(Sender: TObject);
begin
  if Muloqot.Bufer then begin
    try
      DM.TrWrite.StartTransaction;
      for var i := 0 to BuferList.Count - 1 do begin
        DM.FSSQl.SQL.Clear;
        DM.FSSQl.SQL.Append('insert into DarsTuri(name, short)');
        DM.FSSQl.SQL.Append('values(:name, :short)');
        DM.FSSQl.ParamByName('name').AsString := BuferList.Strings[i];
        DM.FSSQl.ParamByName('short').AsString := BuferList.Strings[i];
        DM.FSSql.ExecSQL;
      end;
    finally
      DM.TrWrite.Commit;
    end;
    DM.FSDarsTuri.Refresh;
  end;
end;

procedure TFDarsTurlari.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := TCloseAction.caFree;
end;

procedure TFDarsTurlari.FormDestroy(Sender: TObject);
begin
  FDarsTurlari := nil;
end;

procedure TFDarsTurlari.GridCellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift:
  TShiftState; var AHandled: Boolean);
begin
  BEdit.Click;
end;

end.

