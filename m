Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346383;
	b=JSLlEi73Qf8xd3WICadFwlQ+szvfS6EQOCDYZJQQvzgt4mCnVHqa3K9HbvHOUdMzIhmK
	 zd3xn+n/O1ZvEK1y52UzEeeU/0rtsA0qeSFmELEoJ0R5DWoSTWptV0khJJC7oYsODfDDE
	 f9cy/Ap+Z1xPISozwG7g0MocEKWUgmxoMI6s40PjpK7UBStD7ylVU+1pyQ+RjA4JZ7qzF
	 osUzD+fI6zAzlCyu/XCqfSXmEmwpYiCrsfP5y18hAD0MkYRz1x6LUd1DlgZf1jcJWIqNc
	 ycQD5eXq3Ia58BjEfp8PXSOBf4pJhem3+/5DwANMVnVRbl8i1cGvuXwSSQ6dFJVsj5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346383;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sXaBLpDZavyJPj9gQd1WVkvtscwqGG43s5m093wCvVA=;
	b=CoQuRdHrg/MiAhF2B7ickIWIRvZsbHVKs8i42xxRT9FVkmFV/h7FWC409IxEw3F7bt07
	 YBWrLxYdZg9vAtwsO44XfqpAFyIST9+c5AxuDZkDVALO/D7dALJgV8hwEMlHOfDvc2ee8
	 rP/nFlfKXohBjZYU+BmFoUwJxd3+4DsTkW8y/orAL7rAKlITlrPDa8GSLQcwJuAwsy9Ox
	 NlThll1i1Yxq+E/LA31QddBrYn6BSxd7K35a8s/NmLezOgAKEsCROmZUYAr9bPptCOXWr
	 vTt0XbKy4XTGLHnV+ydO5kDaGLeffkNMWpwvC2t8i/xbHF+c8WbyT+kxtKT2+u9K4tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfWlqobm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B8FE606A31D;
	Tue, 15 Dec 2026 14:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfWlqobm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6CAD1F00936;
	Tue, 15 Dec 2026 14:53:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346383;
	bh=sXaBLpDZavyJPj9gQd1WVkvtscwqGG43s5m093wCvVA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QfWlqobmv3BBzJtaHPBRYgv4wNAN1Tg8tGSWAOCyy1Gqvt36+9LbUWl13kLLc+zYj
	 ipZ4t8o5SmLUw6QmMEDRg8Jt8QLv93nn9XMAF6Kb7+4a/EI3w0hW4Qq9n2otWByx0Q
	 OfqzpANH9aAWX+A6xpOj6PdKWoO2lLtPuYyhbieZVKvZTizO5AATvznLpLiMtrZqwO
	 EYpB8CiOuyeZdkRQJP/orUHUxvmoo4+Y4C4dWziwriXSywtQipFPLkiRIigOnxqE8w
	 IM+kqj4FhP4ENAzboTAQAxtFHCvzjG0UOgQNV9QL1O5ZdAguIOS5pMDRzmow87+ebl
	 2r8DQnPDWD/xQ==
Message-ID: <sashiko-outbox-270884@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/3] arm64: dts: amlogic: a1-c3-s4-t7: Add bus clock
 to PWM controller nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261215-add-t7-sys-pwm-clk-v6-3-1424cd414ba5@aliel.fr>
References: <20261215-add-t7-sys-pwm-clk-v6-0-1424cd414ba5@aliel.fr>
 <20261215-add-t7-sys-pwm-clk-v6-3-1424cd414ba5@aliel.fr>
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
Date: Tue, 15 Dec 2026 14:53:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: amlogic: third PWM clock breaks pwm-meson without
  driver update
--

commit 8722c578d35a6798dc3bdaee5afe819ecd75de8e
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

arm64: dts: amlogic: a1-c3-s4-t7: Add bus clock to PWM controller nodes

This commit adds the peripheral bus clock as a third entry in clocks and
adds clock-names ("channel-a", "channel-b", "bus") to the PWM controller
nodes in the Amlogic A1, C3, S4, and T7 device trees.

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
Does adding a third clock to the A1, C3, S4, and T7 PWM nodes break
meson_pwm_probe() on kernels without the companion driver change?

Since 6da6d8beb27e ("pwm: meson: Use bulk API for per-channel clocks"),
meson_pwm_init_channels_per_channel_clk() calls devm_clk_bulk_get_all() and
fails probe with -EINVAL when the clock count differs from chip->npwm (2):

drivers/pwm/pwm-meson.c:meson_pwm_init_channels_per_channel_clk() {
    ...
	if (num !=3D chip->npwm)
		return dev_err_probe(dev, -EINVAL,
				     "expected %u clocks, got %d\n",
				     chip->npwm, num);
    ...
}

Because arch/arm64/boot/dts/amlogic/ changes normally merge separately from
drivers/pwm/, applying this patch without commit "pwm: meson: Add optional
bus clock for S4 PWM" already present causes all 22 modified PWM nodes to
fail probe, breaking consumers like the always-on vddcpu pwm-regulator.

Should this DTS update be deferred until the driver change is in a released
kernel, or have the cross-tree dependency documented in the commit message?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-add-t7-sys=
-pwm-clk-v6-0-1424cd414ba5@aliel.fr?part=3D3
