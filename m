Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063411;
	b=d6ixFADyx82FfG4MqIEG079sDEBhjDAB6SM8LYEwMXRdX4qow1DOWDhAbPUh0/+1Ivx6
	 RJ83rrF/MLlft/Cu15dU4ZilvFqVlI8iDu7KbctX+R53JfOTjjk+3ek/YDQwG6WGVhywX
	 obeBqjSiWTQfye715Sgdp8y5AXDNTZKJdpJ6JLckOVgDahP1LsojrGdGz7TQYIhSRACko
	 HNSnJNIEbnfJZiGGQpfc6ZhJSy7Y92UYWjDLpPdjYrwKR1M7eAt30WRY4AV1/+o6liKRM
	 UEz4OM5egVVPLFetrT/dF0S6EBxfILcuQRspJTegws661h4bJOuQlPz9BQ4NDlmZ5Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VQk79rwWYqS/8NfeI4mFgaYZDR/epb4hPa3mm1Pzq0w=;
	b=qtRT7wTrhnUhM3OLDNzozyE3eU8cd/kXTNI03kSy47pE2k7+D+OgQbMJuCfssZoiceNy
	 gP60VeR9qtBgzRsWxxY20Y44P32HJ67HhZZMY7B95s1rAdBXc5RfNH8fuzT1DT/UEFaEa
	 c+F0PEdiS5nCcOjOlXi6w/rN1cvVv5cij1Mxu3WQQ3DzHzgHoSvQpeOrxx2Z6rY7a7vO2
	 3q6LVY+dhbcDOi4bGzY+/7cDvV8vzKsUDKMKOQ1PPlaeSE8cVsW4J8taJA2Jzn2kLVOD3
	 p0Cyx6obGhn/gXpTIKYoPlo28kVUxTbTxDy6//FQaA1kr7jZZggGyG3hepwDL+VTfPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uci.edu;
	spf=pass smtp.mailfrom=uci.edu;
	dkim=pass header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=JnH7rMVY;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27EA606A32A
	for <linux-pwm@vger.kernel.org>; Mon, 30 Nov 2026 18:30:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D27EA606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uci.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uci.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=JnH7rMVY
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5bbedcdbeso2906c88.0
        for <linux-pwm@vger.kernel.org>; Mon, 30 Nov 2026 10:30:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uci.edu; s=google; t=1796063410; x=1796668210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VQk79rwWYqS/8NfeI4mFgaYZDR/epb4hPa3mm1Pzq0w=;
        b=JnH7rMVY0tFthcMtvO484yADyzveNIVq1+0+vuYU+FYYM8kWrAI4k/Z+xRY+IQobt0
         xwvprCA69+WqcWjJ2fB1704acGWX8HASkz7c+gRJ8rbaQwyzM3/zYtrmucK16UqNlO0V
         pltSylal9fAVlQlQdt4j2pU59t+c2G1OcK45IYcrwaoipeyXauJzd0/40jVvh6FMGL7J
         0x8gd/FXCAN3iNl0kNY7ME1e4WSGWcjZbIylaDKTEG4CTyIMozscTmnoMUzioRAemymU
         2oWEFQiuaquLgjpDQGXxv9gGUj51LP7waXSL4wj5fHbfyInqlqYT1+CiTUJWpBnekI6u
         nNag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063410; x=1796668210;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VQk79rwWYqS/8NfeI4mFgaYZDR/epb4hPa3mm1Pzq0w=;
        b=Jb4LLNE1aP8+tMmMEHuZQE29dNT8n1cJT444u12o892PAxcHmBs9LEjRIHC9oleHlm
         r9asZ+s3vF97oMtoVkO+2lHDKBfyEeSS4p668KgFP0oU5YagW1tNyuvfjtSIc7Yd1ycf
         K8WKRzS75uCHinwIWwOh9OhZb9Dv+eSd5aMsRqqXjpN16fvnh/kYaPNcqbJA4ZzaLyYE
         8x1wWYYME7FmEIVjXr+qxQG5dkqwPTH2Yd6cJaFXpzyrWnvY9MKlHsAIQ7f5bOvaZnnA
         Xpl3/eNpLZv2SaW8cGOVqOaByIX4idObXPkvmharZZX9OOoE5Yu6tLQdA6HoNUu2x8RG
         qHcg==
