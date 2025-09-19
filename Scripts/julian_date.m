function JD = julian_date(epoch_year, epoch_day)
    % Converting a date given in a TLE to a Julian time

    % Convert a two-digit year to four digits if necessary
    if epoch_year < 57  % Convention: TLE years < 57 are in 2000s, >= 57 are in 1900s
        year = 2000 + epoch_year;
    else
        year = 1900 + epoch_year;
    end

    JD = 367*year - fix(7*(year + fix(10/12))/4) ...
        + fix(275/9) + epoch_day + 1721013.5;

end