Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986679;
	b=t3yL+pUFr7jsCRnCuS6n/jAyvKV656Bcbq3hR+I7U6wfaWwtCGr8YgNxksMKdSNa2Ec2
	 98lfFo6qqUtNXGh0f9HTdrlPnUA6xOABVH7cwj/HaD2aSmmGmBVG0dlfSslqp5xxQC/QS
	 NWyTlzj8XG5Iv1zRNjpky/fXel87Xpmq68LuqdrqfnSnZwMtwXLNpC9AIGr/8kV8MJEpO
	 wqdL5vOLUHwi8vm/+Y9ywx4l7K8u5wLi84nPUD6YTm5cHFAX70CWpmlFxMOVAy8idu4Hg
	 DDFzt1BmxDmx8ZCHvtCGlbjRtotI1/Y2mjgs0Lh+Svwf7KQsbGjYqx22N3yDklo29qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986679;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LqtPg3Dll/PoXMpHnRwQdULpcDOG0H38xC/jLMKJrnA=;
	b=1goegUKd5g/Dq3uT3P9+MfrB1Y7GuTjHeAeuCGnxhEiv9udoJsYx6wMU1vBFbNZetNez
	 O+zaJx5NtBQYJBbdSQqRA9xkeXpNgkzhJ9VApfDqmOMkYY2iJcd7w+FTKIsg7A8ZFN4SM
	 fxFApfkhIIvs5sQO06zePFUBKApzVpmWOAK6wI8hSz416e779oC2XynXuBeaR7ARHguNA
	 ZMmt5/dzqU4Wkz2zlsbEnOhMK5k0fD+OS9hm34Dcfy0fcvVmzvi2lQDk8ZlWZw9lnwlDb
	 Gan0CPBgzHc97kjM8a3aOUsHFLJCj5cEFN6sOiGJNjusv5wq54jbCIQEGxzBLf0KKbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghUoRPVP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B40ED606A31A;
	Fri, 11 Dec 2026 10:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghUoRPVP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C682C1F0092B;
	Fri, 11 Dec 2026 10:57:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986679;
	bh=LqtPg3Dll/PoXMpHnRwQdULpcDOG0H38xC/jLMKJrnA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ghUoRPVPgFe3butv/OfQVdOPqWvQrAX9FKXqTBm3LDEBTeE24MTD/rb6hVWd/58ZX
	 lmtnYBk8xeZNoPDgMMiLEFLOVj2dJwKjNm5C7BeMS3zMbcg0FCOuPYBuLpDT8StLn/
	 LYgP92DS+Lsmg0t2agmxvyoj6Y9ra9SCJlOhITuTGGIk2VqJGazWQuHHQWBn7xJ+wK
	 D4d7jL/x1gXa8LNN/cb+KViJho3zLoBGGXkGe/80PEu1DOELAmhD0iN7LlHyTA9l2G
	 CoW6C5lh4c6n2+zaO400fHg+89FUb6tSa+6+6EzMKznvVHoHjfDO5kdt8ZM2ZeIKpy
	 SZcgUJfPPQrfg==
Date: Fri, 11 Dec 2026 11:57:56 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: linux-kernel-dev@aliel.fr
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v4 0/3] Add T7 PWM bus clock support
Message-ID: <axvWDdU2ODQZtEHk@monoceros>
References: <20261001-add-t7-sys-pwm-clk-v4-0-8ed2b1e0cdfe@aliel.fr>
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
	protocol="application/pgp-signature"; boundary="n77hwyd5ha4t3b2l"
Content-Disposition: inline
In-Reply-To: <20261001-add-t7-sys-pwm-clk-v4-0-8ed2b1e0cdfe@aliel.fr>


--n77hwyd5ha4t3b2l
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v4 0/3] Add T7 PWM bus clock support
MIME-Version: 1.0

Hello,

On Thu, Oct 01, 2026 at 06:55:33PM +0200, Ronald Claveau via B4 Relay wrote:
> The PWM controllers on the Amlogic S4 SoC have a system clock that
> controls access to the controller, in addition to the two input
> clocks of channels A and B. The A1,C3,T7 which fallback to S4 have
> this third clock too.
>=20
> It is currently not described in the device tree, so it is neither
> referenced nor enabled by the driver.
>=20
> This series adds support for it:
>=20
>   - patch 1 extends the binding with a third "bus" clock for
>     amlogic,meson-s4-pwm, and makes clock-names required for it;
>   - patch 2 makes the driver get and enable the optional "bus"
>     clock, leaving existing DTS' unaffected;
>   - patch 3 describes the system clock in the A1-C3-S4-T7
>     device tree for all the PWM controllers.
>=20
> `dt_binding_check DT_SCHEMA_FILES=3Dpwm-amlogic.yaml` test is ok
>=20
>   CHKDT   ./Documentation/devicetree/bindings
> warning: python package 'yamllint' not installed, skipping

You could still improve that by installing yamllint :-)

>   STYLE   ./Documentation/devicetree/bindings
>   DTEX    Documentation/devicetree/bindings/pwm/pwm-amlogic.example.dts
>   DTC [C] Documentation/devicetree/bindings/pwm/pwm-amlogic.example.dtb

The series doesn't apply any more in the presence of commit 6da6d8beb27e
("pwm: meson: Use bulk API for per-channel clocks") that is already in
my pwm/for-next branch at

	https://git.kernel.org/pub/scm/linux/kernel/git/ukleinek/linux.git

I think the patch is still needed, but it needs adaption as
devm_clk_bulk_get_all() covers the bus clock, too. Please rebase
accordingly.

Best regards
Uwe

--n77hwyd5ha4t3b2l
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsb1zEACgkQj4D7WH0S
/k49tQf/dH5sWoq3Jd4cWhS9GfbVoB3d5PgY7Q/U/jSckLJ4+GYP9HXHl7ghoEmo
d9b+6Nl6fAYUgGz8mqrC0OMWX+Zv6EsmDSpyajPTuiKgiC5FfhZlxzR/0SZKaq12
AFRczT/XFjF1afa64t3cES4I3EIeIpz8oKul4l/t0WirSpIZN6hYSB3UG+ygZKY7
MdpckLpPKLywgmjwixslX3D2FQhQG5yZrw1T4jAh9D5RuzsiqfZeV2+l24Juhbuy
edN1V/ZZqP9b1aderEvzZnb/uLTS8F292/uQXU9VEtnO9kLibA11H26He9wwQUvy
EEcWmqHlW6LMAtf8gNuxq+ZGStT84w==
=ZXEU
-----END PGP SIGNATURE-----

--n77hwyd5ha4t3b2l--
