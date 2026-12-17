Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797506293;
	b=PX2BN/+/twSR2SNJGGBGJSctiRstxmucwEFo+7luPQnjSlA7ga+/c4xEANAchBL3ePC1
	 UUuLMCGmLHAK0sH/vwxtIhRsoaWvlnwCPWTxSdtUCTNCKRKIG04ZwhfON7qzKWTqQ8PJR
	 jwfcekobZD3AQmU1VlQTaoECSMl3lik7uj4nc4mdW/2B/4eC5lqFebjt+KNhCtWfOL10r
	 eMoAl2e/RGc+XfS1kbJob/wqWvlIHcfE9j+Pb5UVmBKS5zFNyigP96cJHQFgOAu+j2CwP
	 YxGoIb67FNZLApXwv6q5Iy85qxqVdMaKMaO3AjWM3Kgm/AzQ+iQP2q35N355tLwlJZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ic+b1s08v8yd6E4XUaAby0sQ6ZLwQwkzR98KZou+m1s=;
	b=mjqCo3Q8G2dbb3LmaIUyaZ3zG1a/mceX3CFsClnF5WBwPNtDlxcZ8Ppr0ZGx1WpyDAgM
	 Gl9xc2y/C2Ips1fwTMF9gKR5NRHaiu/uX+OAC+O/wxwBnAzRCrRltEK5J2YE+N9U/n4x8
	 nJczPb0gTlrb5R5x2oFaq5IlqaCqYgoaEErpMkzrvMkuUoybFzqGrAfnHz2ZichYhxzDN
	 n/N5OKaR4NeiSstX/QOu49Y9EWf1K39oX8pDO6JsNWbqZLkTw3g8gtYzqhLNiutVSY3K3
	 xkwq3/qs+gtj+3VvgHqDD8+rxepFJtTvmfOwNbmHcQNPAgSJltysGsTlcCgeZojhitA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PhWfjw4x;
	arc=fail smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E4A606A68C
	for <linux-pwm@vger.kernel.org>; Thu, 17 Dec 2026 11:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52E4A606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PhWfjw4x
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c84abcb549so472110f8f.1
        for <linux-pwm@vger.kernel.org>; Thu, 17 Dec 2026 03:18:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797506292; cv=none;
        d=google.com; s=arc-20260327;
        b=j0x6NJcalGHWpSYqQGUv9aGyhTX3f/RB80Bk2VxNuJbiwBOYaCu5rBJCDD/LNBFnwr
         qmLnpQiUoeYRGDoZCvZKikf4zLybpobZ5xi44ZMRLfVt5hOC3mTIWt4MqhJXuOcnx7Ie
         +6mBa2fOYxZuYQUejaJSbtzmMSYMFT5oYno62jUDUxgSKOQ+yjN3B/It1GdGzoGdRSGM
         7ngm6yAIC71O2NBXNdjbuBHOUqZLjEDwlNxlAuIP/3vhYKQ+a8qOtCY+tejKe+bzun5Z
         HHTHwVQJOoJV04LvfUaC4uqNotYw5nXNUrGTNJZrSV3JaW7Y6xD3jwXcwE8Azf2WNitD
         zFmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ic+b1s08v8yd6E4XUaAby0sQ6ZLwQwkzR98KZou+m1s=;
        fh=INx2dNxBo7ixNAiojWSipSnqppqJHFXM0uYiJQh/zcA=;
        b=CsTa0I6sJZtfvbMkvRxZr7asZiLcSk5Qp5EDB6qvSq5TtP1hAY244Lds96fyoirm6Z
         IyAG3Mn2QwsXHcFYasvr6MhM+x1kvOH8b6o0rU75zVHB/CZaNWDYazjY7sCK77xNBFl8
         buk4CxWJs8pEYFhGG89nODjKME2uPq74Xqw71NNx65Df7FKzunvIa6Oj/o2P0wWJXHf5
         bsqjeYr87gyOIJ6n0a2kJA6DiNtaLRBwVOoiRfPaJKC7Hxc0CwPXCBug/dqw7XpyWd42
         3Edt39ktaPxAcZmfEeD70lJUhqu+Fd36zKmeR60D2KPRNmvoXiH/0FRMtWXq+oLUJ3rz
         lTFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506292; x=1798111092; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ic+b1s08v8yd6E4XUaAby0sQ6ZLwQwkzR98KZou+m1s=;
        b=PhWfjw4xFTJ/WwAsm+VJAZ/e14ANrYJAUSCgh9vusYQk9kpBIaX31aOmhyQJw5HFPa
         o57ON/uFgyOZ1MHdz8PfUcbHP4ED5iqbq44zJ4nr1MZKLZvGi6tf5+nLi3YAnAJccveF
         /SE44dPqLa59F48mxPe04TydqVUKbcz15DjztLfm5/C6DG4UfHeX0CdTy6mw1WtQS5Om
         QGm7QRLnPmLTx9t/L16FjhbjtS5l/aTVNHnsbOanNbaucNy0OnhV5+rM/b0uABNAVd5g
         yZGTrmqZ5s6kf9g25M0HeVyAeeRcl+cFSJW4uPJQsGpfxMr8niiLOrKEeundH1ilQihM
         RGUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506292; x=1798111092;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ic+b1s08v8yd6E4XUaAby0sQ6ZLwQwkzR98KZou+m1s=;
        b=pC6VteaMNhesmOHiyb9QKJyVZuDgthGaXQbGK1ctMeVN2g/MqDRD9SEdknAHPAeEvk
         ExkSuucr/mcSNuVaHXbzW/fSQCn1sjiUxNnsrObtmxKUJFcZjSN1yel2Uy+tgeENaGr2
         KusI8Hn40Q+5Mz3PJyke4/iYhC9h4Tpw1m2Pn4e6u1Dg/QSq6BZ+1L6/EKnDakxnRKnN
         oPP6hX7BiJ/u5ef4PPdPsvcnzBhBWEYFKLCtwXnsK1hCDdxxHunZ2UD/TsAW3QUnGg5B
         MbjZ6vzMEkDNyrZtUUFbg/J2r256GpzcvB+cNaRh3NeWTxBmC/u85bfZr/RzTi5UVK0K
         IlMA==
