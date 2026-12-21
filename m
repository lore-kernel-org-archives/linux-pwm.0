Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850028;
	b=gevMMkRGA2RtYXGarXrXa0duEbOO0TcysNg9PpDVtzl9Okb5eVR05r78QCjH36dP9vJV
	 F16DTI4MqmKp7M7asIS8/+0BTa2u9wrxGNn4ZY0KWKr663E+MLDuZ/tz1+98h/FMAIfLK
	 rQT3zY4+YWQ9KUpP+MM8XIiVJ4JQ8tl3W1JcqfED32b/GmB+n2wh1RUbCPRT83F0+Wld6
	 JbpOreNS1Jrv6DkXL46onpxsvwkZU/Zm+7VTClHFNpsg5zNHukkottODDzvUsSMf0OSn2
	 sDHHuaNNqgvsfaMAWqrlKh9yb94zAJ6wL2vkIdJN7MwLk+02Ie6eOmlTjtCdf9FooUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850028;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xH0BnK66q6Y82jlgY5pyW4jy3cqipkj8VtTDiY6/vRQ=;
	b=2tyDfX7zBAo19vcVRi+rOqX4EzCWDrds+buBO3fXAAJqsTKFuEP4cat/9T/xcaEsxLUP
	 LKkSh6Inv6YdWNdipeqydVP0shmpWYy5WeKADAxcU7Hf9kAflu/SJ3I0wbSOGXoQ00VbD
	 8Q/EO0D1ATST9M1L2JN7IkSvHStRYrrCTUGlfWcW0qwXiNfU53caUNdKA8f6ZiiwwOyPn
	 juZ64jsPqr3wjzSvYrE+s9i6C/PWxxk7RMc2Bo8tKc2wcCmXm7fLaKZIjdrdr0MuHOS0d
	 zdNymXCDx00cx4nq2jwugIkVmEtI8HFCohSaHwItOTAAWxTHBwIFAGo6wvMb68Jegvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4VtFmcl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF574606A332;
	Mon, 21 Dec 2026 10:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4VtFmcl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE7271F000DC;
	Mon, 21 Dec 2026 10:47:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850028;
	bh=xH0BnK66q6Y82jlgY5pyW4jy3cqipkj8VtTDiY6/vRQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L4VtFmclQ3jQaRSjti8Cuf13/nqqIN0TzK4GzuEl3/uaJihHNaZocINGyIFU+Act4
	 tXxwTuF0K363z8s/8wLtbCa0e2LyO1rTmq8irE5ayXF0dBOzY4LoMgJdmmbhyiPxbe
	 Bby0kRbb3c1eWh/e9m8WzWqFiV2OQ0NKxdnaJmtk7zvu7LkryQ+YbrQdvPdR1kudoJ
	 Gp5pZRCZiOaRh15ObQK8IhTVxzHFTcXtoNG1c9Vg5d31wWXjtZ/mEcNxTH9HIUhmQ5
	 aF0g3sOzxO1IEsYDYU3ZtWmAHldL6qlvLfGP/eOSzg97zKvPnIekgnIloFdTM8zaRM
	 rQuSdZ6896dtg==
Date: Mon, 21 Dec 2026 11:47:06 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org, 
	George Moussalem <george.moussalem@outlook.com>, Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 1/2] dt-bindings: pwm: qcom,ipq6018-pwm: Add IPQ9650
 compatible
Message-ID: <20261221-first-amigurumi-griffin-1a71ba@quoll>
References: <20261210-ipq9650_pwm-v1-0-0641124dc69b@oss.qualcomm.com>
 <20261210-ipq9650_pwm-v1-1-0641124dc69b@oss.qualcomm.com>
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210-ipq9650_pwm-v1-1-0641124dc69b@oss.qualcomm.com>


On Thu, 10 Dec 2026 10:13:58 +0530, Kathiravan Thirumoorthy wrote:
> Document the IPQ9650 PWM, which is compatible with IPQ6018 but has six
> channels instead of four.
> 
> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/pwm/qcom,ipq6018-pwm.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




