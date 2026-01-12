unit ClienteController;

interface

uses Clientes, RepositoryCliente, SysUtils, uDM;

type
  TClienteController = class
  private
    FRepository: TClienteRepository;
    function GerarCPF: string;
  public
    constructor Create;
    destructor Destroy; override;

    procedure InserirClientes;
  end;

implementation

{ TClienteController }

constructor TClienteController.Create;
begin
  inherited Create;
  FRepository := TClienteRepository.Create(DM.FDQuery);
end;

destructor TClienteController.Destroy;
begin
  FRepository.Free;
  inherited;
end;

procedure TClienteController.InserirClientes;
var
  I: Integer;
  Cliente: TClientes;
  NovoCPF:String;
begin
  Randomize;
  I := 0;

  while I < 5 do
  begin
    Cliente := TClientes.Create;
    try
      Cliente.Nome := 'Cliente ' + Chr(Ord('A') + Random(26));
      NovoCPF := GerarCPF;

      if not FRepository.VerificaCPF(NovoCPF) then
      begin
        Cliente.CPF := NovoCPF;
        FRepository.InserirDadosBD(Cliente);
        Inc(I);
      end;

    finally
      Cliente.Free;
    end;
  end;
end;

function TClienteController.GerarCPF: string;
var
  I: Integer;
  CPF: string;
begin
  CPF := '0';
  for I := 1 to 10 do
    CPF := CPF + IntToStr(Random(10));
  Result := CPF;
end;

end.
