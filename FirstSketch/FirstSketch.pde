Table data;
color shade1; 
color shade2;
color shade3;
color shade4;
color shade5;
color shade6;

PImage Deliveroo;
PImage JustEat;
PImage Monzo;
PImage Moodle;
PImage Outlook;
PImage Puregym;
PImage Seats;
PImage Snap;
PImage Tiktok;
PImage Whatsapp;
PImage Youtube;

void setup() {
  size(1400,800);
  background(248);
  imageMode(CENTER);
  
  data = loadTable("Dear Data.csv", "header");
  println(data.getRowCount());
  
  shade1 = color (#E53935); //red
  shade2 = color (#2E7D32); //green
  shade3 = color (#C9A000); //yellow
  shade4 = color (#2457D6); //blue
  shade5 = color (#E67E22); //orange
  shade6 = color (#9333EA); //purple
  
  Deliveroo = loadImage("Deliveroo.png");
  JustEat = loadImage("JustEat.png");
  Monzo = loadImage("Monzo.png");
  Moodle = loadImage("Moodle.png");
  Outlook = loadImage("Outlook.jpeg");
  Puregym = loadImage("Puregym.jpeg");
  Seats = loadImage("Seats.png");
  Snap = loadImage("Snap.png");
  Tiktok = loadImage("Tiktok.png");
  Whatsapp = loadImage("Whatsapp.jpeg");
  Youtube = loadImage("Youtube.jpeg");


  noLoop(); // Stops void draw from looping continuosly
}

void draw() {
      
    fill(0);
    textAlign(CENTER);
    textSize(28);
    text("The Scroll Cycle", 700, 30);

    textSize(14);
    text("100 observations of smartphone usage - Larger rings represent longer usage", 700, 52);
    
   textSize(14);
   
   fill(shade1);
   text("Entertainment",200,75);
   
   fill(shade4);
   text("Education",400,75);
   
   fill(shade2);
   text("Health",600,75);
   
   fill(shade3);
   text("Food",800,75);
   
   fill(shade5);
   text("Communication",1000,75);
   
   fill(shade6);
   text("Banking",1200,75);
   
  for (int i = 0; i < data.getRowCount(); i++) {
    
    TableRow row = data.getRow(i);
    
    int Duration = row.getInt("Duration(Mins)");
    String Use = row.getString("Use");
    String Apps = row.getString("Apps");
    
    int x = 160 + (i % 10) * 120;
    int y = 135 + (i / 10) * 68;
    
   
    AppUsage app = new AppUsage(Duration, Use, Apps);
    app.display(x, y);  }

}

void drawRings(int Duration, String Use, String Apps,int x, int y) {
  
  if (Apps.equals("Seats")){
    image(Seats,x,y,25,25);
  } else if (Apps.equalsIgnoreCase("JustEat")){
    image(JustEat,x,y,25,25);
  } else if (Apps.equals("Monzo")){
    image(Monzo,x,y,25,25);
  } else if (Apps.equals("Deliveroo")){
    image(Deliveroo,x,y,25,25);
  } else if (Apps.equals("Moodle")){
    image(Moodle,x,y,25,25);
  } else if (Apps.equals("Outlook")){
    image(Outlook,x,y,25,25);
  } else if (Apps.equals("Puregym")){
    image(Puregym,x,y,25,25);
  } else if (Apps.equals("Seats")){
    image(Seats,x,y,25,25);
  } else if (Apps.equals("Snapchat")){
    image(Snap,x,y,25,25);
  } else if (Apps.equals("Tiktok")){
    image(Tiktok,x,y,25,25);
  } else if (Apps.equals("Whatsapp")){
    image(Whatsapp,x,y,25,25);
  } else if (Apps.equals("Youtube")){
    image(Youtube,x,y,25,25);
  }
  
  noFill();
  strokeWeight(2);
  
  if (Use.equals("Entertainment")){
    stroke(shade1);
  }else if (Use.equals("Education")){
    stroke(shade4);
  }else if (Use.equals("Health")){
    stroke(shade2);
  }else if (Use.equals("Food")){
    stroke(shade3);
  }else if (Use.equals("Communication")){
    stroke(shade5);
  }else if (Use.equals("Banking")){
    stroke(shade6);
  }
  
  circle(x, y, 35 + Duration * 0.5);
}
  
  class AppUsage {
    
    int Duration;
    String Use;
    String Apps;
    
    AppUsage(int d, String u, String a) {
      Duration = d;
      Use = u;
      Apps = a;
    }
    
    void display(int x, int y) {
      drawRings(Duration, Use, Apps, x, y);
    }
  }
  
 
  
 
