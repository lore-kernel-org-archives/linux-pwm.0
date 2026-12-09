Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812546;
	b=y8ScHsGksXqKxQP3MAMOD1D9lA14y/zq5HpCWosVfy60BPA4gKEjabUsUidhoA3H5NPi
	 A9esDbvFZWdPEfky1+wLz2FIoGiL2YodrOnamH2wfQzByiV6ELyDYCdS2/l0Oj8LRa3zB
	 yU4X+ySbA8SyAkcosK2XNNhHU+9+j7L1Q+sBg6BxX8IZaSW2fL4KA0ZlVcm6c7PhCrjD3
	 gLEVVN6crJ0ZFwHwkYptRF1Er14cGU6SuOibz8pbSJzzUT1+cfmW2Eb5KSF6iO6zbNjY5
	 0tLCWhmzUwpodHuSajdmLNjjpNBo6quSgzVG2Bt1AOu/xBsNqAil02FKyypGuVKAiVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812546;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qZNhnj78K0YKh5sra7/p6bt4sgFbUhcXPw2TKe5pnOo=;
	b=lY1nRICi9XvV76Tp2KE9RVsx6CpZs44d2J4O2krVWDwPxPe87/nYvh0LlHa8YuKtItX7
	 vfeRtOUTQmfSW4Fn9okkC0USbxoNf6YQ6ScI/1XENMbkJMEoqECyh6e5Qh+T2t3h0tKwS
	 O1bZFiGDMd5fRytcL9A3KS+3zuV9eV2RzSEhYDjdpIM1hajpxUyEagtAlb7K4Zgkzgx9g
	 7Ol9gL/iHagNiM1mhrkuhvhhA5p71jXiU0zf5qvxEQmfdcrWx/gk9Ad232Q3BVD9fQdYG
	 R515JTEbeiJe8eu62c7CVGMOp/cjg0sHJJMshg0ul9ZK7wejziYmG9iutMvUY0ghpYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mAbyNul7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B39F606A31D;
	Wed,  9 Dec 2026 10:35:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mAbyNul7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0FB31F00A04;
	Wed,  9 Dec 2026 10:35:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796812546;
	bh=qZNhnj78K0YKh5sra7/p6bt4sgFbUhcXPw2TKe5pnOo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mAbyNul7gWy07D+VsC3sH1zWvH+FtpHAXIf+ltm5XQJ+oR9RkQErrIFL7AFXb7GZ+
	 hzKcAjlrS4Dul881T0R1h7VAQ3eLgFglzHVMWJDr0WB9wojajv42NL1hiqWafzOhLd
	 DRRbLukRL89nGByfu0XW2vsS5j6FJdAu5l7Cy1YKu35PPFQ2VF83fNoVUN67gO+CPK
	 Tj4EeV/0VMAFTvgYhjJ7XSWKJexWidf7/dxd9lR0XBhy2q8PBq73VnP9XZDOVyFWgI
	 52cob8AAmY2drRYTkDEAlMsT1sq4R4bTmt6V2CfDyFCfgRnidqPusqYpnHWfHTI3Po
	 XNPcWafFX9GOg==
Message-ID: <sashiko-outbox-258522@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/8] of: property: fw_devlink: Follow PWM nexus maps
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Van Hoecke" <ernestvanhoecke@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, linux-pwm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-5-f3b591e01f1e@toradex.com>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
 <20261209-fw-devlink-nexus-ready-v4-5-f3b591e01f1e@toradex.com>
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
Date: Wed, 09 Dec 2026 10:35:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] of: property: parse_pwms() stops linking pwms on disabled
  nexus target
--

commit 69a5c6326953090d0baea64ad8316561be95c2c4
Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

of: property: fw_devlink: Follow PWM nexus maps

This commit adds DEFINE_SIMPLE_MAP_PROP() and switches the pwms supplier
binding to parse_map_prop() so fw_devlink resolves PWM providers through
pwm-map nexus nodes.

Link: https://lore.kernel.org/all/juuc4af7ndbajcl7gzf4tg5qz2q2j5tt3rvql4jba=
uradujrre@gc5nbdhhixaf/

> diff --git a/drivers/of/property.c b/drivers/of/property.c
> index 34609b8339a4e..7b1bbc04ec1c4 100644
> --- a/drivers/of/property.c
> +++ b/drivers/of/property.c

[ ... ]

> @@ -1426,7 +1435,7 @@ DEFINE_SIMPLE_PROP(extcon, "extcon", NULL)
>  DEFINE_SIMPLE_PROP(nvmem_cells, "nvmem-cells", "#nvmem-cell-cells")
>  DEFINE_SIMPLE_PROP(phys, "phys", "#phy-cells")
>  DEFINE_SIMPLE_PROP(wakeup_parent, "wakeup-parent", NULL)
> -DEFINE_SIMPLE_PROP(pwms, "pwms", "#pwm-cells")
> +DEFINE_SIMPLE_MAP_PROP(pwms, "pwms", "pwm")
>  DEFINE_SIMPLE_PROP(resets, "resets", "#reset-cells")
>  DEFINE_SIMPLE_PROP(leds, "leds", NULL)
>  DEFINE_SIMPLE_PROP(backlight, "backlight", NULL)

[Severity: Medium]
Can switching parse_pwms() to parse_map_prop() stop of_link_property() from
linking later enabled PWM suppliers in a multi-entry pwms property?

When an earlier entry maps through a pwm-map nexus to a disabled PWM
controller, of_parse_phandle_with_args_map() returns -ENOENT after checking
of_device_is_available().  parse_map_prop() turns that error into NULL, so
of_link_property() exits its while loop without checking later indices.

Previously, parse_prop_cells() returned the disabled node for
of_link_to_phandle() to skip while of_link_property() kept going.  With this
regression, consumers lose fw_devlink probe, suspend, resume, and shutdown
ordering for any enabled PWM listed after a disabled nexus target.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-fw-devlink=
-nexus-ready-v4-0-f3b591e01f1e@toradex.com?part=3D5
