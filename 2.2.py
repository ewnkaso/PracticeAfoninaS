class Tour:
    def __init__(self, country, duration, price):
        self.country = country
        self.duration = duration
        self.price = price
    def show_info(self):
        print(f"Страна: {self.country}")
        print(f"Длительность поездки: {self.duration}")
        print(f"Стоимость: {self.price}")
    def requirements(self):
        print("Для поездки необходимы:")
        print("- Заграничный паспорт")
        print("- Билеты")
        print("- Проживание")

class AdventureTour(Tour):
    def __init__(self, country, duration, price, activity):
        super().__init__(country, duration, price)
        self.activity = activity

    def requirements(self):
        print("Для тура с активным отдыхом необходимы:")
        print("- Удобная одежда")
        print("- Спортивное снаряжение")
        print("- Медицинская страховка")
    def show_activity(self):
        print(f"Тип активности:{self.activity}")

print("Базовый класс - обычный тур:")
tour = Tour("Италия", 10, 120000)
tour.show_info()
tour.requirements()

print("Производный класс - Тур с активным отдыхом:")
adventure = AdventureTour("Норвегия", 7, 150000, "Поход в горы")
adventure.show_info()
adventure.show_activity()
adventure.requirements()
