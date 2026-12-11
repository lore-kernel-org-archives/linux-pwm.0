Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971944;
	b=MUC3bX2tNRhL0Z75Yu/Rvc5B4XN3NlB9fsNiEwbl0ZabEholzdacD/ho6uuwWgj0xc2+
	 ZVfhfB3q2RE6x7tlnJWp4SuCzh6klRgTwqk24LjDhags+xu5/MgT0w876TLnpTowGydWO
	 JuWZ4AhoTNlZK4pD64+650GG8Hsb7cFPowzCvPJVzVSb0qvb6hH6wWwV/QEBwk6a8AK+4
	 IpTrSLXzePil7MUT0DClzDvnWkgOLO2fPJcHmgbcnMbl5RZmEzPRTeorTpuWW0tDjYVHf
	 k9gK5kfuQ7QXkS95b7Q/W0llzBSfqVmJ9cSIqFtAh6lbCOvlPlfx3v88Aqdb/tto+Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jfcZXXctFQYodpYMYtb5JdhfuDMnkjYhcDpEB2gCIos=;
	b=5WT5Kwm6HCbAc08JvgOMxzHuzo8Tin4KOV8H/s0QKTAE6fRrzkhkGC3FPRhCDD6aT0KY
	 Sj5/03Oih90mo5llYcWPZ8DluOkoLvKObE3divhwpsAdC6k8kwN+kDCjlnZfYqWTg7J9D
	 sByLLfhjU+PijnXILSJU9R/uOWBSwvnqGympH1E0Kqcv+17QUnPUUVMnXYtvpji4jDWIM
	 Ol2LKzJkXPvYt90grKRVXl3E6pWUXp9gDRJ5k9IQ94gIM6eI8CcQElaQCnksyhrcjdqrn
	 EhE633Z0bDe3VXo3Qjj6FFdaZuyhGPaT9yukxxQ36zoSBa8AM8gA+W/+FYJmiIy9CEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ci/w+u80";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0664606A31A;
	Fri, 11 Dec 2026 06:52:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ci/w+u80
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 355461F0092B;
	Fri, 11 Dec 2026 06:52:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796971944;
	bh=jfcZXXctFQYodpYMYtb5JdhfuDMnkjYhcDpEB2gCIos=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ci/w+u80fH7gAnEOi61MPf0IyKs6IivVTGGheM626QTSkjsErk7BIOogDC9jslAGm
	 La15Pg9XBgncq83YSMQa01CLIsb4tIhTm4e71LhidePQinKl2tQFgJdaU/DO3bb1D/
	 Rav0SPGlnE90krLZYo4kSUkvYzex0e7aKRQFIhUXBpEF1CM9cr4EqJZovPZbKJmv1I
	 O1DziX9VgtzRcOGVNKNKLHgQsKyHRKmIjhFpC9tu9ty3+BEhYLjeZd0D8tNPl9ewlT
	 WA3Ia5rVk6TD3FrBBpg0tLcsEFs6h1zA/kTQJJyPqY7i/ojK1dV75wCcV0QmLeUjy1
	 hQHsMJJZnrfew==
Message-ID: <sashiko-outbox-262718@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] leds: rgb: leds-qcom-lpg: Fix LED color
 balancing in HW pattern mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fenglin Wu" <fenglin.wu@oss.qualcomm.com>
Cc: linux-leds@vger.kernel.org, linux-pwm@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-2-0c26c69df009@oss.qualcomm.com>
References: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
 <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-2-0c26c69df009@oss.qualcomm.com>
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
Date: Fri, 11 Dec 2026 06:52:23 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] leds: qcom-lpg: lpg_pattern_mc_set() breaks hw_pattern when
  brightness is 0
- [Medium] leds: qcom-lpg: lpg_pattern_mc_set() reads stale subled_info
  brightness
- [Medium] leds: qcom-lpg: lpg_pattern_clear() leaks LUT and cache on
  stop failure
- [Medium] leds: qcom-lpg: lpg_pattern_mc_update() leaks LUT indices on
  stop failure
--

commit c2f35289e1ff44ce9a2d5c2133b9c643a84850c3
Author: Fenglin Wu <fenglin.wu@oss.qualcomm.com>

leds: rgb: leds-qcom-lpg: Fix LED color balancing in HW pattern mode

This commit caches the normalized unscaled multicolor hardware pattern,
scales it per active sub-LED into separate LUT ranges, and rebuilds those
LUT ranges whenever global brightness or multi_intensity changes.

> diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qco=
m-lpg.c
> index 653391c6f893b..109b32dd4227e 100644
> --- a/drivers/leds/rgb/leds-qcom-lpg.c
> +++ b/drivers/leds/rgb/leds-qcom-lpg.c

[ ... ]

> @@ -870,18 +899,186 @@ static int lpg_brightness_single_set(struct led_cl=
assdev *cdev,
>  	return 0;
>  }

[ ... ]

