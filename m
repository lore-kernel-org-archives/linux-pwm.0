Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457627;
	b=Sv50xXhYIb+MqmqpNjOGZXmH1mLTv6SmCwF2oq1iJlbV4828cUTb1/FuIjAGGX0t9iHS
	 LmjBQl2uQClzjuhnS0geIImW2zUmIC7oGudLGthyPyZegkGecgzCC+o99py8otHfKp2vX
	 13pjP2DjXIH8EXj7xjsM8wUlj3MsIrDE36o9lrRH1dy3VfzNGCnVR7DsWkZ7leJ0t/d8U
	 BwmkUXlGE8FpI1c8A3ec8X/xiNVmbjEA8xtVroFxPnUBo6EwbYYSVq7ESIk4Wlaxll3Up
	 KOV/4p/PdFP+rXkb3lZwKTGTEB75HwWynVtdqG8qxUmMqWcPiDS/PM6AnfPBBB/vJ1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457627;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=CukeYUDb99ckCA74RGFKI1yCIdcyM5REeVdGXbPoetA=;
	b=wVDOGA+XZ+KCZcSWTvthSiu0150af3/4pUqQXmx8CPqUmmD1+QKJURlCRz6a8PX4IP/a
	 Vzrl1gecJzmRxYzD1DKKvWucLAlmJBTID4WOh2vPk3FzJb3KcLnxdmbZAYCxXKiUqBUcA
	 XHIcvr8eup45Ru1RsXE+WhaKs+P9zDDjki4tOgbH7mMyJNL7HcmDvRsVd2iDDwZGy6pS0
	 tdftHe4gj0B+46tM5Sr7urOZgc3pnwaPWw8ourbeiw+tiDoBLnhL0pl26Vtc9rMYzkUDJ
	 ZIz3cEQAvoewL308JikQ/hvw6BmD5JuzBAuJTHyZyzjtpZZEYO58KFN+jcHv7eDh+4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B58EA606A321
	for <linux-pwm@vger.kernel.org>; Wed, 16 Dec 2026 21:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B58EA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso888825e9.3
        for <linux-pwm@vger.kernel.org>; Wed, 16 Dec 2026 13:47:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457625; x=1798062425;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CukeYUDb99ckCA74RGFKI1yCIdcyM5REeVdGXbPoetA=;
        b=YUrXN23turOWAteFlbszkLAkM0b4kBly0DLhdSN1kdXuQj40CcUfgK+ownP3ujFj7+
         CLhAnEuOng7YodtqRbsFdOuVCDq5XEXydJf2HeF7kt52JvGwtbIcwSwNsH9JpySMoNOI
         rhLn6/datTvMIPKPaDE0qMbXXV84UAUvNpW25LGu2mxj3UcYpvPB34AhBSAZtXYi5IBZ
         siv/t5oYFqjlNfJe1my9IFe8+2F/Dgw+kvasQCoRml9iGJhZiU8f+o0vVm+JF8w8BcTB
         ucBLZ0JAMrK4qmrSnZgOa6p4g7us+dXC3RTVz8GGi+IC83BbPuz+X1yVuftm9hDlvO/j
         FoDg==
X-Forwarded-Encrypted: i=1; AL+hErFRqr6SJ14yiaRPbysTur1WNQQGgUEML53R4sBVx8/7CWOIs4fSnlB4Zqb32dGeaJju3PaNhM06Cj0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnBfSfQuCr5A91wUfWBAOZmIqmnlhF6s054CedSRXeprOzd2gv
	3o5e1ZtYt/XfgIpv68nRxAt9AUXk5WEia8doNcaLTsDwkD2rRdx2xWUd
X-Gm-Gg: AZFdTZcvkFUHwKxGSKe+3MvuWDpYfAPeTYPZ/Jw4X6cI40cLx0Z2pTGZvi7tThYz4on
	Lj38z8U2g9cZpRAN43KSizMxjZLQLsEVx9ZrpBM3xCyYB7ud2y39Xh4lt6cGPHy/fvdlEPveg98
	V/cOHkPUwirYmrB7R3qY62Ab/CLCTlem5Op6445ShzvXESjwHlZADjwG1ZXSC9MQWVqxoxg2Uh6
	VWFXcyVyUX2+cRQlrBbRnQq1X9lRS+TtuZm4Nbgj/KFfqOVwFQ9AN5ko78yiEn7MEeMFv39J9ib
	fRpVklKlRmHO0JzDsnOqbedxrfN+r7xDTDauixdEFHx1fyQ2eUHsM8790Eq0qieNqtDiNm4B7zU
	uWpKrpGexf20GCfcBd0mV0xCqx1jtDhRqOKR1wrM8tK2Ai91+sxWR9SiFHIuXPsMOEBBJhpnrjU
	xwXWZzFvjA+vilfmQeffFn+YCzwDqP1LLzva+2Oa2eIhX0UW1j84aG8LzjJwM923gwsyePd8W1V
	PwGK65rStBfUSMuZHSsoVbbH3DtIDj0f3oURqNeYZ1hFrhj0RyD365/f4824tQdI6WtwDPomrcM
	WAzl+8JavWH9PF0uMdL5Dt3eBMiyeRaqxqp3o4hcjVwQfBSQ0RYdJEUtmTYSE9pr8PQimciG1uN
	Ut5Wsb8COs01sgkKihqc32OYRoLOvagJsnBXaFhgAS5RAnw==
X-Received: by 2002:a05:600c:4ecc:b0:4bd:940b:dfa0 with SMTP id 5b1f17b1804b1-4bd940be0a4mr66132235e9.25.1797457625044;
        Wed, 16 Dec 2026 13:47:05 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6c73sm8493886f8f.53.2026.12.16.13.47.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:47:04 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-pwm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: Re: [PATCH v5 0/3] Add T7 PWM bus clock support
Date: Wed, 16 Dec 2026 21:47:02 +0000
Message-ID: <20261216214702.1919282-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214-add-t7-sys-pwm-clk-v5-0-72108de3dd4e@aliel.fr>
References: <20261214-add-t7-sys-pwm-clk-v5-0-72108de3dd4e@aliel.fr>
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
Content-Transfer-Encoding: 8bit

Hi Ronald,

On 14/12/26 20:59, Ronald Claveau wrote:
> The PWM controllers on the Amlogic S4 SoC have a system clock that
> controls access to the controller, in addition to the two input
> clocks of channels A and B. The A1,C3,T7 which fallback to S4 have
> this third clock too.

Tested on the Khadas VIM4 (T7), on next-20261215, without
clk_ignore_unused.

Without this series, the PWM A/B bus clock is switched off as unused at
boot, the 32 kHz pwm-clock for the WiFi module (BCM43752 on SDIO) stops,
and brcmfmac fails with "brcmf_sdio_htclk: HT Avail timeout". With it,
the firmware loads, and WiFi scans, connects (WPA2) and gets an address.

Tested-by: Lucas Tanure <tanure@linux.com>

Thanks,
Lucas
