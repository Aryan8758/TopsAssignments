package com.tops.recreated.controller;

import com.tops.recreated.model.Event;
import com.tops.recreated.model.User;
import com.tops.recreated.service.EventService;
import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/event")
public class EventController {

    @Autowired
    private EventService eventService;

    @GetMapping("/create")
    public String showCreateEventForm(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/auth/login";
        }
        
        model.addAttribute("event", new Event());
        return "create-event";
    }

    @PostMapping("/save")
    public String saveEvent(@Valid @ModelAttribute("event") Event event, BindingResult result, HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/auth/login";
        }

        if (result.hasErrors()) {
            return "create-event";
        }

        event.setCreator(user);
        eventService.saveEvent(event);
        
        return "redirect:/dashboard?success=EventCreated";
    }
}
