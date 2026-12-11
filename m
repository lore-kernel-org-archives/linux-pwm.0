Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797014808;
	b=yqwJ2EyV1WK89NTWunogtRrATK+0cW4cNcbwgR+NQxd81EJK7ZdeDI/k2/INyQKvGfZ6
	 Q1iTGv+CHPeXPfTtZD/78TEA6nNHritwFRGmnhEdq0/YzFy1ChRT2HEfZtBQeHqhGyZxv
	 kzWtOOErU8VXdmFAFvJosaA2qCtAbN7NVltp5beXCnoXF1kuFl04Gk3LkalbjC6ZmdoTa
	 /oLHMuV7HElk7u/dNTzWm3qwQb3UnAIjpx8KgTIaUoYwMVhJKHxR3COQYArJ5P84whs7/
	 lUpsEHGiNIlIIZo5llKTKOUix9KSO3/MO0VHI3FGOA81Vx8KWLuw8hX3qAqgdX0I1VA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hQ11YGCZXQwv/0b+k2TIfwagHFUlTjlsUbKeP5kJ+NM=;
	b=gk9Rw5V88/3/m7L9dSJ6wdBu4GVClZNkVJe0z/ASSCZ5T7EQAuB7R+dd4O4ZO3+W6xb5
	 F8NeUMjVNbz1tE+7t07o9MwkwKhnQeDvWvdeuyGj7S8qnaZM08lmYc6h7d9MTbgDl/coX
	 ylN0HR/xci9aAK8f8BnqNPIy8zmCzdLVmbiINZ2lrIm5FnY2kpsN5bHeny8PpIrbqip1a
	 88Wrat1lRjpQKWln6iloXo+8nfNWHgPR3Xh6Kg75PKZSehRZUUCXYmUMw483wl7E6YGxN
	 lNWXzK+M0LEOhyI4MpY3D0BCANyBsZKbiWuat0uURE08qUiaKGeXr45MvpgX2GfXaiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pj4hSnPf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FF6606A31A
	for <linux-pwm@vger.kernel.org>; Fri, 11 Dec 2026 18:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73FF6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pj4hSnPf
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so747887f8f.1
        for <linux-pwm@vger.kernel.org>; Fri, 11 Dec 2026 10:46:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797014807; cv=none;
        d=google.com; s=arc-20260327;
        b=MgSBPVbQoBLU/4rp1Pb1wU7R6X9JdSBlLLITCgIegM89qz/fyEevNcPAyqSfSNc74E
         oYZxroYQKvf8NpPjsvgPcu46C5PwLmZe6kXjoIrEgtgQjZHOHj0n6FeESDTGZzgjB5zu
         eX2IXUxxWIbn3ggerRkuIztk8Ip7GcNR8Nn1FPMOChn1ksYlqtrYf3YqfQiK8rf216fF
         bJXWKWTsh91OLyfw+3girkMNBw9kVjL+AIm/K3yklF7ap7a9eRsAoTCTbQG9zv/yX8Yy
         VJL1M9MtspRkeSRr2A8WBxS+YeFkuMlu+Cp4EUOgTvLLVHp1T0Z3BA4GBGDH4fEkX5Wi
         ZxHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hQ11YGCZXQwv/0b+k2TIfwagHFUlTjlsUbKeP5kJ+NM=;
        fh=C8U07WgFsGzNPKT+MwX38ybOPgssPHCZ5KYs6+JUxQY=;
        b=qPOiJQx/qFQvpN7pKlXMLCoNd+4s+q5Z9Ihkk6ACZl6IxHP1+Ioa+jZmqRrNbBAMLN
         +r5OZb175H51wYrUIKrpkRZYnHQlMxXGxe8gyWWXYqV7pm1HfYySG8QpaFCNjeyvyu0S
         VjSr3hATR5Ur5kSsBhDxz/+RllOekF7AB5UuBEUYV+OeSZQtGBxHkkT2KkKKKba7FQlj
         aYNyZB4+AKDskzFIWOwFU0yJCTCx2moNEkc0oo5CEhp2x6LG2+RHk/ThsVD27fbTvLUk
         cSFOxVlxRGaV/T6xCN0WzwiXWNc0GXH5NTq6EqJPKOUSRgdzOLNyO1npBRPB32MLn1gW
         PR+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797014807; x=1797619607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hQ11YGCZXQwv/0b+k2TIfwagHFUlTjlsUbKeP5kJ+NM=;
        b=pj4hSnPflGXFeeBnIRRfxUIk+S/7cCqXMOMt/m2Eutlvu+im9scOYpSoRI3VBAnFJw
         0VJ4Xq/U1cj03j9gTiAkYmPPvKawQQImPVznxsFCsd1w30GCZ1WwkqFCSLNCcS2yk0ex
         X5JARkGlMofFZtqOJ3Gc2qKaH7oxZhyzyu/CMgm8fl23WqC+k780C8A6NzQ/5reOS2es
         WXLYgRDEb03nuKxhM+alGFEsj3VH5c+ZWaO0N+5VB88ixrHLm68g9mZJk47tl0Cil5C3
         SjxzD3kCTnVItr2GKUH1Xcp0mVfXthUFF1pLdGaBpVJbLgUJlTDP9IM6Hft7Dz0B5KDh
         etXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014807; x=1797619607;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hQ11YGCZXQwv/0b+k2TIfwagHFUlTjlsUbKeP5kJ+NM=;
        b=XzRBPblDEotsVEdpHHU0boz+77FlqYOKRZ6GBrFot5FVZUT0K34HCNTUyKMW2Qb/Qp
         Hp4Tqo27i228wW/RnmEGz2q6Konff/qcLjVqmKhdLBfR6w4lus3XQLSL/euJSSqdSAON
         Iyps4g4TdkaQLwkV6xO38kyOi3Fay3qCIKvGSyfJs/xMk+I9GiHF1AfRieLrQK9S0stw
         lyQI8YpiO1mKU4OsXUl5n4GDMvbSpLnmZVsJcZc+SOZFNohKUI183vPExon7BqIGpvYv
         LdmJ1BVXLfMkBhgG8qlzefEYy430lHOEzIkeugoQ9gKe9p+N9SmblmmMcFWNUNq3WY3F
         JYAw==
