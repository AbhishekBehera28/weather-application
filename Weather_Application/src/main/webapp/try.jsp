<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>WEATGER INFO</title>
<style >

	*{
		margin: 0;
		padding: 0;
		font-family: Arial, Helvetica, sans-serif;
    	border: border-box;
	
	}
	
	body{
		width: 100%;
		height: 100vh;
		display: flex;
		justify-content: center;
		align-items: center;
		background-image: url("image/forest.jpg");
		background-size: cover;
		background-position: center;
		background-repeat: no-repeat;
	
	}
	
	.container{
		height: 480px;
		width: 450px;
		display: flex;
		justify-content: center;
		align-items: center;
		border: 2px solid black;
		border-radius: 20px;
		background-color: #9ACBD0;
		
	}
	
	.container1{
		height: 450px;
		width: 430px;
		display: flex;
		justify-content: center;
		align-items: center;
		flex-direction: column; /* Arrange items vertically */
	}
	
	.container2{
		height:150px;
		width:420px;
		display:flex;
		justify-content: space-between;
		
		
	}
	
	.citybox{
		height: 75px;
		width: 300px;
	}
	
	.datebox{
		height: 75px;
		width: 300px;
	}
	
	.tempbox{
		height: 75px;
		width: 300px;
	}
	
	.humbox{
		height: 75px;
		width: 150px;
		text-align: center;
		margin-top: 50px;
		}

	
	.windbox{
		height: 75px;
		width: 150px;
		text-align: center;
		margin-top: 50px;
	}
	
	.todayweathbox{
		height: 75px;
		width: 300px;
	}
	
</style>
</head>
<body>

	
		<div class="container">
			<div class="container1">
					
					
					<div class="tempbox">
					<img src="" alt="Clouds" id="weather-icon">
						<p>Temperature</p>
					 <input type="hidden" id="wc" value="${weatherCondition}"> </input>
					</div>
					
					<div class="citybox">
						<p>city</p>
					</div>
					
					<div class="datebox">
						<p> Date </p>
					</div>

					
					<div class="todayweathbox">
						<p>Weather Description</p>
					</div>
					
					<div class="container2">
					
						<div class="humbox">
							<p>Humidity</p>
						</div>
						
						<div class="windbox">
							<p>Wind Speed</p>
						</div>
					
					</div>

			</div>
		
		</div>
		
		 <script>
	var weatherIcon = document.getElementById("weather-icon");
	
	var val = document.getElementById("wc").value;
	  switch (val) {
      case 'Clouds':
          weatherIcon.src = "https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEiwFTkt5z_dxU6w1UnS1PxiZV3HDiPGsAW5Lrsp09MnlCmkQre9GzO8MnGytaaY1eZoqBN6SMJ4U578_uDtiuXswovr1T3o-Kt5KK0mlN_zC0RDodJFaKHQ3Uk-HIZ3vuMvAKNJi8DDFwWA7F6BOxz78Oh-UePwJTuc3PG0ZIZypPE1xlMPl5z46joaEw/s320/Clouds.png";
          break;
      case 'Clear':
          weatherIcon.src = "https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEj7pmzNCftryAfpa1YBSzVeYtjgxDQnw09Ug0HVV47J8GEtHPYTH9hJgZ2M1k0YgE0pcZ1qekr4C14zyPCiVuQAfXLClK8Ww3hYB6v77yElP7Lo5BnUKo4n-w6yB17FAbw51WST6YKS0GMwyA4fYNxOZxEyNL6HhUfFRgVhOW0GyRdBRriMHFQ-qfh4cA/s320/sun.png";
          break;
      case 'Rain':
          weatherIcon.src = "https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEgDW_NdwvxV796rkFf43qmUDiTQePn5dg7PDfn1SijfpjtB0AWJMBcifU6LWyW7iOtjZhfqIJnKEGQ1PwbbXS7NoKMSAmvy7i2ljWXMYLue3EBIBBR2qTFbs6QCe5eoFr2CU9WzCVJ8u0J3z3eAo3Ajv1LXamZASFtbj9sA_gD-Kp3hfgAk17Xh17RoLQ/s320/rainy.png";
          break;
      case 'Mist':
          weatherIcon.src = "https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEgVpL23l0t1U_ibWi01TFcHMF6J_t-9Ada5PavGlwG4M_mKIcx0pV1md9SN9ip1d84NaVowml5Do16XO3nsuttnM2-Ov05d-wCjEYjdzaOYfKvijw8k6Hfj9pOiPyEZTp2W20EPbTeONTgJE2Rdxs4KZUfg6f2PmbMF1094NcqJ7DwSFUQwYiRmVCNvuA/s320/mist.png";
          break;
      case 'Snow':
          weatherIcon.src = "https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEj-P3iT_uQK95qFY4h7QGdEtbRc1aVQo9BZy0ZWyPBvCNrP-4wnRStw0xYj9e4xa4ZlYISeNZqVJ33UP4YukR4jBennDD_obIN4QxYNZHdzG_z6_MNL2U08wMXwdFhtfvitW5LGiHgrwMJFC8QJFqbSO3woGSBqOdagGxaEQ20_S31Gc-GYL4vYzPzaPw/s320/snow.png";
          break;
      case 'Haze':
          weatherIcon.src = "https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEjld66Ia5g_hpBn3Impi3zzOBHqWkjQInGLxTb2uXksuCsrkQU8HjlVyLobEJEGg8fRSIxeFzldGEHUmWcaiZBwAcRy4dGDpFX1BjTSB56qmBjW5tEW3RSC9_mCuLU_a8RuXchxGY7Oc8HLLl-IfaDW19Z0ZJJfNae9tECXRIyEu7rmJ3da08z8cI-phw/s320/haze.png";
          break;
  }
	  </script>
</body>
</html>