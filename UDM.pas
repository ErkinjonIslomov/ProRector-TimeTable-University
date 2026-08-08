unit UDM;

interface

uses
  System.SysUtils, System.Classes, dxSkinsCore, dxCore, cxClasses, cxLookAndFeels, dxSkinsForm, dxLayoutLookAndFeels, System.ImageList, Vcl.ImgList,
  Vcl.Controls, cxImageList, cxGraphics, Vcl.Dialogs, VCL.Forms, System.IOUtils, Vcl.CustomizeDlg, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.SQLite,
  FireDAC.Stan.ExprFuncs, FireDAC.VCLUI.Wait, FireDAC.Phys.SQLiteWrapper.Stat, Data.DB, FireDAC.Comp.Client, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt, FireDAC.Comp.DataSet, cxLookAndFeelPainters, FireDAC.Comp.UI, WinApi.Windows, VCL.Graphics, VCL.Grids, cxGrid, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, ShellApi, cxGridExportLink, dxScreenTip, dxCustomHint, cxHint, dxSkinWXI, FireDAC.Phys.Intf,
  FireDAC.Phys.SQLiteDef, FireDAC.DApt.Intf, Vcl.ExtCtrls, System.IniFiles, cxCheckBox, cxCheckComboBox, System.Generics.Collections, Variants;

type
  TDM = class(TDataModule)
    dxLayoutLookAndFeelList1: TdxLayoutLookAndFeelList;
    dxLayoutSkinLookAndFeel1: TdxLayoutSkinLookAndFeel;
    dxSkinController1: TdxSkinController;
    LargeImageList: TcxImageList;
    SmallImageList: TcxImageList;
    FS: TFDConnection;
    FSDriver: TFDPhysSQLiteDriverLink;
    QDepartments: TFDQuery;
    TrRead: TFDTransaction;
    TrWrite: TFDTransaction;
    QDepartmentsID: TFDAutoIncField;
    QDepartmentsName: TStringField;
    QDepartmentsShort: TStringField;
    QSql: TFDQuery;
    QMajors: TFDQuery;
    FDAutoIncField1: TFDAutoIncField;
    StringField1: TStringField;
    StringField2: TStringField;
    QMajorsShifr: TStringField;
    FDGUIxWaitCursor1: TFDGUIxWaitCursor;
    QGroups: TFDQuery;
    OpenDlg: TOpenDialog;
    SaveDlg: TSaveDialog;
    QSubjects: TFDQuery;
    FDAutoIncField2: TFDAutoIncField;
    QSubjectsShort: TStringField;
    QSubjectsColor: TIntegerField;
    QSubjectsName: TStringField;
    QClassrooms: TFDQuery;
    QTeachers: TFDQuery;
    DDepartments: TDataSource;
    DGroups: TDataSource;
    DMajors: TDataSource;
    DSubjects: TDataSource;
    DClassrooms: TDataSource;
    DTeachers: TDataSource;
    cxHintStyleController1: TcxHintStyleController;
    QClassTypes: TFDQuery;
    DClassTypes: TDataSource;
    QClassTypesID: TFDAutoIncField;
    QClassTypesName: TStringField;
    QClassTypesShort: TStringField;
    FSInstitution: TFDQuery;
    DInstitution: TDataSource;
    FSUpInstitution: TFDUpdateSQL;
    FSInstitutionID: TIntegerField;
    FSInstitutionName: TWideStringField;
    FSInstitutionAcademicYear: TWideStringField;
    FSInstitutionStartDay: TIntegerField;
    FSInstitutionEndDay: TIntegerField;
    FSInstitutionFirstMondayOfStart: TIntegerField;
    FSInstitutionFirstMondayOfEnd: TIntegerField;
    FSInstitutionWeekCount: TIntegerField;
    QGroupsID: TFDAutoIncField;
    QGroupsName: TStringField;
    QGroupsSemester: TIntegerField;
    QGroupsMajorID: TIntegerField;
    QGroupsWorkingHours: TBlobField;
    QGroupsStudentCount: TIntegerField;
    QGroupsShift: TIntegerField;
    tmr1: TTimer;
    QClassroomsID: TFDAutoIncField;
    QClassroomsName: TStringField;
    QClassroomsRoomCapacity: TIntegerField;
    QClassroomsDepartmentID: TIntegerField;
    QClassroomsWorkingHours: TBlobField;
    QClassroomsBuilding: TIntegerField;
    QTeachersID: TFDAutoIncField;
    QTeachersName: TStringField;
    QTeachersShort: TStringField;
    QTeachersNote: TStringField;
    QTeachersDepartmentID: TIntegerField;
    QTeachersFreePeriod: TBooleanField;
    QTeachersWorkingHours: TBlobField;
    FlagImages: TcxImageList;
    QStreams: TFDQuery;
    DStreams: TDataSource;
    QStreamGroups: TFDQuery;
    DStreamGroups: TDataSource;
    QStreamGroupsStreamID: TIntegerField;
    QStreamGroupsGroupID: TIntegerField;
    QStreamsID: TIntegerField;
    QStreamsName: TWideMemoField;
    QStreamsGroupNames: TWideStringField;
    QStreamsGroupCount: TWideStringField;
    QWorkloads: TFDQuery;
    DWorkloads: TDataSource;
    QWorkloadsID: TIntegerField;
    QWorkloadsClassTypeID: TIntegerField;
    QWorkloadsPeriod: TIntegerField;
    QWorkloadsDuration: TIntegerField;
    FDCommand1: TFDCommand;
    cxImageList1: TcxImageList;
    procedure DataModuleCreate(Sender: TObject);
    procedure QGroupsWorkingHoursGetText(Sender: TField; var Text: string; DisplayText: Boolean);
    procedure tmr1Timer(Sender: TObject);
    procedure QClassroomsWorkingHoursGetText(Sender: TField; var Text: string; DisplayText: Boolean);
    procedure QTeachersWorkingHoursGetText(Sender: TField; var Text: string; DisplayText: Boolean);
  private
    { Private declarations }
  public
    procedure GridMouseToCell(Sender: TObject; X, Y: integer; var Acol, Arow: integer; var Rect: TRect);
  end;

  TElementTypes = (ssGroup, ssSubject, ssClassroom, ssTeacher);

  TNamedItem = record
    name, short: string;
    ID: Integer;
  end;

  TTranslate = record // translate
  public
    function Text(n: integer; t: string): string;
    function l(n: integer): string;
    function N(n, Index: integer): string;
    procedure LoadDayNames;
    procedure SaveDictName;
  end;

  TWeek = record
    FirstDay: TDate;
    LastDay: TDate;
    function ToString: string;
  end;

  TWeeks = record
    count, index: Integer;
    Week: array[0..40] of TWeek;
  end;

  TWorkHours = record
    T: array[0..6, 0..8] of Boolean;
  end;

  TWindow = class
  public
    procedure Institution;
    procedure Departments;
    procedure Majors;
    procedure Groups;
    procedure Subjects;
    procedure ClassRooms;
    procedure Teachers;
    procedure ClassTypes;
    procedure Streams;
    procedure Workloads(FilterType: TElementTypes; ElementID: Integer);
  end;

  TDialog = class
  public
    function SaveFile: Boolean;
    function OpenFile: boolean;
    function IsItOkay(text: string): Boolean;
    function Alert(text: string): Boolean;
    function Count(text: string): Boolean;
    function Bufer: Boolean;
    function WorkingHours(text: string): Boolean;
    function NewMajor: Boolean;
    function NewDepartment: Boolean;
    function NewGroup: Boolean;
    function NewClassroom: Boolean;
    function NewSubject: Boolean;
    function NewTeacher: Boolean;
    function NewClassType: Boolean;
    function NewStream: Boolean;
    function NewWorkload: Boolean;
    function SelectedNamedItems: Boolean;

    function EditGroup: Boolean;
    function EditClassroom: Boolean;
    function EditSubject: Boolean;
    function EditTeacher: Boolean;
    function EditStream: Boolean;
  end;

  Toperation = class
  public
    function ConnectDB(FName: string; K: Integer): Boolean;
    function DeleteSelectedRow(Qry: TFDQuery): Boolean;
    procedure ExportToExcel(gridcha: TcxGrid);
    function QuyuqColor(Color: TColor; Percent: Byte): TColor;
    function SuyuqColor(Color: TColor; Percent: Byte): TColor;
  end;

  TDraw = class
  public
    function WH(canvas: TCanvas; rect: TRect; wh: string; chegara: integer): boolean;
    procedure WorkingHours(Grid: TDrawGrid; Rect: TRect; wh: string; Col, Row: integer);
    procedure V(Canvas: TCanvas; Rect: TRect);
    procedure X(Canvas: TCanvas; Rect: TRect);
  end;

  TCalculate = class
  public
    function Week: Byte;
    function CharToBin(c: Char): string;
    function BinToChar(s: string): Char;
    function WorkHoursToString(WH: TWorkHours): string;
    function StringToWorkHours(s: string): TWorkHours;
    function OltiToBin(s: string): string; // oltita belgini 48 ta binga aylantiradi
    function BinToOlti(s: string): string; // 48 ta binni oltita belgiga aylantiradi
  end;
  TName = record
    Name, Short, Information: string;
  end;

