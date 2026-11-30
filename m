Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052467;
	b=K1UAw2+sIMnLCPiX14I7c6zxMSjPOzxJXvbt4S9qc761/4u8pPFCn4glHh/bUcEwoIzl
	 Ua7GXIoH5aPN5xdv9+Hrjk7xgQY0ejzZELE2JiM4WGIviQaG8Vw8oaeswMqQ0mVYaBCf5
	 HK6xY3dlSvL+LsRpLwi8v+p8QRpbiPm1s0DxoVTO5pFiK1K+9mwVDCq5IH3AQV6y0negB
	 Kt0dOHe5BQjiTdCLHYfJG3ODFs/+A3tbKLQrxa+KkqpJKmYO9knvdBtoUx263XxHqzQ99
	 hiHFaGBqDE8EzO1UhJL9zzDrbgURZMHkhVH+0US0ppX4RCDwDus80z9iI2VqBNEn2aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052467;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4WLRD42cfYFnUFvqJJ7lm9ViepWlQEu7PmDHs9Y60YQ=;
	b=cTPVyWqzFXovEXYjfTPcAOhxmSm9IPGwV+KI3zIr5ZVrZwB1Fihs8ZV3TJfmSOxSsqGF
	 SrLthKDwkGF+IYylQwyUQRXGZTdpD/nX7rBrzUsMx/P7oxGUnU2hwwQv4dD7hnw2Fz5Y8
	 zWcfYsylgFWntGtr7rj6da7wgW9+a/tFjoYhFizx3AsPGmQsmthzO9bSgFjEO7vIdNjKk
	 NPRe7ht24EFO7A4TNIBYJJRKhE6PFpNeRFnVAA4PM5AkViwGYtro/yEHlkjXLWNw1sVOr
	 43QOeJkI508nDoeswNSEUmvOIbDknNH/EBEVQ0ew9DSR9oBwrBl6eVzKLty/xJQUdag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQkm5Mr+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 88511606A31C
	for <linux-pwm@vger.kernel.org>; Mon, 30 Nov 2026 15:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQkm5Mr+
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 828341F0089B;
	Mon, 30 Nov 2026 15:27:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052467;
	bh=4WLRD42cfYFnUFvqJJ7lm9ViepWlQEu7PmDHs9Y60YQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CQkm5Mr+tYCdZSf6fILORkbR5wpUDS5oKo7UGPFEiM/MlsDKAiZ49PMWhMhdiREA2
	 DVP18y048+VTQIPM4vrGvkNqoYIfXJiKysjf50peNQzbGbAECSNuUWfaEAJir92KpJ
	 lJoERx9D5JbgWoVebx3zPzppvGZswxeqRfEJh9DUhQxJVRAN6bffoI7PwNEArq8s0J
	 cwMVq06Ke297QLwuhawN7KgC2rWdRg5hXJk/EJurc6LwiMiI2UDhf11EVTRz5FgGJN
	 qB4A4zKF/xiL4nTel/tvBi2E8eYWlhI+U/NRECl5DgnxZwOg9uty75Ovk1q70lxpn4
	 2N7Mkn0WpA2fQ==
Date: Mon, 30 Nov 2026 16:27:44 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Joshua Crofts <crofts@kernel.org>
Cc: linux-pwm@vger.kernel.org
Subject: Re: [PATCH] pwm: img: remove redundant
 pm_runtime_dont_use_autosuspend() call
Message-ID: <aw2VjdPbyrQjlt2z@monoceros>
References: <20261130-pwm-dont-use-autosuspend-removal-v1-1-aea536a0a3f5@kernel.org>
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
	protocol="application/pgp-signature"; boundary="a7wvsboafc2tsdza"
Content-Disposition: inline
In-Reply-To: <20261130-pwm-dont-use-autosuspend-removal-v1-1-aea536a0a3f5@kernel.org>


--a7wvsboafc2tsdza
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] pwm: img: remove redundant
 pm_runtime_dont_use_autosuspend() call
MIME-Version: 1.0

Hello Joshua,

On Mon, Nov 30, 2026 at 02:49:44PM +0100, Joshua Crofts wrote:
> Since commit d1706f9da9f4 ("PM: runtime: call pm_runtime_dont_use_autosus=
pend() on reinit()"),
> driver core is now responsible for undoing any pm_runtime_use_autosuspend=
()
> calls on driver exit.
>=20
> Remove the redundant function call.
>=20
> Signed-off-by: Joshua Crofts <crofts@kernel.org>
> ---
>  drivers/pwm/pwm-img.c | 1 -
>  1 file changed, 1 deletion(-)
>=20
> diff --git a/drivers/pwm/pwm-img.c b/drivers/pwm/pwm-img.c
> index 91e0b19f0c08..34e6d68b1d0d 100644
> --- a/drivers/pwm/pwm-img.c
> +++ b/drivers/pwm/pwm-img.c
> @@ -330,7 +330,6 @@ static int img_pwm_probe(struct platform_device *pdev)
>  		img_pwm_runtime_suspend(&pdev->dev);
>  err_pm_disable:
>  	pm_runtime_disable(&pdev->dev);
> -	pm_runtime_dont_use_autosuspend(&pdev->dev);
>  	return ret;
>  }

Looks fine. I line-wrapped the commit log, did $Subject ~=3D s/r/R/ and
applied to

https://git.kernel.org/pub/scm/linux/kernel/git/ukleinek/linux.git pwm/for-=
next

Thanks for following up on my note,
Uwe

--a7wvsboafc2tsdza
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNle4ACgkQj4D7WH0S
/k4rowgArc8faEsadDv12BiHd+qNXw1LBKFSTVrSgS7+GPjFsBJPZpRsw4IMQevF
YQWlUylmYtbXgmUPsrycjpEgpZmyB9mt4g7Bmux0m1iNuOUbNPWmhRKXJMPiAVo2
GicFxPW+nAuZw9I396mnMYBvLTS92BqYTlJBr/nSTYOwxe0SToKDHtzGkViGn6Et
HasRrAUHZhenUIWJmRjx2Z6EIE7B+Ep+T8McVUfN+IEjH70XevqOCTiAm/NBS+8d
69vUsR0E7WmWr9xUj88NTP4aoURBpZs98Vuz6MJ+T0QXrLy2vx1+FLJpPxSgDZjQ
zzfMJhoJsGsqAWfMid2YnJcD/B84Pw==
=eJ45
-----END PGP SIGNATURE-----

--a7wvsboafc2tsdza--
