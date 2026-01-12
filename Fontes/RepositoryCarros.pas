unit RepositoryCarros;

interface

uses
  Carros,
  FireDAC.Comp.Client;

type
  TCarroRepository = class
  private
    FQuery: TFDQuery;
  public
    constructor Create(AQuery: TFDQuery);
    procedure InserirDadosBD(const ACarro: TCarro);
    function ExecutarSql: TArray<Integer>;
  end;

implementation

{ TCarroRepository }

constructor TCarroRepository.Create(AQuery: TFDQuery);
begin
  FQuery := AQuery;
end;

procedure TCarroRepository.InserirDadosBD(const ACarro: TCarro);
begin
  FQuery.SQL.Clear;
  FQuery.SQL.Add(
    'INSERT INTO CARROS (MODELO, DT_LANCAMENTO) ' +
    'VALUES (:MODELO, :DT_LANCAMENTO)'
  );

  FQuery.ParamByName('MODELO').AsString := ACarro.Modelo;
  FQuery.ParamByName('DT_LANCAMENTO').AsDate   := ACarro.DT_LANCAMENTO;

  FQuery.ExecSQL;
end;

function TCarroRepository.ExecutarSql: TArray<Integer>;
var
  Lista: TArray<Integer>;
  I: Integer;
begin
  SetLength(Lista, 0);

  FQuery.SQL.Clear;
  FQuery.SQL.Add(
    'SELECT ID_CARRO ' +
    'FROM CARROS ' +
    'ORDER BY ID_CARRO DESC ' +
    'LIMIT 5'
  );

  FQuery.Open;

  I := 0;
  while not FQuery.Eof do
  begin
    SetLength(Lista, I + 1);
    Lista[I] := FQuery.FieldByName('ID_CARRO').AsInteger;
    Inc(I);
    FQuery.Next;
  end;

  Result := Lista;
end;

end.