X-Gm-Message-State: AB4q+uERMYSZZoQQmmvRGs2Uv/LvV9Wwh/h65FgBIxc77+wXpjzCXgD4
	ARdtQw6y3VghGDi4w/DgNIA0G2xxrf1EU2b8Kr9Srt9AjRskCwb8hWOvXFWp2JYB0OGhrbXkfXV
	FhxCBoUHlrxJK5QIMI3aAhLKKjP7xtFQ=
X-Gm-Gg: AZFdTZew6KFZ+RQZcoxvPyBA4m8jSUYfqiie4ej6ey07a0ZXTi/OeXCbkEoCik/lGb6
	w2uY+SGYi6mSM3+en5XloymzBt7sCB61De8q3pyzTgNqAMiDwAqFjEZ3ItBpUzq9i72PgbzX5SX
	eEkvx6b2XU4uZ0QGJ/oiSiuEi8mwy8HC/zf2Wq8Qf7GWqzKNU7iu9ApWO+UimsFsoJ2dVWANUGd
	ELQ0lMcLf6xCb0EXP+RNvOk36OM6UAQ5UUQs1ggroiQ3i4D3ZeF/7Ml54fW38Q1ThmqK/h767ks
	OVgGAqWBcDUqoJAwzBXSY8DMdfbx0JLNpTHyon4GUzpF/r+yaN3Y0cEGD0Z9L8Bh1TgBQcyb8tT
	bLBEXw+Jvot4rC0S98p05WfDh632suvwu0HWafax161qqRG/dKKvGkOqmb7O0NZDiBgdL+GFFlw
	5RSxJgfG8RD1uImPOCS5tj5RcZyyb1G6XEMjjj65y631OZj4CO4eggasyVvg==
X-Received: by 2002:a5d:5f01:0:b0:490:88e5:92d6 with SMTP id
 ffacd0b85a97d-4ec1e801e88mr2741963f8f.49.1797506291404; Thu, 17 Dec 2026
 03:18:11 -0800 (PST)
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-batch4-work-v2-0-41a94471a302@gmail.com>
 <20261217-batch4-work-v2-1-41a94471a302@gmail.com> <sashiko-outbox-274929@kernel.org>
In-Reply-To: <sashiko-outbox-274929@kernel.org>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Thu, 17 Dec 2026 19:17:59 +0800
X-Gm-Features: Aa3M54qDZp638Pf0LTVSv84KjjXKLZjJgYa-iTPavAqa-RmFyMiLLwCUlFVKbQ4
Message-ID: <CAGdLfDfK6EE37AOt1iMiwdZJXO5H1oB1vdfXZ0Myq-g06+kuKA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] pwm: th1520: preserve latched polarity when
 rounding waveforms
To: sashiko-reviews@lists.linux.dev
Cc: linux-pwm@vger.kernel.org, ojeda@kernel.org, gary@garyguo.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 09:50:58AM +0000, sashiko-bot@kernel.org wrote:
> Does setting status =3D 1 here regress legacy PWM_POLARITY_INVERSED consu=
mers
> using pwm_apply_might_sleep()?

I'll look into both the inverted waveform rounding and the channel
state detection during probe. I'll also allow time for maintainer
feedback and address the findings together in the next revision.

Shengqiang Zeng

