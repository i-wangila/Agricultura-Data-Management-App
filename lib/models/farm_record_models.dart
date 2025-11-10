import 'package:flutter/material.dart';

// Base Record Model
abstract class FarmRecord {
  final String id;
  final DateTime date;
  final String notes;

  FarmRecord({required this.id, required this.date, required this.notes});
}

// Vaccination Record
class VaccinationRecord extends FarmRecord {
  final String animalId;
  final String animalType;
  final String vaccineName;
  final String batchNumber;
  final DateTime nextDueDate;
  final String veterinarian;
  final double cost;

  VaccinationRecord({
    required super.id,
    required super.date,
    required super.notes,
    required this.animalId,
    required this.animalType,
    required this.vaccineName,
    required this.batchNumber,
    required this.nextDueDate,
    required this.veterinarian,
    required this.cost,
  });
}

// Breeding/Servicing Record
class BreedingRecord extends FarmRecord {
  final String animalId;
  final String animalName;
  final String breedingMethod; // Natural, AI
  final String bullId;
  final DateTime expectedCalvingDate;
  final String veterinarian;
  final double cost;
  final String status; // Confirmed, Pending, Failed

  BreedingRecord({
    required super.id,
    required super.date,
    required super.notes,
    required this.animalId,
    required this.animalName,
    required this.breedingMethod,
    required this.bullId,
    required this.expectedCalvingDate,
    required this.veterinarian,
    required this.cost,
    required this.status,
  });
}

// Calving Record
class CalvingRecord extends FarmRecord {
  final String motherId;
  final String motherName;
  final String calfId;
  final String calfGender;
  final double birthWeight;
  final String calvingEase; // Easy, Assisted, Difficult
  final String calfHealth; // Healthy, Weak, Sick
  final bool retained; // Keep or Sell
  final String veterinarian;

  CalvingRecord({
    required super.id,
    required super.date,
    required super.notes,
    required this.motherId,
    required this.motherName,
    required this.calfId,
    required this.calfGender,
    required this.birthWeight,
    required this.calvingEase,
    required this.calfHealth,
    required this.retained,
    required this.veterinarian,
  });
}

// Medical Treatment Record
class MedicalRecord extends FarmRecord {
  final String animalId;
  final String animalType;
  final String diagnosis;
  final String treatment;
  final String medication;
  final String dosage;
  final int treatmentDays;
  final DateTime withdrawalDate;
  final String veterinarian;
  final double cost;

  MedicalRecord({
    required super.id,
    required super.date,
    required super.notes,
    required this.animalId,
    required this.animalType,
    required this.diagnosis,
    required this.treatment,
    required this.medication,
    required this.dosage,
    required this.treatmentDays,
    required this.withdrawalDate,
    required this.veterinarian,
    required this.cost,
  });
}

// Feed Record
class FeedRecord extends FarmRecord {
  final String feedType;
  final double quantity;
  final String unit;
  final String supplier;
  final double costPerUnit;
  final double totalCost;
  final String batchNumber;

  FeedRecord({
    required super.id,
    required super.date,
    required super.notes,
    required this.feedType,
    required this.quantity,
    required this.unit,
    required this.supplier,
    required this.costPerUnit,
    required this.totalCost,
    required this.batchNumber,
  });
}

// Milk Production Record
class MilkProductionRecord extends FarmRecord {
  final String cowId;
  final String cowName;
  final double morningYield;
  final double eveningYield;
  final double totalYield;
  final String quality; // Good, Fair, Poor
  final double fatContent;
  final String destination; // Sold, Home Use, Calf

  MilkProductionRecord({
    required super.id,
    required super.date,
    required super.notes,
    required this.cowId,
    required this.cowName,
    required this.morningYield,
    required this.eveningYield,
    required this.totalYield,
    required this.quality,
    required this.fatContent,
    required this.destination,
  });
}

// Market/Sales Record
class MarketRecord extends FarmRecord {
  final String productType; // Milk, Eggs, Livestock, Crops
  final String productName;
  final double quantity;
  final String unit;
  final double pricePerUnit;
  final double totalAmount;
  final String buyer;
  final String paymentMethod;
  final String paymentStatus;

