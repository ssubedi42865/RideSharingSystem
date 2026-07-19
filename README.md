# Ride Sharing System — OOP Implementation (C++ & Smalltalk)

This repository contains a class-based Ride Sharing System implemented in both **C++** and **GNU Smalltalk**, demonstrating three core Object-Oriented Programming principles: **Encapsulation**, **Inheritance**, and **Polymorphism**.

## Structure
```
cpp/ride_sharing.cpp        - C++ implementation
smalltalk/ride_sharing.st   - GNU Smalltalk implementation
```

## Running the code

### C++
```bash
g++ -std=c++17 -o ride_sharing cpp/ride_sharing.cpp
./ride_sharing
```

### Smalltalk (GNU Smalltalk)
```bash
gst smalltalk/ride_sharing.st
```

## Design Overview
- **Ride** (base class): rideID, pickupLocation, dropoffLocation, distance; `fare()` and `rideDetails()`
- **StandardRide / PremiumRide** (subclasses): override `fare()` with different per-mile rates
- **Driver**: private `assignedRides` list, `addRide()`, `getDriverInfo()`
- **Rider**: private `requestedRides` list, `requestRide()`, `viewRides()`
- Polymorphism demonstrated by storing mixed ride types in a single collection and invoking `fare()`/`rideDetails()` on each.
