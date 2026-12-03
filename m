Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317611;
	b=MVCHQJfgo6W+aRQM1gXynvD5sSpQmmH9EvBURepxdQF1QGdr7wF7baMIx0ewGQDHd9aG
	 m/3l1nvgrOcuwi6QuaPrY2fE8WYlDxla1z+m2p2cs5HcozYfQiurrymw4Jlh/VCktxkmu
	 nqaJJevdPPbB13MzoGFefVCNTLyrdAo2Pj4ZRifglt/te08SEiH842ugU0loIvDQzRh7L
	 t4CRPkPmLRqKGuiaA4gea4RDhDxZ8howRVU6CMbuoLwXwpsxMKjfUTwlSX/0yhCQ2Ct2C
	 EDUmabGmB6BF6zgYUop++grNsTwJtj/dZCtVPQKT8kPKEr5+cFAuuwfFEmJmR5Z6Rbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317611;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7pdQOv1J/6bjijMMqlke8g0E/jpYgm0oXWBx67Ispvo=;
	b=jHo5vyo01yqSXa9RiCCZXaCFRGHe1Z5L1xIW4nkDB5DALovxMhxzyCA5x+svhyfLXn25
	 xvu7tVpwSum+Pg2k0r75SuHDqx+4U9B6qoAQ4hvyuwEtrG7Vjro3a4LfWVZJBrZygn4dP
	 ya7HYtyQuJ6cvXkRdl/qGZQVwUSgBacZt+BVimkrPloKBLPMjQFFbXfHwPk6xlmiHMeLO
	 yQL7d7b24xZWM5GtbHGmUtPNUEZY/uuhomREe1a1FaSEMFkwO+mVTa9QQcchtcOwpIobe
	 PDjeb14fGJ8Si+VllV9R2MXvMWUo5vvyoZyHAaFxfVGYnZoYgIyJOKRpfcOgx9+B2bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gug3hevn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 84388606A322;
	Thu,  3 Dec 2026 17:06:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gug3hevn
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 75DC51F00923;
	Thu,  3 Dec 2026 17:06:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317611;
	bh=7pdQOv1J/6bjijMMqlke8g0E/jpYgm0oXWBx67Ispvo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gug3hevnkN6kQlaVS96RdQvckliEo5WY7MgNIuTzx1KB3yB+rVlTbImzUjM10EbB6
	 7zgMvitzd8vHTIv5E1Pyw1tJRozgJ/9/GAbIZVjht/ab9hlzqvgcSLwpIyUfwV3XQp
	 oW3sONpakjucMiQ5jNRpbnJiImDRPeBy+2E6L183narz0RQJX6y3bO7cdWc8vFtLmS
	 MJTmvTOnCrkTsXOKZ1p0H4iK4N2P2VMShdUAyNNn5kc8iC6Tk0xxwTVtQk3HrSNZS4
	 0rfuPwQwJ/H2M8kole6k5inoxEnByfd3x5iU+ljNZqzXGgd4ZF7jdLVSnAzpG7zZ/+
	 g7xZOG6z7Ir8w==
Date: Thu, 3 Dec 2026 18:06:48 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: dongxuyang@eswincomputing.com
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	ben-linux@fluff.org, ben.dooks@codethink.co.uk, linux-pwm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, p.zabel@pengutronix.de, 
	daniel.lezcano@kernel.org, tglx@kernel.org, ningyu@eswincomputing.com, 
	linmin@eswincomputing.com, xuxiang@eswincomputing.com, wangguosheng@eswincomputing.com, 
	pinkesh.vaghela@einfochips.com
Subject: Re: [PATCH v14 0/5] Update designware pwm driver
Message-ID: <axGhJdm_G2F2m-7E@monoceros>
References: <20260730111425.1680-1-dongxuyang@eswincomputing.com>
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
	protocol="application/pgp-signature"; boundary="olcgk7ilalkzlalu"
Content-Disposition: inline
In-Reply-To: <20260730111425.1680-1-dongxuyang@eswincomputing.com>


--olcgk7ilalkzlalu
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v14 0/5] Update designware pwm driver
MIME-Version: 1.0

Hello,

On Thu, Jul 30, 2026 at 07:14:25PM +0800, dongxuyang@eswincomputing.com wrote:
> Xuyang Dong (5):
>   dt-bindings: pwm: dwc: Document optional resets property
>   dt-bindings: pwm: dwc: Add eswin compatible
>   pwm: dwc: add of/platform support
>   dt-bindings: timer: dwc: Update resets property items
>   clocksource: dw_apb_timer: Use reset array API to handle all resets

Patches 1-3 are related to PWM and patches 4 and 5 about clocksource.
Are these orthogonal sets, i.e. can patches 4 and 5 go via clocksource
independant of the first three patches; or is there a dependency?

Best regards
Uwe

--olcgk7ilalkzlalu
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsRoaQACgkQj4D7WH0S
/k6oWgf/f+3FMeHG+oFyQ2vAkRbQHK6rAhH31gaBFCLCRx16QUe1HiJ9Xmpcz7yi
3b4KIbImLE8VgkYamB1ZgBvXXmDkBsi/PlUPvYzYDAJZyae5Pq8ON1kY2NvUn7SJ
OIWEodRRWmXb48txT8XaeB/0TsHZRlxZCYBROBllV5BgCRg2+uZFSvJIGUXQn8xE
9ArxbQLEenQ+Ndqi6z94i3U9vIT6nbWcw2+Od4ZwAQHAn3ZC+gJvbF8O6cvX7E1O
xAFJSqEQ22wGoGqHuxcujkI3P5GHi8fmfbRTwtm9CdUEVIWg+v1OOlQ8iOJxyWYq
fHB3b1cJSCpu9PlLX37e7KG7Epl62w==
=PwnY
-----END PGP SIGNATURE-----

--olcgk7ilalkzlalu--
