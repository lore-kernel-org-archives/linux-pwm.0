Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636620;
	b=x5QhK2/9szTx/OiKZoNmPyKX7L3YfP7DKT4ehc/xQj91W31iIR80Qq964zJYcMKeNTZB
	 NEW0w+4w1xlMRD/CAECmwhJjD/EdjCr36QUabPHtyPiqqvnjQgM+zqUMiHo5g3GdJiIEz
	 ArUYUtC7EIpjS5bRD9KeMygG65B5vihhpBxVZYhgBv3DbNr7Nsi8NeVgZDtk2REY7D4eF
	 1O0letzRaVOLprsnNEukMgDYsfaIKu6TQ+G8M2gQA+TUxHZpJhLLOIvuQAnPn9pAJydBn
	 53yVXEe7lHk0CvjkYiM5sBMVpm3HlAH3G9i9YSfe+rm4PHS5e417BIbxsyfZ+6TIHkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636620;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aLj5lUi5ocg5hNbhy+ReTN//w7rVCGfQZIZgRGzaFa0=;
	b=hTpPiu6m/u32CEt1BE8DdQ65OsEspDdxke9CJnMnLvz7SZ1UFyxTzDrFEdz2z5AIY1rp
	 j3/UbZuCDOd73iGSgDfBEBw0MTEhNIln5OZvFZPODlK4O8zW/8Xeyp9YzeB2T8Gt03eue
	 5reRPHIxIjOII/4ptsFqQJ9wAKMvMdQSuoPJmfywS1T56f1FxCRf5RsV/ytgujd92DgCa
	 wqeZZghs/f4IGrpjLQeWcT06iXaIyiFqn+mSlhEymm79IXkVrb9YQCkxsUEhrk+7Wridc
	 ZSfZhiuSOGTHvbim+UrelDmgoeYLisrGZ10h/roLfV8EV0oswsOci347KhPdQ2fBvmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LCESU7aE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 5CE67606A33C;
	Mon,  7 Dec 2026 09:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LCESU7aE
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 789C31F00A15;
	Mon,  7 Dec 2026 09:43:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796636620;
	bh=aLj5lUi5ocg5hNbhy+ReTN//w7rVCGfQZIZgRGzaFa0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LCESU7aEySzlz/EsqnC1PE8Oqzm1KiVkTKNkTLQASM6VQKwLEEW9voYkRUMyRvfgg
	 VWZ7JvLWzgua5c19nXCJ9QhqUB9TyjH4SDxEj9gfY+GVxiTrWJooAuQjkzeESf6Pec
	 tSghN5ahyl68OgQN4+bgwS/aVs4Mx2NrJJ1f9AZRH0Zj7NbAZBwFo6aZgShdK5wv2F
	 aRaoa1zwL8sDNCjLX9kdVYB9O12d+j9X4sbLtN+3wkoAcWsNcjkw/FB3w8V1bMyY1s
	 PKjF8cZLrHLEh7XDRJb71No3qA1s+BCkpvkJHXhkBwwzbUNJLri345j1WxDvzTWbAB
	 eKezUDPTzsBJw==
Date: Mon, 7 Dec 2026 10:43:37 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	linux-pwm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] pwm: atmel: Fix arithmetic overflows for long periods
Message-ID: <axZ1nSdytIz_DzXC@monoceros>
References: <20261016161221.16553-1-kmehltretter@gmail.com>
 <20261027022755.52912-1-kmehltretter@gmail.com>
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="4qrjm3evmwouozed"
Content-Disposition: inline
In-Reply-To: <20261027022755.52912-1-kmehltretter@gmail.com>


--4qrjm3evmwouozed
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v3] pwm: atmel: Fix arithmetic overflows for long periods
MIME-Version: 1.0

On Tue, Oct 27, 2026 at 03:27:55AM +0100, Karl Mehltretter wrote:
> atmel_pwm_calculate_cprd_and_pres() first multiplies the requested
> period by the clock rate in a u64 and only then divides by
> NSEC_PER_SEC. The product can overflow even when the quotient and the
> resulting hardware configuration are representable.
>=20
> For example, at 12 MHz a 1600 s period has 19.2 billion clock cycles
> and fits with prescaler 3, but the intermediate product exceeds U64_MAX.
> It wraps and the driver programs a period of about 62.8 s instead. This
> remains broken after changing fls() to fls64(). The duty-cycle
> calculation has the same overflow.
>=20
> Use mul_u64_u64_div_u64() for both conversions and use fls64() when
> deriving the prescaler. The multiply/divide result cannot overflow if
> the clock rate is at most NSEC_PER_SEC, so hold the clock rate exclusive
> and validate it at probe time.
>=20
> The reverse conversion in atmel_pwm_get_state() can overflow too: it
> multiplies CPRD or CDTY by NSEC_PER_SEC and then shifts the u64 by the
> prescaler. Convert the scaled clock ticks with the overflow-safe,
> round-up helper instead. Explicitly saturate values that cannot be
> represented by the u64 nanosecond API, rather than relying on the
> architecture-specific helper's quotient-overflow behaviour.

