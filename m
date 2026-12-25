Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192689;
	b=AGH0lFj3kQcmbAmeNEynermNwIP3iMxrzF6UkZFZCyKw6Kj7pESwE8R4seya1F8F/72n
	 olTnE9OdX/gFKpVEZDczLYpYTslIMTjo3fB6cSKrZ0I5CosIJf6MArHgipO67pvI7hzE2
	 V+fViTVic5eBB0xClb7g2AT5mEjRpnl92hAqGC4RKwkF1q2AYE+jVIHVYhYYmWiy4JDVm
	 2MvyiUtQ5SvSq1cQNT7Vi3tfb/DNmPQLxJlmq3WX9RP5oP38sPDit53RKIx8mj5P/dUrg
	 gl99pydOdXfiCNP5Gp3KIlnhOFROY8zSOJk23IhRsWi0DJNx8uTUDN39XN9+uzliQwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192689;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IDeBxMFIIpMmd52KRfm7pHp9iHo3yEkPPrSWVTZ9KVo=;
	b=UQir/9vqPexi/Nir+kD7x8DWzsTBbQ8dJjtmo2cfh9EViA3zfMncPfpTErKaO1/bt4io
	 ptRhaczXMSLAXMJtKYDMNoK5iilfKgdn4/aEnVwpNrldn77FsVfdMbjGqCQFam96SIDns
	 aMAqQy/acyzCEh6YHykByiwn6Y32xZxgcvAMs/WboeVNSKR6j2petF1JpqTSm4+BrAVht
	 7wi5eH2nuxGXBAbv/QWHhXxALUjmijwFASW7PtPgS59USzNLBLdI1Cc3FbhBOc75j4uDT
	 N5yGNHXAYMJWk4bUGXeyLmEzLY7fdkg7d7oZh8cwfRuUAyzovSpF2Jun1LWu2McRPxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CU1JldT4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 872FC606A327;
	Fri, 25 Dec 2026 09:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CU1JldT4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E0471F000D9;
	Fri, 25 Dec 2026 09:58:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798192689;
	bh=IDeBxMFIIpMmd52KRfm7pHp9iHo3yEkPPrSWVTZ9KVo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CU1JldT4dvXOqgQK9ls+C6QJsVSwyMrvvUaAi0h1vYLbu10pxCN4k9GmuyKtFiFNe
	 hozeRPcN84MtpgkIuYPj66FZqmhBDlm6xjZvtQRxEAcxmgEJzWeJUSQYcF7RFcJp7O
	 kFgStbqiPVeos6PXS0dCsiFt7svEdgqN0Yey7onXVbspd4XZMRd7ZdVJ/o0aZcJJeO
	 pP0/io/v7kM0qLHdaSY0ELubodJAehepmKEzj8oDa4Rc6MUznxbOJtZeT6SvXRYmuT
	 VWaDVlbbLoIAwSd6kVzTTOUmsgXyC8110KQ7Psp7+ALQINOdMd7R5+gSN7n83zLo4V
	 EISb841Wb6w5g==
Message-ID: <sashiko-outbox-288147@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 4/8] pwm: dwc: Convert to waveform callbacks
Reply-To: sashiko-reviews@lists.linux.dev
To: dongxuyang@eswincomputing.com, linux-pwm@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225094324.352-1-dongxuyang@eswincomputing.com>
References: <20261225094204.281-1-dongxuyang@eswincomputing.com>
 <20261225094324.352-1-dongxuyang@eswincomputing.com>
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
Date: Fri, 25 Dec 2026 09:58:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pwm: dwc: unnecessary runtime PM resume/suspend on disabled
  writes
- [Medium] pwm: dwc: waveform conversion flips default sysfs polarity to
  normal
--

commit 7b320341fa2fac6d7e35e409a7044f5faedf8ce1
Author: Xuyang Dong <dongxuyang@eswincomputing.com>

pwm: dwc: Convert to waveform callbacks

This commit converts the DesignWare PWM core driver from the legacy .apply()
and .get_state() callbacks to the waveform callbacks.

> diff --git a/drivers/pwm/pwm-dwc-core.c b/drivers/pwm/pwm-dwc-core.c
> index cea1716d13909..9b3a6dcc6dce5 100644
> --- a/drivers/pwm/pwm-dwc-core.c
> +++ b/drivers/pwm/pwm-dwc-core.c

[ ... ]

