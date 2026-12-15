Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337358;
	b=UPXo3c23ftL1pfL28kUPxFNA8tViQE00NMDO7bMspsURZbjlqzxT/+/8C4/RWDDItUW6
	 EmFzMyhGrotbKqgS25pOQB1fotC0MPKTuKAveSH6Q8n7OoK2Q6YTRJ2GGuCTkig/7veS6
	 nLJVW6cgh/ABthwL2qQh1iDbv806/Kg1YN/BrMMw5iRkmVddb42IQCdORctCgOm6UuhmL
	 X8dQFmY8KGazaqslILy1sp8UFharC/9AbRowUXcBBirB6lABKNVbhTvUJHLNPei5EQMUy
	 P/y/bkurr3HMhtNZNmZ2z9YfL1ion4/o/gtaMf1FfSqUixtmOpwgz8JWVhCPWeMv+Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337358;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o5QC+bEkY+rB8ethUiIOm0E7IMB4jX0VYf/r70qRUII=;
	b=kCNhHDMuNidF7ZxHjEnWZX9sDs0e+/6UPsfrqG+PfYuw2b1RfMqyvo8fc0kNVcjGJtEe
	 QR0W4C12T4OVng5tSQO27erfs2RUIBlm7f34modOGeqmFyi95N7+jxIEXBOpExJ7EspT6
	 THnas1T0VSoKLhFyFUEzVs6/slvGiZhj1Td9+eGERPWt0tQGlv379ehNjkd8hsnOldcth
	 CcSUCzCqFX+udRSZxt+0cLeQkR7M9gjg0zFAGYrz8bWmFfN7FbTSTEg0NNDGN+L5EjYq7
	 dSZlTIlJPvDK2EQbtNI8JX4gB2NR/+s+XSFEMHxaQx+xO+VhG9yE1WeWi/oQC7N6Y+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0e4pnI7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91571606A332;
	Tue, 15 Dec 2026 12:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0e4pnI7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BCCC1F00936;
	Tue, 15 Dec 2026 12:22:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337358;
	bh=o5QC+bEkY+rB8ethUiIOm0E7IMB4jX0VYf/r70qRUII=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c0e4pnI7kO6QP+1wYVDpoKRs5ZFt+My4YBktKtiIeA7jD+jtsM1YSepO5rbrKlRwM
	 rA4vcO+ByADyf1DCo6twVn8CtfT4A+E2g0S30YTWduNwzl+CWTgrmgDXImRtkG4SLQ
	 rVc4ktfQ32aZHhzX+Ht//Kq6CUZ70gRZ2xJYyjnRjMsn96xhuosi81mSFFKdWWkTFp
	 hP2dbH4yAOXxRpU6k52V9j/mdcO/loyWC8xAxVfaTggYPR0+rKHmRWDgnu0sLU3Vm2
	 PebX/2Z02Tc6C9vK1aDBt+5IccjbRaRlNVX6oDNFIdZg3BuyyQfh/Rv0TpxFfupo9Z
	 SzaDOdOR6lqQg==
Message-ID: <sashiko-outbox-270578@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 5/5] arm64: dts: rockchip: add PWM nodes to RK3576
 SoC dtsi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261215121235.3176738-6-damon.ding@rock-chips.com>
References: <20261215121235.3176738-1-damon.ding@rock-chips.com>
 <20261215121235.3176738-6-damon.ding@rock-chips.com>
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
Date: Tue, 15 Dec 2026 12:22:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: rockchip: RK3576 PWM rc clocks orphaned with 0 Hz
  rate
--

commit 9a92e35693542d494719664506b5a57a73325983
Author: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

arm64: dts: rockchip: add PWM nodes to RK3576 SoC dtsi

This commit adds 16 PWMv4 channel nodes across the PWM0, PWM1, and PWM2
controllers to the RK3576 SoC devicetree.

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
Can the "rc" clock source work on these RK3576 PWM nodes without a register=
ed
parent for clk_pvtm_clkout?

In drivers/clk/rockchip/clk-rk3576.c, CLK_PMU1PWM_RC, CLK_RC_PWM1, and
CLK_RC_PWM2 all declare "clk_pvtm_clkout" as their parent, but nothing in t=
he
kernel registers a clock by that name, leaving all three orphaned with a ra=
te
of 0 Hz.

If a board DT sets rockchip,clk-src =3D "rc" on any of these channels,
rockchip_pwm_v4_set_clk_src() selects rc_clk as the core clock and
rockchip_pwm_v4_round_wf_tohw() rejects every non-zero waveform with -EINVAL
because clk_get_rate() returns 0.

Registering a fixed-clock provider for clk_pvtm_clkout or fixing the parent
in clk-rk3576.c would allow the rc clock source to function.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215121235.3176=
738-2-damon.ding@rock-chips.com?part=3D5
