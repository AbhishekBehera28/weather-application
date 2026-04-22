package weather;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.PrintWriter;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.util.Date;

import com.google.gson.Gson;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class weatherDetails extends HttpServlet{
	
	protected void doPost(HttpServletRequest req,HttpServletResponse resp)throws IOException,ServletException {
			resp.setContentType("text/html");
			PrintWriter out=resp.getWriter();
		/*An API (Application Programming Interface) is a way for
		  different software systems to communicate with each other. */
		
		//Get the location where we want to check the weather condition
		String location=req.getParameter("userinput");
		
		/*An API key is like a password that lets you access an API.
		 It's used to identify who is using the API, limit usage 
		 (like how many requests you can make), and sometimes to track or 
		 charge for the service. Without an API key, many services won’t allow you
		  to use their data or features.*/
		
		//my apikey (API setup)
		String apiKey="d9209e1092cb0965a3d1bd143f491bcc";
		
		String encodedCity = URLEncoder.encode(location, "UTF-8");

		
		//create the url for the openWeatherMap API request
		String apiUrl="https://api.openweathermap.org/data/2.5/weather?q="+encodedCity+"&appid="+apiKey;
		
		/*The line URL url = new URL(apiUrl); converts the URL string into a URL object,
		which is necessary for Java to establish a network connection. Without converting it, 
		Java can't connect to the API or fetch data because networking methods like openConnection() 
		only work with URL objects, not plain strings. If you skip this step and try to use the 
		string directly, you'll get a compilation error or won't be able to perform the API call.
		So, this line is essential for enabling communication with the OpenWeatherMap API.*/
		
		try {
		URL url=new URL(apiUrl);
		
		
		/*This opens a connection to the API URL and sets the HTTP method to GET.(simply iska matlab yee he
		 woo ek api(Application Programming Interface) ke sath connect hoga aur uske badd wahan se kuch data
		 GET karega, kiun ki hamm HTTP method GET diye henn).
		 We use url.openConnection() to connect to the API  and setRequestMethod("GET") sets the type
		 of HTTP request, but url.openConnection() returns a general URLConnection
		 which doesn't support HTTP methods like GET. So, we typecast it to HttpURLConnection to
		 use HTTP-specific features and make proper API requests.*/
		
		//connection with  api url
		HttpURLConnection conn=(HttpURLConnection)url.openConnection();
		conn.setRequestMethod("GET");
		
		
	  /*If you call an API from a web server, the response is usually given in JSON 
		  (JavaScript Object Notation) format.*/ //like {"location": "Delhi","temperature": 30,"weather": "Clear"}
		
		/*A stream is like a pipe that carries data — either input (coming in) or output (going out).

			Types:
			InputStream → used to read data coming in (like from a file or API).
			
			OutputStream → used to write data going out (like saving to a file or sending to a server).*/

		/*1.connection.getInputStream() gets the response from the API — but it's in raw byte format.

		  2.InputStreamReader(inputStream) converts that byte stream into characters (text) so we can
		   read it properly.*/
		
		//read the data from network(OpenweatherHome)
		InputStream inputStream=conn.getInputStream();
		InputStreamReader reader=new InputStreamReader(inputStream);
		
		
		/*BufferedReader is used Because it's fast, efficient, and perfect for reading text line by line, especially 
		 when you're dealing with large responses like from an API.*/
		
		BufferedReader in=new BufferedReader(reader);
		
		String inputLine;
		
		/*`String` in Java is immutable, meaning once it's created, it can't be changed — every time
		 you add something, a new string is made, which is slow. `StringBuilder` is mutable and lets 
		 you add or modify text without creating new objects, making it faster and better for building
		  large or changing strings. That's why `StringBuilder` is used when handling things like API 
		  responses or loops.*/
		
		/*Ex:-
		// Using String (slower in loops)
		 
		String s = "Hello";
		s = s + " World";  // New string created

		// Using StringBuilder (faster)
		StringBuilder sb = new StringBuilder("Hello");
		sb.append(" World");  // Modified in same object*/
		
		//store in stringBuilder
		
		StringBuilder response = new StringBuilder();

		while ((inputLine = in.readLine()) != null) {
		    response.append(inputLine);
		}
		
		/*
		 
		1.in.readLine() → reads one line of text from the BufferedReader.
		
		2.inputLine = in.readLine() → stores that line in inputLine.
		
		3.!= null → checks if there’s still data left to read (when it’s done, readLine() returns null).
		
		4.response.append(inputLine); → adds that line of text to the StringBuilder
		  
		 */
		
		in.close();
		
//		System.out.println(response);
//		out.println(response);
		
		/*✅ Gson (Google + JSON)
			Gson is a Java library made by Google that helps you convert JSON to Java objects, and vice versa.

		  ➡️ For example:
			You get a JSON response from an API, and you want to turn it into a Java class — Gson does that
		 	for you easily.*/
		
		Gson gson=new Gson();
		JsonObject jsonobj=gson.fromJson(response.toString(), JsonObject.class);
		
		/* 1.Gson gson = new Gson();
			This creates a Gson object so you can use its functions to work with JSON data.

		   2.gson.fromJson(...)
			This method parses the JSON string (which you got from the API) and converts it into a JsonObject.

		   3.response.toString()
		   	response is a StringBuilder — it's used to collect the API response line by line.
			But Gson needs a String, not a StringBuilder so it covert to string
			
			4.JsonObject.class
			 It convert this JSON string into a JsonObject.
		*/
		
		System.out.println(jsonobj);
//		out.println(jsonobj);
		
		long dateTimeStamp=jsonobj.get("dt").getAsLong()*1000;//write *1000 becz in java Date is work with milisecond so we convert it into second
		String date=new Date(dateTimeStamp).toString();//create Date object and covert it into string format
		
		double tempratureInKelvin=jsonobj.getAsJsonObject("main").get("temp").getAsDouble();
		int temperature= (int) (tempratureInKelvin - 273.15);//convert kelvin to degree selcious
		
		int humidity=jsonobj.getAsJsonObject("main").get("humidity").getAsInt();
		
		double wind=jsonobj.getAsJsonObject("wind").get("speed").getAsDouble();
		int windSpeed=(int) ( wind * 3.6 ) ;
		
		String todayWeather = jsonobj.getAsJsonArray("weather").get(0).getAsJsonObject().get("description").getAsString();
		
		//Weather Condition
        String weatherCondition = jsonobj.getAsJsonArray("weather").get(0).getAsJsonObject().get("main").getAsString();
		
//		out.println("Date: "+date);
//		out.println("<br>");
//		out.println("Temperature: "+temperature +" °C");
//		out.println("<br>");
//		out.println("Humidity: "+humidity);
//		out.println("<br>");
//		out.println("WindSpeed: "+windSpeed +" km/h");
//		out.println("<br>");
//		out.println("ToDayWeather: "+todayWeather);
		
		req.setAttribute("Date",date );
		req.setAttribute("Temperature",temperature );
		req.setAttribute("Humidity",humidity );
		req.setAttribute("WindSpeed",windSpeed );
		req.setAttribute("TodayWeather",todayWeather );
		req.setAttribute("city", location);
		req.setAttribute("weatherData", response.toString());

		conn.disconnect();
		
		//forward the all weather data from weatherData.jap  to show the response to the client. 
		req.getRequestDispatcher("WeatherData.jsp").forward(req, resp);

		
		}catch(Exception e) {
			e.printStackTrace();
			out.println(e);
		}
		
		
	}
	
}
