Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501059;
	b=dvNdgHzy4z8uoBM0TUyHBpabXbcXcbCnH4VaPAudeQZlcmbzCjhgDRr/pDYSuWR4Y6Tn
	 68DfEZjmJnwWzlFw7a0i2Vly5i2DYsfcMtYHKsiN6YmcqIW0e0876cZu3Z+e85WUrASeu
	 rDC7ssVn84JZh+1Wz7JXi9zKnkKmYfLIURHVrwN2dz3v3z5dqbw52eph6LrzG/JZb3ncO
	 acFSYORPs9Cxb38zFVqdACq1gF6YkK/Dlh7TKt13S+ohj2jT7Oa07CoceFzm8kjG0KZoL
	 ggSkFG4wXzW9NuKEGnjIYGMUCA0rNcWMmHZhOOoOQfyzzvRSXBR8Bmf9cWYT+HfYbcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501059;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D75RKmKMYjFhAw5wizNI8dhi6HTX+Hd3R9Z/qsmKvA8=;
	b=TloBO/iaNNPbzYtza6TuRx2oTGLuSzMHU+KAyffYRcX8/+WsXsefNCt2JJo4dJJqlsx0
	 rDqs8c65NJm5Ibt/ubXdVoZqcfAvODmmzg6sYRTB7S/9rSgT/mYHEh91cf3dDwAODW4Tk
	 wlnTsrCaV7a2m9Bd2tcd2c4gkOGOnbP2FxaLqWb2FvXF+0us4RD4cXeLR817RAsoppgAV
	 /+5GDKIHqja+dZPJNQDrTDK9PHt4QcRw3J9t6uA9STtWD0FV70NQCZdji98cEeEJk4qAD
	 byHcNxbJVMBt3pXZYB7+b4NkF/d4Yyc1CAw+yXJZzEigy8ZlxJDVFitMdezrRSFr87w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n/TVhdIW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B2E7606A31D
	for <linux-pwm@vger.kernel.org>; Thu, 17 Dec 2026 09:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n/TVhdIW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C15551F00936;
	Thu, 17 Dec 2026 09:50:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501059;
	bh=D75RKmKMYjFhAw5wizNI8dhi6HTX+Hd3R9Z/qsmKvA8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n/TVhdIWBbi+KjmYc4FhQSqf8cihnWFAhlTaccrpa3u8yk8pGnGMpZV6NflIHVqzI
	 uGiZnXE+cYesCmu1hBYOiZlllNa/kzjaimC5UaQlge5VIe15eCBDsQTN6u/oRn2i2V
	 qLE3+SjoKoWAQUiQOt3ULZq27OsSW0yHdgISQS4I6uI1e1EhcvI43kkEznO/A9nLWD
	 y+z85u85tE2Td/45zc86nteT8TucVINjiNOAhkB6wni2QfwNys/0afkWilXah75JiQ
	 +OsVpr8OpQyrj10BSqgAF9GYwDcvwKOPxs7FOIpNl4INtOnlRuX7rgmJjeApeBXO3X
	 Pe9TGvPER4g6A==
Message-ID: <sashiko-outbox-274929@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] pwm: th1520: preserve latched polarity when
 rounding waveforms
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shengqiang Zeng" <poilandgginchi@gmail.com>
Cc: linux-pwm@vger.kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261217-batch4-work-v2-1-41a94471a302@gmail.com>
References: <20261217-batch4-work-v2-0-41a94471a302@gmail.com>
 <20261217-batch4-work-v2-1-41a94471a302@gmail.com>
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
Date: Thu, 17 Dec 2026 09:50:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pwm: th1520: status =3D 1 on inverted offset breaks
  __pwm_apply() with -EINVAL
- [Medium] pwm: th1520: probe() marks stopped channels enabled if PER is
  non-zero
--

commit 4d9dda4405a356df7943b0d679e06c0b97bf1a7d
Author: Shengqiang Zeng <poilandgginchi@gmail.com>

pwm: th1520: preserve latched polarity when rounding waveforms

This commit tracks per-channel started, polarity, and enable state in the
TH1520 PWM driver so that polarity constraints are enforced during waveform
rounding and constant-level outputs work on inverted channels.  It also
seeds the per-channel state from existing hardware registers during probe.

> diff --git a/drivers/pwm/pwm_th1520.rs b/drivers/pwm/pwm_th1520.rs
> index 728993998446e..020b4eb1a6747 100644
> --- a/drivers/pwm/pwm_th1520.rs
> +++ b/drivers/pwm/pwm_th1520.rs

