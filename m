Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524342;
	b=LiC1baQvbFutRMUowJMPnW8KSOsIjFLuzeRhEwF4A9KU9l74jZrOOpqbRpk72/z2gOzo
	 PmXNJwAH+nAUngC9ZozE4tN6/xaoiX6C+4VyeeLF5+N29aoslzzzh5MPu72Yk7A4uAnGt
	 C/XwhL2eToUKq65zV6kcYrnsoAR/dDry769q5zTkMM10afhCNbQ58S2CWXGI/7q1hptaP
	 MHAW7kcxE4rmjFDkBo1ksnYCR2eAYZ1pjNPwb5rJ09ijCb4awx5+70TOyYI3qzA2FZyu1
	 iZ9mrIGT7JgRlt7cH8v4cmPBELIBZ3UJzBZVj0EBTlEtq+6DkIRBIfZau5EB9bbRO8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524342;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Vei+FeYW+/YwxUEa7n2qSJzpwvY954ex64orMj8oMrc=;
	b=tXIoST+sciJkWcCjpyD3T9koP9zrCZd5Xox+hh6VL/GDFxFdZ+P3QwO+KA+VmPcF0m3B
	 5+SdVwRotTdkZwZhRPPPEnIEdzO0Pn/or0oWz2BSzTCYqEydgjqcZQo2JGX2c/wyvdUqI
	 nSxLmCR573rzz6VBBAQLFgZ9+07/vIvLgUo3CmCM/m2xKXg/p8gUFyk/2uAev/kTpBXZv
	 etH8aN40rjyDPhezF1Ea7NIAn3aSLSaEoQKk5wBMoC7KcQ8xAgS8Uau6tJ1hK3cfu6t7e
	 I9+M5xfakHossXIHLuJn3iZRMQ1f4So5V7uEiSgVJmFaJaI5Sl21NzNLGOx9SNcO6ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJtnkmPu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C05E606A31F
	for <linux-pwm@vger.kernel.org>; Tue, 29 Dec 2026 06:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJtnkmPu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 467C81F000D9;
	Tue, 29 Dec 2026 06:05:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798524342;
	bh=Vei+FeYW+/YwxUEa7n2qSJzpwvY954ex64orMj8oMrc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cJtnkmPubc5KawdKret7IKGYMI+LNQRhwJ0pk1d0HIa0r+cf4dzC6LN2udXcE62Hm
	 WI5q4zg4bj0fW7ChrMpRo+aDvekOqbeCHvLRNrU5jz2NIqcutTH4U8vDTFI+TaLvyT
	 8rAtDKG16+mLQf+KDc4puRdXz6atifqcBmy/aYN16jBqRH2yIlZu8YvcvToz1RpnH4
	 pNOxjM9gE+MMyqnNeH8oATcNxiW399h00aVVjfj9lHvjOwy9o8HmCgX+DYbwvQvY9U
	 MTd/0LsiW9bzFgHFLJrGq5K23AGhVzAaQP+utOTirCzovm1rMsoAQDZqUpFfr5fnaZ
	 SZbLdu3cLbrGw==
Message-ID: <sashiko-outbox-291191@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pwm: sti: disable clocks on enable error paths
Reply-To: sashiko-reviews@lists.linux.dev
To: zhangjiaqi <zhangjiaqi@kaihong.com>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261229055839.3417715-1-zhangjiaqi@kaihong.com>
References: <20261229055839.3417715-1-zhangjiaqi@kaihong.com>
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
Date: Tue, 29 Dec 2026 06:05:41 +0000

> From: Zhang Jiaqi <zhangjiaqi@kaihong.com>
>=20
> sti_pwm_config() enables pwm_clk before enabling cpt_clk. If the
> second clk_enable() fails, the function returns without disabling
> pwm_clk and leaks a clock enable reference.
>=20
> sti_pwm_enable() has two similar leaks. If clk_enable(cpt_clk)
> fails after pwm_clk was enabled, pwm_clk stays on. If both clocks
> are enabled and regmap_field_write() of the output enable bit
> fails, the function returns without incrementing en_count, so
> sti_pwm_disable() never runs and both clocks remain enabled.
>=20
> Disable each clock that was successfully enabled on these error
> paths so the enable counts stay balanced.
>=20
> Fixes: 378fe115d19d ("pwm: sti: Add new driver for ST's PWM IP")
> Fixes: d66a928dc08f ("pwm: sti: Supply PWM Capture clock handling")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhang Jiaqi <zhangjiaqi@kaihong.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229055839.3417=
715-1-zhangjiaqi@kaihong.com?part=3D1
