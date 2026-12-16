Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416031;
	b=aW1LId8eEc58ARJkosPYjN5uEsgkwu4UaSbuGdg+1I4Uzu68AgonZRbSmTPjozCqZMbM
	 EVfIUTJarpdoA7RgA3BoBXWJnG2p/zmPTz8nv0fd4IJ/ZiDj+0hYZMi8c3Ic/R4suzY0H
	 /RUFxGG00/MIs5Xsx21aCLg3V3becSIa82JizbyKwu3XRw7Y9leDXv6JEMxr7ahxg0lGY
	 1D4wi1hkKVpO9hUA5HbfDowR7XLlCdcbcR5Wmmc8durogIOYo0Op4kd5fMlfd+xCOckXW
	 PhJ45nBwOH+K0WQnBbT6wo3+aqPbsB+EF7QLULxPefeFlRMfHxJ2cTTxFge4eXJRzwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416031;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8NfpfnbSsShntaSbFzm7PWH8xl5959NFYK5U7nzqRC8=;
	b=c89L721D2W3kBOBLJwej2ZWVCEhGuCkkEyieoNBWuA15MGx5T7LGnwcxzpEdgULXsQMN
	 8A6p+8fWngnhWrz9FW1FYGte1sO/gE6fllwUGzSUT+swuffMSlA5qJI3xNGPB9GFiFJhz
	 ++7Obv40erNIDJaMQxs10zZYdGTQqQDoa5xm7UCEpcnnF4pDVltv6cHyGN3DkbUQ/JMzP
	 muxmuQHNGGlUC8ggooqkCRCfbBxVaDGSJNmGgZD50lFrSreXJQNebTpgD+7ZMvR4uVwZ6
	 oQW0bcqMmA+tgGbn5kWllgi6y+FPd1UDb+vP5a7eDGDyilzRNKnY57NhlclmU5JCAZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQ6kwNVf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 322A2606A69D;
	Wed, 16 Dec 2026 10:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQ6kwNVf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41B321F00936;
	Wed, 16 Dec 2026 10:13:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416030;
	bh=8NfpfnbSsShntaSbFzm7PWH8xl5959NFYK5U7nzqRC8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HQ6kwNVfIpCiWtfYeXftiaLt/WGE/gTcALAKyPd2ufdbyf3z/mdG+EqbQW57jfUCi
	 VplG6E4bv3NacqEDANq1Zgg56iCT/S3OjanqWgihv/bP9OUWG59YuNrTsmmE//28/Y
	 s/D/cP0EiG2goVIbHUFIk8Ckb0ix2JACylC9hWE0WJxQIqvoy1VLH03OnBskfbWLdP
	 J/RELmwuv03hONY6xukY0hcOqtounRwbtIgP9zJhayvgBjzYT7BS2csk5I/SRxBQWZ
	 U8a+J+4CGOZJ1hfn59Jabwr7W5QEXm8m4ZrZBE3y1MuSEpS5va0SLIUeSreB7PcxeQ
	 w9iflmvwv3Gnw==
Date: Wed, 16 Dec 2026 11:13:48 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Igor Velkov <iav@iav.lv>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-pwm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pwm: meson: Restore the registers after hibernation
Message-ID: <ayJj0bqIUUdLMPA7@monoceros>
References: <20261120-pwm-meson-hib-v1-1-606e947b2c1f@iav.lv>
 <ayEqawwE_zKpjMEK@monoceros>
 <20261215-192809-re-730f2d8b@iav.lv>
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
	protocol="application/pgp-signature"; boundary="ldxjs343chp2mlkf"
Content-Disposition: inline
In-Reply-To: <20261215-192809-re-730f2d8b@iav.lv>


--ldxjs343chp2mlkf
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] pwm: meson: Restore the registers after hibernation
MIME-Version: 1.0

On Tue, Dec 15, 2026 at 07:31:57PM +0200, Igor Velkov wrote:
> On Tue, Dec 15, 2026 at 13:01 +0100, Uwe Kleine-K=F6nig wrote:
> > My expectation is that the consumer disables the PWM on suspend and
> > reconfigures it at resume.
>=20
> pwm-fan does that: pwm_fan_suspend() applies enabled =3D false,
> pwm_fan_resume() calls set_pwm() with the saved value.
>=20
> > To come back to your issue: What is the pwm consumer in your case?
>=20
> pwm-fan on pwm_cd channel B. The fan still stays stopped after the
> restore, because the lost bits are the channel clock: gate (bit 23) and
> mux (bits 7:6) of REG_MISC_AB. meson_pwm_request() enables that clock
> once, and only .free() disables it, so the gate is never enabled again;
> .write_waveform() skips clk_set_rate() because the cached rate is
> unchanged, so the mux is not written either. After the restore REG_MISC_A=
B reads 0x00000002
> (PWM_B_EN only); writing 0x008000c2 back starts the fan.

So the minimal fix would be to just restore REG_MISC_AB and rely on the
consumer to reapply the desired configuration on resume, right?

> The other consumer on this board is pwm-regulator for VDDCPU on
> pwm_AO_cd; it has no suspend/resume callbacks.

And is pwm_AO_cd disabled on suspend (because the consumer of the
regulator does that in its suspend callback)?

Best regards
Uwe

--ldxjs343chp2mlkf
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsiZFgACgkQj4D7WH0S
/k7RuwgAmZXjZPR+eIowJY49QyYu7BhpJPC9g8YjoV8NZet4AqPPNwxCGXWEI6sZ
TIij6jhCiB70thufOKGf3UUI7Ylba11Q0gaaj3iI5HtNW/BNhcbzncgiF9iLVNOi
Rml0ACOxpGM+nyxrW9zzmCbQayWhm+d5uKNxpE3MC15cW88ZGWGnmhVBKC0MOdCW
tXJiIxR2WTLveoGIOgTWfw69z6VKEynHH9hRUiDRU8EYImPumjakBhgiDLncisDd
wcWIhc2pkSeSZLtU+28DmCwjT2CZgYV93eCvh5B+gN+Ww4kMfeVwl7HZWO/RyfqL
Gkze4F7cN2PoqhhYTg4UJsoYI5FX8A==
=9XSe
-----END PGP SIGNATURE-----

--ldxjs343chp2mlkf--
