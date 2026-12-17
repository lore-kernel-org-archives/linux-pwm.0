Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493910;
	b=COnwJ0sSipzUaMYoYtnKDSZMt4XZns8rSm6dNJXQ53jhWl3h2Lv5mF8QOHQYPNaD0Br6
	 hCKtUcV2xmG+oCMlf8jT33nEMrUuNPow4Pjm42xPAscpVYXYdeNXgtOXh4deqYA+T3wAo
	 LGU82CfYLSuoFSAPCLs+IkIhZktK5z2EZy6dFTmgs3D244/RcRZJ90XG+GPXXBX1GntbL
	 FhCetlYzz03f4gsPhDyD5yvI9+3fRGXM5iuK+wft02G4xdS3Ic7+FXnDAAob5V6Dn7HTB
	 bqcSjvnkzDfkx0neqNCsw3QadLTiNByeMoUeQpQIERxJksL0t86QnEAzxhzFt49TupQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493910;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kZsD94X7JkQRODMbZK/paqE9rVtA8egWkm2/XLoKTTw=;
	b=lrZfRwCMFfSE3VfJLhoL0NvjySCr2KGmM2cMphA2O9goGcqQD3hAxfKF55ZQpEelzwZl
	 oBtYQOVMcnKFxrV6x4Fa263ayHhVmazCSUEpcdHnxKgT1bPT+falcjYXFRXVY5ERgvYs9
	 FZiirRcRC50u3KPO0elmzR87PwUkSRKXv94Qj6uXd4NzSqWe5ion1baQTE9dWWDuX9O76
	 ShpTzqdnEwJU/3zPQH2ZXxsGrMRYmu30IhFRYAPZZ2AG4So/0iBNFlO3rbMWlThI2UZcF
	 uvePZBqIA3CimtAApg/VkqCBPdL0RApwmt8M0us2/v7n0yFFD/o4W9hkXIKIiZLEc5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cskunDJk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC43C606A331
	for <linux-pwm@vger.kernel.org>; Thu, 17 Dec 2026 07:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cskunDJk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 224A81F01566;
	Thu, 17 Dec 2026 07:51:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493910;
	bh=kZsD94X7JkQRODMbZK/paqE9rVtA8egWkm2/XLoKTTw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cskunDJkapYaOM5YTcT79VpcYP7bp/IFMP3NSxxW6bPGPVaqo6A4vwgFvSuE7VI2l
	 eW4jlVI9bprbEs4kS5Kofv7Ps6Fpf9V8qJXCB5LmWASVZcTb8l789tWe/i18jWtGCG
	 +/eh19ZgDdXy/0kuvW/IcubBuXozOvz0KG1gRZSvZosH3jr1Pzs3sU3yn+sWq6qDlU
	 0K1TojJSJR2Lq3Vq34LMWI9is8sRx55ym+3mhGnXirsK5b9YUu2i8cT0M5uB9Vlre5
	 DQOrc4PHyLurjbBTQQ38rG3+KmR2Xq+aLZdrIjVfpNALQR6NiyRPvLpmTynSF/0h/m
	 eiwvw2RbxYBWg==
Message-ID: <sashiko-outbox-274731@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] pwm: th1520: choose polarity from rounded cycle
 counts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shengqiang Zeng" <poilandgginchi@gmail.com>
Cc: linux-pwm@vger.kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261217-batch4-work-v1-2-aace55174d80@gmail.com>
References: <20261217-batch4-work-v1-0-aace55174d80@gmail.com>
 <20261217-batch4-work-v1-2-aace55174d80@gmail.com>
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
Date: Thu, 17 Dec 2026 07:51:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] pwm: th1520: round_waveform_tohw() polarity flips conflict with
  polarity lock
- [Medium] pwm: th1520: round_waveform_tohw() sets inverted zero duty at
  100% duty
--

commit 573fbb41c8d231185a9d50939abb66547c77fdff
Author: Shengqiang Zeng <poilandgginchi@gmail.com>

