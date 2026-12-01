Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115814;
	b=2Iq1beHc1LMynWInepsbjIkNfi3RXjFz9ratlDg6ihjcgD122N5K9VrbzCBdqAtmS+in
	 Z31r3Gs8lGMpGK+M4b6MX+mbcYzhdlksaLx2cKFgGueotyCxcmXcJLvDlmGjne+EiJ94S
	 mIIFeH/CdclsCm9nxbKfaSlroj5pQWypNbTQLAIBsj+/bbWVt0d3xWxxdMt5q53Ho4boA
	 80QV+1roftRFmVc2bOvXm041X4o4Vi69lvwCpWK9QyN07SeYn8K6SAY0U1rv75GWQVQII
	 k2E68xsrSUx/N0G7YfrccchD5HnPSV63JY7pld0dbyv8E+p5DJqVcS/uPhHq3G15CfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=O48i9ML0EARVMLNhCm1WcAf0zQm6tJVt7CTVV0tiadI=;
	b=s2zQaBOJlnJ878HPjUb5ysYYGnHIOzNUL5D8hfCZMgik2JaOGC7H3/NHCxDC1ZC5pHX4
	 G6Vala50aspVAXFWIsjuYro0utgYa+UyEDBqMgcB8WYy8d1IecWcuqdQVYX4QsOfc/C8l
	 A8JTcHtxWXRHTe1oRhV4AQ0rH6F5q3rUVIIQuUTBDgYjHkeAIHIMfPwhm2t/RfLzeqA1N
	 Be+lgd9LwpYd41ItWl6E6tv8wK3WuOkxZDBmP7AWLemQLFq7H9lsNaLSkXCUporSo9CaL
	 2a8377I6nekND8nYGLPUJyreCgPLqM8u5CTPe3B0I0flaovxaCSMrF4dF7yxD+rzHvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uGiGFJdt;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DAF606A325
	for <linux-pwm@vger.kernel.org>; Tue,  1 Dec 2026 09:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73DAF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uGiGFJdt
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso808685e9.2
        for <linux-pwm@vger.kernel.org>; Tue, 01 Dec 2026 01:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796115813; x=1796720613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O48i9ML0EARVMLNhCm1WcAf0zQm6tJVt7CTVV0tiadI=;
        b=uGiGFJdt/VE4aNz/xlNhLtT0IMNLngyXknUDlj5TIOY2oTg73K0uVEepoRpuQmZlDZ
         tZLzeNnXjg8hxL87a7G/YAHmnXJ4XOQQYAFbZm6WmdM0p5ReqLDzDZYeB+oOptwLl53D
         ZmxX8tQQ51UbG41jHdeMID4H3rav/jRHriiPnOhimj27CK+O0PTaJcNEGS9C8sE8dLUA
         3BtGdui+QKr1QBfnUfef028s8wZdWqOjpG1LkLIb0149oha2k5jFifvuTSjTnx+SDqDj
         5KQi3EGJ+El86TBClkdZ6b3bdBxP2Hb6MkiL6DRs1mZehOl23KmGJ/L9X/PCJd+bPXmA
         MrIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115813; x=1796720613;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O48i9ML0EARVMLNhCm1WcAf0zQm6tJVt7CTVV0tiadI=;
        b=Tsmmb7ZStWlgt4Fl1mmgQgN/8QNqb8Wh2itebX9+W1YBNfmAt/eT1hjaQwZRTF3MAF
         v/EZX0OS6LvmRGVzzg/j8gVZrmKLdxOAhUL1FhQErJQDLyDLQiwq4B28Axmv02nIpIIM
         p8ug2DZgqQBjO5Fb8gOV8VmXBmc+G7s2KO7XxR/L1rMSxBLchTZpmyA0catumtTz4+b6
         9LYIVpMci5Xt3AAsYZaEAXhh4p5m6JMtnhLGumvcTr0YCIZH4GSg8doKWDyX4RGu1HdU
         5YHrSMlFMLLWBrS1ZmZGqZFQMXQ1Tx0zXxmNpV7TE1UO7snF2MfFyCxWmDrKQKsafSjx
         h1xA==
X-Gm-Message-State: APuU4Z+bRdhgf7vbusumRr95/RgUCZOQUqzjHLwe3EofRdZDvXtCjv29
	/Qen84djv9pRLvBOrpWsZjbuejtHJeXs3DKc374mpJNqwbpYImpjaB9b
