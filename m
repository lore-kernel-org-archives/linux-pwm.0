Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798064555;
	b=A3p6msk8EpMGiDk00wPRJWkt18+IMvAOyWM7kMavIITBB5y3tqAYz2illG/i3vO15E0G
	 B/cwTu8uQyNbNJqrFRrP6GfzTm9IppsN6f5qu07HmxL5e7SCwP9d4exlXIQ06A1H3DXtA
	 UpVctFg8hwN0yMpigeulLfDhu5Fu6F27gocr0uPJx6y/SJ+lFmhaqLHnBzrlMH0/T3onZ
	 g8OiarIPhjbVo5JSD+TU1Ncx2Pf1oNK3QQ358h0eVjPcz6ZdJsu5gmZroDYLsUFvuFlWs
	 j4saIGAfdVtK06WLUvOM1tAAxwWqpCthySqceoUdsGoMN/F2lg1mFlGB2NyuA3FL6ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064555;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=BTOpVuhWulSuvq8KT9aTyP1PDkRNKA9DPvl8sk4JBmE=;
	b=sC9wB4ZGmmBBxb1NBWd8m3uFr5qPrZ01hqGbPZpjbR8hX80+TnJPbeT3p2VWH1A/bipq
	 DMFT3TnT4n8h8Q1KKIJGuZ7oGM7dX0/dQl29n59fU8xu/TpiTqZCwK7rL1Pf4j85G+5jA
	 r2n5vpy+x2ioMioplP0kqQFYD1cYNib6Mt6s9x6xlj8hKz9PfPbhR2/xwm1m5BHjxsK6d
	 Hw6DFts04Nu4loyfHbX/Ikq4qTtrP9z5wy06eq7gOV5ZWoK8cFsz2AJQKNne1ab7sdK8z
	 FiLBGHIgqajfbYQqMYzqXBYRH1aGTquwIiLsUqPqSc35qiZ3zAVxGN59siHBRleNTNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeKGWqWS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 778E9606A337;
	Wed, 23 Dec 2026 22:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeKGWqWS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798064555;
	b=ZLI4+p1PN44xfu6o4AtEH/BfX3DgmjlYyjFWvoS1av27hF0iRGhjD0v2Rp65ozGCEftU
	 PQQXMRG1GHKRGtPWqPZ1W0Th+khTTyZ/mIRwQB/nQ+syITJn2rCKavvzNs5FdoVkYm2t+
	 mJxjAoGNdcTadz6y9EhSpHYJahz7El7v0fz37NFzcG92eU0Jp8ONzfHqwdPBNyWHfTL5w
	 FdlSCK8VOXtPhEGZyXlbwu58WKSR/ynpHIW29QXy+QGM5SBKAWGQLmZ9M0x2ExgJW6Uff
	 gbE90fV1Irh6SDnyh9yzif2Y9PoetE5xH7C98lV0sbGyt0YRXDdB81JHT9Sm8+ZR27A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798064555;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=BTOpVuhWulSuvq8KT9aTyP1PDkRNKA9DPvl8sk4JBmE=;
	b=wnNUiTnB132DhiNEqeA5L/PAjKnzsuA8eHYa7d8H343Z6OB54pvdTiTVEvpXjgWCgz7F
	 5GkviiBVXerTbdBZpA99ejlhtduw0coBJXyBsJDthyZ4sb3vUgvuglBNLFcsnS+JuaYbo
	 ota4caNHWta9CSb2NJuF9+MvzAL9FJRJkZvm/3IQ0p/IIyB4evlrgpnT2fuxBLeId5RpD
	 clI+/2/nppo7h6d/iSn/5/rY82sl0qXrJ3qIaDvKxMp0OfADJDz1hrM2xZk+EbGSn1OL1
	 l1sJP3QFkR3NiTb7kWoyP+54ym3j2zMxy3YojenYhr8yqE10ZOijwqN33ZIaFU08c1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 907B61F000DA;
	Wed, 23 Dec 2026 22:22:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798064555;
	bh=BTOpVuhWulSuvq8KT9aTyP1PDkRNKA9DPvl8sk4JBmE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=aeKGWqWS2qTSReh8L3H8gNyofvNBiWtn+TWH6Emrx14RT6ZO2lYUn/nPSkhnIqr+C
	 nFHlSKbtBG6N9qdf2ALaX4nkOnr3WxIMGpgvem1JEcUuY+yjgGCDVMCVX+Fa1Zn92H
	 /NHbQsCcplNUwIrZZmPXO0gEpLBYwjuDxNBaNlaBSfVOC/y1MGFCA0WGRxW7gsCo39
	 nFD7xcSVkTMGFbRByfTvytVAiBN4h5fslyo2xAIhjPZyuOttSdNykJoyiE20qA4/t1
	 PdXiQkTZ9rc4cOiKVQYU6ZCdqS9/KVysnQT7UN2Au/EPto201iLEhrZLzhYbWZ8IY+
	 /m4jU//BMiapA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EDA21571B6;
	Wed, 23 Dec 2026 22:22:33 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Subject: [PATCH 0/2] gpio: mvebu: allow two PWM lines on one GPIO bank
