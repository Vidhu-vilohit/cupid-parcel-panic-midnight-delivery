local paused = false
local highScore = 0

local stamina =100 


function love.load()
  
  -- Runs once when the game starts.
  x, y = 480, 320
  timer=30
  score=0
  stamina = 100
  state="title"
  mission=1
  carX=0
  carY=350
  carSpeed=150
  car2X=900
  car2Y=270
  car2Speed=180
  car3X=510
  car3Y=0
  car3Speed=120
end

function love.update(dt)
  if paused then
    return
  end
  if state == "title" then return end
  
  -- Runs every frame. dt is the time since the last frame, in seconds.
  local speed = 250
  if love.keyboard.isDown("Ishift", "rshift") and
    stamina > 0 then 
    speed = speed *2
    stamina = math.max(0,stamina - 25 * dt)
  else
    stamina = math.min(100, stamina + 15 * dt )
  end
    
  
 
  if timer<=0 or delivered then return end
  carX=carX+carSpeed*dt
  if carX > 960 then
  carX=-60
  end
    car2X=car2X-car2Speed*dt
    if car2X < -60 then
      car2X=960
    end
  car3Y=car3Y+car3Speed*dt
  if car3Y>640 then
    car3Y=-60
  end

  if not delivered then
    timer= math.max(0,timer-dt)
  end
  if love.keyboard.isDown("left") then x = x - speed * dt end
  if love.keyboard.isDown("right") then x = x + speed * dt end
  if love.keyboard.isDown("up") then y = y - speed * dt end
  if love.keyboard.isDown("down") then y = y + speed * dt end
  x=math.max(18,math.min(942,x))
  y=math.max(18,math.min(622,y))
  if math.abs(x-carX-30)<48 and
    math.abs(y-carY-15)<33 then
    timer=math.max(0,timer-5)
    x,y=480,320
  end
    
 if math.abs(x-car2X-30)<48 and
    math.abs(y-car2Y-15)<33 then
    timer=math.max(0,timer-5)
    x,y=480,320
  end
  if math.abs(x-car3X-15)<33 and
    math.abs(y-car3Y-30)<48 then
    timer=math.max(0,timer-5)
    x,y=480,320
  end
  if math.abs(x-192.5)<25 and
    math.abs(y-302.5)<25 then collected=true end
  if collected and math.abs(x-795)<30 and 
    math.abs(y-305)<30 then
    score=score+100 +math.floor(timer)*2
    
    if score > highScore then
      highScore = score
    end
    if mission<3 then
      mission=mission+1
      carSpeed=carSpeed +30
      car2Speed=car2Speed+30
      car3Speed=car3Speed+30
      collected=false 
      timer=30
      x,y=480,320
    else
     delivered=true
  end
