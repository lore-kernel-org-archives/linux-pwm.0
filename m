Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493921;
	b=Gx7KElXELd2HX2DFhZvBK+tZIslb4ubnWOXL18XqAb61juq++PPeRA4EpSN5UVPyHXtW
	 2YPEdZkPPtzzqkSa8yiph1titcXBW42yaEsq1tF8kRTIcVLlhdxEskH2NA8iBP5efv3nj
	 HsU4QsPRTbx2FTmMmy7HORncLq38mva82Dl8aAIqwEu3LGXXdXZbl7hxX0FTiWI9IH11A
	 IKWcaMsBeJQ6TXiWX7DitAuvSypHN5Cgz5hmOWwEUEh0B3w0XrRBMPYn00+LFGPiGvTx2
	 KUPLyRQiaY5EsVOTIuBYtfcyOZHifx6rw2txrfG1H4UwyYsBWfIP16ma4h9UMJd+TfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493921;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VvlSsRoYW6ftzfF72jkkL4hIGgFNhQ+5ANbTkuBMwsM=;
	b=F/sY43gmgT+p8w0ASLyGLYq0IFu3pcQGAcZcYUxyg+HZejpeNAgRQPxLsKtlqIoMyHU0
	 kN80DbAXmL1AtHYqfJTrZVY3CZfub7IFKqdU+wrztQkylavIOAanh8Jdwi8sBVKY+Ho9O
	 JcYwstUsE+RCTiKWu9nyhjYLPu5idFX7fTJHVJ/J6PtVW4u3lSbQMf/r9OWDh0KnPQncC
	 cG+HPjHyEUKKDw2h+QNYcDS7IxFqySBRufM0jMx8QMyAJ8juqPfGd/Gfq4EexxKhKj7f7
	 QD/l81nDDoA7GjP9ammp0rgCFotub0AVGcCgeYQg+682xaJay8NzPQd3ZbahmDrBPwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jsgeTOgi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2413D606A31D
	for <linux-pwm@vger.kernel.org>; Thu, 17 Dec 2026 07:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jsgeTOgi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C91EA1F01566;
	Thu, 17 Dec 2026 07:52:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493921;
	bh=VvlSsRoYW6ftzfF72jkkL4hIGgFNhQ+5ANbTkuBMwsM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jsgeTOgigjI9oP+TCp9njyN3QEA+Aawj+YCvEW1IFmd/J8xRjO8mK6Mvlneg+N3tK
	 OxTjm4Owv/0IaQbdyEZVH0fyi6qc2gkDaeIKu2Q/DqrL/rZNPoKVQc3D/6Z3b1cctx
	 GwJQrPGnijQ1tPseWyzV1OxoIFPJsk1whrEkQAWIgKmhYbuxgfcu3ipxvfDy6UBAH7
	 7AMOl9I3RPbQXwZETIaO+ChKoS9VMqSAStNwLoUBDS0luDffBYid5G69HTBiQ7vSPN
	 ywde9anLLGoFaUKK7DjWOjKZ8Jgx74h3LEnFjkh8EG9l1Jmf/ovDXsXIW5fqAX2IwU
	 nagen1uKMuJRQ==
Message-ID: <sashiko-outbox-274733@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] pwm: th1520: preserve polarity after a channel has
 started
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shengqiang Zeng" <poilandgginchi@gmail.com>
Cc: linux-pwm@vger.kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261217-batch4-work-v1-1-aace55174d80@gmail.com>
References: <20261217-batch4-work-v1-0-aace55174d80@gmail.com>
 <20261217-batch4-work-v1-1-aace55174d80@gmail.com>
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
Date: Thu, 17 Dec 2026 07:52:00 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] pwm: th1520: write_waveform() breaks 0% and 100% duty on
  inverted channels
- [Medium] pwm: th1520: round_waveform_tohw() ignores post-start
  polarity lock
- [Medium] pwm: th1520: probe() misses started channels after live
  update and zero duty
- [Medium] pwm: th1520: write_waveform() writes START with CFG_UPDATE on
  disable
--

commit c7efd35ac0bd9b4b29617d05596c02c9642f60a0
Author: Shengqiang Zeng <poilandgginchi@gmail.com>

pwm: th1520: preserve polarity after a channel has started

This commit tracks which PWM channels have been started, rejects
subsequent polarity changes in write_waveform(), and preserves the
existing control register bits when disabling a channel.  It also seeds
the started-channel mask in probe() from the hardware start and duty
registers.

> diff --git a/drivers/pwm/pwm_th1520.rs b/drivers/pwm/pwm_th1520.rs
> index 728993998446e..1c05df338e430 100644
> --- a/drivers/pwm/pwm_th1520.rs
> +++ b/drivers/pwm/pwm_th1520.rs

[ ... ]

