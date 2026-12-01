Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147977;
	b=2cb7BsMKVWUc7+eKb+EIZyLnkXzOOB6f51ty/h1+Ibb0xb9r0pj+t5rtED1wt+J1sxA0
	 Rei0io5hjQJT/FeK4lilboKKa1AYU5j0xNwXToz8xy4PfFn85JkfLQbWlXBmNtXGbPm0Y
	 rkcHho/3mxQtTp6IRs07D9wpax+EGmQR99w8MUYtLtwJKgWRvuo0/dkPg7251vTPyKZkB
	 xtn6CQRAES5DxG9zatg+qQwSuIGXQNl9k0vKodHfB5NoClMefwkE44MHksYUtGmHQbpGb
	 rNVtTz0ninpPFJCL3Xo2538J92GPPcQ71Z7mu2mvXhuX8CYggO2ccBanN3shhOMYEJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=BHFZjJ1Q0grrlmBX2kwyVnfV4zpNHcK0zgRGbtE9i3U=;
	b=VE4K1uRvXiKBJuRjlplBN5Zl1dtx7RzSXdxoUpuxEYoUKKwXLg9gSUl3mmj6QSjzokBm
	 ASm9CZdHllV3M0KIOCpbOPAiL97LXSU4RUcRz2zA0pIPKfrFV1KQt4Bpis7Tgq0UwEa6S
	 DIIwnphLAJ0SAvpUbZt6Je/H7Zm77oTxIFNKj0H38GnSGIAVt7bB56mgbS6w5orvs8LVF
	 ScJVMiL13BHUqY7UqGdIKA16BF3aWW9iCr1bzx6XNwdj7Ycn1WCSP3QzYAVqTTX35lV9l
	 lz8TJs09JPqzWI/cXlyYaoK6wsQrpaZw2AGP5IGSJk95YFhK+WmjrQS9gnZrK7tmxMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HhA9MHpa;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C090E606A32F
	for <linux-pwm@vger.kernel.org>; Tue,  1 Dec 2026 17:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C090E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HhA9MHpa
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492f0a1b685so8739382f8f.0
        for <linux-pwm@vger.kernel.org>; Tue, 01 Dec 2026 09:59:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796147975; x=1796752775; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BHFZjJ1Q0grrlmBX2kwyVnfV4zpNHcK0zgRGbtE9i3U=;
        b=HhA9MHpa3T9yhWPa58Yau3HfmyBkZTY6N02hYN4YsbvRoybadln5V9UkzZ7FAtctEk
         gjTS4gf9MzW6JKu+pXS3iDQMItxCTQioZjfxAIUjXn+K74eN7Ue2/DEeQZGxpbqjJ5Jo
         UqWRRttLDGpMEs+D73JvZLSir/Cw27vLVnwSIm8g8udvo8i5LiariYA+tzrDFXxEjYeS
         ITfvvcIJOV5la+vGy/VLbbcz5s5R/Z9rdSi0Bw5T7YH+XXu98pL8Ed3Clp50RfNwchME
         KguwHp9doKcRVR07SiwDQ2+CTqzbNUbDnvaOTcKghEhcxxtUU4cFyY23PpgR5zg8ZuT2
         0uLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147975; x=1796752775;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BHFZjJ1Q0grrlmBX2kwyVnfV4zpNHcK0zgRGbtE9i3U=;
        b=qjpNILb5C3btUAGxhnFTWb7NwquS4K4fhAqOLzvQMJ337hQT+qhc4103VyJpf2PRge
         WgEdp/zm/NEjTO4HOpbhH75pcoFiuIYjx0ZTdnLuy04FzzSXwyLl9Gg5LQF+OaYP/fxh
         4mPpVjfXons6jyDe0DjjTQLNKLFxzoKJIGA7WqbnZ4662xt0gXSll2qVRIApZv+OY5TX
         p4TFh/pc0OdJudgtZQ9/vznCUhfNhrVN0wP2rrehO66rbgqMxaelgvz3sCUHIXPv3kKH
         bD/DPoJNXlnGVguO6mlKzSe+CctcUIgtPrzi2rMG4CIEKNHqAHNkzhdPPuRgg2eEfOVG
         k7yQ==
X-Forwarded-Encrypted: i=1; AL+hErFaBabp8IyTNKFVpA04QlmiTXNoScD/flFAADQrQY7BkYPCPsTspSQUdwMjdpZxWQToJn6EQIWaIZI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lxmwR36MdtzOuZvnH155nhNVbGQEjYpHuB9z0hLxCoJTBTDpI
	wTKSk+zn0wCDHCIfoYQD4+0mTad3v10Go7f+m6qW6Aex8PfwfVpAXyn/tNRmQnQLcJs=
