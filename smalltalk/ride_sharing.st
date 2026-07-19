"============================================================
 Ride Sharing System - GNU Smalltalk Implementation
 Demonstrates Encapsulation, Inheritance, and Polymorphism
============================================================"

"------------------------------------------------------------
 Base Class: Ride
 Encapsulation: instance variables (rideID, pickupLocation,
 dropoffLocation, distance) are private by default in
 Smalltalk: they are only accessible through accessor methods.
------------------------------------------------------------"
Object subclass: #Ride
    instanceVariableNames: 'rideID pickupLocation dropoffLocation distance'
    classVariableNames: ''
    poolDictionaries: ''
    category: 'RideSharingSystem'.

Ride class extend [
    "Class-side constructor"
    rideID: anID pickup: aPickup dropoff: aDropoff distance: aDistance [
        | ride |
        ride := self new.
        ride setRideID: anID pickup: aPickup dropoff: aDropoff distance: aDistance.
        ^ride
    ]
].

Ride extend [
    setRideID: anID pickup: aPickup dropoff: aDropoff distance: aDistance [
        rideID := anID.
        pickupLocation := aPickup.
        dropoffLocation := aDropoff.
        distance := aDistance.
    ]

    "Accessors (encapsulated access to private state)"
    rideID [ ^rideID ]
    pickupLocation [ ^pickupLocation ]
    dropoffLocation [ ^dropoffLocation ]
    distance [ ^distance ]

    "Polymorphic method - base fare calculation, overridden by subclasses"
    fare [
        ^distance * 2
    ]

    rideType [
        ^'Generic Ride'
    ]

    "Polymorphic method - overridden by subclasses to add ride-type detail"
    rideDetails [
        Transcript
            show: 'Ride #'; show: rideID printString;
            show: ' | From: '; show: pickupLocation;
            show: ' -> To: '; show: dropoffLocation;
            show: ' | Distance: '; show: distance printString; show: ' miles';
            show: ' | Type: '; show: self rideType;
            show: ' | Fare: $'; show: self fare printString;
            cr.
    ]

    
    
].

"------------------------------------------------------------
 Derived Class: StandardRide (Inheritance + Polymorphism)
------------------------------------------------------------"
Ride subclass: #StandardRide
    instanceVariableNames: ''
    classVariableNames: ''
    poolDictionaries: ''
    category: 'RideSharingSystem'.

StandardRide extend [
    "Overridden fare calculation for standard rides"
    fare [
        ^2+ (self distance * 2)
    ]

    rideType [
        ^'Standard'
    ]
].

"------------------------------------------------------------
 Derived Class: PremiumRide (Inheritance + Polymorphism)
------------------------------------------------------------"
Ride subclass: #PremiumRide
    instanceVariableNames: ''
    classVariableNames: ''
    poolDictionaries: ''
    category: 'RideSharingSystem'.

PremiumRide extend [
    "Overridden fare calculation for premium rides (higher per-mile rate)"
    fare [
        ^5 + 4 + (self distance * 3)
    ]

    rideType [
        ^'Premium'
    ]
].

"------------------------------------------------------------
 Driver Class (Encapsulation)
 assignedRides is a private instance variable, reachable only
 through addRide: and getDriverInfo.
------------------------------------------------------------"
Object subclass: #Driver
    instanceVariableNames: 'driverID name rating assignedRides'
    classVariableNames: ''
    poolDictionaries: ''
    category: 'RideSharingSystem'.

Driver class extend [
    driverID: anID name: aName rating: aRating [
        | driver |
        driver := self new.
        driver setDriverID: anID name: aName rating: aRating.
        ^driver
    ]
].

Driver extend [
    setDriverID: anID name: aName rating: aRating [
        driverID := anID.
        name := aName.
        rating := aRating.
        assignedRides := OrderedCollection new.
    ]

    "Public method to add a ride - the only way to modify assignedRides"
    addRide: aRide [
        assignedRides add: aRide.
    ]

    "Public method exposing summarized driver info without exposing the list itself"
    getDriverInfo [
        | total |
        total := 0.
        Transcript
            show: 'Driver #'; show: driverID printString;
            show: ' - '; show: name;
            show: ' | Rating: '; show: rating printString;
            show: ' | Completed Rides: '; show: assignedRides size printString;
            cr.
        assignedRides do: [ :r | total := total + r fare ].
        total := (total * 100) rounded / 100.0.
        Transcript show: '  Total Earnings: $'; show: total printString; cr.
    ]
].

"------------------------------------------------------------
 Rider Class (Encapsulation)
 requestedRides is a private instance variable, reachable only
 through requestRide: and viewRides.
------------------------------------------------------------"
Object subclass: #Rider
    instanceVariableNames: 'riderID name requestedRides'
    classVariableNames: ''
    poolDictionaries: ''
    category: 'RideSharingSystem'.

Rider class extend [
    riderID: anID name: aName [
        | rider |
        rider := self new.
        rider setRiderID: anID name: aName.
        ^rider
    ]
].

Rider extend [
    setRiderID: anID name: aName [
        riderID := anID.
        name := aName.
        requestedRides := OrderedCollection new.
    ]

    "Public method to add a ride - the only way to modify requestedRides"
    requestRide: aRide [
        requestedRides add: aRide.
    ]

    "Public method exposing ride history without exposing the list itself"
    viewRides [
        Transcript show: 'Rider #'; show: riderID printString;
            show: ' - '; show: name; show: '''s Ride History:'; cr.
        requestedRides do: [ :r | Transcript show: '  '. r rideDetails ].
    ]
].

"============================================================
 Main - demonstrates the full system and polymorphism
============================================================"
Transcript showCr: '===== RIDE SHARING SYSTEM (Smalltalk) ====='.
Transcript cr.

"Create a polymorphic collection of rides"
| rides driver1 rider1 |
rides := OrderedCollection new.
rides add: (StandardRide rideID: 101 pickup: 'Downtown Chicago' dropoff: 'O''Hare Airport' distance: 8).
rides add: (PremiumRide rideID: 102 pickup: 'Beverly Hills' dropoff: 'LAX Airport' distance: 22).
rides add: (StandardRide rideID: 103 pickup: 'Brooklyn Heights' dropoff: 'Midtown Manhattan' distance: 4).
rides add: (PremiumRide rideID: 104 pickup: 'Uptown' dropoff: 'Riverside Mall' distance: 6).

Transcript showCr: '--- Polymorphic Ride Details (fare and rideDetails) ---'.
rides do: [ :r | r rideDetails ].
Transcript cr.

"Create a driver and assign rides"
driver1 := Driver driverID: 1 name: 'Michael Johnson' rating: 5.
driver1 addRide: (rides at: 1).
driver1 addRide: (rides at: 2).
driver1 addRide: (rides at: 4).

Transcript showCr: '--- Driver Information (Encapsulation) ---'.
driver1 getDriverInfo.
Transcript cr.

"Create a rider and request rides"
rider1 := Rider riderID: 1 name: 'Sarah Williams'.
rider1 requestRide: (rides at: 3).
rider1 requestRide: (rides at: 4).

Transcript showCr: '--- Rider Information (Encapsulation) ---'.
rider1 viewRides.
Transcript cr.

Transcript showCr: '===== END OF SIMULATION ====='.
