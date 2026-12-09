Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814596;
	b=cVnvIHJh+rICyQl4iAgz4xZzwP6tLYJ5g3rsOktk0Y/6jHkm55us3izT79CNh0C6u9XI
	 io4TI7b/Za2WGPDLglF69ZQJzz4ktLlVUD5G78IbKduhPqpLq0n5orG2EBmgnUIhwOcel
	 //48mtaNQi/ZWizn+bAMt6VWQwgSymoP+a/Ki0GSJt9JkxFZ2zUi1axm0e+fXb/M/c/82
	 SEEaE9Xtvjoksy4GjasE+8Phuds4/3b3sZ5DiFlBcR3D17ZezhCqNrmc4VYYsyP1tH1OX
	 3yNxdv7b9hympbJPKsCswlX1a3sic6za41T4gyxgrX9LlzGp+peLFJADD9PEWGXZrKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814596;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dDKKJGQUXCRPcv5+5NX+1CN+VSBliNekM/4FXnl29tM=;
	b=HjJdBLb2jhpJHqW1Itn2Pf5jSE6aZYfClN0lhx1x9VJTp1HoM9GTHoNKQ/L6XDxjKo6h
	 PvgFb9hvo0JeAsrumAhSFo3IAToxjhXI2bkpA0rCJYDiij6mUd5+XZ6Xngyll7Hk6EjG1
	 Z7yyQL8lxAIWXXctowtHn6Ipt3AkQwyw5nUWnb7JLn1LYYfS8yTGg7gzvs+mhfVMMDC0z
	 UE+Eu705FDnm/uAIJZLbq2JxcQG1QQPaPnELBw4WHoYdIy2B8i4xiu9GJYN17uQs0oNQQ
	 +ylogh5uNNz4Y1scQ+xTnkMje04ls8l/k6+PPJGC7teZIXHleUbNmOnc2irSMkdg8fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goOUiMHl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7638D606A31D;
	Wed,  9 Dec 2026 11:09:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goOUiMHl
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9EC441F0092B;
	Wed,  9 Dec 2026 11:09:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796814596;
	bh=dDKKJGQUXCRPcv5+5NX+1CN+VSBliNekM/4FXnl29tM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=goOUiMHlvbtRhSDBxnKA3j4s4E3jaj3sHWwt0xFRwDMgUgJtTH5DFrJ2/FkHxXLm3
	 1d4L0GO08TkgIq5GaoJFHj3Lz2llz/VYxY/N0eKsaA9kZxuYcdsJRAexTwpRI22tPN
	 IIt+sg0dXTCVFLfNGTtj9Lca7yFtpcSSUOsB1UswO92rlnpiw8fW/gcQ5pN+/lHAwk
	 5jDO8+jAcYe0s3vAF5b0CDOE0eb53HnLSAqs2sPeQY1tlRLB+/Xbm1ESpKO+ygz1rB
	 eOIldzGdJcoaHyCLbWFyDd/NS/nsFtrAx8CQgFX+a3BRRWoy450yzH4JxL512neR/z
	 EUYdgiKLNT5nw==
Date: Wed, 9 Dec 2026 12:09:53 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: shao.mingyin@zte.com.cn
Cc: linux-pwm@vger.kernel.org, laurent.pinchart@ideasonboard.com, 
	heiko@sntech.de, ben.dooks@codethink.co.uk, benjamin.larsson@genexis.eu, 
	nuno.sa@analog.com, xiaoning.wang@nxp.com, linux-kernel@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH 1/5] pwm: dwc: Fix 32 bit overflow when computing
 duty/period in get_state
Message-ID: <axkv2KNlonRYKMKc@monoceros>
References: <20261107000724697MsR-XmE4V-ADPPMr3wGom@zte.com.cn>
 <20261107000730284ca-NSVCXNk7DyJtBYi6sH@zte.com.cn>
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
	protocol="application/pgp-signature"; boundary="eyjmo7ido2dkyk24"
Content-Disposition: inline
In-Reply-To: <20261107000730284ca-NSVCXNk7DyJtBYi6sH@zte.com.cn>


--eyjmo7ido2dkyk24
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 1/5] pwm: dwc: Fix 32 bit overflow when computing
 duty/period in get_state
MIME-Version: 1.0

Hello,

On Sat, Nov 07, 2026 at 12:07:30AM +0800, shao.mingyin@zte.com.cn wrote:
> From: Shao Mingyin <shao.mingyin@zte.com.cn>
>=20
> dwc_pwm_get_state() computes duty and period with
> "duty =3D (ld + 1) * dwc->clk_ns".  ld and ld2 are u32 and dwc->clk_ns is
> an unsigned int, so the multiplication is carried out in 32 bit and wraps
> modulo 2^32 before the (already truncated) result is assigned to the u64
> duty/period variables.  For load counts above ~2^32 / clk_ns the reported
> duty cycle and period are wrong.
>=20
> Cast the load counts to u64 before multiplying.
>=20
> Fixes: 4aff152d14c14 ("pwm: dwc: add PWM bit unset in get_state call")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
> ---
>=20
> diff --git a/drivers/pwm/pwm-dwc-core.c b/drivers/pwm/pwm-dwc-core.c
> index 6dabec93a3c6..104393c499f0 100644
> --- a/drivers/pwm/pwm-dwc-core.c
> +++ b/drivers/pwm/pwm-dwc-core.c
> @@ -137,11 +137,11 @@ static int dwc_pwm_get_state(struct pwm_chip *chip,=
 struct pwm_device *pwm,
>  	 * based on the timer load-count only.
>  	 */
>  	if (ctrl & DWC_TIM_CTRL_PWM) {
> -		duty =3D (ld + 1) * dwc->clk_ns;
> -		period =3D (ld2 + 1)  * dwc->clk_ns;
> +		duty =3D ((u64)ld + 1) * dwc->clk_ns;
> +		period =3D ((u64)ld2 + 1)  * dwc->clk_ns;

I dropped the double space here and applied it to

https://git.kernel.org/pub/scm/linux/kernel/git/ukleinek/linux.git pwm/for-=
next

Thanks
Uwe

--eyjmo7ido2dkyk24
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsZNv8ACgkQj4D7WH0S
/k574AgAnrpNZ0szjBu0h8FG/m3u+i21kb8cDJkMwow7jVBTjLj2YU1qxV5C0RCy
CsAju1QjpO1yVFA7Ic0SrppOVcm6leIZIw1ea6CzADz381oSZPKSgAiVhgvc5/kj
l7b7gFmpCLp0MgWWYR/AlTaSAISEyQ7oHPrSwvA3ZC9UZHu5SN8YHxVCTV1Ln5P5
7u5WBMRHm59/g76X/mJdD6/IVU21V2eEdI0wCj4R7T3KMq/UzwKTXcHORwScaS1b
2fxzO7Ik8nyrveYA+BPgfXtaAAcFm5SjUIjGirUpE6LIygfdehQ6g2zyPZuGUiqx
vZjELjy8DKPzvhOtMlO7+e77SQkwnA==
=hQ2N
-----END PGP SIGNATURE-----

--eyjmo7ido2dkyk24--
