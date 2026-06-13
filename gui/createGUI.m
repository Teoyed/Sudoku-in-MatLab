%% createGUI.m  –  رابط گرافیکی اصلی بازی سودوکو

function createGUI(difficulty)

%% ---- ابعاد ----
CELL = 56;
GS   = CELL * 9;   % 504 px
PAD  = 16;
PW   = 240;
figW = PAD + GS + PAD + PW + PAD;  % 840 px
figH = 560;

%% ---- رنگ‌ها ----
C.BG       = [0.10 0.10 0.16];
C.CELL_FIX = [0.18 0.18 0.26];
C.CELL_USR = [0.96 0.96 0.94];
C.CELL_SEL = [0.75 0.90 1.00];
C.CELL_ERR = [1.00 0.88 0.88];
C.CELL_HNT = [0.88 1.00 0.88];
C.TXT_FIX  = [0.95 0.95 1.00];
C.TXT_USR  = [0.10 0.35 0.75];
C.TXT_ERR  = [0.85 0.15 0.15];
C.BOX_LINE = [0.15 0.15 0.25];
C.CEL_LINE = [0.65 0.65 0.70];
C.ACCENT   = [0.95 0.82 0.22];

%% ---- پازل ----
[puzzle, solution] = generatePuzzle(difficulty);
settings = difficultySettings(difficulty);

%% ---- state ----
st.board    = puzzle;
st.solution = solution;
st.fixed    = (puzzle ~= 0);
st.errMask  = false(9,9);
st.hntMask  = false(9,9);
st.errCount = 0;
st.selR     = 0;
st.selC     = 0;
st.t0       = tic;
st.over     = false;

%% ---- پنجره ----
fig = figure( ...
    'Name',            ['Sudoku  [' difficulty ']'], ...
    'NumberTitle',     'off', ...
    'MenuBar',         'none', ...
    'ToolBar',         'none', ...
    'Resize',          'off', ...
    'Position',        [60 60 figW figH], ...
    'Color',           C.BG, ...
    'KeyPressFcn',     @onKey, ...
    'CloseRequestFcn', @onClose);

%% ---- axes جدول (وسط عمودی) ----
gridY = floor((figH - GS) / 2);
axG = axes('Parent', fig, ...
    'Units','pixels','Position',[PAD gridY GS GS], ...
    'XLim',[0 9],'YLim',[0 9],'XTick',[],'YTick',[], ...
    'Color',C.CELL_USR,'Box','on','ButtonDownFcn',@onCell);
hold(axG,'on');

%% ---- پانل راست  (Y های از-پیش-محاسبه‌شده) ----
px = PAD + GS + PAD;   % x شروع = 536
cw = floor(PW/3);       % عرض هر ستون = 80
bW = floor((PW-8)/3);  % عرض دکمه نام‌پد = 77
bG = 4;
cW2 = floor((PW-6)/2); % عرض دکمه کنترل = 117

%-- عنوان --
ui(fig,'text','SUDOKU',         px,518,PW,26, 'FontSize',14,'FontWeight','bold','ForegroundColor',C.ACCENT,'BackgroundColor',C.BG,'HorizontalAlignment','center');

%-- separator --
uipanel(fig,'Units','pixels','Position',[px 511 PW 1],'BackgroundColor',[0.3 0.3 0.4],'BorderType','none');

%-- labels ردیف --
ui(fig,'text','Difficulty',     px,      491,cw,14,'FontSize',8,'ForegroundColor',[0.55 0.55 0.68],'BackgroundColor',C.BG,'HorizontalAlignment','center');
ui(fig,'text','Time',           px+cw,   491,cw,14,'FontSize',8,'ForegroundColor',[0.55 0.55 0.68],'BackgroundColor',C.BG,'HorizontalAlignment','center');
ui(fig,'text','Errors',         px+2*cw, 491,cw,14,'FontSize',8,'ForegroundColor',[0.55 0.55 0.68],'BackgroundColor',C.BG,'HorizontalAlignment','center');