X-Forwarded-Encrypted: i=1; AL+hErGsM2Hdbdas7OYX74asrkZ7mg9oY2AxNvdpZJYUsBedVo3kFRxvxXoHrsyzwiK2TU1IDwW4TfIOHaI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHi2OQFEe+t5XrhgVJkbzxiUS5aJ8NtbVW1FZTlbSjdxZ2rqQR9
	GbUhQBv2mtaiQd2iawBw401m//hpyp7EqypcqHx+P0g+9RM6DHBV9Yyge8/YMQ/3g+OIR8VO/Ag
	OhAPUT0f3wCcUUX8CijFDionfqQigpEU=
X-Gm-Gg: AZFdTZcOA1R/MQyetCCF5qpdxLooOJokzPt0j55qvn9Oy+R1vUYbJy1UvegfBDSqnJw
	pMEC2HXpUnVgIpUixNbLLZ3eQpGTSCW+im9056txPfGZqwfA8FtJeWQRGk8BQhqxvxmtaYv5rqf
	9m+Lkbm+ivRCOtrPNwVyHRHLOrjt+YEUD/H1dY9WUPJo1ZGbzzJ9N/Q1b1ZgJR58zICmxH6Emeb
	OnkCoOX8gAh+oQ6k0JPu633juKPzx45PBt5SF56EfqpDm6BTdeujzJQxgLYAiA3nbMz6LPWu5YL
	dx2oyUw3Za5AD9xywMzB/qZFoCbopWlT8ySYF6s38iD/8SvBG+naO8S+K4wwyyigL/JOSsvob2n
	F3gBOUb1fqxAKaWyNLMjKJtUqyt9l/buUzG1yDtPLOvrq4oJrJyUiAo84NzuWioYe0n0bov6pbV
	3KfJbh5fv4+w9+Nio=
X-Received: by 2002:a05:6000:2c13:b0:4a7:518f:bebc with SMTP id
 ffacd0b85a97d-4e33f8dbc2cmr7007609f8f.25.1797014806679; Fri, 11 Dec 2026
 10:46:46 -0800 (PST)
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119-pwm-v2-1-fe761df4f272@gmail.com> <axw4N9dR4CE2KnI7@monoceros>
In-Reply-To: <axw4N9dR4CE2KnI7@monoceros>
From: Wong Steve <shyckless@gmail.com>
Date: Sat, 12 Dec 2026 02:46:33 +0800
X-Gm-Features: Aa3M54pqekcCeXyvH7Zh-ldrPXCMp4T7DJWH9LzaxQlr8zJJGdcoxI1DVqHXXcI
Message-ID: <CA+X8Sdg8ChOTT+7sS1gApv07zZdomRs29gkVwzDGEBRZoU7+kA@mail.gmail.com>
Subject: Re: [PATCH v2] pwm: Drop the module reference before the chip in __pwm_put()
To: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>
Cc: m.wilczynski@samsung.com, linux-pwm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 Hi Uwe,

  On Fri, Dec 11, 2026, Uwe Kleine-K=C3=B6nig wrote:
  > I suspect that using /dev/pwmchipX takes another reference.

  Yes. The cdev is added with cdev_device_add() and has chip->dev as its
  parent, so an open /dev/pwmchipX keeps chip->dev alive until after
  pwm_cdev_release() has returned.

  An ordinary DT consumer won't show it on unbind either:
  pwm_device_link_add() creates a managed link, so the consumer is
  unbound and puts the PWM before the provider drops its reference. My
  commit message describes that case, and it is wrong there, sorry.

  The case where it does happen is a failed provider probe. If a
  consumer gets the PWM while the provider is still probing (the driver
  core allows that, see device_link_init_status()), and the provider's
  probe then fails after devm_pwmchip_add(), devres removes the chip and
  drops the base reference, but device_links_no_driver() only makes the
  link dormant and the consumer stays bound. When the consumer is
  unbound later, its pwm_put() drops the last reference.

  I reproduced this in QEMU with KASAN on next-20261208, using a small
  test driver that forces that order: the provider adds the chip,
  registers a consumer that gets the PWM through a pwm_lookup table, and
  then fails its probe. Unregistering the consumer gives:

    BUG: KASAN: slab-use-after-free in __pwm_put+0x21c/0x260
    Read of size 8 at addr ff11000004b85530 by task swapper/0/1
     __pwm_put+0x21c/0x260
     devm_pwm_release+0x23/0x40
     release_nodes+0x9b/0x110
     devres_release_all+0x104/0x170
     device_unbind_cleanup+0x71/0x260
    ...
    Freed by task 1:
     ...
     __pwm_put+0x8e/0x260
     devm_pwm_release+0x23/0x40

  With this patch applied there is no report. I can send the test driver
  if you want to try it.

  In the tree, aspeed-g6-pwm-tach and mc33xs2410 can fail probe after
  devm_pwmchip_add(). The consumer has to get the PWM in that window,
  which needs a lookup table, or fw_devlink=3Dpermissive/off on DT. So it's
  a narrow race.

  If you want, I'll send a v3 with the commit message describing this
  case instead.

  Suyuan