var
  DM: TDM;
  Translate: TTranslate;
  DictName: string;
  Dict: TInifile;
  Dialog: TDialog;
  Window: TWindow;
  Operation: TOperation;
  Draw: TDraw;
  Calculate: TCalculate;
  ProgramPath, UserProfilePath, litsenziyaPath, SaveFileName, OpenFileName, iv0, iv1: string;
  SelectedAmount: Integer; // Tanlangan miqdor
  BuferList: TStringList;
  KunQisqa: array[1..7] of string;
  Weeks: TWeeks;
  Day: array[0..7] of TName;
  ListNamedItem, SelectNamedItem: TList<TNamedItem>;
implementation

uses
  UInstitution, UMain, UDepartments, UMaylimi, UCount, UQuyish, UMajors, UGroups, UIV, UHabar, USubjects, UClassrooms, UGroup, UMajor,
  UDepartment, UClassroom, UTeachers, USubject, UTeacher, UClassTypes, UClassType, UStream, UStreams, UWorkloads, USelect, UWorkload;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

{ TWindow }

procedure TWindow.Streams;
begin
  if FStreams = nil then
    FStreams := TFStreams.Create(FMain)
  else
    FStreams.BringToFront;
end;

procedure TWindow.Subjects;
begin
  if FSubjects = nil then
    FSubjects := TFSubjects.Create(FMain)
  else
    FSubjects.BringToFront;
end;

procedure TWindow.Groups;
begin
  if FGroups = nil then
    FGroups := TFGroups.Create(FMain)
  else
    FGroups.BringToFront;
end;

