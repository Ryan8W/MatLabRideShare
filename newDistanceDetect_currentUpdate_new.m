%global key;
%InitKeyboard();

brick.SetColorMode(1,4);

%RTurnRange = 20; %replace with whatever dist is the min to be able to turn
%prevbumps = 0;
backupCounter = 0;
prevDistance = 0;
rightCounter = 0;
leftCounter = 0;

while 1

    distance = brick.UltrasonicDist(3);
    bump = brick.TouchPressed(2);
    %totalbumps = brick.TouchBumps(2);

    brick.MoveMotor('A',-30);
    brick.MoveMotor('B',-30);
    pause(0.3);

    if (prevDistance > distance)
        rightCounter = rightCounter + 1;
        if (rightCounter == 10)
            brick.StopAllMotors();
            brick.MoveMotor('A',-50);
            brick.MoveMotor('B',10);
            pause(0.3);
            brick.StopAllMotors();
            rightCounter = 0;
        else
            %rightCounter = rightCounter -1;
        %second if statement
        end
    end
    if (prevDistance < distance)
        leftCounter = leftCounter + 1;
        if (leftCounter == 10)
            brick.StopAllMotors();
            brick.MoveMotor('A',10);
            brick.MoveMotor('B',-50);
            pause(0.3);
            brick.StopAllMotors();
            leftCounter = 0;
        else
            %leftCounter = leftCounter -1;
        %second if statement
        end
        
    end
    if distance > 120
        brick.MoveMotor('AB', -30);
        pause(0.5);
        turnRight(brick);
        brick.MoveMotor('AB', -30);
        pause(0.5);
        brick.StopAllMotors();
    end
    %{
    if (distance > 5 && distance < 15)%isBetween(distance, 15, 25))%distance>=RTurnRange)
        %turnRight(brick);
         brick.MoveMotor('A',-50);
         brick.MoveMotor('B',-50);
         pause(0.3);
         brick.StopAllMotors();
    elseif(distance < 5)
         brick.MoveMotor('A',-90);
         brick.MoveMotor('B',-50);
         pause(0.3);
         brick.StopAllMotors();
    elseif(distance > 15)
         brick.MoveMotor('A',-50);
         brick.MoveMotor('B',-90);
         pause(0.3);
         brick.StopAllMotors();
    end
    %}
    if (bump == 1)%totalbumps > prevbumps || bump == 1)
        distance = brick.UltrasonicDist(3);
        if distance > 40
            turnRight(brick);
        else 
            %turnLeft(brick);
        end
        %prevbumps = totalbumps;
    end
   
    %brick.MoveMotor('A',-50);
    %brick.MoveMotor('B',-55);
    %pause(0.5); %adjust time if the if-else statement is slow to run
    %brick.StopAllMotors();
    colorDetect(brick);

    if (prevDistance == distance)
        backupCounter = backupCounter + 1;
        if (backupCounter == 5)
            brick.MoveMotor('AB', 30);
            pause(1);
            brick.StopAllMotors();
            backupCounter = 0;
            if distance > 40
                turnRight(brick);
            else 
                turnLeft(brick);
            end
        
        else
            %backupCounter = 0;
        %second if statement
        end
    end
    prevDistance = distance;

end

function turnLeft(brick)
    brick.MoveMotor('AB', 30);
    pause(1);
    brick.MoveMotor('A',-30);
    brick.MoveMotor('B',30);
    pause(1.5);
   
end

function turnRight(brick)
    brick.MoveMotor('AB', 30);
    pause(1);
    brick.MoveMotor('A',30);
    brick.MoveMotor('B',-30);
    pause(1.5);
    brick.StopAllMotors();
   
end



function detectedColor = colorDetect(brick)
%detectedColor = "";
color = brick.ColorRGB(1);
r = color(1);
g = color(2);
b = color(3);

if ((r > 200) && (r > g) && (g > b))
    detectedColor = "Yellow";
    disp("Yellow");
elseif(b < g && b < r)
    detectedColor = "Brown";
    disp("Brown");
elseif ((r > 1.8*g) && (r > 1.5*b))
    detectedColor = "Red";
    disp("Red");
    colorResponse(detectedColor, brick);
    %previousColor = detectedColor;
elseif((g > 1.5*r) && (g > 1.5*b))
    detectedColor = "Green";
    disp("Green");
    colorResponse(detectedColor, brick);
elseif(b > 1.5*r)
    detectedColor = "Blue";
    disp("Blue");
    colorResponse(detectedColor, brick);
else
    disp("No color recognized");
    detectedColor = "NoColor";
end
end

function colorResponse(color, brick)
%if (color == prevColor)
%   return;
%else
    if(color == "Green")
    brick.StopAllMotors();
    brick.beep();
    pause(0.3);
    brick.beep();
    pause(0.3);
    brick.beep();
    %brick.MoveMotor('AB',-50);
    %pause(1);
    global key;
    InitKeyboard();
    while 1
        pause(0.1);
        switch key
            case 'uparrow'
                disp('Up arrow pressed');
                brick.MoveMotor('AB',-50);
                pause(0.1);
                %colorDetect(brick);
            case 'downarrow'
                disp('down arrow pressed');
                brick.MoveMotor('AB',50);
                pause(0.1);
                %colorDetect(brick);
            case 'leftarrow'
                disp('left arrow pressed');
                brick.MoveMotor('A',-50);
                brick.MoveMotor('B',50);
                pause(0.1);
                %colorDetect(brick);
            case 'rightarrow'
                disp('right arrow pressed');
                brick.MoveMotor('A',50);
                brick.MoveMotor('B',-50);
                pause(0.1);
                %colorDetect(brick);
            case 0 
                brick.StopMotor('AB');
            case 'e'
                brick.MoveMotor('C', 20);
                pause(0.1);
                brick.StopAllMotors();
            case 'r'
                brick.MoveMotor('C', -20);
                pause(0.1);
                brick.StopAllMotors();
            case 'q'
                break;
        end
    end
    CloseKeyboard();

elseif(color == "Blue")
    brick.StopAllMotors();
    brick.beep();
    pause(0.3);
    brick.beep();
    global key;
    InitKeyboard();
    while 1
        pause(0.1);
        switch key
            case 'uparrow'
                disp('Up arrow pressed');
                brick.MoveMotor('AB',-50);
                pause(0.1);
                %colorDetect(brick);
            case 'downarrow'
                disp('down arrow pressed');
                brick.MoveMotor('AB',50);
                pause(0.1);
                %colorDetect(brick);
            case 'leftarrow'
                disp('left arrow pressed');
                brick.MoveMotor('A',-50);
                brick.MoveMotor('B',50);
                pause(0.1);
                %colorDetect(brick);
            case 'rightarrow'
                disp('right arrow pressed');
                brick.MoveMotor('A',50);
                brick.MoveMotor('B',-50);
                pause(0.1);
                %colorDetect(brick);
            case 0 
                brick.StopMotor('AB');
            case 'e'
                brick.MoveMotor('C', 20);
                pause(0.1);
                brick.StopAllMotors();
            case 'r'
                brick.MoveMotor('C', -20);
                pause(0.1);
                brick.StopAllMotors();
            case 'q'
                break;
         end
    end
CloseKeyboard();

elseif(color == "Red")
    brick.StopAllMotors();
    pause(2);
    brick.MoveMotor('AB',-50);
    pause(0.1);
    end
end
