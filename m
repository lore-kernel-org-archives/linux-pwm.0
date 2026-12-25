Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798212303;
	b=ozI2dTuOJadYL/wtGmwgo7EgVvVLAVbkfwiK6u/lSvxdrYz8l+Qq3RZG+3aJiAlDagKc
	 uuYxFJt1qH2Lrm2GpnSJ9nh225NkCwrLZRwpD6YPhP+brLjPQJU9O6LMxOXeQDM147JRw
	 YsbC24qxqgc0BqZRD2oyIUTMlJn6BI1YVrFz7gvFrenDd8VMuLy5/LRGjHO11GPy564Pd
	 2xkU8HAUhJr4Jf7RCyEqksAowH3wFWTkBN6eXX5E0D68RooJLBBVJheOiF8i0x3xcI8pC
	 tSePIib9F73ReFQXowEW8WLV4/I0Gwb/T4Cv3Us7kqNnw9HDhK9ybKEdKGifiy1rhgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798212303;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=MADf2ZKKM6kD1chOF6E0lvDaQXZ8maTiWqNLnUmMI1g=;
	b=TBpPBnkeypx7d7FLIO1kHeZVpQOIKOimLUxUnLVA6kUD3Jsswntxof7+B6PWLJ0037N5
	 91e8GRvLNlRGqmBozMwsOUuv09Jnj6exVp/MDW0BWjUt9dMktR9UMgy7045DkEe2LGlxT
	 bSno7Uep4FuBBgcEojjGrGDLZz8R5/mhR192sUr1ynVsid/RMq6qK1/Az5dy7NhKNOell
	 UtdKefmcml6HhUVqgvhiMaWQjrsi3PhjeH3oqQOfYifWYIXXLwugzat0uE2Vu3mEhWK9f
	 RFDtAjye4/2xSYobemVe/41yof/+3Dsj0kseAP29UUsE5RpHLm+rUAfsJvPXSVtJuuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oP+nVt7t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5872B606A31A;
	Fri, 25 Dec 2026 15:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oP+nVt7t
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798212302;
	b=WEBpF/b3RG8i6UAT1RTXIKpYLnPZbq0Kk/lSNbP58luZNBF//C8xPlQEglXV3WomBmZS
	 QbU5lU/2nT2ImDx14UPHyA5jbxbjVXvAUgTlzoZQQifNiDRDOGHAK+xb3j8fgDK98ZZqy
	 xB2tVxS7RSL0nkrjk6gDpKZazxBAMwAIPZsMwvhyn8UVLGVAmmqLWwGQpVYS8jex3xEou
	 1K96t4gVlTaBPJxv2bOgIToy0ggUuN/y6yl7LZUh59xH+84/sEhcNuxtGP33uuefZx0kG
	 pw6wGh0yTxSrWZC9uSzCaT4t7dsk0QQWPD9Is5o87SY3vfqPZjz5vWs+wacwp41Nq0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798212302;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=MADf2ZKKM6kD1chOF6E0lvDaQXZ8maTiWqNLnUmMI1g=;
	b=K4NdfkqeUVY5jCwV76YV27qmQbsSx+Sm6rO63ka9cCXh1JLNf3i1ANOeAZMepSgRC/5T
	 7iRFzBlv1a3xfZ/dblVa5WUR/y1Tme9ZvUgX2/K4MFsG9jNUJvY0n1mwYZ1xjGIlACfZE
	 Nyox0PQsTD5PqJg18egD30c25Z13nnUx8pmJuvJZgsCwc50+j+jcH/EYPZLspUA/iD5o8
	 42N6j4+1qGBGBfjJiVhZF9U9TWKT92+/9EvcHjMoH6I6z6SvDBll2U8Dssu5VfNkYv/d4
	 8QFIOZUCSf1/evoXBRPBC8nfQi3/geGX9zghREialRsTCHGaPci9a/8i9rHvp/UrMmA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 582291F000D9;
	Fri, 25 Dec 2026 15:25:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798212302;
	bh=MADf2ZKKM6kD1chOF6E0lvDaQXZ8maTiWqNLnUmMI1g=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=oP+nVt7tfGFdCzYl3K/OeqVgDGdoSJe43WM7a3MtPfU2U3mTPXaHstzmPkQDkCH81
	 OTGlJI9PYKFtOzBW2dRjsggGJpcSQH1ny/3HGlSkiqX3IjZpdmqEGISXx5luaVNiao
	 wjOt+9+rM+0Nt7QlJLiK08jW5TPxUI+dHs6RY1lIVvcpQPf4aayvtdHAQAMppiocJm
	 5emJTnaBqeRRsIkjz5BFw6IvrAZU+h4pTSlHFp3pNyAFtBTL9t+SIYHWxonhULOEE/
	 SzMB0f3FRhGVLbknfnIeXCtZijHy4DrGI2ZEkIF791L96026zTNHjARkR99xSTWEwu
	 0przuzPuN4qQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A60D2579D3;
	Fri, 25 Dec 2026 15:25:01 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Fri, 25 Dec 2026 15:25:00 +0000