%-- values ردیف --
ui(fig,'text',difficulty,       px,      467,cw,22,'FontSize',12,'FontWeight','bold','ForegroundColor',settings.color,'BackgroundColor',C.BG,'HorizontalAlignment','center');
lblTime = ui(fig,'text','00:00',px+cw,   467,cw,22,'FontSize',15,'FontWeight','bold','ForegroundColor',[0.88 0.88 1.0],'BackgroundColor',C.BG,'HorizontalAlignment','center');
lblErr  = ui(fig,'text','0',    px+2*cw, 467,cw,22,'FontSize',15,'FontWeight','bold','ForegroundColor',[0.95 0.40 0.40],'BackgroundColor',C.BG,'HorizontalAlignment','center');

%-- separator --
uipanel(fig,'Units','pixels','Position',[px 458 PW 1],'BackgroundColor',[0.3 0.3 0.4],'BorderType','none');

%-- status --
lblStat = ui(fig,'text','  Click a cell, then enter a number', px,425,PW,28, ...
    'FontSize',9,'FontWeight','bold','ForegroundColor',C.ACCENT,'BackgroundColor',[0.14 0.12 0.04],'HorizontalAlignment','left');

%-- separator --
uipanel(fig,'Units','pixels','Position',[px 419 PW 1],'BackgroundColor',[0.3 0.3 0.4],'BorderType','none');

%-- label نام‌پد --
ui(fig,'text','Enter number:',  px,401,PW,13,'FontSize',8,'ForegroundColor',[0.55 0.55 0.68],'BackgroundColor',C.BG,'HorizontalAlignment','left');

%-- نام‌پد 3×3 --
numY = [360, 318, 276];
for row_=0:2
    for col_=0:2
        n  = row_*3 + col_ + 1;
        xb = px + col_*(bW+bG);
        uicontrol(fig,'Style','pushbutton','String',num2str(n), ...
            'FontSize',15,'FontWeight','bold', ...
            'ForegroundColor',[1 1 1],'BackgroundColor',[0.18 0.38 0.68], ...
            'Units','pixels','Position',[xb numY(row_+1) bW 38], ...
            'Callback',@(~,~) enterNum(n));
    end
end

%-- delete --
uicontrol(fig,'Style','pushbutton','String','Delete  (Backspace)', ...
    'FontSize',9,'FontWeight','bold', ...
    'ForegroundColor',[1 0.7 0.7],'BackgroundColor',[0.42 0.16 0.16], ...
    'Units','pixels','Position',[px 239 PW 32],'Callback',@(~,~) delNum());

%-- separator --
uipanel(fig,'Units','pixels','Position',[px 233 PW 1],'BackgroundColor',[0.3 0.3 0.4],'BorderType','none');

%-- دکمه‌های کنترل --
ctrlData = { ...
    'New Game', [0.18 0.55 0.25],@onNewGame,  'Main Menu',[0.22 0.22 0.30],@onMainMenu, 198; ...
    'Restart',  [0.20 0.38 0.65],@onRestart,  'Hint',     [0.40 0.20 0.60],@onHint,     163; ...
    'Check',    [0.65 0.45 0.08],@onCheck,    'Solve',    [0.35 0.35 0.40],@onSolve,    128; ...
};
for ri=1:3
    y_ = ctrlData{ri,7};
    uicontrol(fig,'Style','pushbutton','String',ctrlData{ri,1}, ...
        'FontSize',9,'FontWeight','bold','ForegroundColor',[1 1 1],'BackgroundColor',ctrlData{ri,2}, ...
        'Units','pixels','Position',[px y_ cW2 30],'Callback',ctrlData{ri,3});
    uicontrol(fig,'Style','pushbutton','String',ctrlData{ri,4}, ...
        'FontSize',9,'FontWeight','bold','ForegroundColor',[1 1 1],'BackgroundColor',ctrlData{ri,5}, ...
        'Units','pixels','Position',[px+cW2+6 y_ cW2 30],'Callback',ctrlData{ri,6});
end

%-- exit --
uicontrol(fig,'Style','pushbutton','String','Exit', ...
    'FontSize',10,'FontWeight','bold', ...
    'ForegroundColor',[1 0.7 0.7],'BackgroundColor',[0.50 0.12 0.12], ...
    'Units','pixels','Position',[px 93 PW 30],'Callback',@onExit);

%% ---- تایمر ----
tmr = timer('ExecutionMode','fixedRate','Period',1.0,'TimerFcn',@tickTimer);
start(tmr);
drawBoard();