<sashiko-bot@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8817=E6=97=A5=E5=91=
=A8=E5=9B=9B 17:50=E5=86=99=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] pwm: th1520: status =3D 1 on inverted offset breaks
>   __pwm_apply() with -EINVAL
> - [Medium] pwm: th1520: probe() marks stopped channels enabled if PER is
>   non-zero
> --
>
> commit 4d9dda4405a356df7943b0d679e06c0b97bf1a7d
> Author: Shengqiang Zeng <poilandgginchi@gmail.com>
>
> pwm: th1520: preserve latched polarity when rounding waveforms
>
> This commit tracks per-channel started, polarity, and enable state in the
> TH1520 PWM driver so that polarity constraints are enforced during wavefo=
rm
> rounding and constant-level outputs work on inverted channels.  It also
> seeds the per-channel state from existing hardware registers during probe=
.
>
> > diff --git a/drivers/pwm/pwm_th1520.rs b/drivers/pwm/pwm_th1520.rs
> > index 728993998446e..020b4eb1a6747 100644
> > --- a/drivers/pwm/pwm_th1520.rs
> > +++ b/drivers/pwm/pwm_th1520.rs
>
> [ ... ]
>
> > @@ -137,11 +151,26 @@ fn round_waveform_tohw(
> >
> >          let mut ctrl_val =3D TH1520_PWM_CONTINUOUS_MODE;
> >
> > -        let is_inversed =3D wf.duty_length_ns > 0
> > -            && wf.duty_offset_ns > 0
> > -            && wf.duty_offset_ns >=3D wf.period_length_ns.saturating_s=
ub(wf.duty_length_ns);
> > +        // A channel's polarity is latched by its first start. Apply t=
he constraint here
> > +        // so that the rounding and write callbacks describe the same =
configurations.
> > +        let channel =3D data.channels.lock()[pwm.hwpwm() as usize];
> > +        let is_inversed =3D if channel.started {
> > +            channel.inverted
> > +        } else {
> > +            wf.duty_length_ns > 0
> > +                && wf.duty_offset_ns > 0
> > +                && wf.duty_offset_ns >=3D wf.period_length_ns.saturati=
ng_sub(wf.duty_length_ns)
> > +        };
> >          if is_inversed {
> >              duty_cycles =3D period_cycles - duty_cycles;
> > +            // The offset is unique once the period, high time and pol=
arity are fixed.
> > +            // Constant levels have no edge and use the canonical zero=
 offset.
> > +            if duty_cycles > 0
> > +                && duty_cycles < period_cycles
> > +                && cycles_to_ns(duty_cycles as u32, rate_hz) > wf.duty=
_offset_ns
> > +            {
> > +                status =3D 1;
> > +            }
> >          } else {
> >              ctrl_val |=3D TH1520_PWM_FPOUT;
> >          }
>
> [Severity: Medium]
> Does setting status =3D 1 here regress legacy PWM_POLARITY_INVERSED consu=
mers
> using pwm_apply_might_sleep()?
>
> For an inverted state, pwm_state2wf() sets duty_length_ns to
> period - duty_cycle and duty_offset_ns to duty_cycle.  When duty_cycle is=
 not
> cycle-aligned, rounding duty_length_ns down rounds the inverted low phase=
 up
> above wf.duty_offset_ns, so round_waveform_tohw() returns status =3D 1.
>
> __pwm_apply() in drivers/pwm/core.c converts any positive return from
> __pwm_round_waveform_tohw() into -EINVAL, so nearly all non-cycle-aligned
> inverted duty_cycle updates fail instead of succeeding as before.
>
> [ ... ]
>
> > @@ -343,12 +388,35 @@ fn probe<'bound>(
> >              return Err(EINVAL);
> >          }
> >
> > +        let iomap =3D request.iomap_sized::<TH1520_PWM_REG_SIZE>()?;
> > +
> > +        // START is not a persistent history bit. Live updates can cle=
ar it and a
> > +        // zero-duty output can clear FP, so also recognize retained c=
onfiguration.
> > +        // Treating configured channels as started avoids changing a l=
atched polarity
> > +        // after unbind/rebind. A completely reset register bank start=
s afresh.
> > +        let mut channels =3D [ChannelState::default(); TH1520_MAX_PWM_=
NUM as usize];
> > +        for channel in 0..TH1520_MAX_PWM_NUM {
> > +            let ctrl =3D iomap.try_read32(th1520_pwm_ctrl(channel))?;
> > +            let period =3D iomap.try_read32(th1520_pwm_per(channel))?;
> > +            let duty =3D iomap.try_read32(th1520_pwm_fp(channel))?;
> > +            channels[channel as usize] =3D ChannelState {
> > +                started: ctrl
> > +                    & (TH1520_PWM_START | TH1520_PWM_CFG_UPDATE | TH15=
20_PWM_CONTINUOUS_MODE)
> > +                    !=3D 0
> > +                    || period !=3D 0
> > +                    || duty !=3D 0,
> > +                inverted: ctrl & TH1520_PWM_FPOUT =3D=3D 0,
> > +                enabled: period !=3D 0,
> > +            };
> > +        }
>
> [Severity: Medium]
> Can probe() mark a stopped channel as enabled when PER is still non-zero?
>
> If a channel was left disabled by an earlier kernel or completed a one-sh=
ot
> pulse with PER non-zero, read_waveform() reports it as enabled and
> write_waveform() skips writing TH1520_PWM_START because was_enabled is tr=
ue.
> The output then stays inactive until the channel is disabled and re-enabl=
ed.
>
> Checking ctrl & (TH1520_PWM_START | TH1520_PWM_CONTINUOUS_MODE) !=3D 0
> alongside period !=3D 0 would avoid treating stopped channels as enabled.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-batch4-w=
ork-v2-0-41a94471a302@gmail.com?part=3D1
