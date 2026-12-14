Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237604;
	b=Oh+4TcVQhAY5PiF0xFkilKjNl/L6GmoH3NbKjTr+nWHlahTtKl/yMc87Fjlubd990aXa
	 +tp5j/lHoK2v5nKubZ+5sYCsGSBNh7kp1bAJTlxAcgXzkhrKcZOJPUqHXdADHxevNSvYK
	 30rCNxLhAGINRMOfkxTziX+Ml2x+8S7xGDOQVTkNPt3kIZD4dm5h2opveZppu4mO0ScUT
	 JxWYAzY5AU9PXIYqshI4WtdX+7yXjHO/hCyBkDzdBdqTHOndI0avMwEsVUdiOS9kLboO1
	 X+pp+M77bjQmE0s5Ij9qnrxpJvbKbOPDzfNzwhyP6ob+fU7C0QPRkIbeFOyI2/jnwsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237604;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lg7ay6z8F4gjNq17QnsR3mJ1GkI9WWfIdj+cwg4R6hA=;
	b=WK6fmoUYpcOm7uRIF6zBnXQRB5yWj0+PO5EAaQaScFDiFN7NlMp9SIK+P0iJank+Ozz0
	 rFuyJV1aavuwd2N247WQISRtxdz97ANnDC4QooKrqcP6F3VWJd7qs5XpbXit9r2GJFCL/
	 lHrc+YTngwcxGkWPE168QU7afmCaN7QPNeE86cLAR6tmD2KWZpoY1KlNYlCpBXYE50mTI
	 9urNaH7rE7crcdezCnaY/7FsrO/EYQhz15tymuhEToQv5yaI2WsJkB5KUmB+qZqZ3tgLs
	 aPYrNEHkNRc1V5vlbpNhKSOGCpUaqGpqqy523NmpGAkJvbsCyfMbdu3mU8AsEE/3hvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aIX6A/XR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93F5606A31D
	for <linux-pwm@vger.kernel.org>; Mon, 14 Dec 2026 08:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aIX6A/XR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 836991F01563;
	Mon, 14 Dec 2026 08:40:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797237604;
	bh=lg7ay6z8F4gjNq17QnsR3mJ1GkI9WWfIdj+cwg4R6hA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=aIX6A/XRbrB3y2DUl2RWpJFQfR/5HNJ4OBuMrwN4oEbPCeFaM/WkEPgMi+aFsPAPX
	 dMFEDRtzhIHsDAjNMLxXMGwn/4sX6B2TTokguveTErn15HeGuDPOsOo0P2k+K+ubGt
	 kroco2JqCeOxI2fS0zUKpQBB/wGoEzAezmS+QiUyPqUvy6ZReedRcCPLCTfReKEC9M
	 iuVvyQbT0gzI2ICVFXCXEmoZUKYSy6dvNxnBGAPXyjlA3zkxSEB8igRV25EAn/fvKQ
	 J88JEV6GS4W51twsXnJcSrcPN9JpeJEsm3GL3X3ASrgAPQ19z1qrLYbMpVLLLNXZDo
	 es8FC2JKDixfg==
Message-ID: <sashiko-outbox-268134@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pwm: sti: mask the capture interrupt before requesting
 the IRQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-pwm@vger.kernel.org
In-Reply-To: <20261214082912.2497222-1-yuanfuxie@stu.pku.edu.cn>
References: <20261214082912.2497222-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Mon, 14 Dec 2026 08:40:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pwm: sti: access MMIO registers without enabling clocks in
  sti_pwm_probe()
- [Medium] pwm: sti: incomplete IRQ masking and capture quiescing in
  sti_pwm_probe()
--

commit ab86c00b3e75aa2a96a40307c5ff3d1a51eda676
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

pwm: sti: mask the capture interrupt before requesting the IRQ

This commit moves IRQ acquisition in sti_pwm_probe() after regmap and captu=
re
data initialization, and masks and acknowledges capture interrupts before
requesting the IRQ.

> diff --git a/drivers/pwm/pwm-sti.c b/drivers/pwm/pwm-sti.c
> index c1beacb26b4d8..3c1fc03ab44e5 100644
> --- a/drivers/pwm/pwm-sti.c
> +++ b/drivers/pwm/pwm-sti.c

[ ... ]

> @@ -614,6 +605,18 @@ static int sti_pwm_probe(struct platform_device *pde=
v)
>  		}
>  	}
> =20
> +	regmap_field_write(pc->pwm_cpt_int_en, 0);
> +	regmap_write(pc->regmap, PWM_INT_ACK, PWM_INT_ACK_MASK);

[Severity: Medium]
Can these register accesses run while the PWM and capture clocks are still
disabled?

sti_pwm_probe() obtains pc->pwm_clk and pc->cpt_clk with
devm_clk_get_prepared(), and pc->regmap uses devm_regmap_init_mmio() without
clock management.  Elsewhere in the driver, such as sti_pwm_config(), regis=
ter
writes are bracketed with clk_enable() and clk_disable() on both clocks.

On gateable clocks, touching MMIO registers without enabling the clocks can
cause a bus abort or hang during probe, or silently drop the writes and lea=
ve
interrupts unmasked.  Bracketing these writes with clk_enable() and
clk_disable() on pc->pwm_clk and pc->cpt_clk would avoid that.

[Severity: Medium]
Does clearing pc->pwm_cpt_int_en mask all interrupt sources in STI_INT_EN?

pc->pwm_cpt_int_en is REG_FIELD(STI_INT_EN, 1, 4), so regmap_field_write()
leaves bit 0 and bits 5..8 unmasked even though PWM_INT_ACK_MASK covers bits
0..8 and the commit message says it masks STI_INT_EN.

If a bootloader or kexec left those bits enabled, a level-triggered interru=
pt
will fire on devm_request_irq() and sti_pwm_interrupt() will return IRQ_NONE
repeatedly until the IRQ core disables the line.

In addition, pc->pwm_cpt_en and PWM_CPT_EDGE are left active, so an ongoing
capture can re-latch STI_INT_STA between PWM_INT_ACK and devm_request_irq().
Disabling capture and writing 0 to STI_INT_EN with regmap_write() before
acknowledging PWM_INT_ACK would quiesce the hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214082912.2497=
222-1-yuanfuxie@stu.pku.edu.cn?part=3D1
