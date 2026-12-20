# Celestial Bodies Database

A PostgreSQL database of celestial bodies — galaxies, stars, planets, moons, and planet types — built as a hands-on SQL learning project.

> قاعدة بيانات PostgreSQL للأجرام السماوية: مجرات ونجوم وكواكب وأقمار وأنواع كواكب، بُنيت كمشروع تعليمي عملي في SQL.

## What's here

- `universe.sql` — full database dump: schema (tables, primary/foreign keys, constraints) plus seed data for galaxies, stars, planets, moons, and planet types

## Restore it

```bash
psql -U postgres -f universe.sql
```

This creates the `universe` database with its tables and data.

## Author

**Omar Musa** — [@omermusa-jbjb](https://github.com/omermusa-jbjb)
