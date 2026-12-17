Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797530628;
	b=V8iUDN4qzWDH7q5dB47IvNJMKOnMB3Jg/XYWI2gvkGGVsweZgrS0hkN3DCUGD8p4nPZJ
	 JqnW+Qe/a0xsl+8FeJ5o8YdXTLsXEXnladoNYov+YJOFNah6P7rQwNiMAyeaqIT8LOrXW
	 cCqPtLqiZ8XE4MfuK0laNyQ6hI4VRB5qI8LsAY/3AOa7JT8fLGaC35XJ1DLIqgc+47qw3
	 B/Uv5UA+UhWB/6SCzVuydndXNAo9d9qI3bjJN2L7C3FX5NcaFsCC8d5UVvKNuea83w3d6
	 hlWtj0hwf8GB1qkzsm25xT65tcql7vaT0LVEo4Dom+Nx9wYZyzucWvA2HF373VeioUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530628;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=jXqn0D75K311SEu64rMvYMRFgPnJKLHumowKUYmWCYI=;
	b=sY5cspkKFf/dw5YhNZTCm1Qj05GgqJLwHZoBSgsndmwVSLMLjA6V42pStTQGwaxiEeyQ
	 8pRqPHyMEeqfzesT3Nsx+Lz35brM+BEJq87HQJYFybsHgcrOAwYlAaaxIkocZqHKs0vk5
	 ownaEDdFC8XdDfiHdM70gdJwtcoAy8bXX/Qq1WOhQsdBV3xVx6N2LkuqOUswve7UYGoep
	 v+05kUEm3w4ngVu811FrQk7qoG5fNTce4cdMzqEmZGmPR4qEFd5bsOeww6WHB6hsyKfKt
	 4/mI8ca3vipD7ucNTn83IoejdvbmslszQgnPJ9V1MjIwS+WFXxI0l6THOxO0O0Bm6Dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E0+nKyYT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94342606A697;
	Thu, 17 Dec 2026 18:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E0+nKyYT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797530628;
	b=FAiwBOPlaKKNq6a4ySJdIfi5zPj2WmxpJlKYWxrxtlvmBi/48QNZDLWieOYcKaVzJ05k
	 OT3N2+dpWqbKpTBvZ2bTuFsY2VB2iTL35hv4pA/KdGWUgrN2YsyrGuU/5xcVkXp4N8n+P
	 rZqJi9TN51Sa4DgQxLtgm7H7zHKCEXSSo5JyNzLQZg759dcFcFVgrckITPWEZ4KzYvqX7
	 JRJWu99f6f0i2/+KO9ouTLdOdJfWJwPnK7tu2hNyocUpIJxJqJbCiaYLYlZZZ8mL54CSL
	 o/oD+Ar6vzv6GrNAtjMTAWHx8Qv/zX9wORKzWw74w+Jvv7GrwuqBPMWuxeInoHWHt1Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797530628;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=jXqn0D75K311SEu64rMvYMRFgPnJKLHumowKUYmWCYI=;
	b=xeomcHUUeMg0ODY5vTDlTk5UllVCd2+sXcVmz5GaiPzkPAH/GU6p9KK0b/7tj1vo5xF9
	 yAm/mh5KCJp+ifHA7Y+9SFwC3YBAZDQfhzJFpxHqKpEtxN15cwJALa/uj3j+hGPbzx3mS
	 hp4cKvhgur26iT5Ew73mj2dWkxz6ex3ybCaGOka1ir/QA4tW3z9i6SxVq/HSMxbhQluE7
	 zuMYejKFVyY/wdvboMs+hXwh29FsAlkg4uiaXezR3jSbRf2MvostfGrTj1QoAa3qQPpK8
	 EkgbsyG2uW2zbmIq5Y2vuxdC7jjeDbFjd5VY/RFx1BqeFvPk/tUs+Z+OTPKc1ZhP7SQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A2DE81F000DA;
	Thu, 17 Dec 2026 18:03:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530628;
	bh=jXqn0D75K311SEu64rMvYMRFgPnJKLHumowKUYmWCYI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=E0+nKyYTSeoueXx/E5IaG/GBWcr6luf4hE6onykyNzbsSQikMoELaS1AdZZqrMtOx
	 FfIv0pxcXaIpyCXCqfwcsS+fR1IO2BlPVb+BilUWKc85HnL8KwGftFiUVS+hQnuXYl
	 L4fCL6zS1L2B8ipDMe+wm9CR8VgydACkH6CCE+2tZ0ujXRZjeyuLJgkOthMK98GH52
	 dBLsePKar5vCZ3VypAkgjgOkyY1LUm1WStUg4S2j+1vj5hBVUArWmAozDeUXgyAPr4
	 evY03TLENMFnCwC634H/KLygaL/W+XuXfjePpi7/sXp4RK75mOE6wGstHDcQY52/ee
	 JPnAMFMdSDsSw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 023284119A;
	Thu, 17 Dec 2026 18:03:47 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 18:03:46 +0000