Date: Wed, 23 Dec 2026 22:21:16 +0000
Message-Id: <20261223-mvebu-two-pwm-per-bank-v1-0-27da9b9166b0@iav.lv>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNj3dyy1KRS3ZLyfN2C8lzdgtQi3aTEvGzd1JQUEwujJHMz07REJaD
 mgqLUtMwKsMHRsbW1AKlz0qxoAAAA
X-Change-ID: 20261223-mvebu-two-pwm-per-bank-edd482b765fa
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: linux-gpio@vger.kernel.org, linux-pwm@vger.kernel.org, 
 Rosen Penev <rosenp@gmail.com>, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1917; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=1jZmjFQR5WUFFtd+h0f+PB9FRfHkl69gOP90U7QeLPY=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNk6nsujlyziOOKx73KtanNM/JtFqZNTOxlip39xMTR1y
 2c7FBTXUcrCIMbFICumyDLhkMatjCVX//p7mD+AmcPKBDKEgYtTACZiWcnwv2iPTHzNfhlrq9mT
 Hsxym8T64KtV7akQs9iFwmxV0dkTNjL8r9Q3jtyyTvXs7rh5uYX+W5kWb3tzuKq27/V2lTOZFsq
 tTAA=
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv

On Armada 370, XP and 38x two blink counters serve all GPIO lines, but
the driver ties one counter to each of the first two GPIO banks and
allows one PWM per bank. The Kobol Helios4 has both fans on gpio1 (lines
9 and 23), so its second fan does not probe:

  pwm-fan j17-pwm: error -EBUSY: Could not get PWM

Patch 1 moves the counter state out of the PWM chip state, with no
functional change.

Patch 2 lets each of the two banks use both counters, so one bank can
drive two PWM lines with independent period and duty cycle. The binding
does not change: a bank finds the other counter through the "pwm"
resource of the node behind the other gpio alias.

Armada 7K/8K stays at one PWM per bank. Each CP110 there has its own
pair of counters in its system controller, so the SoC-wide pool used
here does not fit, and I have no such board to test on.

The series is based on gpio/for-current. It builds on fixes that
gpio/for-next does not have yet:

  5576f17a4cca ("gpio: mvebu: don't request the PWM GPIO under a spinlock")
  7808026a0a3e ("gpio: mvebu: report the PWM line's own enable bit")

Tested on a Helios4 with two fans, on 7.3.11 with these patches:
independent duty cycles and fan speeds, -EBUSY for a third request, both
bind orders and s2idle, with no lockdep reports. The check for a missing
counter in .get_state() was added after that run; Helios4 does not hit
it. Armada 370, XP and 7K/8K are compile-tested only.

---
Igor Velkov (2):
      gpio: mvebu: move the blink counter state into its own structure
      gpio: mvebu: allow two PWM lines on one GPIO bank

 drivers/gpio/gpio-mvebu.c | 294 +++++++++++++++++++++++++++++++++++++---------
 1 file changed, 241 insertions(+), 53 deletions(-)
---
base-commit: 27791b886049fc664dc2cb1cd517807f0895450b
change-id: 20261223-mvebu-two-pwm-per-bank-edd482b765fa

Best regards,
-- 
Igor Velkov <iav@iav.lv>


