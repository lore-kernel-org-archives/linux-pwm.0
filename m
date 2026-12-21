Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885017;
	b=iPpORTOpv6MEnCcLUuaeXLxYFwGX0PDCWk94wU6g+IxTW5k8W5jyX+d8S3IR03BtgchE
	 EcdlRUjlgSm0qpRfRsvkG2eiklCpkn5eZkoa5RDmXidng1secrPXJSSjHVp84Jqxfr8AT
	 euVl5L/RQsf15hXiwsjKnNUzHAZZ+vqCPXwWFAgxnzJ5hD7jSutRuZd6Sal9n2CtsfMcg
	 WOkmFK9Gfb2II0rZ8ZOO2/HlLmAuvekkwTgrgaLRmtS+wyBcCcRebrfGHmdVWUqcnzxUi
	 ZBVfL/36b7aYn6A7Z1LiY3gu6fXg+ABbxPlHmDw9GkQscTr+K7PPSUXwimAUzDbnN+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885017;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LxYgsMlH8ETwQv2tAG7UWojRElATA0FmOipCFnVn4c0=;
	b=AXPR0nIGbO1qMaK00oXjxIY+FVLZwFih2AXymiqL2upcqhJCSZRHrD7Od5o7mW6xDrUE
	 X04Pv8vqyieF7Gsz6pXcS/mcgN2217wnA+P9+RgkVq3y0HIXGpiFDB2xxLr73S6e9q+Rm
	 p+fuZAXy9h1Nk73XcOWUw34qWMDtnpf/N4CcY+MXcZ7/mWoHHURXa/+xLNp8yKd3e1BWx
	 VIffUw5hOHrx2iGkRV9V9G0GCMAJpu390Ki+5RoNOR2JPwT0IqeZiztDpEXaf8VNDwwBF
	 YVPV50k7oy/Ycc+XQOklNxfEF2Jqw2C/VpijyxQFwo5/euNG2OdbGigJNlBqL3FAMhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bAJMOvwD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8800C606A31A;
	Mon, 21 Dec 2026 20:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bAJMOvwD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E158C1F000D9;
	Mon, 21 Dec 2026 20:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797885017;
	bh=LxYgsMlH8ETwQv2tAG7UWojRElATA0FmOipCFnVn4c0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bAJMOvwDhO/rSXJbBePiXvp9+PymiKnbGWC5CcV65a4L8+Y28iuuCoYNJDX8HWHWE
	 yMRXevMj2OrP7KmwfyCL/EOs9xLfZ5nbJelP8KFGVS2zbnOSrQXFF6he6tApBK5dWz
	 ZLxb/ctUn9y/32T1YG6m8aso9chk8IEOAH4Phxq3LzIPDpCs/O4UrBmzizpz0B9y54
	 6MMDV/5Qjz7aYIqhBbAaQvbODr+Md5KVvPIaa7cf6Gd+mUkGeyec+QKnlW/laCavJk
	 jV8+ViPCN8SR4s4JaFq4Yzar/c3hFIgmWsEPerUnCev82ydhU8LRl32laI74EDqjyD
	 YJO1S6UPt84Xw==
Message-ID: <sashiko-outbox-283256@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] pwm: qcom: Add support for Shikra PWM controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taniya Das" <taniya.das@oss.qualcomm.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-pwm_qcom_shikra-v2-2-128cf98b2ad6@oss.qualcomm.com>
References: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
 <20261221-pwm_qcom_shikra-v2-2-128cf98b2ad6@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 20:30:16 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] pwm: qcom: inversed-polarity rounding breaks __pwm_apply() and
  hw_to_wf()
- [Medium] pwm: qcom: qcom_pwm_round_waveform_tohw() ignores locked
  per-frame period
- [Medium] pwm: qcom: sub-cycle duty_offset_ns breaks inversed waveform
  idempotency
- [Medium] pwm: qcom: QCOM_PWM_UPDATE written with force=3Dfalse regmap
  helpers
- [Medium] pwm: qcom: unclocked MMIO read via regmap debugfs registers
  file
- [Low] pwm: qcom: qcom_pwm_hw_to_wf() under-reports inversed
  duty_length_ns
- [Low] pwm: qcom: 32-bit divisor truncation and unbounded clock rate in
  math
--

commit a5a967ccd5523d67e80e429a7fcb1d6e024cd779
Author: Taniya Das <taniya.das@oss.qualcomm.com>

pwm: qcom: Add support for Shikra PWM controller

This commit adds a PWM waveform API driver for the 10-channel PWM
controller on Qualcomm Shikra SoCs, managing the AHB and core clocks per
active channel and locking each channel's period once programmed until
the channel is freed.

