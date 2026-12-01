Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148618;
	b=pLoJfhfjmodyBUYrv2/RInPnT6fBpLF3x23TZoZCzeqQcu7DXZOOZEIxqnxkV6Oph7XA
	 Nfmo5v9p0hjp8591xrSyaSiO3DN2aOzetXZx/hvhtk/cRPTxmyPToMh7Kvb+YYYgpV0By
	 hN7NTjtP8xK/w+DUm5gld2vZnN1E3EhReHNMD80eMfYscteaxcVJWL8OLr8kGmV2GJKPQ
	 wkYh/cPT+NdnPK42eZgXhHHF77Z//vcnhlSPwXIK0zb5h9dYkcauE0jiRnAl8pC36n50f
	 T+m28bDZlV6VldO+16+LXYwRrIs73dj3UVJ0D/EBVLEBkqa4DUMORaEZawTrdarv15A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148618;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uZVjnks1L4XvjCMwoghLy9VOOlB5OQBnbhh2X18WP+w=;
	b=a9VeIDC1enE94n1SY7E7fklp4aLGheA3Dgl5fwvSuInA+lhhGCLtYfxeV1k3TDWDOkWY
	 2r0LtwOQ0G8jyq3+2TR+Wg+xcjUTQxGcxDzN6Cc7xwaUOHOhUuYcXvgVHGzgj/GOnQITW
	 ueFbH8UCwPACGJ7/DEFA4KG4M5/BRbqWuixUlialC1XkSDHrs6to1xMCzyf3+hv4fK3Fl
	 LiNOZEXl0DLukqanknrQBDpXO8Ga1RQmsdDPLE9zs4USWFCaxqcT0U2QUjDpyiqbkUxii
	 QpuZe+KN2hBo6N+sNLbZ//v7dbIiTZQLUjbYFVBHbHxx79d9NbvzV2Bg7t9Ja/VSB9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5sNib8l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 52337606A31A;
	Tue,  1 Dec 2026 18:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5sNib8l
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A06291F000C1;
	Tue,  1 Dec 2026 18:10:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796148618;
	bh=uZVjnks1L4XvjCMwoghLy9VOOlB5OQBnbhh2X18WP+w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=a5sNib8ldHs1C5mhzSDMncRV2DkQ6brBaaU3a7D/ZgQyKhhDfPGML2AVHUJKpISAy
	 IRny9LpKoF4t4wq/q1BSgKdxV0ATdpJCeIKKm5qKg58uZBbdxx8zOeKI4x1jtC5J5z
	 Y1/MqDfwFRZR2g8SAqM+nDYL/USDi1wQYFmW59/6amwqs9MbsQUHY6eiI5UUF6vw6y
	 B2akvmRsLzntKE6sEZdl40ZWTnmqtagJpRe67bgEDbZ5U/78sfFPoreTdb+HfqbLbb
	 XOLKZjtu8s8qi9bcbPG8HcRN0BOQCKMhrwFzlukSyNxYmtguVjp/W0X8W401GoFhIx
	 4PoJLfYzmLq4Q==
Date: Tue, 1 Dec 2026 19:10:15 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: Thierry Reding <thierry.reding@kernel.org>, 
	Jonathan Hunter <jonathanh@nvidia.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	linux-pwm@vger.kernel.org, linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] pwm: tegra: check reset deassertion status
Message-ID: <aw8MmRB6WGxC8e3i@monoceros>
References: <20261014032027.9508-1-hppiscas@163.com>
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
	protocol="application/pgp-signature"; boundary="t67l23j6rr6boqsg"
Content-Disposition: inline
In-Reply-To: <20261014032027.9508-1-hppiscas@163.com>


--t67l23j6rr6boqsg
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2] pwm: tegra: check reset deassertion status
MIME-Version: 1.0

Hello,

On Wed, Oct 14, 2026 at 11:20:27AM +0800, Pengpeng Hou wrote:
> diff --git a/drivers/pwm/pwm-tegra.c b/drivers/pwm/pwm-tegra.c
> index 5cdbe120ba2d8dafd81ea5520f1a637827d8eecf..d9fa16a7b31f43bd9d75474f8=
51899956159d836 100644
> --- a/drivers/pwm/pwm-tegra.c
> +++ b/drivers/pwm/pwm-tegra.c
> @@ -379,7 +379,9 @@ static int tegra_pwm_probe(struct platform_device *pd=
ev)
>  		goto put_pm;
>  	}
> =20
> -	reset_control_deassert(pc->rst);
> +	ret =3D reset_control_deassert(pc->rst);
> +	if (ret)
> +		goto put_pm;
> =20
>  	chip->ops =3D &tegra_pwm_ops;

reset_control_deassert() doesn't emit an error message on failure, so a
dev_err_probe() is deserved here.

(The driver doesn't use dev_err_probe() yet, but this is addressed in
https://lore.kernel.org/linux-pwm/280e3b3af15fc6d5a9531639f9114ad79e2033c8.=
1796147495.git.u.kleine-koenig@baylibre.com/.)

Best regards
Uwe

--t67l23j6rr6boqsg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsPDYQACgkQj4D7WH0S
/k4+Ywf/bqty9zBz+eTCWe+aRzUi4XZb5Z4tlBHb6T4vdgspMihAK/08yZ6H1gRr
s/uDsPqhrTqGggwGxu8xCbE4+zc7I0jtnP3+zFTfqcmHo4Le/lHEw/GJ8gflqnaP
ARs5r61qP8SI3TLajZXG6MBs5GXyZPgiaaTFcNd9E2PY+8LCVRMcbkmpYMpDfO30
1KF3bXO71DdG7vxUHvKLUeiVh1RNbrMqHeittZOxyo8gKSw4gBLOibyoQXyVpiQ6
ssyIYzXpvKPlH3h/jQKWKElpnh0rOTx1KCKtNIN2sha9XFWph2oz1/0Clq/FKdKh
veF58JxvFIwMDkXZ0u+NZ664t2EVWA==
=eLDl
-----END PGP SIGNATURE-----

--t67l23j6rr6boqsg--
