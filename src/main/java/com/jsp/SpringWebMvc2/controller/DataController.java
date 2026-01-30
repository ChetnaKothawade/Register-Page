package com.jsp.SpringWebMvc2.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.jsp.SpringWebMvc2.entity.Data;
import com.jsp.SpringWebMvc2.repo.DataRepo;

@Controller
public class DataController {
	
	@Autowired
	private DataRepo repo;
	
	@GetMapping("/form")
	public String getData()
	{
		return "data";
	}
	
	@GetMapping("/save")
	public String read(@RequestParam String firstName, @RequestParam String lastName, @RequestParam String password,
			@RequestParam long phone)
	{
		Data data = new Data(firstName, lastName, password, phone);
		repo.save(data);
		
		return "redirect:/display";
	}
	
	@GetMapping("/display")
	public ModelAndView show()
	{
		ModelAndView mv = new ModelAndView("display");
		mv.addObject("data", repo.findAll());
		return mv;
	}
	
	@GetMapping("/update")
	public ModelAndView updateData(@RequestParam String id)
	{
		ModelAndView mv = new ModelAndView("update");
		mv.addObject("data", repo.findById(id).get());
		
		return mv;
	}
	
//		@PostMapping("/patch") then we want to provide update page as without method attribute

	@GetMapping("/patch")
	public String update(Data data)
	{
		repo.save(data);
		return "redirect:/display";
	}
	
	@GetMapping("/delete")
	public String delete(@RequestParam String id)
	{
		repo.deleteById(id);
		return "redirect:/display";
	}
	
}