Subject: [PATCH v5] pwm: Don't read the chip after dropping the reference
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
Message-Id: <20261225-pwm-v5-1-6d77a02b349e@gmail.com>
X-B4-Tracking: v=1; b=H4sIAMuKLmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyTHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNT3YLyXN3UlMRUo1RDIwtzozQloMqCotS0zAqwKdGxEH5xaVJWanI
 JSKtSbS0AfBYvg2cAAAA=
X-Change-ID: 20261225-pwm-edae2e12872f
To: m.wilczynski@samsung.com, ukleinek@kernel.org
Cc: linux-pwm@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798212300; l=4409;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=DYdpfaoeJzHkUev/LKjQDNQQu3ZWybpJcxhYGNqKK4I=;
 b=cTvGS8f7ZnMrpNrNZYb++7UvCzQabe/zM020vyhmFDyC+cUTAwTEJfH844KhHO3HVpD9l/gcP
 3DTw1lz3+NbDG0kOcALDERAAAmTQdEatMU83bEoZ7FX5U9jlnO0t5vO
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
Reported-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Changes in v5:
- Add the two comments Uwe suggested. No other change.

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

I don't see a way to exploit this. A consumer has to get the PWM while
the provider is still probing, and the provider's probe then has to
fail after devm_pwmchip_add(). In-tree that is only possible on errors
like a failed hwmon registration, during boot or module load. I don't
see how an unprivileged user could make that happen, so 7.6 is fine.

v3: https://lore.kernel.org/linux-pwm/20261217-pwm-v3-1-7b0fd5aed642@gmail.com/
v2: https://lore.kernel.org/linux-pwm/20261119-pwm-v2-1-fe761df4f272@gmail.com/
v1: https://lore.kernel.org/linux-pwm/20261119-pwm-v1-1-adeff0cc366a@gmail.com/
---
 drivers/pwm/core.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/pwm/core.c b/drivers/pwm/core.c
index 4c6d716e5fde..6d3d1a2d88cb 100644
--- a/drivers/pwm/core.c
+++ b/drivers/pwm/core.c
@@ -2020,6 +2020,11 @@ EXPORT_SYMBOL_GPL(pwm_get);
 static void __pwm_put(struct pwm_device *pwm)
 {
 	struct pwm_chip *chip = pwm->chip;
+	/*
+	 * This is used only once, but it must be read before chip->dev is
+	 * passed to put_device() as that might free chip.
+	 */
+	struct module *owner = chip->owner;
 
 	/*
 	 * Trigger a warning if a consumer called pwm_put() twice.
@@ -2038,7 +2043,13 @@ static void __pwm_put(struct pwm_device *pwm)
 
 	put_device(&chip->dev);
 
-	module_put(chip->owner);
+	/*
+	 * module_put() must be done after put_device() because
+	 * rust/kernel/pwm.rs sets chip->dev.release to a callback in the
+	 * provider module, so the module could go away before the release
+	 * callback runs.
+	 */
+	module_put(owner);
 }
 
 /**




