Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027943;
	b=uXjD3vVMH5cSvO5+Av3WXfDj2TMjyJC2KPxpBnZfqNtXCz76FLqnsseyFIn7Y2DNQ9S0
	 FNeL/LbbIqf4cYMmyHA+2nhigDehtwM5vM4wVLr5IwMQwaA3F0l9m7Zwm/uWIhVTH+wWk
	 gY4DGYHfn+wQxjxX64SYZhPhnC7aZ6mnGxMVIRhr+clyZGqqsGa0ESPYqYk+GuYqSbKh7
	 8Ipe7llpG6IOsar1lVJhDy1hgKdMlUSlBYgOfSFG6rx7w5WMW6KSOLmpLWGP4bzF72NXY
	 Filn6bc3ALre1nIka3PKZXBEmozhFPrps07TbOMXCllzXAhdTQdyUIqujAIuYQbCRLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027943;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2pUglxqN0jOk49+B1nBueaQaK5yq9t+MXp5MHiEsHnI=;
	b=5a7rQwUR2p1wus0/8HWs2X1PmZ2Keap6D3tQquOd722Et8cuEWjSUqinAqcb+vRavJL/
	 ykxeHxZl8wxdnx0XsPkHIGK4zSZUTOScyGUN97TULGVkZfuYbUV6huaQf4XVA27UBre3J
	 CPVPnfZFCOwqNOuQ2/rbwqf8U38ojEtyqOJBrHBQ7zrg78UnczemWwfYgGaoF0YsB/DSq
	 7lL4RiDUPVCgbloDP0kzNo6OdYnw576Ktt98LP6HtV8UhD7e2qIX1lG3Z0K4vTS8aJnGd
	 fENeXuPdqnWBhsukiMISnkUQPh6TOGmJ28pqC44JeDqiJoyQBltIIHXjTZVkXKXwMeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJwUZCC8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7C577606A32F;
	Mon, 30 Nov 2026 08:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJwUZCC8
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 55AB01F00897;
	Mon, 30 Nov 2026 08:39:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796027942;
	bh=2pUglxqN0jOk49+B1nBueaQaK5yq9t+MXp5MHiEsHnI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GJwUZCC8gkpCgaefCMmiabWGSGSBx3eCY9HVnJHorMZOTrKiJOIpM2P78Ip2ZYA2g
	 aEkwwFYYA8LD/eFO6Iu2zOSBvxN/pDJ5dZTAiuWI4FkY0jcPgOo6Ky97rhJcBOSkOX
	 xxMh68ylYN51qkHh2ucioqa9oD3bypHFeG9r3Q6Q1bmG8oPp+wY1SmEnTBhw+18WN+
	 4eHpg7jpn4HszQ3aq0CV5OG8eX2MgbqCXoTNw5J3h11rCsJ/0aRIYEpZV/AmI3edTf
	 eLg9Op2SKNekwndH5DX8IrRZirNckxv8MRRH3FeZeCFF+msqQrV6mmBxCLf95Gca51
	 3Xj1cb8OEXOCw==
Date: Mon, 30 Nov 2026 09:39:00 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: xianwei.zhao@amlogic.com
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org
Subject: Re: [PATCH v4 2/4] pwm: meson: add the PWM count driver data
Message-ID: <aw01OAIy4gGjXvDI@monoceros>
References: <20260827-s6-s7-pwm-v4-0-d28a2015177d@amlogic.com>
 <20260827-s6-s7-pwm-v4-2-d28a2015177d@amlogic.com>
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
	protocol="application/pgp-signature"; boundary="ejs77byl64nwz5xc"
Content-Disposition: inline
In-Reply-To: <20260827-s6-s7-pwm-v4-2-d28a2015177d@amlogic.com>


--ejs77byl64nwz5xc
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v4 2/4] pwm: meson: add the PWM count driver data
MIME-Version: 1.0

Hello,

On Thu, Aug 27, 2026 at 08:40:11AM +0000, Xianwei Zhao via B4 Relay wrote:
> From: Xianwei Zhao <xianwei.zhao@amlogic.com>
>=20
> Add .npwm fill the  existing entries, use it in probe, and switch the loop
> in meson_pwm_init_clocks_meson8b() and meson_pwm_init_channels_s4() to
> chip->npwm. No functional change.

I'd write:

	To prepare adding support for XYZ which doesn't have 2 but 17
	PWM outputs, make the various loops iterater using chip->npwm
	instead of the constant MESON_NUM_PWMS.

I would expect that MESON_NUM_PWMS can be dropped in this commit?

Otherwise looks fine.

--ejs77byl64nwz5xc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNNiIACgkQj4D7WH0S
/k4q2gf/U7dpqPXwHZ6GX6akAVt6+rlrhO7rq5sS+xno595KwSRhenrvb8kraZGW
ihiw9A/mUGJAnV1WnxRyXmaG0+c3luGFcruRhm8D7mJTpwmKzLKcLWisGyc1copu
H2eNhUNwL7icndp8Htojtd/xLz7eTtkk8Fk/aIeo0jofoxr0pUNJ+94Q21eConD4
z8phZjuPAZcoNblj5wR5DgVlRqb2og8BfBghOCiu/s0vIy0b5TGf4ijbQ60a1KXd
BRQgBxJyEavUagcBPgigzANs/cnla12sAvtKciDL9IxZo159/Cp6Ya1OSfg/yrYQ
l5kG7/qbjOPZ+gae56C2WNAtld8plg==
=o67Z
-----END PGP SIGNATURE-----

--ejs77byl64nwz5xc--
