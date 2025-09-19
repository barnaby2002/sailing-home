close all;
clc

[coe, epoch_year, epoch_day, name] = TLE_to_elements("example.tle");

minute = 60;
hour = 60*minute; %sec

day = 24*hour;
sidereal_day = 23*hour + 56*minute + 4;

year = 365.2422*day; % seconds in a year
sidereal_year = 366.2422*sidereal_day;

length = 1*day;

mu = 398600;

JD0 = julian_date(epoch_year, epoch_day);

coe_to_trajectory(coe, 286, length, mu, JD0, name, [1;1;1;1;1], false);