import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/Ridesharedash")
public class Ridesharedash extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        
        String url = "jdbc:mysql://localhost:3306/rideseekdash";
        String user = "root";
        String password = "password";
        
        List<Ride> rides = new ArrayList<>();
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(url, user, password);
            String query = "SELECT * FROM rides";
            PreparedStatement ps = conn.prepareStatement(query);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                rides.add(new Ride(
                    rs.getInt("id"),
                    rs.getString("from_location"),
                    rs.getString("to_location"),
                    rs.getString("ride_date"),
                    rs.getString("price"),
                    rs.getString("driver_name")
                ));
            }
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        // Generate HTML Output for Dashboard
        out.println("<html><head>");
        out.println("<link rel='stylesheet' href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css'>");
        out.println("<meta name='viewport' content='width=device-width, initial-scale=1'>");
        out.println("<style>.dashboard { display: flex; flex-direction: column; align-items: center; } .card { width: 80%; margin: 10px; }</style>");
        out.println("</head><body>");
        
        out.println("<div class='container mt-4 dashboard'><h2>Welcome to RideSeeker Dashboard</h2>");
        out.println("<nav class='navbar navbar-expand-lg navbar-light bg-light w-100'>");
        out.println("<a class='navbar-brand' href='#'>RideSeeker</a>");
        out.println("<button class='btn btn-danger ms-auto'>Logout</button>");
        out.println("</nav>");
        
        out.println("<div class='row mt-4'>");
        
        for (Ride ride : rides) {
            out.println("<div class='col-md-4'>");
            out.println("<div class='card'>");
            out.println("<div class='card-body'>");
            out.println("<h5 class='card-title'>Ride from " + ride.getFrom() + " to " + ride.getTo() + "</h5>");
            out.println("<p class='card-text'><strong>Date:</strong> " + ride.getDate() + "</p>");
            out.println("<p class='card-text'><strong>Price:</strong> " + ride.getPrice() + "</p>");
            out.println("<p class='card-text'><strong>Driver:</strong> " + ride.getDriver() + "</p>");
            out.println("<button class='btn btn-primary'>Book Ride</button>");
            out.println("</div></div></div>");
        }
        
        out.println("</div></div></body></html>");
    }
}

class Ride {
    private int id;
    private String from, to, date, price, driver;
    
    public Ride(int id, String from, String to, String date, String price, String driver) {
        this.id = id;
        this.from = from;
        this.to = to;
        this.date = date;
        this.price = price;
        this.driver = driver;
    }
    
    public String getFrom() { return from; }
    public String getTo() { return to; }
    public String getDate() { return date; }
    public String getPrice() { return price; }
    public String getDriver() { return driver; }
}