procedure TWindow.Institution;
begin
  if FInstitution = nil then
    FInstitution := TFInstitution.Create(FMain)
  else
    FInstitution.BringToFront;
end;

procedure TWindow.Teachers;
begin
  if FTeachers = nil then
    FTeachers := TFTeachers.Create(FMain)
  else
    FTeachers.BringToFront;
end;

procedure TWindow.Workloads(FilterType: TElementTypes; ElementID: Integer);
begin
  if FWorkloads = nil then
    FWorkloads := TFWorkloads.Create(FMain)
  else
    FWorkloads.BringToFront;
end;

procedure TWindow.ClassRooms;
begin
  if FClassrooms = nil then
    FClassrooms := TFClassrooms.Create(FMain)
  else
    FClassrooms.BringToFront;
end;

procedure TWindow.Majors;
begin
  if FMajors = nil then
    FMajors := TFMajors.Create(FMain)
  else
    FMajors.BringToFront;
end;

procedure TWindow.ClassTypes;
begin
  if FClassTypes = nil then
    FClassTypes := TFClassTypes.Create(FMain)
  else
    FClassTypes.BringToFront;
end;

procedure TWindow.Departments;
begin
  if FDepartments = nil then
    FDepartments := TFDepartments.Create(FMain)
  else
    FDepartments.BringToFront;
end;

{ TDialog }

function TDialog.Count(text: string): Boolean;
begin
  FCount := TFCount.Create(FMain);
  FCount.l1.Caption := text;
  Result := False;
  if FCount.ShowModal = MrOk then begin
    SelectedAmount := FCount.cxSpinEdit1.Value;
    Result := true;
  end;
end;

function TDialog.OpenFile: boolean;
begin
  if DM.OpenDlg.Execute then begin
    OpenFileName := DM.OpenDlg.FileName;
    if Pos('.pdb', OpenFileName) = 0 then
      OpenFileName := OpenFileName + '.pdb';
    Result := True;
  end
  else begin
    OpenFileName := '';
    Result := False;
  end;
end;

function TDialog.SaveFile: Boolean;
begin
  if DM.SaveDlg.Execute then begin
    SaveFileName := DM.SaveDlg.FileName;
    if Pos('.pdb', SaveFileName) = 0 then
      SaveFileName := SaveFileName + '.pdb';
    Result := True;
  end
  else begin
    SaveFileName := '';
    Result := False;
  end;
end;

function TDialog.SelectedNamedItems: Boolean;
begin
  FSelect := TFSelect.Create(FMain);
  Result := FSelect.ShowModal = mrOk;
end;

procedure TDM.DataModuleCreate(Sender: TObject);
var
  i: Integer;
  s: string;
  f: TextFile;

begin
  ProgramPath := ExtractFileDir(Application.ExeName) + PathDelim;
  Dict := TIniFile.Create(ProgramPath + 'ini files' + PathDelim + 'dict.ini');
  UserProfilePath := system.IOUtils.TPath.GetHomePath + PathDelim + 'ProRector2026';
  s := UserProfilePath + PathDelim + Translate.Text(0, 'pr') + PathDelim + Translate.Text(1, 'pr');
  if fileExists(s) then begin
    assignfile(f, s);
    reset(f);
    readln(f, DictName);
    closefile(f);
  end
  else
    DictName := 'uz';
  litsenziyaPath := UserProfilePath + PathDelim + chr(76) + chr(105) + chr(116) + chr(115) + chr(101) + chr(110) + chr(122) + chr(105) + chr(121) +
    chr(97) + pathdelim;
  BuferList := TStringList.Create;
  IV0 := '';
  for i := 1 to 240 do
    iv0 := iv0 + chr(255);
  KunQisqa[1] := 'DU';
  KunQisqa[2] := 'SE';
  KunQisqa[3] := 'CH';
  KunQisqa[4] := 'PA';
  KunQisqa[5] := 'JU';
  KunQisqa[6] := 'SH';
  KunQisqa[7] := 'YA';
  ListNamedItem := TList<TNamedItem>.Create;
  SelectNamedItem := TList<TNamedItem>.Create;
end;

function TDialog.NewClassType: Boolean;
begin
  FClassType := TFClassType.Create(application);
  DM.QClassTypes.CachedUpdates := true;
  DM.QClassTypes.Insert;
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
    result := True;
  end
  else begin
    DM.QClassTypes.Cancel;
    Result := False;
  end;
end;

function TDialog.NewStream: Boolean;
var
  StreamID, GroupID: Integer;
  ACheckStates: TcxCheckStates;
