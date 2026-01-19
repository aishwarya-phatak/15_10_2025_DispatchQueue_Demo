//
//  ViewController.swift
//  15_10_2025_DispatchQueue_Demo
//
//  Created by Vishal Jagtap on 19/01/26.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
//        dispatchQueue1()
        dispatchQueue2()
        
    }

    func dispatchQueue1(){
        let queue1 = DispatchQueue(label: "queue1")
        queue1.sync {
            for i in 1...500{
                print("Task 1 executing \(queue1.description) -- \(Thread.isMainThread) -- \(Thread.current) -- \(Thread.description()) --\(Thread.threadPriority())")
            }
        }
        
        queue1.sync {
            for i in 1...10000{
                print("Task 2 executing \(queue1.description) -- \(Thread.isMainThread) -- \(Thread.current) -- \(Thread.description()) --\(Thread.threadPriority())")
            }
        }
        
        queue1.sync {
            print("Task 3 executing \(queue1.description) -- \(Thread.isMainThread) -- \(Thread.current) -- \(Thread.description()) --\(Thread.threadPriority())")
        }
        
        queue1.sync {
            print("Task 4 executing \(queue1.description) -- \(Thread.isMainThread) -- \(Thread.current) -- \(Thread.description()) --\(Thread.threadPriority())")
        }
    }
    
    func dispatchQueue2(){
        let queue2 = DispatchQueue(label: "queue2")
        queue2.async {
            for i in 1...50000{
                print("Task 1 executing \(i) -- \(queue2.description) -- \(Thread.isMainThread) -- \(Thread.current) -- \(Thread.description()) --\(Thread.threadPriority())")
            }
        }
        
        queue2.async {
            for i in 1...10000{
                print("Task 2 executing \(i) -- \(queue2.description) -- \(Thread.isMainThread) -- \(Thread.current) -- \(Thread.description()) --\(Thread.threadPriority())")
            }
        }
        
        queue2.async {
            print("Task 3 executing \(queue2.description) -- \(Thread.isMainThread) -- \(Thread.current) -- \(Thread.description()) --\(Thread.threadPriority())")
        }
        
        print("Individual task -- \(Thread.isMainThread) -- \(Thread.current) -- \(Thread.description()) --\(Thread.threadPriority())")
        
        DispatchQueue.main.async {
            print("Task on main thread -- \(Thread.isMainThread) -- \(Thread.current) -- \(Thread.description()) --\(Thread.threadPriority())")
        }
        
        queue2.async {
            print("Task 4 executing \(queue2.description) -- \(Thread.isMainThread) -- \(Thread.current) -- \(Thread.description()) --\(Thread.threadPriority())")
           
        }
    }
    
}
