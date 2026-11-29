//
//  QuizQuestion.swift
//  Asia
//
//  Created by Renad on 08/06/1448 AH.
// الاسئلة
import SwiftUI

// MARK: - Question Model

struct QuizQuestion: Identifiable {
    let id = UUID()
    let question: String
    let options: [String]
    let correctAnswer: String
}

// MARK: - Question Bank

let questionBank: [String: [QuizQuestion]] = [

    // JAPAN 🇯🇵
    "Japan": [
        QuizQuestion(question: "What is the capital of Japan?", options: ["Tokyo", "Bangkok", "Beijing", "Hanoi"], correctAnswer: "Tokyo"),
        QuizQuestion(question: "Which region is Japan in?", options: ["Eastern Asia", "Southern Asia", "Western Asia", "South-eastern Asia"], correctAnswer: "Eastern Asia"),
        QuizQuestion(question: "Which language is listed for Japan?", options: ["Japanese", "Thai", "Vietnamese", "Arabic"], correctAnswer: "Japanese"),
        QuizQuestion(question: "What currency symbol is listed for Japan?", options: ["¥", "฿", "₹", "₫"], correctAnswer: "¥"),
        QuizQuestion(question: "Which iconic peak is named for Japan?", options: ["Mount Fuji", "Fansipan", "Doi Inthanon", "Jebel Shams"], correctAnswer: "Mount Fuji"),
        QuizQuestion(question: "What population is listed for Japan?", options: ["123,366,734", "71,619,863", "101,598,527", "4,865,298"], correctAnswer: "123,366,734"),
        QuizQuestion(question: "Which traditional garment is mentioned in Japan’s profile?", options: ["Kimono", "Chut Thai", "Áo dài", "Dishdasha"], correctAnswer: "Kimono")
    ],

    // THAILAND 🇹🇭
    "Thailand": [
        QuizQuestion(question: "What is the capital of Thailand?", options: ["Bangkok", "Tokyo", "Doha", "Muscat"], correctAnswer: "Bangkok"),
        QuizQuestion(question: "Which region is Thailand in?", options: ["South-eastern Asia", "Eastern Asia", "Southern Asia", "Western Asia"], correctAnswer: "South-eastern Asia"),
        QuizQuestion(question: "Which language is listed for Thailand?", options: ["Thai", "Japanese", "Arabic", "Vietnamese"], correctAnswer: "Thai"),
        QuizQuestion(question: "What currency symbol is listed for Thailand?", options: ["฿", "¥", "OMR", "QAR"], correctAnswer: "฿"),
        QuizQuestion(question: "Which iconic peak is named for Thailand?", options: ["Doi Inthanon", "Mount Fuji", "Kangchenjunga", "Jebel Jais"], correctAnswer: "Doi Inthanon"),
        QuizQuestion(question: "What population is listed for Thailand?", options: ["71,619,863", "123,366,734", "36,973,560", "2,972,215"], correctAnswer: "71,619,863"),
        QuizQuestion(question: "Which traditional clothing style is mentioned for Thailand?", options: ["Chut Thai", "Kimono", "Áo dài", "Abaya"], correctAnswer: "Chut Thai")
    ],

    // CHINA 🇨🇳
    "China": [
        QuizQuestion(question: "What is the capital of China?", options: ["Beijing", "New Delhi", "Kuwait City", "Manama"], correctAnswer: "Beijing"),
        QuizQuestion(question: "Which region is China in?", options: ["Eastern Asia", "Western Asia", "South-eastern Asia", "Southern Asia"], correctAnswer: "Eastern Asia"),
        QuizQuestion(question: "Which language is listed first for China?", options: ["Standard Chinese (Mandarin)", "Japanese", "Thai", "Arabic"], correctAnswer: "Standard Chinese (Mandarin)"),
        QuizQuestion(question: "What currency symbol is listed for China?", options: ["¥", "฿", "₫", "₹"], correctAnswer: "¥"),
        QuizQuestion(question: "Which iconic peak does China’s profile name, and where is it located?", options: ["Mount Everest (Qomolangma), on the China–Nepal border", "Mount Fuji, in Japan", "Fansipan, in Vietnam", "Jabal Sawda, in Saudi Arabia"], correctAnswer: "Mount Everest (Qomolangma), on the China–Nepal border"),
        QuizQuestion(question: "What population is listed for China?", options: ["1,406,585,000", "1,463,865,520", "123,366,734", "11,513,149"], correctAnswer: "1,406,585,000"),
        QuizQuestion(question: "Which historical garment is mentioned in China’s profile?", options: ["Hanfu", "Kimono", "Chut Thai", "Sari"], correctAnswer: "Hanfu")
    ],

    // INDIA 🇮🇳
    "India": [
        QuizQuestion(question: "What is the capital of India?", options: ["New Delhi", "Beijing", "Riyadh", "Abu Dhabi"], correctAnswer: "New Delhi"),
        QuizQuestion(question: "Which region is India in?", options: ["Southern Asia", "Eastern Asia", "Western Asia", "South-eastern Asia"], correctAnswer: "Southern Asia"),
        QuizQuestion(question: "Which two languages are used for Union government purposes in India?", options: ["Hindi and English", "Arabic and English", "Thai and English", "Japanese and English"], correctAnswer: "Hindi and English"),
        QuizQuestion(question: "What currency symbol is listed for India?", options: ["₹", "KWD", "AED", "¥"], correctAnswer: "₹"),
        QuizQuestion(question: "Which iconic peak is named for India?", options: ["Kangchenjunga", "Doi Inthanon", "Mount Fuji", "Jebel Jais"], correctAnswer: "Kangchenjunga"),
        QuizQuestion(question: "What population is listed for India?", options: ["1,463,865,520", "1,406,585,000", "101,598,527", "5,494,690"], correctAnswer: "1,463,865,520"),
        QuizQuestion(question: "Which garment is mentioned among the traditional clothing in India?", options: ["Saris", "Kimono", "Chut Thai", "Kumma"], correctAnswer: "Saris")
    ],

    // VIETNAM 🇻🇳
    "Vietnam": [
        QuizQuestion(question: "What is the capital of Vietnam?", options: ["Hanoi", "Bangkok", "Tokyo", "Doha"], correctAnswer: "Hanoi"),
        QuizQuestion(question: "Which region is Vietnam in?", options: ["South-eastern Asia", "Southern Asia", "Eastern Asia", "Western Asia"], correctAnswer: "South-eastern Asia"),
        QuizQuestion(question: "Which language is listed for Vietnam?", options: ["Vietnamese", "Thai", "Hindi", "Arabic"], correctAnswer: "Vietnamese"),
        QuizQuestion(question: "What currency symbol is listed for Vietnam?", options: ["₫", "¥", "SAR", "OMR"], correctAnswer: "₫"),
        QuizQuestion(question: "Which iconic peak is named for Vietnam?", options: ["Fansipan", "Kangchenjunga", "Mount Fuji", "Jebel Shams"], correctAnswer: "Fansipan"),
        QuizQuestion(question: "What population is listed for Vietnam?", options: ["101,598,527", "71,619,863", "1,600,370", "36,973,560"], correctAnswer: "101,598,527"),
        QuizQuestion(question: "Which traditional garment is mentioned in Vietnam’s profile?", options: ["Áo dài", "Kimono", "Sari", "Dishdasha"], correctAnswer: "Áo dài")
    ],

    // SAUDI ARABIA 🇸🇦
    "Saudi Arabia": [
        QuizQuestion(question: "What is the capital of Saudi Arabia?", options: ["Riyadh", "Muscat", "Manama", "Kuwait City"], correctAnswer: "Riyadh"),
        QuizQuestion(question: "Which region is Saudi Arabia in?", options: ["Western Asia", "Eastern Asia", "Southern Asia", "South-eastern Asia"], correctAnswer: "Western Asia"),
        QuizQuestion(question: "Which language is listed for Saudi Arabia?", options: ["Arabic", "Japanese", "Vietnamese", "Thai"], correctAnswer: "Arabic"),
        QuizQuestion(question: "What currency code is listed for Saudi Arabia?", options: ["SAR", "QAR", "OMR", "BHD"], correctAnswer: "SAR"),
        QuizQuestion(question: "Which iconic peak is named for Saudi Arabia?", options: ["Jabal Sawda", "Jebel Shams", "Jebel Jais", "Mount Everest (Qomolangma)"], correctAnswer: "Jabal Sawda"),
        QuizQuestion(question: "What population is listed for Saudi Arabia?", options: ["36,973,560", "11,513,149", "4,865,298", "2,972,215"], correctAnswer: "36,973,560"),
        QuizQuestion(question: "Name one familiar traditional garment mentioned for Saudi Arabia.", options: ["Thobe", "Áo dài", "Kimono", "Chut Thai"], correctAnswer: "Thobe")
    ],

    // KUWAIT 🇰🇼
    "Kuwait": [
        QuizQuestion(question: "What is the capital of Kuwait?", options: ["Kuwait City", "Doha", "Abu Dhabi", "Riyadh"], correctAnswer: "Kuwait City"),
        QuizQuestion(question: "Which region is Kuwait in?", options: ["Western Asia", "Eastern Asia", "South-eastern Asia", "Southern Asia"], correctAnswer: "Western Asia"),
        QuizQuestion(question: "Which language is listed first for Kuwait?", options: ["Arabic", "Thai", "Japanese", "Vietnamese"], correctAnswer: "Arabic"),
        QuizQuestion(question: "What currency code is listed for Kuwait?", options: ["KWD", "BHD", "AED", "INR"], correctAnswer: "KWD"),
        QuizQuestion(question: "How does Kuwait’s profile describe its terrain regarding mountain peaks?", options: ["Predominantly low-lying, with no notable peak clearly established", "Home to Mount Fuji", "Home to Fansipan", "Home to Kangchenjunga"], correctAnswer: "Predominantly low-lying, with no notable peak clearly established"),
        QuizQuestion(question: "What population is listed for Kuwait?", options: ["4,865,298", "1,600,370", "5,494,690", "2,972,215"], correctAnswer: "4,865,298"),
        QuizQuestion(question: "Which traditional garment is mentioned for many men in Kuwait?", options: ["Dishdasha", "Kimono", "Sari", "Áo dài"], correctAnswer: "Dishdasha")
    ],

    // UNITED ARAB EMIRATES 🇦🇪
    "United Arab Emirates": [
        QuizQuestion(question: "What is the capital of the United Arab Emirates?", options: ["Abu Dhabi", "Manama", "Muscat", "Hanoi"], correctAnswer: "Abu Dhabi"),
        QuizQuestion(question: "Which region is the United Arab Emirates in?", options: ["Western Asia", "Eastern Asia", "Southern Asia", "South-eastern Asia"], correctAnswer: "Western Asia"),
        QuizQuestion(question: "Which language is listed first for the United Arab Emirates?", options: ["Arabic", "Hindi", "Thai", "Japanese"], correctAnswer: "Arabic"),
        QuizQuestion(question: "What currency code is listed for the United Arab Emirates?", options: ["AED", "KWD", "SAR", "VND"], correctAnswer: "AED"),
        QuizQuestion(question: "Which iconic peak is named for the United Arab Emirates?", options: ["Jebel Jais", "Jabal Sawda", "Jebel Shams", "Doi Inthanon"], correctAnswer: "Jebel Jais"),
        QuizQuestion(question: "What population is listed for the United Arab Emirates?", options: ["11,513,149", "36,973,560", "1,600,370", "123,366,734"], correctAnswer: "11,513,149"),
        QuizQuestion(question: "Name one traditional Emirati garment mentioned in the profile.", options: ["Kandura", "Chut Thai", "Hanfu", "Sari"], correctAnswer: "Kandura")
    ],

    // OMAN 🇴🇲
    "Oman": [
        QuizQuestion(question: "What is Oman’s capital?", options: ["Muscat", "Riyadh", "Tokyo", "Beijing"], correctAnswer: "Muscat"),
        QuizQuestion(question: "Which region is Oman in?", options: ["Western Asia", "Eastern Asia", "Southern Asia", "South-eastern Asia"], correctAnswer: "Western Asia"),
        QuizQuestion(question: "Which language is listed for Oman?", options: ["Arabic", "Vietnamese", "Japanese", "Thai"], correctAnswer: "Arabic"),
        QuizQuestion(question: "What currency code is listed for Oman?", options: ["OMR", "QAR", "SAR", "¥"], correctAnswer: "OMR"),
        QuizQuestion(question: "Which iconic peak is named for Oman?", options: ["Jebel Shams", "Jebel Jais", "Jabal Sawda", "Mount Fuji"], correctAnswer: "Jebel Shams"),
        QuizQuestion(question: "What population is listed for Oman?", options: ["5,494,690", "4,865,298", "2,972,215", "1,600,370"], correctAnswer: "5,494,690"),
        QuizQuestion(question: "Name one clothing item mentioned as part of men’s traditional dress in Oman.", options: ["Kumma", "Kimono", "Sari", "Chut Thai"], correctAnswer: "Kumma")
    ],

    // QATAR 🇶🇦
    "Qatar": [
        QuizQuestion(question: "What is Qatar’s capital?", options: ["Doha", "Manama", "Kuwait City", "Abu Dhabi"], correctAnswer: "Doha"),
        QuizQuestion(question: "Which region is Qatar in?", options: ["Western Asia", "Southern Asia", "Eastern Asia", "South-eastern Asia"], correctAnswer: "Western Asia"),
        QuizQuestion(question: "Which language is listed first for Qatar?", options: ["Arabic", "Japanese", "Thai", "Hindi"], correctAnswer: "Arabic"),
        QuizQuestion(question: "What currency code is listed for Qatar?", options: ["QAR", "OMR", "SAR", "BHD"], correctAnswer: "QAR"),
        QuizQuestion(question: "How does Qatar’s profile describe its terrain regarding mountain peaks?", options: ["Predominantly low-lying, with no notable peak clearly established", "Home to Kangchenjunga", "Home to Mount Fuji", "Home to Fansipan"], correctAnswer: "Predominantly low-lying, with no notable peak clearly established"),
        QuizQuestion(question: "What population is listed for Qatar?", options: ["2,972,215", "1,600,370", "5,494,690", "11,513,149"], correctAnswer: "2,972,215"),
        QuizQuestion(question: "Name one traditional garment mentioned in Qatar’s profile.", options: ["Abaya", "Kimono", "Sari", "Chut Thai"], correctAnswer: "Abaya")
    ],

    // BAHRAIN 🇧🇭
    "Bahrain": [
        QuizQuestion(question: "What is Bahrain’s capital?", options: ["Manama", "Doha", "Muscat", "Bangkok"], correctAnswer: "Manama"),
        QuizQuestion(question: "Which region is Bahrain in?", options: ["Western Asia", "Eastern Asia", "Southern Asia", "South-eastern Asia"], correctAnswer: "Western Asia"),
        QuizQuestion(question: "Which language is listed first for Bahrain?", options: ["Arabic", "Vietnamese", "Thai", "Japanese"], correctAnswer: "Arabic"),
        QuizQuestion(question: "What currency code is listed for Bahrain?", options: ["BHD", "KWD", "AED", "INR"], correctAnswer: "BHD"),
        QuizQuestion(question: "How does Bahrain’s profile describe its terrain regarding mountain peaks?", options: ["Predominantly low-lying, with no notable peak clearly established", "Home to Jebel Jais", "Home to Doi Inthanon", "Home to Mount Everest (Qomolangma)"], correctAnswer: "Predominantly low-lying, with no notable peak clearly established"),
        QuizQuestion(question: "What population is listed for Bahrain?", options: ["1,600,370", "2,972,215", "4,865,298", "5,494,690"], correctAnswer: "1,600,370"),
        QuizQuestion(question: "Name one traditional garment mentioned in Bahrain’s profile.", options: ["Thobe", "Kimono", "Kandura", "Áo dài"], correctAnswer: "Thobe")
    ]
]
