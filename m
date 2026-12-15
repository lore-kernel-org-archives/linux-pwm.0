Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337651;
	b=Q/6Hohwq3DbQIcdyPMRQ4IC/HCM1eru5cSMQZVSV53nm4Pw4xIbNH5bMiVRvMxFFhbyH
	 L4D3ZH0nf7d0+Z1/or0w9Pc7/rwlD94hUx/2M2QgMOCIp6BvF+ZpudGWGs8X5sKQU+moj
	 B4ydcAfGOF0tiElJOqqQd1VPX8LAnG5jM0DoKCf08QmLVToFZ5JUqwiSCuIantEsV7iGB
	 TDP5MaACMZabx2sEO6L8moRbbQtYHFlpaUqQszQDk3+DZRd6IE6TnpYGjQ5xtopTSRAbn
	 t/Gxpng/l/I7AJa5UbnEO9XPXe8sqTmotLe5v+HK/ilqfctoUWo8kgSi/btoLbpPCcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337651;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=maF9oLdsqTGNnRC5CWXF2htUo7jh0cvXt5Jb/QlWa6w=;
	b=dNhCHPHEUnIUuThQYG3rlt7Q4TEfxYepZ5kezOFrzNQvsB2H4AWh/718cnTClEt+tWPy
	 lw0sk+GDpz1GFQpOod/8Aw/31go5lLE/Yxg9iNJV/JmGmdYK0JzCHP5V/2bRG7GVdzeQO
	 5g0FrsYcyPF/NqaNdJQphc7qlA5cQqMs69160LOwo9eJiDOVbjYZN2k3/4aexWXh6G/lA
	 4CQrQtoY7X5hBMjC3iroZ9pXEN7BRmoPepGzGv71E36a1wMHI4tGY/rz8x/8AxhZ5sWBF
	 kf64zDtg+KUjkf9hEr5AN1pr29gtV2MIA8eiOo3B6EM5JZ6I7+8wwSJSynPjf/qUR1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OHWRBw9R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD68606A31D;
	Tue, 15 Dec 2026 12:27:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OHWRBw9R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1549A1F00936;
	Tue, 15 Dec 2026 12:27:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337651;
	bh=maF9oLdsqTGNnRC5CWXF2htUo7jh0cvXt5Jb/QlWa6w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OHWRBw9RJvf99TgxxtN54ep+WczQK4fN9vg6MS5Grd0pvBAjO4kl5A8WMOYn9CbmH
	 UiX9N7/oENfc20a8h3o6icteTwgmQgyRqkXbWhescxAKABw8MT2kF3OUH2vIhOyHIw
	 JQNTOnj23ElYHvUfQaV5LnUyOTZE+WAUUsNGSRgcyg0TcjTVq7VZnHCNeJuZ1LYuPU
	 3zYfYqQ1kacsRqSlwDPIW0GzzYiCdKyAqLp7yBFxShUmW2ulNyN2Ude4L0nqEeDuoH
	 u3NXY3w23EUKsI/LPIJYejHz+d7Ciq9qMp05R9tdAjcNgf593n9Gi3h4LiJdAJLE80
	 SSwK8mL6WVW1w==
Message-ID: <sashiko-outbox-270588@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 3/5] pwm: rockchip: Add support for PWMv4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261215121235.3176738-4-damon.ding@rock-chips.com>
References: <20261215121235.3176738-1-damon.ding@rock-chips.com>
 <20261215121235.3176738-4-damon.ding@rock-chips.com>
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
Date: Tue, 15 Dec 2026 12:27:30 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] pwm: rockchip: unchecked regmap_write() calls in
  rockchip_pwm_v4_write_wf()
- [Medium] pwm: rockchip: PWMv4 ignores CLK_CTRL divider and
  GLOBAL_CTRL_EN fields
- [Medium] pwm: rockchip: TOCTOU race on v4->core clk rate before
  write_wf()
- [Medium] pwm: rockchip: 100 ms fsleep() in write_wf() stalls global
  pwm_lock
--

commit bb39e32701e8fc5f4a09c7d511af43ef7baeb3bd
Author: Damon Ding <damon.ding@rock-chips.com>

pwm: rockchip: Add support for PWMv4

This commit adds Rockchip PWMv4 output support to the pwm-rockchip driver
using the PWM waveform API and the shared regmap and clocks from the
parent PWMv4 MFD device.

> diff --git a/drivers/pwm/pwm-rockchip.c b/drivers/pwm/pwm-rockchip.c
> index 050ca8aad0cad..1faf7cd0af5a5 100644
> --- a/drivers/pwm/pwm-rockchip.c
> +++ b/drivers/pwm/pwm-rockchip.c

[ ... ]