[ ... ]

> @@ -137,11 +151,26 @@ fn round_waveform_tohw(
> =20
>          let mut ctrl_val =3D TH1520_PWM_CONTINUOUS_MODE;
> =20
> -        let is_inversed =3D wf.duty_length_ns > 0
> -            && wf.duty_offset_ns > 0
> -            && wf.duty_offset_ns >=3D wf.period_length_ns.saturating_sub=
(wf.duty_length_ns);
> +        // A channel's polarity is latched by its first start. Apply the=
 constraint here
> +        // so that the rounding and write callbacks describe the same co=
nfigurations.
> +        let channel =3D data.channels.lock()[pwm.hwpwm() as usize];
> +        let is_inversed =3D if channel.started {
> +            channel.inverted
> +        } else {
> +            wf.duty_length_ns > 0
> +                && wf.duty_offset_ns > 0
> +                && wf.duty_offset_ns >=3D wf.period_length_ns.saturating=
_sub(wf.duty_length_ns)
> +        };
>          if is_inversed {
>              duty_cycles =3D period_cycles - duty_cycles;
> +            // The offset is unique once the period, high time and polar=
ity are fixed.
> +            // Constant levels have no edge and use the canonical zero o=
ffset.
> +            if duty_cycles > 0
> +                && duty_cycles < period_cycles
> +                && cycles_to_ns(duty_cycles as u32, rate_hz) > wf.duty_o=
ffset_ns
> +            {
> +                status =3D 1;
> +            }
>          } else {
>              ctrl_val |=3D TH1520_PWM_FPOUT;
>          }

[Severity: Medium]
Does setting status =3D 1 here regress legacy PWM_POLARITY_INVERSED consume=
rs
using pwm_apply_might_sleep()?

For an inverted state, pwm_state2wf() sets duty_length_ns to
period - duty_cycle and duty_offset_ns to duty_cycle.  When duty_cycle is n=
ot
cycle-aligned, rounding duty_length_ns down rounds the inverted low phase up
above wf.duty_offset_ns, so round_waveform_tohw() returns status =3D 1.

__pwm_apply() in drivers/pwm/core.c converts any positive return from
__pwm_round_waveform_tohw() into -EINVAL, so nearly all non-cycle-aligned
inverted duty_cycle updates fail instead of succeeding as before.

[ ... ]

> @@ -343,12 +388,35 @@ fn probe<'bound>(
>              return Err(EINVAL);
>          }
> =20
> +        let iomap =3D request.iomap_sized::<TH1520_PWM_REG_SIZE>()?;
> +
> +        // START is not a persistent history bit. Live updates can clear=
 it and a
> +        // zero-duty output can clear FP, so also recognize retained con=
figuration.
> +        // Treating configured channels as started avoids changing a lat=
ched polarity
> +        // after unbind/rebind. A completely reset register bank starts =
afresh.
> +        let mut channels =3D [ChannelState::default(); TH1520_MAX_PWM_NU=
M as usize];
> +        for channel in 0..TH1520_MAX_PWM_NUM {
> +            let ctrl =3D iomap.try_read32(th1520_pwm_ctrl(channel))?;
> +            let period =3D iomap.try_read32(th1520_pwm_per(channel))?;
> +            let duty =3D iomap.try_read32(th1520_pwm_fp(channel))?;
> +            channels[channel as usize] =3D ChannelState {
> +                started: ctrl
> +                    & (TH1520_PWM_START | TH1520_PWM_CFG_UPDATE | TH1520=
_PWM_CONTINUOUS_MODE)
> +                    !=3D 0
> +                    || period !=3D 0
> +                    || duty !=3D 0,
> +                inverted: ctrl & TH1520_PWM_FPOUT =3D=3D 0,
> +                enabled: period !=3D 0,
> +            };
> +        }

[Severity: Medium]
Can probe() mark a stopped channel as enabled when PER is still non-zero?

If a channel was left disabled by an earlier kernel or completed a one-shot
pulse with PER non-zero, read_waveform() reports it as enabled and
write_waveform() skips writing TH1520_PWM_START because was_enabled is true.
The output then stays inactive until the channel is disabled and re-enabled.

Checking ctrl & (TH1520_PWM_START | TH1520_PWM_CONTINUOUS_MODE) !=3D 0
alongside period !=3D 0 would avoid treating stopped channels as enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-batch4-wor=
k-v2-0-41a94471a302@gmail.com?part=3D1
