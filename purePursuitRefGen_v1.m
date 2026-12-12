% function Ref = purePursuitRefGen_v1(Xgl,Ygl,YawHead,Vx,Beta,tp)
%     global Track;
%     global pathindex;
%     Xpath = Track.X;
%     Ypath = Track.Y;
%     if abs(Vx)<0.05
%         Vx = 0.05;
%     end
%     Vy = Vx*tan(Beta); %Car body slip angle
% 
%     V = sqrt(Vx^2+Vy^2);
%     L = tp*V; %Lookahead distance
% 
%     % Find new Path Index
%     pathindex = findMinDist(Xgl,Ygl,Xpath,Ypath,pathindex);
% 
%     % Find Pursuit Point
%     XL = Xgl+L*cos(YawHead+Beta); %X position at lookahead distance if actual velocity is maintened
%     YL = Ygl+L*sin(YawHead+Beta); %Y position at lookahead distance if actual velocity is maintened
%     pursuitindex = findMinDist(XL,YL,Xpath,Ypath,pathindex);
%     Xpursuit = Xpath(pursuitindex);
%     Ypursuit = Ypath(pursuitindex);
% 
%     % Find yawrate       
%     alpha = atan2(Ypursuit-Ygl,Xpursuit-Xgl)-YawHead; 
%     k = 2*sin(alpha)/norm([Xgl,Ygl]-[Xpursuit,Ypursuit]);  %k = 2*sin(alpha)/L
%     Yawrate_Ref = k*Vx;
% 
%     % Find ye
%     sgn = sign(sin(alpha));
%     ye = sgn*norm([XL,YL]-[Xpursuit,Ypursuit]);
% 
%     %Output References
%     Ref = [ye;Yawrate_Ref];
% end
% 
% 
% function y = findMinDist(X,Y,Xpath,Ypath,index)
%     DO = true;
%     while DO
%         di = norm([X,Y]-[Xpath(index),Ypath(index)]);
%         index = index+1;
%         dnew = norm([X,Y]-[Xpath(index),Ypath(index)]);
%         DO = di>dnew;
%     end
%     y = index-1;
% end
% 


% function Ref = purePursuitRefGen_v1(Xgl,Ygl,YawHead,Vx,Beta,tp)
% global Track;
% global pathindex;
% Xpath = Track.X;
% Ypath = Track.Y;
% 
% % ---- tuning ----
% Lmin     = 3;     % [m]     minimum lookahead distance
% YawR_max = 1;     % [rad/s] limit on the yaw-rate reference
% 
% if abs(Vx) < 0.05
%     Vx = 0.05;
% end
% Vy = Vx*tan(Beta);            % car body slip
% V  = sqrt(Vx^2 + Vy^2);
% L  = max(tp*V, Lmin);         % lookahead distance, never smaller than Lmin
% 
% % Find new path index (closest point to the car)
% pathindex = findMinDist(Xgl,Ygl,Xpath,Ypath,pathindex);
% 
% % Find pursuit point: first path point at least L ahead of the car
% n   = numel(Xpath);
% idx = pathindex;
% while idx < n && hypot(Xpath(idx)-Xgl, Ypath(idx)-Ygl) < L
%     idx = idx + 1;
% end
% Xpursuit = Xpath(idx);
% Ypursuit = Ypath(idx);
% 
% % Position at lookahead distance if the current heading is maintained
% XL = Xgl + L*cos(YawHead+Beta);
% YL = Ygl + L*sin(YawHead+Beta);
% 
% % Find yaw rate
% alpha = atan2(Ypursuit-Ygl, Xpursuit-Xgl) - YawHead;
% alpha = atan2(sin(alpha), cos(alpha));                 % wrap to [-pi, pi]
% ld    = max(hypot(Xpursuit-Xgl, Ypursuit-Ygl), Lmin);  % avoid division by ~0
% k     = 2*sin(alpha)/ld;
% Yawrate_Ref = k*Vx;
% Yawrate_Ref = max(min(Yawrate_Ref, YawR_max), -YawR_max);
% 
% % Find ye
% sgn = sign(sin(alpha));
% ye  = sgn*norm([XL,YL]-[Xpursuit,Ypursuit]);
% 
% % Output references
% Ref = [ye; Yawrate_Ref];
% end
% 
% 
% function y = findMinDist(X,Y,Xpath,Ypath,index)
% n  = numel(Xpath);
% DO = true;
% while DO && index < n
%     di    = norm([X,Y]-[Xpath(index),Ypath(index)]);
%     index = index + 1;
%     dnew  = norm([X,Y]-[Xpath(index),Ypath(index)]);
%     DO    = di > dnew;
% end
% y = max(index-1, 1);
% end

function Ref = purePursuitRefGen_v1(Xgl,Ygl,YawHead,Vx,Beta,tp)
global Track;
global pathindex;
Xpath = Track.X;
Ypath = Track.Y;
n = numel(Xpath);

% ---- tuning ----
Lmin     = 3;     % [m]     minimum lookahead distance
YawR_max = 1;     % [rad/s] limit on the yaw-rate reference

if abs(Vx) < 0.05
    Vx = 0.05;
end
Vy = Vx*tan(Beta);
V  = sqrt(Vx^2 + Vy^2);
L  = max(tp*V, Lmin);

% Closest path point (index wraps around at the end of the track)
pathindex = findMinDist(Xgl,Ygl,Xpath,Ypath,pathindex);

% Pursuit point: first path point at least L away, going forward (with wrap)
idx = pathindex;
cnt = 0;
while hypot(Xpath(idx)-Xgl, Ypath(idx)-Ygl) < L && cnt < n
    idx = idx + 1;
    if idx > n, idx = 1; end
    cnt = cnt + 1;
end
Xpursuit = Xpath(idx);
Ypursuit = Ypath(idx);

XL = Xgl + L*cos(YawHead+Beta);
YL = Ygl + L*sin(YawHead+Beta);

alpha = atan2(Ypursuit-Ygl, Xpursuit-Xgl) - YawHead;
alpha = atan2(sin(alpha), cos(alpha));
ld    = max(hypot(Xpursuit-Xgl, Ypursuit-Ygl), Lmin);
Yawrate_Ref = 2*sin(alpha)/ld*Vx;
Yawrate_Ref = max(min(Yawrate_Ref, YawR_max), -YawR_max);

sgn = sign(sin(alpha));
ye  = sgn*norm([XL,YL]-[Xpursuit,Ypursuit]);

Ref = [ye; Yawrate_Ref];
end


function y = findMinDist(X,Y,Xpath,Ypath,index)
n   = numel(Xpath);
cnt = 0;
while cnt < n
    nxt = index + 1;
    if nxt > n, nxt = 1; end
    if hypot(X-Xpath(nxt), Y-Ypath(nxt)) < hypot(X-Xpath(index), Y-Ypath(index))
        index = nxt;
        cnt   = cnt + 1;
    else
        break
    end
end
y = index;
end