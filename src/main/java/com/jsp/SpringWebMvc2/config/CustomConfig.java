package com.jsp.SpringWebMvc2.config;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import org.hibernate.engine.jdbc.connections.spi.JdbcConnectionAccess;
import org.hibernate.engine.spi.SharedSessionContractImplementor;
import org.hibernate.id.IdentifierGenerator;
import org.springframework.context.annotation.Configuration;

@Configuration
public class CustomConfig implements IdentifierGenerator{
	
	@Override
	public Object generate(SharedSessionContractImplementor session, Object object) {
		
		String prefix = "QSP";
		int suffix = 0;
		
		JdbcConnectionAccess access = session.getJdbcConnectionAccess();
		
		try {
			Connection conn = access.obtainConnection();
			
			Statement stm = conn.createStatement();
			
			String sql = "select nextval('data_seq')";
			
			ResultSet rs = stm.executeQuery(sql);
			
			if(rs.next())
				suffix = rs.getInt(1);
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return prefix + suffix;
	}


}
