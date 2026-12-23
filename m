Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000144;
	b=kKgBSaxT7H4nTrxhbic1vZ6Kx1vVbgtTI7oaueoH9Ixwgt5+EmFaco4PgT4zLis+Ae32
	 +ymrDsWh/3+kVznoKVE3AHiJQBKHi1Uh6NGnoxK1FwZukCWIL0G3Vm9NyF/ZZrkgcpjcn
	 wvHvXcOWV2AbJMFB/ALuYdAxSShlGzA2AlKt0gSUhp9cyEqyoJPNHMwp+DcF0WfhUeFue
	 /Nu8GrEVco3h/7dSpQ2h4G4dT9XnVTcoSAU34TG9JUeCM85gV8+pJRq/qpZ8Mxkz2Hgpi
	 xA0uGknR3gkyTaTDUEBBVCEQBd+Qdp/e6yj6KMHg319H6TcjR8rTkJQVXjRWOcGY+aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000144;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xi4Rx5RXxWxLLru/2eLqLHTKQJs3eAuFV5WSVkiDwjo=;
	b=p8BkrYQnXlCQZVqj6wmILBt1jE2VzQE+Nz8031g0HSchREkHZVVZQcJL4FpTq9amzGFy
	 H6SJ7sHws1pTjLJwfXpMOQQWIiz84dNvrmpAvVNB7Qqpv9vxBODtRjpX0pdPl7hr8LLJN
	 liajyBLfSWxJl0AfqOhbboEF4GtRym2r01FUKeqPQOZWE6FaQY9D65rpiCCnfFtadenGG
	 6IDhGAH4RAFIOWF68jTURmV7Ph1uCEbKNNtwEHQOtoDTXmQUe9rgvBkCueEts9cgEWj0d
	 kBdKdY0MocCP2QtV/v81VWsuVQrKW9vVVmv3VHvj0kyfQCQPDWjRI2DQorDq1tu9Nwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4DucMET;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DADD606A31A;
	Wed, 23 Dec 2026 04:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4DucMET
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4B0B1F000D9;
	Wed, 23 Dec 2026 04:29:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798000144;
	bh=xi4Rx5RXxWxLLru/2eLqLHTKQJs3eAuFV5WSVkiDwjo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a4DucMETRzLyoFzyc14TB7C0rwHuU6bowRReU56TGpzrXuIimNYJwAs2z7iYMmcN4
	 /dEuw/ar153A55wccnG3rHz8Z9rNaRmiInM1JvzzWzrc5AK2fIQNoIQR35lrZ3dXfB
	 6L08rWuwVjOrhtwmoVJavVVx6YNZHlOu0ph2lLQ4EKcnZIAhTjgSHABYoMaKk7OoO3
	 ullOhxjc2ZIq7SQgIWSG7OED0HZBaZD5SHlTTeX4oBA2tUZwLAd46iUSwo/QrUNJD8
	 sv/IeaDrTmNIeBE2k5UdYg4N8iCh2PA6C54Tm2epaExWLbqpu+x9uPcOpXsXHD9EYy
	 OJENtD/W/oONg==
Message-ID: <sashiko-outbox-285490@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 6/6] arm64: dts: rockchip: add PWM nodes to RK3576
 SoC dtsi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261223035832.3903082-7-damon.ding@rock-chips.com>
References: <20261223035832.3903082-1-damon.ding@rock-chips.com>
 <20261223035832.3903082-7-damon.ding@rock-chips.com>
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
Date: Wed, 23 Dec 2026 04:29:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: rockchip: RK3576 PWM rc clocks orphaned at 0 Hz
--

commit 79987a83a63372efd9156979507153c6f06b3dc1
Author: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

arm64: dts: rockchip: add PWM nodes to RK3576 SoC dtsi

This commit adds device tree nodes for the 16 PWMv4 channels across PWM0,
PWM1, and PWM2 in the RK3576 SoC dtsi, wiring up their register ranges,
clocks, interrupts, and default pinctrl states.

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
Can the rc clock source work on RK3576 while CLK_PMU1PWM_RC, CLK_RC_PWM1,
and CLK_RC_PWM2 are orphaned at 0 Hz?

In drivers/clk/rockchip/clk-rk3576.c, CLK_PMU1PWM_RC (used by pwm0_2ch_0..1=
),
CLK_RC_PWM1 (used by pwm1_6ch_0..5), and CLK_RC_PWM2 (used by pwm2_8ch_0..7)
all declare clk_pvtm_clkout as their parent, but clk_pvtm_clkout is neither
registered in clk-rk3576.c nor defined as a fixed-clock node in rk3576.dtsi.

If a board DT sets rockchip,clk-src =3D "rc", rockchip_pwm_v4_set_clk_src()
prepares the orphaned clock into ddata->core and clk_get_rate(v4->core)
returns 0.  rockchip_pwm_v4_round_wf_tohw() then rejects every non-zero PWM
period with -EINVAL.

Should clk_pvtm_clkout be defined, or the parent of these three gate clocks
fixed in clk-rk3576.c, so the rc clock reports a non-zero rate?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223035832.3903=
082-1-damon.ding@rock-chips.com?part=3D6