begin
  Result := False;
  FStream := TFStream.Create(Application);
  FStream.CGroups.Properties.Items.Clear;
  dm.QGroups.First;
  for var i := 1 to DM.QGroups.RecordCount do begin
    with FStream.CGroups.Properties.Items.Add do begin
      Description := dm.QGroups.FieldByName('name').AsString;
      ShortDescription := dm.QGroups.FieldByName('name').AsString;
      Tag := DM.QGroups.FieldByName('id').AsInteger;
    end;
    DM.QGroups.Next;
  end;
  try
    DM.QStreams.CachedUpdates := True;
    DM.QStreams.Insert;

    if FStream.ShowModal = mrOk then
    begin
      DM.TrWrite.StartTransaction;
      try
        DM.QStreams.Post;
        if DM.QStreams.ApplyUpdates = 0 then
        begin
          DM.QStreams.CommitUpdates;
          Result := True;
          DM.TrWrite.Commit;
        end
        else
        begin
          DM.TrWrite.Rollback;
          Exit;
        end;

        DM.QStreams.Refresh;
        DM.QStreams.Last;
        StreamID := DM.QStreams.FieldByName('ID').AsInteger;

        CalculateCheckStates(FStream.CGroups.EditValue, FStream.CGroups.Properties.Items,
                             FStream.CGroups.Properties.EditValueFormat, ACheckStates);

        DM.TrWrite.StartTransaction;
        try
          for var i := 0 to High(ACheckStates) do
            if ACheckStates[i] = cbsChecked then
            begin
              GroupID := FStream.CGroups.Properties.Items[i].Tag;
              DM.QStreamGroups.CachedUpdates := True;
              DM.QStreamGroups.Insert;
              DM.QStreamGroups.FieldByName('StreamID').AsInteger := StreamID;
              DM.QStreamGroups.FieldByName('GroupID').AsInteger := GroupID;
              DM.QStreamGroups.Post;
            end;

          if DM.QStreamGroups.ApplyUpdates = 0 then
            DM.QStreamGroups.CommitUpdates;

          DM.TrWrite.Commit;
          DM.QStreams.Refresh;
        except
          DM.TrWrite.Rollback;
        end;
      except
        DM.TrWrite.Rollback;
      end;
    end;
  finally
    FStream.Free;
  end;
end;


function TDialog.NewSubject: Boolean;
begin
  Result := False;
  FSubject := TFSubject.Create(application);
  DM.QSubjects.CachedUpdates := true;
  DM.QSubjects.Insert;
  DM.QSubjects.FieldByName('Color').AsInteger := rgb(Random(125) + 125, Random(125) + 125, Random(125) + 125);
  if FSubject.ShowModal = MrOk then begin
    DM.TrWrite.StartTransaction;
    try
      DM.QSubjects.Post;
      if DM.QSubjects.ApplyUpdates = 0 then
        DM.QSubjects.CommitUpdates;
      DM.TrWrite.Commit;
      DM.QSubjects.Refresh;
      Result := True;
    except
      DM.TrWrite.Rollback;
    end;
  end
  else
    DM.QSubjects.Cancel;
end;

function TDialog.NewGroup: Boolean;
begin
  FGroup := TFGroup.Create(application);
  DM.QGroups.CachedUpdates := true;
  DM.QGroups.Insert;
  DM.QGroups.fieldByName('Semester').AsInteger := 1;
  DM.QGroups.fieldByName('StudentCount').AsInteger := 25;
  DM.QGroups.fieldByName('Shift').AsInteger := 25;
  DM.QGroups.FieldByName('WorkingHours').AsBytes := TEncoding.GetEncoding(1252).GetBytes(IV0);
  if FGroup.ShowModal = MrOk then begin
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
    Result := True;
  end
  else begin
    DM.QGroups.Cancel;
    Result := false;
  end;
end;

function TDialog.NewDepartment: Boolean;
begin
  FDepartment := TFDepartment.Create(application);
  DM.QDepartments.CachedUpdates := true;
  DM.QDepartments.Insert;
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
    result := True;
  end
  else begin
    DM.QDepartments.Cancel;
    Result := False;
  end;
end;

function TDialog.NewTeacher: Boolean;
begin
  FTeacher := TFTeacher.Create(application);
  DM.QTeachers.CachedUpdates := true;
  DM.QTeachers.Insert;
  DM.QTeachers.FieldByName('FreePeriod').AsBoolean := false;
  DM.QTeachers.FieldByName('WorkingHours').AsBytes := TEncoding.GetEncoding(1252).GetBytes(IV0);
  if FTeacher.ShowModal = MrOk then begin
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
    Result := True;
  end
  else begin
    DM.QTeachers.Cancel;
    Result := False;
  end;
end;

function TDialog.NewWorkload: Boolean;
begin
  FWorkload := TFWorkload.Create(FMain);
  if FWorkload.ShowModal = MrOk then begin

    Result := True;
  end
  else result := false;
end;

function TDialog.NewClassroom: Boolean;
begin
  FClassroom := TFClassroom.Create(application);
  DM.QClassrooms.CachedUpdates := true;
  DM.QClassrooms.Insert;
  DM.QClassrooms.fieldByName('Building').AsInteger := 1;
  DM.QClassrooms.fieldByName('RoomCapacity').AsInteger := 25;
  DM.QClassrooms.FieldByName('WorkingHours').AsBytes := TEncoding.GetEncoding(1252).GetBytes(IV0);
  if FClassroom.ShowModal = MrOk then begin
    DM.TrWrite.StartTransaction;
    try
      DM.QClassrooms.Post;
      if DM.QClassrooms.ApplyUpdates = 0 then
        DM.QClassrooms.CommitUpdates;
      DM.TrWrite.Commit;
      DM.QClassrooms.Refresh;
    except
      DM.TrWrite.Rollback;
    end;
    Result := True;
  end
  else begin
    DM.QClassrooms.Cancel;
    Result := False;
  end;
end;

function TDialog.NewMajor: Boolean;
begin
  FMajor := TFMajor.Create(application);
  DM.QMajors.CachedUpdates := true;
  DM.QMajors.Insert;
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
    result := True;
  end
  else begin
    DM.QMajors.Cancel;
    result := false;
  end;
end;

function TDialog.Bufer: Boolean;
var
  i: Integer;
