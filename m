Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450157;
	b=DJLbWZdls/8PymPCccR1Z7nXcbI5+RWh/+emvxXoMhDFsJ8XWMsGO2mTrfug7dwJSeXz
	 1G11Rm9kRN1y47ge2Hia/C4FrVEW3EE4xgjU8LZlEKnE1ZNogjSx3Q8zip6MpPzYjP61R
	 DvYeoG5QSgfagSwA2mQ66I37XfYMKLnsaM55GzW9DrcCGa2DJnfDbJbyRoNvhv/fx0QRo
	 GW8fVsMJ6i4ayDfEzKGan/c/tIll6hviVqDocOLQ1prsDbZn0J4VHsaOyM01igp0ITq+y
	 gDpNOL3oBJbEq2f9jS08gIjlZavgg9KfT23Q+rQj+hhJyjcbCCuEq8xadESKq/0QbJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450157;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dHOYokaB9iN8pFoCRelmR3Uc41qmPafAj8MfITXIJ9I=;
	b=liOK/MzdzxsAdFk+PfBPB4WjeQ1K9esgkrFVEZgLbS1MjmBtk0vw4G7Ly+8T86nw4CCi
	 j42NcsPCRw6PqEwz9wMrGmfcU5x7+7Z41On/+zLm9Gt4x/ISx4XNjquXn/HszZ3SrCLn5
	 GLrRfI96gc98kaAKIeeoqjqdgRBK5+3oRdaG7MNlQWfsGmX5EDn0RRNdUyWZxp8vL7k0N
	 KsQ/tYNqoBm5k2ipHd8ra6hQ8+0RTn3SLQE0S5LwrtBQooVzTErfemMc7lBu+Lx1hnYVi
	 Cy3MGlJgPNJgjrI8Tv7ALPwACIdNNqVG8AkJ0fS5obT8SSVQzC9v6oFczqi13xcw7Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+xC3vRG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A382606A31F;
	Mon, 28 Dec 2026 09:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+xC3vRG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0FB81F000D9;
	Mon, 28 Dec 2026 09:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798450157;
	bh=dHOYokaB9iN8pFoCRelmR3Uc41qmPafAj8MfITXIJ9I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N+xC3vRGT7KFXw5oq1CjWdhBJEO2CKB5wpveeUhuhPYBy4pdlJt6BorsC/OSYQmWx
	 V9O/AquIDxarmMTaKM1wAOmRREkn8eI7m5Azan6qjO7BJEJ9CmWhxoXfy8le+h+P/n
	 4Klbzn3mmhZjR6OnDyPUQba0Nw0RtR1hR5xiLiy5GgCGuV0HozXTlcSX2qTrTpW3CF
	 eQb1/in8bgsWPQL1Krxz2MqUMMxjC/7wzoDi+Z+rAGYPxhc/oerdy0qvHJFnwudQzN
	 PHNtnwQ9P4GNAHstv+5wj15SRYGDnX4KbM2wRyecbUsK4ZVRKHeiZAvHpW0g5Qcn5W
	 0EUEH6Epk5gOQ==
Date: Mon, 28 Dec 2026 10:29:14 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: dongxuyang@eswincomputing.com
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	ben-linux@fluff.org, p.zabel@pengutronix.de, linux-pwm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, ben.dooks@codethink.co.uk, 
	ningyu@eswincomputing.com, linmin@eswincomputing.com, xuxiang@eswincomputing.com, 
	wangguosheng@eswincomputing.com, pinkesh.vaghela@einfochips.com
Subject: Re: [PATCH v15 8/8] pwm: dwc: Add of/platform support
Message-ID: <azIo0EsAe6b4MRYQ@monoceros>
References: <20261225094204.281-1-dongxuyang@eswincomputing.com>
 <20261225094419.420-1-dongxuyang@eswincomputing.com>
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="mr5tdrkw6tmrqbwq"
Content-Disposition: inline
In-Reply-To: <20261225094419.420-1-dongxuyang@eswincomputing.com>


--mr5tdrkw6tmrqbwq
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v15 8/8] pwm: dwc: Add of/platform support
MIME-Version: 1.0

Hello,

this patch hits an intersection of areas that I care for. One is PWM,
the other is mod_devicetable.h.

As I'm sure that I miss the mod_devicetable.h one when I do the PWM
review I take the easy route and for now only reply about that one
topic. Orthogonal to that I keep your series on my radar for PWM, so no
need to resend yet just to address the comment in this mail.

On Fri, Dec 25, 2026 at 05:44:19PM +0800, dongxuyang@eswincomputing.com wrote:
> diff --git a/drivers/pwm/pwm-dwc-of.c b/drivers/pwm/pwm-dwc-of.c
> new file mode 100644
> index 0000000000000..eb673da7503a7
> --- /dev/null
> +++ b/drivers/pwm/pwm-dwc-of.c
> @@ -0,0 +1,274 @@
> [...]
> +#include <linux/clk.h>
> +#include <linux/err.h>
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>

<linux/platform_device.h> already provides of_device_id, so please don't
include <linux/mod_devicetable.h> which gives you more stuff that you
don't need (and thus introduces unneeded build dependencies). Also I'm
working on removing that header, so I appreciate if no new includes are
added.

[...]
> +static const struct dev_pm_ops dwc_pwm_pm_ops = {
> +	RUNTIME_PM_OPS(dwc_pwm_runtime_suspend, dwc_pwm_runtime_resume, NULL)
> +	SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resume)
> +};

This is equivalent to

	static DEFINE_RUNTIME_DEV_PM_OPS(dwc_pwm_pm_ops, dwc_pwm_runtime_suspend, dwc_pwm_runtime_resume, NULL);

which AFAIK should be used instead.

Best regards
Uwe

--mr5tdrkw6tmrqbwq
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsyK+YACgkQj4D7WH0S
/k5phAf9HlT2fA7L0f1Q4Ubg5seeEkwXMf0D6rQ3YXGkef0NFg6iWycyxc0G2vXF
T6RsrGNW0RgLHdelzc3PV3BsZIX0TljiLkn2+0r7ADKMY8vcifzaQkNxyDS9XAMz
9OFRGyCuFLrDtL0BecexWwSJUN3gn6ylAR2bjOLW9bfE/umTn4GTDR+T4fHvvo68
TVqKrAhSVLVDMpjlHAHFcJr9mwO+uRPVNtXMGRkX6nn/sGfqE93R2W0Ej2XWb2Fg
pqkaGjL5Qw5Yu8dAI0Q3NSSKz9X77V6OKPYG7KGfS/+U9Gsew7aZrOJ1WQqKGfeD
6M3fNocXCOaylR3Hryn5PkqMycyEoQ==
=NaB7
-----END PGP SIGNATURE-----

--mr5tdrkw6tmrqbwq--
