Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898017;
	b=jh27OpvT9E4qNjQ1igZEcxbgDKr7Mkw5zXyWyD3LyTZOGJNDeDBvHuEu98HecdZqph9I
	 cNIlyIMQOEFB1XtgmfziXjGTC4Iytx0rwcpq4nv2CPykS9uFaa8DoYJW/SI1SKoVuRLx3
	 /K64oNu9sSm2GcOEdWBgvR0F8/Z8nYVgCclCD/HxFg4X2mWKM1L8Cb7+ztwFKCigVXAcH
	 6pl+wPoxWCyr0o8b/NhUx+d9UT3Kzf6aiuPQ8fqETHafmczV5Mb2nZ6Z4RflXcBTpiMps
	 iy39Q0RlmNvZcx8ZDoLntSedoewJa2zHEKmfY/FoLLAUbXbsYye3m6DrZ8HIzd0cGOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898017;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8ZwudYnf+p2JtCHvkagYzn3cELjvo9N4bXOZ5iqd9oU=;
	b=MLzw87snM61iNq0TQM4ssxtuTj0LSvDlCA9LQvBXxtNSYNd0WqPNrl7rqO4tGfaJWCQ/
	 fXW4Y8EO6FvevCYvTVePtk8lhFkYomXAlMVE48aVrkhC0jOg8MO2ljStrrAIuvxYoJuat
	 XhayLp/NI0U5CIMOx/zJJoposRHtUJqSd+q6FCf+YlPlPp9l459Rmw2ZxXcz9RPrJvYsx
	 ghcQGH87GRt6QnPwwRYTtwu5Nw4aT+yaZ/670jz3+xqWxuyNp0isE5v4k0LMwpV811jkO
	 iIADqytw+OYDLfYr5xCMNyGErR8fZG7si0TgGi+bIg4fE9CH2z9ztizttlPU6Vuv94A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ddu449aX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D63C3606A33F;
	Thu, 10 Dec 2026 10:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ddu449aX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40A151F0092B;
	Thu, 10 Dec 2026 10:20:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796898017;
	bh=8ZwudYnf+p2JtCHvkagYzn3cELjvo9N4bXOZ5iqd9oU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ddu449aXXdTxlijIhlzvJwhNzWZLyvfsyeSRO5TlHvLDlFQ5qkFoUV5flBxTxo0MO
	 jBdAwkHPJQmT2o9A9/3OU57ek+3SmFN+PbZypS7s5JHWEXkfHIAgDSmcVH9n8kXeX6
	 1Y16gFVFOuuU0bqVbw0Pa8UVum7GkMxOKZrGhUgyKJoGR2hFVfku7z6n1wHrURTdVX
	 I01E/bc6zfLDhgJ5gYiBsYgb/P2t0Rn/nifX6YITpqr1mqFCs0A/pTYbriTyJ/QXry
	 nKO5WyQXmIkLdSpuPVFoymU+kgB/j19PSzyabQIzCKsvT7KNIeLR4SXnWgmw9k7S2c
	 daMW744zxMjlw==
Message-ID: <sashiko-outbox-260788@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/5] dt-bindings: pwm: Add Rockchip RK3576 PWMv4
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261210100131.2726134-2-damon.ding@rock-chips.com>
References: <20261210100131.2726134-1-damon.ding@rock-chips.com>
 <20261210100131.2726134-2-damon.ding@rock-chips.com>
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
Date: Thu, 10 Dec 2026 10:20:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: pwm: example property ordering fails dt-check-style
--

commit da7b70603c8d059758e9ca23715c28cd057b189f
Author: Damon Ding <damon.ding@rock-chips.com>

dt-bindings: pwm: Add Rockchip RK3576 PWMv4 controller

This patch adds the Device Tree binding schema for the Rockchip RK3576 PWMv4
multi-function controller and a MAINTAINERS entry for Rockchip PWM.

> diff --git a/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.ya=
ml b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
> new file mode 100644
> index 0000000000000..f972927eabfd3
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml

[ ... ]

> +            interrupts =3D <GIC_SPI 102 IRQ_TYPE_LEVEL_HIGH>;
> +            #pwm-cells =3D <3>;
> +            pinctrl-names =3D "default";
> +            pinctrl-0 =3D <&pwm1m0_ch0>;
> +        };

[ ... ]

> +            interrupts =3D <GIC_SPI 102 IRQ_TYPE_LEVEL_HIGH>;
> +            rockchip,pwm-mode =3D "capture";
> +            pinctrl-names =3D "default";
> +            pinctrl-0 =3D <&pwm1m0_ch0>;
> +        };

[Severity: Low]
Should the property order in both examples follow the DTS coding style?

In both examples, pinctrl-names precedes pinctrl-0, which fails
scripts/dtc/dt-check-style --mode=3Dstrict because pinctrl-names is expected
after pinctrl-0.  In the second example, the vendor-specific property
rockchip,pwm-mode also precedes the standard pinctrl properties, contrary to
Documentation/devicetree/bindings/dts-coding-style.rst.

Placing pinctrl-0 before pinctrl-names in both examples, and moving
rockchip,pwm-mode after pinctrl-names in the second example, satisfies
dt-check-style in strict mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210100131.2726=
134-1-damon.ding@rock-chips.com?part=3D1
