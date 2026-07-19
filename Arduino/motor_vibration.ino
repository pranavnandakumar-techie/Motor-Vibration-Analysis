#include <Wire.h>
#include <Adafruit_ADXL345_U.h>
#include <Adafruit_Sensor.h>

Adafruit_ADXL345_Unified accel = Adafruit_ADXL345_Unified(12345);

#define SAMPLE_RATE 800
#define NUM_SAMPLES 2048
void setup() {
  Serial.begin(115200);
  
  if (!accel.begin()) {
    Serial.println("ADXL345 not found! Check wiring.");
    while (1);
  }
  
  accel.setRange(ADXL345_RANGE_4_G);
  accel.setDataRate(ADXL345_DATARATE_800_HZ);
  Serial.println("READY");
}

void loop() {
  // Wait for MATLAB to send 'S'
  if (Serial.available() && Serial.read() == 'S') {
    
    for (int i = 0; i < NUM_SAMPLES; i++) {
      sensors_event_t event;
      accel.getEvent(&event);

      // Send X, Y, Z as CSV
      Serial.print(event.acceleration.x, 4);
      Serial.print(",");
      Serial.print(event.acceleration.y, 4);
      Serial.print(",");
      Serial.println(event.acceleration.z, 4);

      delayMicroseconds(1000000 / SAMPLE_RATE);
    }
    
    Serial.println("END");
  }
}