begin
  BuferList.Clear;
  Result := False;
  FQuyish := TFQuyish.Create(FMain);
  if FQuyish.ShowModal = MrOk then begin
    for i := 0 to FQuyish.C1.Items.Count - 1 do
      if FQuyish.C1.Items[i].State = cbsChecked then
        BuferList.Add(FQuyish.C1.Items.Items[i].Text);
    Result := True;
  end;
end;

function TDialog.EditClassroom: Boolean;
begin
  Result := False;
  FClassroom := TFClassroom.Create(application);
  DM.QClassrooms.CachedUpdates := true;
  DM.QClassrooms.Edit;
  if FClassroom.ShowModal = MrOk then begin
    DM.TrWrite.StartTransaction;
    try
      DM.QClassrooms.Post;
      if DM.QClassrooms.ApplyUpdates = 0 then
        DM.QClassrooms.CommitUpdates;
      DM.TrWrite.Commit;
      DM.QClassrooms.Refresh;
      Result := True;
    except
      DM.TrWrite.Rollback;
    end;
  end
  else
    DM.QClassrooms.Cancel;
end;

function TDialog.EditGroup: Boolean;
begin
  Result := False;
  FGroup := TFGroup.Create(application);
  DM.QGroups.CachedUpdates := true;
  DM.QGroups.Edit;
  if FGroup.ShowModal = MrOk then begin
    DM.TrWrite.StartTransaction;
    try
      DM.QGroups.Post;
      if DM.QGroups.ApplyUpdates = 0 then
        DM.QGroups.CommitUpdates;
      DM.TrWrite.Commit;
      DM.QGroups.Refresh;
      Result := True;
    except
      DM.TrWrite.Rollback;
    end;
  end
  else
    DM.QGroups.Cancel;
end;

function TDialog.EditStream: Boolean;
var
  OldGroupIDs, NewGroupIDs, ToInsert, ToDelete: TList<Integer>;
  GroupID, StreamID: Integer;
  ACheckStates: TcxCheckStates;
begin
  Result := False;
  FStream := TFStream.Create(Application);
  OldGroupIDs := TList<Integer>.Create;
  NewGroupIDs := TList<Integer>.Create;
  ToInsert := TList<Integer>.Create;
  ToDelete := TList<Integer>.Create;
  try
    // Formani tayyorlash
    FStream.EName.Text := DM.QStreams.FieldByName('Name').AsString;
    StreamID := DM.QStreams.FieldByName('id').AsInteger;
    // Old group holatini saqlash
    with DM.QSql do // bu vaqtincha TQuery yoki TClientDataSet bo‘lishi mumkin
    begin
      Close;
      SQL.Text := 'SELECT GroupID FROM StreamGroups WHERE StreamID = :ID';
      ParamByName('ID').Value := StreamID;
      Open;
      while not Eof do begin
        OldGroupIDs.Add(FieldByName('GroupID').AsInteger);
        Next;
      end;
      Close;
    end;

  FStream.CGroups.Properties.Items.Clear;
  dm.QGroups.First;
  for var i := 1 to DM.QGroups.RecordCount do begin
    with FStream.CGroups.Properties.Items.Add do begin
      Description := dm.QGroups.FieldByName('name').AsString;
      ShortDescription := dm.QGroups.FieldByName('name').AsString;
      Tag := DM.QGroups.FieldByName('id').AsInteger;
    end;
    DM.QGroups.Next;
  end;

    // Forma checklarini belgilash
    for var i := 0 to FStream.CGroups.Properties.Items.Count - 1 do
    begin
      GroupID := FStream.CGroups.Properties.Items[i].Tag;
      if OldGroupIDs.Contains(GroupID) then
        FStream.CGroups.States[i] := cbsChecked
      else
        FStream.CGroups.States[i] := cbsUnchecked;
    end;

    DM.QStreams.CachedUpdates := True;
    DM.QStreams.Edit;
    // Foydalanuvchi OK bosdi
    if FStream.ShowModal = mrOk then
    begin
      DM.TrWrite.StartTransaction;
      try
        // Stream nomini yangilash
        DM.QStreams.Post;
        if DM.QStreams.ApplyUpdates = 0 then
          DM.QStreams.CommitUpdates
        else
          raise Exception.Create('Stream saqlanmadi');

        // Foydalanuvchi tanlagan yangi holatni o‘qiymiz
        CalculateCheckStates(FStream.CGroups.EditValue, FStream.CGroups.Properties.Items,
                             FStream.CGroups.Properties.EditValueFormat, ACheckStates);

        for var i := 0 to High(ACheckStates) do
        begin
          GroupID := FStream.CGroups.Properties.Items[i].Tag;
          if ACheckStates[i] = cbsChecked then
            NewGroupIDs.Add(GroupID);
        end;

        // Farqlarni hisoblaymiz
        for GroupID in NewGroupIDs do
          if not OldGroupIDs.Contains(GroupID) then
            ToInsert.Add(GroupID);

        for GroupID in OldGroupIDs do
          if not NewGroupIDs.Contains(GroupID) then
            ToDelete.Add(GroupID);
        DM.QStreamGroups.CachedUpdates := true;

        // INSERT yangi bog‘lanishlar
        for GroupID in ToInsert do
        begin
          DM.QStreamGroups.Insert;
          DM.QStreamGroups.FieldByName('StreamID').AsInteger := StreamID;
          DM.QStreamGroups.FieldByName('GroupID').AsInteger := GroupID;
          DM.QStreamGroups.Post;
        end;

        // DELETE olib tashlanganlar
        for GroupID in ToDelete do
        begin
          if DM.QStreamGroups.Locate('StreamID;GroupID', VarArrayOf([StreamID, GroupID]), []) then
            DM.QStreamGroups.Delete;
        end;

        if DM.QStreamGroups.ApplyUpdates = 0 then
          DM.QStreamGroups.CommitUpdates
        else
          raise Exception.Create('Group saqlashda xatolik');

        DM.TrWrite.Commit;
        DM.QStreams.Refresh;
        Result := True;
      except
        DM.TrWrite.Rollback;
        raise;
      end;
    end;
  finally
    FStream.Free;
    OldGroupIDs.Free;
    NewGroupIDs.Free;
    ToInsert.Free;
    ToDelete.Free;
  end;
