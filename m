Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934125;
	b=o3LpN0eX6YR7mD3NOq6UIztrBBJDSSBT3nKnDwhHZ/S0R+2l35U9r05iWMR5AuPup+DU
	 1QixOmkupfQhGG95GqaCWtNsoVlniRHxq7CzhEUSPUkRUKoD3XSsjSxMnlXyGZSbciZmo
	 XX44ZfSrMfGC/dTHjohOApcYZi1v3FftUqXm2U2cbnX5cX+kJmkRurAlByNetmZ/HrDQf
	 MKOdnxBDJMoljTci4/kpNaGNpx+jeZrVXkpX+3xeQ6yFmITvnhRkJAOjk3vcDIDP6lJft
	 Vs9WSVyuLRBGOIALXQ7Gnsyy125wI97GjR0qJqT4wpA9zRQu5Ktat/XPm1UcVKit6mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934125;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qsIw4dewQ7DVJhhaixJ24gJSReb5VjMHFo4chhwLWVc=;
	b=s4uAdgpqYHOjh8y+R3tJLPX/KaSxwHxJSIL8xfAMVAtDlPxs4kz4rc896iIyYKKk+mLW
	 Zv8BxE+prxVTwCbfSrB5sC8Uel3n/eTLJmU1qjTN3J3vxkyf0hACcknGBkp7dJLisk3Po
	 yOzv/n174BaxjhkF5gogW0klykS8DQScbP4gfpg7pOQ+I6ABk42NHsHJiRaZLXwvxikj/
	 /pYdBoo9eyiRKOaPn8mEcKO7Tmlg9yeCzIPBQeSGCNciCGJvPQLGOD6mFUdTkvweA/DcB
	 4tYunENaEW6iRfLiCffaGX06rteufLznsWfll6/89rOLKSHbkDiLeI1lUK1d2v8wI6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R5X7jxg6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19416606A31D
	for <linux-pwm@vger.kernel.org>; Thu, 10 Dec 2026 20:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R5X7jxg6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90B921F00936;
	Thu, 10 Dec 2026 20:22:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934124;
	bh=qsIw4dewQ7DVJhhaixJ24gJSReb5VjMHFo4chhwLWVc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=R5X7jxg6z2mhBFGWHAg9e/zsvafHRnFKXavYNvcNlGH+R/0dOTYECZmnmh3eEcfmJ
	 GBwTlxbUFJBsoCpTw6Co5Y2x9Z92Ylay+90bK+Xa7cOCZkO22TD06EOyM5zSuov1VS
	 W39Vx5c2J5159YhMyeIjKc7eKyk6jVYWB21CMd+FK3rKmiCZMiit6sF/VCQ833vQxc
	 zIwr6qSrUNZlyLqIWY812spw0mK6cW9F0lTVJ1p5s12ofrHFnmR2FlWU68midN4LgF
	 bwyd93d7/0VGZuiYmsYtULiuDKBc5zlpp2mtG6XQACg3Qo2qy7BdwD+WWd+LImJa1T
	 yWyTHBVJ1ir2A==
Message-ID: <sashiko-outbox-262004@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RESEND v2 5/5] pwm: img: Unregister PWM chip before disabling
 runtime PM and clocks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-pwm@vger.kernel.org
In-Reply-To: <20261210201114.3564859-6-lee@kernel.org>
References: <20261210201114.3564859-1-lee@kernel.org>
 <20261210201114.3564859-6-lee@kernel.org>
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
Date: Thu, 10 Dec 2026 20:22:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pwm: img: redundant pm_runtime_dont_use_autosuspend() in
  img_pwm_remove()
--

commit 3a995cad25266ee9b63ddeb4b2d1246aeccd5cdf
Author: Lee Jones <lee@kernel.org>

pwm: img: Unregister PWM chip before disabling runtime PM and clocks

This commit moves pwmchip_remove() before runtime PM teardown and clock
gating in img_pwm_remove(), and adds a call to
pm_runtime_dont_use_autosuspend().

> diff --git a/drivers/pwm/pwm-img.c b/drivers/pwm/pwm-img.c
> index 34e6d68b1d0d2..e27155de6cfaf 100644
> --- a/drivers/pwm/pwm-img.c
> +++ b/drivers/pwm/pwm-img.c
> @@ -337,11 +337,12 @@ static void img_pwm_remove(struct platform_device *=
pdev)
>  {
>  	struct pwm_chip *chip =3D platform_get_drvdata(pdev);
> =20
> +	pwmchip_remove(chip);
> +
>  	pm_runtime_disable(&pdev->dev);
> +	pm_runtime_dont_use_autosuspend(&pdev->dev);

[Severity: Low]
Is this pm_runtime_dont_use_autosuspend() call needed here?

Since commit d1706f9da9f4 ("PM: runtime: call
pm_runtime_dont_use_autosuspend() on reinit()"), the driver core already
clears autosuspend during unbind via device_unbind_cleanup() ->
pm_runtime_reinit().

Commit 19b353d02d66 ("pwm: img: Remove redundant
pm_runtime_dont_use_autosuspend() call") also removed the matching call from
img_pwm_probe(), so adding it in img_pwm_remove() duplicates driver core
teardown and leaves probe and remove cleanup inconsistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210201114.3564=
859-1-lee@kernel.org?part=3D5
