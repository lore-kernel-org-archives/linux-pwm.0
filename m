Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278880;
	b=cLmgXGUbtsH/oGr9JResg0SqvE03zYKnC3ncTqaHAsBS3B097/w4g4rJp5Q8+M01gw0T
	 vV4ObfoWijHSof7Fvt2RQ1JCPOW+yAXi6AazmybAED8r57fFPyRDzz/HVSjdr9EzvwBCx
	 7u2ESwmO77rU+yrDX1Yjogl66QocXl3huW2OCzvB4PvvRVYnHSRILNrSkAFr4LnnsKsrP
	 PV/z1FqI0twlUvNuuHlIxMi2hGlKgcc+9qWwcmmdPA9jhh7h1KhUTXX66dA92gghNRVkO
	 0Osw77coFFIIBEt6Iz92NWwbg/wB48RyRcI7FsoFFtVfBZx0n++hC2P1Ux1zeiOBi1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278880;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q5GlCsuLkktFxagr4QYc+5GqaG5KCt8sZjn9pHL1IkU=;
	b=a5UMXiWHFaTjYnhnIcUU46JeZpd/gNFbZ1yR1b3NvDva5xlRCUuDJ1SGO2PQMiTajPu1
	 BeTzuiIvmCeCb6G64hEYjSl3Ja6Ir1w355mwSbM3xn44D6jzheV4r2lbKdFyILCHk1jA6
	 j+VRGxR4Ia5f3qfSt8TYP45ycLDV1i9bvmYCheNSgrZ16d1ZoiETOGdgdreEjCykYbU7U
	 hLH08KqGODoptdgv0rYPp18rQ15z9oL0vlrloZ2rNlNGoxOoigbpydMjUHXut8sBfdTnD
	 zB7cM25ajBcT+xTx2sPMjmb0EW+2XDQK6E2Fb/V3w/MtgnbQ16XJpZNYbhcAjdkoLPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aug72eL1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD52606A329;
	Mon, 14 Dec 2026 20:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aug72eL1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 937AD1F00936;
	Mon, 14 Dec 2026 20:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278880;
	bh=Q5GlCsuLkktFxagr4QYc+5GqaG5KCt8sZjn9pHL1IkU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aug72eL1qNWYK3V1aU+z49Bb282US+J5l2dE2LJVhyFCFqnFvHYWwStvaTKPhHYGk
	 dwGmW54cHP2buxHvnOEfdvH2eQW6L89V7MBV+riKEL9zoUoRxvSi7U83eo6HYaBu15
	 P4jJ8Inuxn/JUkbmrt/vgZNs3yDe6T5/PBdpzosrqRxgAPa3EZFNpr9xqNPPjPmQqa
	 pamkWnDxqEeGSznkyqFegUSksnlMCVMe4Ui1nH9bOaFhTDwBNVy8E7OkaBDK2kJrUZ
	 BVVehECdxG4GVtfuohMpZ8HkJE4dL4PgV9ATuHyIWEOAt8g+96ab4a63pTVekNh/qm
	 OKJh3LchszIbA==
Message-ID: <sashiko-outbox-269405@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/3] arm64: dts: amlogic: a1-c3-s4-t7: Add bus clock
 to PWM controller nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261214-add-t7-sys-pwm-clk-v5-3-72108de3dd4e@aliel.fr>
References: <20261214-add-t7-sys-pwm-clk-v5-0-72108de3dd4e@aliel.fr>
 <20261214-add-t7-sys-pwm-clk-v5-3-72108de3dd4e@aliel.fr>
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
Date: Mon, 14 Dec 2026 20:07:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: amlogic: third PWM clock breaks pwm-meson without
  driver update
--

commit a18d2518649d639fea877b67eee080fc00cd0809
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

arm64: dts: amlogic: a1-c3-s4-t7: Add bus clock to PWM controller nodes

This commit adds the system bus clock as a third entry in clocks and sets
clock-names to "channel-a", "channel-b", "bus" on the PWM controller nodes
across the Amlogic A1, C3, S4, and T7 device trees.

[ ... ]

> diff --git a/arch/arm64/boot/dts/amlogic/meson-s4.dtsi b/arch/arm64/boot/=
dts/amlogic/meson-s4.dtsi
> index a0b47c505ab53..8f6bc50ad25cb 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/meson-s4.dtsi

[ ... ]

> @@ -721,7 +729,9 @@ pwm_ij: pwm@60000 {
>  				compatible =3D "amlogic,meson-s4-pwm";
>  				reg =3D <0x0 0x60000 0x0 0x24>;
>  				clocks =3D <&clkc_periphs CLKID_PWM_I>,
> -					 <&clkc_periphs CLKID_PWM_J>;
> +					 <&clkc_periphs CLKID_PWM_J>,
> +					 <&clkc_periphs CLKID_PWM_IJ>;
> +				clock-names =3D "channel-a", "channel-b", "bus";
>  				#pwm-cells =3D <3>;
>  				status =3D "disabled";
>  			};

[Severity: Medium]
Can adding this third clock break pwm-meson probing when this DTS change is
merged or booted without the companion driver update?

Since 6da6d8beb27e ("pwm: meson: Use bulk API for per-channel clocks"),
meson_pwm_init_channels_per_channel_clk() fetches all clocks with
devm_clk_bulk_get_all() and returns -EINVAL when the count is not 2.

Without commit "pwm: meson: Add optional bus clock for S4 PWM", all 22
updated amlogic,meson-s4-pwm nodes fail to probe, breaking active consumers
such as the boot-on vddcpu pwm-regulator on meson-s4-s805x2-aq222.dts.

Because arch/arm64/boot/dts/amlogic/ and drivers/pwm/ are merged via
separate trees, taking this patch independently breaks the soc-dt branch,
cross-tree bisection, and older kernels booting a newer DTB.  This should
wait for the driver patch in mainline or share an immutable branch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-add-t7-sys=
-pwm-clk-v5-0-72108de3dd4e@aliel.fr?part=3D3
