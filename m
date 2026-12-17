Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506316;
	b=EIFEuSDbdL/ticCFp2S8mEkoWtI6+LcWuoHkWY9s3UieiegzRfcO+1N/wsaPvlfWTLQr
	 hWMImQAh0KKBfBkTg9d8277Ncb4hpjp5aQk4MiBbhDl6prrZW1XfWAT/q3nzfjOnr4IYb
	 K6Pv6zTKHMVPxgT75cTQjhkYAsRuMtQypVMUbl1KgcIVC4D3rgchV0xz3pArw0F9+VDNd
	 W2z0bZeSwKVy0A2njfyH0ejUqkbBRPI59t/jNaBfbnPm7HoUJ1dvqh/9D2fIuP8W5dViH
	 s1CFqR3r9YKJOJqVg//4h02H8tlKad61o5I7CEx+FbtcPSKp1jxGzgmJqRveKmfwX5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=nzYIyht8+hgTmjw+eiwao++Jh1yyeLbo+o1QWhu9DlI=;
	b=1XENWSe/F/9utMaAd7eopMAr96S7sLRnwLrGG7GlGjPc5DPi0UIUTD0uAySC1j4caIKa
	 3fYLdaHte87vrTm3ONKmfVPjTmjN1VpAOK88KnjZfZdo2/ABHHGjJUISwbqVD0vkRTUrG
	 A5llWssk5vUzA0Rtt19KJy3vAcXt89683TrhWz8wOHKZ1SAbdnrvDsgQgvbnDLyvB3W1w
	 pKyzD9lRkA4CIwXykt3yFLygNhiVNWNpWL9rPfYBIYg90Eth6O4IBoKXiZuPQ8PFNWHOc
	 nPIyUDItbkDYrT4geYK4+fOEUfr1x6Ysc7asHjgTR9COvxqe86C7pYH384DlnjiPmNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bzSMXf3E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B5F606A329
	for <linux-pwm@vger.kernel.org>; Thu, 17 Dec 2026 11:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13B5F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bzSMXf3E
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so6665605e9.1
        for <linux-pwm@vger.kernel.org>; Thu, 17 Dec 2026 03:18:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797506314; cv=none;
        d=google.com; s=arc-20260327;
        b=fyYp99ao2DuuPxl2cq/Batvr2L4MwhCKESRDnR5ynzvy652bc+EN4i2AnW4I0KLMz1
         UZ+x7/NgreTeoxN/Fa3ScPYJd11sdPp7vNkn7Nq8N9WCILBliI1WIHMB5yxeWukSAsGV
         ViEdc9R+J//6+OP5rK6SjsiHNsfRYBreJ06tTQastsysD0dnBELM6P8VLGKit7Kl/yea
         q8z9s4frhxaG8FEHX908NLp87CvZ6TrswPTaD4F/h0S/ITwrXHUR3v3mFWYFcXDvJFFN
         JxNRLEGbPQO+yAbVSaV68onSE93J+4e8j45TNENeWvSlapq9xmlO3/RiI28h5zhDLpyw
         Pn0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nzYIyht8+hgTmjw+eiwao++Jh1yyeLbo+o1QWhu9DlI=;
        fh=INx2dNxBo7ixNAiojWSipSnqppqJHFXM0uYiJQh/zcA=;
        b=bqOg3PphKiU8z727ybt03NpMDC5FjA+lQoi8kr031FCz+O5EUD+Cl0Y7joUnnxEd8A
         FemF4L35uS2pZEj3319D1dpZBIoH2iDjox/TAXBDHPOwJ8T7FutXkdY2618VtqJn+oY/
         SAyaaUtB1WtB+bboIMCjkT2WPrFWsn0FjZkJPw51UehuAbS3N5t6+CR+PvXhAR74gPmf
         oEt71+HMRA/yyknny235EJ05aTl/5RUxF9uAwAFlqpgogZqHfRB8HvQ/5x+l68lmhDlM
         otbWiwEYyiWc3iHv5M0ZI2kUcmPBUdrd/JZirBJsRWl+P+3e9DtEsAZn4fkxbVpgAd81
         AtLw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506314; x=1798111114; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nzYIyht8+hgTmjw+eiwao++Jh1yyeLbo+o1QWhu9DlI=;
        b=bzSMXf3EVJWrZ/rbKWVPkmKh6w3EeNYluA++GLEJpLRJnq0jnkKd8uHD25BHuGHxkL
         9XGnmkdMX+AKohpUZk046K/HlZEbCpYAslPXOVhg1hicQpQH30O8zm32v7lxrHRkCM8L
         bpzdrqjTtLDLBxdKxIfoiM5KuLAkAnSsJLGY+LD7mDWUOUWwGkyolJ4fkrJ0YUauG3RV
         uFyNX6txzO02+P7Ewq8kNkBEjbIv8U9DsTEWgitGVR3x0Rsh3zixlLCKNk1gucontk2M
         ueMViIarFWIuuQ393/XuEavSmSM9k/CC+GQy782aKVGYePQH1fpga2ozp6unfumSjVf+
         Kyog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506314; x=1798111114;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nzYIyht8+hgTmjw+eiwao++Jh1yyeLbo+o1QWhu9DlI=;
        b=Wm8HUKO0bQH7/F86CjaaULYuX1xKJRsXGEmT/Jh+y6NwwmCEXN5mDN4Fwlseovwi4r
         PwB8PDP0q99gTO/w6sx52Xg2bslvDB2FwbE1BhTmyrtgkRx25kIDtpown3t5zAYmRsLI
         PkmRnPR9wErXYYRtNWzCc6lXdcdmcgABtSBfXPiOPHsxdhXJ5z8n7nkknMRIEFFGj2Z1
         7bo/Np9E6u0/cU80h9d4tRQ31TOhMZA00Y9a/0hAx4lWrp6NH831tUrTDezBpdwzxTa1
         9Cw2WQ0A7KhsoZz56hPJIYvZceRxaatsMBVR65vOQ9Udd/IpGSpiwwrfj8z8fvxRVsAz
         fG9Q==
