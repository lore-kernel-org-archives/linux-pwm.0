Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067598;
	b=s4R2FqVGgajAsEhetihzAA8jbe8K9fGlxspdih3Wj5kGa3vTu9izia1zyvqDSKMS1pGo
	 oQvURKpxXyErdF4Ta1byOET4A/t14pZfUenTHYJxECZ48ARXaoCx3rP9Y3mmpUr+3/trv
	 l4q5aQ+fgn/YTs5C6nMdoEQg8AInf63CzIKA3uFk58YF6WCjLNFFCQmTKRh824FTIlynE
	 Lv0Q7msH/hWBS83mYB029FBR/O6Z+fJTfnjslftdaXOladCwTuVllQwdGLcKxjtpRM0fC
	 TQ8xPv9yZu8cSo6tGLxOnv0FZhk3PS/4zs/ZB+kwTy+Ulon5Qb4Dp4UQaOkq0BsprsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067598;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LCNblbiKCTktso7KmmZqe5gsBUnFWFwYSDf2W4eV8qk=;
	b=xZf5nMX4L93l7I228su9uYsGMefaAPaOk5l1BhpenaEtkme/9labzdj+jECXepJKONP6
	 kmKcrNI0xoOcBdnL2YZEG4DaP1QgS0gqpD/PmquPPce1e1HqmZg/Pa1yUfX5ZGndWLDK4
	 ye412iglQ8EMpa/DcbgEdtMQPRN92feVsg6U0dPgfutrYtDgzWMOGtOYe8w6G3Sy2gEwx
	 mjTrtNKqGpqCu2eU+XeR1/19ULyPBdW9nUXhHypJNATlNO4nO0Beo9t11TbaLN6V/SJB4
	 IzpiwYx2NPY1Rfypb2lalbG5D5WJ1IUhVjPOWmhW9GxJDmTepXBhmf5KuKHL2gvA5nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4DyRe67;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 807C2606A327;
	Sat, 12 Dec 2026 09:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4DyRe67
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF8061F00936;
	Sat, 12 Dec 2026 09:26:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067598;
	bh=LCNblbiKCTktso7KmmZqe5gsBUnFWFwYSDf2W4eV8qk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m4DyRe67aV0O+dvQ+QiKKSoYByHMQXxik/ioEfw1EJMKBsEP3mklavbe0/3Ux6coG
	 ZqNw+W2yH3TnC2d6OeHUumO43JbqCUTgcRkiyKqE86XpgpAY/Hck/L3WMvQup6Ux+I
	 6UTQMrCdxnLHQw0LzpPW3UkzykZiG8IsLbrCOF5HFhP9YBMXgnIedk5wHr/nYMndXv
	 SygVMhhCrnP5jmrFHs+Sb5ypwlSJB0uvz+XhLzYTj+iQzEtGDz7FCCC1bCo4uZunDo
	 pYQBxfePOSkPtEFzXrSWBtvcT1LQUOOP1i91H0WW/rOrPAblmyCVdGG0Fw6BwEAdSq
	 pTObea2NJfhbw==
Message-ID: <sashiko-outbox-265275@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 5/5] arm64: dts: rockchip: add PWM nodes to RK3576
 SoC dtsi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261212091332.2885891-6-damon.ding@rock-chips.com>
References: <20261212091332.2885891-1-damon.ding@rock-chips.com>
 <20261212091332.2885891-6-damon.ding@rock-chips.com>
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
Date: Sat, 12 Dec 2026 09:26:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: rockchip: RK3576 PWM RC clocks orphaned due to
  missing parent
- [Medium] counter: rockchip-pwm-capture: teardown race before
  counter_unregister()
--

commit 7676db663a6cb8e41869be17fde8a97f91349b8f
Author: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

arm64: dts: rockchip: add PWM nodes to RK3576 SoC dtsi

This commit adds device tree nodes for the 16 PWMv4 channels across PWM0,
PWM1, and PWM2 in the RK3576 SoC dtsi, wiring their registers, clocks,
interrupts, and default pinctrl settings.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3576.dtsi b/arch/arm64/boot/d=
ts/rockchip/rk3576.dtsi
> index 9d9e9d7868a0b..aedd655b5609c 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3576.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3576.dtsi
> @@ -1047,6 +1047,32 @@ uart1: serial@27310000 {
>  			status =3D "disabled";
>  		};
> =20
> +		pwm0_2ch_0: pwm@27330000 {
> +			compatible =3D "rockchip,rk3576-pwm";
> +			reg =3D <0x0 0x27330000 0x0 0x1000>;
> +			clocks =3D <&cru CLK_PMU1PWM>, <&cru PCLK_PMU1PWM>,
> +				 <&cru CLK_PMU1PWM_OSC>, <&cru CLK_PMU1PWM_RC>;
> +			clock-names =3D "pwm", "pclk", "osc", "rc";

[Severity: Medium]
Are CLK_PMU1PWM_RC, CLK_RC_PWM1, and CLK_RC_PWM2 orphaned on RK3576?

In drivers/clk/rockchip/clk-rk3576.c, all three gates declare
clk_pvtm_clkout as their parent, but clk_pvtm_clkout is never registered
in the clock driver or in rk3576.dtsi, leaving them as orphan clocks with
a 0 Hz rate.

If a board selects rockchip,clk-src =3D "rc" on any of these 16 PWM
channels, clk_get_rate(v4->core) returns 0 and
rockchip_pwm_v4_round_wf_tohw() rejects every non-zero PWM waveform with
-EINVAL.

> +			interrupts =3D <GIC_SPI 100 IRQ_TYPE_LEVEL_HIGH>;

[Severity: Medium]
In commit "counter: Add rockchip-pwm-capture driver", can
rockchip_pwm_capture_remove() race with sysfs writes to the enable
attribute and leave this level-triggered interrupt active without a
handler?

rockchip_pwm_capture_remove() clears pc->enabled, unlocks pc->lock, and
calls devm_free_irq() before counter_unregister() drains sysfs via
cdev_device_del().  Without a removal check in rkpwmc_enable_write(), a
concurrent sysfs write can re-enable capture after the IRQ is freed:

CPU0                              CPU1
rockchip_pwm_capture_remove()
  mutex_lock(&pc->lock)
  was_enabled =3D pc->enabled
  pc->enabled =3D false
  /* disable INT_EN & ENABLE */
  mutex_unlock(&pc->lock)
  devm_free_irq(...)
                                  rkpwmc_enable_write(..., 1)
                                    mutex_lock(&pc->lock)
                                    clk_enable(v4->pclk)
                                    clk_enable(v4->core)
                                    clk_rate_exclusive_get(...)
                                    /* re-enable INT_EN & ENABLE */
                                    pc->enabled =3D true
                                    mutex_unlock(&pc->lock)
  counter_unregister(pc->counter)
  if (was_enabled) ...            <-- IRQ left active, clocks leaked

Because rockchip_pwm_capture_remove() unwinds clocks using the stale
was_enabled snapshot, this leaks the clock enables and exclusive rate
lock and leaves the level-triggered IRQ asserted with no handler to
acknowledge PWMV4_REG_INTSTS.

Calling counter_unregister(pc->counter) before disabling the hardware
interrupts and calling devm_free_irq() avoids this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212091332.2885=
891-1-damon.ding@rock-chips.com?part=3D5
