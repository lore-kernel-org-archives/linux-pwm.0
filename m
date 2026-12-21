Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884242;
	b=3uEHU1TR+1xDzXvfMp/b8nW50wjKXs36Sw0Evti1UgmALHyjHgKg0fQS2q4wRLTXOv0L
	 6pgXJVtCTa76Sh2atvCRPEeaWDddUNAO3JQyknTfqqC5uBvPBf46z09OD37D9VF49+Ebc
	 PGuWcUSH+6OlfknaxrrFtwrTLE5lHd8AIjNs+ynCMV0xJ0Te1FfjhuAWaXFubjYC8+JQP
	 4dFX5xeTZGor75PtRuognvXjxO+rrHWlS1ZEIDCKPWGGLB1jZrOssfWYbAi3iw6QMfmO0
	 QDdOjTwxKTuzwnkK+vfOliDoUp9BCU62Gr0UF2iF5mNtVQ021vdGgNOcXmbWhNpf6Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884242;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uCg7uXNAc3Ll5Goi39coREwy7RFaCOzuxIIkB9cf7IY=;
	b=1L452UyPQm2RMw/l07frOv3BcNebzffkvjJfBaOlmCh3zPU/agIj9lQ37lkX62uBUWSy
	 8BHtYeIrR72yqo7ZSofpFM5LWm39GyqSDL4PepOXSdBeExOw483ozxYagWXVTtnbKDja0
	 0HN0h2nPCgVd8RamOjr8NNyr73O+o0eiVjrdWHGKfISHEUj0HWAJcGfeH9DQLxhAteDsT
	 ZIZCLyXtpAXqC46WN8b2371cS9WjVNycUqBW0eLQ4KIwa4Mg3xM29nBE3TtuFapDxvQwA
	 J4w2bvklV1YO9Ry76IY4jZtm73X8ftu42qT1k7AXfywmIkAbqnP/E99FemGW419Iz8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DBLCXKqZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 466C5606A33B;
	Mon, 21 Dec 2026 20:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DBLCXKqZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3E491F000DA;
	Mon, 21 Dec 2026 20:17:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797884241;
	bh=uCg7uXNAc3Ll5Goi39coREwy7RFaCOzuxIIkB9cf7IY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DBLCXKqZRrcLdYA0ck0gwS9i6hyjUmFvrRCI4bIfgy27z33gXlU3XjTaVidc76CgA
	 qUlJo6mveVUvN00W5KN0u6vxqcquHEF8eSVNtcYmzlOUNZQtqWiaXbVpzY6CQzDVAi
	 aUgI0aDHiJky3P1uvRCAc/Hw7TLFxd+zx/4c8cfQ7LdQYkB1PEySeesbhhSqyNIztZ
	 YLIfgnB6jOFQEapw+AJFs66e9xV+naUgt3peiMiqcuBzfcE+Qiy++APq/EsMpwKiae
	 QErLoCXUE4Tf8ctp9NADI7Z7rnZs9/mERn64ywal5Drs1YPWeHGmjnuD0yUCjU796F
	 MwQBFgPY33aUA==
Message-ID: <sashiko-outbox-283217@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: pwm: Add Qualcomm Shikra PWM
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taniya Das" <taniya.das@oss.qualcomm.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-pwm_qcom_shikra-v2-1-128cf98b2ad6@oss.qualcomm.com>
References: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
 <20261221-pwm_qcom_shikra-v2-1-128cf98b2ad6@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 20:17:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: pwm: #include before / { breaks qcom,shikra-pwm
  example
--

commit 39bafb57900b7f592b58e44ba204107e9c9ee305
Author: Taniya Das <taniya.das@oss.qualcomm.com>

dt-bindings: pwm: Add Qualcomm Shikra PWM controller

This commit adds the devicetree binding schema for the Qualcomm Shikra
PWM controller.

> diff --git a/Documentation/devicetree/bindings/pwm/qcom,shikra-pwm.yaml b=
/Documentation/devicetree/bindings/pwm/qcom,shikra-pwm.yaml
> new file mode 100644
> index 0000000000000..5ae9f2e1b48ac
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/pwm/qcom,shikra-pwm.yaml

[ ... ]

> +examples:
> +  - |
> +    #include <dt-bindings/clock/qcom,shikra-gcc.h>
> +
> +    / {
> +        #address-cells =3D <2>;
> +        #size-cells =3D <2>;
> +
> +        pwm@4700000 {
> +            compatible =3D "qcom,shikra-pwm";
> +            reg =3D <0x0 0x04700000 0x0 0xa01c>;
> +            clocks =3D <&gcc GCC_PDM_AHB_CLK>, <&gcc GCC_PWM0_XO512_CLK>;
> +            clock-names =3D "ahb", "core";
> +            assigned-clocks =3D <&gcc GCC_PWM0_XO512_CLK>;
> +            assigned-clock-rates =3D <9600000>;
> +            #pwm-cells =3D <3>;
> +        };
> +    };

[Severity: Medium]
Does placing #include before / { break make dt_binding_check on this
example?

dt-extract-example only treats an example as an explicit root node when it
starts with / {.  With #include first, it wraps the block inside an
example-0 subnode, where / is not a valid subnode name and dtc fails with
a syntax error.

Even if / { were extracted at the top level, this is the only example in
the binding and it omits compatible and model on the root node, which
fails root-node validation.  Since pwm@4700000 has a 32-bit address,
dropping the / { wrapper and using a 1-cell reg =3D <0x04700000 0xa01c>;
avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-pwm_qcom_s=
hikra-v2-0-128cf98b2ad6@oss.qualcomm.com?part=3D1
