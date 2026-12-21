Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839512;
	b=Es+BH91EYJhAzw8OoaRnK0le5CTx4ODHcWDud24HMblcq935obEEeLZ5mvlwTjj1w9Q0
	 ESNQV1wh6tC9KIl66UfmgHaFc1Ea9Gz4p0JY8BXKolCt19ljT3mHcRFQUcF/uads9M2bo
	 QZMHlEj2FyzEtDd71uz7aIZjUwSWDeSZJxKqHlQQyEBSIm15LilCZRbvevQMvkjtPUwDE
	 WaKj1cKkAaY5wAHnGW6a3RFmFKMqX/ZWf0NVhG5nZJS+3Mh/9xHs6jkuw1I/UCg8MQTha
	 EHoeSSt681g7LGyJ55Vbl3wfK3Y8Bk9cZ2wFmO0fyEWg/hcO9bfV8atsMmhgVnb+PcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839512;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jP/6stOF75+E7+TnikLjMLctgyPGsZ37OpQA27QjcJM=;
	b=IxtCeUXS60h+HO/M2h5X3V3MJd6jc4SwEplC4QFgc0azFSHcTDF0V6xHHLBgecZBucl6
	 g9DUr/g0OSJWma9Jvuk7n44XvQw0eaMv0FDSzYiNGPzCQUcCj1aDCDhxaUx0C9uUcVBvN
	 YmYyhBM2mI6CEECUFAqTOpVokByuhIPvB+tNYnez1iZdpn09k/u+xTHiXwyhrvEbdA2Dr
	 mcs/OXK6POivIij4J0beGd4TicP73cuWt3mfNz70JBZk2PWNL4WLShssQqgB0etq/MXrB
	 OKsErAQTLntvlZMMAXJ1Xd5TZJg+SUUu3ZI7UHaWqPt0KI2t91H9tyzlm8pCmJ2fZ3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GRg9pETA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A3B606A31A;
	Mon, 21 Dec 2026 07:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GRg9pETA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B3ED1F000D9;
	Mon, 21 Dec 2026 07:51:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839511;
	bh=jP/6stOF75+E7+TnikLjMLctgyPGsZ37OpQA27QjcJM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GRg9pETAyFj9q786X+fDLMlUwlkB3F3zq2iyL/HcFRYghlGX5hQBIXe7xOcfcgl6i
	 uxhhGFAdiei1K8oRzTRtclfZhSTk/ZFy9gilw5Ki5NJHO8ReysW4cqYygThs5KqB2H
	 GYSDUDm6Jj4gtcqdEnynLe2rXz+wUZJMmOJI2p7hdaUKTiP6PAnv7WSvSb51C6Va+/
	 Q0O8bpE+7ykaKcxTctT2vfmD1/zm7/XHApDnHjTNAGdq8Keu0lKSJwol+8I3+6DIOX
	 WjI4N+ShUPLs4MRQdWUuth73g4Lvm/szwYAYBreVRUFZNmjowGaEr8DPHJBKLMMS2W
	 d1em8UI4RYP6A==
Date: Mon, 21 Dec 2026 08:51:49 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Mateusz =?utf-8?Q?Trzesi=C5=84ski?= <matjss3346@gmail.com>
Cc: krzk@kernel.org, alim.akhtar@samsung.com, peter.griffin@linaro.org, 
	linux-pwm@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pwm: samsung: keep the output running after a polarity
 change
Message-ID: <ayjZcIqAa4DD2QzZ@monoceros>
References: <20261220221714.982616-1-matjss3346@gmail.com>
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
	protocol="application/pgp-signature"; boundary="njylpwnd5nvoqnbr"
Content-Disposition: inline
In-Reply-To: <20261220221714.982616-1-matjss3346@gmail.com>


--njylpwnd5nvoqnbr
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] pwm: samsung: keep the output running after a polarity
 change
MIME-Version: 1.0

Hello,

On Sun, Dec 20, 2026 at 11:17:14PM +0100, Mateusz Trzesi=C5=84ski wrote:
> pwm_samsung_apply() stops a running channel before it changes the
> polarity, but then decides whether to start it again by the old state,
> pwm->state.enabled, which still says that it runs. So the counter stays
> stopped while the PWM core reports the PWM as enabled, and the output
> holds a constant level until the PWM is disabled and enabled again.
>=20
> Start the channel when it was stopped for the polarity change.
>=20
> $An AI assistant (Claude) helped to find the bug, write the patch and
> test it.

Did it help hitting the bug, or only fixing it?

> Fixes: daa986d5f8d8 ("pwm: samsung: Implement .apply() callback")
> Signed-off-by: Mateusz Trzesi=C5=84ski <matjss3346@gmail.com>
> ---
> Tested on a Siflower SF21H8898 (Banana Pi BPI-RV2), whose PWM timers are
> of this kind; OpenWrt carries the support for them. With the output
> running, writing "inversed" or "normal" to polarity in sysfs left the
> auto-reload bit in TCON clear and the counter (TCNTO) standing still,
> while sysfs still reported the PWM as enabled. With this patch the
> counter keeps running after each change of polarity. I have no Exynos
> board to test it on.
>=20
>  drivers/pwm/pwm-samsung.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/pwm/pwm-samsung.c b/drivers/pwm/pwm-samsung.c
> index a30bd7c305ee..da76774ffa6d 100644
> --- a/drivers/pwm/pwm-samsung.c
> +++ b/drivers/pwm/pwm-samsung.c
> @@ -455,7 +455,7 @@ static int pwm_samsung_apply(struct pwm_chip *chip, s=
truct pwm_device *pwm,
>  	if (err)
>  		return err;
> =20
> -	if (!pwm->state.enabled)
> +	if (!enabled)
>  		err =3D pwm_samsung_enable(chip, pwm);
> =20
>  	return err;

I'm not yet decided if I want to send a fixes PR. Given the issue is old
and nobody reported that issue since 2022 (5.19), I think it's ok to
delay it till the next merge window. But if I send a fixes PR, I'll
probably send it along given it's simple and obviously (to me) correct.

Best regards
Uwe

--njylpwnd5nvoqnbr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso2pIACgkQj4D7WH0S
/k7IPgf/QZvDQil7+AfOdKr56S22w8dh6ORIDY6v4Wh0GA2m7729Fmxhm0e6cwO5
FGj3uc+LGVCADjpuo547zGWgtuZn4lh79QHNY4tMnMs5z+LWA8k5W+2+BDl8hQgq
0W/JO4/WprvWykWf5oAZ8cm1APeoY6oCoc67IN6rWMXYFpl6c7nlkHhyB2c4Vo8T
NYSnEJA2Mff0ZgnKcm3iP9lk2bE7q/OlEBF+5iN309q3xHXCicQI3JckUU9HB9ah
3q9oF4KfBe4jH7Vu+OCVZTTadXkHudkrhsbwN4aSW/q/wqh10ULbXAagxAtrWqOf
+UdnyRLoDyDIX6VXKPNA4nQJ99kBkA==
=OnPJ
-----END PGP SIGNATURE-----

--njylpwnd5nvoqnbr--
