# HOSPITAL MANAGEMENT SYSTEM USING JAVA AWT AND SWING

## **ABSTRACT**

The hospital management system maintains a collection of databases of various data like patient history, the details of the patients and doctors, regarding the status of available doctors, virtual pharmacy etc., and the primary aim of the project is to record all details of the doctor- patient diagnosis and treatment and store the data. Each user is given a unique id for the reference purpose, and there is even a provision for the allotment of rooms based on the intensity of severity of the illness, suffered by the patient.
		Moreover, there is also a facility for providing the data pertaining to the details of the doctor and the corresponding patient. For this purpose, a unique id along with a password is provided. The details of the patient and the doctor can be accessed by the admin. Also, the doctor can access a patient's medical history. And, the patients can access the information of the available doctors.
		This project offers a method to make the process of the hospital management system easy and available at any time. It is user- friendly and overcomes the complex difficulty faced by the manual mode of data storage, and provides a simple method that can be understood by all.

## **MODULE DESCRIPTION**

**1.** **ADMIN MODULE:**

 - Manage department of hospitals, patients, doctors, pharmacy, nurse etc.
 - Watch transaction reports of the patient payment.
 - Can view Doctor's details and Patients details.
 - Administrator has the access to entire database of Hospital Management System.

**2.** **DOCTOR MODULE:**

 - Records contains the personal information such as name, email, phone number, address, gender etc. Educational details lie qualification, specialization.
 - Manage patient account opening and updating.
 - Can view own profile.
 - Create and manage appointments with patients.
 - Can view patient's details.
 - Create prescription for patients
 - Provide medication for patients.
 - Records get automatically updated.

**3.** **PATIENT MODULE:**

 - Patients can know about the doctors.
 - Records include patient medical histories, prescribed medications, test results and appointment histories.
 - Records contain PII (Personal Identifiable Information) such as name date of birth, address, etc.
 - Patients can view medication history, operation history.
 - Can view admit history like bed, ward etc.
 - Records are automatically updated based on patients in-date and outdate.

**4.** **PHARMACY MODULE:**

 - Record contains the patients name, ID, patient diagnosis.
 - Maintains medicines, keep record of the stocks.
 - Watch prescription of patient and provide medication accordingly.
 - Also manages the total hospitalization and medication bill of the patient.

## **TECHNOLOGIES USED**

- **Frontend**: Java AWT and Swing
- **Backend**: Java
- **Database**: MySQL
- **IDE**: NetBeans (recommended)
- **Additional Libraries**: 
  - MySQL Connector/J
  - JavaMail API
  - JCalendar

## **SETUP INSTRUCTIONS**

### Prerequisites
- Java JDK 8 or higher
- MySQL Server
- NetBeans IDE (recommended) or any Java IDE

### Installation Steps

1. **Clone the repository**
   ```bash
   git clone https://github.com/your-username/java-hospital-management-system.git
   cd java-hospital-management-system
   ```

2. **Database Setup**
   - Install MySQL Server
   - Create a new database named `hospital_management`
   - Import the database schema from `db_.txt` (you'll need to create this file locally with your database credentials)

3. **Configure Database Connection**
   - Open `src/database/DatabaseOperation.java`
   - Replace the placeholder credentials with your actual MySQL credentials:
     ```java
     connection = DriverManager.getConnection(
         "jdbc:mysql://localhost:3306/hospital_management", 
         "your_actual_username", 
         "your_actual_password"
     );
     ```

4. **Install Dependencies**
   - Add the following JAR files to your project's library:
     - `mysql-connector-j-9.2.0.jar` (from `lib/` folder)
     - `javax.mail.jar` (from `lib/` folder)
     - `jcalendar-1.4.jar` (from `lib/` folder)
     - `ojdbc17.jar` (from `lib/` folder)

5. **Run the Application**
   - Open the project in NetBeans IDE
   - Build the project
   - Run the main class (usually `homepage.homepage`)

## **SECURITY CONSIDERATIONS**

⚠️ **Important**: This repository contains placeholder database credentials for demonstration purposes. Before using in production:

1. **Never commit real database credentials** to version control
2. **Use environment variables** or external configuration files for sensitive data
3. **Change default passwords** for admin accounts
4. **Implement proper authentication** and authorization mechanisms
5. **Follow HIPAA guidelines** if used in a real healthcare environment

## **FEATURES**

- ✅ Multi-user role management (Admin, Doctor, Patient, Pharmacy)
- ✅ Patient registration and management
- ✅ Doctor appointment scheduling
- ✅ Medical diagnosis and prescription management
- ✅ Pharmacy billing system
- ✅ Room allocation and management
- ✅ Medical history tracking
- ✅ User-friendly GUI interface

## **CONTRIBUTING**

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## **LICENSE**

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## **SUPPORT**

If you encounter any issues or have questions, please open an issue on GitHub.

---

**Note**: This is a demonstration project for educational purposes. For production use in healthcare environments, additional security measures and compliance with healthcare regulations are required.
