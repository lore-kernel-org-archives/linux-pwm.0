Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308354;
	b=gO6wkVTYRahlo5wbEA7MZ/8lSEyUpIP6GVbHBGBoieFf57SADyvbX0yLk4m9egufukmY
	 5F90Joy7MdGd1z7Zqb3U8Ia+r1DlR3twPXfM4pht2Fr0eSJKJhDff8OqYuNRHp/R5/ttu
	 Cc5rygulAVF7fNvILHcGLqcRB1Ui8kWy479Z0pxdR7Pi4UncExyNyqmQEw3bSODCCeWgx
	 hA4YLAsIVsTRpHm72Nb7gnhEHGCLin34N2QXdlGq9N9BLBV3xmfV6pZR7r3RnQEsOf2pZ
	 FwJMNQHPZyzKZup49y3OOAtne7RpVro4vnHMtisSxiQxwvjZNfBXz5EaIt5c6EjHXuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IwyKy7tdNyE0rw/iQOja1L0ykCir/8eaK/GTudTtQgM=;
	b=OqcFAYvX6ZOexpB6KTCixLVrl+2wRW5xEdgd3BjX07TrvRMAmg+sH48Xnpwtpo9tk8OG
	 YBZbgfvu/gdyBtw1e5K7/k+qwA/K+T9ObZr2PkOF5ILB8pm7zhzHw2VZ/EpnSGfNjoagx
	 QM1U7Vr+/kCBCyR2JNltJ9byOIKSIKSJ3SQDuUSFYXsWV4wmfEWL/FgFWVvDQozNHC4Tv
	 i2CVkIoUxxtxrwjWmpBjv/Fl83VoC0FUCY/ngVb3NV3PrCnrRFs8jUDxgdiJlR4tHj7fk
	 4wVJPJzZgxIXuAIQlxP6DA4XIGpxCApWFRgarMoC/p9ODy3PxhZJEbhj1l5ddxSLmjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pce0+9s/";
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E73606A32E
	for <linux-pwm@vger.kernel.org>; Sat, 26 Dec 2026 18:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55E73606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pce0+9s/
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-92651848f35so21524436d6.0
        for <linux-pwm@vger.kernel.org>; Sat, 26 Dec 2026 10:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798308353; x=1798913153; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IwyKy7tdNyE0rw/iQOja1L0ykCir/8eaK/GTudTtQgM=;
        b=pce0+9s/IJkg8MFwqy76Njlr2dcEbKJ4YXfdleVn8dzNZ2oNPMwWqFOOOSs0UBKbRk
         JhdZcX/HBI+YMg+gbmpemEOx3bczKjf9H/L9ExBoQHtLp1TRxL4NpXDe5jKrTcN1nCjj
         Oesk0R1zLgLFBi26yeBnkDgyQ50N/UHm7LsxmkKDnu749/zOye8d4J9srTROrXLX9X8C
         CBzNeOZ3i8lja7kFpQhf13Wjb0HBcav6WVgFtm8Iq1btBnq+g4kuxY4ODElAhNcmVHT9
         PpHED28a8Pgi7wYKayR0R0q0O63xtD6EnW8suqSkL3nmfD5j8XBMQJiZl5HHiXljUEqW
         f7Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798308353; x=1798913153;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IwyKy7tdNyE0rw/iQOja1L0ykCir/8eaK/GTudTtQgM=;
        b=ZJ3KC39r4fW+wplxFDXiw9ivuaX9U5daCHWkS/hbRwYREfO5AqjJ10ftP60dymZZEi
         fxpsraboZO7yJXoydRVWThTUzEu/fFbdhK1+mZD4CKnDtwHNMt9gFRBAqF9Zul3tDczn
         blD6ghJwEXVoPGMP8qOaBkmJ22OFW8OmrAAH09EV9dIEPKHU8LLxE4q/qLSGGBFkxXbW
         n4gSNVOvDxxZCYDMM8f1JgueSUGP9CdoeE/dWodVHiJWI+ZNFpnok1gKkSc4txqjXk5H
         bRZFf4BBn/Qj/s2cFZyrogTw/HC/l4L9vZJv5+cBne+QAIC8lXJejQt3ySkmOgaUII5I
         hpPQ==
X-Forwarded-Encrypted: i=1; AL+hErHY5e+ahtn0rijvpQVAlvEIFsHMmUbupumyedmNd3A2Kh5QLzk2esgazzPMyOKMK0jamCPW3aBmSJo=@vger.kernel.org
X-Gm-Message-State: AB4q+uExunJ8q3PKIA8pt5hsn9hBnlWPuDEsyb6n8o3YQDCbnGaImdAK
	8RWTPMiSh2tznUVd+LWdN5jvPFVUl1Z1uXeOzZ4QEh51Ueby5/a6xA1e