> diff --git a/drivers/pwm/pwm-qcom.c b/drivers/pwm/pwm-qcom.c
> new file mode 100644
> index 0000000000000..8f527e4cc9798
> --- /dev/null
> +++ b/drivers/pwm/pwm-qcom.c

[ ... ]

> +static u64 qcom_pwm_cycles_to_ns(u32 cycles, unsigned long rate)
> +{
> +	return DIV_ROUND_UP_ULL((u64)cycles * NSEC_PER_SEC, rate);
> +}

[Severity: Low]
Can DIV_ROUND_UP_ULL() truncate rate here on 64-bit architectures?

DIV_ROUND_UP_ULL() expands to do_div(), which narrows the divisor to
uint32_t; a core clock rate >=3D 2^32 Hz would be silently truncated or
divide by zero if it is a multiple of 2^32 Hz.  Using
DIV64_U64_ROUND_UP() avoids the truncation.

Also, qcom_pwm_round_waveform_tohw() and qcom_pwm_round_waveform_fromhw()
only check !rate without rejecting rate > NSEC_PER_SEC, which allows
qcom_pwm_hw_to_wf() to produce duty_offset_ns =3D=3D period_length_ns on
inversed polarity and fail pwm_wf_valid().

> +static void qcom_pwm_hw_to_wf(const struct qcom_pwm_waveform *wfhw,
> +			      unsigned long rate, struct pwm_waveform *wf)
> +{
> +	u64 period, duty;
> +
> +	if (!wfhw->cycles) {
> +		*wf =3D (struct pwm_waveform){ };
> +		return;
> +	}
> +
> +	period =3D qcom_pwm_cycles_to_ns(wfhw->cycles, rate);
> +	duty =3D qcom_pwm_cycles_to_ns(wfhw->duty_cycles, rate);
> +
> +	wf->period_length_ns =3D period;
> +	if (wfhw->inversed) {
> +		wf->duty_length_ns =3D period - duty;
> +		wf->duty_offset_ns =3D duty;
> +	} else {
> +		wf->duty_length_ns =3D duty;
> +		wf->duty_offset_ns =3D 0;
> +	}
> +}

[Severity: Low]
Does subtracting two rounded-up values here under-report duty_length_ns
for inversed waveforms?

At 9.6 MHz with cycles =3D 6, duty_cycles =3D 1, and inversed =3D true, per=
iod
is 625 ns and duty is 105 ns, so period - duty gives 520 ns even though
5 high cycles is 520.833 ns (ceiling 521 ns).  That violates the
round_waveform_fromhw() contract to round durations up, letting hardware
silently exceed a 520 ns request and causing an exact request for 521 ns
to fail with -EDOM.  Converting (wfhw->cycles - wfhw->duty_cycles)
directly via qcom_pwm_cycles_to_ns() avoids the 1 ns under-report.

[ ... ]

> +	/*
> +	 * Number of core clock cycles in one period, rounded down. QCOM_PWM_CY=
C_CFG
> +	 * holds (cycles - 1) in 16 bits, so cycles is limited to [2, 65536].
> +	 */
> +	cycles =3D mul_u64_u64_div_u64(wf->period_length_ns, rate, NSEC_PER_SEC=
);
> +	cycles =3D min_t(u64, cycles, QCOM_PWM_VAL_MASK + 1);
> +	if (cycles < 2) {
> +		/* Period too short, use the shortest possible one. */
> +		cycles =3D 2;
> +		ret =3D 1;
> +	}
> +
> +	wfhw->cycles =3D cycles;

[Severity: Medium]
Should qcom_pwm_round_waveform_tohw() constrain wfhw->cycles to
frame->cycles when frame->freq_set is already true?

Once a channel's period is programmed, qcom_pwm_write_waveform() rejects
any different wfhw->cycles with -EINVAL.  Ignoring frame->freq_set here
causes pwm_round_waveform_might_sleep() to report unimplementable periods
as valid, so a follow-up pwm_set_waveform_might_sleep(..., true) with the
rounded waveform fails with -EINVAL instead of succeeding, and non-exact
requests fail with -EINVAL instead of rounding to the locked period.

> +	/*
> +	 * The hardware only knows the polarity bit, a duty cycle that starts
> +	 * after an offset is only representable if it extends to the end of the
> +	 * period (inversed polarity). Other offsets are rounded down to 0.
> +	 */
> +	if (wf->duty_offset_ns &&
> +	    wf->duty_length_ns + wf->duty_offset_ns >=3D wf->period_length_ns) {
> +		wfhw->inversed =3D true;
> +		duty =3D wf->duty_offset_ns;
> +	} else {
> +		wfhw->inversed =3D false;
> +		duty =3D wf->duty_length_ns;
> +	}
> +
> +	/*
> +	 * QCOM_PWM_CTL1 has to be smaller than the period, so a duty cycle of =
100%
> +	 * (or 0% with inversed polarity) is limited to cycles - 1.
> +	 */
> +	duty =3D mul_u64_u64_div_u64(duty, rate, NSEC_PER_SEC);
> +	wfhw->duty_cycles =3D min_t(u64, duty, cycles - 1);

