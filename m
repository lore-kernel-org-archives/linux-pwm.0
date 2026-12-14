Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278843;
	b=fMZ/cJaIAYPMSd70iIaQ6qgj73g/6Rjm/c/cxeJRrKJ0JgF8saTFqyfLV0wBlOjWzk1s
	 70taNNSKVLkwelxE7nBioi9AHImxS9XXjWhw8+zVipEIb13xSMeB8epoJKA8d0KE7XeHr
	 xIurrwGsvo3vjAYx9rd75Q0PP8IgW+Pe4zXpWPYlY/wRutj9CBfi9C+5R+U31qb4Rt3Vu
	 pKyCSHd6c79E2FNzlyQoAOd/VDQ7LpfHyJLJITQ9pssGK9fUV2X3WIs7CsAKGLKsAnxKs
	 9p+l7xo+98HRg+aGWtHQFGOQUB20kX/vBVMZuormLGS7cwHAwFGfOtAHbQSqfN0aDxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278843;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pD/RooVU3zyz1Zvh/76UoKfY4SfUy+DGpGUyo2Tfo3g=;
	b=zDccaoFocIQgkSj+AhntWu5WTGYtDN+5LYp88/dseiZ+XPCx/9tqiyEsIz+W9DUbArs5
	 64F/5KT8Hf/x5sBWOYBpMyil/BgKZJsRMCMDiNU5hXTCGjuUzb99g4XgKAcFZK8mDTCAA
	 GhbfSppV1UUvGDiM97Txt7/S5Wy/ugnQ5+IWfMuy9sNIcE1cReNPvE0kMrPAjDD9fV+/V
	 QNdPdVjENGIC/qsai8pzF4jva9YmK0b89EIcUbn7RlPzry1TUBjxmA/sbq5lMZLbdCB7h
	 2BEiViLgpeNv//qpA9ABEgjh+XF2UBp8Y46R2d1Xqh1qnW79a/ey75qThoqgeFw3EhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PEUUl/wa";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36754606A31D;
	Mon, 14 Dec 2026 20:07:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PEUUl/wa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C03951F00936;
	Mon, 14 Dec 2026 20:07:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278843;
	bh=pD/RooVU3zyz1Zvh/76UoKfY4SfUy+DGpGUyo2Tfo3g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PEUUl/wan/KG4W2A9tHpt926lL5FQieOBlilUd6PdaW1kgjqp8GM8+Yd4Fpak4hHP
	 mSN+tFnjbMOEYmWXH4zRbVewvcNhBLiZqvk8iaTmyTbM27OQ8C6x962wyl0gHhNH0w
	 hIqyVhOxVTgm5qj8C5djgUAoVIHplAboeoSafoBywX6w+HNy2XYIw0+DZuYROk13nd
	 zcKwgzzoeXjCTKJ7V3m34Bd/cQbnZF+hbnMdibSsh4k+vDBn84v39i0MTHniJUOxqV
	 w8mW2fnERY3ck5swDW/mHyrWFDVvtBjeS3VhFRuFm75rNbP+iEqaqkNo6ejkr6MEDK
	 PT5+nFlpHvnlw==
Message-ID: <sashiko-outbox-269404@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/3] pwm: meson: Add optional bus clock for S4 PWM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261214-add-t7-sys-pwm-clk-v5-2-72108de3dd4e@aliel.fr>
References: <20261214-add-t7-sys-pwm-clk-v5-0-72108de3dd4e@aliel.fr>
 <20261214-add-t7-sys-pwm-clk-v5-2-72108de3dd4e@aliel.fr>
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
Date: Mon, 14 Dec 2026 20:07:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pwm: meson: broken loop bound and channel indexing when
  skipping bus clock
--

commit 765cdf4873c6f261661114bfb8ca47c2b6e32c4b
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

pwm: meson: Add optional bus clock for S4 PWM

This commit retrieves and enables an optional "bus" clock in
meson_pwm_init_channels_per_channel_clk() and updates the clock count
check and channel assignment loop to account for it.

> diff --git a/drivers/pwm/pwm-meson.c b/drivers/pwm/pwm-meson.c
> index 3a28c853089f8..9ddcb6d56b417 100644
> --- a/drivers/pwm/pwm-meson.c
> +++ b/drivers/pwm/pwm-meson.c
> @@ -559,20 +559,29 @@ static int meson_pwm_init_channels_per_channel_clk(=
struct pwm_chip *chip)
>  	struct device *dev =3D pwmchip_parent(chip);
>  	struct meson_pwm *meson =3D to_meson_pwm(chip);
>  	struct clk_bulk_data *clks;
> +	struct clk *bus_clk;
>  	unsigned int i;
>  	int num;
> =20
> +	bus_clk =3D devm_clk_get_optional_enabled(dev, "bus");
> +	if (IS_ERR(bus_clk))
> +		return dev_err_probe(dev, PTR_ERR(bus_clk), "Failed to get bus clock\n=
");
> +
>  	num =3D devm_clk_bulk_get_all(dev, &clks);
>  	if (num < 0)
>  		return dev_err_probe(dev, num, "Failed to get clocks\n");
> =20
> -	if (num !=3D chip->npwm)
> +	if (num !=3D chip->npwm + (bus_clk ? 1 : 0))
>  		return dev_err_probe(dev, -EINVAL,
>  				     "expected %u clocks, got %d\n",
> -				     chip->npwm, num);
> +				     chip->npwm + (bus_clk ? 1 : 0), num);
> +
> +	for (i =3D 0; i < chip->npwm; i++) {
> +		if (clks[i].id && !strcmp(clks[i].id, "bus"))
> +			continue;
> =20
> -	for (i =3D 0; i < chip->npwm; i++)
>  		meson->channels[i].clk =3D clks[i].clk;
> +	}

[Severity: Medium]
Can this loop leave a meson->channels[].clk entry NULL and misassign the
other channel clocks when "bus" is not the last clock in the device tree?

When "bus" appears before index chip->npwm, continue skips assigning
meson->channels[i].clk, shifts later clocks onto the wrong channel, and
drops clks[chip->npwm].  Probe still succeeds, and waveform requests on
the NULL channel then fail with -EINVAL in meson_pwm_round_waveform_tohw().

When "bus" is listed last at index chip->npwm, the strcmp() check is
unreachable.  Calling both devm_clk_get_optional_enabled() and
devm_clk_bulk_get_all() also acquires the "bus" clock twice.

Iterating i up to num with a separate channel index, and enabling the
"bus" clock from clks[] instead of fetching it twice, would avoid these
issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-add-t7-sys=
-pwm-clk-v5-0-72108de3dd4e@aliel.fr?part=3D2
