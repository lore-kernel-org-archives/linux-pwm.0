Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143721;
	b=gg5yOYshCT5quEhWXkyjvX/AwnhzpybkZmAwgJBenqDboDqY3zH1VKHrGoIDSzrjGbn9
	 uswTEmy1stsIbJXbJIPokfw9fDGdsRMsGv9UWei8xX6WUN8DWUSKT2Tgr/0BEnVWm659C
	 hPwSDSyx3Fd63b+VvRWd9OZ/xrC8IXo8mLk9PI5qU6FoL7x2QpJ07ABTUx/psP1gx2/5w
	 fdqsXs0CLxLkz4fHePt92BCNPXhmm+71U8mXxqiGFr74BPgtcR3mgwwg+CIocffX6IirF
	 ky74PsGI6zanXg/lZGsUwbS0uPS4P4yka1Un07bGaN2xZ57OgVwHuPvNARuo+7lNkog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rAVSAi7UG+TP0OaawkfNrZ35SQr4J5kijprbRaEfZXM=;
	b=cAZ66/t90kX6eGNKacrp1s4nKibwz56gmG5UNfvQJImi677+j+a2NhWlNCzGIYX1J7RP
	 hAyFhwz3Yx1AwPSZcPUW38cfWSBXaeUGqnSIYRzAgU9V0tQC1tXNulCsyEzbTbgITsU5E
	 PHdSgaZdWkV7PvjMiQ+psypbuhGmWApeA2h8ArkwXQzJCtE1PxeNR87N8DOjy6A2q2DRr
	 PxRc82hKmdS9gw4bAx/D4sc0dblJ6c66+LKV/izTtwUivedcUqC4fw2Stl5lqh6VNo3E2
	 F1B9ndcLP9oQEBCbgQog+eqRzg0HLf6NG/QDgPBWrRbNzz2gxXhFI6RLRs9QtZQnfEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s/AWw1FB";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 780A5606A325
	for <linux-pwm@vger.kernel.org>; Tue,  1 Dec 2026 16:48:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 780A5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/AWw1FB
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c00c727a21so1002467e87.1
        for <linux-pwm@vger.kernel.org>; Tue, 01 Dec 2026 08:48:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143720; cv=none;
        d=google.com; s=arc-20260327;
        b=BDi4re82rTaxdIL5cz+wWtLL40FxTkAT0YgMg2TmNPob9zrN1m+/gGIkzp428I8aC4
         Xa8zr7r1fLjQMD9ehrS5XQYs7Fv1f7/twytUrBOpILmYazKy29YtqvjIc+eFaUCtoKXa
         ewlY3XZvnr5Z7A9mIzycbcSrUrfEmPR67VbFtHJ081ofDqU8U6hxMdATa1vui/aweMPv
         g9Oe1VpRef1wNa0EsVdiB49xhUYPoOE8a6dVdULqdfiDqPMTC8PF3vfPGVYouFlQNF5z
         mmt/OHdPsrGlaCc/QKTfhjOb4TUqhA2q5CawC0XOvWONnTkN+kUz5pzkltThiU3H9oIQ
         RH2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rAVSAi7UG+TP0OaawkfNrZ35SQr4J5kijprbRaEfZXM=;
        fh=vloUmOoaDCuwDS3FqAbbmr5KPFsE6e+oVmJVhgm/NI4=;
        b=UwiHIyucuc4PxsFPaJgN5W2P5QlifuTyTUiPFj812oQ6OfXLzePQuYFFypyc1SMjsX
         iB8L9Gok0YW6NdB1XFpQqNeijMwD3kFU4cJkzRMjmS/FKMyP05ZHS0xAVuCIt/m5ySgX
         FSizglNrNxxwafPpDpD6wKvyyZLrXhSNpPz4OnDUaoToHP9sqg/lYuEzufLSzkyuVpFq
         x2AAapOlWnVG05Dq7CpMMQjlRVVpmUq4W20DrW+zfaHPD8hv//k4dvPDl9z/edxUHKbX
         8lbHVFCU+Y7NMbxoCUuaPV11Z1ZaBMnkCgdnHatcL9HHXdGNfclEZORvmtPBuuh+l4Vo
         B65w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143720; x=1796748520; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rAVSAi7UG+TP0OaawkfNrZ35SQr4J5kijprbRaEfZXM=;
        b=s/AWw1FBjqgFQ+0KKseu3n94RhB4+GLhiBe1viyTQjDxZIGgiHrIDeCx+eRZqw/MPF
         s8e+UO7qclzafcfBGSMo0JhErBF3mz5KntwdUYCb8jYP+zQzVi7JVDg4ZMH1v393SXwZ
         0HHf/+ZJ7n76/GBbLiF06RR/JnIP05+swqq+LK8WicL18abx7V4TCE9uz98TohPKNO58
         7keUamrbvfpPP/yAz4s3fLlopYxeqXYTtK/4+ONslNxo5YFlXUitqWdV68k31THkO8rH
         2taJv+ewIyySYwqWt9tk/UjfSc4ZwmaJamBa7INkLPKzMhRQh8VX1gGWjckYgKEl/82r
         AopQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143720; x=1796748520;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rAVSAi7UG+TP0OaawkfNrZ35SQr4J5kijprbRaEfZXM=;
        b=d1hfHDYmwu9IBbWhEOluh42SzKHwXmcqsIs/J17mdnZI2QPmsm7NDwoNRmDBba7Sx/
         xEdUd9VeYBAYYY/5T8Fs8H3J2Vn3jIpV9XVP3MclHzB65R1gS8TWOtwoIQONDU1nsZAp
         w8yfN+GkFaHUvP2Xxv4qubrTP58JBbBCzT+FJ1oCZ46JG48mMnaP6gzDAitPs/s8N44y
         a5sxfWAf51LTQgw9cmu9427s4DGrq+Ehy5Rn1BZhf9VAv3kHoranNZMKoiEZKMU+Vqsv
         DtrZNwhSb2UOM6NdfYbsdOxuG2y2h3jyPvy++sRJJvNVpdt38L5n7/9ngWoCVRNbh/ik
         zZEw==