X-Gm-Gg: AZFdTZf8Uewj5p3czv3R5w7XaKn7SZ24gInZVEFlI6hKppieT+UmweWlqpBruVBlqvb
	ZEJo3QfZXHdEASDjD3Y8cS7gi00WJDFcswYJ9fwvFba7e0ar0xAU5IVi9XuffqVnpxI6aciAkdC
	Xpp4l04W75uPCCqGS3S0eYlEmxuOLSgx/C5Ej2nGxKdbbLR4qh+iFGG6KVU3ZpnVlfJAvh9zRxx
	CQkkQB2HiHwrR9imxgizMPS7qrSDB6VF9RkdcGzWJKoGBFTaRFBx40KtQ+oOyC2sv0c2GgS+vio
	48E1n8XrvNE3JfAKmDIvgSd406roAJiDmn2PlooS/mG5PZQzwI2U9IT2bSLjTGKreBhlviCqH/6
	dcVauvVADy7qyuzbHjmbaMkTzSu6nz7YDiA+Rcll5B+qRo9IyUwIx/o4fkHDkTN43VD9F/cNvYt
	XIGvP1KzVXw5MMN2AJNLl8o3fI1L3HB9XtHz+v/eRsQnyX7RAKEHVf5H5jcjSqlpKbO9lAwN6ST
	yLlLqdVK7SNCAtRcDdqzB/vacLLYPXSGyB9eIgUW7qxWd9hlgZ72l/X6J9nmYDK/MdZ4V0/nBM7
	/11ECo81kcv5RKYfESojA4FC8HWpnecmmy3w6sRmXSyIfrdP9bn4CA7E
X-Received: by 2002:a05:600c:c4a2:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bb88807d87mr733122435e9.7.1796115812534;
        Tue, 01 Dec 2026 01:03:32 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.116.4.158])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1571737925e9.14.2026.12.01.01.03.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:03:31 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: linux-pwm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 0/5] pwm: tiecap: Assorted fixes and improvements
Date: Tue,  1 Dec 2026 10:03:30 +0100
Message-Id: <20261201090330.223238-1-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1795800756.git.u.kleine-koenig@baylibre.com>
References: <cover.1795800756.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Uwe,

On Fri, Nov 27, 2026 at 06:39:39PM +0100, Uwe Kleine-König wrote:
> I didn't mark the 2nd patch as a fix as it might result in power
> regressions during suspend as the clock is kept enabled there. So it
> would be awesome if someone with the hardware could test that.

Thanks for picking up the .get_state() patch, and for the series.

I tested it on an AM3354 board with eCAP0 driving a pwm-backlight, left
running by U-Boot, on a v7.4-rc2 based tree with PWM_DEBUG enabled,
comparing the kernel with and without the series:

- The backlight inherited from the bootloader is taken over unchanged
  (83330/125000 ns), all brightness levels apply as expected and the
  CAP registers match the requested state. No PWM_DEBUG warnings.

- Suspend with pm_test=devices, for both freeze and mem, with the
  backlight on and off: the PWM comes back with the same state, same
  result as without the series.

- Through sysfs: a 5 ns period (below one 10 ns tick) now fails with
  -EINVAL, where before it was applied as 10 ns and PWM_DEBUG
  complained about rounding up. Periods above 1 s, which used to give
  -ERANGE, now work: 2 s and 42.9 s are applied, and 50 s saturates at
  0xffffffff ticks and is reported as 42949672950 ns. Duty cycles of 0,
  50 and 100 % and inversed polarity are fine.

- With the series, l4ls_gclk has one more enable/prepare count and a
  protect count of 1, and nothing complains about the rate lock.

About the power concern with patch 2: on AM335x the "fck" of the eCAP
is l4ls_gclk, a fixed-factor clock without a gate, so keeping it
enabled doesn't change the hardware. The module is gated by runtime PM
through ti-sysc, which the series doesn't touch: with the PWM disabled,
CM_PER_EPWMSS0_CLKCTRL reads 0x00030000 (module disabled) with and
without the series. So I don't expect any difference there. I haven't
measured the current yet; I plan to put a shunt in the VDD_CORE rail
and will report back if it shows anything.

Tested-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>

Best regards,
Màxim