  MarketRecord({
    required super.id,
    required super.date,
    required super.notes,
    required this.productType,
    required this.productName,
    required this.quantity,
    required this.unit,
    required this.pricePerUnit,
    required this.totalAmount,
    required this.buyer,
    required this.paymentMethod,
    required this.paymentStatus,
  });
}

// Equipment Maintenance Record
class MaintenanceRecord extends FarmRecord {
  final String equipmentName;
  final String equipmentId;
  final String maintenanceType; // Routine, Repair, Emergency
  final String issue;
  final String actionTaken;
  final String technician;
  final double cost;
  final DateTime nextServiceDate;
  final String status; // Completed, Pending, In Progress

  MaintenanceRecord({
    required super.id,
    required super.date,
    required super.notes,
    required this.equipmentName,
    required this.equipmentId,
    required this.maintenanceType,
    required this.issue,
    required this.actionTaken,
    required this.technician,
    required this.cost,
    required this.nextServiceDate,
    required this.status,
  });
}

// Crop Planting Record
class PlantingRecord extends FarmRecord {
  final String cropName;
  final String variety;
  final double acreage;
  final String fieldName;
  final String seedSource;
  final double seedQuantity;
  final String plantingMethod;
  final DateTime expectedHarvestDate;
  final double totalCost;

  PlantingRecord({
    required super.id,
    required super.date,
    required super.notes,
    required this.cropName,
    required this.variety,
    required this.acreage,
    required this.fieldName,
    required this.seedSource,
    required this.seedQuantity,
    required this.plantingMethod,
    required this.expectedHarvestDate,
    required this.totalCost,
  });
}

// Harvest Record
class HarvestRecord extends FarmRecord {
  final String cropName;
  final String fieldName;
  final double quantity;
  final String unit;
  final String quality;
  final double yieldPerAcre;
  final String storage;
  final double estimatedValue;

  HarvestRecord({
    required super.id,
    required super.date,
    required super.notes,
    required this.cropName,
    required this.fieldName,
    required this.quantity,
    required this.unit,
    required this.quality,
    required this.yieldPerAcre,
    required this.storage,
    required this.estimatedValue,
  });
}

// Pest & Disease Record
class PestDiseaseRecord extends FarmRecord {
  final String cropOrAnimal;
  final String affectedArea;
  final String pestOrDisease;
  final String severity; // Low, Medium, High
  final String treatment;
  final String chemicalUsed;
  final double dosage;
  final double cost;
  final String applicator;
  final DateTime withdrawalPeriodEnd;

  PestDiseaseRecord({
    required super.id,
    required super.date,
    required super.notes,
    required this.cropOrAnimal,
    required this.affectedArea,
    required this.pestOrDisease,
    required this.severity,
    required this.treatment,
    required this.chemicalUsed,
    required this.dosage,
    required this.cost,
    required this.applicator,
    required this.withdrawalPeriodEnd,
  });
}

// Labor Record
class LaborRecord extends FarmRecord {
  final String workerName;
  final String taskPerformed;
  final double hoursWorked;
  final double ratePerHour;
  final double totalPay;
  final String paymentStatus;
  final String supervisor;

  LaborRecord({
    required super.id,
    required super.date,
    required super.notes,
    required this.workerName,
    required this.taskPerformed,
    required this.hoursWorked,
    required this.ratePerHour,
    required this.totalPay,
    required this.paymentStatus,
    required this.supervisor,
  });
}

// Weather Record
class WeatherRecord extends FarmRecord {
  final double temperature;
  final double rainfall;
  final String conditions;
  final double humidity;
  final String windSpeed;
  final String impact; // Positive, Negative, Neutral

  WeatherRecord({
    required super.id,
    required super.date,
    required super.notes,
    required this.temperature,
    required this.rainfall,
    required this.conditions,
    required this.humidity,
    required this.windSpeed,
    required this.impact,
  });
}

// Record Category Model
class RecordCategory {
  final String id;
  final String name;
  final String description;
  final IconData icon;
  final Color color;
  final int count;

  RecordCategory({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
    required this.count,
  });
}