X-Gm-Gg: AZFdTZdd8rsC/4ocPd+vdRQZ0up5NVzby7hOCYA+TvxEMBSwZ1pExcJbi67JG2G64RQ
	pqVEKc/L/pQz4NMwQcAp4u1YvyORITjfzV2UwpkoPpaVGrwuVMHEk6Z2LiS31kJ7vzfXDnMvhq+
	aNbt52XhtTT0IADArz9RdWw1K22dDUySbXRbvIVPLG8PrQBEYB14hjAfR0vYXQnNfz9fy99J82m
	3zOk4at97kxUqTdg2XcbIX3y7705raFopZq1HQtv9XbCJwPL7SM8+bn16sYVk92PFp4ydIeHlit
	t8ENds71Ifc0zP3k5fYkhUNyyYPUSHyqjUKWyjGxud18FTlWRQ2+nBVfml5K7CKjWth87QZK17K
	vb+fu/4wuSUpHhvKYA1yn+k8o9fquIQ8cb/jbcU57JdoTL9SZl0f/7/Bs90E7uLptZsFma837za
	QbB/KQAg927QsrunwgNjdGH37qW1fCAMFJ0xU/XmF/woCS/vpUS+WGAQjTLKH6rzIVBsxAIA6K1
	qlzv/HqVNCXdj5hnEDXiJCK1xVLcnpLWh9H7EQrCQGei01rDTr6XAgPsbfbnmYxKVL9d7OQ2OVF
	fNL8Snh2KorJYSPkJvKoWE0j192UEQ0/h8Xv+GjKcJWQUPn7oDSGcPbWodHwGKbYnGRyE1x/56w
	qcfBMcZhw8QOFxQ==
X-Received: by 2002:a05:6000:178c:b0:4c8:1a8:1fb7 with SMTP id ffacd0b85a97d-4c801b762dbmr12220061f8f.10.1796147975195;
        Tue, 01 Dec 2026 09:59:35 -0800 (PST)
Received: from localhost (p200300f65f125a080096efb9fc8f47fb.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:96:efb9:fc8f:47fb])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ab6b110ba3sm60019282f8f.35.2026.12.01.09.59.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:59:34 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	linux-pwm@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] pwm: tegra: Cleanups and .get_state()
Date: Tue,  1 Dec 2026 18:59:10 +0100
Message-ID: <cover.1796147495.git.u.kleine-koenig@baylibre.com>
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
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=913; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=LMbdZuP9GR7fOtx3Id/fr0eDZXed2owrqcJIEpiMBWw=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrDwrv4MwbvugXQ1+TBqr6+636CxXkD9dWwY9u/ B38CX+VA4yJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaw8K7wAKCRCPgPtYfRL+ TqoVB/413UVlEXJkibox1E5cW81VyKOkuJJ6/91VeLWRzUh6mCjbzdWTvfofZlDh/SdyIWXkSIa rSHqMVPufuyvA1f27ibHPEBJT4gabcCyC1tSHBZWbWrudWiVlWcti2+dfDDAWi62DGSzQFCL1Y8 +wcU+8PZm27YTveCMR/+JN1TNx6hGdIDq/jx+xJFElSokZpKLeOHXo6hjk8/yBrk5A4T/D9q1jY oOjczkEwgJGii8NI3J9Mb6H/OPrUAq7+e963OIR9ZInNiPiMMxMZm610WLyXv9MgN7T9/VDOpe4 Vd6JBt14i5rLx9HawBL/oF926P5biMNEu0KeI2SJhKoeJPVZ
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Hello,

compared to v2
(https://lore.kernel.org/cover.1789741839.git.u.kleine-koenig@baylibre.com)
I dropped patch #2 ("pwm: tegra: Check for match_data being NULL") as
this is addressed in the core hopefully soon
(https://lore.kernel.org/all/cover.1795171088.git.u.kleine-koenig@baylibre.com/).

In patch #1 I dropped the comments that Thierry objected to and adapted
one error message wording (also on feedback by Thierry). I dropped
Mikko's Reviewed-by tag because of these changes.

Patch #2 (= #3 in v2) rebased cleanly, so I kept the review tags I got
for that one.

Best regards
Uwe

Uwe Kleine-König (2):
  pwm: tegra: Make use of dev_err_probe()
  pwm: tegra: Implement .get_state()

 drivers/pwm/pwm-tegra.c | 85 ++++++++++++++++++++++++++++++++---------
 1 file changed, 66 insertions(+), 19 deletions(-)


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.47.3