end;

function TDialog.EditSubject: Boolean;
begin
  Result := False;
  FSubject := TFSubject.Create(application);
  DM.QSubjects.CachedUpdates := true;
  DM.QSubjects.Edit;
  if FSubject.ShowModal = MrOk then begin
    DM.TrWrite.StartTransaction;
    try
      DM.QSubjects.Post;
      if DM.QSubjects.ApplyUpdates = 0 then
        DM.QSubjects.CommitUpdates;
      DM.TrWrite.Commit;
      DM.QSubjects.Refresh;
      Result := true;
    except
      DM.TrWrite.Rollback;
    end;
  end
  else
    DM.QSubjects.Cancel;
end;

function TDialog.EditTeacher: Boolean;
begin
  Result := False;
  FTeacher := TFTeacher.Create(application);
  DM.QTeachers.CachedUpdates := true;
  DM.QTeachers.Edit;
  if FTeacher.ShowModal = MrOk then begin
    DM.TrWrite.StartTransaction;
    try
      DM.QTeachers.Post;
      if DM.QTeachers.ApplyUpdates = 0 then
        DM.QTeachers.CommitUpdates;
      DM.TrWrite.Commit;
      DM.QTeachers.Refresh;
      Result := True;
    except
      DM.TrWrite.Rollback;
    end;
  end
  else
    DM.QTeachers.Cancel;
end;

function TDialog.Alert(text: string): Boolean;
begin
  FHAbar := TFHabar.Create(FMain);
  FHAbar.LMatn.Caption := text;
  result := FHAbar.ShowModal = mrOk;
end;

function TDialog.WorkingHours(text: string): Boolean;
begin
  FIV := TFIV.Create(FMain);
  FIV.Caption := 'Ish vaqti - ' + text;
  Result := False;
  if FIV.ShowModal = MrOk then begin

    Result := True;
  end;
end;

function TDialog.IsItOkay(text: string): Boolean;
begin
  FMaylimi := TFMaylimi.Create(FMain);
  FMaylimi.LMatn.Caption := text;
  result := FMaylimi.ShowModal = mrOk;
end;

{ TOperation }

function TOperation.ConnectDB(FName: string; K: Integer): Boolean;
var
  c: Char;
  s: string;
  i: Integer;
begin
  s := FName;
  i := 1;
  for c in FName do begin
    s[i] := Char(ord(c) + K);
    inc(i);
  end;
  try
    DM.FS.Params.Database := s;
    DM.FSDriver.VendorLib := ProgramPath + 'Drivers' + PathDelim + 'sqlite3.dll';
    DM.FS.Connected := true;
    DM.QDepartments.Active := true;           // Kafedra
    DM.QMajors.Active := true;                // Yo'nalish
    DM.QGroups.Active := True;                // Guruhlar
    DM.QSubjects.Active := True;              // Fan
    DM.QClassrooms.Active := True;            // O'quv xona
    DM.QTeachers.Active := True;              // O'qituvchi
    dm.QClassTypes.Active := true;            // Dars turi
    dm.FSInstitution.CachedUpdates := true;
    dm.FSInstitution.Active := true;
    DM.QStreams.Active := True;               //Oqim
    //DM.QStreamGroups.Active := True;          //Oqimdagi guruh

    Calculate.Week;
  except
    //
  end;
  Result := DM.FS.Connected;
end;

function TOperation.DeleteSelectedRow(Qry: TFDQuery): Boolean;
begin
  if Dialog.IsItOkay('Tanlangan qatorni ro`yxatidan o`chirmoqchimisiz?') then begin
    Qry.CachedUpdates := true;
    DM.TrWrite.StartTransaction;
    try
      Qry.Delete;
      if Qry.ApplyUpdates = 0 then
        Qry.CommitUpdates;
      DM.TrWrite.Commit;
      Qry.Refresh;
    except
      DM.TrWrite.Rollback;
    end;
  end;
end;

procedure TOperation.ExportToExcel(gridcha: TcxGrid);
begin
  var fname := ProgramPath + pathdelim + 'tmp\' + formatdatetime('DDMMYYYY_HHMMSS', now) + '.xlsx';
  try
    ExportGridToXLSX(fname, gridcha, true, true, true);
  finally
    shellexecute(1, 'open', pchar(fname), nil, nil, SW_SHOWNORMAL);
  end;
end;

function TOperation.QuyuqColor(Color: TColor; Percent: Byte): TColor;
begin

end;

function TOperation.SuyuqColor(Color: TColor; Percent: Byte): TColor;
begin

end;

{ TDraw }

procedure TDraw.WorkingHours(Grid: TDrawGrid; Rect: TRect; wh: string; Col, Row: integer);
var
  s: string;
  index: Integer;
