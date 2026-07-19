// ============================================================
// Ride Sharing System - C++ Implementation
// Demonstrates Encapsulation, Inheritance, and Polymorphism
// ============================================================

#include <iostream>
#include <vector>
#include <string>
#include <memory>
#include <iomanip>

// ------------------------------------------------------------
// Base Class: Ride
// Encapsulation: all core attributes are private and only
// reachable through public getters or protected access in
// derived classes.
// ------------------------------------------------------------
class Ride {
protected:
    int rideID;
    std::string pickupLocation;
    std::string dropoffLocation;
    double distance;   // in miles

private:
    double fareAmount; // computed and cached fare

public:
    Ride(int id, const std::string& pickup, const std::string& dropoff, double dist)
        : rideID(id), pickupLocation(pickup), dropoffLocation(dropoff),
          distance(dist), fareAmount(0.0) {}

    virtual ~Ride() = default;

    // Polymorphic method - overridden by every subclass
    virtual double fare() {
        fareAmount = distance * 1.50; // base rate per mile
        return fareAmount;
    }

    // Polymorphic method - overridden to add ride-type detail
    virtual void rideDetails() const {
        std::cout << "Ride #" << rideID
                  << " | From: " << pickupLocation
                  << " -> To: " << dropoffLocation
                  << " | Distance: " << distance << " miles";
    }

    int getRideID() const { return rideID; }
    double getDistance() const { return distance; }
    virtual std::string getRideType() const { return "Generic Ride"; }
};

// ------------------------------------------------------------
// Derived Class: StandardRide (Inheritance + Polymorphism)
// ------------------------------------------------------------
class StandardRide : public Ride {
private:
    static constexpr double RATE_PER_MILE = 1.75;
    static constexpr double BASE_FEE = 2.00;

public:
    StandardRide(int id, const std::string& pickup, const std::string& dropoff, double dist)
        : Ride(id, pickup, dropoff, dist) {}

    // Overridden fare calculation for standard rides
    double fare() override {
        return BASE_FEE + (distance * RATE_PER_MILE);
    }

    void rideDetails() const override {
        Ride::rideDetails();
        std::cout << " | Type: Standard | Fare: $"
                  << std::fixed << std::setprecision(2) << const_cast<StandardRide*>(this)->fare()
                  << std::endl;
    }

    std::string getRideType() const override { return "Standard Ride"; }
};

// ------------------------------------------------------------
// Derived Class: PremiumRide (Inheritance + Polymorphism)
// ------------------------------------------------------------
class PremiumRide : public Ride {
private:
    static constexpr double RATE_PER_MILE = 3.25;
    static constexpr double BASE_FEE = 5.00;
    static constexpr double LUXURY_SURCHARGE = 4.00;

public:
    PremiumRide(int id, const std::string& pickup, const std::string& dropoff, double dist)
        : Ride(id, pickup, dropoff, dist) {}

    // Overridden fare calculation for premium rides (higher per-mile rate)
    double fare() override {
        return BASE_FEE + LUXURY_SURCHARGE + (distance * RATE_PER_MILE);
    }

    void rideDetails() const override {
        Ride::rideDetails();
        std::cout << " | Type: Premium | Fare: $"
                  << std::fixed << std::setprecision(2) << const_cast<PremiumRide*>(this)->fare()
                  << std::endl;
    }

    std::string getRideType() const override { return "Premium Ride"; }
};

// ------------------------------------------------------------
// Driver Class (Encapsulation)
// assignedRides is private; only accessible via addRide() and
// getDriverInfo().
// ------------------------------------------------------------
class Driver {
private:
    int driverID;
    std::string name;
    double rating;
    std::vector<std::shared_ptr<Ride>> assignedRides; // private list

public:
    Driver(int id, const std::string& n, double r)
        : driverID(id), name(n), rating(r) {}

    void addRide(const std::shared_ptr<Ride>& ride) {
        assignedRides.push_back(ride);
    }

    void getDriverInfo() const {
        std::cout << "Driver #" << driverID << " - " << name
                  << " | Rating: " << rating
                  << " | Completed Rides: " << assignedRides.size() << std::endl;
        double totalEarnings = 0.0;
        for (auto& r : assignedRides) {
            totalEarnings += r->fare();
        }
        std::cout << "  Total Earnings: $" << std::fixed << std::setprecision(2)
                  << totalEarnings << std::endl;
    }

    size_t getRideCount() const { return assignedRides.size(); }
};

// ------------------------------------------------------------
// Rider Class (Encapsulation)
// requestedRides is private; only accessible via requestRide()
// and viewRides().
// ------------------------------------------------------------
class Rider {
private:
    int riderID;
    std::string name;
    std::vector<std::shared_ptr<Ride>> requestedRides; // private list

public:
    Rider(int id, const std::string& n) : riderID(id), name(n) {}

    void requestRide(const std::shared_ptr<Ride>& ride) {
        requestedRides.push_back(ride);
    }

    void viewRides() const {
        std::cout << "Rider #" << riderID << " - " << name << "'s Ride History:" << std::endl;
        for (auto& r : requestedRides) {
            std::cout << "  ";
            r->rideDetails();
        }
    }
};

// ------------------------------------------------------------
// Main - demonstrates the full system and polymorphism
// ------------------------------------------------------------
int main() {
    std::cout << "===== RIDE SHARING SYSTEM (C++) =====" << std::endl << std::endl;

    // Create a polymorphic collection of rides
    std::vector<std::shared_ptr<Ride>> rides;
    rides.push_back(std::make_shared<StandardRide>(101, "Downtown Chicago", "O'Hare Airport", 8.5));
    rides.push_back(std::make_shared<PremiumRide>(102, "Beverly Hills", "LAX Airport", 22.0));
    rides.push_back(std::make_shared<StandardRide>(103, "Brooklyn Heights", "Midtown Manhattan", 4.2));
    rides.push_back(std::make_shared<PremiumRide>(104, "Uptown", "Riverside Mall", 6.0));

    std::cout << "--- Polymorphic Ride Details (fare() and rideDetails()) ---" << std::endl;
    for (auto& r : rides) {
        r->rideDetails(); // calls the correct overridden version at runtime
    }
    std::cout << std::endl;

    // Create a driver and assign rides
    Driver driver(1, "Michael Johnson", 4.9);
    driver.addRide(rides[0]);
    driver.addRide(rides[1]);
    driver.addRide(rides[3]);

    std::cout << "--- Driver Information (Encapsulation) ---" << std::endl;
    driver.getDriverInfo();
    std::cout << std::endl;

    // Create a rider and request rides
    Rider rider(1, "Sarah Williams");
    rider.requestRide(rides[2]);
    rider.requestRide(rides[3]);

    std::cout << "--- Rider Information (Encapsulation) ---" << std::endl;
    rider.viewRides();
    std::cout << std::endl;

    std::cout << "===== END OF SIMULATION =====" << std::endl;
    return 0;
}