> @@ -252,18 +257,36 @@ fn write_waveform(
>          let data =3D chip.drvdata();
>          let hwpwm =3D pwm.hwpwm();
>          let iomap =3D data.iomem.access(parent_dev)?;
> +        let ctrl =3D iomap.try_read32(th1520_pwm_ctrl(hwpwm))?;
>          let duty_cycles =3D iomap.try_read32(th1520_pwm_fp(hwpwm))?;
>          let was_enabled =3D duty_cycles !=3D 0;
> =20
> +        let mut ever_started =3D data.ever_started.lock();
> +
> +        // The hardware only allows changing the output polarity before =
the channel is started
> +        // for the first time.
> +        if wfhw.enabled {
> +            let was_inverted =3D (ctrl & TH1520_PWM_FPOUT) =3D=3D 0;
> +            let is_inverted =3D (wfhw.ctrl_val & TH1520_PWM_FPOUT) =3D=
=3D 0;
> +
> +            if (*ever_started & (1 << hwpwm)) !=3D 0 && was_inverted !=
=3D is_inverted {
> +                dev_dbg!(
> +                    chip.device(),
> +                    "PWM-{}: Cannot change polarity after start\n",
> +                    hwpwm
> +                );
> +                return Err(EINVAL);
> +            }
> +        }

[Severity: High]
Does this polarity check break 0% and 100% duty cycles on inverted-polarity
channels?

In pwm_state2wf(), an inverted state with duty_cycle =3D=3D 0 has
duty_offset_ns =3D=3D 0, and duty_cycle =3D=3D period has duty_length_ns =
=3D=3D 0.
Because round_waveform_tohw() only clears TH1520_PWM_FPOUT when both are
non-zero, both endpoints always arrive with TH1520_PWM_FPOUT set:

drivers/pwm/pwm_th1520.rs:Th1520PwmDriverData::round_waveform_tohw() {
    ...
        let is_inversed =3D wf.duty_length_ns > 0
            && wf.duty_offset_ns > 0
            && wf.duty_offset_ns >=3D wf.period_length_ns.saturating_sub(wf=
.duty_length_ns);
        if is_inversed {
            duty_cycles =3D period_cycles - duty_cycles;
        } else {
            ctrl_val |=3D TH1520_PWM_FPOUT;
        }
    ...
}

On a channel already started with inverted polarity, moving to 0% or 100%
duty now fails with EINVAL even though constant-high and constant-low
outputs do not depend on polarity.

Conversely, if a fresh inverted channel is first enabled at 0% or 100%
duty, write_waveform() writes TH1520_PWM_FPOUT and sets ever_started,
locking it to normal polarity so later intermediate inverted duty updates
fail with EINVAL.

[Severity: Medium]
Should the post-start polarity constraint be enforced in
round_waveform_tohw() rather than only in write_waveform()?

Because round_waveform_tohw() ignores _pwm and ever_started,
pwm_round_waveform_might_sleep() reports an opposite-polarity waveform on
a started channel as achievable even though write_waveform() rejects it
with EINVAL.

This also breaks pwm_set_waveform_might_sleep(): exact requests fail with
EINVAL instead of EDOM, and non-exact requests fail with EINVAL instead of
rounding duty_offset_ns to the channel's locked polarity.

>          if !wfhw.enabled {
>              dev_dbg!(chip.device(), "PWM-{}: Disabling channel.\n", hwpw=
m);
>              if was_enabled {
> -                iomap.try_write32(wfhw.ctrl_val, th1520_pwm_ctrl(hwpwm))=
?;
> +                // Preserve the control bits (including polarity) used b=
y the running channel.
> +                let ctrl =3D ctrl & !TH1520_PWM_CFG_UPDATE;
> +                iomap.try_write32(ctrl, th1520_pwm_ctrl(hwpwm))?;
>                  iomap.try_write32(0, th1520_pwm_fp(hwpwm))?;
> -                iomap.try_write32(
> -                    wfhw.ctrl_val | TH1520_PWM_CFG_UPDATE,
> -                    th1520_pwm_ctrl(hwpwm),
> -                )?;
> +                iomap.try_write32(ctrl | TH1520_PWM_CFG_UPDATE, th1520_p=
wm_ctrl(hwpwm))?;
>              }
>              return Ok(());
>          }

[Severity: Medium]
Can this write TH1520_PWM_START and TH1520_PWM_CFG_UPDATE together when
disabling a channel?

When disabling right after enabling from a disabled state (or on a
bootloader-started channel), ctrl still has TH1520_PWM_START set.  The
final write then sets both bits at once, contradicting the rule later in
write_waveform() that TH1520_PWM_START is written separately on enable.

Masking out TH1520_PWM_START alongside TH1520_PWM_CFG_UPDATE would match
the live-update path.

[ ... ]

> @@ -343,12 +368,25 @@ fn probe<'bound>(
>              return Err(EINVAL);
>          }
> =20
> +        let iomap =3D request.iomap_sized::<TH1520_PWM_REG_SIZE>()?;
> +
> +        // Account for channels left running by the bootloader, includin=
g those
> +        // producing a constant level with a zero duty register.
> +        let mut ever_started =3D 0;
> +        for channel in 0..TH1520_MAX_PWM_NUM {
> +            let ctrl =3D iomap.try_read32(th1520_pwm_ctrl(channel))?;
> +            if ctrl & TH1520_PWM_START !=3D 0 || iomap.try_read32(th1520=
_pwm_fp(channel))? !=3D 0 {
> +                ever_started |=3D 1u8 << channel;
> +            }
> +        }

[Severity: Medium]
Can probe() miss a previously started channel if it was live-updated and
then disabled or set to zero duty?

In write_waveform(), a live update on a running channel writes
wfhw.ctrl_val and wfhw.ctrl_val | TH1520_PWM_CFG_UPDATE without
TH1520_PWM_START, clearing TH1520_PWM_START in hardware.  If the channel
is later disabled (writing 0 to the duty register), both TH1520_PWM_START
and FP read back as 0 even though polarity is already latched in hardware.

Across a driver unbind/rebind, module reload, or similar bootloader
handoff, probe() leaves that bit clear in ever_started and allows
write_waveform() to rewrite FPOUT instead of returning EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-batch4-wor=
k-v1-0-aace55174d80@gmail.com?part=3D1