Subject: [PATCH v3] pwm: Drop the module reference before the chip in
 __pwm_put()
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
Message-Id: <20261217-pwm-v3-1-7b0fd5aed642@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAEkJGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyjHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nz3YLyXN3UxFSjpFRTc8OklBQloMqCotS0zAqwKdGxEH5xaVJWanI
 JSKtSbS0A54lTEWcAAAA=
X-Change-ID: 20261217-pwm-eae2be571bdd
To: ukleinek@kernel.org, m.wilczynski@samsung.com
Cc: linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797530625; l=3034;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=APJLrcfrQ2EaPKYaGM9sdTm43M47BjEOtujN2VSsjYg=;
 b=3uVtqkk99zJ+gtth7sB2vBWjbZoIgDoC2zLvrR5DaVDCo3KwksxjLTzezM0wtlMmCRf9Zzl5s
 ZUyeD9Y1EquC31Da0w/P6/TvJzUwR4LnHVGYDpSxTuj9u9PdnSiZNGd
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

If that put_device() drops the last reference, pwmchip_release() frees
the chip and module_put() reads freed memory.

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

Call module_put() before put_device(). This is safe because the chip is
freed by pwmchip_release() in the PWM core, not by code in the provider
module.

Found with a static analysis tool and checked by hand.

Fixes: 4c56b1434b81 ("pwm: Add a struct device to struct pwm_chip")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Changes in v3:
- Rewrite the commit message. v2 described a provider unbind with a
  consumer still holding the PWM, which does not happen with a managed
  device link, as Uwe found. Describe the failed provider probe case
  instead and add the KASAN report. No code change.

Changes in v2:
- Call module_put() before put_device() instead of reading chip->owner
  into a local first (Uwe).

Tested in QEMU (x86_64, KASAN) on next-20261208 with a test driver
that adds the chip, lets a consumer get the PWM through a pwm_lookup
table, and then fails the provider probe. Without this patch,
unregistering the consumer gives the report above; with it there is no
report. I can send the test driver if that helps.

v2: https://lore.kernel.org/linux-pwm/20261119-pwm-v2-1-fe761df4f272@gmail.com/
v1: https://lore.kernel.org/linux-pwm/20261119-pwm-v1-1-adeff0cc366a@gmail.com/
---
 drivers/pwm/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pwm/core.c b/drivers/pwm/core.c
index 4c6d716e5fde..4e8dba089261 100644
--- a/drivers/pwm/core.c
+++ b/drivers/pwm/core.c
@@ -2036,9 +2036,9 @@ static void __pwm_put(struct pwm_device *pwm)
 
 	pwm->label = NULL;
 
-	put_device(&chip->dev);
-
 	module_put(chip->owner);
+
+	put_device(&chip->dev);
 }
 
 /**




