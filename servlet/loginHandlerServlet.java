package servlet;

import dao.*;
import model.*;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


/**
 * loginHandlerServlet
 */
public class loginHandlerServlet extends HttpServlet {
	

	/** (non-Javadoc)
	 * @see javax.servlet.http.HttpServlet#doPost(javax.servlet.http.HttpServletRequest, javax.servlet.http.HttpServletResponse)
	 */
	@Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        try {
            if ("register".equals(action)) {
                User newUser = new User();
                String spParam = request.getParameter("sitterProfile");
                int sitterProfile = 0;
                if (spParam != null && !spParam.trim().isEmpty()) {
                    try {
                        sitterProfile = Integer.parseInt(spParam.trim());
                    } catch (NumberFormatException e) {
                        //default sitterProfile remains 1 if parsing fails
                        sitterProfile = 1;
                    }
                }
                String firstName = request.getParameter("firstName");
                String lastName = request.getParameter("lastName");
                String fullName = ((firstName != null ? firstName.trim() : "") + " " +
                                   (lastName != null ? lastName.trim() : "")).trim();
                newUser.setUsername(request.getParameter("username"));
                newUser.setPassword(request.getParameter("password"));
                newUser.setFullName(fullName);
                newUser.setEmail(request.getParameter("email"));
                newUser.setPhone(request.getParameter("phone"));
                newUser.setAddress(request.getParameter("address"));
                newUser.setAreaOfService(request.getParameter("areaOfService"));
                newUser.setSitterProfile(sitterProfile);
                newUser.setBio(request.getParameter("bio"));

				String expParam = request.getParameter("experience");
                double experience = 0.0;
                if (expParam != null && !expParam.trim().isEmpty()) {
                    try {
                        experience = Double.parseDouble(expParam.trim());
                    } catch (NumberFormatException e) {
                        experience = 0.0;
                    }
                }
                newUser.setExperience(experience);
                register(newUser);
                response.sendRedirect("../PetBuddy/jsp/login.jsp?registered=1");
            } else {
                String username = request.getParameter("username");
                String password = request.getParameter("password");

                User user = authenticateUser(username, password);
                if (user != null) {
                    HttpSession session = request.getSession();
                    session.setAttribute("user", user);
                    response.sendRedirect("../PetBuddy/jsp/browse.jsp");
                } else {
                    response.sendRedirect("../PetBuddy/jsp/login.jsp?error=1");
                }
            }
        } catch (Exception e) {
            request.setAttribute("errorMessage", e.getMessage());
            request.getRequestDispatcher( "../PetBuddy/jsp/login.jsp").forward(request, response);
        }
    }

    
/**
 * @param username
 * @param password
 * @return
 * @throws Exception
 */
public User authenticateUser(String username, String password) throws Exception {
    User user = null;
    DB db = new DB();
    Connection con = null;
    String sql= "SELECT * FROM users WHERE username = ? AND password = ?";
    try {
        con = db.getConnection();
        
        PreparedStatement stmt = con.prepareStatement(sql);
        stmt.setString(1, username);
        stmt.setString(2, password);
        ResultSet rs = stmt.executeQuery();
        if (rs.next()) {
            int userId = rs.getInt("user_id");
            String fullName = rs.getString("full_name");
            String email = rs.getString("email");
            String phone = rs.getString("phone");
            String address = rs.getString("address");
            String areaOfService = rs.getString("area_of_service");
            int sitterProfile = rs.getInt("sitter_profile");
            String bio = rs.getString("bio");
            double experience = rs.getDouble("experience_years");
            user = new User(userId, username, password, fullName, email, phone, address, areaOfService, sitterProfile, bio, experience);
        }
        
        rs.close();
		stmt.close();

		return user;
		} catch (Exception e) {
			throw new Exception(e.getMessage());
		} finally {
			try {
				db.close();
			} catch (Exception e) {
				 e.printStackTrace();

			}
		}
    }

    public void register(User user) throws Exception {
			
		DB db = new DB();
		Connection con = null;
		String sql = "SELECT * FROM users WHERE username = ? OR email = ?";

		try {
			con = db.getConnection();
			PreparedStatement stmt = con.prepareStatement(sql);
			stmt.setString(1, user.getUsername());
			stmt.setString(2, user.getEmail());
			ResultSet rs = stmt.executeQuery();

			if (rs.next()) {
				rs.close();
				stmt.close();
				throw new Exception("Sorry, username or email already registered");
			} else {
				rs.close();
    			stmt.close();
				
				sql = "INSERT INTO users (username, password, full_name, email, phone, address, area_of_service, sitter_profile, bio, experience_years) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
				stmt = con.prepareStatement(sql);
				stmt.setString(1, user.getUsername());
				stmt.setString(2, user.getPassword());
				stmt.setString(3, user.getFullName());
				stmt.setString(4, user.getEmail());
				stmt.setString(5, user.getPhone());
				stmt.setString(6, user.getAddress());
				stmt.setString(7, user.getAreaOfService());
				stmt.setInt(8, user.getSitterProfile());
				stmt.setString(9, user.getBio());
				stmt.setDouble(10, user.getExperience());

				stmt.executeUpdate();
			}
			
			stmt.close();
			
		} catch (Exception e) {
			throw new Exception(e.getMessage());
		} finally {
			try {
				db.close();
			} catch (Exception e) {
				 e.printStackTrace();

			}
		}
		
		
	}//end of register
}