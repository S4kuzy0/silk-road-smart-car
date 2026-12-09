// Rev C: a bounded first motor check on a stand. Use the race sketch afterward.
constexpr uint8_t LEFT_FORWARD = 5;
constexpr uint8_t LEFT_REVERSE = 6;
constexpr uint8_t RIGHT_FORWARD = 9;
constexpr uint8_t RIGHT_REVERSE = 10;
constexpr uint8_t TEST_PWM = 110;
constexpr unsigned long PULSE_MS = 450;

bool pulseActive = false;
unsigned long pulseStarted = 0;

void stopMotors() {
  analogWrite(LEFT_FORWARD, 0);
  analogWrite(LEFT_REVERSE, 0);
  analogWrite(RIGHT_FORWARD, 0);
  analogWrite(RIGHT_REVERSE, 0);
  digitalWrite(LED_BUILTIN, LOW);
  pulseActive = false;
}

void setup() {
  pinMode(LEFT_FORWARD, OUTPUT);
  pinMode(LEFT_REVERSE, OUTPUT);
  pinMode(RIGHT_FORWARD, OUTPUT);
  pinMode(RIGHT_REVERSE, OUTPUT);
  pinMode(LED_BUILTIN, OUTPUT);
  stopMotors();
  Serial.begin(115200);
  Serial.println(F("Rev C bench: wheels lifted. L=left, R=right, F=both, X=stop."));
}

void loop() {
  if (pulseActive && millis() - pulseStarted >= PULSE_MS) {
    stopMotors();
    Serial.println(F("STOP"));
  }

  if (!Serial.available()) {
    return;
  }

  const char command = Serial.read();
  if (command == 'X' || command == 'x') {
    stopMotors();
    Serial.println(F("STOP"));
    return;
  }
  if (pulseActive) {
    return;
  }

  const bool left = command == 'L' || command == 'l' || command == 'F' || command == 'f';
  const bool right = command == 'R' || command == 'r' || command == 'F' || command == 'f';
  if (!left && !right) {
    return;
  }

  pulseStarted = millis();
  pulseActive = true;
  digitalWrite(LED_BUILTIN, HIGH);
  if (left) {
    analogWrite(LEFT_FORWARD, TEST_PWM);
  }
  if (right) {
    analogWrite(RIGHT_FORWARD, TEST_PWM);
  }
}
