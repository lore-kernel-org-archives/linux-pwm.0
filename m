Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429610;
	b=pr1zMq72ImqbRitYVx6414OjFqOw0ebySe1FJBewSwNQFQe6D1y0CFFQ0CuBF11zGfLt
	 uQwbKj6ii6/3rO3c8HBkK7UU30ptAbgwuhS0iHe/oq+v9oMwm4zwq+S2jW+g6otkBWQeY
	 MT4xX+etXEUEwgmoZudno9ph8qWJwoCjW43Xcif7DbSCocTWSs+++xHEIhNOpnphVc+la
	 m862XP/R6MlRf2guOq+dqn9f1chAVXgdCNmWMXQdfrPO2cfoHVTNjWhVtQ9yltXXNI9Zx
	 zOTyLMbDczEZxHDAwl0ICbmky/C8jByCb8Px/9kMczcPzvcVeufLKRofBHVBzo2i0Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429610;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=waqhONb1BJX/RXQy2xhrgxNnqpXis0dowYV6TJDVClc=;
	b=XyG3wfo8M8UZqhPRvKKWoPfqjFv3LAoQ3YXlLhci0BY8ZyfKJso9OFddhczq4UfF4h1i
	 qipb2VzVM8dBotlFOEKcUlyJOxuRh9R5VSIU/COyaIvtcbWbsJ+kIMlYCxa3E6QcRCNmj
	 xtCX1TNqYSrclNrd8MikdK93wgs0wi4Tz/DjMyq0dUhcH++VeT0CvW94yL+ocDy1SjRMt
	 Q4j2m4zykWWse2hVVh/KLBu01EB9N6TI2hGbOI4abxm01PQQxCsjUXX33uo8KxbWAU0Fs
	 SIPOO8js98rNueFjhFsBN69MWY3hlEh+GLuFmyp0PUEqeC+7n9IWyavvj55yLYIvElQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5RqyjXM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C235606A31D;
	Wed, 16 Dec 2026 14:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5RqyjXM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B4C31F00936;
	Wed, 16 Dec 2026 14:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429609;
	bh=waqhONb1BJX/RXQy2xhrgxNnqpXis0dowYV6TJDVClc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P5RqyjXMSEMkoKuI/Ni/8IGLID9rnlocTmfeKdijzeKv1HULgHljxb33lKX9oeJDo
	 z46JVqGg0s3WffExm6DHts0l/VUTVUCchOswwomrp2I8CNo5KenZOmgtIoqQAHgh/8
	 dfHtqSGc+QH/8NJRDh2qo7UyPXavtZ5VXAM1iAD22MbQ57LjrE8pN81MGl3BlIWS3L
	 raqZ1RSzOezNeSDOORXak/RQ8Y+U9mXCJ0zXqGZ5XODw5EYoVK08poe3puHQBKYs91
	 8K2TRj8FRXTPeaDJ4EmxyedEnAUOlw4j3B/uZ2epPyAcbqaNRd/w9GywIn/fiTevsi
	 iezAyjegemB9A==
Message-ID: <sashiko-outbox-273136@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pwm: imx27: Disable clocks if PWM registration fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minwoo Choi" <binast.c@proton.me>
Cc: =?utf-8?b?bGludXgtcHdtQHZnZXIua2VybmVsLm9yZw==?= <linux-pwm@vger.kernel.org>,
 =?utf-8?b?aW14QGxpc3RzLmxpbnV4LmRldg==?= <imx@lists.linux.dev>, Frank.Li@kernel.org
In-Reply-To: <N7vSC00efTO42cuCOxhJ8Org8kP55zLJW0d3uupwBeBp_mVIJ5Ag_geHxvUwcqnfEcyah_35h0j4REwR_0JbN_3bkAdInKmNwVN5g2zY98k=@proton.me>
References: <N7vSC00efTO42cuCOxhJ8Org8kP55zLJW0d3uupwBeBp_mVIJ5Ag_geHxvUwcqnfEcyah_35h0j4REwR_0JbN_3bkAdInKmNwVN5g2zY98k=@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 14:00:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pwm: imx27: stale pwmcr check on probe failure causes clock
  imbalance
--

commit 579f21c34824c0504c797cdb31a6f36b8db3d901
Author: Minwoo Choi <binast.c@proton.me>

pwm: imx27: Disable clocks if PWM registration fails

This commit checks the return value of devm_pwmchip_add() in
pwm_imx27_probe() and disables and unprepares the clocks on failure when
the PWM enable bit was set at probe time.

> diff --git a/drivers/pwm/pwm-imx27.c b/drivers/pwm/pwm-imx27.c
> index 7c1ad15008d28..9364f03188ee4 100644
> --- a/drivers/pwm/pwm-imx27.c
> +++ b/drivers/pwm/pwm-imx27.c
> @@ -421,7 +421,11 @@ static int pwm_imx27_probe(struct platform_device *p=
dev)
>  	if (!(pwmcr & MX3_PWMCR_EN))
>  		clk_bulk_disable_unprepare(imx->clks_cnt, imx->clks);
> =20
> -	return devm_pwmchip_add(&pdev->dev, chip);
> +	ret =3D devm_pwmchip_add(&pdev->dev, chip);
> +	if (ret && (pwmcr & MX3_PWMCR_EN))
> +		clk_bulk_disable_unprepare(imx->clks_cnt, imx->clks);

[Severity: Medium]
Can testing the stale pwmcr value here underflow the clock reference counts
when devm_pwmchip_add() fails?

__devm_pwmchip_add() publishes the chip via __pwmchip_add() before calling
devm_add_action_or_reset(), which allocates a devres entry with GFP_KERNEL.
During that window, a concurrent consumer (such as sysfs or a deferred DT
consumer) can request the PWM and disable it in pwm_imx27_apply():

CPU0                                    CPU1
pwm_imx27_probe()
  pwmcr =3D readl(...)  /* EN set */
  devm_pwmchip_add()
    __pwmchip_add()  /* chip live */
                                        pwm_apply_might_sleep()
                                          pwm_imx27_apply()
                                            clk_bulk_disable_unprepare()
    devm_add_action_or_reset()
      __devm_add_action()  /* -ENOMEM */
      pwmchip_remove()
  if (ret && (pwmcr & MX3_PWMCR_EN))
    clk_bulk_disable_unprepare()  <-- underflows clock counts

The second clk_bulk_disable_unprepare() underflows the prepare and enable
counts, triggering clk core warnings and potentially gating shared clocks.

Conversely, if MX3_PWMCR_EN was initially clear and a consumer enables the
PWM during that window, the stale check skips disabling the clocks and
leaks the clock references.

Tracking the live clock-held state in struct pwm_imx27_chip (updated in
probe and pwm_imx27_apply()) and checking it on error would avoid relying
on the pre-registration pwmcr snapshot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/N7vSC00efTO42cuCOxh=
J8Org8kP55zLJW0d3uupwBeBp_mVIJ5Ag_geHxvUwcqnfEcyah_35h0j4REwR_0JbN_3bkAdInK=
mNwVN5g2zY98k=3D@proton.me?part=3D1
