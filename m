Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897986;
	b=kFMGRtlLZDsnpGo3Su6tvBmOZLk8WDbUW8GvOENQCLngbEk+VtfYW35Hi7IRiPP9WQTe
	 jm86BHCCVB22p0vhkbDi3fRc6xYpJk0U6zDvJQ068tTzLIkLvOyXs16DHrmG4ohS13r2y
	 OV3y5CW9OEzeHEdNdOTLLXEzZ+JwkfpHkkhrV6BQO2nJcih2eei2Yu4BfVqH+vnIVDWal
	 A7eSVgk5iA0cjjgBLRjSzWM61cAIfHSOYQDtWUMmaVfcalufo5fLERpsq1DKJLgBoZuHh
	 Vrw7xRppD++WRzIpSl8eS1F3zJiD01G5La4qKdgd5ZopfTJS/xw/zdoV+Gw0dwWNdSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897986;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gBeN0RFgFgDo01BggnE3CRckth30zRUYQyIeAWjVI14=;
	b=qO5xNPoIDW3n0bJrHdvIWtXrcT4iySOhuRE/BVIm+0WuDQD2YWmAbgBA2+N2z2VER46y
	 psh5jBUWgRHzcrXVjkvXXvYIVICGpmdo/uHaZgQyCb5x5vnuxqBE8f2KB12rmSaxzIkan
	 ykia+qTNCCzollpeUqzVAk3IVg0yDg/AQNzWZUhPHtcaZT0kNO5wSRsP1gMwrX7fd9OuL
	 xPVOZ3kKrCSNUeMg5Q1UsBIh+Jlzids2R+PLhxekr5K0wOfpVuLg0rVwKwqRv3tW7EsgF
	 GqWnJmF0h94bml8WtBGh9hmwRlQhyAiMAXGI0972tBtXoBxyGo36Fc0a/OKZ8SWW1Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0YNE+hP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A70EC606A33F;
	Thu, 10 Dec 2026 10:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0YNE+hP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EA411F00936;
	Thu, 10 Dec 2026 10:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897986;
	bh=gBeN0RFgFgDo01BggnE3CRckth30zRUYQyIeAWjVI14=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d0YNE+hPyp5rJuRpA86Aaj0f6mwnf9Ny+pF/foc9orPq0V5RC5U4+Zi+58cSXkJbB
	 WIeFjNwujK4vMYpoaO1XJzeI9V1a1831cgEVAZhHbR/DmpelxivLQFrXr2GOrDffnr
	 zhi+DwkOsc1Is9PW5wv2NSIwZw2A201q1HkCLZ+kvoWsrfiscA0ih/AlNDNR1kh/JH
	 H5yorWsrHtcMXdCaZ2CNOWsh8CTxuThc5dL6zdCfazHBt0PaXBmRtXqg5IQsLBjxDd
	 1gpKK994666g3m0QZa23kGs7sAMcRfDC+4JAeNhSQMbZZiyF07khGVEM45rej9Obxd
	 lyUj5sOJB07mw==
Message-ID: <sashiko-outbox-260787@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 5/5] arm64: dts: rockchip: add PWM nodes to RK3576
 SoC dtsi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261210100131.2726134-6-damon.ding@rock-chips.com>
References: <20261210100131.2726134-1-damon.ding@rock-chips.com>
 <20261210100131.2726134-6-damon.ding@rock-chips.com>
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
Date: Thu, 10 Dec 2026 10:19:45 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] pwm: rockchip: missing parent OF node on PWMv4 child breaks DT
  lookup
- [Medium] mfd: rockchip-pwm-v4: missing select MFD_CORE causes link
  failure
- [Medium] pwm: rockchip: rockchip_pwm_v4_round_wf_tohw() fails on
  sub-tick periods
- [Medium] counter: rockchip-pwm-capture: devm_free_irq() runs before
  teardown
--

commit 168f62797773ad341ae9ec93debaa254f8edc33f
Author: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

arm64: dts: rockchip: add PWM nodes to RK3576 SoC dtsi

This commit adds the 16 PWMv4 channel nodes across PWM0, PWM1, and PWM2
to rk3576.dtsi as single controller nodes with #pwm-cells =3D <3>.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3576.dtsi b/arch/arm64/boot/d=
ts/rockchip/rk3576.dtsi
> index 9d9e9d7868a0b..7f0babeff4309 100644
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
> +			interrupts =3D <GIC_SPI 100 IRQ_TYPE_LEVEL_HIGH>;
> +			#pwm-cells =3D <3>;
> +			pinctrl-names =3D "default";
> +			pinctrl-0 =3D <&pwm0m0_ch0>;
> +			status =3D "disabled";
> +		};

[Severity: High]
Can DT consumers look up any of these PWM channels when the child
rockchip-pwm-v4-output device has no OF node?

In commit "mfd: Add Rockchip PWMv4 core driver",
rockchip_pwm_v4_output_cell uses MFD_CELL_NAME(), which leaves
of_compatible NULL so mfd_add_device() does not attach an of_node or
fwnode to the child platform device.  In commit "pwm: rockchip: Add
support for PWMv4", rockchip_pwm_probe_v4() then calls pwmchip_add()
without attaching the parent's OF node.

As a result, of_pwmchip_add() returns early with chip->of_xlate unset,
and fwnode_to_pwmchip() never matches the parent node's fwnode, so any
DT consumer such as pwm-backlight permanently fails with -EPROBE_DEFER.
Calling device_set_of_node_from_dev(&pdev->dev, pdev->dev.parent) in
rockchip_pwm_probe_v4() before pwmchip_add() would fix this.