begin
  if (Col > 0) and (Row > 0) then begin
    index := (Col - 1) * 8 + Row;
    if wh[index] = '1' then
      Draw.V(Grid.Canvas, Rect)
    else
      Draw.X(Grid.Canvas, Rect);
  end
  else begin
    Grid.Canvas.Brush.color := Grid.FixedColor;
    Grid.Canvas.FillRect(Rect);
    if (Col = 0) and (Row > 0) then begin
      s := Row.ToString;
      Grid.Canvas.TextRect(Rect, s, [tfcenter, tfVerticalCenter, tfSingleLine]);
    end;
    if (Col > 0) and (Row = 0) then begin
      s := KunQisqa[Col];
      Grid.Canvas.TextRect(Rect, s, [tfcenter, tfVerticalCenter, tfSingleLine]);
    end;
  end;
end;

function TDraw.WH(canvas: TCanvas; rect: TRect; wh: string; chegara: integer): boolean;
var
  IVCount: Integer;
  i, j: byte;
begin
  canvas.FillRect(rect);
  var x1 := rect.Left;
  var x2 := rect.Left + rect.Width - chegara - 2;
  var y1 := rect.top + chegara;
  var y2 := rect.Top + 25;
  IVCount := 0;
  for i := 1 to 6 do begin
    canvas.pen.Color := rgb(150, 150, 150);
    canvas.Rectangle(x2 - 29 + i * 4, y1, x2 - 24 + i * 4, y1 + 26);
    for j := 1 to 8 do begin
      if wh[(i - 1) * 8 + j] = '1' then begin
        canvas.pen.Color := rgb(75, 255, 75);
        canvas.brush.Color := rgb(75, 255, 75);

        canvas.MoveTo(x2 - 28 + i * 4, y1 + j * 3 - 2);
        canvas.LineTo(x2 - 25 + i * 4, y1 + j * 3 - 2);

        canvas.MoveTo(x2 - 28 + i * 4, y1 + j * 3 - 1);
        canvas.LineTo(x2 - 25 + i * 4, y1 + j * 3 - 1);

        canvas.MoveTo(x2 - 28 + i * 4, y1 + j * 3);
        canvas.LineTo(x2 - 25 + i * 4, y1 + j * 3);

        IVCount := IVCount + 1;
      end
      else begin
        canvas.pen.Color := rgb(255, 75, 75);
        canvas.brush.Color := rgb(255, 75, 75);

        canvas.MoveTo(x2 - 28 + i * 4, y1 + j * 3 - 2);
        canvas.LineTo(x2 - 25 + i * 4, y1 + j * 3 - 2);

        canvas.MoveTo(x2 - 28 + i * 4, y1 + j * 3 - 1);
        canvas.LineTo(x2 - 25 + i * 4, y1 + j * 3 - 1);

        canvas.MoveTo(x2 - 28 + i * 4, y1 + j * 3);
        canvas.LineTo(x2 - 25 + i * 4, y1 + j * 3);

      end;
    end;
  end;
  canvas.brush.Style := bsClear;
  canvas.TextOut(rect.Left + 30, rect.Top + 5, IVCount.ToString);
end;

procedure TDraw.V(Canvas: TCanvas; Rect: TRect);
var
  WCenter, HCenter: integer;
begin
  with Canvas do begin
    Brush.Color := rgb(175, 255, 175);
    FillRect(Rect);
    Pen.Color := RGB(0, 150, 0);
    WCenter := Rect.CenterPoint.X - 2;
    HCenter := Rect.CenterPoint.Y;
    MoveTo(WCenter - 3, HCenter);
    LineTo(WCenter, HCenter + 3);
    LineTo(WCenter + 6, HCenter - 6);
  end;
end;

procedure TDraw.X(Canvas: TCanvas; Rect: TRect);
var
  HCenter, WCenter: Integer;
begin
  with Canvas do begin
    Brush.Color := rgb(255, 175, 175);
    FillRect(Rect);
    Pen.Color := clRed;
    WCenter := Rect.CenterPoint.X - 1;
    HCenter := Rect.CenterPoint.Y;
    MoveTo(WCenter - 3, HCenter - 3);
    LineTo(WCenter + 4, HCenter + 4);
    MoveTo(WCenter + 3, HCenter - 3);
    LineTo(WCenter - 4, HCenter + 4);
  end;
end;

procedure TDM.GridMouseToCell(Sender: TObject; X, Y: integer; var Acol, Arow: integer; var Rect: TRect);
var
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
begin
  Site := Sender as TcxGridSite;
  HitTest := Site.GridView.ViewInfo.GetHitTest(X, Y);
  Acol := -2;
  Arow := -2;
  Rect.Left := 0;
  Rect.Top := 0;
  if HitTest is TcxGridRecordCellHitTest then begin
    Acol := TcxGridRecordCellHitTest(HitTest).item.Index;
    Arow := TcxGridRecordCellHitTest(HitTest).GridRecord.Index;
    Rect := HitTest.ViewInfo.ClientBounds;
  end;
  if HitTest is TcxGridColumnHeaderHitTest then begin
    Acol := TcxGridColumnHeaderHitTest(HitTest).column.Index;
    Arow := -1
  end;
end;

procedure TDM.QClassroomsWorkingHoursGetText(Sender: TField; var Text: string; DisplayText: Boolean);
var
  Data: TBytes;
  s: string;
