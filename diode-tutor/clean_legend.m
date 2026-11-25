function lg = clean_legend(ax, location, fontSize)
%CLEAN_LEGEND  Legend listing only the curves that were given a DisplayName.
%
%   legend('Location', ...) on its own labels every plotted object, so helper markers,
%   guide lines and annotations show up as "data1", "data2", ...  This keeps the legend
%   to the named curves.
%
%   clean_legend(gca, 'nw', 9)

if nargin < 1 || isempty(ax), ax = gca; end
if nargin < 2, location = 'best'; end
if nargin < 3, fontSize = 9; end
objs = findobj(ax.Children, '-property', 'DisplayName', '-depth', 0);
named = objs(~cellfun(@isempty, get(objs, {'DisplayName'})));
named = flipud(named);   % Children are newest-first; list curves in plotting order
if isempty(named)
    lg = legend(ax, 'off');
    return
end
lg = legend(ax, named, 'Location', location, 'FontSize', fontSize);
end
