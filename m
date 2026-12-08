Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714830;
	b=3FhBrW4K8rtW6h8/Dh7HcenmBwj2vwskTZqxYOIT1t4pKZPIW60xuCCH5+/yj38EuZtV
	 t0kmRlLZ+bt0VVVrDwRDFJ80FUdYjUj7OKjqltjIpRZUirFdJ9sda+rjSWIq0f5EdHGJa
	 Ong+qoY+NL3QDIPFCpgt+Kup4H4NDZgxM4C/1MJSw2/jwJD6/z3WqQ2ooCR9Mq9f3S5ab
	 NlOOAiyeEIB+sLLvD9Z03dIZwj/ZOC0gd1+ezD2XplnQ7E7eLMiBchr7sdEdNu7Y7lFtF
	 WD2LlCKWTt1jwfP9IG6lO5W2muBW8ZMHCNprawlM2MbRdyiz5ulH8uT0VnrNPrMEypw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=003kO2wYBM55vYCUN/ifqJrn4nPtXq9aklqw0/Ps9ak=;
	b=QxuUTCUhA2TY/U2LBJVLUQyesOqiZFrbcgVLcalExVl3KSbsi4l5gd059F4OL4iuosMr
	 gcCIzoqBqBdu4JTqS9Gd+eWmafjS/oaE8eebk6obWu5x0iDuH/8TEUGCa21jerwfRTNv9
	 clGWUJ0BQxCh63fjGYBV91ojZ0pf7xyIli7C5vl6te2AFooLNQq618ZbfHSYeW8/xgQjK
	 d5ylrfNWP27G80cJtqWllQuu9AWquQ4SxfQjF0MYF6iq9RzSYc9DnQpts5lgdJYa1onn9
	 bPNdhXeJDVOH/KRVf8rODbh6BxL7xDswutAvElRqAsWNl2p8FxL7UXKX6k8iHgy6sCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7SBEDtP;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BEA4606A334
	for <linux-pwm@vger.kernel.org>; Tue,  8 Dec 2026 07:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BEA4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7SBEDtP
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce14f644f55so818079a12.3
        for <linux-pwm@vger.kernel.org>; Mon, 07 Dec 2026 23:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796714830; x=1797319630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=003kO2wYBM55vYCUN/ifqJrn4nPtXq9aklqw0/Ps9ak=;
        b=T7SBEDtPsacshQ4vSG03srItcACfJAGe7JIs7PCyg000sDQf2EhtDNbSPe/X5yj2Dp
         2py5anRQM8BtOxija3gRCmC8+NgHc4cUNWqIHQZMKOSL7zFYHwx8kHvRwxVzZ4YtN+mc
         Eh5FPclcvXpvEaWEiJugFAB1HFj6uU7AGVmYMsZOq7m+KX6qHQt1yrs7iDsIJK6QGhtg
         lUR/UAk6LVKCaggVKr1Nm6oiq1ed2bXY2QfzORiHBR3+4HBuuh/L+7y6tjeFSM/7DX4i
         lphS/bUzial849Y9701hyfJnGUqges9uaUXlyFX0gz7cdtzAQBDRcbHKVJw7/u5QUi0w
         KV3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796714830; x=1797319630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=003kO2wYBM55vYCUN/ifqJrn4nPtXq9aklqw0/Ps9ak=;
        b=i3gcov+0LufJ+qzd8AhPnk1vushZSkgbsXsNr63QSK5IWqHBKEVg2Uhgp9zGnMH6C3
         dsePhWLVjhNnV5Z3p6alGJCvHwewW64Pn3Cm3Ju+pbw0w8y7tud1DrFg12Q4jzkohndL
         +6A+i87EPCWCip5SF0b84/bQG0jk95wKq6cq2BgHgxKv24dl95uQ0Xd5n4K8kIniSznj
         YHwSz7tdgS/5sn91RVCSBXZDeqS0A33Ssl3zp0NZSAzDer6chZuF4/6/FAdhFO6Cb1sS
         6TywWqW4yZVMnvF58lWOGIj/EeuBZphzEFEcZlUAd9F+MJA9F765qSjamzg8+5XGnyJ1
         rHSw==
X-Forwarded-Encrypted: i=1; AL+hErGtSKviHduAVnxf6Lm0cmaP5F49PvkmiR9v3/Bv2d+AiFmW/hQxsXb8nj28AG+FDpcQ3rm0tCwMTxM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmhn1zHlNJ3Xo5IVWpq9ShjEnULioCMwd/tT1bJ+R6R//w1W6l
	hgwMSUuzqCMtc1UfN9OLU1Ct6UO+vPYD2rG41hQG8Vo4CJBP6jeTNXZi