X-Forwarded-Encrypted: i=1; AL+hErE3mxVcnNqqHaxd5XH5GBofsT5Mxv+gN+WNeE2TeXR2hOFAyWsEVI1E4d3vX/iqvpU3m8ER+9NAlSg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xj7yxI72z5+K/GmImsNd0LEyxbzZzv/B5Co7c7YcXG+aFwcw4
	jG6+CnBfEJegrzM4Klpk3c8ST/RtQnoBQ19z3wRwAYm33okx6UOdbvwQ8CsQF1pvGTXy08m16FC
	NCf8aoMXPtM76FJCSNarvunIVLmWzVmM=
X-Gm-Gg: AZFdTZcNQ9ieTnfBZJ4uY3T9zm8Q//X/Or14H2J8UJV+XAwb7x5iPMrAJGNQ/VoPwrV
	vyokKQj1iqXJrnjmHInfkoazWqmgzvT03OamR73L9CYFh1h3Sqa4ziLgdMaVOGzmG2uOiRfoTqt
	NOmIjf86NGe90AEZ1AWG/r3uMivcFxvVzzUdh+v7i6Q8ej3hZoJ5HGvgwm0GYQe912hd11wJreV
	y4fjqsOpcjvtjfm/DVRXYd/T2c5CTySRE5gT94X39yK6D4AFkzS3up2atB4bVoTwWyJF2cFmJFA
	kjaCJTgy418LgWlqgo5/gNTEx+tgqBcoskG4yQORzgZ4k8iSDjezxIkeXNtGrbaxfq6sj0Nnxyd
	ori5Ei/A6ZfhNOEIlkPgzYuU5CO28V4ji3hi2febNHVPNIZvbQJJKu4iZl74CwIccpnUgb03CPs
	99LtfJppYBO/ByWLeXMiPfUgAdOLV1VvJNPAm+BHm9WlSCQQuDTIV1SBwouu/JSmPBT5T1R7y7v
	Q6bC+2+xJAWAfPDgLyeYXxdgQYQt/PYRnDif28GuRA5SMoWEF49stLGhhL2MphF/5TlH/fN
X-Received: by 2002:a05:6512:2381:b0:5c0:b5c:4084 with SMTP id
 2adb3069b0e04-5c1bc69bf21mr13478938e87.1.1796143719634; Tue, 01 Dec 2026
 08:48:39 -0800 (PST)
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118224826.2491684-1-tomo@flapping.org>
In-Reply-To: <20261118224826.2491684-1-tomo@flapping.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 17:48:28 +0100
X-Gm-Features: Aa3M54ohX3bgTgCZ3-LLUD3PcjNNf1H54j1YtsyaN6ElAwcTxlv5yrwmnpupDAE
Message-ID: <CANiq72mxSiFycWHoBxvPPkn232TSanBxzC0KuozprUG2bmaBSA@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] rust: add u64 division helpers and fix the
 pwm_th1520 32-bit build
To: FUJITA Tomonori <tomo@flapping.org>
Cc: fustini@kernel.org, guoren@kernel.org, ojeda@kernel.org, 
	ukleinek@kernel.org, wefu@redhat.com, a.hindborg@kernel.org, 
	acourbot@nvidia.com, aliceryhl@google.com, bjorn3_gh@protonmail.com, 
	boqun@kernel.org, chenhan0017.work@gmail.com, dakr@kernel.org, 
	daniel.almeida@collabora.com, gary@garyguo.net, 
	linux-riscv@lists.infradead.org, lossin@kernel.org, m.wilczynski@samsung.com, 
	tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	linux-pwm@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 18, 2026 at 11:51=E2=80=AFPM FUJITA Tomonori <tomo@flapping.org=
> wrote:
>
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>
> This series fixes the 32-bit build of the TH1520 PWM driver with
> COMPILE_TEST.
>
> Patch 1 adds a math module to the kernel crate with Rust versions of
> div64_u64() and DIV64_U64_ROUND_UP(). Patch 2 uses them in the driver.

Applied both to `rust-next` -- thanks everyone!

Cheers,
Miguel
