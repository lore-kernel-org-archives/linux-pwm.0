Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643356;
	b=MnxoC/qTzNxjA1Csn75ualjtyExfhRN2Zqx8rxGsfrG5Kg1uQQysi6mqEUSvc6rJLfma
	 0Q8QmMVxB6rDWdbtaGxFAsft0hfhzH34HCuAejeKpG3oOFACQwyv6SQ7hJmlsg/cpdgkP
	 sCyBV7Ulw3uTsHG/YdsUmTISLhobr+hBP8OScQyjzaX4L8C7ajXRuxO5N+8PHN5pM2I1B
	 GBdaH9qouxp1t+94dul/DLF88t32MV40QFg86kRczFfFIi/KhH8JehNXMKAdAchD43KKn
	 x53Mhs1cMxrwsi3/DXrDdw9Rb/p1r4jWetizKbvNGzYZyqprurP48Qp4oTS9ObLebOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643356;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zEgFoQozpOF+krIkmbn7FqglobJxehwZ4qFZk7Kpt8Y=;
	b=WifJlApJXUIh4TQvJRLVMoxxWaEmcaiCkEvgkrvdcfxXmicIB0a7zZxlqU4KnYKmwKLa
	 v5znumts0ySrUaGAtuyTIC3uIU06XdZ/T0RFmN9nb4S7kssfRXUf8ww1OJOWQn18knHn6
	 P15Tkk/sszb9RT3AnmB9kd7tlCpCgTUh3Vzb1JW4VdXDJv9DmvJooabwcVPY4bSKwgohz
	 LRmxVUTeQLW4LcbylIelZkDcGcaDEGDffalSk1czBSaGKkaExThkSXG1xpTdR/7Gec+d8
	 dd/xaZelcsR5sKq45GiwR0jP1/sGW8TMeyKQ4LjllNQeCx/B9OV7PbcCwZzx0x7h/vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSJTZvF+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 6BEC3606A31F;
	Mon,  7 Dec 2026 11:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSJTZvF+
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6C3CB1F00936;
	Mon,  7 Dec 2026 11:35:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643356;
	bh=zEgFoQozpOF+krIkmbn7FqglobJxehwZ4qFZk7Kpt8Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TSJTZvF+eVqiskCZ731HgwlujepT/m00xLhkNthGWKGy57YlyYhqmcnuh11z1Cx4x
	 Uq2NlFm63rmG/C0YfuHcYmJNJiDdTBKIvVPSIpYI1AZsKoY3zMJa67mFftOF6ZzoVl
	 pESeUumfIAfjUYnLlnn+ca0WgzNNPIGAHRZ/AKj0FuNjoPfn++964uoTIAFqRfDkLu
	 nTlBgjb+DoeMEwMbD4r1JSupyVwt0IwD83bsokI7HUD9sTAULmpvtn54hrhLGCJXp1
	 bJDkm0GxZkZkgPBMeB2YH5DVbb6dELYCdvZ+Q9Sb5teMDTg2yoxPfgYidOlgzmspcz
	 YSdXnhnvXa35g==
Date: Mon, 7 Dec 2026 12:35:53 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Olivier Louvignes <olivier@mgcrea.io>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Paul Cercueil <paul@crapouillou.net>, "H . Nikolaus Schaller" <hns@goldelico.com>, 
	linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, linux-mips@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] pwm: Add a driver for the Ingenic X1600 PWM
 controller
Message-ID: <axaSCE9oPBTFvTOK@monoceros>
References: <20261102201325.29507-1-olivier@mgcrea.io>
 <20261102201325.29507-3-olivier@mgcrea.io>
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
	protocol="application/pgp-signature"; boundary="vsptebdrg2r5vuho"
Content-Disposition: inline
In-Reply-To: <20261102201325.29507-3-olivier@mgcrea.io>


--vsptebdrg2r5vuho
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v3 2/2] pwm: Add a driver for the Ingenic X1600 PWM
 controller
MIME-Version: 1.0

Hello Olivier,

Just two very minor comments left:

