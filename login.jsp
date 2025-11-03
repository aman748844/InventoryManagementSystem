<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<%@page import="javax.swing.*"%>
<%@page import="java.sql.*" %>
<% 
		String btnval=request.getParameter("b1");
		if(btnval.equalsIgnoreCase("Login"))
		{
	
			ResultSet rs; //buffer
			int f=0;
			String t1=request.getParameter("t1");
			String t2=request.getParameter("t2");
			try
			{
				Class.forName("oracle.jdbc.driver.OracleDriver");
				Connection conn =DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","inventory","inventory");
				//out.println("connected");
				Statement smt=conn.createStatement();
				rs=smt.executeQuery("select * from login");
				f=0;
		
		while(rs.next()) 
		{
		
	
		
			if(rs.getString(1).equals(t1))
			{
				if(rs.getString(2).equals(t2))
					{
						f=1;
						break;
					}
			}
		}
				if(f==1)
					{
						out.println("<script> window.open('menu.html','_self') </script>");
					}
				else
					{
						out.println("<font color=red size=6>Wrong Password, Please try again"); 
					}
			}
			
		
		catch(Exception ex)
		{
			JOptionPane.showMessageDialog(null,ex);        
		}
	}//End of if        
		
			
		%>
		
<%
		
		
		btnval=request.getParameter("b1");
		if(btnval.equalsIgnoreCase("Register"))
		{
		
			
				ResultSet rs; //buffer
				int f=0;
				String t1=request.getParameter("t1");
				String t2=request.getParameter("t2");
				
				try
				{
					Class.forName("oracle.jdbc.driver.OracleDriver");
					Connection conn =DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","inventory","inventory");
					//out.println("connected");
					Statement smt=conn.createStatement();
					rs=smt.executeQuery("select * from login");
					f=0;
			
			while(rs.next()) 
			{
			
		
			
				if(rs.getString(1).equals(t1))
				{
						
							f=1;
							break;
						
				}
			}
					if(f==1)
						{
							out.println("ID is already exist");
						}
					else
					{
						
						PreparedStatement psmt=conn.prepareStatement("insert into login values(?,?)");
						
						psmt.setString(1,t1);
						psmt.setString(2,t2);
						psmt.executeQuery();
						out.println("Register");
					
					}
				}
				
			
			catch(Exception ex)
			{
				JOptionPane.showMessageDialog(null,ex);        
			}
		}//End of if    
		
		
		
		
		
		
		
		btnval=request.getParameter("b1");
		if(btnval.equalsIgnoreCase("Create New Password"))
		{
		
			
				ResultSet rs; //buffer
				int f=0;
				String t1=request.getParameter("t1");
				String t2=request.getParameter("t2");
				
				try
				{
					Class.forName("oracle.jdbc.driver.OracleDriver");
					Connection conn =DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","inventory","inventory");
					//out.println("connected");
					Statement smt=conn.createStatement();
					rs=smt.executeQuery("select * from login");
					f=0;
			
			while(rs.next()) 
			{
			
		
			
				if(rs.getString(1).equals(t1))
				{
						
							f=1;
							break;
						
				}
			}
					if(f==1)
						{
						
							PreparedStatement psmt=conn.prepareStatement("insert into login values(?,?)");
							psmt.setString(1,t1);
							psmt.setString(2,t2);
							psmt.executeQuery();
							out.println("<font color=red size=4>Congratulation, Password is Created Sucessfully");
						}
					else
					{
						
						
						out.println("<font color=red size=4>Oops!! ID is not valid, Please enter valid id");
					
					}
				}
				
			
			catch(Exception ex)
			{
				JOptionPane.showMessageDialog(null,ex);        
			}
		}//End of if    
		
			
		
	%>			


</body>
</html>