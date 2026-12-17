Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513886;
	b=UYliyTc0rmFn9gwWvyJhJFF2vXkq2j7ugYYBEzA+ZK/sZ/pyjY3n1gco3gjevLjYXuUh
	 n1+3Cw4sLVGJLfPlp2jtZJrf5j8/90rcR4vcAouyKi4Snp9jz3zDSg6Q284RGpXuI45rL
	 vDLO22IVNE3Zy/xRRWurxNAaitkXy535/T/2WcNavCXG05TY2ucBGAH9Ix3UOOSikMayx
	 Gh0tPoBg+s38qmHS/WnlYQQSpRE59Z3Gw3E6PJ629VGPm5twb0x5zrINhlkRC09SXUg1U
	 DpZr/SVy8TN1rqTT4SCR+Ck3q+L8r3j51T3OFJ+Rs202C1JIG2P+2EEnQikziRjCnCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513886;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2ZI9fS2RdnkwzapBURgkvbVmd4q4SxudcpolAWU0/hY=;
	b=YRvBV/jkwA9rO/Ynt6shuP4zPTu9jTVX1GY2ESy9F0VgdlJ0VLoPFjV4HwfRaamqpCwp
	 b9D1ee8Vt8F5NcEvUyE0HzRU9uIXvkQ1c19PkxwpPKhtXwZ81A6sIQE2wmfCBHS6nQ3Xw
	 OwAz2FShRUmwPxoneSlOodfOrgvGqXX399efjnN/kULZrsZNrKWW4jGkK0biBuPwbEDcs
	 er23pt06khdgZm+tltY9Pge1QiEB40NQV9mFB0ZIXvq+EGmPStzrHxtd+LcjYXsT0tw6y
	 SwE3AJfg+UaFWwEF97MXZQ+Y3+yfm0XzjREGoDPLbeT0GSg+vk5/otwTur/E1pjpeBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkJVVwsj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC3D606A31D
	for <linux-pwm@vger.kernel.org>; Thu, 17 Dec 2026 13:24:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkJVVwsj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B26261F00936;
	Thu, 17 Dec 2026 13:24:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513885;
	bh=2ZI9fS2RdnkwzapBURgkvbVmd4q4SxudcpolAWU0/hY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SkJVVwsjWE0D1FpyMvzl+4cMggp9LY8epMVELG+vvhgqTWSgNH59HmYSP9OeQkrV3
	 Q3xkzIcuuosf38QXw6bt4XBgVkm+OhqQlLjRfAxgCwBql6v/PX5kzkfbybEXf2Ui+B
	 CwvPZO8YWViy0ZrkEQbVFZUMZkoSoXvCMUVjOI2gr5+4K8JtzgRXTofsBD3j8E6ekE
	 x81QALVSzvX25MJlWPMmAQeyf5TqhNPliDwYdEl3FSha7QXmYqSj68NxJuLgnSb5OY
	 GEyBYO19sHVk4SO9HukujehzL54EsOMUw2IMNF0FBbKKlScwgx/uo8T11KAYeZTFrj
	 uU51NfGFPlWfw==
Message-ID: <sashiko-outbox-275351@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] pwm: img: Unregister PWM chip before disabling
 runtime PM and clocks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-pwm@vger.kernel.org
In-Reply-To: <20261217131719.2704773-1-lee@kernel.org>
References: <20261217131719.2704773-1-lee@kernel.org>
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
Date: Thu, 17 Dec 2026 13:24:45 +0000

> img_pwm_remove() disables runtime PM and gates the PWM clocks via
> img_pwm_runtime_suspend() before calling pwmchip_remove().  While the
> PWM chip is still registered, a concurrent consumer calling
> img_pwm_apply() can access the controller registers with clocks gated
> and runtime PM disabled.
>=20
> Call pwmchip_remove() first so all active consumers finish before
> disabling runtime PM and suspending the clocks.  Because the PWM chip
> and its driver data are allocated with devm_pwmchip_alloc(), they
> remain valid across pm_runtime_disable() and img_pwm_runtime_suspend()
> until devres cleanup runs after img_pwm_remove() returns.
>=20
> Fixes: 277bb6a29e00 ("pwm: Imagination Technologies PWM DAC driver")
> Closes: https://sashiko.dev/#/bug/linux-b06bab8d-dbf2-4ba2-9f5d-c5e141076=
abd
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217131719.2704=
773-1-lee@kernel.org?part=3D1