end
end
function love.draw()
  if paused then
    love.graphics.clear(0.05,0.05,0.15)
    love.graphics.setColor(1,0.8,0)
    love.graphicw.print("PAUSED",390,280,0,4,4)
    love.graphics.setColor(1,1,1)
    love.graphics.print("Press P to Resume",370,360,0,2,2)
    return
  end
  if state == "title" then
    love.graphics.clear(0.03,0.06,0.12)
    love.graphics.setColor(1,0.8,0.2) 
    love.graphics.rectangle("line",30,30,900,5,80)
    love.graphics.setFont(love.graphics.newFont(32))
    love.graphics.setColor(1,0.8,0.2)
    love.graphics.printf("Parcel Panic : Midnight Delivery",0,250,960,"center")
    love.graphics.setColor(1,1,1)
    love.graphics.setFont(love.graphics.newFont(12))
    love.graphics.printf("Press SPACE to Start",0,320,960,"center")
    love.graphics.printf("Avoid cars and deliver 3 parcels!",0,380,960,"center")
    return
  end
  -- Runs every frame after update. Draw everything here.
  love.graphics.setColor(0.05,0.15,0.08)
  love.graphics.rectangle("fill",0,0,960,640)
  love.graphics.setColor(0.30,0.30,0.30)
  love.graphics.rectangle("fill",380,0,200,640)
  love.graphics.rectangle("fill",0,240,960,160)
  love.graphics.setColor(1,1,1)
  love.graphics.rectangle("fill",476,20,8,50)
  love.graphics.rectangle("fill",476,100,8,50)
  love.graphics.rectangle("fill",476,180,8,50)
  love.graphics.rectangle("fill", 476,420,8,50)
  love.graphics.rectangle("fill",476, 500, 8,50)
  love.graphics.rectangle("fill", 476,580,8,50)
  love.graphics.rectangle("fill",20,316,50,8)
  love.graphics.rectangle("fill",100,316,50,8)
  love.graphics.rectangle("fill",180,316,50,8)
  love.graphics.rectangle("fill",260,316,50,8)
  love.graphics.rectangle("fill",600,316,50,8)
  love.graphics.rectangle("fill",680,316,50,8)
  love.graphics.rectangle("fill",760,316,50,8)
  love.graphics.rectangle("fill",840,316,50,8)
  love.graphics.setColor(0.6,0.3,0.2)
  love.graphics.rectangle("fill",80,80,200,120)
  love.graphics.rectangle("fill",680,80,200,120)
  love.graphics.rectangle("fill",80,440,200,120)
  love.graphics.rectangle("fill",680,440,200,120)
  love.graphics.setColor(1,0.9,0.3)
  for i=0,3 do
    love.graphics.rectangle("fill",100+i*45,100,20,25)
    love.graphics.rectangle("fill",700+i*45,100,20,25)
    love.graphics.rectangle("fill",100+i*45,460,20,25)
    love.graphics.rectangle("fill",700+i*45,460,20,25)
  end
  love.graphics.setColor(0.2,0.1,0.05)
  love.graphics.rectangle("fill",165,150,30,50)
  love.graphics.rectangle("fill",765,150,30,50)
  love.graphics.rectangle("fill",165,510,30,50)
  love.graphics.rectangle("fill",765,510,30,50)
  love.graphics.setColor(0.1,0.5,0.2)
  love.graphics.circle("fill",40,140,22)
  love.graphics.circle("fill",320,140,22)
  love.graphics.circle("fill",640,140,22)
  love.graphics.circle("fill",920,140,22)
  love.graphics.circle("fill",40,500,22)
  love.graphics.circle("fill",320,500,22)
  love.graphics.circle("fill",640,500,22)
  love.graphics.circle("fill",920,500,22)
  love.graphics.setColor(1,1,0)
  if not collected then
    love.graphics.rectangle("fill",180,290,25,25)end
  love.graphics.setColor(0,1,0)
  love.graphics.rectangle("fill",780,290,30,30)
  love.graphics.setColor(0.20,0.80,0.90)
  love.graphics.circle("fill",x,y,18)
  love.graphics.setColor(1,0,0)
  love.graphics.rectangle("fill",carX,carY,60,30)
  love.graphics.setColor(0.3,0.8,1)
  love.graphics.rectangle("fill",carX+15,carY+5,25,20)
  love.graphics.setColor(0.2,0.4,1)
  love.graphics.rectangle("fill",car2X,car2Y,60,30)
  love.graphics.setColor(0.7,0.9,1)
  love.graphics.rectangle("fill",car2X+15,car2Y+5,25,20)
  love.graphics.setColor(1,0.8,0)
  love.graphics.rectangle("fill",car3X,car3Y,30,60)
  love.graphics.setColor(0.7,0.9,0)
  love.graphics.rectangle("fill",car3X+5,car3Y+15,20,25)
  love.graphics.setColor(1,0.8,0)
  love.graphics.print("High Score:"..highScore,730,20,0,1.5,1.5)
  love.graphics.setColor(1,1,1) 
  love.graphics.setColor(0.2,0.2,0.2)
  love.graphics.rectangle("fill",750,70,150,12)
  if stamina < 25  then  
  love.graphics.setColor(1,0,0)
  else
    love.graphics.setColor(0.1,0)
  end
  love.graphics.rectangle("fill",750,70,stamina*1.5,12)
  love.graphics.setColor(1,1,1)
  love.graphics.print(" STAMINA:" ..math.floor(stamina).."%" ,750,50)
  
  if collected and not delivered then
    love.graphics.setColor(1,1,0)
    love.graphics.rectangle("fill",x-8,y-8,16,16)
  end
  love.graphics.setColor(1,1,1)
  if not collected then
    love.graphics.print("PICKUP",165,265)
  end
  love.graphics.print("DELIVERY",765,265)
  love.graphics.setColor(0,0,0,0.8)
  love.graphics.rectangle("fill",5,5,330,130,8,8)
  love.graphics.setColor(1,1,1)
  love.graphics.print("Parcel Panic-Midnight Delivery",10,10)
  love.graphics.print("Arrows: Move | Shift:Sprint | R:restart",10,30)
  love.graphics.print("Collect yellow and deliver to green",10,50)
  love.graphics.print("Timer Left:",10,70)
  love.graphics.print(math.ceil(timer),80,70)
  love.graphics.print("Score:"..score,10,90)
  love.graphics.print("Mission:"..mission.."/3",10,110)
  
  if collected and not delivered then 
  
    love.graphics.print("Parcel Collected!",400,40)
  end
  if timer<0  and not delivered then 
    love.graphics.setColor(1,0,0)
    love.graphics.print("GAME OVER",370,280,0,3,3)
    love.graphics.setColor(1,1,1)
    love.graphics.print("Press R to Restart",400,340,0,1.5,1.5)
    
    end
    if delivered then
    love.graphics.print("All 3 Missions Completed!",350,40)
    love.graphics.print("Final Score:"..score,400,60)
    love.graphics.print("Press R to Play Again",380,30)
  end
end
function love.keypressed(key)
  if key == "p" and state == "play"
    and timer > 0 and not delivered then 
    paused = not paused 
  end

  if key == "r" then
    paused = false
  end
  if key == "space" and state == "title" then
    state = "play" 
  end
if key=="r" then
x,y=480,320
collected=false
delivered=false
    timer=30
    score=0
    mission=1
    carX=0
    car2X=900
    car3Y=0
  end
  if key == "escape" then
    love.event.quit()
  end
end