X-Gm-Gg: AZFdTZeip/cBbdkvCKJqQidDP9s92heh3Y41SVKLhxW+xDYz+DTmCykY+cVj335fEmH
	Uz7fMTEGqbYdDWCXeXvfcrRmYdnba+N5mxK0OTLVGNw68X5Rh0GBKvtYDg9ZUgahiwAxgHAljeL
	12bM/T9k3sd0uQmOtmkcAQlSUH1NcD12LARQ7S45/n814Cnnuz+5Ys+LqCVqAAZ/djhn5Hk4gZc
	WqVperKB3psDbb/a/nrsdyhtkg5yIXKyTPbXl1N7FT79F3fpbJricqZBqUQIcUYZRp9k3oOTRXt
	kPR2vx8nR8jQ7Fml7V2CrTpwl6tc2K0OjDrqE8Z4+aSFgln2WTiTrVzC66ocEjpTBGmM/8oqRfP
	ubiV0zio1RYgrqo6YEP0GYr3ypqcd+XBm/2s/V9CpRsy6AE1wxLkGG5JScJ+y7Dwsf5U0IZt4Ns
	BAdBch3bdhCAasSi57K4fxdUEB+zFKL5k+5ZDucwq19SIEo52nVUU+I5zfkpFSOmPePbg/rlspZ
	NeWmYDEqSLQKDnPxzH3FS3WK5X4nJqiTp57Kx7T5uQgHGvYR//HOAg8fg+yaF67uwSJ8zNOE+ET
	BtzJ5sZCtsuQkrLyPuaKmg+Q8/I5LdyJaPGMwXeBIqMEL94wgVxbDeMVGla82xEKNU/3S74Z
X-Received: by 2002:a05:6214:3201:b0:921:b8ca:a064 with SMTP id 6a1803df08f44-9249fe84831mr277938536d6.47.1798308353194;
        Sat, 26 Dec 2026 10:05:53 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92478e771dbsm184088376d6.14.2026.12.26.10.05.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:05:52 -0800 (PST)
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
To: gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	ojeda@kernel.org,
	dave.jiang@intel.com,
	jgg@ziepe.ca,
	saeedm@nvidia.com,
	zhiw@nvidia.com,
	m.wilczynski@samsung.com
Cc: david.m.ertman@intel.com,
	ira.weiny@kernel.org,
	leon@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	jic23@kernel.org,
	driver-core@lists.linux.dev,
	rust-for-linux@vger.kernel.org,
	linux-pwm@vger.kernel.org,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>
Subject: [PATCH] rust: device: fix parent device lifetime assumption
Date: Sat, 26 Dec 2026 13:03:15 -0500
Message-ID: <20261226180315.879739-1-georgeandrout13@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Device::parent() assumes that a device holds a reference to its
parent for its entire lifetime. However, device_del() drops this
reference without clearing the parent pointer, while the device
itself may remain alive.

This allows safe Rust code to access a freed parent device through
an ARef to an unregistered auxiliary device, resulting in a KASAN
use-after-free.

Replace Device::parent() with a raw pointer accessor and restrict
auxiliary::Device::parent() to the Bound device context, since a
bound auxiliary device is guaranteed to have a bound parent.

Adapt the PWM abstraction accordingly and introduce is_child_of(),
as suggested in [1], to allow fwctl to compare parent pointers
without creating unnecessary references.

Fixes: a4c9f71e3440 ("rust: device: implement Device::parent()")

[1] https://lore.kernel.org/DNMH4MMTL3GP.3I8DRY2DIWP24@kernel.org

Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
 rust/kernel/auxiliary.rs | 10 +---------
 rust/kernel/device.rs    | 36 +++++++++++++++++++++---------------
 rust/kernel/fwctl.rs     |  4 +---
 rust/kernel/pwm.rs       |  8 ++------
 4 files changed, 25 insertions(+), 33 deletions(-)

