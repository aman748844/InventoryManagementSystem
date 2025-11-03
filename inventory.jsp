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
	if(btnval.equalsIgnoreCase("Save"))
	{
	
		try
		{
			Class.forName("oracle.jdbc.driver.OracleDriver");
			Connection conn =DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","inventory","inventory");
			PreparedStatement psmt=conn.prepareStatement("insert into inventory values(?,?,?,?)");
			String t1=request.getParameter("t1");
			String t2=request.getParameter("t2");
			String t3=request.getParameter("t3");
			String t4=request.getParameter("t4");
			
			psmt.setString(1,t1);
			psmt.setString(2,t2);
			psmt.setString(3,t3);
			psmt.setString(4,t4);
			
			psmt.executeQuery();
			JOptionPane.showMessageDialog(null,"Record Save");
		}
		catch(Exception e)
		{
			JOptionPane.showMessageDialog(null,e.toString());
		}
		
	}
			
	
	
	if(btnval.equalsIgnoreCase("delete"))
	{
	
		try
		{
			Class.forName("oracle.jdbc.driver.OracleDriver");
			Connection conn =DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","inventory","inventory");
			PreparedStatement psmt=conn.prepareStatement("delete from inventory where id =?");
			String t1=request.getParameter("t1");
			
			psmt.setString(1,t1);
			
			
			psmt.executeQuery();
			JOptionPane.showMessageDialog(null,"Record Delete");
		}
		catch(Exception e)
		{
			JOptionPane.showMessageDialog(null,e.toString());
		}
	}
			
	if(btnval.equalsIgnoreCase("AllSearch"))
	{
		ResultSet rs; //buffer
		try
		{
			Class.forName("oracle.jdbc.driver.OracleDriver");
			Connection conn =DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","inventory","inventory");
			Statement smt=conn.createStatement();
			rs=smt.executeQuery("select * from inventory");
		%>
		<table border=2>
		<tr> 
			<th> inventory id </th> 
			<th> qtyavail </th>
			<th> Minstock </th>
			<th> Maxstock </th>
			
		</tr>
		
		<% while(rs.next()) 
		{
		%>
			<tr>
				<td> <%=rs.getString(1) %> </td>
				<td> <%=rs.getString(2) %> </td>
				<td> <%=rs.getString(3) %>  </td>
				<td> <%=rs.getString(4) %>  </td>
			</tr>
			
			<%}%>
			<input type=button value=print onclick=window.print()>
			<% 
			
		}//End of try
		
		catch(Exception ex)
		{
			JOptionPane.showMessageDialog(null,ex);
		}
	}//End of if
	
	
	
	if(btnval.equalsIgnoreCase("Psearch"))
	{
		ResultSet rs; //buffer
		try
		{
			Class.forName("oracle.jdbc.driver.OracleDriver");
			Connection conn =DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","inventory","inventory");
			Statement smt=conn.createStatement();
			String t1=request.getParameter("t1");
			rs=smt.executeQuery("select * from inventory where id='"+t1+"' ");
		%>
		<table border=2>
		<tr> 
			<th> inventory id </th> 
			<th> qtyavail </th>
			<th> Minstock </th>
			<th> Maxstock </th>
		</tr>
		
		<% while(rs.next()) 
		{
		%>
			<tr>
				<td> <%=rs.getString(1) %> </td>
				<td> <%=rs.getString(2) %> </td>
				<td> <%=rs.getString(3) %> </td>
				<td> <%=rs.getString(4) %> </td>
				
			</tr>
			
			<%}%>
			<input type=button value=print onclick=window.print()>
			<% 
			
		}//End of try
		
		catch(Exception ex)
		{
			JOptionPane.showMessageDialog(null,ex);
		}
	}//End of if
	
	
	
	if(btnval.equalsIgnoreCase("update"))
	{
	
		try
		{
			Class.forName("oracle.jdbc.driver.OracleDriver");
			Connection conn =DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","inventory","inventory");
			PreparedStatement psmt=conn.prepareStatement("update inventory set qtyavail=?,minstock=?,maxstock=? where id=?");
			String t1=request.getParameter("t1");
			String t2=request.getParameter("t2");
			String t3=request.getParameter("t3");
			String t4=request.getParameter("t4");
			
			
			
			
			
			psmt.setString(1,t2);
			psmt.setString(2,t3);
			psmt.setString(3,t4);
			psmt.setString(4,t1);
			
			
			
			
			
			
			psmt.executeQuery();
			JOptionPane.showMessageDialog(null,"Record Update");
			
			
		}
		catch(Exception e)
		{
			JOptionPane.showMessageDialog(null,e.toString());
		}
	}  
			
	
	
	if(btnval.equalsIgnoreCase("search"))
	{
		ResultSet rs; //buffer
		try
		{
			Class.forName("oracle.jdbc.driver.OracleDriver");
			Connection conn =DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","inventory","inventory");
			Statement smt=conn.createStatement();
			String t1=request.getParameter("t1");
			String col=request.getParameter("s");
			
			rs=smt.executeQuery("select * from inventory where " + col+ "=" + "'"+t1+"'");
		%>
		<table border=2>
		<tr> 
			<th> inventory id </th> 
			<th> qtyavail </th>
			<th> Minstock </th>
			<th> Maxstock </th>
		</tr>
		
		<% while(rs.next()) 
		{
		%>
			<tr>
				<td> <%=rs.getString(1) %> </td>
				<td> <%=rs.getString(2) %> </td>
				<td> <%=rs.getString(3) %> </td>
				<td> <%=rs.getString(4) %> </td>
				
			</tr>
			
			<%}%>
			<input type=button value=print onclick=window.print()>
			<% 
			
		}//End of try
		
		catch(Exception ex)
		{
			JOptionPane.showMessageDialog(null,ex);
		}
	}//End of if
	
	
	

			
			
	
	
			
			
	%>

</body>
</html>