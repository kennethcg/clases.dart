class Vehiculo {
  // Atributos
  String placa;
  String tipo;
  String marca;
  String linea;
  int modelo;
  double cilindraje;
  String numeroMotor;
  String serieMotor;
  String numeroChasis;
  int capacidadPasajerosToneladas;

  // Constructor
  Vehiculo(
    this.placa,
    this.tipo,
    this.marca,
    this.linea,
    this.modelo,
    this.cilindraje,
    this.numeroMotor,
    this.serieMotor,
    this.numeroChasis,
    this.capacidadPasajerosToneladas,
  );

  // Copy constructor
  Vehiculo.copy(Vehiculo v)
    : placa = v.placa,
      tipo = v.tipo,
      marca = v.marca,
      linea = v.linea,
      modelo = v.modelo,
      cilindraje = v.cilindraje,
      numeroMotor = v.numeroMotor,
      serieMotor = v.serieMotor,
      numeroChasis = v.numeroChasis,
      capacidadPasajerosToneladas = v.capacidadPasajerosToneladas;

  // Método mostrar
  void mostrar() {
    print('┌─────────────────────────────────────────┐');
    print('│              DATOS DEL VEHÍCULO          │');
    print('├─────────────────────────────────────────┤');
    print('│ Placa:                    $placa');
    print('│ Tipo:                     $tipo');
    print('│ Marca:                    $marca');
    print('│ Línea:                    $linea');
    print('│ Modelo:                   $modelo');
    print('│ Cilindraje:               $cilindraje');
    print('│ Número de motor:          $numeroMotor');
    print('│ Serie del motor:          $serieMotor');
    print('│ Número de chasis:         $numeroChasis');
    print('│ Capacidad pasajeros/ton:  $capacidadPasajerosToneladas');
    print('└─────────────────────────────────────────┘');
  }
}

void main() {
  // Objeto 1
  Vehiculo v1 = Vehiculo(
    'ABC123',
    'Automóvil',
    'Toyota',
    'Corolla',
    2022,
    1800.0,
    'MOT-001',
    'SER-001',
    'CHA-001',
    5,
  );

  // Objeto 2
  Vehiculo v2 = Vehiculo(
    'XYZ789',
    'Camioneta',
    'Ford',
    'Ranger',
    2021,
    2500.0,
    'MOT-002',
    'SER-002',
    'CHA-002',
    3,
  );

  // Objeto 3 (usando copy constructor a partir de v1)
  Vehiculo v3 = Vehiculo.copy(v1);
  v3.placa = 'COP456';
  v3.marca = 'Chevrolet';
  v3.linea = 'Spark';
  v3.modelo = 2023;
  v3.cilindraje = 1000.0;

  // Mostrar los tres objetos
  v1.mostrar();
  v2.mostrar();
  v3.mostrar();
}
