using System;
using System.Collections.Generic;
using System.Data.SqlClient;

namespace Practice_1
{
    public partial class Signup : System.Web.UI.Page
    {
        // Connection string to the SQL Server database
        SqlConnection con = new SqlConnection("Data Source=146.230.177.46\\;Initial Catalog=G17Wst2024;User ID=G17Wst2024;Password=5266w");

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                GetNextCustomerID();
                UserType.SelectedValue = "Customer";
                UserType.Enabled = false;
            }
        }

        // Method to get the next available Customer ID from the database
        private void GetNextCustomerID()
        {
            string query = "SELECT ISNULL(MAX(Customer_ID), 0) + 1 FROM CUSTOMER";
            SqlCommand cmd = new SqlCommand(query, con);
            con.Open();
            int nextCustomerID = (int)cmd.ExecuteScalar();
            TextBox8.Text = nextCustomerID.ToString(); // Set next Customer ID to the textbox
            con.Close();
        }

        // Click event handler for the Sign-Up button
        protected void Button1_Click(object sender, EventArgs e)
        {
            if (ValidateInput()) // Ensure all inputs are valid
            {
                string name = TextBox1.Text;
                string surname = TextBox9.Text;
                string contactNo = TextBox3.Text;
                string email = TextBox4.Text;
                string streetAddress = TextBox2.Text;
                string suburb = TextBox11.Text;
                string town = TextBox6.Text;
                string postalCode = TextBox7.Text;
                string password = TextBox10.Text; // You should hash the password for security
                string userType = UserType.SelectedValue; // Get selected user type (Customer or Staff)

                try
                {
                    con.Open();

                    // Check if Contact Number or Email already exists in either CUSTOMER or EMPLOYEE table
                    string checkQuery = userType == "Customer" ?
                                        "SELECT COUNT(*) FROM CUSTOMER WHERE Customer_Cellphone = @ContactNo OR Customer_Email = @Email" :
                                        "SELECT COUNT(*) FROM EMPLOYEE WHERE Employee_Cellphone = @ContactNo OR Employee_Email = @Email";

                    SqlCommand checkCmd = new SqlCommand(checkQuery, con);
                    checkCmd.Parameters.AddWithValue("@ContactNo", contactNo);
                    checkCmd.Parameters.AddWithValue("@Email", email);

                    int exists = (int)checkCmd.ExecuteScalar();
                    if (exists > 0)
                    {
                        ShowErrorMessage("Contact number or email already exists.");
                        return;
                    }

                    // Insert data into the correct table based on the selected user type
                    if (userType == "Customer")
                    {
                        InsertCustomer(name, surname, contactNo, email, streetAddress, suburb, town, postalCode, password);
                    }
                    else if (userType == "Staff")
                    {
                        InsertEmployee(name, surname, contactNo, email, password);
                    }
                }
                catch (Exception ex)
                {
                    ShowErrorMessage($"An error occurred: {ex.Message}");
                }
                finally
                {
                    con.Close();
                }
            }
        }

        // Validate user input to ensure no fields are missing
        private bool ValidateInput()
        {
            List<string> missingFields = new List<string>();

            if (string.IsNullOrWhiteSpace(TextBox1.Text)) missingFields.Add("Name");
            if (string.IsNullOrWhiteSpace(TextBox9.Text)) missingFields.Add("Surname");
            if (string.IsNullOrWhiteSpace(TextBox3.Text)) missingFields.Add("Contact Number");
            if (string.IsNullOrWhiteSpace(TextBox4.Text)) missingFields.Add("Email");
            if (string.IsNullOrWhiteSpace(TextBox2.Text)) missingFields.Add("Street Address");
            if (string.IsNullOrWhiteSpace(TextBox11.Text)) missingFields.Add("Suburb");
            if (string.IsNullOrWhiteSpace(TextBox6.Text)) missingFields.Add("Town");
            if (string.IsNullOrWhiteSpace(TextBox7.Text)) missingFields.Add("Postal Code");
            if (string.IsNullOrWhiteSpace(TextBox10.Text)) missingFields.Add("Password");
            if (string.IsNullOrWhiteSpace(UserType.SelectedValue)) missingFields.Add("User Type");

            if (missingFields.Count > 0)
            {
                ShowErrorMessage($"Please fill in the following fields: {string.Join(", ", missingFields)}");
                return false;
            }

            return true;
        }

        // Insert new customer into the CUSTOMER table
        private void InsertCustomer(string name, string surname, string contactNo, string email, string streetAddress, string suburb, string town, string postalCode, string password)
        {
            string insertCustomerQuery = @"INSERT INTO CUSTOMER (Customer_Name, Customer_Surname, Customer_Cellphone, Customer_Email, Customer_Password, Street_Name, Suburb, Town, Postal_Code, Archive_Status) 
                                VALUES (@Customer_Name, @Customer_Surname, @Customer_Cellphone, @Customer_Email, @Customer_Password, @Street_Name, @Suburb, @Town, @Postal_Code, @Archive_Status);
                                SELECT SCOPE_IDENTITY();";

            SqlCommand insertCmd = new SqlCommand(insertCustomerQuery, con);
            insertCmd.Parameters.AddWithValue("@Customer_Name", name);
            insertCmd.Parameters.AddWithValue("@Customer_Surname", surname);
            insertCmd.Parameters.AddWithValue("@Customer_Cellphone", contactNo);
            insertCmd.Parameters.AddWithValue("@Customer_Email", email);
            insertCmd.Parameters.AddWithValue("@Customer_Password", password); // Ensure password is hashed for security
            insertCmd.Parameters.AddWithValue("@Street_Name", streetAddress);
            insertCmd.Parameters.AddWithValue("@Suburb", suburb);
            insertCmd.Parameters.AddWithValue("@Town", town);
            insertCmd.Parameters.AddWithValue("@Postal_Code", postalCode);
            insertCmd.Parameters.AddWithValue("@Archive_Status", 0); // Assuming new customers are active with status 0

            object result = insertCmd.ExecuteScalar();
            if (result != null)
            {
                int newCustomerId = Convert.ToInt32(result);
                TextBox8.Text = newCustomerId.ToString();
                ShowSuccessMessage($"Sign Up successful! Your Customer ID is {newCustomerId}.");
            }
        }

        // Insert new employee into the EMPLOYEE table
        private void InsertEmployee(string name, string surname, string contactNo, string email, string password)
        {
            string insertEmployeeQuery = @"INSERT INTO EMPLOYEE (Employee_Name, Employee_Surname, Employee_Cellphone, Employee_Email, Employee_Password, Employee_Salary, Employee_Position, ID_Number, Archive_Status) 
                                VALUES (@Employee_Name, @Employee_Surname, @Employee_Cellphone, @Employee_Email, @Employee_Password, @Employee_Salary, @Employee_Position, @ID_Number, @Archive_Status);";

            SqlCommand insertCmd = new SqlCommand(insertEmployeeQuery, con);
            insertCmd.Parameters.AddWithValue("@Employee_Name", name);
            insertCmd.Parameters.AddWithValue("@Employee_Surname", surname);
            insertCmd.Parameters.AddWithValue("@Employee_Cellphone", contactNo);
            insertCmd.Parameters.AddWithValue("@Employee_Email", email);
            insertCmd.Parameters.AddWithValue("@Employee_Password", password); // Ensure password is hashed for security
            insertCmd.Parameters.AddWithValue("@Employee_Salary", 0); // Default salary, this should be updated as needed
            insertCmd.Parameters.AddWithValue("@Employee_Position", "Staff");
            insertCmd.Parameters.AddWithValue("@ID_Number", "12345678"); // You might need to pass a real ID number from a field
            insertCmd.Parameters.AddWithValue("@Archive_Status", "Active");

            int rowsAffected = insertCmd.ExecuteNonQuery();
            if (rowsAffected > 0)
            {
                ShowSuccessMessage("Sign Up successful for staff!");
            }
        }

        // Method to show a success message using JavaScript alert
        private void ShowSuccessMessage(string message)
        {
            ClientScript.RegisterStartupScript(this.GetType(), "successAlert", $"alert('{message}');", true);
        }

        // Method to show an error message using JavaScript alert
        private void ShowErrorMessage(string message)
        {
            ClientScript.RegisterStartupScript(this.GetType(), "errorAlert", $"alert('{message}');", true);
        }
    }
}