X-Forwarded-Encrypted: i=1; AL+hErHqJk9whIjM/E+DeRAsCqKh4XiVwsZ8M3ikjRvOPTr3KtjSTluDqnqIJaq9xN5rCBaJ858KMU8iq/I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dqexjE8PdL9D/7Gv4T0IN+O0yBmlXK4KsILuyuNf1xnUcke54
	zHW2YVFA6PFh6qZ8L5Qy7AH2pe9LWI8YiPt0kj24c++vtjFNiAMkZahNOT8hguUaggo=
X-Gm-Gg: AZFdTZeIVzyS16Lj25/9BSCWKPD39zf2PfqJ9y39UFPpVFcYdZAxT2pUh5tbksS+DhU
	KzNr9NSOn6HYKV8j4XkBU+Q+v5g3dzpH74KhM3jISGhod6+p2TDQ1QVs+iGL1jxAYyxBMumV/gu
	nmru/cjCEujdMTQf9G+PQUzZ4VBarKZZ7V3mOqWesx+AJmCF649sjQzd5otChIHQ41hBn/Yhp35
	EmCTWXnKaBwScPddZ5eeGuo4TzUAK7dTxdLfRd2FX3LsxDhA0d2oNVX5jNe6U4KrsIe5ss8KqUW
	VUJlpA+hLt9HZ7HBn7Q304z7CEb93IleB99cnOr4dZVvWt8h3PPced9HJke1yGDIJW+v0e4+gGE
	9sHhuvnrZgYtN8ND3RN9FKcpoGk7zuW1XHurXMocemzxr1tk6xDvGYfGvQUiv0vDiYjo+0wvyvZ
	TLTd2s3SOO1Td8GBjidIjJcID3cvlz0Ah999vjD2RxqhYd/UTBDxk1jn1EeBfNUPDfAzRDDaJXq
	HnckjgZGefsXm19nFvxxzgsxB6KQ6UXKnfZW4be2CbRvMaH8+1Em7gE1vhhf4hvIQ9UeJE55rFe
	CR3WyWjh4tW6G6WuJ3ivdONpbxcbUwWRFmfKxqvxZiAdZCtIZ8MK1W+IrB8//A7b3xnKA5NN+uG
	vgc76bi3nJP07ww==
X-Received: by 2002:a05:7022:7f14:b0:1b5:39fb:c6ba with SMTP id a92af1059eb24-1b5568fe968mr30760663c88.35.1796063409669;
        Mon, 30 Nov 2026 10:30:09 -0800 (PST)
Received: from guest1.. (charm.ics.uci.edu. [128.195.4.118])
        by smtp.googlemail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm121356992c88.14.2026.11.30.10.30.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:30:08 -0800 (PST)
From: Priya Bala Govindasamy <pgovind2@uci.edu>
To: m.wilczynski@samsung.com,
	ojeda@kernel.org,
	ukleinek@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	elle@weathered-steel.dev,
	linux-pwm@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	ardalan@uci.edu,
	zhiyunq@cs.ucr.edu,
	dzueck@uci.edu,
	pgovind2@uci.edu
Subject: [PATCH v3] rust: pwm: reject over-aligned driver data in `Chip::new()`
Date: Mon, 30 Nov 2026 18:30:07 +0000
Message-Id: <20261130183007.15225-1-pgovind2@uci.edu>
X-Mailer: git-send-email 2.34.1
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

`PwmOps` does not restrict the alignment of driver data type `T`. In
`Chip::new()`, the call to `pwmchip_alloc` allocates memory for `T` and
aligns it to `PWMCHIP_ALIGN` only. A `T` requiring greater alignment
can receive a misaligned pointer.

This is a soundness issue and it is not triggered on any of the in-tree
users.

Fix this by rejecting over-aligned types in `Chip::new()` by asserting
that `T`'s alignment does not exceed `PWMCHIP_ALIGN`.

Fixes: d8046cd50879 ("rust: pwm: Add complete abstraction layer")
Reported-by: Dylan Zueck <dzueck@uci.edu>
Signed-off-by: Priya Bala Govindasamy <pgovind2@uci.edu>
---
This issue was detected by FerroLens, an LLM-assisted analysis tool.

Changes since v2:
  - Use `align_of` from kernel prelude.

Changes since v1:
 - Moved the definition of PWMCHIP_ALIGN to include/linux/pwm.h and removed it from drivers/pwm/core.c.
 - Simplified commit message.

