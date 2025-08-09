package com.example.libraryweb.Model;

import lombok.*;

import java.time.LocalDate;

@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@ToString
public class Book {
    private String Title;
    private String author;
    private String Published;
}
