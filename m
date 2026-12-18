Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605552;
	b=bljlJgDAgHVkOVhb/ZBnKuT76Hbf9Odoh+0wiIc/OfreMpWx+prxBftS4PXah45YwPJV
	 TZPOvtzS93YhcWH3pYssYI2FRldmzfciqWCvs2XN/Er1JIz07//Kz2CnTpHwTzzotcizY
	 66LgjavPCzc0UpCy3+Cb0i3H+7PpOtAKsYz2C2WqRBJTLvEEPMklY1isVNWXjxK9K8N5l
	 /Wdpw/kuBEGkbxwaEopse2rttkMdWFfEW8o1J71hpDbfLJRfzCwHhf2kwQEzSuO2K/xqe
	 N3ExQ+a/EjNmxU+qinKZLB/tFe5ljFyShpzW0xGIihd/NfQCN1opTJ1ajER+fpWJSTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605552;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gSpqNUfwQTLG/QXe7bFEnSJLbAroC20dThvKGE8Uw3U=;
	b=F2XFmBh4c50nrAvpXUw2C/joXrZ2Zs6FASHdYlOvjDNcfjaggm3NWAEUMw1+JILHuQqK
	 4/6GP3Isve/pESry/WtRYBc9pddJbuzJw4nHRslv8kBDhxvXlFc1OzGjtI+W/V371dKZC
	 pYzQFjgnU0jOW5r9VgIg16MwoNFKoKfl6Be53j5nk4WMdWwClW6s6K18vZPQLsFv1z9CQ
	 xQCKQcduxS1uqjj7oqU35c7Pvf8erf6OyipkPl/MYIADLFWBj4MGxgcJmzto0YHZkWEtD
	 mgI/hZOhMqYTEoCZOuQK0SlCChMpU8ahs+A4Dy1uYPVLXmS0atSZEbbKnttonxKNrHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjJiCs7Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5BDD606A32F;
	Fri, 18 Dec 2026 14:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjJiCs7Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 030DF1F000DB;
	Fri, 18 Dec 2026 14:52:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605552;
	bh=gSpqNUfwQTLG/QXe7bFEnSJLbAroC20dThvKGE8Uw3U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HjJiCs7QAQjwlMUbnMGRcyxIxVBhOagNZBr0cGu+ZGXDqdG/3ez+/QxORUXN+faA8
	 1nxJD2xNtkTMjR2DEStrVnVLF1h2YxcOK0V/z21itBXgoK4QvmcgHDrlR2198jtNTu
	 ludT/Wvb1C0VSjNFUnxgu7jFAzJd7Ds5ZwD9+vsEqQOraxJIbCmsCdFeRkFA8ouDPt
	 BqGgo7A0fxKLt3004gOstIORh7XF1YP8ocsnzYRBSylzXQaW4jGStGwDeXB4bu2qHA
	 scRCxlF7qJzfGrwRc55SAu/MrFIOk5/bE4gLN3gwAOG+AjSU9vaOfyeG1nT1/YBSub
	 6uVg838XYtk3w==
Message-ID: <sashiko-outbox-277965@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] dt-bindings: pwm: st,sti-pwm: convert to DT schema
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charan Pedumuru" <charan.pedumuru@gmail.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-st-pwm-v6-1-59852fded6cf@gmail.com>
References: <20261218-st-pwm-v6-1-59852fded6cf@gmail.com>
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
Date: Fri, 18 Dec 2026 14:52:31 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] dt-bindings: pwm: non-canonical property order in
  st,sti-pwm.yaml
- [Low] dt-bindings: pwm: example enables capture channels without
  capture clock
- [Low] dt-bindings: pwm: clock-names allows duplicate and unordered
  clock names
--

commit cfa582120ee17d2f8697ca33fe73c6cf0fb6291d
Author: Charan Pedumuru <charan.pedumuru@gmail.com>

dt-bindings: pwm: st,sti-pwm: convert to DT schema

This commit converts the STMicroelectronics STiH41x PWM/Capture controller
binding from text format to DT schema YAML, updates the compatible string
to st,sti-pwm, and drops pinctrl-names from the required list.

> diff --git a/Documentation/devicetree/bindings/pwm/st,sti-pwm.yaml b/Docu=
mentation/devicetree/bindings/pwm/st,sti-pwm.yaml
> new file mode 100644
> index 0000000000000..3ca999f0d5d5b
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/pwm/st,sti-pwm.yaml
> @@ -0,0 +1,92 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: st,sti-pwm
> +
> +  reg:
> +    maxItems: 1
> +
> +  "#pwm-cells":
> +    const: 2
> +
> +  pinctrl-names:
> +    const: default
> +
> +  clock-names:
> +    items:
> +      enum: [pwm, capture]
> +    minItems: 1
> +    maxItems: 2

[Severity: Low]
As reported by Krzysztof Kozlowski on v4 [1], does this clock-names
definition allow duplicate entries like [pwm, pwm] and reversed pairs
like [capture, pwm]?

Object-form items with an enum validate each element independently.  A
oneOf matching either a single-item enum [pwm, capture] or the ordered
pair of const pwm and const capture (as in pwm-amlogic.yaml) rejects
duplicates while still supporting pwm-only, capture-only, and both.

> +
> +  clocks:
> +    minItems: 1
> +    maxItems: 2
> +
> +  interrupts:
> +    description: IRQ line for the capture device.
> +    maxItems: 1

[ ... ]

> +required:
> +  - reg
> +  - compatible
> +  - "#pwm-cells"
> +  - clock-names
> +  - clocks
> +  - interrupts

[Severity: Low]
Should properties, required, and the example node follow the canonical
DT binding order (compatible, reg, clocks, clock-names, interrupts)?
Here clock-names precedes clocks in properties and required, reg
precedes compatible in required, and interrupts precedes clocks below.

[ ... ]

> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    pwm@fe510000 {
> +        compatible =3D "st,sti-pwm";
> +        reg =3D <0xfe510000 0x68>;
> +        interrupts =3D <GIC_SPI 128 IRQ_TYPE_LEVEL_HIGH>;
> +        #pwm-cells =3D <2>;
> +        pinctrl-names =3D "default";
> +        pinctrl-0 =3D <&pinctrl_pwm1_chan0_default
> +                     &pinctrl_pwm1_chan1_default
> +                     &pinctrl_pwm1_chan2_default
> +                     &pinctrl_pwm1_chan3_default>;
> +        clocks =3D <&clk_sysin>;
> +        clock-names =3D "pwm";
> +        st,pwm-num-chan =3D <4>;
> +        st,capture-num-chan =3D <2>;
> +    };

[Severity: Low]
Does this example fail to probe because st,capture-num-chan is non-zero
while only the pwm clock is provided?

sti_pwm_probe() in drivers/pwm/pwm-sti.c calls
devm_clk_get_prepared(dev, "capture") whenever st,capture-num-chan is
non-zero and fails probe if that clock is missing.  The example should
either supply both clocks or omit st,capture-num-chan.

[1] https://lore.kernel.org/r/20260626-daring-daft-shark-d33234@quoll

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-st-pwm-v6-=
1-59852fded6cf@gmail.com?part=3D1
