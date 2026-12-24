Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119885;
	b=IAjdGsgvc+gqxr6378WWTEeHxVPVXbXuIcMsysdh5ifQNlWE3MA0El8drchE6fGk59Aq
	 eGXroRSGosIl+N+AvGAeDxbvt6a/Wjvvivr86ROMxoGWa3rBu3V1xb0zzQ9pQNLJ8gmNc
	 d/D8Kd2Thbf2IWUs71aTIeVTZZV52TWqT4ilZdniu/pjN0NmF3LFywMgo6QMYACthJJO0
	 VHovaHFuMI67KahnPqDjDl5cLUZimAEC+6HwWUTwTWjU9qGgQ4/9MBBpqz4LilWdrs3of
	 YosfizySEZayoZRWP2U9QQ4th30TBtc9rJEG5DXLG8WQ2Pl4xuRdLqKIiJPfGJDr4pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i4iB48qFuUftge5gf/+hqiXgizaYpVce9s21fvoGnEk=;
	b=cod3RlasJERR7XmmZUk0bg5yGt9ZgmzggQem1vj1FZXIAwFKnT3HO0GOrcXWwTZqp8dc
	 tu84eKkHKSiOB8HxFaNnlTKGNIun6RxP2n2+LCTS+ORBD5fLaNvHlYaVxreI8KWhCS+E+
	 4MpRkKAt/UeT+1E/DsCe3MEpRRjB33JxVw4QC+jv07XhFjIw2KPGw3D/eLrkiwcYUSchc
	 sa0uvSB4QlSgmANIf1lAvZKcMB/4scUHb7+HnUa0zpYqbDnucgMAoFVGx115EoFiY/vzX
	 /+MMP88mtj8JRSBCRbl4oIfGA+EGwXs33/ZB3cnJ05Zw/mJgVO9SA1QlJwmhHVK07sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahR7rBlY;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76CB0606A326
	for <linux-pwm@vger.kernel.org>; Thu, 24 Dec 2026 13:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76CB0606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahR7rBlY
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38ab8092b33so4559201eec.1
        for <linux-pwm@vger.kernel.org>; Thu, 24 Dec 2026 05:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119884; x=1798724684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i4iB48qFuUftge5gf/+hqiXgizaYpVce9s21fvoGnEk=;
        b=ahR7rBlYOFfeXn32dNMpzHD8YzjYPPMFb1A7qFHvLWrt2r0NRJhcw9mWv7duLxKEKz
         WpKsMVGOiweGMiW+P0l1LAismoaSmQIA26bDlEEuP4x29HEN7zAQcGnqvxXOVufAsrUi
         rM38uaGKms0/YXz5d/Pw8vTtThppfhLbuRacn/tpHRhWesQMpZ5qOOAmV30DWzXfqltH
         LrS7rIXy2s+O4HTS2lsPMLe1hPqN/BwYAcFzLn0GHM3ZmAvrqbCrLl5NYdEm7saOA0PF
         gZlKzrGlR4uWfhWSLzWftjDaUvWuT2cuygpmYlXYW0NuvF13fbcyg3M0YGGxADUBVMwP
         tzaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119884; x=1798724684;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i4iB48qFuUftge5gf/+hqiXgizaYpVce9s21fvoGnEk=;
        b=Tn/hqN464QluioRJGYppWERV7998fnarZPjw86KppAWHcmx5zknNXKpR7jVsrfSfZs
         j22vkw7PrYjKn3Q1OpuQKOLKoj3TFbm/5vquWKh43n2nRVHfE4gJvRmK+qkzmD1TV9VR
         cJ7yRY1INdmVGHrVPLKo6VGeyNmGNSF1sPcq8HLFhR201I2VBU7TAQYAmy9JAmo7vZpy
         mNskBclvBOE5nC7G7hkgzI4udtCDF//uPigbrDkyBzUqbmO1jivdD+9PbHQl84CG4v4L
         DDJ1qLBMUsrhJMIO/JBEF/ZkH29fhgo2cpV7MwDHTA2TxZq6IjhcHGf/2dH7V2tBNuiI
         cOtw==
