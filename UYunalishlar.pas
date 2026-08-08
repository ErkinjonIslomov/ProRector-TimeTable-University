unit UYunalishlar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, cxStyles, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxCurrencyEdit,
  dxBar, cxClasses, cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxLabel, dxSkinWXI, cxCustomData,
  cxFilter, cxData, dxDateRanges, dxScrollbarAnnotations;

type
  TFYunalishlar = class(TForm)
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
  FYunalishlar: TFYunalishlar;

implementation

uses
  UDM, UYunalish;

{$R *.dfm}

procedure TFYunalishlar.BAddClick(Sender: TObject);
begin
  if Muloqot.Miqdor('Mutaxassisliklar soni:') then begin
    try
      DM.TrWrite.StartTransaction;
      for var i := 1 to TanlanganMiqdor do begin
        DM.FSSQl.SQL.Clear;
        DM.FSSQl.SQL.Append('insert into yunalish(name, short, shifr)');
        DM.FSSQl.SQL.Append('values(:name, :short, :shifr)');
        DM.FSSQl.ParamByName('name').AsString := 'Mutaxassislik ¹ ' + i.ToString;
        DM.FSSQl.ParamByName('short').AsString := i.ToString + '-mutaxassislik';
        DM.FSSQl.ParamByName('shifr').AsString := '';
        DM.FSSql.ExecSQL;
      end;
    finally
      DM.TrWrite.Commit;
    end;
    DM.FSYunalish.Refresh;
  end;
end;

procedure TFYunalishlar.BDelClick(Sender: TObject);
begin
  Amal.DeleteSelectedRow(DM.FSYunalish);
end;

procedure TFYunalishlar.BEditClick(Sender: TObject);
begin
  FYunalish := TFYunalish.Create(application);
  DM.FSYunalish.CachedUpdates := true;
  DM.FSYunalish.Edit;
  if FYunalish.ShowModal = MrOk then begin
    DM.TrWrite.StartTransaction;
    try
      DM.FSYunalish.Post;
      if DM.FSYunalish.ApplyUpdates = 0 then
        DM.FSYunalish.CommitUpdates;
      DM.TrWrite.Commit;
      DM.FSYunalish.Refresh;
    except
      DM.TrWrite.Rollback;
    end;
  end
  else
    DM.FSYunalish.Cancel;
end;

procedure TFYunalishlar.BExportClick(Sender: TObject);
begin
  Amal.ExcelgaExport(cxGrid1);
end;

procedure TFYunalishlar.BNewClick(Sender: TObject);
begin
  Muloqot.NewYunalish;
end;

procedure TFYunalishlar.BPasteClick(Sender: TObject);
begin
  if Muloqot.Bufer then begin
    try
      DM.TrWrite.StartTransaction;
      for var i := 0 to BuferList.Count - 1 do begin
        DM.FSSQl.SQL.Clear;
        DM.FSSQl.SQL.Append('insert into yunalish(name, short, shifr)');
        DM.FSSQl.SQL.Append('values(:name, :short, :shifr)');
        DM.FSSQl.ParamByName('name').AsString := BuferList.Strings[i];
        DM.FSSQl.ParamByName('short').AsString := BuferList.Strings[i];
        DM.FSSQl.ParamByName('shifr').AsString := '';
        DM.FSSql.ExecSQL;
      end;
    finally
      DM.TrWrite.Commit;
    end;
    DM.FSYunalish.Refresh;
  end;
end;

procedure TFYunalishlar.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := cafree;
end;

procedure TFYunalishlar.FormDestroy(Sender: TObject);
begin
  FYunalishlar := nil;
end;

procedure TFYunalishlar.GridCellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift:
  TShiftState; var AHandled: Boolean);
begin
  BEdit.Click;
end;

end.