diff --git a/rust/kernel/auxiliary.rs b/rust/kernel/auxiliary.rs
index 9d3de109b381..901a06c55c30 100644
--- a/rust/kernel/auxiliary.rs
+++ b/rust/kernel/auxiliary.rs
@@ -265,10 +265,8 @@ pub fn id(&self) -> u32 {
 impl Device<device::Bound> {
     /// Returns a bound reference to the parent [`device::Device`].
     pub fn parent(&self) -> &device::Device<device::Bound> {
-        let parent = (**self).parent();
-
         // SAFETY: A bound auxiliary device always has a bound parent device.
-        unsafe { parent.as_bound() }
+        unsafe { device::Device::from_raw(self.as_ref().parent_raw()) }
     }
 
     /// Returns the stored registration data as a pinned reference.
@@ -360,12 +358,6 @@ pub fn registration_data<F: CovariantForLt + 'static>(&self) -> Result<Pin<&F::O
 }
 
 impl Device {
-    /// Returns a reference to the parent [`device::Device`].
-    pub fn parent(&self) -> &device::Device {
-        // SAFETY: A `struct auxiliary_device` always has a parent.
-        unsafe { self.as_ref().parent().unwrap_unchecked() }
-    }
-
     extern "C" fn release(dev: *mut bindings::device) {
         // SAFETY: By the type invariant `self.0.as_raw` is a pointer to the `struct device`
         // embedded in `struct auxiliary_device`.
diff --git a/rust/kernel/device.rs b/rust/kernel/device.rs
index 2291d85b6849..e688245c8dc3 100644
--- a/rust/kernel/device.rs
+++ b/rust/kernel/device.rs
@@ -266,23 +266,29 @@ pub(crate) fn as_raw(&self) -> *mut bindings::device {
         self.0.get()
     }
 
-    /// Returns a reference to the parent device, if any.
-    #[cfg_attr(not(CONFIG_AUXILIARY_BUS), expect(dead_code))]
-    pub(crate) fn parent(&self) -> Option<&Device> {
+    /// Returns a raw pointer to the parent device, if any.
+    ///
+    /// The pointer may be null or dangling.
+    #[cfg_attr(
+        not(any(
+            CONFIG_AUXILIARY_BUS,
+            CONFIG_RUST_FWCTL_ABSTRACTIONS,
+            CONFIG_RUST_PWM_ABSTRACTIONS
+        )),
+        expect(dead_code)
+    )]
+    pub(crate) fn parent_raw(&self) -> *mut bindings::device {
         // SAFETY:
         // - By the type invariant `self.as_raw()` is always valid.
-        // - The parent device is only ever set at device creation.
-        let parent = unsafe { (*self.as_raw()).parent };
-
-        if parent.is_null() {
-            None
-        } else {
-            // SAFETY:
-            // - Since `parent` is not NULL, it must be a valid pointer to a `struct device`.
-            // - `parent` is valid for the lifetime of `self`, since a `struct device` holds a
-            //   reference count of its parent.
-            Some(unsafe { Device::from_raw(parent) })
-        }
+        // - For the device types using this method, the parent pointer is not
+        //   modified after initialization.
+        unsafe { (*self.as_raw()).parent }
+    }
+
+    /// Returns whether the stored parent pointer matches `parent`.
+    #[cfg_attr(not(CONFIG_RUST_FWCTL_ABSTRACTIONS), expect(dead_code))]
+    pub(crate) fn is_child_of(&self, parent: &Device) -> bool {
+        core::ptr::eq(self.parent_raw(), parent.as_raw())
     }
 
     /// Convert a raw C `struct device` pointer to a `&'a Device`.
diff --git a/rust/kernel/fwctl.rs b/rust/kernel/fwctl.rs
index b7778e4d5ee0..e3a075f078b1 100644
--- a/rust/kernel/fwctl.rs
+++ b/rust/kernel/fwctl.rs
@@ -314,9 +314,7 @@ pub unsafe fn new(
         dev: &Device<T>,
         reg_data: impl PinInit<T::RegistrationData<'a>, Error>,
     ) -> Result<Self> {
-        let actual_parent = dev.as_ref().parent().ok_or(EINVAL)?;
-        let parent_device: &device::Device = parent;
-        if !core::ptr::eq(actual_parent, parent_device) {
+        if !dev.as_ref().is_child_of(parent) {
             return Err(EINVAL);
         }
 
diff --git a/rust/kernel/pwm.rs b/rust/kernel/pwm.rs
index 8aa47304bec3..2be6f47248cc 100644
--- a/rust/kernel/pwm.rs
+++ b/rust/kernel/pwm.rs
@@ -568,12 +568,8 @@ pub fn drvdata(&self) -> &T {
     /// The caller must guarantee that the parent device exists and is bound.
     /// This is guaranteed by the PWM core during `PwmOps` callbacks.
     unsafe fn bound_parent_device(&self) -> &device::Device<Bound> {
-        // SAFETY: Per the function's safety contract, the parent device exists.
-        let parent = unsafe { self.device().parent().unwrap_unchecked() };
-
-        // SAFETY: Per the function's safety contract, the parent device is bound.
-        // This is guaranteed by the PWM core during `PwmOps` callbacks.
-        unsafe { parent.as_bound() }
+        // SAFETY: Per the function's safety contract, the parent device exists and is bound.
+        unsafe { device::Device::from_raw(self.device().parent_raw()) }
     }
 
     /// Allocates and wraps a PWM chip using `bindings::pwmchip_alloc`.
-- 
2.47.3

