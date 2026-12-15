Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337543;
	b=2IEC9aUsfnzI2iu/j5FXz4+y4CP7nAeQBNOUR3ANCd7Dyu+xkORs398MkErCnvvGjAh1
	 FKOIG0oXfmulEQ4of27ZtuS4QpnEd2j4rYD6hnFxDQ9OONacYEQkfWlz+baotRYd9qGfM
	 SADW8xAvnNKMZJ3QIoSZssBsi/9jrsxY/2UGjCSWiP1bm2fXSoC/eR229dBj/TdFCEMZw
	 dS244oUXcmyhWeKmHqxvEjmyzBaJZULSrgrW9zgWr5FsmYGI/PqsgyTmWiWkR/TFJ7OqB
	 qWi5abi9Rz5HXPVYe7igSQEyDdK8MvY7VVQu3wXRgvtWPq8qXKd8Qp0lN1jMML8i6ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337543;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+3cemRhHyw70khjwds212bsvnBNC9+rzsmo9xHBRs2g=;
	b=Ts2DDju2rnv8ia7wI0dyDlA/6skcVDk6b/vmEGZd41hZhu0uZCB65AjiDIODS4lBMl6y
	 zti8eBqCjlfbzXQSDG7fBXPxwLhS1VSUxvjpACNmojcBJRIrfkNMXYkLa5qk5BznTiumC
	 0ouNfQkUab/EbBwPhN0pSCscitcjPiz9vYJgFUIrX2IaixU86/Vq5LsnRxfEmaDw6QSiS
	 R/KPXfBqhMwEuWTSuuSU63tAKPv8ZwDYqBHETOXzm//YjHbenhyRLh/zXcXRQ/W2LorsK
	 0gfD4dTyg51p0p9BhdfobdkwPwe/P0v5OdwlTeepSsn5iFEdnTQFmpr32vHd/tzgn6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C6K7iVKa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF156606A31D;
	Tue, 15 Dec 2026 12:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C6K7iVKa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BBD71F00936;
	Tue, 15 Dec 2026 12:25:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337543;
	bh=+3cemRhHyw70khjwds212bsvnBNC9+rzsmo9xHBRs2g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C6K7iVKayYrr+zQpo1nkLCLaAefjTC8CN8zf6dhjGhcBoQ7GhZYOerYFMY2ZbXvTJ
	 GvIXBgZqiYg51QXbFeWNnfHHngfwwKOj7gK+5WL2IxNF2WUHOVAhwUuzYfxINajnXg
	 ORCvZSoY/RvbqAAFUHrnHl3h088pHYyKSrGGuifWwRCef3tjN6r8WPPacWsfNYcNeu
	 xEen3cY3nKwT2j8twpwgywrUQ9rti/2li01ZjUXPb19ERutNFUvmZ7VMwQAU0g+dR7
	 OpPOmD8Rnf1jvemrvRB0nRVGBX3xGUcZ8UU2QiBBRBddZQtx/RJsRaglLeKJUC0CIS
	 RiibdcR0sW2yg==
Message-ID: <sashiko-outbox-270584@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/5] dt-bindings: pwm: Add Rockchip RK3576 PWMv4
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261215121235.3176738-2-damon.ding@rock-chips.com>
References: <20261215121235.3176738-1-damon.ding@rock-chips.com>
 <20261215121235.3176738-2-damon.ding@rock-chips.com>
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
Date: Tue, 15 Dec 2026 12:25:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: pwm: underspecified ab-counter two-input
  representation
--

commit 35ac96286565638830f2d5f44882e5d05a7d2049
Author: Damon Ding <damon.ding@rock-chips.com>

dt-bindings: pwm: Add Rockchip RK3576 PWMv4 controller

This commit adds the Devicetree binding schema for the Rockchip RK3576
PWMv4 multi-function controller and a MAINTAINERS entry for the Rockchip
PWM subsystem.

> diff --git a/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.ya=
ml b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
> new file mode 100644
> index 0000000000000..559cedbd884ec
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml

[ ... ]

> +  rockchip,pwm-mode:
> +    description: |
> +      Select the function of the channel:
> +      - "pwm": PWM signal generation (default)
> +      - "capture": measure the durations of high/low levels of an input =
signal
> +      - "freq-meter": measure the frequency of an input signal
> +      - "ab-counter": count edges of A/B phase signals
> +      - "ir-tx": infrared transmit
> +      - "ir-rx": infrared receive
> +    $ref: /schemas/types.yaml#/definitions/string
> +    enum: [pwm, capture, freq-meter, ab-counter, ir-tx, ir-rx]
> +    default: pwm

[Severity: Low]
Should "ab-counter" be exposed in rockchip,pwm-mode before its two-input
representation is specified?

The binding models each node as a single channel, and each RK3576 PWM
channel in rk3576-pinctrl.dtsi maps to only one physical pin.  Counting
A/B phase edges requires two inputs, yet the schema does not define how
the second phase input or paired channel is attached.

Committing "ab-counter" to the DT ABI now allows incomplete DTS nodes to
validate and risks incompatible binding changes when support is added.
Consider dropping "ab-counter" from the enum until its two-input
representation is specified.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215121235.3176=
738-2-damon.ding@rock-chips.com?part=3D1