[ ... ]

> diff --git a/drivers/counter/rockchip-pwm-capture.c b/drivers/counter/roc=
kchip-pwm-capture.c
> new file mode 100644
> index 0000000000000..850f5f326c296
> --- /dev/null
> +++ b/drivers/counter/rockchip-pwm-capture.c

[ ... ]

> +static void rockchip_pwm_capture_remove(struct platform_device *pdev)
> +{
> +	struct rockchip_pwm_capture *pc =3D platform_get_drvdata(pdev);
> +	struct rockchip_pwm_v4 *v4 =3D pc->v4;
> +
> +	devm_free_irq(&pdev->dev, v4->irq, pc);
> +	counter_unregister(pc->counter);
> +
> +	if (pc->enabled) {
> +		regmap_write(v4->map, PWMV4_REG_INT_EN,
> +			     PWMV4_INT_LPC_W(false) | PWMV4_INT_HPC_W(false));
> +		regmap_write(v4->map, PWMV4_REG_ENABLE,
> +			     PWMV4_EN(false) | PWMV4_CLK_EN(false));

[Severity: Medium]
In commit "counter: Add rockchip-pwm-capture driver", does calling
devm_free_irq() before counter_unregister() and before clearing
PWMV4_REG_INT_EN leave the level-triggered shared interrupt active
without a handler?

CPU0                                CPU1
rockchip_pwm_capture_remove()
  devm_free_irq(...)
                                    rkpwmc_enable_write(1)
                                      regmap_write(..., PWMV4_REG_INT_EN, .=
..)
                                      <hardirq>  <-- unhandled level IRQ
  counter_unregister(...)

Until counter_unregister() runs, userspace can still enable capture
through sysfs after the IRQF_SHARED handler has been removed, and if
capture was already enabled, PWMV4_REG_INT_EN remains set with no
handler to acknowledge PWMV4_REG_INTSTS.  Unregistering the counter and
disabling PWMV4_REG_INT_EN and PWMV4_REG_ENABLE before devm_free_irq()
would avoid unhandled interrupts on a shared line.

[ ... ]

> diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
> index 87ed55c155f03..5cc2429ec3492 100644
> --- a/drivers/mfd/Kconfig
> +++ b/drivers/mfd/Kconfig
> @@ -1433,6 +1433,22 @@ config MFD_RN5T618
>  	  additional drivers must be enabled in order to use the
>  	  functionality of the device.
> =20
> +config MFD_ROCKCHIP_PWM_V4
> +	tristate "Rockchip PWMv4 multi-function core"
> +	depends on ARCH_ROCKCHIP || COMPILE_TEST
> +	depends on OF
> +	depends on HAS_IOMEM
> +	depends on COMMON_CLK
> +	select REGMAP_MMIO

[Severity: Medium]
In commit "mfd: Add Rockchip PWMv4 core driver", is MFD_ROCKCHIP_PWM_V4
missing select MFD_CORE?

rockchip_pwm_v4_probe() unconditionally calls devm_mfd_add_devices(), so
building with CONFIG_MFD_ROCKCHIP_PWM_V4=3Dy and CONFIG_MFD_CORE=3Dn (or =
=3Dm)
fails at link time with an undefined reference.

[ ... ]

> diff --git a/drivers/pwm/pwm-rockchip.c b/drivers/pwm/pwm-rockchip.c
> index 050ca8aad0cad..1e45d692daf81 100644
> --- a/drivers/pwm/pwm-rockchip.c
> +++ b/drivers/pwm/pwm-rockchip.c

[ ... ]

> +static void rockchip_pwm_v4_round_params(unsigned long rate, const struc=
t pwm_waveform *wf,
> +					 struct rockchip_pwm_v4_wf *wfhw)
> +{
> +	wfhw->period =3D rockchip_pwm_v4_ns_to_ticks(rate, wf->period_length_ns=
);

[ ... ]

> +static int rockchip_pwm_v4_round_wf_tohw(struct pwm_chip *chip, struct p=
wm_device *pwm,
> +					 const struct pwm_waveform *wf, void *_wfhw)
> +{

[ ... ]

> +		rockchip_pwm_v4_round_params(rate, wf, wfhw);
> +
> +		wfhw->rate =3D rate;
> +	} else {
> +		wfhw->period =3D 0;
> +		wfhw->duty =3D 0;
> +		wfhw->offset =3D 0;
> +		wfhw->rate =3D 0;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
In commit "pwm: rockchip: Add support for PWMv4", should
rockchip_pwm_v4_round_wf_tohw() round up and return 1 when a non-zero
period_length_ns is shorter than one clock tick?

When 0 < wf->period_length_ns < NSEC_PER_SEC / rate,
rockchip_pwm_v4_ns_to_ticks() truncates wfhw->period to 0, yet
rockchip_pwm_v4_round_wf_tohw() still sets wfhw->rate and returns 0.
__pwm_apply() then accepts the unrepresentable period instead of
returning -EINVAL, enabling the clock and hardware with
PWMV4_REG_PERIOD =3D 0 while rockchip_pwm_v4_round_wf_fromhw() reports
period_length_ns =3D 0.  Rounding wfhw->period up to 1 tick (with duty and
offset 0) and returning 1 would match the waveform rounding contract.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210100131.2726=
134-1-damon.ding@rock-chips.com?part=3D5
