# Tələbələrin kurslara qeydiyyatı

**Azərbaycan Texniki Universiteti** · Kompüter Mühəndisliyi · M656aS

**Fənn** — Praktikum: Python ilə data mühəndisliyi  
**Müəllim** — Nağıyev Həsən  
**Verilənlər bazası** — PostgreSQL

## Layihənin məqsədi

Universitetin qeydiyyat cədvəlini üçüncü normal formaya gətiririk. Tələbə bir kursu müxtəlif semestrlərdə götürə bilər. Hər semestr üzrə qiymət ayrıca saxlanılır.

## Komanda və iş bölgüsü

| Ad və soyad | Tələbə ID-si | Tapşırıq |
|---|---|---|
| Abdullayev Səid | — | Normallaşdırma və ER diaqramı |
| İbrahimov Nicat | — | Cədvəllər, məhdudiyyətlər və nümunə məlumatlar |
| Həmidov Əbdüləli | — | 12 SQL sorğusu və yekun yoxlama |

## Layihə sənədləri

- normalization.pdf — ilkin cədvəlin problemləri və 1NF, 2NF, 3NF mərhələləri
- er_diagram.png — cədvəllər, açarlar və əlaqələr

## İşə salınma ardıcıllığı

Layihə tamamlandıqda PostgreSQL-də ayrıca boş baza yaradın. pgAdmin Query Tool ilə eyni bazada faylları bu sıra ilə açıb icra edin.

1. **schema.sql** — cədvəlləri və əlaqələri yaradır. Təkrar icra əvvəlki layihə cədvəllərini və məlumatlarını silir.
2. **data.sql** — nümunə məlumatları əlavə edir.
3. **queries.sql** — Q1–Q10 nəticələri göstərir. Q11 bir qiyməti dəyişir, Q12 bir qeydiyyatı silir.

İlkin məlumatları bərpa etmək üçün ilk iki faylı göstərilən ardıcıllıqla yenidən işlədin.
