Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037402;
	b=oJCVvj9InIpx+9bVgi/Y3rgVj1ggbUNM/udOAT+WH6O7W0oQaA0qscPlLYT5C9XWM3HE
	 AosR2BHP1JLkXoSBYau/BxAhfqfXfTLLM4ykNpNDBGR74N/VFJfzE4V3PUtlxgQyqNwi/
	 cSgfT/28f9reWsLNlOPQUQgLPby3hC8tmT4ZwP7RGSvHlPz4Xj4PvL4ZiJRNr0nsk6MUw
	 fFGtASxjCgSx3JQ2M9M4RzGfA+dhFHwHDJnRUmsRJeONp05CHiD+0dqTuCXmtGegX+JW1
	 rhsulTimyxI5Q8ZZZqwHgzmQ4yabGu2EK4SCphlCsv7LQ0n5Iz3ExtI0VZmXU2nBssg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037402;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+v3ZPS+yloqfoBLm9feFkSAEqM19lRStEWOllFmzfCs=;
	b=hUybsJVVodvzV3dJDHaTgSI2vAvAG+mtUwm6BBH7nI77HV64/D7pQoBx5BUalpuaqBJE
	 Cs1ft4EDFkBoWh/WYu9/dPCimZ44/ZWQbviamm3+GoeH4WKQhAMPK0oFsgABte61neNIp
	 rgiBeCazfpaCx5bUTk/Mcwo4v+QxjvbnN4KkiRILF42Y30mKlxiUg1kAkqV0mOZ40ZD5v
	 Tg1psw6do3KEIAYSrpjjdnZupPtH6/atyA3/+AoOUagKDuzzwbXLXiYYaaTIL1TDrVXLS
	 l5YWKk2NOuztnHwwW4MXteiOUlZmi5+OaGoagzXfuMPutD1gCK7oetAbffO9/1N8t9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhdYisai;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 67943606A31C;
	Mon, 30 Nov 2026 11:16:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhdYisai
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 000FF1F00896;
	Mon, 30 Nov 2026 11:16:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796037401;
	bh=+v3ZPS+yloqfoBLm9feFkSAEqM19lRStEWOllFmzfCs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OhdYisai7n3Ns1QxI8dyXzkPS8LaSq3IP8YrQbQUCDzpRkDRyCu91+gDguLEL63Zi
	 4aQLzh/YLARvG8N9FdsDZ86doXXF4J/tGO7lDB5BC4zElJcAhnsNr+UQ8ILrtc+fG3
	 vVLqZvyRSzl5i+HMbNx/iMW7BPWoyqiHiWikVKVrT5Wh6WVXWsDIhF58OdWrTL41LN
	 60ZAOZAq8RMWKzAc/oyBmY8F1IYCTrwC3u01+U7x+54Kz0p9CSyhBOKoC+hSxqiph3
	 6BNQW+D7Qa9ou6kA2HHgFbUkXLWofLJedmWvoL5Kx619cit4USxxJuKMHuLlWBJ+eR
	 4eMijWaEQTrPQ==
Date: Mon, 30 Nov 2026 12:16:39 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, Junyi Zhao <junyi.zhao@amlogic.com>, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Alexandre Mergnat <amergnat@baylibre.com>
Subject: Re: [PATCH v4 1/4] dt-bindings: pwm: amlogic: Add new bindings for
 S6 S7 S7D
Message-ID: <aw1aFuuR_g4WR3dm@monoceros>
References: <20260827-s6-s7-pwm-v4-0-d28a2015177d@amlogic.com>
 <20260827-s6-s7-pwm-v4-1-d28a2015177d@amlogic.com>
 <aw00y9WBIB2ZnMcR@monoceros>
 <39e70ac3-8fd6-4c22-821c-a27f3030be8d@amlogic.com>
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
	protocol="application/pgp-signature"; boundary="exclvaow42fssn3l"
Content-Disposition: inline
In-Reply-To: <39e70ac3-8fd6-4c22-821c-a27f3030be8d@amlogic.com>


--exclvaow42fssn3l
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v4 1/4] dt-bindings: pwm: amlogic: Add new bindings for
 S6 S7 S7D
MIME-Version: 1.0

Hello,

On Mon, Nov 30, 2026 at 06:10:28PM +0800, Xianwei Zhao wrote:
> > > +  - if:
> > > +      properties:
> > > +        compatible:
> > > +          contains:
> > > +            enum:
> > > +              - amlogic,s7-pwm
> > > +    then:
> > > +      properties:
> > > +        clocks:
> > > +          maxItems: 1
> > > +        clock-names: false
> > The clock doesn't have a name? It's fine for me to keep as suggested in
> > this patch, but maybe it would be cleaner to state a name just to make
> > it easier to match to the reference for a human?!
> >=20
> I get the impression that the maintainer prefers not to specify a clock n=
ame
> when there is only one clock input.
>=20
> https://lore.kernel.org/all/20230612092611.12385-1-krzysztof.kozlowski@li=
naro.org/

Agreed it's not helpful if the clock name is just "pwm17" for the 17th
PWM line. If it's "ipg" or "ahb" or something like that, I'd consider it
useful, which seem to match Krzysztof's statement.

Best regards
Uwe

--exclvaow42fssn3l
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNWxQACgkQj4D7WH0S
/k7zdAf+N1cEzKICqHMglGbKR3ogbelSZa16MZynkg+aBHBLV0aOLH0HGN4TZ9lZ
cU+EnZNt+eHN0vnYH7lE9BWG8aw852Pc4BZz5OOsyZK8D2yErw2ySdl3Afmr9PTQ
9ecfNbkYQ/Djsr4wOBsUFoTVbnBu17SJHFdQmgAzY81z2Op0s8qCs7hwKJUoM0Ve
LqyiwlU7Wk8czRqyekxOMo61GGPvzqHUciT9NTyWTiXevIRnEqezlN86wF+sLU2z
tBX7PN5GeYLaguOkKDDAFALOXXrcSIu48l80W1qqrk1HBYzVkgd+yFouo25bACFh
6gR2K9HZMYZKxRchIVWRsUaQGJdhmg==
=nymo
-----END PGP SIGNATURE-----

--exclvaow42fssn3l--