[Severity: Medium]
Can a sub-cycle wf->duty_offset_ns break round-to-set idempotency here?

Because wf->duty_offset_ns is tested in nanoseconds instead of clock
cycles, a request with 0 < duty_offset_ns < 1 cycle (for example {10000,
9950, 50} at 9.6 MHz) enters the inversed branch and produces
duty_cycles =3D 0.  qcom_pwm_hw_to_wf() maps that to {10000, 10000, 0},
which rounds duty_length_ns upward and cannot be reproduced by
pwm_set_waveform_might_sleep(..., true) because duty_offset_ns =3D=3D 0 tak=
es
the non-inversed branch and clamps to cycles - 1, failing with -EDOM.

> +	/* Report if anything was rounded up or can't be represented. */
> +	qcom_pwm_hw_to_wf(wfhw, rate, &wf_rounded);
> +	if (wf_rounded.period_length_ns > wf->period_length_ns ||
> +	    wf_rounded.duty_length_ns > wf->duty_length_ns ||
> +	    wf_rounded.duty_offset_ns > wf->duty_offset_ns)
> +		ret =3D 1;
> +
> +	return ret;

[Severity: High]
Does flooring wf->duty_offset_ns in the inversed branch cause
__pwm_apply() to reject valid PWM_POLARITY_INVERSED requests?

Flooring the low time (duty_offset_ns) rounds the remaining high time
(duty_length_ns) upward whenever duty_offset_ns is not an exact cycle
multiple.  At 9.6 MHz, PWM_POLARITY_INVERSED with period 10000 ns and
duty_cycle 3000 ns translates to wf =3D {10000, 7000, 3000}, which floors
duty_cycles to 28 and yields wf_rounded.duty_length_ns =3D 7083 ns > 7000
ns; that sets ret =3D 1, and __pwm_apply() turns err > 0 into -EINVAL even
though rounded-down waveforms exist.

Bounding wf->duty_length_ns in cycles first would also avoid two related
issues in the inversed branch: clamping duty_cycles from duty_offset_ns
to cycles - 1 when period exceeds 65536 cycles prioritizes duty_offset_ns
over duty_length_ns, and testing wf->duty_length_ns + wf->duty_offset_ns
>=3D wf->period_length_ns against the unrounded period misses representable
inversed waveforms when period rounds down.

[ ... ]

> +	return regmap_set_bits(regmap, offset + QCOM_PWM_UPDATE,
> +			       QCOM_PWM_UPDATE_FRAME_UPDATE);

[Severity: Medium]
Can regmap_set_bits() silently skip the latch write to QCOM_PWM_UPDATE?

regmap_set_bits() (and regmap_update_bits() in qcom_pwm_free()) calls
regmap_update_bits_base() with force =3D false, so _regmap_update_bits()
elides the MMIO write whenever QCOM_PWM_UPDATE_FRAME_UPDATE already reads
back as 1.  On back-to-back updates before rollover, or in qcom_pwm_free()
right after disabling the channel, the new configuration or register
reset would fail to latch; regmap_write_bits() (or regmap_write()) forces
the write.

[ ... ]

> +	qpwm->regmap =3D devm_regmap_init_mmio(dev, base, &qcom_pwm_regmap_conf=
ig);
> +	if (IS_ERR(qpwm->regmap))
> +		return dev_err_probe(dev, PTR_ERR(qpwm->regmap),
> +				"Failed to initialise regmap\n");

[Severity: Medium]
Can reading the regmap debugfs registers file trigger an unclocked MMIO
read when all channels are disabled?

devm_regmap_init_mmio() leaves the regmap without a clock, and
qcom_pwm_regmap_config leaves readable_reg unset so regmap debugfs
exposes offset 0 (QCOM_PWM_TOPCTL0).  Since qcom_pwm_parse_dt() disables
the AHB and core clocks at the end of probe, reading
/sys/kernel/debug/regmap/<dev>/registers while all outputs are off issues
a raw readl() with the AHB clock gated, which can cause an SError or bus
hang on Qualcomm SoCs.  Using devm_regmap_init_mmio_clk(dev, "ahb", ...)
keeps the AHB clock enabled across regmap accesses.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-pwm_qcom_s=
hikra-v2-0-128cf98b2ad6@oss.qualcomm.com?part=3D2
