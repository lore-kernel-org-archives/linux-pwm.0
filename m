Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843749;
	b=CMQjSSPOzeKjaHvntFMjpLSD2Dl/HLKi34Iw5y/bYCj59yq1cEVgnKYIzkhi9PxdIbqp
	 XcaskOTarc0y3epGkKKU4hjxL6A+7HRXeYG0s0vj4gf1pgQAEGCXlCp0Z6hrwjYr1V8O5
	 Xra2VaCAMmQOTF8FeUxk63pYksf/RpsVNwRWXQBtADO0gyb7IMOoC4dGPH6tO4IrABXbI
	 IqdjqOfMc4mONl6cdz8S1XVcGS7/gewi458cPIyGQEDOevOGHy8w87f1REmAcaFaNw3PV
	 J1s+RLDVV5mD2kKOxLftMa5CHlKc1WBD64QOpXyDsBYJqmso1WMWCuCtqkf9v9nOQNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843749;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HsUWytJAAGLyxqg9npLj+gT67M2ozC1dZtLdexONIkw=;
	b=DrFikkDWk6vv1Yi0cb+2R9jyIdlsyzNktKJuaS5tH6MBu77MAWey2Bn1zW+1WBirnVpf
	 qIxnX/cnflAtZ0nLE8PTgRWeCtjDX2kYOg0m2f2cSwfSAMigucpm3cYAehZhCKi81yw2a
	 tWO9cJLJTvamF6h+Q43okwrMYTpc6ZgBfpWWl4PwBlBKi61JTmNWtse65a+kJSj9bliyZ
	 9V8iVrqJVWZa0LE4S/RaNjrfjmoAPPLx/lwnfES5xxCxKeeLbHDNAzheTfaHPDzJeFfhP
	 4h+NfdgZ5oBw7TwSbeHZgHYMAFJvV2yMaZrY4KwcI/SxzLAzriuliJE4mgh4FbhR0AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWBMCiVJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A581A606A31F;
	Fri,  1 Jan 2027 22:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWBMCiVJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63BD51F000C4;
	Fri,  1 Jan 2027 22:49:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798843749;
	bh=HsUWytJAAGLyxqg9npLj+gT67M2ozC1dZtLdexONIkw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IWBMCiVJv7PQPH+mxzlB/h7QC9pWA0MXvxVbqz6qvst8Ne7tBZt+cF8wELwxrreoA
	 DE/OLI9HvbGKdb5+hktu1+/ydQSzUBRXomLLvBpkXYBU9GNwZJDsFVKZu7PBna8664
	 qiWiDByspdFOJFbQpryWhg6JyxIqHT/ONtVbTTgIl0nPx+iPGpaIcCzYw4Ofnd/aSe
	 PKi7bYgtaug7uUWP2kB0vl8qgxpxlRqMni/2duof2IY9P4d6aURt8tvnZxyZG1E2sY
	 3zDv3nrS7yHtQEcRrYavAW4i/6R6M79JqB8PPnUkB10YXeMlJtmWVo0Xw6TYjI2s/b
	 Rz+PAj++DSh1w==
Message-ID: <sashiko-outbox-295072@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] pwm: gpio: Set the GPIO direction in .request(), not
 in .apply()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-pwm@vger.kernel.org, linux-gpio@vger.kernel.org
In-Reply-To: <20270101223855.800667-1-sashal@kernel.org>
References: <20270101223855.800667-1-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 22:49:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pwm: gpio: pwm_gpio_request() drives GPIO output before
  polarity is known
--

commit 1d87b7539344c522ed1838bd531c51051630a525
Author: Sasha Levin <sashal@kernel.org>

pwm: gpio: Set the GPIO direction in .request(), not in .apply()

This commit moves gpiod_direction_output() from pwm_gpio_apply() into a
new pwm_gpio_request() callback so the atomic PWM chip does not sleep
while applying state.

> diff --git a/drivers/pwm/pwm-gpio.c b/drivers/pwm/pwm-gpio.c
> index cffdbcdd6bcc9..de55ec35960f9 100644
> --- a/drivers/pwm/pwm-gpio.c
> +++ b/drivers/pwm/pwm-gpio.c

[ ... ]

> @@ -97,6 +98,33 @@ static enum hrtimer_restart pwm_gpio_timer(struct hrti=
mer *gpio_timer)
>  	return next_toggle ? HRTIMER_RESTART : HRTIMER_NORESTART;
>  }
> =20
> +static int pwm_gpio_request(struct pwm_chip *chip, struct pwm_device *pw=
m)
> +{
> +	struct pwm_gpio *gpwm =3D pwmchip_get_drvdata(chip);
> +	int level, ret;
> +
> +	/* The PWM may still be running if it is requested again. */
> +	if (gpwm->is_output)
> +		return 0;
> +
> +	/*
> +	 * Setting the direction can sleep, so it can't be done in .apply().
> +	 * The polarity isn't known yet: keep the level that is read, or use 0
> +	 * if it can't be read.
> +	 */
> +	level =3D gpiod_get_value(gpwm->gpio);
> +	if (level < 0)
> +		level =3D 0;
> +
> +	ret =3D gpiod_direction_output(gpwm->gpio, level);

[Severity: Medium]
Can switching the GPIO to an actively driven output in pwm_gpio_request()
turn on an attached load before the consumer enables the PWM?

Consumers like pwm_ir_probe() call devm_pwm_get() at probe time without
applying a state until the first transmission.  If the pin resets as an
input with a pull-up or floats high, gpiod_direction_output() turns it
into a driven high output, powering an active-high load continuously.

On output-only GPIO chips without a .get() callback, gpiod_get_value()
returns -EIO and the fallback to 0 immediately drives the pin active when
the consumer uses PWM_POLARITY_INVERSED.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101223855.8006=
67-1-sashal@kernel.org?part=3D1
