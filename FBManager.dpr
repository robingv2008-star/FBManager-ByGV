program FBManager;

uses
  Winapi.Windows,
  System.UITypes,
  Vcl.Dialogs,
  Vcl.Forms,
  MainUnit in 'MainUnit.pas' {FrmMain},
  FrmNewDBUnit in 'FrmNewDBUnit.pas' {FrmNewDB},
  FrmTableEditorUnit in 'FrmTableEditorUnit.pas' {FrmTableEditor},
  SetupUnit in 'SetupUnit.pas' {FrmSetup},
  HelpUnit in 'HelpUnit.pas' {FrmHelp};

{$R *.res}

var
  AppMutex: THandle;

begin
  AppMutex := CreateMutex(nil, True, 'FBManager_SingleInstance_Mutex');
  if (AppMutex = 0) or (GetLastError = ERROR_ALREADY_EXISTS) then
  begin
    if AppMutex <> 0 then
      CloseHandle(AppMutex);
    MessageDlg('FB Manager e'' gia'' in esecuzione.' + sLineBreak +
               'Non e'' possibile aprire due o piu'' istanze contemporaneamente,' + sLineBreak +
               'per evitare conflitti sul database e sulla struttura delle tabelle.',
               mtWarning, [mbOK], 0);
    Halt;
  end;

  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFrmMain, FrmMain);
  Application.CreateForm(TFrmNewDB, FrmNewDB);
  Application.CreateForm(TFrmTableEditor, FrmTableEditor);
  Application.CreateForm(TFrmHelp, FrmHelp);
  Application.Run;

  if AppMutex <> 0 then
    CloseHandle(AppMutex);
end.
