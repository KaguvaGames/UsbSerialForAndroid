// Echo sketch for the UsbSerialForAndroid demo's hardware test: sends back every byte it receives.
// Upload it to an Arduino (Uno, Nano, Mega, Leonardo...) and plug the board into the phone with an OTG adapter.
void setup() {
  Serial.begin(115200);
}

void loop() {
  while (Serial.available() > 0) {
    Serial.write(Serial.read());
  }
}
