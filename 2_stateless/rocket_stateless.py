# Stateless: nothing is stored, the result depends only on the arguments.
import math


def delta_v(exhaust_velocity, full_mass, empty_mass):
    return exhaust_velocity * math.log(full_mass / empty_mass)


def launch(fuel):
    return "liftoff!" if fuel >= 100 else "not enough fuel"


print(delta_v(3000, 500, 150))
print(delta_v(3000, 500, 150))
print(launch(50))
print(launch(100))
