Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866208;
	b=3eax0rp7LRyd8X+ZQ3734SP/XcsFOtP4HzWl+/7ymVP9pKZ91gdoknrmm1caYBFnUhsL
	 tHw46VWWUDKs/jtox1hISm+3GDWYkbzP8bSnmVfmNxQLyPFRgqteS51Ld/sFvaHAP8f94
	 SwjxYDI35DVYSimQeWBZ2TemL36ArAlKVIxOLDVoB7NoETBDvuD4Z1jyYhkZw5QeLBZpR
	 pEA9rjRm7EO+VeGpUplAMFWEjXPols1dqx8maPAv7vHLeWpQk++LLeYq6bgwG76wvcFGg
	 rw/wCmDtkhXs46xwRl/8oalTRijK5RBuqVrkfIXeBPRCn5lT6BzGCspGZxvtEsQ9opQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866208;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nIyoy01PNmyI3hCv74UhEdscF4PgbRRX3qk6uWWz6so=;
	b=jcRSPpEDPjPS9+7QpCWKCXOuX3fGCDH6yqI+DNajM2FpiycN6D8TxC3CXJgYSFDd7Fwi
	 uZONgpl2AWPYsEmmGQO+hnKNLFlpnz0gEgIqCmp6USmGkSlAHpgKng/L7s2y/IcsS03aJ
	 54ZaWHc/kSdG9en9a5/RQODy9HPERiSUZ4CFqcRtAf2RXYU/86Oh0Q1zy8ahlDwVBLsFl
	 ijxdIjoVdlsoAGvlTSGYteIp447Y01MtzUOFMfQ5nNL0wdnL79BcWs+4eodIFU1oMrr8N
	 7zCQPYewc2sr4/IyMiG5A2nJhnIXfzxIB72Mlcbs8ErAaIZ+VGdiRraEHdP2btY8bVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LRt/wJh+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7DC606A337;
	Mon, 21 Dec 2026 15:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRt/wJh+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B060A1F000DA;
	Mon, 21 Dec 2026 15:16:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797866208;
	bh=nIyoy01PNmyI3hCv74UhEdscF4PgbRRX3qk6uWWz6so=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LRt/wJh+upB3M6Ct7zPJRO0sJN/Y8YUxt7wQGzdGRVoX5mj87z4Ne3JyZlOJcOqmy
	 B+8DvgiAxIBi758qR2lBcQUEvLLPWa6lJOfVRi+1IFPH5MH4f2kj4zFIsMjfDzdx8k
	 8aqRmFo9/TOghRnomwcNthOh6mcz4894KEK6HaS29V/LHF8Ce+J4oLUinll/cflGW2
	 0u/5BOig7ceURXFJ+B/e0SfxiqGG1LjpVK35kQf/0sNbpE7oIk8r3ymzrTieanRt93
	 tKhD4IN2uErnGFnwQMQ8KnwlP8eONBfgAZTSvL1rUfGdvMoGWrptFDIAq1tYkQwJJC
	 FKz6CTiGHpcxA==
Date: Mon, 21 Dec 2026 16:16:45 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Mateusz <matjss3346@gmail.com>
Cc: krzk@kernel.org, alim.akhtar@samsung.com, peter.griffin@linaro.org, 
	linux-pwm@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pwm: samsung: keep the output running after a polarity
 change
Message-ID: <aylBqVHXFdx9t_18@monoceros>
References: <20261220221714.982616-1-matjss3346@gmail.com>
 <ayjZcIqAa4DD2QzZ@monoceros>
 <CAHuHQG1Z5Xf8d_zAsPMd5K0Mk1R=vqBFmLi_9ziEyO0yjLzbsw@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="a5lngma4iugusm52"
Content-Disposition: inline
In-Reply-To: <CAHuHQG1Z5Xf8d_zAsPMd5K0Mk1R=vqBFmLi_9ziEyO0yjLzbsw@mail.gmail.com>


--a5lngma4iugusm52
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] pwm: samsung: keep the output running after a polarity
 change
MIME-Version: 1.0

Hello Mateusz,

On Mon, Dec 21, 2026 at 01:10:54PM +0100, Mateusz wrote:
> > > $An AI assistant (Claude) helped to find the bug, write the patch and
> > > test it.
> >
> > Did it help hitting the bug, or only fixing it?
>=20
> Only fixing it. Rani Hod hit the bug with an oscilloscope while testing
> the PWM support for the SF21 in OpenWrt. The assistant found the cause in
> the code, wrote the patch and tested it on the board. So my sentence was
> misleading (and the "$" in it is a mistake of my script). If you want to
> change it when you apply the patch:
>=20
> Reported-by: Rani Hod <rani.hod@gmail.com>
> Closes: https://github.com/openwrt/openwrt/pull/27465#issuecomment-789513=
1898
>=20
> An AI assistant (Claude) found the cause, wrote the patch and tested it.
>=20
> I can also send a v2 with that. The next merge window is fine for me.

No need for a resend. I updated the commit log accordingly. See=20

https://git.kernel.org/pub/scm/linux/kernel/git/ukleinek/linux.git/commit/?=
h=3Dpwm/fixes&id=3D9fc2e359e62c7ec5712215a280cf4e01eeee3d9c

Best regards
Uwe

--a5lngma4iugusm52
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmspQtsACgkQj4D7WH0S
/k50bAf9Gpx5fUzDGeGm5YzmnkU3LTURnlkxl1/ml2Q4vidKUdHHkhlj4we5GDq1
0l280xBc4P0ATfWtBfxhbEzhy/fCBqrjluJP+LTXT3QBlumEmYkjC+mWlrM14TSf
BmXjSdEH3PlIwES9YhFZVH83Bjhd2twuKB6JxjbFqHQbf42mTfwPqGvO47yTlR0Z
eqMd4k5Yaqw9BImmmM4ltT2e5rI/Rf+UuXi0B668T7OYao0QzlRTJx554N70pZAI
MFbgvHKhNAeqa9Us2I+CM+sk2G6I7CZTAcl8D+iQ4Iq6rgBQuZ9kS/NjmL5rS92f
E5g+KLDYg3Nv3Onsd6ns6iQDM+cfVg==
=kXWT
-----END PGP SIGNATURE-----

--a5lngma4iugusm52--
