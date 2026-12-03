class CalibrationPair {
  const CalibrationPair({
    required this.controlCelsius,
    required this.readCelsius,
  });

  final double controlCelsius;
  final double readCelsius;
}

class RawLoggerReading {
  const RawLoggerReading({
    required this.minutesFromStart,
    required this.readCelsius,
  });

  final int minutesFromStart;
  final double readCelsius;
}

class CalibratedReading {
  const CalibratedReading({
    required this.minutesFromStart,
    required this.temperatureCelsius,
    this.seCelsius,
  });

  final int minutesFromStart;
  final double temperatureCelsius;
  final double? seCelsius;
}

class DataloggerCalibration {
  const DataloggerCalibration({
    required this.pairCount,
    required this.seriesCount,
    required this.corrected,
  });

  final int pairCount;
  final int seriesCount;
  final List<CalibratedReading> corrected;
}