> +static int lpg_pattern_mc_update(struct lpg_led *led)
> +{

[ ... ]

> +	ret =3D lpg_pattern_stop(led);
> +	if (ret)
> +		return ret;
> +
> +	for (i =3D 0; i < led->num_channels; i++)
> +		lpg_lut_free(led->channels[i]);

[Severity: Medium]
When lpg_pattern_stop() fails here, does returning early leave the channel
LUT ranges allocated while callers clear led->pattern.len?

Both lpg_brightness_mc_set() and lpg_pattern_mc_set() set led->pattern.len
to 0 on any error from lpg_pattern_mc_update().  Because lpg_lut_free() was
skipped, previously active channels still have pattern_lo_idx !=3D
pattern_hi_idx and keep their bits set in lpg->lut_bitmap.

On later brightness updates, lpg_brightness_mc_set() skips
lpg_pattern_mc_update() because led->pattern.len is 0, while
lpg_brightness_set() still sees pattern_lo_idx !=3D pattern_hi_idx and
re-enables hardware ramp mode with the stale orphaned LUT ranges.

[ ... ]

> @@ -1150,23 +1362,55 @@ static int lpg_pattern_single_set(struct led_clas=
sdev *cdev,
>  }
> =20
>  static int lpg_pattern_mc_set(struct led_classdev *cdev,
> -			      struct led_pattern *pattern, u32 len,
> +			      struct led_pattern *led_pattern, u32 len,
>  			      int repeat)
>  {

[ ... ]

> +	/*
> +	 * Check LUT space before replacing the cached pattern, so that a
> +	 * failure leaves the running pattern and its cached state intact.
> +	 */
>  	for (i =3D 0; i < led->num_channels; i++)
> -		triled_mask |=3D led->channels[i]->triled_mask;
> -	triled_set(led->lpg, triled_mask, 0);
> +		if (mc->subled_info[i].brightness)
> +			active_mask |=3D BIT(i);
> +
> +	ret =3D lpg_pattern_mc_preflight(led, pattern.len, active_mask);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can lpg_pattern_mc_set() read stale mc->subled_info[i].brightness values
here?

Because this driver uses brightness_set_blocking, brightness_store() and
multi_intensity_store() update cdev->brightness or subled_info[i].intensity
synchronously and defer recalculating subled_info[i].brightness to
set_brightness_work, while hw_pattern calls lpg_pattern_mc_set() directly:

CPU0 (sysfs)                      kworker (set_brightness_work)
multi_intensity_store()
  subled_info[i].intensity =3D ...
  led_set_brightness()
    queue_work(set_brightness_work)
pattern_trig_store_patterns()
  lpg_pattern_mc_set()
    reads subled_info[i].brightness  <-- stale value
                                  lpg_brightness_mc_set()
                                    led_mc_calc_color_components()

Reducing active channels before writing a long pattern can spuriously fail
preflight with -ENOMEM/-ENOSPC, while enabling channels before an oversized
pattern can pass preflight and then fail asynchronously in the workqueue.

The same desynchronization happens deterministically after a preflight
failure in lpg_brightness_mc_set(), which rolls back
subled_info[i].brightness while leaving the updated
subled_info[i].intensity in place; a subsequent shorter hw_pattern write
then leaves the newly enabled channel off.  Recalculating component
brightness from cdev->brightness and multi_intensity here would avoid
reading stale values.

[ ... ]

> -	led_mc_calc_color_components(mc, LED_FULL);
>  	lpg_brightness_set(led, cdev, mc->subled_info);
> =20
>  	return 0;
>  }

[Severity: Medium]
Does removing led_mc_calc_color_components(mc, LED_FULL) break existing
userspace workflows that write hw_pattern while global brightness is 0?

Global brightness is 0 by default after boot and is also reset to LED_OFF
by __led_trigger_set() when switching from another trigger to the pattern
trigger.  With subled_info[i].brightness now left at 0, active_mask is 0,
no LUT entries are programmed, and the multicolor LED stays dark until
userspace separately writes a non-zero brightness.

This is also inconsistent with lpg_pattern_single_set() in the same driver,
which still starts playback at LED_FULL.  Although
Documentation/leds/leds-qcom-lpg.rst was updated to note this behavior, the
commit message does not disclose this UAPI behavioral change.

> @@ -1174,24 +1418,19 @@ static int lpg_pattern_mc_set(struct led_classdev=
 *cdev,
> =20
>  static int lpg_pattern_clear(struct lpg_led *led)
>  {
> -	struct lpg_channel *chan;
>  	struct lpg *lpg =3D led->lpg;
> -	int i;
> -
> -	mutex_lock(&lpg->lock);
> +	unsigned int i;
> +	int ret;
> =20
> -	chan =3D led->channels[0];
> -	lpg_lut_free(lpg, chan->pattern_lo_idx, chan->pattern_hi_idx);
> +	guard(mutex)(&lpg->lock);
> =20
> -	for (i =3D 0; i < led->num_channels; i++) {
> -		chan =3D led->channels[i];
> -		lpg_sdam_configure_triggers(chan, 0);
> -		lpg_clear_pbs_trigger(chan->lpg, chan->lut_mask);
> -		chan->pattern_lo_idx =3D 0;
> -		chan->pattern_hi_idx =3D 0;
> -	}
> +	ret =3D lpg_pattern_stop(led);
> +	if (ret)
> +		return ret;
> =20
> -	mutex_unlock(&lpg->lock);
> +	for (i =3D 0; i < led->num_channels; i++)
> +		lpg_lut_free(led->channels[i]);
> +	led->pattern.len =3D 0;
> =20
>  	return 0;
>  }

[Severity: Medium]
Should lpg_pattern_clear() still release the LUT ranges and clear
led->pattern.len if lpg_pattern_stop() fails?

Every caller in drivers/leds/trigger/ledtrig-pattern.c, including
pattern_trig_deactivate() and pattern_trig_store_patterns(), ignores the
return value of pattern_clear() and proceeds with detaching the trigger or
switching modes.  A transient bus error in lpg_pattern_stop() aborts
stopping remaining channels, leaks the channel LUT slots in
lpg->lut_bitmap, and leaves led->pattern.len non-zero so later static
brightness writes in lpg_brightness_mc_set() keep replaying the removed
hardware pattern.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-led-qcom-l=
eds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com?pa=
rt=3D2