> +static int dwc_pwm_round_waveform_fromhw(struct pwm_chip *chip,
> +					 struct pwm_device *pwm,
> +					 const void *_wfhw,
> +					 struct pwm_waveform *wf)
> +{
> +	const struct dwc_pwm_waveform *wfhw =3D _wfhw;
> +	struct dwc_pwm *dwc =3D to_dwc_pwm(chip);
> +	u64 high, low;
> +
> +	if (!(wfhw->ctrl & DWC_TIM_CTRL_EN)) {
> +		*wf =3D (struct pwm_waveform){
> +			.period_length_ns =3D 0,
> +		};
> +
> +		return 0;
> +	}

[ ... ]

> +	*wf =3D (struct pwm_waveform){
> +		.period_length_ns =3D dwc_pwm_ticks_to_ns(dwc, low + high),
> +		.duty_length_ns =3D dwc_pwm_ticks_to_ns(dwc, high),
> +		.duty_offset_ns =3D 0,
> +	};

[Severity: Medium]
Does reporting duty_offset_ns =3D 0 and period_length_ns =3D 0 here change =
the
default sysfs polarity for existing users?

Previously dwc_pwm_get_state() always reported PWM_POLARITY_INVERSED and
dwc_pwm_apply() rejected PWM_POLARITY_NORMAL.  Now export_store() ->
pwm_device_request() -> pwm_get_state_hw() -> pwm_wf2state() initializes
pwm->state.polarity to PWM_POLARITY_NORMAL for disabled and enabled channel=
s.

Existing sysfs scripts that set period, duty_cycle, and enable without
writing inversed to polarity will now output a physically inverted signal,
and reading an enabled channel reports normal polarity with the complementa=
ry
duty_cycle.  The commit message also does not mention this behavioral chang=
e.

[ ... ]

> +static int dwc_pwm_write_waveform(struct pwm_chip *chip, struct pwm_devi=
ce *pwm,
> +				  const void *_wfhw)
>  {
> +	const struct dwc_pwm_waveform *wfhw =3D _wfhw;
>  	struct dwc_pwm *dwc =3D to_dwc_pwm(chip);
> -	u64 duty, period;
> -	u32 ctrl, ld, ld2;
> +	bool was_enabled;
> +	u32 ctrl;
> +	int ret;
> =20
> -	pm_runtime_get_sync(pwmchip_parent(chip));
> +	ret =3D pm_runtime_resume_and_get(pwmchip_parent(chip));
> +	if (ret < 0)
> +		return ret;
> =20
> +	/*
> +	 * Determine the enabled state from the control register rather than
> +	 * pwm->state.enabled, which the PWM core only initializes from the
> +	 * hardware when a consumer requests a channel.
> +	 */
>  	ctrl =3D dwc_pwm_readl(dwc, DWC_TIM_CTRL(pwm->hwpwm));
> -	ld =3D dwc_pwm_readl(dwc, DWC_TIM_LD_CNT(pwm->hwpwm));
> -	ld2 =3D dwc_pwm_readl(dwc, DWC_TIM_LD_CNT2(pwm->hwpwm));
> +	was_enabled =3D ctrl & DWC_TIM_CTRL_EN;
> +
> +	if (!(wfhw->ctrl & DWC_TIM_CTRL_EN)) {
> +		if (was_enabled) {
> +			dwc_pwm_writel(dwc, ctrl & ~DWC_TIM_CTRL_EN,
> +				       DWC_TIM_CTRL(pwm->hwpwm));
> +			pm_runtime_put_noidle(pwmchip_parent(chip));
> +		}
> +
> +		pm_runtime_put_sync(pwmchip_parent(chip));
> +
> +		return 0;
> +	}

[Severity: Medium]
Can this skip the runtime PM resume when disabling an already-disabled
channel?

Before this patch, dwc_pwm_apply() skipped runtime PM and MMIO on
disabled-to-disabled updates.  Now sysfs writes to period, duty_cycle, or
polarity on a disabled channel invoke __pwm_apply() ->
dwc_pwm_write_waveform() and unconditionally wake and re-suspend the parent.

Because drivers/pwm/pwm-dwc.c enables runtime PM without autosuspend, this
regression bounces an idle PCI controller between D3hot and D0 on every
disabled write, paying the 10-12 ms pci_dev_d3_sleep() delay without writing
any register.  Using pm_runtime_get_if_active() on disable avoids waking it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225094204.281-=
1-dongxuyang@eswincomputing.com?part=3D4