begin
  Data := (Sender as TBlobField).AsBytes;
  if Length(Data) > 0 then begin
    s := TEncoding.GetEncoding(1252).GetString(Data);
    Text := s;
  end
  else
    Text := '';
end;

procedure TDM.QGroupsWorkingHoursGetText(Sender: TField; var Text: string; DisplayText: Boolean);
var
  Data: TBytes;
  s: string;
begin
  Data := (Sender as TBlobField).AsBytes;
  if Length(Data) > 0 then begin
    s := TEncoding.GetEncoding(1252).GetString(Data);
    Text := s;
  end
  else
    Text := '';
end;

procedure TDM.QTeachersWorkingHoursGetText(Sender: TField; var Text: string; DisplayText: Boolean);
var
  Data: TBytes;
  s: string;
begin
  Data := (Sender as TBlobField).AsBytes;
  if Length(Data) > 0 then begin
    s := TEncoding.GetEncoding(1252).GetString(Data);
    Text := s;
  end
  else
    Text := '';
end;

procedure TDM.tmr1Timer(Sender: TObject);
begin
  if FGroups <> nil then
    if FGroups.CWeek.ItemIndex <> Weeks.index then
      FGroups.CWeek.ItemIndex := Weeks.index;

  if FClassrooms <> nil then
    if FClassrooms.CWeek.ItemIndex <> Weeks.index then
      FClassrooms.CWeek.ItemIndex := Weeks.index;

end;

{ TCalculate }

function TCalculate.BinToChar(s: string): Char;
var
  i, Value: Integer;
begin
  Value := 0;
  for i := 1 to 8 do begin
    // Har bir bitta bitni chapga siljitib, qiymatga qo‘shamiz
    Value := Value shl 1; // 2 ga ko‘paytirish (bitni chapga siljitish)
    if s[i] = '1' then
      Value := Value or 1; // oxirgi bitni 1 qilamiz
  end;
  Result := Chr(Value);
end;

function TCalculate.BinToOlti(s: string): string;
var
  i: byte;
  s2: string;
begin
  Result := '';
  for i := 0 to 5 do begin
    s2 := Copy(s, i * 8 + 1, 8);
    Result := Result + BinToChar(s2);
  end;
end;

function TCalculate.CharToBin(c: Char): string;
var
  i: byte;
begin
  Result := '';
  for i := 7 downto 0 do
    Result := Result + IntToStr((ord(c) shr i) and 1);
end;

function TCalculate.OltiToBin(s: string): string;
var
  i: byte;
  s2: string;
begin
  Result := '';
  for i := 1 to 6 do
    Result := Result + CharToBin(s[i]);
end;

function TCalculate.StringToWorkHours(s: string): TWorkHours;
var
  i, j: byte;
  s2: string;
begin
  for i := 1 to 6 do begin
    s2 := CharToBin(s[i]);
    for j := 1 to 8 do
      Result.T[i, j] := s2[j] = '1';
  end;
end;

function TCalculate.WorkHoursToString(WH: TWorkHours): string;
var
  i, j: Byte;
  s: string;
begin
  Result := '';
  for i := 1 to 6 do begin
    s := '';
    for j := 1 to 8 do
      if WH.T[i, j] then
        s := s + '1'
      else
        s := s + '0';
    Result := Result + BinToChar(s);
  end;
end;

function TCalculate.Week: Byte;
var
  i: Integer;
begin
  Result := 0;
  try
    Weeks.count := dm.FSInstitution.FieldByName('WeekCount').AsInteger;
    Weeks.Week[0].FirstDay := dm.FSInstitution.FieldByName('FirstMondayOfStart').AsInteger;
    Weeks.Week[0].LastDay := Weeks.Week[0].FirstDay + 6;

    for i := 1 to Weeks.count - 1 do begin
      Weeks.Week[i].FirstDay := Weeks.Week[0].FirstDay + i * 7;
      Weeks.Week[i].LastDay := Weeks.Week[0].LastDay + i * 7;
    end;
    Result := Weeks.count;
    Weeks.index := 1;
  except
    Result := 0;
  end;
end;

{ TWeek }

function TWeek.ToString: string;
begin
  Result := FormatDateTime('dd.mm', FirstDay) + ' - ' + FormatDateTime('dd.mm.yyyy', LastDay);
end;

{ TTranslate }

function TTranslate.l(n: integer): string;
var
  s: string;
begin
  Result := n.ToString;
  s := Dict.ReadString(DictName, Result, '');
  Result := s;
end;

procedure TTranslate.LoadDayNames;
begin
  for var i := 1 to 7 do begin
    Day[i].Name := Translate.l(-(4 + i));
    Day[i].Short := Translate.l(-(11 + i));
  end;
end;

function TTranslate.N(n, Index: integer): string;
var
  s: string;
  i, j: word;
begin
  Result := '';
  s := Translate.l(n);
  j := 0;
  for i := 1 to s.Length do
    if s[i] = ';' then
      inc(j)
    else if j = Index - 1 then
      Result := Result + s[i];
end;

procedure TTranslate.SaveDictName;
var
  f: textfile;
  s: string;
begin
  s := UserProfilePath + PathDelim + Translate.Text(0, 'pr') + PathDelim + Translate.Text(1, 'pr');
  assignfile(f, s);
  rewrite(f);
  writeln(f, DictName);
  closefile(f);
end;

function TTranslate.Text(n: integer; t: string): string;
var
  s: string;
begin
  Result := n.ToString;
  s := Dict.ReadString(t, Result, '');
  Result := s;
end;

end.