X-Forwarded-Encrypted: i=1; AL+hErHBGwxmUR0GWt+UA2SMRuyqFh2O7yxDs+wR/rN+IjTtE8JfBVRU1HkTKftBTWAoUh1cU8EJ1l1TjMA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCMKBIHsTjpdVoSz/ndW9A5KXeM14i9mnRHymmL88If94vjqnd
	jc4GjOufZ7CgaZblOvmd2hS321TpG8LQ7RPmxhJ9KRruDu07AgyOYj0U6lCILQ==
X-Gm-Gg: AZFdTZd1PWvci7HE99qC52rxF5CV+LhhsG7eP3SAJnkU+e8OQIQAHemXT1saY3qd/MJ
	Zt+L3hkkHRsK6FPhdSYv0Z643HT+vK6aa8u+Uq9p1VATshQ4Wbno81wrHjQvEk5Wj5pwIW0Db91
	4nzG1lqMiibp4oaKSbw4tPMWLB4Vi6/QMlX+WqHwrAeelc2DN+h0Bre6msIKCW/VLPuDcoz7o0P
	yF9+CtPqNlNqhPTP64IZuRlLEW6TDaHLcxnfg+7EIEWf3ktW6/Mm8Z3TK00oD1r/elL45LejmK6
	RGSj9xg+n1d3hJV3jtkR0gjH0NZwHo5F+vQFwSz6k1a7IH9WPfgXGyVZNCeCwrR/yW/qVKbMQtb
	xoCUHgNBJmldP2KFEXB1FqLfUgooNZVXPzLqejtDfKqaw9s0789B6YVDk1CT+1nEBjLs0yOG3aS
	zQEeo+a4rm5tx8sJonwPFeZyRXKzJX+fw5V2yPJvuSxJsBwTNuZkISGnjJ2/4Q0vAIuS7o6H496
	HSiAuZcWVF0TnravHTRcG7byVFdiWDqsh6RYQ3SgTdmA+IaNA9bitsJ5nSzAeVzlj9hz8+C4IVs
	T7Y1X45XVE40CKbim/I1uFaGlxi5uy5VBnVQssaXqEwEKQ==
X-Received: by 2002:a05:7300:80d5:b0:376:19bd:2af9 with SMTP id 5a478bee46e88-38b2787ba68mr12673894eec.5.1798119884434;
        Thu, 24 Dec 2026 05:44:44 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm16529303eec.23.2026.12.24.05.44.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:44:44 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Nikita Travkin <nikita@trvn.ru>,
	linux-pwm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pwm: clk: disable the clock when applying a new state fails
Date: Thu, 24 Dec 2026 20:44:38 +0700
Message-Id: <20261224134438.1409347-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

pwm_clk_apply() enables the clock when the PWM transitions from disabled
to enabled and sets pcchip->clk_enabled. It then calls clk_set_rate()
and clk_set_duty_cycle(), returning their error without disabling the
clock.

When .apply() fails the PWM core does not update pwm->state, so the PWM
is still tracked as disabled while the clock remains enabled. A later
successful apply enables the clock a second time, and disabling the PWM
only drops one enable count.

Disable the clock on these error paths if this call was the one that
enabled it.

Fixes: 901f8f5404f1 ("pwm: Add clock based PWM output driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/pwm/pwm-clk.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/pwm/pwm-clk.c b/drivers/pwm/pwm-clk.c
index 1907f2f10e5c..66e9b9fa8479 100644
--- a/drivers/pwm/pwm-clk.c
+++ b/drivers/pwm/pwm-clk.c
@@ -69,12 +69,24 @@ static int pwm_clk_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 	rate = DIV64_U64_ROUND_UP(NSEC_PER_SEC, period);
 	ret = clk_set_rate(pcchip->clk, rate);
 	if (ret)
-		return ret;
+		goto err_disable;
 
 	if (state->polarity == PWM_POLARITY_INVERSED)
 		duty_cycle = period - duty_cycle;
 
-	return clk_set_duty_cycle(pcchip->clk, duty_cycle, period);
+	ret = clk_set_duty_cycle(pcchip->clk, duty_cycle, period);
+	if (ret)
+		goto err_disable;
+
+	return 0;
+
+err_disable:
+	if (!pwm->state.enabled) {
+		clk_disable(pcchip->clk);
+		pcchip->clk_enabled = false;
+	}
+
+	return ret;
 }
 
 static const struct pwm_ops pwm_clk_ops = {
-- 
2.25.1

