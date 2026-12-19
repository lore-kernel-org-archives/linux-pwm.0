Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797678490;
	b=hk7X6LopXUGun7T79jb9Qgl8uFXYXAwITbqrcbsCq+fD4hcQPgMvfZHVdotqdrJBCcTJ
	 f1JhcGVsscaWjzt/KZrm/MJ9vUSCP+834n4Jp0Td9rSBwtVIqd+OwGoSncsKOEbEWXGwc
	 76axokRcH+B9vNhnvZrx2V+g51cSSCuGGroifD/ZDc9YtQ9yUU9tMj6h99Zd6fpslUzxY
	 wXPXB13a6sFW8QvWvbZJBQstRLCI0/8/glxVjfPxjOa36c/mf1Ovh5HLYbtCxyipMbwck
	 Msgr41xKnsbSOe2OpYuec3BP+AnkBJjR+Drz3n7U/V7zTuTZ1o/7Rv7FkEeY9bigINA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678490;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=9/80+lfCgeeZIQR5M4+0GsbXXeBUmYNCsPWvf8huv3k=;
	b=Zou9COQTlgZ2RQKNVCKZSNN7eq0rE9HWbQcp0EeM/ix5vta4i2v+nKD75BZvS7S6pEQZ
	 +bZNZ8TMEZdSh61Mck/iwRxY+RIwL04CvmE2Vs658fdmmeXhR0y8leGgYixeSQpaLUvUy
	 i+4s+UCeH7lcuIuJXywENBAn6VLy5Zo9/3y4MUKAc5jQZLhMn3HGb3FtLHppNVk5mp6iC
	 vON0hVbqfap0LRkME3WSgtark4RN7YtdMfQDg6oajzoBeTrD4jAIRmceOnmkamymxsA9s
	 62KZayR5kVWPzczdSn/guPMRhNnAlicSEzEpn+vTZZEuU5ILdPrzEufj51qHfp69Y6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lq07nos7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A59606A333;
	Sat, 19 Dec 2026 11:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lq07nos7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797678490;
	b=dZhQTIkAM8mzy1kT8TTRKCyaXHzyVvDejZykhh1n/2qYa4MbDd05XUwui4h865OgdmSC
	 Kda9VpWRXQWHzy5oRpnleNgaz8QeyQNdlW7ok/PPr3EaW3soXRxvDGLF+ibdHeh4Yrel8
	 yPzskGIvldXlAOuSWXfnGk03D/Zd9+P8uv7G11W9gykuV18Ivf1ZLhCq9B2+EYWYVY0oD
	 yZnO/WUjo4C6eoWq/CED57H/ByXcLxfYxnqX1+Tux54uCvEjIP4uG04ogKpO48k7Z1gZO
	 bQa5STgeMnz6f0fTlkBmqmQ3odHa53btpFA6S/VlbXOtjGqGJz4x1ZPqL/HfO6rDQsA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797678490;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=9/80+lfCgeeZIQR5M4+0GsbXXeBUmYNCsPWvf8huv3k=;
	b=FsFAuyvOjc8H4YZkyfJVyjql0Ifx2VZA5W6lgAvXL8CCxKc+cOZzGqEmqPrGSgq5i1Jc
	 uDFjSGC+LwsJQPMJO6BrypIWaDp7B3zBbzki57uzqPV02m7hxoBrXb9PwV5uRaNSotW0o
	 CllyflF9dh5zBeoMu0lvKDx6tzIXhIHTqNCzeY79JDZ5YGOHNNJ+Lh4a7ZeYwIYmdXogr
	 dPWA7Nm00YSYX+tARa0Dq+NSJM3mdjoq6+DAEbSBgbM7OcRrOmLkqbdBkiMk4mbkfVqKC
	 W4I8wtDccqUASLc1OHEwYXbad4SdXEfmPaM7yVXt5AlJvbvO+hy/ujjWbZe+KImqw7g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 809091F000D9;
	Sat, 19 Dec 2026 11:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797678490;
	bh=9/80+lfCgeeZIQR5M4+0GsbXXeBUmYNCsPWvf8huv3k=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Lq07nos7qvP9YwA5nxYl2ZoSRWzyllsFh9GlCs9pTOHS1i80ux0HcNCXZgrxH0Xob
	 x5B8HE92CAhsXsHMjOFNkQPaaGCaz9yrsaptD2U4sphhzHSIIBUvFL1Q+SaKdH+zGW
	 T8w7xcmkIttu4eu1Hl+ZW9yd4RsWwmAQCxkNE18k4Wf/hKy907CwJQSrcEcqDMCPWx
	 mh48NsciD01bdj6w1c/bMQ/nbNyLZ17ERrXI3ixHRVg5bErXvPP8Wvzch0HlLDSs9f
	 fpqfAoHAPHJLUwTU0uKYea8E/ZElpIWt6CP99eH32K8L4KnsRLsxZoRxWEbqbkVtHG
	 blYCBdCsfj3Kg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F25205582A;
	Sat, 19 Dec 2026 11:08:08 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 11:08:08 +0000