%% ==================== توابع nested ====================

    function drawBoard()
        cla(axG); hold(axG,'on');
        for r=1:9
            for c=1:9
                xp=c-1; yp=9-r;
                if     st.errMask(r,c),        bg=C.CELL_ERR;
                elseif st.hntMask(r,c),        bg=C.CELL_HNT;
                elseif st.selR==r&&st.selC==c, bg=C.CELL_SEL;
                elseif st.fixed(r,c),          bg=C.CELL_FIX;
                else,                          bg=C.CELL_USR;
                end
                fill(axG,xp+[.03,.97,.97,.03],yp+[.03,.03,.97,.97],bg, ...
                    'EdgeColor','none','HitTest','off','PickableParts','none');
                v=st.board(r,c);
                if v~=0
                    if     st.fixed(r,c),   tc=C.TXT_FIX; fs=16; fw='bold';
                    elseif st.errMask(r,c), tc=C.TXT_ERR; fs=15; fw='bold';
                    else,                   tc=C.TXT_USR; fs=15; fw='normal';
                    end
                    text(axG,xp+.5,yp+.5,num2str(v), ...
                        'HorizontalAlignment','center','VerticalAlignment','middle', ...
                        'FontSize',fs,'FontWeight',fw,'Color',tc, ...
                        'HitTest','off','PickableParts','none');
                end
            end
        end
        if st.selR>0&&~st.over
            rectangle(axG,'Position',[st.selC-1+.05,9-st.selR+.05,.9,.9], ...
                'EdgeColor',[0.20 0.60 1.00],'LineWidth',2.8,'HitTest','off');
        end
        for i=0:9
            if mod(i,3)==0; lw=2.5; lc=C.BOX_LINE; else; lw=.5; lc=C.CEL_LINE; end
            line(axG,[i i],[0 9],'Color',lc,'LineWidth',lw,'HitTest','off');
            line(axG,[0 9],[i i],'Color',lc,'LineWidth',lw,'HitTest','off');
        end
        rectangle(axG,'Position',[0 0 9 9],'EdgeColor',C.BOX_LINE,'LineWidth',3,'HitTest','off');
        set(axG,'XLim',[0 9],'YLim',[0 9],'XTick',[],'YTick',[]);
    end

    function onCell(~,~)
        if st.over, return; end
        pt=get(axG,'CurrentPoint');
        xc=pt(1,1); yc=pt(1,2);
        if xc<0||xc>9||yc<0||yc>9, return; end
        st.selC=floor(xc)+1;
        st.selR=9-floor(yc);
        if st.fixed(st.selR,st.selC)
            setStatus('  This cell is fixed','warn');
        else
            setStatus(sprintf('  Cell (%d,%d) selected — enter 1-9',st.selR,st.selC),'ok');
        end
        drawBoard();
    end

    function enterNum(n)
        if st.over, return; end
        if st.selR==0, setStatus('  First click a white cell!','warn'); return; end
        r=st.selR; c=st.selC;
        if st.fixed(r,c), setStatus('  Fixed cell!','warn'); return; end
        [ok,~]=validateMove(st.board,r,c,n);
        st.board(r,c)=n;
        if ~ok
            st.errCount=st.errCount+1; st.errMask(r,c)=true;
            set(lblErr,'String',num2str(st.errCount));
            setStatus(sprintf('  %d is wrong here!',n),'err');
        else
            st.errMask(r,c)=false; st.hntMask(r,c)=false;
            setStatus(sprintf('  %d placed correctly',n),'good');
        end
        [won,~]=checkWin(st.board,st.solution);
        if won, gameWon(); end
        drawBoard();
    end

    function delNum()
        if st.over||st.selR==0, return; end
        r=st.selR; c=st.selC;
        if st.fixed(r,c), return; end
        st.board(r,c)=0; st.errMask(r,c)=false; st.hntMask(r,c)=false;
        setStatus('  Cell cleared','ok'); drawBoard();
    end

    function onKey(~,ev)
        if st.over, return; end
        k=ev.Key; n=str2double(k);
        if ~isnan(n)&&n>=1&&n<=9,                    enterNum(n);
        elseif any(strcmp(k,{'delete','backspace'})), delNum();
        elseif strcmp(k,'leftarrow') &&st.selR>0, st.selC=max(1,st.selC-1); drawBoard();
        elseif strcmp(k,'rightarrow')&&st.selR>0, st.selC=min(9,st.selC+1); drawBoard();
        elseif strcmp(k,'uparrow')   &&st.selR>0, st.selR=max(1,st.selR-1); drawBoard();
        elseif strcmp(k,'downarrow') &&st.selR>0, st.selR=min(9,st.selR+1); drawBoard();
        end
    end

    function tickTimer(~,~)
        if ~isvalid(fig)||~ishandle(fig), stopTmr(); return; end
        if st.over, return; end
        set(lblTime,'String',formatTime(toc(st.t0)));
    end

    function stopTmr()
        try
            if isvalid(tmr)
                if strcmp(tmr.Running,'on'), stop(tmr); end
                delete(tmr);
            end
        catch, end
    end

    function setStatus(msg,kind)
        switch kind
            case 'warn', fg=[1.0 0.60 0.10]; bg=[0.18 0.12 0.04];
            case 'err',  fg=[1.0 0.40 0.40]; bg=[0.18 0.06 0.06];
            case 'good', fg=[0.40 1.00 0.50]; bg=[0.06 0.18 0.06];
            otherwise,   fg=C.ACCENT;         bg=[0.14 0.12 0.04];
        end
        set(lblStat,'String',msg,'ForegroundColor',fg,'BackgroundColor',bg);
    end

    function gameWon()
        st.over=true; stopTmr();
        setStatus('  Solved!  Congratulations!','good');
        msgbox(sprintf('Congratulations!\n\nTime: %s\nErrors: %d\nDifficulty: %s', ...
            formatTime(toc(st.t0)),st.errCount,difficulty),'You Win!','help');
    end

    function onNewGame(~,~),  stopTmr(); delete(fig); showMainMenu(); end
    function onMainMenu(~,~), stopTmr(); delete(fig); showMainMenu(); end

    function onRestart(~,~)
        st.board=puzzle; st.errCount=0;
        st.errMask=false(9,9); st.hntMask=false(9,9);
        st.selR=0; st.selC=0; st.t0=tic; st.over=false;
        set(lblErr,'String','0');
        setStatus('  Click a cell, then enter a number','ok');
        if isvalid(tmr)&&strcmp(tmr.Running,'off'), start(tmr); end
        drawBoard();
    end

    function onCheck(~,~)
        bad=false;
        for r2=1:9; for c2=1:9
            if ~st.fixed(r2,c2)&&st.board(r2,c2)~=0
                st.errMask(r2,c2)=(st.board(r2,c2)~=st.solution(r2,c2));
                if st.errMask(r2,c2), bad=true; end
            end
        end; end
        if bad, setStatus('  Incorrect cells highlighted','err');
        else,   setStatus('  Everything looks correct!','good'); end
        drawBoard();
    end

    function onHint(~,~)
        if st.over, return; end
        [hr,hc,hv]=getHint(st.board,st.solution);
        if isempty(hr), msgbox('No empty cells!','Hint','help'); return; end
        st.board(hr,hc)=hv; st.hntMask(hr,hc)=true; st.errMask(hr,hc)=false;
        st.selR=hr; st.selC=hc;
        setStatus(sprintf('  Hint: %d at row %d col %d',hv,hr,hc),'good');
        [won,~]=checkWin(st.board,st.solution); if won, gameWon(); end
        drawBoard();
    end

    function onSolve(~,~)
        ch=questdlg('Show complete solution?','Solve','Yes','No','No');
        if strcmp(ch,'Yes')
            st.board=st.solution; st.errMask=false(9,9); st.hntMask=false(9,9);
            st.over=true; stopTmr(); setStatus('  Auto-solved','ok'); drawBoard();
        end
    end

    function onExit(~,~)
        ch=questdlg('Exit Sudoku?','Exit','Yes','No','No');
        if strcmp(ch,'Yes'), stopTmr(); delete(fig); end
    end

    function onClose(~,~), stopTmr(); delete(fig); end

end

%% ---- تابع کمکی خارج از nested scope ----
function h = ui(fig,style,str,x,y,w,ht,varargin)
    h = uicontrol(fig,'Style',style,'String',str, ...
        'Units','pixels','Position',[x y w ht],varargin{:});
end
