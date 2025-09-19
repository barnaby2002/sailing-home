function [name, tle] = read_tle(filename)

fileID = fopen(filename, 'r');

name = strip(fgetl(fileID));
% name = "";
line1 = strip(fgetl(fileID));
line2 = strip(fgetl(fileID));

fclose(fileID);

satelliteNumber = str2double(line1(3:7));
classification = line1(8);
internationalDesignator = line1(10:17);
epochYear = str2double(line1(19:20));
epochDay = str2double(line1(21:32));
firstDerivativeMeanMotion = str2double(line1(34:43));
secondDerivativeMeanMotion = str2double(line1(45:52)) * 10^str2double(line1(53:54));
bstarDrag = str2double(line1(55:59)) * 10^str2double(line1(60:61));
elementSetNumber = str2double(line1(65:68));
inclination = str2double(line2(9:16));
rightAscension = str2double(line2(18:25));
eccentricity = str2double(line2(27:33)) * 1e-7; % remove leading decimal
argumentOfPerigee = str2double(line2(35:42));
meanAnomaly = str2double(line2(44:51));
meanMotion = str2double(line2(53:63));
revolutionNumber = str2double(line2(64:68));

tle = {satelliteNumber, classification, internationalDesignator, epochYear, epochDay, ...
           firstDerivativeMeanMotion, secondDerivativeMeanMotion, bstarDrag, elementSetNumber, ...
           inclination, rightAscension, eccentricity, argumentOfPerigee, meanAnomaly, ...
           meanMotion, revolutionNumber};
end