Link to v1: https://lore.kernel.org/all/caddec5478a0d39a73152247a60bc21b3c609cc7.1794600927.git.pgovind2@uci.edu/
Link to v2: https://lore.kernel.org/all/20261128032029.9516-1-pgovind2@uci.edu/

 drivers/pwm/core.c              | 2 --
 include/linux/pwm.h             | 5 ++++-
 rust/bindgen_parameters         | 1 +
 rust/bindings/bindings_helper.h | 3 +++
 rust/kernel/pwm.rs              | 5 +++++
 5 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/pwm/core.c b/drivers/pwm/core.c
index 4c6d716e5fde..520e5b788958 100644
--- a/drivers/pwm/core.c
+++ b/drivers/pwm/core.c
@@ -1594,8 +1594,6 @@ static void pwmchip_sysfs_unexport(struct pwm_chip *chip)
 	}
 }
 
-#define PWMCHIP_ALIGN ARCH_DMA_MINALIGN
-
 static void *pwmchip_priv(struct pwm_chip *chip)
 {
 	return (void *)chip + ALIGN(struct_size(chip, pwms, chip->npwm), PWMCHIP_ALIGN);
diff --git a/include/linux/pwm.h b/include/linux/pwm.h
index b11ae91723f8..efd14a777b44 100644
--- a/include/linux/pwm.h
+++ b/include/linux/pwm.h
@@ -490,8 +490,11 @@ void pwmchip_remove(struct pwm_chip *chip);
 
 /*
  * For FFI wrapper use only:
- * The Rust PWM abstraction needs this to properly free the pwm_chip.
+ * The Rust PWM abstraction uses PWMCHIP_ALIGN to check the alignment
+ * requirement of the pwm_chip's driver data.
+ * pwmchip_release is needed to properly free the pwm_chip.
  */
+#define PWMCHIP_ALIGN ARCH_DMA_MINALIGN
 void pwmchip_release(struct device *dev);
 
 int __devm_pwmchip_add(struct device *dev, struct pwm_chip *chip, struct module *owner);
diff --git a/rust/bindgen_parameters b/rust/bindgen_parameters
index 5bab3cf06336..8e70ef2e34fb 100644
--- a/rust/bindgen_parameters
+++ b/rust/bindgen_parameters
@@ -50,6 +50,7 @@
 # recognized, block generation of the non-helper constants.
 --blocklist-item ARCH_SLAB_MINALIGN
 --blocklist-item ARCH_KMALLOC_MINALIGN
+--blocklist-item PWMCHIP_ALIGN
 --blocklist-item VM_MERGEABLE
 --blocklist-item VM_READ
 --blocklist-item VM_WRITE
diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_helper.h
index 3791af0aadc7..2af0af4f6858 100644
--- a/rust/bindings/bindings_helper.h
+++ b/rust/bindings/bindings_helper.h
@@ -114,6 +114,9 @@
 /* `bindgen` gets confused at certain things. */
 const size_t RUST_CONST_HELPER_ARCH_SLAB_MINALIGN = ARCH_SLAB_MINALIGN;
 const size_t RUST_CONST_HELPER_ARCH_KMALLOC_MINALIGN = ARCH_KMALLOC_MINALIGN;
+#if IS_REACHABLE(CONFIG_PWM)
+const size_t RUST_CONST_HELPER_PWMCHIP_ALIGN = PWMCHIP_ALIGN;
+#endif
 const size_t RUST_CONST_HELPER_PAGE_SIZE = PAGE_SIZE;
 const size_t RUST_CONST_HELPER_GENLMSG_DEFAULT_SIZE = GENLMSG_DEFAULT_SIZE;
 const gfp_t RUST_CONST_HELPER_GFP_ATOMIC = GFP_ATOMIC;
diff --git a/rust/kernel/pwm.rs b/rust/kernel/pwm.rs
index 8aa47304bec3..7e18ea4f209a 100644
--- a/rust/kernel/pwm.rs
+++ b/rust/kernel/pwm.rs
@@ -587,6 +587,11 @@ pub fn new<'a>(
         data: impl pin_init::PinInit<T, Error>,
     ) -> Result<UnregisteredChip<'a, T>> {
         let sizeof_priv = core::mem::size_of::<T>();
+        const_assert!(
+            align_of::<T>() <= bindings::PWMCHIP_ALIGN,
+            "PWM driver data is over-aligned"
+        );
+
         // SAFETY: `pwmchip_alloc` allocates memory for the C struct and our private data.
         let c_chip_ptr_raw =
             unsafe { bindings::pwmchip_alloc(parent_dev.as_raw(), num_channels, sizeof_priv) };
-- 
2.34.1