On Mon, Nov 02, 2026 at 09:13:25PM +0100, Olivier Louvignes wrote:
> +static int x1600_pwm_round_waveform_tohw(struct pwm_chip *chip, struct pwm_device *pwm,
> +					 const struct pwm_waveform *wf, void *_wfhw)
> +{
> +	struct x1600_pwm *x = pwmchip_get_drvdata(chip);
> +	struct x1600_pwm_wfhw *wfhw = _wfhw;
> +	u64 period, high, offset;
> +	unsigned int prescale;
> +	int ret = 0;
> +
> +	*wfhw = (struct x1600_pwm_wfhw){ };
> +	if (!wf->period_length_ns)
> +		return 0;
> +
> +	/* The smallest divider that brings the period within the counter. */
> +	period = x1600_pwm_counts(wf->period_length_ns, x->rate);
> +	prescale = min(fls64(period / (X1600_PWM_MAX_COUNT + 1)),
> +		       X1600_PWM_MAX_PRESCALE);
> +	period = min(period >> prescale, X1600_PWM_MAX_COUNT);
> +	if (period < 2) {
> +		period = 2;
> +		ret = 1;

It's wrong to increase period for a 0% or 100% relative duty cycle.

> +	}
> +	high = min(x1600_pwm_counts(wf->duty_length_ns, x->rate) >> prescale, period);
> +	offset = x1600_pwm_counts(wf->duty_offset_ns, x->rate) >> prescale;
> +
> +	wfhw->prescale = prescale;
> +	wfhw->wcfg = FIELD_PREP(X1600_PWM_WCFG_HIGH, high) |
> +		     FIELD_PREP(X1600_PWM_WCFG_LOW, period - high);
> +	wfhw->enabled = high && high < period;
> +	/* Low first only if the requested offset reaches period - duty. */
> +	wfhw->inl = !wfhw->enabled || offset < period - high;
> +	wfhw->idl = high == period;
> +
> +	return ret;
> +}
> +
> [...]
> +static int x1600_pwm_write_waveform(struct pwm_chip *chip, struct pwm_device *pwm,
> +				    const void *_wfhw)
> +{
> +	struct x1600_pwm *x = pwmchip_get_drvdata(chip);
> +	const struct x1600_pwm_wfhw *wfhw = _wfhw;
> +	unsigned int ch = pwm->hwpwm;
> +	bool enabled = readl(x->base + X1600_PWM_EN) & BIT(ch);
> +
> +	/* The idle level only shows once the channel is off. */
> +	x1600_pwm_set_bit(x, X1600_PWM_IDL, ch, wfhw->idl);
> +
> +	/*
> +	 * Switched off, the channel finishes its period, then holds its idle
> +	 * level. The rest is written all the same, to be read back.
> +	 */
> +	if (enabled && !wfhw->enabled)
> +		writel(BIT(ch), x->base + X1600_PWM_ENC);
> +
> +	/* The divider takes effect at once, even in the middle of a period. */
> +	writel(FIELD_PREP(X1600_PWM_CCFG_PRESCALE, wfhw->prescale),
> +	       x->base + X1600_PWM_CCFG(ch));
> +
> +	/*
> +	 * The initial level and the word are loaded together, at the end of
> +	 * the period running or when the channel starts. A load requested
> +	 * while one is pending replaces it, so there is nothing to wait for.
> +	 */
> +	x1600_pwm_set_bit(x, X1600_PWM_INL, ch, wfhw->inl);
> +	writel(wfhw->wcfg, x->base + X1600_PWM_WCFG(ch));
> +	if (!wfhw->enabled)
> +		return 0;

If a channel is disabled the configured prescale doesn't play any role,
does it? If so this early exit could be moved up a bit.

> +	writel(BIT(ch), x->base + X1600_PWM_UPT);
> +
> +	/*
> +	 * A channel just switched off still runs until its period ends, and
> +	 * reads as off: switched on again, it takes the word loaded above.
> +	 */
> +	if (!enabled) {
> +		x1600_pwm_set_bit(x, X1600_PWM_MS, ch, false);
> +		writel(BIT(ch), x->base + X1600_PWM_ENS);
> +	}
> +
> +	return 0;
> +}

Best regards
Uwe

--vsptebdrg2r5vuho
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsWmhQACgkQj4D7WH0S
/k61ggf9GcwizkwgOeLTsbv1ghn/7i+j86BcMWYjTGFrpJ8HjrtQOpnDowHmpkzd
9Gd90bF1Mx7ihQjnEaQHDx62F85jtfExyxDTgCieJMEcTOTBPAdtgLeEA9ez5bA6
ZyOwE7qizL0IHkiLgMok6zSttwyrPmi9vFNTTHYZ8geT7S1bxeo6qiLbsvgXAO1Z
pRgWRz9nboGjrC+QZUeiiZ3Gkrxc9qaQ6JdEYPCvPYNNCrNIF9jUuEwiYk7AVq9T
sHBBkJw6ANW7sZ6PsZpU00PebqWW20Y/r9X9r3iO0ezYwGVVU21VkEeJYTE/sIbX
lZTncd+FwjOsel8MEbLpTdjqcPUWDQ==
=ZAkg
-----END PGP SIGNATURE-----

--vsptebdrg2r5vuho--
