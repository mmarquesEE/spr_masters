function width = fwhm(curve)
%FWHM Full width at half maximum of an inverted SPR dip, in sample intervals.
% The half-maximum level is halfway between the curve minimum and maximum.
% Returns NaN if either side of the minimum has no half-depth crossing.

    curve = double(curve(:).');
    if numel(curve) < 3 || any(~isfinite(curve))
        error('fwhm:curve', 'Input must be a finite curve with at least 3 samples.');
    end
    [minimum, index] = min(curve);
    halfDepth = (minimum + max(curve)) / 2;
    left = find(curve(1:index-1) >= halfDepth, 1, 'last');
    right = index + find(curve(index+1:end) >= halfDepth, 1, 'first');
    if isempty(left) || isempty(right)
        width = NaN;
        return;
    end
    leftCrossing = left + (halfDepth - curve(left)) / (curve(left+1) - curve(left));
    rightCrossing = right - 1 + ...
        (halfDepth - curve(right-1)) / (curve(right) - curve(right-1));
    width = rightCrossing - leftCrossing;
end
