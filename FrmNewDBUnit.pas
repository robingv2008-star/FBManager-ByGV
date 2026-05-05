unit FrmNewDBUnit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Buttons, System.IOUtils;

type
  TFrmNewDB = class(TForm)
    edtPath: TEdit;
    SaveDlg: TSaveDialog;
    cmbCharset: TComboBox;
    cmbPageSize: TComboBox;
    edtUser: TEdit;
    edtPass: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    btnOK: TBitBtn;
    btnCancel: TBitBtn;
    cmbDialect: TComboBox;
    Label6: TLabel;
    btnBrowse: TBitBtn;
    procedure btnOKClick(Sender: TObject);
    procedure btnBrowseClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmNewDB: TFrmNewDB;

implementation

{$R *.dfm}

procedure TFrmNewDB.btnBrowseClick(Sender: TObject);
begin
   if SaveDlg.Execute then
    edtPath.Text := SaveDlg.FileName;
end;

procedure TFrmNewDB.btnOKClick(Sender: TObject);
var
  FileName: string;
begin
  FileName := Trim(edtPath.Text);

  // 1. Controllo: il percorso non può essere vuoto
  if FileName = '' then
  begin
    ShowMessage('Attenzione: Devi specificare un percorso e un nome file!');
    edtPath.SetFocus;
    Exit; // Non chiude la finestra
  end;

  // 2. Controllo Estensione: Se manca .fdb, la aggiungiamo noi
  if not SameText(ExtractFileExt(FileName), '.fdb') then
    FileName := FileName + '.fdb';

  // Aggiorniamo l'Edit con il nome corretto (così il Main lo legge giusto)
  edtPath.Text := FileName;

  // 3. Controllo Cartella: Se la cartella non esiste, la creiamo
  if not DirectoryExists(ExtractFilePath(FileName)) then
  begin
    if not ForceDirectories(ExtractFilePath(FileName)) then
    begin
      ShowMessage('Impossibile creare la cartella: ' + ExtractFilePath(FileName));
      Exit;
    end;
  end;

  // Se siamo arrivati qui, tutto è perfetto!
  ModalResult := mrOk; // Questa riga chiude la form e restituisce OK al Main
end;

end.