> @@ -236,6 +250,271 @@ static const struct pwm_ops rockchip_pwm_ops =3D {

[ ... ]

> +	if (enabled) {
> +		if (wfhw->duty > wfhw->period)
> +			wfhw->duty =3D wfhw->period;
> +		if (!wfhw->duty)
> +			wfhw->offset =3D 0;
> +		else if (wfhw->offset > wfhw->period - wfhw->duty)
> +			wfhw->offset =3D wfhw->period - wfhw->duty;
> +
> +		wfhw->rate =3D clk_get_rate(v4->core);
> +	} else {
> +		wfhw->rate =3D 0;
> +	}

[Severity: Medium]
Can firmware or a previous kernel leave non-zero divider or global-control
bits set in PWMV4_REG_CLK_CTRL or PWMV4_REG_ENABLE?

rockchip_pwm_v4_set_clk_src() only write-masks PWMV4_CLK_SRC (bits 14:13),
and neither the MFD parent nor this driver resets the hardware block or
clears PWMV4_CLK_PRESCALE_F, PWMV4_CLK_SCALE_F, PWMV4_CLK_GLOBAL, or
PWMV4_GLOBAL_CTRL_EN.  If any of those fields are left configured,
rockchip_pwm_v4_read_wf() misreports timing, rockchip_pwm_v4_write_wf()
programs ticks for an undivided local clock, and the disable settle delay
underestimates the active period.

[ ... ]

> +	if (wfhw->rate && !pc->rate_exclusive) {
> +		ret =3D clk_enable(v4->core);
> +		if (ret)
> +			return ret;
> +
> +		ret =3D clk_set_rate_exclusive(v4->core, wfhw->rate);
> +		if (ret) {
> +			clk_disable(v4->core);
> +			return ret;
> +		}
> +
> +		pc->rate_exclusive =3D true;
> +	}

[Severity: Medium]
Can v4->core change rate between rockchip_pwm_v4_round_wf_tohw() and
rockchip_pwm_v4_write_wf() while the channel is disabled?

CPU0                                CPU1
__pwm_set_waveform()
  rockchip_pwm_v4_round_wf_tohw()
    clk_get_rate(v4->core) -> R1
    wfhw->rate =3D R1
                                    clk_set_rate(parent_clk, ...)
                                      v4->core rate becomes R2
  rockchip_pwm_v4_write_wf()
    clk_set_rate_exclusive(..., R1) -> 0 (rate stays R2)
    regmap_write(PERIOD, ...)       <-- ticks for R1 at clock R2

On RK3576 the PWMv4 clocks do not set CLK_SET_RATE_PARENT, and
clk_core_set_rate_nolock() returns 0 when the rounded rate already equals
the current rate.  Because rockchip_pwm_v4_write_wf() never verifies that
clk_get_rate(v4->core) matches wfhw->rate after locking, it silently
programs ticks calculated for R1 while the hardware runs at R2.

Calling clk_enable(v4->core) before clk_set_rate_exclusive() also attempts
to change the rate on an already enabled clock, which fails with -EBUSY on
CLK_SET_RATE_GATE clocks.  Acquiring rate exclusivity at probe, or
verifying clk_get_rate(v4->core) =3D=3D wfhw->rate after locking, would avo=
id
this race.

[ ... ]

> +	if (wfhw->rate) {
> +		regmap_write(v4->map, PWMV4_REG_PERIOD, wfhw->period);
> +		regmap_write(v4->map, PWMV4_REG_DUTY, wfhw->duty);
> +		regmap_write(v4->map, PWMV4_REG_OFFSET, wfhw->offset);
> +	}
> +	regmap_write(v4->map, PWMV4_REG_CTRL, PWMV4_CTRL_CONT_FLAGS);
> +	regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_CTRL_UPDATE_EN);
> +	regmap_write(v4->map, PWMV4_REG_ENABLE, enable);

[Severity: Medium]
Should the return values of these regmap_write() calls be checked?

Because rockchip_pwm_v4_probe() creates v4->map with
devm_regmap_init_mmio_clk(), every regmap_write() calls clk_enable() on
pclk and can fail without writing the register.  Ignoring errors here
leaves v4->core enabled and rate-locked on a failed enable transition, or
disables v4->core out from under an active channel if clearing
PWMV4_REG_ENABLE fails, while returning 0 to the PWM core.

> +
> +	if (!wfhw->rate && was_enabled) {
> +		/*
> +		 * In continuous mode, disabling only takes effect at the end
> +		 * of the current period. Wait for it before gating the clock,
> +		 * so the output settles at the configured inactive polarity.
> +		 * Cap the wait so a very low frequency cannot stall the PWM
> +		 * subsystem for minutes.
> +		 */
> +		delay_us =3D min(delay_us, 100000ULL);
> +		if (delay_us)
> +			fsleep(delay_us);
> +	}

[Severity: Medium]
Does sleeping up to 100 ms here stall the entire PWM subsystem under
pwm_lock?

pwm_cdev_ioctl() holds the global pwm_lock mutex across
pwm_set_waveform_might_sleep() -> rockchip_pwm_v4_write_wf(), so disabling
a low-frequency PWMv4 channel blocks all unrelated PWM controllers and
consumers across the kernel for up to 100 ms (and pwm_class_suspend()
accumulates this delay serially per active exported channel).  Deferring
the clock disable and rate-exclusivity release to a cancellable
delayed_work would avoid sleeping under pwm_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215121235.3176=
738-2-damon.ding@rock-chips.com?part=3D3
