Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814984;
	b=QSvirKRNNA7JVP051sMTznZEV2VRlFBdZ4GKXEBUmw+dW0xWP/0gKeC0fJ2Tyh90KGJx
	 QJ+rJs+WF63itIZwKijFn6zAsh8zmDaC9tzcIoVH2bA5Csn5CEl6Z/SarQHLOGOeHq4CS
	 gdvWUAUn28wbCXy70maNkU1/EdbZPFU0csR5ywm76LfHC1M190OETDEpVmQfkkF+XKM6+
	 H9VuATUdtlvs5iFpX50HoQ4sSi5vNja4jdjnqxrG84WvKHchksjeYFQDWfmFQjaMW/J/D
	 ++hqMA/Mhbi9rmY1Yni2BnQAfTwxJ/0XkDwlxc14i0jm2hfQg9jM3XYEV8fxTNwAcEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814984;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eelDknSRj/+8OTqOcYvJivY2dz8ZnuOjTUEdMn2vpcM=;
	b=AiafihotRSUj/Y1k63QR65Kxmcuh4wVI9jppAX3kd6I+XEY/7kXoSidt5aEs/tMU+Jx6
	 R6Zz3zd4H/GhlK2mTnltHoyo68R9X6rIKYDouchhGf6Da4CuB9xnruMmMm669kvcoWnJe
	 dz3atEW75zPEi9xPx25sifYcftApucRrEmNqyiutw88QSKIR2ULxFAKzFuNSkPB9PBVVI
	 eBHsC0Bgtu2xkGkkLHvq0qQ5H5sRjYNuTdh79MTJXo0RKkxtrK2R/PXKBarn268HqBL68
	 NnKG7uG9oNlC0+igWXGc5nDeof2Tv5cGUh8ByABJtTUkeiiH1BywHWRvJAxgUVZpilQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AEWKkTX8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3BDEC606A31D;
	Wed,  9 Dec 2026 11:16:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AEWKkTX8
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4BE571F0092B;
	Wed,  9 Dec 2026 11:16:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796814983;
	bh=eelDknSRj/+8OTqOcYvJivY2dz8ZnuOjTUEdMn2vpcM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AEWKkTX8PPOgSgxaC/YimYHf2S5+82ISkYLWTZKhVDFo+3KvRx95Fdpx5o19gmMH6
	 UymUlMrySfQGSZgs6+tGUgD+C2jWaCZkVMwgVsueW7AdcZ9IaeH2prm/0I/qlNR7tl
	 GrukDRDbeXE08AlMQ2FMmgFnztCWxRSpavuOv85qjU085FpOq4brwN7VYlB3AO6Vst
	 uOf4TSEAF1USqhzsxGOtZ5RdrkpuOuPsXAb9e0gDwf1xmgnhtwA7Rh/L7idDovNWET
	 5BL6IbOWZ26cOeVLZbG/ApMHuL4xBD0hTAKMs8zKfEvFh8+mbcQEV5P+CDHzq2WtEb
	 5MEmnnpwhsajw==
Date: Wed, 9 Dec 2026 12:16:21 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: shao.mingyin@zte.com.cn
Cc: linux-pwm@vger.kernel.org, laurent.pinchart@ideasonboard.com, 
	heiko@sntech.de, ben.dooks@codethink.co.uk, benjamin.larsson@genexis.eu, 
	nuno.sa@analog.com, xiaoning.wang@nxp.com, linux-kernel@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH 2/5] pwm: airoha: Fix 32 bit overflow when converting
 duty ticks to ns
Message-ID: <axk3z1eOcATkoNHq@monoceros>
References: <20261107000724697MsR-XmE4V-ADPPMr3wGom@zte.com.cn>
 <20261107000731690Wr3rd4QI5xuQo32vYb4OV@zte.com.cn>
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
	protocol="application/pgp-signature"; boundary="saw34fnuyikmwag3"
Content-Disposition: inline
In-Reply-To: <20261107000731690Wr3rd4QI5xuQo32vYb4OV@zte.com.cn>


--saw34fnuyikmwag3
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 2/5] pwm: airoha: Fix 32 bit overflow when converting
 duty ticks to ns
MIME-Version: 1.0

On Sat, Nov 07, 2026 at 12:07:31AM +0800, shao.mingyin@zte.com.cn wrote:
> From: Shao Mingyin <shao.mingyin@zte.com.cn>
>=20
> airoha_pwm_get_duty_ns_from_ticks() computes "duty_tick * period_ns"
> where both operands are u32.  The result is passed to DIV_U64_ROUND_UP()
> as a u64, but the multiplication itself is performed in 32 bit and wraps
> modulo 2^32.  period_ns can be as large as AIROHA_PWM_PERIOD_MAX_NS (1 s)
> and duty_tick up to AIROHA_PWM_DUTY_FULL (255), so the product exceeds
> u32 and the reported duty cycle is wrong.
>=20
> Cast duty_tick to u64 before multiplying.
>=20
> Fixes: b55bbc2872eb ("pwm: airoha: Add support for EN7581 SoC")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
> ---
>=20
> diff --git a/drivers/pwm/pwm-airoha.c b/drivers/pwm/pwm-airoha.c
> index 0cf6b011520a..702c9cfc0e37 100644
> --- a/drivers/pwm/pwm-airoha.c
> +++ b/drivers/pwm/pwm-airoha.c
> @@ -152,9 +152,9 @@ static u32 airoha_pwm_get_duty_ns_from_ticks(u32 peri=
od_tick, u32 duty_tick)

The line above this hunk is:

	u32 period_ns =3D period_tick * AIROHA_PWM_PERIOD_TICK_NS;

that has an overflow issue, too, doesn't it? Also a similar issue in
airoha_pwm_get_period_ns_from_ticks(). Can you please address them all?

>  	/*
> -	 * Overflow can't occur in multiplication as duty_tick is just 8 bit
> -	 * and period_ns is clamped to AIROHA_PWM_PERIOD_MAX_NS and fit in a
> -	 * u64.
> +	 * period_ns is at most AIROHA_PWM_PERIOD_MAX_NS (1 s), which fits in
> +	 * a u32, but duty_tick * period_ns can exceed 32 bits, so promote
> +	 * duty_tick to u64 before multiplying.
>  	 */
> -	return DIV_U64_ROUND_UP(duty_tick * period_ns, AIROHA_PWM_DUTY_FULL);
> +	return DIV_U64_ROUND_UP((u64)duty_tick * period_ns, AIROHA_PWM_DUTY_FUL=
L);
>  }

Best regards
Uwe

--saw34fnuyikmwag3
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsZOIIACgkQj4D7WH0S
/k6/5wf+LFFycRYgZGvOXA+vtL5GjokLfo2LRYHWsXXgMxE4ZcyhLl5Cv1usqi2W
FOzHet8IyXMoLk17OKQvw7OW8q0NwDLT/hJc7WJ0oVEojdOTogdHj3AcqmVSf08x
F2Ee0Bj4XShLGKVZqpvIhiy74xiD7mSHoW7G2cTnyVEz6lfPJ+K5P93lPFsAmh+0
WbPXXH2oxquRrlRbmqN/P5kNJ5YxXt+laRZd96T2FzWzv3Z+8X1h5iAVW16VUrn9
fjadM+5aO+V7QZmarHJr5E9fEDZjlIkeLzukcJS6xKM1HmM99tAe53aBV/yaJnCS
kQWGiyCHDIz6U8Hv8XVUCf69/tmKWQ==
=qpJE
-----END PGP SIGNATURE-----

--saw34fnuyikmwag3--
