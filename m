Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294586;
	b=xZi46mMXW3RmagybHtUubheqYU6gQ8cl0xFdDQdxshXf+29nTzXkbsQeJSndo+7L+Yqp
	 x0FPvC8yoHVMztha6FdOQPe/XcMos2pv/8zEjvQnvKuWSIXppYahNCWYs9k9IyuYdnU3m
	 jIF5WP9bCaXdds2rDoWmleH2KJ3IpsW28TUn6okqSW4uZReBMQYCtpxEWPUFlFPfi6bkB
	 Y+nxxfFBIfn9d0dtwSzPFcVxEOOH4SFWoxu8yPUgRUw1T67hfah1gUWMzkkIl16nW/nRn
	 kx2E5+dBVM+dV3QjeiOPxwO04DyTvcqXMGtKyvrMu2CnBz2ghSrSJZlbiQqtipHdI2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hvT/YtVg50iPB9ZwOUsFQB/alyiNqpAg3iplSrbKjuE=;
	b=NIMy55UPg+nnqe7YScmLOqFewx+DNrrjOCgCNdftAgCfaJ8qo9CkW9U3HLJphd3/hVyl
	 qKfhwgzZDp6Ds0a2Bztb8nXGq/cv9ZPUN5rTwZxCYbuafZb0kT45QmpJs3uH22W2qhgoK
	 Fopcbp+CQddfgxxpWP4dII830il/vDPPFMCx6VVh2taC2YhcFFLJjMDVWf4PkjCdi9PqY
	 1HlrYR76aHcKjgpo1Y85vTjgxcnsAB4tBzTVzyPTtLWHZJmQNnroT9zSk8YaxEmdO1iLv
	 2UGVZBSXaT8lRD4h12EGuwVfGfX0ICbwPZyr543Be75bYb2Xr5/JKT6ZBfnS+n2A2jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P8TJl3J+;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B314606A322
	for <linux-pwm@vger.kernel.org>; Thu,  3 Dec 2026 10:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B314606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P8TJl3J+
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b413997581so9628353a91.2
        for <linux-pwm@vger.kernel.org>; Thu, 03 Dec 2026 02:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796294585; x=1796899385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hvT/YtVg50iPB9ZwOUsFQB/alyiNqpAg3iplSrbKjuE=;
        b=P8TJl3J+fBc+u02G/ZVthbNv0P8UPlQrsujQ8HOwgwxC8Kt6aTQ5mZA3ruDCQlh6Wk
         SD5S3X2fRgTZGaH0PDQqC6bt1Ry+/9eJX7uygJSUqi+kLbMy8Rgl3siO+uIRG/DfTgU6
         h/iT/PYTXvHTW0MsgmBxsbSe178mHKhQTTIm7MADxSxlDvA8xiczuVE/C6zGNJnUaHu3
         yzoKR+9fkhuGtkP1lyq2zpNpfydMs3JxSxQEbog7Aqm0QgvcuawmFC5XrU8nQ5JXbTDM
         NmFpv74tQar5UOyCp10ByMOmEHkTymDIMjqfOS0w88iQf4psEuPUw4TaBYtfFKBynwqR
         7B9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294585; x=1796899385;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hvT/YtVg50iPB9ZwOUsFQB/alyiNqpAg3iplSrbKjuE=;
        b=GseCIzPE0VAAmp26h7Cg8cetu1wS+DE9Cxokiva3QcueeK11Kt7iObI1wcqdhW1Wh0
         4yQSa85Hqy5tjQy9JCCWiD3+Xc4tBDDuxgJmIQOLFMiXaQxD1aTJwLZYPsFm1F8TvWi9
         fygyP4bSgIby1+WW0g0bpymNyHJ4pFbweqKIXOcw2NvrEQEsHFnDOSj1Pj6z6PL2Xq3G
         /6csuLVAUMxfAB3KH4P/PMu5B37nUyzp/o7SiPjwYR0VQYy0hNnslxmcFkryqGqjIZ7z
         n/fw+yBTxJuMD9U4FwFdXxd7hZMGoZBHfCBqdcHAALoSCKrBdN9wldnVkaJdz2Zpf+zG
         voDA==
X-Forwarded-Encrypted: i=1; AL+hErGQwAtkTiQ2RmocUjZ1Qa+amKIIH1SNUEFJxCu1f8IdjZgmqMaKjCBW5ChjbqL06MQNJ6pgP+aB/Pk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sMrlFimwxOsUuRD1a10cPp3OqGma5nEXxujsD20D3Ii+vSTfw
	aJN6EHYVjjdquTXKMq41GZSRxYtyNpOvuf3Liqf4AhouyIWfoFBE/VOj
X-Gm-Gg: AZFdTZdHSu6QUzLwMoZwlmNsxLIHEbSsJJL65f1T9NwJKhB9hDNqte66dQPVeSX2pZx
	XI8llPVqTQUBaSWuAVXwMYYebSuwONKRmT+ZJN4OaYhedVKAjCkR7kUMUpiH5YqbS5HO5AuzwEA
	MSgR3c9f552OWXo9ghxSmEnNUQA0T5uGphZgNMs6kK+rxbpFbpw13uGARwhQ4MjBTqqKsRxhtjd
	iQ6NN96310qNYiTanWfnlRqAbZmIgVanlSbCG4nvlmrDMUSovSZ5Ub4svsrhYvpBDsl6C/O/6pe
	Y9UeWFpdqjtzyWbwdc4sT5lQMBTwfCibusCLxfOUtUvewxgg3phcHKAlFksN9Mp+5d28WW3mCm2
	keh1aim4VqrOrGWi0aI5C1mrxLvja++xdqG3cNBoUb4hGwHqgnsCVgI6lhX1d4H693kRP66dxNS
	djLqQ87Idg8JUWCLvpRqg+lQpb10bZuFN6RtP6W3Ihvow3QPi1v98imFpiNhB73YjB2BBksLoTa
	hiF0cUaF/z7pKhmKUvSlWeUwfXgtDTNN/AIY5iZcxGIi2aPEeJqlkOC9LpsXIxSYRWQTF7piJCW
	2ttfIRIEgt8i2AYwHRz0pPBBSEz3Q5ON7iRPd6idOanTVM84Q/uBc8cyPfc=
X-Received: by 2002:a17:90b:2f8f:b0:3b0:ad59:7199 with SMTP id 98e67ed59e1d1-3b41c942629mr39418768a91.32.1796294585322;
        Thu, 03 Dec 2026 02:43:05 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7649b90sm3723709a91.4.2026.12.03.02.42.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:43:04 -0800 (PST)
From: Franklin-Qi <yusq77@gmail.com>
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
	stable@vger.kernel.org,
	Franklin-Qi <yusq77@gmail.com>
Subject: [PATCH] rust: pwm: remove unsound Device::chip helper
Date: Thu,  3 Dec 2026 18:42:41 +0800
Message-ID: <20261203104241.101453-1-yusq77@gmail.com>
X-Mailer: git-send-email 2.55.0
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
Cc: stable@vger.kernel.org
Closes: https://github.com/Rust-for-Linux/linux/issues/1274

Signed-off-by: Franklin-Qi <yusq77@gmail.com>
---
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

