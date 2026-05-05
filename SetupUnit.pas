unit SetupUnit;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes, System.IOUtils,
  System.UITypes, Vcl.Forms, Vcl.Controls, Vcl.StdCtrls, Vcl.Dialogs;

type
  TFrmSetup = class(TForm)
    lblInfo: TLabel;
    lblClient: TLabel;
    edtClientLib: TEdit;
    btnBrowse: TButton;
    btnAutoDetect: TButton;
    btnOk: TButton;
    btnCancel: TButton;
    dlgClientLib: TOpenDialog;
    procedure btnBrowseClick(Sender: TObject);
    procedure btnAutoDetectClick(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
  private
    class function FindFirebirdClientCandidate: string; static;
  public
    class function ExecuteSetup(AOwner: TComponent; var ClientLibPath: string): Boolean; static;
  end;

implementation

{$R *.dfm}

class function TFrmSetup.FindFirebirdClientCandidate: string;
var
  Candidate: string;
  Files: TArray<string>;
begin
  Result := '';

  Candidate := 'C:\Program Files\Firebird\Firebird_5_0\fbclient.dll';
  if FileExists(Candidate) then
    Exit(Candidate);

  Candidate := 'C:\Program Files\Firebird\Firebird_4_0\fbclient.dll';
  if FileExists(Candidate) then
    Exit(Candidate);

  Candidate := 'C:\Program Files\Firebird\Firebird_3_0\fbclient.dll';
  if FileExists(Candidate) then
    Exit(Candidate);

  if DirectoryExists('C:\Program Files\Firebird') then
  begin
    try
      Files := TDirectory.GetFiles('C:\Program Files\Firebird', 'fbclient.dll',
        TSearchOption.soAllDirectories);
      if Length(Files) > 0 then
        Exit(Files[0]);
    except
      // L'utente potra' selezionare manualmente la DLL.
    end;
  end;
end;

class function TFrmSetup.ExecuteSetup(AOwner: TComponent;
  var ClientLibPath: string): Boolean;
var
  Frm: TFrmSetup;
begin
  Result := False;
  Frm := TFrmSetup.Create(AOwner);
  try
    Frm.edtClientLib.Text := ClientLibPath;
    if Trim(Frm.edtClientLib.Text) = '' then
      Frm.edtClientLib.Text := FindFirebirdClientCandidate;

    Result := Frm.ShowModal = mrOk;
    if Result then
      ClientLibPath := Trim(Frm.edtClientLib.Text);
  finally
    Frm.Free;
  end;
end;

procedure TFrmSetup.btnAutoDetectClick(Sender: TObject);
var
  Candidate: string;
begin
  Candidate := FindFirebirdClientCandidate;
  if Candidate = '' then
    ShowMessage('Nessuna fbclient.dll trovata automaticamente. Selezionala manualmente.')
  else
    edtClientLib.Text := Candidate;
end;

procedure TFrmSetup.btnBrowseClick(Sender: TObject);
begin
  if dlgClientLib.Execute then
    edtClientLib.Text := dlgClientLib.FileName;
end;

procedure TFrmSetup.btnOkClick(Sender: TObject);
begin
  if not FileExists(Trim(edtClientLib.Text)) then
  begin
    MessageDlg('Seleziona un file fbclient.dll valido.', mtWarning, [mbOK], 0);
    ModalResult := mrNone;
  end;
end;

end.
