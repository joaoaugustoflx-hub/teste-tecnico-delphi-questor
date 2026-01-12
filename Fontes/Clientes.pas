unit Clientes;

interface

type
  TClientes = class
    private
    FIdCliente: Integer;
    FNome: string;
    FCPF: string;
  public
    property IdCliente: Integer read FIdCliente write FIdCliente;
    property Nome: string read FNome write FNome;
    property CPF: string read FCPF write FCPF;
  end;


implementation




end.
