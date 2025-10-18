<?php

class Car {
    private $isRunning = false;
    
    public function start() {
        if (!$this->isRunning) {
            $this->isRunning = true;
            echo "Car started!\n";
        } else {
            echo "Car is already running!\n";
        }
    }
    
    public function stop() {
        if ($this->isRunning) {
            $this->isRunning = false;
            echo "Car stopped!\n";
        } else {
            echo "Car is already stopped!\n";
        }
    }
    
    public function isRunning() {
        return $this->isRunning;
    }
}

// Example usage:
$myCar = new Car();
$myCar->start();
echo "Is running: " . ($myCar->isRunning() ? "Yes" : "No") . "\n";
$myCar->start(); // Try starting again
$myCar->stop();
echo "Is running: " . ($myCar->isRunning() ? "Yes" : "No") . "\n";