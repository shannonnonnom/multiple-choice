//
//  Question.swift
//  multiple choice
//
//  Created by Zih Syuan Kuo on 2025/11/7.
//

import Foundation

struct CarQuestion: Identifiable {
    let id = UUID()
    let text: String
    let options: [String]
    let answer: String
}

// 題庫 >10 題
let allCarQuestions: [CarQuestion] = [
    CarQuestion(text: "行車時若遇前方行人穿越馬路，應該怎麼做？",
                options: ["按喇叭催促", "減速禮讓", "加速通過", "緊跟前車"],
                answer: "減速禮讓"),
    CarQuestion(text: "駕駛上高速公路時應保持？",
                options: ["安全距離", "緊跟前車", "隨意變換車道", "關閉車燈"],
                answer: "安全距離"),
    CarQuestion(text: "紅燈時應該？",
                options: ["減速通過", "加速衝過", "立即停車", "慢慢滑過"],
                answer: "立即停車"),
    CarQuestion(text: "夜間行駛應使用什麼燈？",
                options: ["遠光燈", "合適的燈光", "警示燈", "關掉所有燈"],
                answer: "合適的燈光"),
    CarQuestion(text: "遇到大雨或濃霧時，應該？",
                options: ["開啟霧燈或近光燈", "開遠光燈", "關燈節電", "停在路中央"],
                answer: "開啟霧燈或近光燈"),
    CarQuestion(text: "行駛中使用手機會造成？",
                options: ["提高專注力", "降低反應速度", "節省時間", "不影響駕駛"],
                answer: "降低反應速度"),
    CarQuestion(text: "轉彎前應該？",
                options: ["提前打方向燈", "隨意轉動方向盤", "不需要打燈", "突然減速"],
                answer: "提前打方向燈"),
    CarQuestion(text: "酒後駕車的危險是？",
                options: ["反應變慢、判斷下降", "精神變好", "駕駛更穩定", "提高視力"],
                answer: "反應變慢、判斷下降"),
    CarQuestion(text: "開車打瞌睡屬於？",
                options: ["安全駕駛", "疲勞駕駛", "防禦駕駛", "正常情況"],
                answer: "疲勞駕駛"),
    CarQuestion(text: "行駛中遇前方車輛停車讓行人，應該？",
                options: ["跟著超車", "按喇叭催促", "一起停車", "閃燈提醒"],
                answer: "一起停車"),
    CarQuestion(text: "行駛中遇到急彎，應該？",
                options: ["加速通過", "減速慢行", "按喇叭", "保持原速"],
                answer: "減速慢行"),
    CarQuestion(text: "駕駛遇交通事故現場，應？",
                options: ["加速通過", "停車避開", "拍照上傳", "倒車離開"],
                answer: "停車避開"),
    CarQuestion(text: "雨天路滑時，應？",
                options: ["加速", "減速保持距離", "緊跟前車", "切換遠光燈"],
                answer: "減速保持距離"),
    CarQuestion(text: "夜間行駛時，遇前車開啟遠光燈，應？",
                options: ["開遠光回禮", "切換近光", "忽略", "加速超車"],
                answer: "切換近光"),
    CarQuestion(text: "高速公路遇前方車輛突然減速，應？",
                options: ["靠邊停車", "迅速變換車道", "保持安全距離", "跟緊前車"],
                answer: "保持安全距離")
]
