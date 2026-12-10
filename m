Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892074;
	b=vd5Rvg8vf/0ZkRUHCp4JaK9/zqLbdlv3dCKHyRsfQ8WYC2fX9cp2cz0wJ10MoQ1Qmcy1
	 ewNBtUeKUUNl81XFzganwm4pCxMjWJGm9EF4g7CW+CAsXIOLQKV/d2r2gJ+GXkXL/huy8
	 OHId4QmAYPetinrfnJ4lxTtszGJ2MDBuBihw5WIp/U+gJyYkvm1/STKAVoDBeC2Cz5eob
	 Bik/Mj9cxNrlsf8MyCEHwBCDNldKQ5TYSkzZdl3RDy669CTh//t09GHxPKuLzvSnxAcJW
	 i/4c31hO4ouWOH0xfepcUc2XgVo1M9lxKVE6X6Szg95C0HnK8xbJE4FwMSj8HzwrLNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TBZ2gd27lZM1AD+RzorLGvDqqCP+IDBT+xBRqo2eZbA=;
	b=2zqjoMQ9YbTXFPqUiFUVsGO2dB5cpm13Bu/Vxu8w6n7F6NWnS9Mj9xT+5g1SC+TfvdAz
	 HBF98IMr9f1PPILj1BFJz94EUhBVutsf+38tAE/GWjJeBNko4rW9KNXZF/DdbLTFVaZ2h
	 4UgUnhGHbdhFv0qmj97fc9DTlJXoVWfYDyvJVTWn+OAcsm1U4fOB+l5En19NBRg36bjj/
	 w+aS5ZQhJ+YO6SFV7ZSlnUE5JFb07aNEQ0bggA+2r/82KIUw9CnweDcm2Mj+hwos8EH0q
	 VFO0V/KPH9o3GxH/Rk40FNWDyjmimdARDIBkJlCiWH5kSOSP9Lw5RRrxgvoGbg0ZJ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ENzW0eRw;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3944E606A31A
	for <linux-pwm@vger.kernel.org>; Thu, 10 Dec 2026 08:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3944E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ENzW0eRw
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so13376835e9.2
        for <linux-pwm@vger.kernel.org>; Thu, 10 Dec 2026 00:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796892073; x=1797496873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TBZ2gd27lZM1AD+RzorLGvDqqCP+IDBT+xBRqo2eZbA=;
        b=ENzW0eRwtfbJFyzCoCOrBPrccop2u9Ynp+KSJftDlXIV7enqVfk0UjtSsqnEHmXie+
         cXm6j3FbK1tSZ89w0N/BzjilfslFOYtpRsBj2gy9kSGel2NhZijfOWLrtPC6v24/Qhj8
         S5ycmw5Ukyw73oLjVRLfiV3CX7LA2FXK0N9pU4f4Vk9U787JqYjk8aVgrwTnri0VuG60
         dsfcgd5MzU/Z3Acz4fzqk0qsjAowW98nXat4a/M0ywTHjXXWOxrfdMFW4rqn6cPJIX3d
         9VpsvLC+8FpgPu+oY+DOP0Di4/M3/Kebag2Had9OLP/5XuU46L9OkijXIyM34n/9aAiz
         Yy8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892073; x=1797496873;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TBZ2gd27lZM1AD+RzorLGvDqqCP+IDBT+xBRqo2eZbA=;
        b=OAltiYJaoonhBuiBX9anwr0sipv4neRELmTp6MAy3X5mlEuneSJHfF9vUaT8ukzg8y
         DkFCX+5c4NxLhjpEszclYZwUdEOBuOIivwxPgo/l7W7odwy9TB5RYKIFVfd64WfS2fE2
         6eCdghoTdb7zWSUQ26BhHahTeYDt+ujwQaLxSDQy0wF5M7uPAWtCCnde6JKuOQ6HOZai
         uQ90lKT8kPFRcarltvFE0kOnpDQPAhH+sNsy2DkFPatf/X9JAmcFyyMGcl/mCbUG+ttA
         yKlicplF1rVyKvNbuDUgX5xrx/kgwo7t5pM89KP4F7z44QVcF1J+uXWrxYANYERH7lhL
         G2+A==
