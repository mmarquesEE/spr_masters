function varargout = complexPlot(varargin)

    if isscalar(varargin{1}) && isgraphics(varargin{1},"axes")
        ax = varargin{1};
        varargin(1) = [];
    else
        ax = gca;
    end

    z = varargin{1};
    f = varargin{2};

    mag = abs(f);
    L = log10(mag);

    if numel(varargin) >= 3 && ~isempty(varargin{3})

        amplitudeScale = varargin{3};

        center   = amplitudeScale(1);
        logWidth = amplitudeScale(2);
        gamma    = amplitudeScale(3);

    else

        valid = isfinite(L);

        if any(valid,"all")
            center   = median(L(valid));
            logWidth = max(iqr(L(valid)),1);
        else
            center   = 0;
            logWidth = 1;
        end

        gamma = 2;

    end

    ph = mod(angle(f)/(2*pi),1);
    ph(~isfinite(ph)) = 0;

    base = hsv2rgb(cat(3,ph,0.5*ones(size(ph)),ones(size(ph))));
    base = 0.15 + 0.85*base;

    rawShade = tanh((L-center)/logWidth);
    shade = sign(rawShade).*abs(rawShade).^gamma;

    shade(isnan(mag)) = 0;

    darkMix  = max(-shade,0);
    lightMix = max( shade,0);

    rgb = base.*(1-darkMix);
    rgb = rgb + (1-rgb).*lightMix;

    rgb(repmat(isnan(mag),1,1,3)) = 0.5;

    h = image(ax,real(z(1,:)),imag(z(:,1)),rgb, ...
        "Interpolation","bilinear");

    axis(ax,"xy","image");

    if nargout > 0
        varargout{1} = h;
    end

end
