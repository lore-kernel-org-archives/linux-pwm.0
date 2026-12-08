Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698698;
	b=z79qGojkCUW2ufAazxzmiZpl+gfbAQE63c69gF3qa43uGWvqwGSxw3IqOYYt82bMgZNL
	 H90QWYOlav7qikY8zgpMsU777R/Kz5Kd9MdY7YMoknoWB8179wiWoQi0NWukQ7RXvNGg2
	 N2G51jwUJ6IIHimDIJ3J1VYbOP2gfuh+z9hZD81GTwvX9R/j9PnnBqTlEA74rJ+/ITXel
	 7QS5aG+B7g73F0KzR77pNae1xL5e6hQ/jJHAJVaAseL2ueONJFEHWlSJOiHIRFeqaj2wZ
	 hpQeBHHKKAUjOhMQOG6N/MsRVzwBiCyNFiO1yRAhtIU8gLt60OydVm7K23RiOx9CMlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698698;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5tIMm04nAXyum68Uc6I0ZwBhyrEC22Bpb3lVvYkVbGg=;
	b=09ylKQw4HPo3rmnoVqsP19insrkDSqfUhkh9prB91vALmyqc9Mpkt/CgSI5vHjuWVKao
	 Aw3syO352/lvjXnAvDx+BmfEnx3HKJk8tObWqxjRWv2YcX0hL9dQ3xGqErrZYtukhrnUt
	 Uvw9EwzXSxpe64G3U2Cp+tqoaTQF3V4vFl2x0NU7aZLoe9yQb6e9Pfh0JXlQBGiRyQZxo
	 LgIcQk0fr2Rq+u6Ikx8CtFM0nSIg+EgflJoooMw4pSgm7UxTj+AN+jaVXZsA4Wca3dEoh
	 rvIRtM+WxFhonbDpAoFK4OHoPdJtQMtLv/LPkwuK22Og7d9VGTMd5oNnZ2GWSr1+dvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNcYRP4z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE08606A31D;
	Tue,  8 Dec 2026 02:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNcYRP4z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C710F1F0092B;
	Tue,  8 Dec 2026 02:58:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796698698;
	bh=5tIMm04nAXyum68Uc6I0ZwBhyrEC22Bpb3lVvYkVbGg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nNcYRP4zfrWpNDLGl+LCOBWCM2QRPxp0mbkXRrWiSUJm0lEpkyyBQhvlMZ7QFVQFC
	 zp754hPj4hw7qBybXDMn7P5U8AAJyegMm2vrfzlzyxMx6zDmg42VWJuMvIT4tttmwN
	 xURXUF8ZloyxzQpIUiinzaBfIHvAR45TUR5daienbeWdfLTZt24I3UFGbFYFNlOEgL
	 zzUHW2QqjnAH0x4eO4g/Ojvx/v7kzNoc9BWvu5lUBmxDQ2dnPvOR1kqErmXQSlRa10
	 dF38sseeGUF3zzMe/l6df44wJiaERpLJ9qw6qMwf975PiF3QNMyG4hVZ6pYm4Bnn0B
	 coD1NIG1pSpkA==
Message-ID: <sashiko-outbox-255664@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RESEND v25 2/2] pwm: Add OpenCores PTC PWM driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hal Feng" <hal.feng@starfivetech.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208024320.3435-3-hal.feng@starfivetech.com>
References: <20261208024320.3435-1-hal.feng@starfivetech.com>
 <20261208024320.3435-3-hal.feng@starfivetech.com>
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
Date: Tue, 08 Dec 2026 02:58:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pwm: ocores_pwm_runtime_resume() calls probe-only
  dev_err_probe()
--

commit e33aa047925b2cb268309632a35c39b69d9969e5
Author: Hal Feng <hal.feng@starfivetech.com>

pwm: Add OpenCores PTC PWM driver

This commit adds a PWM driver for the OpenCores PTC IP core, with
runtime PM and system sleep support, along with Kconfig, Makefile,
and MAINTAINERS entries.

> diff --git a/drivers/pwm/pwm-ocores.c b/drivers/pwm/pwm-ocores.c
> new file mode 100644
> index 0000000000000..567239a330f0f
> --- /dev/null
> +++ b/drivers/pwm/pwm-ocores.c

[ ... ]

> +static int ocores_pwm_runtime_resume(struct device *dev)
> +{
> +	struct ocores_pwm_device *ddata =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	ret =3D clk_prepare_enable(ddata->clk);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to enable clock\n");
> +
> +	return 0;
> +}

[Severity: Low]
Should ocores_pwm_runtime_resume() avoid calling dev_err_probe()?

This callback is wired into ocores_pwm_pm_ops via RUNTIME_PM_OPS(), so
it also runs outside probe context on runtime and system resume (for
example from ocores_pwm_apply()).  dev_err_probe() is only meant for
probe paths, where it suppresses logging on -ENOMEM and records a
deferred-probe reason on -EPROBE_DEFER.

Logging with dev_err() and returning ret directly would avoid calling
the probe helper from runtime PM context.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208024320.3435=
-1-hal.feng@starfivetech.com?part=3D2
