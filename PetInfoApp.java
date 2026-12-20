import javax.swing.*;
import java.awt.*;
import java.awt.event.*;
import java.sql.*;

//petinfo app

public class PetInfoApp extends JFrame implements ActionListener {
    JTextField breedField, ageField;
    JTextArea resultArea;
    JButton fetchButton;

    public PetInfoApp() {
        setTitle("Pet Info Lookup");
        setSize(420, 320);
        setLayout(null);

        JLabel breedLabel = new JLabel("Animal Breed:");
        breedLabel.setBounds(30, 30, 120, 25);
        add(breedLabel);

        breedField = new JTextField();
        breedField.setBounds(150, 30, 200, 25);
        add(breedField);

        JLabel ageLabel = new JLabel("Age:");
        ageLabel.setBounds(30, 70, 120, 25);
        add(ageLabel);

        ageField = new JTextField();
        ageField.setBounds(150, 70, 200, 25);
        add(ageField);

        fetchButton = new JButton("Show Pet Info");
        fetchButton.setBounds(110, 110, 180, 30);
        fetchButton.addActionListener(this);
        add(fetchButton);

        resultArea = new JTextArea();
        resultArea.setEditable(false);
        JScrollPane scrollPane = new JScrollPane(resultArea);
        scrollPane.setBounds(30, 160, 340, 90);
        add(scrollPane);

        setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        setLocationRelativeTo(null);
        setVisible(true);
    }

    public void actionPerformed(ActionEvent e) {
        String breed = breedField.getText().trim();
        int age;
        try {
            age = Integer.parseInt(ageField.getText().trim());
        } catch (NumberFormatException ex) {
            resultArea.setText("Please enter a valid age!");
            return;
        }

        // Database query
        String url = "jdbc:mysql://localhost:3306/petdb";
        String user = "root";
        String password = "Root@123"; // <-- UPDATE TO YOUR PASSWORD

        try (Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/petdb","root", "Root@123")) {
            String sql = "SELECT diet_plan, feeding_schedule, vaccinations FROM breed_info WHERE breed=? AND ? BETWEEN min_age AND max_age";
            PreparedStatement pst = conn.prepareStatement(sql);
            pst.setString(1, breed);
            pst.setInt(2, age);

            ResultSet rs = pst.executeQuery();
            if (rs.next()) {
                resultArea.setText("Diet Plan: " + rs.getString("diet_plan") + "\n" +
                                   "Feeding Schedule: " + rs.getString("feeding_schedule") + "\n" +
                                   "Vaccinations: " + rs.getString("vaccinations"));
            } else {
                resultArea.setText("No data found for given breed and age.");
            }

        } catch (SQLException ex) {
            resultArea.setText("DB Error: " + ex.getMessage());
        }
    }

    public static void main(String[] args) {
        SwingUtilities.invokeLater(() -> new PetInfoApp());
    }
}
