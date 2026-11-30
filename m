Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035951;
	b=SeB7ZD0U0hU9d745sU0mfT9V8KRG3qsXT9oF25V1aBJ7imWDPTh8u+g9Qt/edxpQA4af
	 a9bOGNnwcgDSCbm+zv8ztWuroNxNA2VyFonQSmqAuwufCJlp4wk/gyk5YYHGTL88JINgm
	 9pEkseITnH70aKqRhJ3zB/04FKMBXtI+w8ZYyLPBw8Xz/aiT/W5gtVBN1kg1HRuzL4Tx6
	 ph2fUH1O7iR7sHPcfYXEyT+Y7f2otSLkRqj0TC8AEV/pEmePCxT28Gd0Jf6kt5vD+L2O3
	 yO1euaN6guJEKlcYIrO4GkWRtXWcVeHHgh5L6JKj0SPWgJ5d+sN/Li3b4n6BBajWWRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035951;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ligrsKgNxg+W2ErTF6AI6YTjtI+CRwBWWo0C8ucXxi0=;
	b=4tpunm57wnYH5ak0agtAmEHeIc+3MIo0U8sxsMXfrhvSIxCwlCUjpaqjjiMC3CwW7M0P
	 eMlqW/vDOaz6WbbQEu9TAVJPWMmTwBKcrq7Mqaj+2n5R1GD0aAZbRZkJpRvqU2w0+u31V
	 81SyVKOsQdi5/k2ALvGTfzT7wQBz0SmI7r2dUz3Ctxa16NYTvqKNiCkPQHMd9rjStPvsd
	 1g+mD74mh/pBKNi/r7YaX4KYyuIgAI8NqU1AUCqxxTke/ZfE4q4DR69j/rnTGCSJa7M8V
	 07VqpkMIb84DEB9c5H0Bgdte4jZL8gYdFrdMBAdt9q7s2xVA7uVtjW1l18D9xn+sHwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DsCKm3LW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 775CD606A31C;
	Mon, 30 Nov 2026 10:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DsCKm3LW
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9990E1F00897;
	Mon, 30 Nov 2026 10:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796035951;
	bh=ligrsKgNxg+W2ErTF6AI6YTjtI+CRwBWWo0C8ucXxi0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DsCKm3LWVGfggVLIhjeAeYEU5xO3XpVWprtMUC92k48KzbNn+r3N5aglEjrwGT839
	 sB7U6tBKrMixIkpmXODFGLeDIhlua8VPB0mLqoaXtNH3Kt4SQkI7KcdDW68QZkww3p
	 Yy4htCnxBogjBqzPMcFn2ROTHfRWtzP+INTVc128R5ZkkDlLB19u/jxvbnq8PNULEo
	 pGsNqfALxHxinQdCeNA8tGtjv5Bqj0x1LXwbWoMvTT9YVICtu/xMm9yoiVpjd1mCMV
	 2/X7xtvxIEAgAC51+KH4UZRvWoPXzit/DEG0zXLBmsxatwK1IQR0cQvXyIMOxW/uCp
	 8juNC758f0g0Q==
Date: Mon, 30 Nov 2026 11:52:28 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Changhuang Liang <changhuang.liang@starfivetech.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-pwm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, Hal Feng <hal.feng@starfivetech.com>
Subject: Re: [PATCH v1 1/2] dt-bindings: pwm: opencores: Add
 starfive,jhb100-pwm
Message-ID: <aw1VPSldR06tJRZL@monoceros>
References: <20261019110855.52420-1-changhuang.liang@starfivetech.com>
 <20261019110855.52420-2-changhuang.liang@starfivetech.com>
 <aw1RZa1FClc26M3j@monoceros>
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
	protocol="application/pgp-signature"; boundary="cdxf4ccjz3hmum4y"
Content-Disposition: inline
In-Reply-To: <aw1RZa1FClc26M3j@monoceros>


--cdxf4ccjz3hmum4y
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1 1/2] dt-bindings: pwm: opencores: Add
 starfive,jhb100-pwm
MIME-Version: 1.0

On Mon, Nov 30, 2026 at 11:42:42AM +0100, Uwe Kleine-K=F6nig wrote:
> On Mon, Oct 19, 2026 at 04:08:54AM -0700, Changhuang Liang wrote:
> > Add a new compatible string "starfive,jhb100-pwm" for the PWM
> > controller found on the StarFive JHB100 SoC.
> >=20
> > The StarFive JHB100 PWM is based on the OpenCores PWM v1 controller
> > but with a modification: the polarity has been changed from inverted
> > to normal. The generic opencores,pwm-v1 hardware only supports
> > inverted polarity, so the JHB100 variant cannot reuse the
> > "opencores,pwm-v1" fallback and must be described with a standalone
> > compatible string.
> >=20
> > Signed-off-by: Changhuang Liang <changhuang.liang@starfivetech.com>
> > ---
> >  .../devicetree/bindings/pwm/opencores,pwm.yaml       | 12 +++++++-----
> >  1 file changed, 7 insertions(+), 5 deletions(-)
> >=20
> > diff --git a/Documentation/devicetree/bindings/pwm/opencores,pwm.yaml b=
/Documentation/devicetree/bindings/pwm/opencores,pwm.yaml
> > index b15468f97b59..a7798310d350 100644
>=20
> I tried to `git am` this patch series, but it fails to apply and git
> wails:
>=20
> 	error: sha1 information is lacking or useless (Documentation/devicetree/=
bindings/pwm/opencores,pwm.yaml).
>=20
> Indeed I don't have b15468f97b59 in my linux.git.
>=20
> Please use a known tree as base for your changes and ideally use the
> --base option for format-patch to document that.

Ah, I missed

	This series depends on series:
	https://lore.kernel.org/all/20261014110429.52762-1-hal.feng@starfivetech.c=
om/

in the cover letter. So that's fine (though using --base would still be
awesome).

Best regards
Uwe

--cdxf4ccjz3hmum4y
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNVWoACgkQj4D7WH0S
/k6InwgAqht1LODEa81teQ9QsTPe9skN+25RFaGmc52+MgnT2wWxNwiyIrYgsOYp
DghWYbrJ5ijOJVPOQ70MTQTVscnNeprB3hSSZ8GnquMiyzzS0qgoI6ckpmGgEy0c
f5ny1NqZIJkgxh7M7aBjOsSpZOvB1ScVqK2Lx7PJcnFsL3tDVHltTV/SoUSOzIZ4
ylujwXStEu74GgXjzKAbXglfTraivhf9/XwQ2e+F7S0f/QIkcbrPYU2G8Fu4TIQ4
MIvBmdISREmiUrsavs4k1KuHGYNPyJ3tfjNwG+wy9VA+sopT3s397durU5jyX56G
ZEYgWz2GNdfwII9FQKOuStfNPJNa8g==
=2x62
-----END PGP SIGNATURE-----

--cdxf4ccjz3hmum4y--
