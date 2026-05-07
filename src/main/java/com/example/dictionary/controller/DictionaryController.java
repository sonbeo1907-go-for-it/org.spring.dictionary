package com.example.dictionary.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.HashMap;
import java.util.Map;

@Controller
public class DictionaryController {

    private static final Map<String, String> dictionary = new HashMap<>();

    static {
        dictionary.put("hello", "xin chào");
        dictionary.put("goodbye", "tạm biệt");
        dictionary.put("book", "quyển sách");
        dictionary.put("computer", "máy tính");
        dictionary.put("love", "yêu");
    }

    @GetMapping("/")
    public String showForm() {
        return "index";
    }

    @PostMapping("/lookup")
    public String lookup(@RequestParam("word") String word, Model model) {
        String meaning = dictionary.get(word.toLowerCase());
        model.addAttribute("word", word);
        if (meaning != null) {
            model.addAttribute("meaning", meaning);
        } else {
            model.addAttribute("message", "Không tìm thấy từ \"" + word + "\"");
        }
        return "result";
    }
}