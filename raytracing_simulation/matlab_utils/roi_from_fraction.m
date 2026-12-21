function indices = roi_from_fraction(bounds, pixelCount)
%ROI_FROM_FRACTION Convert normalized [start end] intervals to pixel indices.
% Each row of bounds is one interval; 0 and 1 select the first and last pixel.
    limits = round(1 + bounds * (pixelCount - 1));
    indices = [];
    for interval = 1:size(limits, 1)
        indices = [indices, limits(interval, 1):limits(interval, 2)]; %#ok<AGROW>
    end
end
