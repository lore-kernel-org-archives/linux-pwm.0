Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590906;
	b=FeUn/kYMN6qb2YdySG5CYFoy4c444qmshwHbbl8372WV9vRNXjMey29rtyoYKJW+xONT
	 1/h9NPaA9pgTbpWNNGvd09MHwypDINKq8ohs67NH2cfh9Er2t6DnpiFF69Ou1BWIF30jA
	 9P+W0j9O8sUOXyqwHVux4uHtz8hJPXKzvWeq1knAvK1g5jmdscZr4xR/wfU2IzeUfbUTi
	 7jTq0aSC49mZyvO9PlJg3fVOq6SBiTLXQYK0vro28pb50jKKj3vDPDm+SKLVbHQgHYaba
	 DQLMWj2IVBnNHkeYMwB1KtD0iRgC619qYAEpReSHjf+BL1TLKcFLC4ZedxGHL2SG+Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590906;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wFnlYE+24cGlNVKF7tjCaztrHypXOQWwGywohPyKuco=;
	b=1iK2t8VVsFHoqztD9vwRlx4VwUDdI1agY0CbmC1v4j+5u8PTkCcbdm7yYeR/mZOS6WAg
	 dCmZDu9qp3TM+hKxZVok7SnmSXzbhjOQ0r4gMyAgzrJHhKmdmVNGevFPUi4pAUKuctu/5
	 snCu6k8p7I6ik1i0wjpA31TGKYWx9Y0Lhso7yvU7wmi1pc/yNrk0CdmxiS4144Yf2Fc3r
	 G32s5ZdHVpdZyV/M+8uc0wc4ukhX/6lUoRftie+10pZPX/3hG3okILid0IuhUKuxug5D/
	 MUT/BCEupa91IamTGdcUAQIwO8PR2HjzG3cLTnat562dqHN9/oZRa935qKfGDrKJwuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1m7uR3I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC20606A32F;
	Fri, 18 Dec 2026 10:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1m7uR3I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FF771F000D9;
	Fri, 18 Dec 2026 10:48:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590906;
	bh=wFnlYE+24cGlNVKF7tjCaztrHypXOQWwGywohPyKuco=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C1m7uR3IsDzjQod2/OLsBKu+C7Vy38MXatrO78dsar2aEBKyEH1JyBO+00z6ezyFN
	 d3OwjyNfPG4Sl2WXEkgdCKg8qBSl02YnN+8FAtt6ezAX4UurZ1pbMbbSj3AGtQc9Dw
	 oref9ITBrMmgCwcKyVyrTFogxUITEgUQdNZac7MLMFbU/cWDBlP7f7FjCqSlfxfjvF
	 FBF8xVAukZ7QnG/XLsg5fZepiBeG8PVtz9qEBHIfTt/szRIzPRF2/Vqii38FKAicJx
	 Q+Y2MBCdN8uwUDe+8o4fJIh5pP8fGZ/YVXCUSpestnL9aWV6mPq/mbjs51vQ1artEo
	 K8qwuRXWF9dIA==
Message-ID: <sashiko-outbox-277362@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/3] leds: rgb: leds-qcom-lpg: Fix LED color
 balancing in HW pattern mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fenglin Wu" <fenglin.wu@oss.qualcomm.com>
Cc: linux-leds@vger.kernel.org, linux-pwm@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261218-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v5-3-ece4e9005d76@oss.qualcomm.com>
References: <20261218-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v5-0-ece4e9005d76@oss.qualcomm.com>
 <20261218-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v5-3-ece4e9005d76@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 10:48:26 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] leds: qcom-lpg: lpg_pattern_mc_set() leaks brightness state
  on update error
- [Medium] leds: qcom-lpg: duplicate LUT allocations break equal-color
  RGB patterns
- [Medium] leds: qcom-lpg: lpg_pattern_stop() early return leaks PBS
  bits and LUTs
- [Medium] leds: qcom-lpg: unflushed set_brightness_work stops new
  hw_pattern
- [Medium] leds: qcom-lpg: unsynchronized cdev->brightness mutation in
  pattern_set
--

commit 9330641083ab47eb4fce8e85dd4c3bf5a111447d
Author: Fenglin Wu <fenglin.wu@oss.qualcomm.com>

