Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423000;
	b=fv6sZBI9nIxHUzFrzkei5d9SKVMTQ0tKdNpx6dvgQOs8Aj/XaG53Nz2PMxWa5SvHQQYa
	 LMrDrBgYHF0CE2QdV516QPxbp33Ma5/jwit0JQ2btDsVi9XDi7LxdkT6lIfCHVD4HB9Ep
	 S5ji3PuY+Y8LISwl/msxt2lFiZxPlbN9Dm53A+1uCfd2fmRIzJEixvKZZiBNH4f38k06j
	 4do9BqgvS9ttq5a7fGIzppxa0qfpiLzz34Zria/NAj+LSgwk4TkYXw50B1Vj6DUkb/lya
	 DCHY9ow1I/C/huRYs0XKpWU7EolXyuhkTwxlZH9bNEMhW3LLwHraR8y/HJJ9nTnXm1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423000;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ue/skeoZDIrhVBLqi//9kM1gd4FgxB4KUMTGPGyCScI=;
	b=I72yVfF9P0H+lCoubmb2qR+EMOvoK4HWlx8t8AdUx+fg9mwQpRjz02Nh6Jwwb7MgXtF5
	 NC+1qDfrEdzSQDx6Pg3B/buRwz3TFq/Z6qCV9niP0oa2K81gFJJAeCSkIqj8kOH/3Z7VH
	 e4nF/a98bkXR9nNVJ6t/xF73q807ga9FuQkpP5P1PQUi7UOQ6wo/2ugDD86iw13fj/3LK
	 7i0CBKssSbrOeqmphiva1jogQAZK4b3q8DdHGQBKHD5SLIf71FpaVipZQ4ad4RzdyLnAS
	 46NyzkNXW3E1M+HUCZFk+LDitaDlVwE+YS++CcIB4hvOjkhuDD4/rNb6/YvhZu0beQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGZmUeM6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD986606A322;
	Wed, 16 Dec 2026 12:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGZmUeM6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D40F81F00936;
	Wed, 16 Dec 2026 12:09:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423000;
	bh=ue/skeoZDIrhVBLqi//9kM1gd4FgxB4KUMTGPGyCScI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IGZmUeM6UIETr5r4aN2GR+e9WOfBNEN3CdcMMhUeTNbe/yN+TR9I9wR6VY8brkjrf
	 JzA4Xhb60S7sA4unDWf8tFq3nNXyEt8f7k5KSCZ9zZMZ+uROQiqoDb8EAtJqGhsh0Y
	 4AVOUumtLLzXyPjZydxhHlg2y0M5ZM0FKo4rF4A42DQwD1cCUrfoSQ6L6iQ9/JD9XJ
	 PeCUZvTmA4pux9ojCZsNNAdjqRgtQjtdI22w6jzzO18TK+ToZtWprxrHbvTQ/lhXRB
	 BUx8EXNc+3CDSCH3PV9l1xLyVl5ivwJyMw9oArjQcvw5byO0ip+2dMw010+t5+Ap/R
	 4BQUg0ciQV70g==
Date: Wed, 16 Dec 2026 13:09:58 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, 
	"shenwei.wang@nxp.com" <shenwei.wang@nxp.com>, Andrew Bresticker <abrestic@chromium.org>, 
	Andrew Davis <afd@ti.com>, Ezequiel Garcia <ezequiel.garcia@imgtec.com>, 
	Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Grant Erickson <marathon96@gmail.com>, imx@lists.linux.dev, Joachim Eastwood <manabian@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-pwm@vger.kernel.org, Lokesh Vutla <lokeshvutla@ti.com>, 
	Naidu Tellapati <naidu.tellapati@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	NeilBrown <neil@brown.name>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, Sai Masarapu <Sai.Masarapu@imgtec.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Shawn Guo <shawn.guo@linaro.org>, 
	Thierry Reding <thierry.reding@gmail.com>, Vladimir Zapolskiy <vladimir_zapolskiy@mentor.com>, 
	Xiubo Li <Li.Xiubo@freescale.com>
Subject: Re: [RESEND v2 0/5] pwm: Fix various bugs reported by Sashiko
Message-ID: <ayJ_Nt2-GykWCyDI@monoceros>
References: <20261210201114.3564859-1-lee@kernel.org>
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
	protocol="application/pgp-signature"; boundary="oczp32gs6itxbfzb"
Content-Disposition: inline
In-Reply-To: <20261210201114.3564859-1-lee@kernel.org>


--oczp32gs6itxbfzb
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [RESEND v2 0/5] pwm: Fix various bugs reported by Sashiko
MIME-Version: 1.0

Hello,

On Thu, Dec 10, 2026 at 08:10:42PM +0000, Lee Jones wrote:
> Lee Jones (5):
>   pwm: mxs: Return early when disabling and fix error-path clock leak
>   pwm: fsl-ftm: Enable ipg_clk around regcache_sync() during resume
>   pwm: omap-dmtimer: Propagate get_pwm_status() errors in apply()
>   pwm: tiehrpwm: Enable runtime PM before registering PWM chip
>   pwm: img: Unregister PWM chip before disabling runtime PM and clocks

Applied patches #1-#4. #5 has feedback by Sashiko which (I think)
contains a valid concern. As noted separately I dropped the stable tag
on two of the patches, please disagree in reply to there if applicable.

Thanks
Uwe

--oczp32gs6itxbfzb
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsif5MACgkQj4D7WH0S
/k6LAQf+N+tOi+iV/bVr5d+Q3pdB83jxQNPCD4hfWt/ydzfCFfp4W6CIXGcmHxfR
J12j1q90gMiWNZwAG+vdoFpbT0Ls05SBj9GWhPkszx72U8x4kPdibVHbSs9StSIw
ltAILUJeE9Bf5U1ZWnEQSv83QLktdlwkSxLATRxwqzIlarYU0zxrIDuP/JoyL1EB
2DOxyq3btWcFHu+nuFwW1HAR9AsgEypmOwcG0eEE9xq8HuiCfPP7jdBxNUjcmzNh
5XkaL4yPbIE77E1TSz/iwxmxC8PR+1CulvCj8PgFIQNklcE6eYQkIJXZzByDGM0O
5h/wRphiSGl+sXtQW0YGsTEoumCT4Q==
=RwPJ
-----END PGP SIGNATURE-----

--oczp32gs6itxbfzb--
