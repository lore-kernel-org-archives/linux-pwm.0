Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192611;
	b=H6ADW804a/l2RchRaZg9/yvFLzpNT4jMub8JJxVdFfw2LgmElF7TQn5Mm9gObAeR8CyW
	 jW6AnhcMOjJLym7h3pCbf31uCkCX0GcGx4YjEqreAESKM0e7XDYtP6RaT6LG6oNUXks+N
	 EZoHpJEiOqbG6vnHGCtqdjtKKasSLC3aIJGEmYIYEMro4XV8TPuv7bMgCiUpuchZYft97
	 8Ef4jkh/GBiLcnuq+vc2spVrMIa0Ae+Qk/qn761ELaEdT/L216qXQxiFXhEpH495F331J
	 7j0biSDXlZS0eXvm8oNlSRTzKY2zPYXZqYlilq+tbKh99IXptMiI14L0TLWd3XESWiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192611;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CZBna1w2BoXuNtcE7kteUOuxq0stxCLcmE5tzWDA2KQ=;
	b=4QWor//VwHIyy5CVAP7XPDr6vmd6TQ67MgGfIzb1p+vndKwrVE+3tSp1WEEBTtZ6ajUs
	 Mu517EnkzG/jR8HqUSzYGNedu31UMIFtYrB1Vf2CxXXQdMSLaQ66ty+/X96S4yRfFbku7
	 d5ApT9WFScdJWku0z1pwuOeUuuqRWzwyNdSarJwokP/gzDh0562YUG3YIeQxsLyi4Iu+k
	 8UH/UycRd3WX5+0qFVzL9LvN7HX9w2h5UzIe06so/f8XYAsyEnBwZ58pUTvisdi5B+yTb
	 ggN1liO/fpvuz0i2GAdt+tfjnU9OLaBfvrch3oglFKRYekP5ZCVMxNpjdchu5mCSIrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HMP6B06p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A133606A31A;
	Fri, 25 Dec 2026 09:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HMP6B06p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 094181F000DA;
	Fri, 25 Dec 2026 09:56:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798192611;
	bh=CZBna1w2BoXuNtcE7kteUOuxq0stxCLcmE5tzWDA2KQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HMP6B06pvGNf2tW7v+JybN8gzsxu99ptHuflFXkiq7uPXOm9qXKrjPIEMB6j+oxKq
	 v+B+qSqUNyNUXaih70zNJ800s/C65YoOiFmXu1dPlreLegaj9PqxjiaNVj4Cjw8xc7
	 1tHyksidgUEr56D1pWG9+I16z6bl4jTB58EtTiz0xqMbm01L5pMj2EtpjhRlfL/h79
	 aWF2/FNYhbb2zX8GgH3oR6nvyFEH1HEOdiJDRNDejw7gdsiElTlWJQKOOyOv3NZoix
	 jOFFkdsHmVYoz9QV3MgcmHM+Bw4w2ORzEj2SIP5883fyVobVbnOSmUWHU0VsaSNPTj
	 xX/+llwjXJoZg==
Message-ID: <sashiko-outbox-288144@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 7/8] pwm: dwc: Read the channel count from the npwm
 property
Reply-To: sashiko-reviews@lists.linux.dev
To: dongxuyang@eswincomputing.com, linux-pwm@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225094405.403-1-dongxuyang@eswincomputing.com>
References: <20261225094204.281-1-dongxuyang@eswincomputing.com>
 <20261225094405.403-1-dongxuyang@eswincomputing.com>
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
Date: Fri, 25 Dec 2026 09:56:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] pwm: dwc: dwc_pwm_suspend() OOB read and resume() MMIO past
  chip->npwm
--

commit 3e33aa8c8d58a52002f6fc4ee48c1070f27faad5
Author: Xuyang Dong <dongxuyang@eswincomputing.com>

pwm: dwc: Read the channel count from the npwm property

This commit reads the optional npwm device property in dwc_pwm_alloc()
and passes the channel count to devm_pwmchip_alloc() so that only
implemented channels are registered.

> diff --git a/drivers/pwm/pwm-dwc-core.c b/drivers/pwm/pwm-dwc-core.c
> index d331b52a1b5c2..7652e05ed989d 100644
> --- a/drivers/pwm/pwm-dwc-core.c
> +++ b/drivers/pwm/pwm-dwc-core.c

[ ... ]

> @@ -312,8 +313,26 @@ struct pwm_chip *dwc_pwm_alloc(struct device *dev)
>  {
>  	struct pwm_chip *chip;
>  	struct dwc_pwm *dwc;
> +	u32 npwm;
> +	int ret;
> +
> +	/*
> +	 * The number of implemented timers is a synthesis parameter. Without
> +	 * the optional npwm property all channels are registered.
> +	 */
> +	ret =3D device_property_read_u32(dev, "npwm", &npwm);
> +	if (ret =3D=3D -EINVAL) {
> +		npwm =3D DWC_TIMERS_TOTAL;
> +	} else if (ret) {
> +		dev_err(dev, "Failed to read npwm: %d\n", ret);
> +		return ERR_PTR(ret);
> +	} else if (!npwm || npwm > DWC_TIMERS_TOTAL) {
> +		dev_err(dev, "Invalid npwm %u, must be between 1 and %u\n",
> +			npwm, DWC_TIMERS_TOTAL);
> +		return ERR_PTR(-EINVAL);
> +	}
> =20
> -	chip =3D devm_pwmchip_alloc(dev, DWC_TIMERS_TOTAL, sizeof(*dwc));
> +	chip =3D devm_pwmchip_alloc(dev, npwm, sizeof(*dwc));

[Severity: High]
Can allocating fewer than DWC_TIMERS_TOTAL channels cause
dwc_pwm_suspend() to read past chip->pwms[]?

devm_pwmchip_alloc() now allocates chip->pwms[] with npwm elements,
followed by struct dwc_pwm, but drivers/pwm/pwm-dwc.c still loops up to
DWC_TIMERS_TOTAL on suspend and resume:

drivers/pwm/pwm-dwc.c:dwc_pwm_suspend() {
    ...
		for (i =3D 0; i < DWC_TIMERS_TOTAL; i++) {
			if (chip->pwms[i].state.enabled) {
				dev_err(dev, "PWM %u in use by consumer (%s)\n",
					i, chip->pwms[i].label);
				return -EBUSY;
			}
			dwc->ctx[i].cnt =3D dwc_pwm_readl(dwc, DWC_TIM_LD_CNT(i));
    ...
}

If a PCI device supplies an npwm property smaller than DWC_TIMERS_TOTAL,
suspending reads past the end of chip->pwms[], causing a slab
out-of-bounds read and risking an invalid pointer dereference on
chip->pwms[i].label in dev_err().

Both dwc_pwm_suspend() and dwc_pwm_resume() also access MMIO registers
for unimplemented channels past chip->npwm.  Both loops should iterate
up to chip->npwm instead of DWC_TIMERS_TOTAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225094204.281-=
1-dongxuyang@eswincomputing.com?part=3D7
