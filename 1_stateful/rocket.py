# Stateful: the rocket remembers its fuel and state between calls.

class Rocket:
    def __init__(self):
        self.fuel = 0
        self.state = "ON_PAD"

    def add_fuel(self, amount):
        self.fuel += amount
        print("fuel:", self.fuel)

    def launch(self):
        if self.state == "LAUNCHED":
            print("already in flight")
        elif self.fuel < 100:
            print("not enough fuel")
        else:
            self.state = "LAUNCHED"
            print("liftoff!")


rocket = Rocket()
rocket.launch()
rocket.add_fuel(100)
rocket.launch()
rocket.launch()