X-Gm-Gg: AZFdTZfCmnSCVs7TncJnzAgyu0zD3HFsUuQuJhgKYTc4+DVpe5kcS4yycrAZTg6xpdP
	RACH0DT7atbL7qX/lExVSnAO6EPbsdB+qG4XGoes0JQ0qHXLheCK2FJq+m8NidVqXKQbu/FgC1E
	X1oVY4fwc0qrOhIGqRti7pp63KudevYtlLfloA1zIvQZe51pwg7cfDMhf7tq0NlrTMbKRhwFzD2
	dnBKnU0mefKhlOLGxcNfvWlpijl7VfEIVBRR9AsKEEun2BLOjFlo0C2MBvCZg02m9dWacmE8/zj
	6I/oEwo3NbFyg48/6oOpjcWMkX00WbtfQhAObxPd/8mJ5Sl++Jm3hBtqa7uy2klr0Xr3bbhTN7L
	7aUIPxgtwK9bOm9wNj42ow5YElOD8t/z9//RJHmmDkslfhRMnihyoiG5jGJ8qrqv83GQ6Xz11O/
	7p53ThDZPEfPR40HvBgv899UUexHHVG0vzqf2AUJLjD+uOYIssz59Q57FjJBNq5kG6cQrYD5/Yh
	MDSGiS0d4hJuuKiZAZIsW1+2FLynPTEKG6nfXwTpN1FgEYi8pJKrb2edDjngEc18bpFbXrA/VS5
	tDzKfazM78avYemUQZBfjM+SSxl8uy3fRlmasA==
X-Received: by 2002:a17:90b:248e:b0:3b7:dc53:d76c with SMTP id 98e67ed59e1d1-3b7dc53da9dmr5089275a91.30.1796714829514;
        Mon, 07 Dec 2026 23:27:09 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd54115sm2824135a91.14.2026.12.07.23.26.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:27:09 -0800 (PST)
From: Shuoqi Yu <yusq77@gmail.com>
To: Michal Wilczynski <m.wilczynski@samsung.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	linux-pwm@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Shuoqi Yu <yusq77@gmail.com>
Subject: [PATCH v2] rust: pwm: remove unsound Device::chip helper
Date: Tue,  8 Dec 2026 15:26:42 +0800
Message-ID: <20261208072642.7500-1-yusq77@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203104241.101453-1-yusq77@gmail.com>
References: <20261203104241.101453-1-yusq77@gmail.com>
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Device::chip::<T>() is a safe API that forges &Chip<T> for an
arbitrary PwmOps type, after which Chip::drvdata() reinterprets the
chip private allocation as &T. Callers can therefore type-confuse
drvdata from safe Rust; with a larger forged T this is a slab
out-of-bounds read under KASAN.

PwmOps callbacks already receive a correctly typed &Chip<Self>, and
there are no in-tree callers of Device::chip. Remove the helper.

Fixes: d8046cd50879 ("rust: pwm: Add complete abstraction layer")
Closes: https://github.com/Rust-for-Linux/linux/issues/1274
Reviewed-by: Michal Wilczynski <m.wilczynski@samsung.com>
Signed-off-by: Shuoqi Yu <yusq77@gmail.com>
---
Changes in v2:
- Drop Cc: stable (Michal: no in-tree users of the removed helper).
- Collect Reviewed-by from Michal Wilczynski.
- Use real name Shuoqi Yu in From / Signed-off-by (Franklin-Qi was a
  GitHub nickname; confirming Miguel's DCO identity question on v1).

v1: https://lore.kernel.org/rust-for-linux/20261203104241.101453-1-yusq77@gmail.com/

 rust/kernel/pwm.rs | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/rust/kernel/pwm.rs b/rust/kernel/pwm.rs
index 8aa47304bec3..4cb5a15d0d8e 100644
--- a/rust/kernel/pwm.rs
+++ b/rust/kernel/pwm.rs
@@ -101,14 +101,6 @@ pub fn hwpwm(&self) -> u32 {
         unsafe { (*self.as_raw()).hwpwm }
     }
 
-    /// Gets a reference to the parent `Chip` that this device belongs to.
-    pub fn chip<T: PwmOps>(&self) -> &Chip<T> {
-        // SAFETY: `self.as_raw()` provides a valid pointer. (*self.as_raw()).chip
-        // is assumed to be a valid pointer to `pwm_chip` managed by the kernel.
-        // Chip::from_raw's safety conditions must be met.
-        unsafe { Chip::<T>::from_raw((*self.as_raw()).chip) }
-    }
-
     /// Gets the label for this PWM device, if any.
     pub fn label(&self) -> Option<&CStr> {
         // SAFETY: self.as_raw() provides a valid pointer.
-- 
2.55.0
