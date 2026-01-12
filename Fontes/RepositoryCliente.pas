unit RepositoryCliente;

interface

uses
  Clientes,
  FireDAC.Comp.Client;

type
  TClienteRepository = class
  private
    FQuery: TFDQuery;
  public
    constructor Create(AQuery: TFDQuery);
    procedure InserirDadosBD(const ACliente: TClientes);
    function VerificaCPF(const ACPf: string): Boolean;
    function ExecutarSql: TArray<Integer>;
  end;

implementation

{ TClienteRepository }

constructor TClienteRepository.Create(AQuery: TFDQuery);
begin
  FQuery := AQuery;
end;

procedure TClienteRepository.InserirDadosBD(const ACliente: TClientes);
begin
  FQuery.Close;
  FQuery.SQL.Clear;
  FQuery.SQL.Add(
    'INSERT INTO CLIENTES (NOME, CPF) ' +
    'VALUES (:NOME, :CPF)'
  );

  FQuery.ParamByName('NOME').AsString        := ACliente.Nome;
  FQuery.ParamByName('CPF').AsString         := ACliente.CPF;

  FQuery.ExecSQL;
end;

function TClienteRepository.VerificaCPF(const ACPf: string): Boolean;
begin
  FQuery.Close;
  FQuery.SQL.Clear;
  FQuery.SQL.Add('SELECT 1 FROM CLIENTES WHERE CPF = :CPF');
  FQuery.ParamByName('CPF').AsString := ACPf;
  FQuery.Open;
  Result := not FQuery.IsEmpty;
end;

function TClienteRepository.ExecutarSql: TArray<Integer>;
var
  Lista: TArray<Integer>;
  I: Integer;
begin
  SetLength(Lista, 0);

  FQuery.Close;
  FQuery.SQL.Clear;
  FQuery.SQL.Add(
    'SELECT ID_CLIENTE ' +
    'FROM CLIENTES ' +
    'ORDER BY ID_CLIENTE DESC ' +
    'LIMIT 5'
  );

  FQuery.Open;

  I := 0;
  while not FQuery.Eof do
  begin
    SetLength(Lista, I + 1);
    Lista[I] := FQuery.FieldByName('ID_CLIENTE').AsInteger;
    Inc(I);
    FQuery.Next;
  end;

  Result := Lista;
end;

end.