X-Gm-Message-State: AB4q+uFCvEeFTAbY0SkAhEQPb+kxwTX406LuetmYbeR4R0nAupAlKPkp
	N1Bb2VN4aRWJ6uCjRfqH3K+ifSM3s93aYQkMTBpd4qeUssglS9sCGc4Zp9Gv5lpp5ZP5yWbsGux
	phtemSbI3r/R2LoX6FFRDT+2icJ7Fz0PF+qpViwrqzLkIMMA=
X-Gm-Gg: AZFdTZeZzcOiatThIx9slW50clHddza8bXsnp2JQ8en0+QJIfOeVWA9D60upALpHjsp
	qrNw4UGkle1ctFmSug4zmsxlvt0lPfNLEqq2oxMITdrShYbxXy7tXb+Qx6PzIPwR76I8L1Ofqte
	4E9Tw9Fg2TWTl+4Xwo2D6w8QmV+jsMode5P7MjOPmwQCNZDIMND0nJkzO00B9LrQLvnaIwFXErU
	GzttuZzApsNUGsp2QWMoFE2d2FjBRFzXjKviDO27Z7J8w93ujJ4OAlP9SbQcwZyZX5BVLYI9KpQ
	n7dXATjQIkTxQkjdDmoXqlCWnYR7ujUTduhI8aMlHtiRlnkE69B1A9bEv5zBoPlF6zeJXvM/wNT
	MeORl87o7bMAPSFjqjqs4Fp6PWGO+urI3foKUrDjbRPg2d8v3Je7tgDTIMPYDm47uo9mDPt+6r/
	okJzxf2ZxrXQtLZGQKHzZ93R6abQGM26UhNS+3
X-Received: by 2002:a05:600c:34cb:b0:4bd:8f9e:f225 with SMTP id
 5b1f17b1804b1-4bd9df4bd02mr28411885e9.2.1797506314366; Thu, 17 Dec 2026
 03:18:34 -0800 (PST)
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
 <20261217-batch4-work-v2-2-41a94471a302@gmail.com> <sashiko-outbox-274911@kernel.org>
In-Reply-To: <sashiko-outbox-274911@kernel.org>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Thu, 17 Dec 2026 19:18:15 +0800
X-Gm-Features: Aa3M54rGnLgcjKliodz7XZpCJ2WfFItomRi4aCJ9z4EA9tv7makWKwQ17rqP-9c
Message-ID: <CAGdLfDf_a5GRTJphB_QhP+u+7WH8OZJt62hwB3yoEH_E9uk4JA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] pwm: th1520: choose polarity from rounded cycle counts
To: sashiko-reviews@lists.linux.dev
Cc: linux-pwm@vger.kernel.org, ojeda@kernel.org, gary@garyguo.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 09:42:23AM +0000, sashiko-bot@kernel.org wrote:
> Does round_waveform_tohw() actually report success for this case on top o=
f
> commit "pwm: th1520: preserve latched polarity when rounding waveforms"?

I'll update the commit message to reflect the behavior after patch
1/2 and incorporate any further review feedback before posting v3.

Shengqiang Zeng

<sashiko-bot@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8817=E6=97=A5=E5=91=
=A8=E5=9B=9B 17:42=E5=86=99=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] pwm: th1520: commit message misstates round_waveform_tohw()
>   status
> --
>
> commit 2f49b12809e57c7ed2793855af0dd7c345d64c31
> Author: Shengqiang Zeng <poilandgginchi@gmail.com>
>
> pwm: th1520: choose polarity from rounded cycle counts
>
> This commit updates round_waveform_tohw() to select the initial polarity =
of
> an unstarted channel using rounded cycle counts instead of requested
> nanosecond values, requiring the rounded duty cycles to be strictly less
> than the period cycles.
>
> > For a 3000 ns period, 1500 ns duty and 1500 ns offset at 1 MHz, selecti=
ng
> > inverted polarity from requested nanoseconds produces a 2000 ns offset
> > after rounding. The callback reports success even though the offset gre=
w.
>
> [Severity: Low]
> Does round_waveform_tohw() actually report success for this case on top o=
f
> commit "pwm: th1520: preserve latched polarity when rounding waveforms"?
>
> That earlier patch already sets status =3D 1 when the inverted offset exc=
eeds
> wf.duty_offset_ns (2000 ns > 1500 ns here), so the callback returns 1
> (rounded up) rather than 0 (success).  Relative to its parent, this patch
> avoids unnecessary inversion when normal polarity succeeds with status 0.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-batch4-w=
ork-v2-0-41a94471a302@gmail.com?part=3D2
