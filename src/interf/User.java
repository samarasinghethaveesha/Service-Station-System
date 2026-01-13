/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package interf;

/**
 *
 * @author Deelaka
 */
class User {
    private int id;
    private String name;
    private String phone;
    private String idNumber;
    private String vehicleNumber;

    public User(int id, String name, String phone, String idNumber, String vehicleNumber) {
        this.id = id;
        this.name = name;
        this.phone = phone;
        this.idNumber = idNumber;
        this.vehicleNumber = vehicleNumber;
    }

    // Getters and toString() method for convenience
    public int getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public String getPhone() {
        return phone;
    }

    public String getIdNumber() {
        return idNumber;
    }

    public String getVehicleNumber() {
        return vehicleNumber;
    }

    @Override
    public String toString() {
        return "User{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", phone='" + phone + '\'' +
                ", idNumber='" + idNumber + '\'' +
                ", vehicleNumber='" + vehicleNumber + '\'' +
                '}';
    }
}