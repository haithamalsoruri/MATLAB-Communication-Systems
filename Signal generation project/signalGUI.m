function signalGUI

    % إنشاء نافذة
    fig = figure('Name','Signal Generator','Position',[300 200 500 400]);

    % قائمة اختيار نوع الإشارة
    uicontrol('Style','text','Position',[30 350 100 20],'String','Signal Type');
    
    signalType = uicontrol('Style','popupmenu',...
        'Position',[150 350 120 25],...
        'String',{'Step','Pulse','Ramp','Sine'});

    % مدخلات
    uicontrol('Style','text','Position',[30 310 100 20],'String','Param 1');
    param1 = uicontrol('Style','edit','Position',[150 310 120 25],'String','-2');

    uicontrol('Style','text','Position',[30 270 100 20],'String','Param 2');
    param2 = uicontrol('Style','edit','Position',[150 270 120 25],'String','2');

    % زر الرسم
    uicontrol('Style','pushbutton',...
        'Position',[150 220 120 30],...
        'String','Plot',...
        'Callback',@plotCallback);

    % محور الرسم
    ax = axes('Units','pixels','Position',[300 50 180 300]);

    % ===== دالة التنفيذ =====
    function plotCallback(~,~)
        
        t = -10:0.01:10;
        choice = get(signalType,'Value');
        
        p1 = str2double(get(param1,'String'));
        p2 = str2double(get(param2,'String'));
        
        switch choice
            case 1 % Step
                x = (t >= 0);
                
            case 2 % Pulse
                x = (t >= p1 & t <= p2);
                
            case 3 % Ramp
                x = t .* (t >= 0);
                
            case 4 % Sine
                x = sin(t);
        end
        
        plot(ax, t, x, 'LineWidth', 2);
        grid(ax, 'on');
        title(ax, 'Signal');
    end

end