pwm: th1520: choose polarity from rounded cycle counts

This commit updates round_waveform_tohw() in the TH1520 PWM driver to
select inverted polarity from the rounded cycle counts rather than the
requested nanosecond values.

> diff --git a/drivers/pwm/pwm_th1520.rs b/drivers/pwm/pwm_th1520.rs
> index 1c05df338e430..3ea0c2e6e5780 100644
> --- a/drivers/pwm/pwm_th1520.rs
> +++ b/drivers/pwm/pwm_th1520.rs
> @@ -139,12 +139,18 @@ fn round_waveform_tohw(
>          }
> =20
>          let mut duty_cycles =3D ns_to_cycles(wf.duty_length_ns, rate_hz)=
.min(u64::from(u32::MAX));
> +        let offset_cycles =3D ns_to_cycles(wf.duty_offset_ns, rate_hz).m=
in(u64::from(u32::MAX));
> =20
>          let mut ctrl_val =3D TH1520_PWM_CONTINUOUS_MODE;
> =20
> -        let is_inversed =3D wf.duty_length_ns > 0
> -            && wf.duty_offset_ns > 0
> -            && wf.duty_offset_ns >=3D wf.period_length_ns.saturating_sub=
(wf.duty_length_ns);
> +        // Select the hardware polarity from the rounded cycle counts, n=
ot from
> +        // the requested nanoseconds: truncation during the conversion c=
an make
> +        // `duty_cycles + offset_cycles < period_cycles` even when
> +        // `duty_length_ns + duty_offset_ns >=3D period_length_ns`. Choo=
sing
> +        // inverted polarity in that case would round the reported offse=
t up
> +        // above the requested value, violating the PWM rounding contrac=
t.
> +        let is_inversed =3D
> +            duty_cycles > 0 && offset_cycles > 0 && duty_cycles + offset=
_cycles >=3D period_cycles;
>          if is_inversed {
>              duty_cycles =3D period_cycles - duty_cycles;
>          } else {

[Severity: High]
Can toggling TH1520_PWM_FPOUT on the truncated cycle sum break duty-cycle
updates on PWM_POLARITY_INVERSED channels?

For inverted channels, pwm_state2wf() sets duty_length_ns =3D period -
duty_cycle and duty_offset_ns =3D duty_cycle.  When period is tick-aligned
(such as 40000 ns =3D 960 ticks at 24 MHz) and duty_cycle is not (19921 ns),
ns_to_cycles() truncates both so duty_cycles + offset_cycles is 959 < 960.

Commit "pwm: th1520: preserve polarity after a channel has started"
rejects TH1520_PWM_FPOUT changes in write_waveform() with EINVAL after
first start.  An inverted channel started at a tick-aligned duty cycle
then fails subsequent non-tick-aligned updates with EINVAL.

Conversely, starting at a non-tick-aligned duty cycle silently locks the
channel into normal polarity and rejects later tick-aligned updates.  In
both cases, pwm_round_waveform_might_sleep() returns status 0 for a
waveform that write_waveform() immediately rejects with EINVAL.

[Severity: Medium]
Can missing a duty_cycles < period_cycles check in is_inversed emit an
inverted zero-duty waveform with enabled set to true?

When duty_cycles =3D=3D period_cycles and offset_cycles > 0 (including large
waveforms where both clamp to u32::MAX, such as 400 s period, 200 s duty,
and 50 s offset at 24 MHz), is_inversed becomes true and sets duty_cycles
to 0 with TH1520_PWM_FPOUT cleared.

Because read_waveform() and write_waveform() treat duty_cycles =3D=3D 0 as
disabled, later calls misclassify the running channel as disabled,
skipping the disable path and re-asserting TH1520_PWM_START.  It also
triggers spurious EINVAL polarity errors on started normal channels.

Requiring duty_cycles < period_cycles in is_inversed would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-batch4-wor=
k-v1-0-aace55174d80@gmail.com?part=3D2
