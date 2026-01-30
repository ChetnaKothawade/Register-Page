package com.jsp.SpringWebMvc2.repo;

import org.springframework.data.jpa.repository.JpaRepository;

import com.jsp.SpringWebMvc2.entity.Data;

public interface DataRepo extends JpaRepository<Data, String>{

}