Subject: [PATCH v4] pwm: Don't read the chip after dropping the reference
 in __pwm_put()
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
Message-Id: <20261219-pwm-v4-1-b4b691da5f67@gmail.com>
X-B4-Tracking: v=1; b=H4sIAJdlJmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyTHQUlJIzE
 vPSU3UzU4B8JSMDIzNDI0NL3YLyXN1U40Sz1CTLREtTkyQloMqCotS0zAqwKdGxEH5xaVJWanI
 JSKtSbS0ASh1kiWcAAAA=
X-Change-ID: 20261219-pwm-e3a6eb9a954b
To: ukleinek@kernel.org, m.wilczynski@samsung.com
Cc: linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797678487; l=3858;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=I+GerU21ksTKGbbdAvkI+VvSgGIuimmnFHopdaR7Zi4=;
 b=UoRtj2O83XtpmynAhdnWWaavjpub8IVCRuqgdGBnOKVhMk+p0k1k7NClNXGBKbFt3wNJW0F1D
 soYr8icEcRqDnPWkevieeSAuLZuhfkP5nTalTrBdmIVSJ7jvtWiXi0N
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

__pwm_put() drops the chip reference the consumer took and then reads the
chip to drop the module reference:

	put_device(&chip->dev);
	module_put(chip->owner);

If that put_device() drops the last reference, the chip is freed and
module_put() reads freed memory.

Usually it is not the last reference. An open /dev/pwmchipX keeps the
chip device alive, and a consumer that is linked to the provider with a
managed device link is unbound before the provider puts the chip.

It can be the last one when the provider's probe fails after
devm_pwmchip_add(). A consumer can get the PWM while the provider is
still probing, for example through a pwm_lookup table; the device link
is then created in the consumer-probe state. When the provider's probe
fails, devres removes the chip and drops the provider's reference, but
the device link only becomes dormant and the consumer stays bound. When
the consumer is unbound later, its pwm_put() drops the last reference.

With a test driver that forces this order, KASAN reports:

  BUG: KASAN: slab-use-after-free in __pwm_put+0x21c/0x260
  Read of size 8 at addr ff11000004b85530 by task swapper/0/1
   __pwm_put+0x21c/0x260
   devm_pwm_release+0x23/0x40

Read chip->owner before put_device() and drop the module reference
afterwards. The module reference has to be dropped last: Rust PWM
drivers set chip->dev.release to a callback in the provider module, so
the module must stay loaded until put_device() has returned.

Found with a static analysis tool and checked by hand.

Fixes: 4c56b1434b81 ("pwm: Add a struct device to struct pwm_chip")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Changes in v4:
- Go back to the v1 code: read chip->owner into a local before
  put_device() and call module_put() after it. v2 and v3 called
  module_put() first, assuming that the chip is always released by
  pwmchip_release() in the PWM core. That is not true for Rust drivers:
  rust/kernel/pwm.rs sets chip->dev.release to a callback in the
  provider module, so the module could go away before the release
  callback runs (pointed out by the Sashiko review of v3).
- On Uwe's question on v1 whether the compiler can move the read of
  chip->owner after put_device(): it can't, as put_device() is an
  out-of-line call that may free the chip.
- Change the subject to match.

Changes in v3:
- Rewrite the commit message to describe the failed provider probe
  case and add the KASAN report. No code change.

Changes in v2:
- Call module_put() before put_device() instead of reading chip->owner
  into a local first (Uwe).

Tested again in QEMU (x86_64, KASAN) with the same test driver that
adds the chip, lets a consumer get the PWM through a pwm_lookup table,
and then fails the provider probe. With v4 there is no report.

v3: https://lore.kernel.org/linux-pwm/20261217-pwm-v3-1-7b0fd5aed642@gmail.com/
v2: https://lore.kernel.org/linux-pwm/20261119-pwm-v2-1-fe761df4f272@gmail.com/
v1: https://lore.kernel.org/linux-pwm/20261119-pwm-v1-1-adeff0cc366a@gmail.com/
---
 drivers/pwm/core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/pwm/core.c b/drivers/pwm/core.c
index 4c6d716e5fde..8988a7dbe5b1 100644
--- a/drivers/pwm/core.c
+++ b/drivers/pwm/core.c
@@ -2020,6 +2020,7 @@ EXPORT_SYMBOL_GPL(pwm_get);
 static void __pwm_put(struct pwm_device *pwm)
 {
 	struct pwm_chip *chip = pwm->chip;
+	struct module *owner = chip->owner;
 
 	/*
 	 * Trigger a warning if a consumer called pwm_put() twice.
@@ -2038,7 +2039,7 @@ static void __pwm_put(struct pwm_device *pwm)
 
 	put_device(&chip->dev);
 
-	module_put(chip->owner);
+	module_put(owner);
 }
 
 /**




