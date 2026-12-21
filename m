Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846259;
	b=dcEPAgyoa7dBm7UbjCx6PaLmFgSUtQaBbZYcm43Zlv8hyCP6ZI5aC5TMQc9Ehn0zCxd1
	 ttFb1luCl7EyCk3/ZPtcQr3nPc/h90YjOt6SrvrPYX68cJOCrJ4pSJA9GiRT41e5pg22Z
	 nAQuYxDAMb+xGDuzRXif416P3BR33n4ruBNFPaJNXXSLnRkSdyxn7WAoh910IFQOyWezb
	 HKhGVbvb9wsFOaga9Ttr1V/fY6nKZJR5J8iWtxN8cNsiBAdzU21+5aae4Ubu6bFnSroWY
	 bpUcwkblTSWh9CvHfemf0fDx6Bl22+pfDVtd9a4CtfzCdHZoHi74Z3rbYTpR0adtEbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846259;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HURl1Ts08Crp/ZOPnFDDCoY6t4yz/qMmCqEDvln5sOU=;
	b=EkmcYtBCfPzvM9B/XvYxw/dFmCWn1kUMdq/K1vu+JND+Q7zU3g6Fl6iQyZ7Lh57Ky0kg
	 xdCIYnEr4GOZ1JvrkRQ0udinLboOgZ69EbgVBNS8omN1DOA460zUnBh2TrejtkQjF6yll
	 55vjI/0I57a6qd+7lzS+MFv4LpIrTa9MgEnGG7Nq1HAVUY6AQlua4pk0vqNXt/w0ObQHV
	 q7Ol/ydvz0gHcIVl5AI4iMAPWzXMKcF4VNWSU58x7LcZnH2P9XwVlvrLGOmr9YwK3a4iA
	 lzbmtJ60JIVWymV8RjI2QT/j1+gmEyeMQI5W13uBxOU6UDWvbUFhek06qxPlDINu6Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MK0skK/A";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 159BA606A31A;
	Mon, 21 Dec 2026 09:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MK0skK/A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98B6C1F000D9;
	Mon, 21 Dec 2026 09:44:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846258;
	bh=HURl1Ts08Crp/ZOPnFDDCoY6t4yz/qMmCqEDvln5sOU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MK0skK/Az4Jw4xvobAg15iL85hzSz9BbUTiJkn8wVyEF2lLINCwF1+nLOJ3jW6d9P
	 PyUoL0PhVXtBa+BHz6Z5QX3QmYjRA3BZ3c7l2fRpVhqi1eU9xvcGC/hbQhloRtqRd/
	 zKH68FXP9Rt1z1dtLnBc6C6NkKkz5YBuHaQy52WDqO1PElJQaRXdG5lFNJqSRXXBvt
	 AEkjHwc6taLDhAZL4X35+1GPQpNou0WYRco7xz644trWnSP1wRqV7UtyzeDtHUMDLS
	 oPdce2Ex6zY6giNVeLIoeZxAJuQcgvsGeyoZqbKf2jPIWRnPzz5qGhaSIkvPchZzWF
	 rpvPVrRy4XRQQ==
Message-ID: <sashiko-outbox-281359@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 5/5] arm64: dts: rockchip: add PWM nodes to RK3576
 SoC dtsi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261221093424.3662272-6-damon.ding@rock-chips.com>
References: <20261221093424.3662272-1-damon.ding@rock-chips.com>
 <20261221093424.3662272-6-damon.ding@rock-chips.com>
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
Date: Mon, 21 Dec 2026 09:44:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: rockchip: RK3576 PWM rc clocks orphaned at 0 Hz
--

commit c941963eaf1f498d6fb32a51d898f855787e2a4d
Author: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

arm64: dts: rockchip: add PWM nodes to RK3576 SoC dtsi

This commit adds the 16 PWMv4 channel controller nodes across PWM0, PWM1,
and PWM2 to the RK3576 SoC devicetree.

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
Will the rc clock source work here when CLK_PMU1PWM_RC, CLK_RC_PWM1, and
CLK_RC_PWM2 are orphaned at 0 Hz?

In drivers/clk/rockchip/clk-rk3576.c, all three gates name clk_pvtm_clkout
as their parent, which is not registered in the clock driver or the
devicetree, so clk_get_rate() returns 0.

If a board sets rockchip,clk-src =3D "rc", rockchip_pwm_v4_set_clk_src()
uses it as ddata->core, and rockchip_pwm_v4_round_wf_tohw() rejects every
non-zero PWM period with -EINVAL.  rockchip_pwm_v4_read_wf() also records
a zero rate, so active channels are reported as disabled.

Should clk_pvtm_clkout be defined or the parent of these three gates
fixed in clk-rk3576.c before wiring them up as the rc clock input?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221093424.3662=
272-1-damon.ding@rock-chips.com?part=3D5
