Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028832;
	b=1Cs9oLFKfrmV+7RtSP9rmbh165AfD+VEq+ZobwJ2N76fc3lTigBdl6OAMBBtp8xPUfiO
	 CgXopvFKvOda8JQ3Nv07wyPBM8JmzmJrHD1Amy72C8UUVOvwBbedbOAPbqH7S2z1SFmNd
	 vgqGQkAYvwUuER/DGsigwzekIuu9+GTAaSTFxqqH30mOmVL1uzTJdqND0Qv6DjeMeuidG
	 HfyyuP3f89NbFdUq0oUDI91uKhIfORLG4U5Wu3zTVn0VK9ZU+IYBe/G3haVgZ9LugoPTd
	 fXQ6wHRad0CLkHlyyD8E7xmm0pDp7TtKcJD1vThil6JZKspTjsbUoMZCWWLpPEYD2iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028832;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uo3OYlXRl3C++Yk6GqcG6D5zgSEkfchBXQaIGIkEHWY=;
	b=cvnzWcZLjXk0u4uUl9ZJEXXApUGM2LUjfJvYEE+QjQkz1reiJ8Y2poMxbIZpcVu7e4cT
	 iC2+4KRgM2IWi7LkHGHZdhsE2aXTcFDVuxPCc4UwiFb8EVU+G/veXZkBKsFG2kbaqtL54
	 jcTHHWbBzb0N5o1E2hw2HwuIh1kzv/2XJ9U8UCRtC8OZn+YRCid0b7uDcBCGlnhUT1EXC
	 vcjh9xRoQ7qvQprJ3Y26jDud+SJq8jRh7eZQl4ygmnZH6SavnLkUQ04br6gMHmpIUqfUs
	 bnZ0rFSAujP/9j7dnySHXMkJ6+y2OFQqe0w+Jd4f7LERdtIuV4BzpkYoKpJF1X42jRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjegdjcJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id CDA0C606A320;
	Mon, 30 Nov 2026 08:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjegdjcJ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D15E51F00898;
	Mon, 30 Nov 2026 08:53:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796028832;
	bh=uo3OYlXRl3C++Yk6GqcG6D5zgSEkfchBXQaIGIkEHWY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TjegdjcJGlQXRKkF5ssENzDMdM8lyLqfq4/WpDrvrFz44BlAr8EeSa5ECZg4nGEoc
	 ddMUVAJ4M6Go/RO55mO2HqktzKWeEifWMlKhx0+jWaw3ZxL6oFaTZfZJk/0XOtZLCj
	 ivAzXaJ7i4ehZFHzbK9p+/h1srbbvaalVeTVLnhDtRRxGK/kcVaeOD4KaNY3l+fzyv
	 ZDjryVqpAQoBvGl0P/fvW5d4m/SwuceYhnVAAgjEZFZFZ84j0sL1GCLkerhWZhcOit
	 BL9rPzHex0rVNoHBXAwCcMs8fgrTk+xYatqTZErj27oAiP8bYflGqju3v05/p1TPgl
	 FcA5WUv2PQWbA==
Date: Mon, 30 Nov 2026 09:53:49 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: xianwei.zhao@amlogic.com
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, Alexandre Mergnat <amergnat@baylibre.com>
Subject: Re: [PATCH v4 3/4] pwm: meson: use bulk API for per-channel clocks
Message-ID: <aw04uiBecd2apFgW@monoceros>
References: <20260827-s6-s7-pwm-v4-0-d28a2015177d@amlogic.com>
 <20260827-s6-s7-pwm-v4-3-d28a2015177d@amlogic.com>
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
	protocol="application/pgp-signature"; boundary="vemw2zr2vkz7e7ye"
Content-Disposition: inline
In-Reply-To: <20260827-s6-s7-pwm-v4-3-d28a2015177d@amlogic.com>


--vemw2zr2vkz7e7ye
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v4 3/4] pwm: meson: use bulk API for per-channel clocks
MIME-Version: 1.0

Hello,

On Thu, Aug 27, 2026 at 08:40:12AM +0000, Xianwei Zhao via B4 Relay wrote:
> From: Xianwei Zhao <xianwei.zhao@amlogic.com>
>=20
> The S4 PWM driver currently gets each channel clock individually with
> of_clk_get() and uses a custom cleanup action to release the clocks.
>=20
> Use devm_clk_bulk_get_all() instead to retrieve all per-channel clocks
> at once. Verify that the number of clocks matches the number of PWM
> channels and assign each clock to its corresponding channel.
>=20
> This also allows the per-channel clock initialization code to be shared
> by Meson PWM variants using one clock per channel.
>=20
> Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>

I applied this patch (after some trivial conflict resulution due to not
having the 2nd patch yet) with the indention fix that Alex pointed out
and his Review-by: tag to

	https://git.kernel.org/pub/scm/linux/kernel/git/ukleinek/linux.git pwm/for=
-next

When you respin the series, please make sure your base contains that
commit already.

Best regards
Uwe

--vemw2zr2vkz7e7ye
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNOZoACgkQj4D7WH0S
/k7cvQgAoGUOsqNNgTTxUtzm7B41XIJPf229E1O3UjgM6nua1T/qYhzf3XMHcdIj
3q0tv+Mv4hz0YLEHrijRpFSiwaa0Yu+wNE2alnqOIGeAX5cwFazKYPTLItUy0ubS
HDXWtNSmaaCrdN9fEJLbcfd58bcLaV4u2TLtqWaC+04fCgE3G3dRKpYesBOsoQwt
TDyAJwQzhNqzjFnh+eF19hBspGLsd29AxLEZYaUjN5krQ6DDQAEgbICXbdzDeLKB
DpNE+lE6qhamnuoYZ3wOu433E0RttYX7bwe4usWViWLs9XoDG/vFbeEGMx+rZvt2
Ox/b/ALtAOv4LKTa2kw5QHY2Qy/g+Q==
=WDDG
-----END PGP SIGNATURE-----

--vemw2zr2vkz7e7ye--
