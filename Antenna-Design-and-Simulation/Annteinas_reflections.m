function interactive_radiation
    % إعداد النافذة
    f = figure('Name','Radiation Pattern Interactive','NumberTitle','off',...
               'Position',[100 100 800 600]);

    % إعداد القائمة المنسدلة
    typeList = {'Isotropic','Omnidirectional','Directional'};
    uicontrol('Style','popup',...
              'String',typeList,...
              'Position',[20 550 150 30],...
              'Callback',@updatePlot);

    % إعداد subplot للعرض
    ax = axes('Parent',f,'Position',[0.1 0.1 0.85 0.8]);
    
    % إعداد الزوايا
    [theta, phi] = meshgrid(linspace(0, pi, 100), linspace(0, 2*pi, 100));
    
    % تخزين الزوايا للcallback
    data.theta = theta;
    data.phi = phi;
    data.ax = ax;
    
    % الرسم الأولي
    updatePlot([], [], data);
    
    % تمكين التدوير بالماوس
    rotate3d(ax, 'on');

    % --- دالة التحديث ---
    function updatePlot(src, ~, dataIn)
        if nargin < 3
            dataIn = struct('theta',theta,'phi',phi,'ax',ax);
        end
        if nargin >=2 && ~isempty(src)
            val = src.Value;
        else
            val = 1; % Default Isotropic
        end

        theta = dataIn.theta;
        phi = dataIn.phi;
        ax = dataIn.ax;

        switch val
            case 1 % Isotropic
                R = ones(size(theta));
            case 2 % Omnidirectional
                R = abs(sin(theta));
            case 3 % Directional
                n = 10;
                R = abs(cos(theta)).^n;
        end

        % تحويل إحداثيات كروية إلى Cartesian
        [X,Y,Z] = sph2cart(phi, pi/2-theta, R);

        % تنظيف الرسم القديم
        cla(ax)
        surf(ax,X,Y,Z,'FaceAlpha',0.8,'EdgeColor','none')
        colormap(ax, jet)
        axis(ax,'equal')
        xlabel(ax,'X'); ylabel(ax,'Y'); zlabel(ax,'Z');
        title(ax,typeList{val})
        light; lighting gouraud
        view(ax,30,30)
    end
end