leds: rgb: leds-qcom-lpg: Fix LED color balancing in HW pattern mode

This commit caches the normalized hardware pattern for multicolor LPG LEDs
and scales it per sub-LED brightness into separate per-channel LUT ranges.
When brightness or multi_intensity changes while a pattern is active, it
stops the running pattern, rebuilds the per-channel LUTs, and restarts the
active channels.

> diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qco=
m-lpg.c
> index 9cfac8c1a1203..b0058c610cc47 100644
> --- a/drivers/leds/rgb/leds-qcom-lpg.c
> +++ b/drivers/leds/rgb/leds-qcom-lpg.c

[ ... ]

> @@ -870,18 +901,181 @@ static int lpg_brightness_single_set(struct led_cl=
assdev *cdev,
>  	return 0;
>  }
> =20
> +static int lpg_pattern_mc_preflight(struct lpg_led *led, unsigned int le=
n,
> +				    unsigned int active_mask)
> +{

[ ... ]

> +	for (i =3D 0; i < led->num_channels; i++) {
> +		if (!(active_mask & BIT(i)))
> +			continue;
> +
> +		idx =3D bitmap_find_next_zero_area(lpg->lut_bitmap_tmp, lpg->lut_size,
> +						 0, len, 0);
> +		if (idx >=3D lpg->lut_size)
> +			return lpg->lut_base ? -ENOMEM : -ENOSPC;
> +
> +		bitmap_set(lpg->lut_bitmap_tmp, idx, len);
> +	}

[Severity: Medium]
Can reserving a separate LUT range for every active channel break previously
working white or equal-component RGB patterns on small-LUT PMICs?

Previously, all channels shared one LUT range, allowing white patterns up to
lut_size entries (24 on pmi8994, 48 on pm8150l).  Allocating duplicate rang=
es
in lpg_pattern_mc_preflight() and lpg_pattern_mc_update() when channels have
equal calculated brightness cuts that limit by up to 3x, failing with -ENOM=
EM.

Since both LPG and SDAM hardware store pattern_lo_idx and pattern_hi_idx per
channel and lpg_lut_free() clears the bitmap idempotently, channels with
identical calculated brightness can share a single LUT range.

[ ... ]

> +static int lpg_pattern_stop(struct lpg_led *led)
> +{

[ ... ]

> +	ret =3D triled_set(lpg, triled_mask, 0);
> +	if (ret)
> +		return ret;
> +
> +	for (i =3D 0; i < led->num_channels; i++) {
> +		chan =3D led->channels[i];
> +		ret =3D lpg_sdam_configure_triggers(chan, 0);
> +		if (ret < 0)
> +			return ret;
> +		ret =3D regmap_update_bits(lpg->map, chan->base + PWM_ENABLE_CONTROL_R=
EG,
> +					 LPG_ENABLE_CONTROL_OUTPUT |
> +					 LPG_ENABLE_CONTROL_RAMP_GEN, 0);
> +		if (ret)
> +			return ret;
> +		ret =3D lpg_clear_pbs_trigger(lpg, chan->lut_mask);
> +		if (ret)
> +			return ret;
> +
> +		chan->enabled =3D false;
> +		chan->ramp_enabled =3D false;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Does returning early from lpg_pattern_stop() leave the remaining channels
running while their LUT slots are freed and leak bits in lpg->pbs_en_bitmap?

Both lpg_pattern_mc_update() and lpg_pattern_clear() unconditionally call
lpg_lut_free() for every channel and clear led->pattern.len even when
lpg_pattern_stop() fails.  If an I/O error aborts the loop, unstopped
channels keep reading LUT entries that another LED can now allocate.

On SDAM/PPG devices, skipping lpg_clear_pbs_trigger() also leaks those
channels' lut_mask bits in lpg->pbs_en_bitmap, preventing PBS from being
disabled or re-triggered later.  Continuing the loop and recording the first
error would ensure every channel is torn down.

[ ... ]

> @@ -1150,57 +1359,112 @@ static int lpg_pattern_single_set(struct led_cla=
ssdev *cdev,
>  }
> =20
>  static int lpg_pattern_mc_set(struct led_classdev *cdev,
> -			      struct led_pattern *pattern, u32 len,
> +			      struct led_pattern *led_pattern, u32 len,
>  			      int repeat)
>  {

[ ... ]

> +	guard(mutex)(&lpg->lock);

[Severity: Medium]
Can a pending cdev->set_brightness_work stop a newly installed hardware
pattern right after lpg_pattern_mc_set() starts it?

When the LED is off (cdev->brightness =3D=3D 0), writing multi_intensity qu=
eues
set_brightness_work with LED_SET_BRIGHTNESS_OFF.  A back-to-back hw_pattern
write runs lpg_pattern_mc_set() synchronously without flushing that work:

userspace                           kworker
multi_intensity_store()
  led_set_brightness(cdev, 0)
    queue_work(set_brightness_work)
hw_pattern_store()
  lpg_pattern_mc_set()
    cdev->brightness =3D max_brightness
    lpg_pattern_mc_update()
    lpg_brightness_set()
                                    set_brightness_delayed()
                                      lpg_brightness_mc_set(cdev, 0)
                                        lpg_pattern_mc_update() <-- stops it

The queued worker then frees the new LUT ranges and turns the LED off while
sysfs brightness still reports max_brightness.  Flushing
cdev->set_brightness_work before taking lpg->lock would prevent this.

[ ... ]

> +	old_brightness =3D cdev->brightness;
> +	if (!cdev->brightness)
> +		cdev->brightness =3D cdev->max_brightness;
> +
> +	led_mc_calc_color_components(mc, cdev->brightness);
>  	for (i =3D 0; i < led->num_channels; i++)
> -		triled_mask |=3D led->channels[i]->triled_mask;
> -	triled_set(led->lpg, triled_mask, 0);
> +		if (mc->subled_info[i].brightness)
> +			active_mask |=3D BIT(i);
> +
> +	ret =3D lpg_pattern_mc_preflight(led, pattern.len, active_mask);
> +	if (ret) {
> +		/* Keep the brightness of the pattern that is still running */
> +		cdev->brightness =3D old_brightness;
> +		for (i =3D 0; i < mc->num_colors; i++)
> +			mc->subled_info[i].brightness =3D led->saved_brightness[i];
> +		return ret;
> +	}

[Severity: Medium]
Can mutating and rolling back cdev->brightness here without
led_cdev->led_access race with concurrent sysfs writes?

brightness_store() and multi_intensity_store() protect cdev->brightness and
subled_info[].intensity with led_access, while pattern_trig_store_patterns()
only holds trigger-private data->lock:

CPU0                                CPU1
lpg_pattern_mc_set()
  old_brightness =3D 0
  cdev->brightness =3D max_brightness
                                    multi_intensity_store()
                                      led_set_brightness(..., max_brightnes=
s)
                                      <-- sees speculative brightness
  lpg_pattern_mc_preflight() fails
  cdev->brightness =3D 0

The queued work from CPU1 then lights the LED at full solid PWM brightness
even though hw_pattern failed and brightness is 0.  A concurrent
brightness_store() can also be clobbered by the rollback, or
led_mc_calc_color_components() can read torn multi_intensity values.

Computing the effective brightness in a local variable and updating
cdev->brightness only after preflight and hardware programming succeed would
avoid the speculative mutation and rollback races.

[ ... ]

> +	/*
> +	 * The hardware may already have been stopped if the update fails now,
> +	 * so don't keep a cached pattern that is no longer being played.
> +	 */
> +	ret =3D lpg_pattern_mc_update(led);
> +	if (ret) {
> +		led->pattern.len =3D 0;
> +		return ret;
> +	}

[Severity: Medium]
Does this error path leave cdev->brightness promoted to max_brightness and
mc->subled_info[].brightness mutated when lpg_pattern_mc_update() fails?

Because lpg_pattern_mc_update() has already stopped the channels and freed
the LUTs, the LED is off, yet sysfs brightness remains at max_brightness.  A
later write to multi_intensity then calls led_set_brightness() with
max_brightness and led->pattern.len =3D=3D 0, turning the LED on in static =
PWM
mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-led-qcom-l=
eds-multiple-fixes-and-pwm-fm-support-v5-0-ece4e9005d76@oss.qualcomm.com?pa=
rt=3D3