X-Forwarded-Encrypted: i=1; AL+hErEpzRTDf5Q5Gv1KH+HjCuGm5FPmDzkgLfxJ+NHrbLfWij0pFyDd5sLY5fKQByYeqkQ5fMmfEbnj85Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z88rz8JDCDPO9GIjhbmS2N1nx3yIQPwY4GbeX0JPSuhfBK5UNCu
	fG7D6fNQq7nxHXdjeu9M7lSSjuAatUgqnp4AuK3gE8mliuA47zWroRIyUpdLF5NggT0=
X-Gm-Gg: AZFdTZe57xa9x4RmVVR7tiBpyiaF6Zaj4nbVD29JE05l5pB9pDxSQDuHjIFbrS0iRZx
	+CvnY0hpgp7Cq/lC/N/0jzwlcqbjt0JeJ7xB3wnLY2eqU8FBsM2d4xkH5Gz0XtUjUXF0O5/ggJc
	8mGcQdCAsb8zSFueNIkHOKjvFUq5zko+uoS26BswfKe2TXRsFrA/4ET2STGMeE58kv7pYw9RyRn
	7f+WmhgNFrUsJtr7cA7CVbTyRH9UOxP7cObVSo2tC6KoVDWpdUMZfLX90exxpox4VT9JqtNmxF1
	QRO8aUILRXl8uFRHEbheLoMMXun5eSYZiXmBAUQjlRQwpSn9ZD+amxX+jypgOvNbslBGAN21c4b
	uB5kcYYRbO7hXm7urvntWoeSNlqibbJAVitVbRfb9mJRqHG4yPZ/d62br690W36G/YGAFXD15f8
	iOh9dyezQo7da0oODox+mNb+eopVZkm2RfUxIsBUn8FnGw2lPIRm0SbyX3uJEjx4V6h4r8iS5CA
	pdrIUKXh1vBE1L1/JyIwls6lIyH51EXk0xXou42ZGPC4fPQlBCrS2NxdoUrH7C491I/ZU/ALMJk
	DEWyG5IPz2rHZP3b/bxomtchX9uAReE/IET0jwjnHxU/bJI2kH/6me55qsagiS8R/uD/IA==
X-Received: by 2002:a05:600c:19d0:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bc0ed48247mr90358925e9.13.1796892072770;
        Thu, 10 Dec 2026 00:41:12 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadaca9sm24040965e9.2.2026.12.10.00.41.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:41:12 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Danilo Krummrich <dakr@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 Daniel Almeida <daniel.almeida@collabora.com>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org, 
 linux-pwm@vger.kernel.org, linux-clk@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Maurice Hieronymus <mhi@mailbox.org>
In-Reply-To: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
References: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
Subject: Re: [PATCH v7 0/5] Clk improvements
Message-Id: <179689206833.3916230.5467822246621413030.b4-ty@b4>
Date: Thu, 10 Dec 2026 09:41:08 +0100
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=620; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=MjAZ3QUqTWas0uKaYMv/9oO/5KmWv+fNCm9uHpu3gpM=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNlSqcsVy65Xe89trJv0+NzWJYKW3g8Y+ZZMLlzmN7s/6
 9YN7gczO0pZGMS4GGTFFFlquKvF30lqfZk1Xec2zBxWJpAhDFycAjCRvxWMDE33Fn3flGXhPFfh
 7L53NryeXMfqhTQ+3zfdeHOjXpXMdzZGhsn7Ga8wdGqWJs+vXBb59XxWjU11TLWwyO0KUbMyq1V
 F/AA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

Applied to local tree (clk-rust), thanks!

[1/5] rust: clk: use 'kernel vertical style' for imports
      commit: d38f232f0dc16793b1d488dd4685b9aa885e5614
[2/5] rust: clk: replace `OptionalClk` with `Clk::get_optional()`
      commit: 6d35c16abd7a64a1a15d0bd717b7858f076bf186
[3/5] rust: clk: use the type-state pattern
      commit: 7bafe7b3dad6425c81d6f61627105c615dc208f0
[4/5] rust: clk: add guards for scoped prepare and enable
      commit: 0ec8e432ccec5494d6f4b04e5f67e843a9f815b1
[5/5] rust: clk: add `ExclusiveClk`
      commit: e27093f7c6374debc9a282c32d711391166dbfd4

Best regards,
--
Jerome