The commit log is too detailed IMHO.=20
=20
> Fixes: a9d887dc1c60 ("pwm: Convert period and duty cycle to u64")
> Cc: stable@vger.kernel.org
> Reported-by: Uwe Kleine-K=F6nig <ukleinek@kernel.org>
> Link: https://lore.kernel.org/r/atnHHaOwTkI78_tc@monoceros
> Suggested-by: Uwe Kleine-K=F6nig <ukleinek@kernel.org>
> Assisted-by: LLM
> Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
> ---
> Changes in v3:
> - Use mul_u64_u64_div_u64() for the period conversion as suggested by
>   Uwe, and for the analogous duty-cycle conversion.
> - Fix the corresponding overflow in the get_state() conversion and
>   explicitly saturate results that cannot be represented in nanoseconds.
> - Hold the clock rate exclusive and validate the rate bound required by
>   the arithmetic.
> - Rebase onto v7.3-rc7.
>=20
> Testing:
> - Built an ARM zImage with clang 22.1.8 and W=3D1.
> - Passed 14 host boundary tests, 53 oracle-checked SAM9X75 QEMU boots,
>   and all 20 PWM device-model qtests.
> - Passed 89/89 checks on a physical SAM9X75, including overflow cases.
>   A 69.175-second period measured 69.210 seconds between interrupts; no
>   kernel errors were found.
>=20
>  drivers/pwm/pwm-atmel.c | 46 +++++++++++++++++++++++++++++------------
>  1 file changed, 33 insertions(+), 13 deletions(-)
>=20
> diff --git a/drivers/pwm/pwm-atmel.c b/drivers/pwm/pwm-atmel.c
> index 86918523d8..db7a14c66a 100644
> --- a/drivers/pwm/pwm-atmel.c
> +++ b/drivers/pwm/pwm-atmel.c
> @@ -23,6 +23,7 @@
>  #include <linux/delay.h>
>  #include <linux/err.h>
>  #include <linux/io.h>
> +#include <linux/math64.h>
>  #include <linux/module.h>
>  #include <linux/of.h>
>  #include <linux/platform_device.h>
> @@ -183,19 +184,18 @@ static int atmel_pwm_calculate_cprd_and_pres(struct=
 pwm_chip *chip,
>  					     unsigned long *cprd, u32 *pres)
>  {
>  	struct atmel_pwm_chip *atmel_pwm =3D to_atmel_pwm_chip(chip);
> -	unsigned long long cycles =3D state->period;
> +	unsigned long long cycles;

I suggest to make cycles u64 to match the return value of
mul_u64_u64_div_u64().

>  	int shift;
> =20
>  	/* Calculate the period cycles and prescale value */
> -	cycles *=3D clkrate;
> -	do_div(cycles, NSEC_PER_SEC);
> +	cycles =3D mul_u64_u64_div_u64(state->period, clkrate, NSEC_PER_SEC);
> =20
>  	/*
>  	 * The register for the period length is cfg.period_bits bits wide.
>  	 * So for each bit the number of clock cycles is wider divide the input
>  	 * clock frequency by two using pres and shift cprd accordingly.
>  	 */
> -	shift =3D fls(cycles) - atmel_pwm->data->cfg.period_bits;
> +	shift =3D fls64(cycles) - atmel_pwm->data->cfg.period_bits;
> =20
>  	if (shift > PWM_MAX_PRES) {
>  		dev_err(pwmchip_parent(chip), "pres exceeds the maximum value\n");
> @@ -218,12 +218,23 @@ static void atmel_pwm_calculate_cdty(const struct p=
wm_state *state,
>  {
>  	unsigned long long cycles =3D state->duty_cycle;
> =20
> -	cycles *=3D clkrate;
> -	do_div(cycles, NSEC_PER_SEC);
> +	cycles =3D mul_u64_u64_div_u64(cycles, clkrate, NSEC_PER_SEC);
>  	cycles >>=3D pres;

To make this match the calculation above, please make this

	u64 cycles;

	cycles =3D mul_u64_u64_div_u64(state->duty_cycle, clkrate, NSEC_PER_SEC);

> +
>  	*cdty =3D cprd - cycles;
>  }
> =20
> +static u64 atmel_pwm_ticks_to_ns(u64 ticks, unsigned long rate)
> +{
> +	u64 max_ticks;
> +
> +	max_ticks =3D mul_u64_u64_div_u64(U64_MAX, rate, NSEC_PER_SEC);
> +	if (ticks > max_ticks)
> +		return U64_MAX;

I agree to David's feedback here that max_ticks should be calculated
only once.

> +
> +	return mul_u64_u64_div_u64_roundup(ticks, NSEC_PER_SEC, rate);
> +}
> +
>  static void atmel_pwm_update_cdty(struct pwm_chip *chip, struct pwm_devi=
ce *pwm,
>  				  unsigned long cdty)
>  {
> @@ -352,24 +363,22 @@ static int atmel_pwm_get_state(struct pwm_chip *chi=
p, struct pwm_device *pwm,
>  	if (sr & (1 << pwm->hwpwm)) {
>  		unsigned long rate =3D clk_get_rate(atmel_pwm->clk);
>  		u32 cdty, cprd, pres;
> -		u64 tmp;
> +		u64 ticks;
> =20
>  		pres =3D cmr & PWM_CMR_CPRE_MSK;
> =20
>  		cprd =3D atmel_pwm_ch_readl(atmel_pwm, pwm->hwpwm,
>  					  atmel_pwm->data->regs.period);
> -		tmp =3D (u64)cprd * NSEC_PER_SEC;
> -		tmp <<=3D pres;
> -		state->period =3D DIV64_U64_ROUND_UP(tmp, rate);
> +		ticks =3D (u64)cprd << pres;
> +		state->period =3D atmel_pwm_ticks_to_ns(ticks, rate);
> =20
>  		/* Wait for an updated duty_cycle queued in hardware */
>  		atmel_pwm_wait_nonpending(atmel_pwm, pwm->hwpwm);
> =20
>  		cdty =3D atmel_pwm_ch_readl(atmel_pwm, pwm->hwpwm,
>  					  atmel_pwm->data->regs.duty);
> -		tmp =3D (u64)(cprd - cdty) * NSEC_PER_SEC;
> -		tmp <<=3D pres;
> -		state->duty_cycle =3D DIV64_U64_ROUND_UP(tmp, rate);
> +		ticks =3D (u64)(cprd - cdty) << pres;
> +		state->duty_cycle =3D atmel_pwm_ticks_to_ns(ticks, rate);
> =20
>  		state->enabled =3D true;
>  	} else {
> @@ -487,6 +496,7 @@ static int atmel_pwm_probe(struct platform_device *pd=
ev)
>  {
>  	struct atmel_pwm_chip *atmel_pwm;
>  	struct pwm_chip *chip;
> +	unsigned long rate;
>  	int ret;
> =20
>  	chip =3D devm_pwmchip_alloc(&pdev->dev, 4, sizeof(*atmel_pwm));
> @@ -507,6 +517,16 @@ static int atmel_pwm_probe(struct platform_device *p=
dev)
>  		return dev_err_probe(&pdev->dev, PTR_ERR(atmel_pwm->clk),
>  				     "failed to get prepared PWM clock\n");
> =20
> +	ret =3D devm_clk_rate_exclusive_get(&pdev->dev, atmel_pwm->clk);
> +	if (ret)
> +		return dev_err_probe(&pdev->dev, ret,
> +				     "failed to get exclusive PWM clock rate\n");
> +
> +	rate =3D clk_get_rate(atmel_pwm->clk);
> +	if (!rate || rate > NSEC_PER_SEC)
> +		return dev_err_probe(&pdev->dev, -EINVAL,
> +				     "invalid PWM clock rate %lu Hz\n", rate);
> +

Store rate in atmel_pwm_chip. This also has the advantage that
clk_get_rate() currently is the only sleeping function call in .apply()
(unless I missed something, I only skimmed quickly) allowing to set
chip->atomic.

Also note that you should call clk_get_rate() only on an enabled clock.

With all these addtions the patch probably needs splitting.

Best regards
Uwe

--4qrjm3evmwouozed
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsWf8YACgkQj4D7WH0S
/k7VKgf/SIaKhsCb2w8bhh5olzZmEhI/fxlurHTK/yXzkLQQzttFl3i0X6vk+T0j
wigrfxhnNtedSClPRo50slNjLDvD4cODG7WhzH134hQWh/HtI34X6CM8HK0GYnZr
vsbloWkDnPDr41zOh6xBQij9wo5rN07BEty5swBpG+DYwpLSmpZD88EgMPDtDsK3
+PbaKv+nm5jiyw11HwLlS6jNK5K5TMGHqV+Xfz27jTzjTYJqs/Lq8W8jBa9RwVle
UVWu/BVzeG2cxgEfaVgcGd51ujxI4WXxOTnnI7xWCUTk/SAb+GOGmLR+SdElGD9S
ioSGQHJZ/vSgl9jD0yXFONoBjRC2zA==
=sYsP
-----END PGP SIGNATURE-----

--4qrjm3evmwouozed--
