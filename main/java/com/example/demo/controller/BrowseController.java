package com.example.demo.controller;

import com.example.demo.model.Songs;
import com.example.demo.model.User;
import com.example.demo.service.BrowseService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

@Controller
@RequestMapping("/browse")
public class BrowseController {
    @Autowired
    BrowseService browseService;

    @GetMapping("/search")
    public String searchQuery(@RequestParam String query, @RequestParam String searchtype, Model model) {
        if (searchtype.equals("song")) {
            List<Songs> songs = browseService.search(query);
            if (songs != null) {
                model.addAttribute("songs", songs);
                return "browse";
            } else {
                model.addAttribute("notFound", "Music Not found");
                return "browse";
            }
        } else {
            List<Songs> songs = browseService.searchArtist(query);
            if (songs != null) {
                model.addAttribute("songs", songs);
                return "browse";
            } else {
                model.addAttribute("notFound", "Music Not found");
                return "browse";
            }
        }


    }

    @GetMapping
    public String showBrowse(Model model) {
        List<Songs> songsList = browseService.getAllList();
        if (songsList != null) {
            model.addAttribute("songs", songsList);
            return "browse";
        } else {
            model.addAttribute("emptyMusic", "Music Not found");
            return "browse";
        }
    }

    @GetMapping("/add/{MID}")
    public String addToWishlist(@PathVariable int MID, RedirectAttributes redirectAttributes, HttpSession session) {
        User currentUser = (User) session.getAttribute("loggedInUser");
        browseService.addWishList(currentUser.getId(), MID);
        redirectAttributes.addFlashAttribute("emptyMusic", "Added to the wishlist");
        return "redirect:/browse";
    }

    @GetMapping("/wishlist")
    public String showWishlist(Model model, HttpSession session) {
        User currentUser = (User) session.getAttribute("loggedInUser");
        List<Songs> songsList = browseService.getWishList(currentUser.getId());
        if (songsList != null) {
            session.setAttribute("mySongs", songsList);
            return "wishlist";
        } else {
            session.setAttribute("emptyMusic", "Music Not found");
            return "wishlist";
        }
    }

    @GetMapping("/remove/{MID}")
    public String removeFromWishlist(@PathVariable int MID, RedirectAttributes redirectAttributes, HttpSession session) {
        User currentUser = (User) session.getAttribute("loggedInUser");
        browseService.removeWishList(currentUser.getId(), MID);
        redirectAttributes.addFlashAttribute("success", "Removed from the wishlist");
        return "redirect:/browse/wishlist";
    }

    @PostMapping("/update/{MID}")
    public String updateWishlistMessage(@PathVariable int MID, @RequestParam String comment, Model model, RedirectAttributes redirectAttributes, HttpSession session) {
        User currentUser = (User) session.getAttribute("loggedInUser");
        if (currentUser != null) {
            try {
                browseService.updateMessage(currentUser.getId(), MID, comment);
                return "redirect:/browse/wishlist";
            } catch (SQLException e) {
                e.printStackTrace();
                redirectAttributes.addFlashAttribute("error", "Unexpected error occured. Please try again later");
                return "redirect:/browse/wishlist";
            }
        } else {
            model.addAttribute("error", "User not loggedin. Please login");
            return "/login";
        }
    }
}
