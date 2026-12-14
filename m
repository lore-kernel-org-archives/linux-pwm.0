Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.128.198.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253344;
	b=KGlmi0kVjO1bKFUIrgfTjX0yxyr+m9cwzNHK/Emlt9feTXwDWJkNtf3tw/QbC9LG/2LW
	 JY+i2tDW1BLvhtJWHfnoZilr4KNbLoMf8EpxSsKSnQnk4yrJqayZWjrsi5fulVykYTzUr
	 GzeRn1dv9kNzjHNfSO2HB7IoVqm4gzlLAfMkk8JnI3cfreqBsLgwosHeLfsnS+UH4z6V7
	 uQZ02ZuoLRi1+9lbyZD0XC2aViq+oXgirVMa0D0smqG8l3g3s3T3ukeXl/PX6IJqAVYZ+
	 Pkbj7kIto8njT9o29OH+N3iljSHW5mY9ZOaJK635aCu5jywo1T2weyYxP+ufu3UYPOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253344;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:X-DKIM-Results:
	 X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=3YRvS4IiXfAVWP1B3NPupoqDDKAfMAx30pczQ+/aA+k=;
	b=4+VhRj0xh70fgBzGtfpmiYH2Fd1HzuKPx9hcPuMy4Bj+CZUqQseTSJvtPKHwjlqUdMrN
	 7iYMszuFp9GGcXJUCWYi5FQwNqi86aQJXjI3NHFBsQ7IEK3bzGCj1JnnK+JByI2Fb16/i
	 qLGpJhVh0f/HTTOJUHBTJRaHknUEaSa77CcPkZ+pBpWPjMCaBjvkXFpXY5xYGktDZuSdp
	 tGuTccxVk7DBqi/jrWu/gOc9/PfmVmyYYHmA8lswndYs9U3RnROY+7mGgNa44GnfE4M1w
	 QO3VAfSUvmxLEIzVRRPpPbqAhRx5yMecPZ6XPY9BQ+h/ql5K9TvQbgc9wWxngOKnIvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andestech.com;
	spf=pass smtp.mailfrom=andestech.com;
	arc=none smtp.remote-ip=220.128.198.184
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FEAF606A31D;
	Mon, 14 Dec 2026 13:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FEAF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andestech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andestech.com
Received: from mail.andestech.com (atcpcs54.andestech.com [10.0.1.154])
	by Atcsqr.andestech.com with ESMTPS id 6BED1v3x096949
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 14 Dec 2026 21:01:58 +0800 (+08)
	(envelope-from cl634@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs54.andestech.com
 (10.0.1.154) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Mon, 14 Dec
 2026 21:01:58 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Mon, 14 Dec
 2026 21:01:57 +0800
From: CL Wang <cl634@andestech.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring
	<robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
	<conor+dt@kernel.org>
CC: <linux-pwm@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>,
        Ben Zong-You Xie <ben717@andestech.com>, <tim609@andestech.com>,
        <cl634@andestech.com>
Subject: [PATCH v8 0/3] pwm: Add support for Andes ATCPIT100 PWM controller
Date: Mon, 14 Dec 2026 21:01:43 +0800
Message-ID: <20261214130146.1575633-1-cl634@andestech.com>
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
Content-Type: text/plain
X-ClientProxiedBy: ATCPCS33.andestech.com (10.0.1.100) To
 ATCPCS34.andestech.com (10.0.1.134)
X-DKIM-Results: atcpcs54.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:Atcsqr.andestech.com 6BED1v3x096949

This series adds support for the Andes ATCPIT100 PWM controller.
The driver integrates with the Linux PWM framework and supports:
  - 4 PWM channels
  - APB clock and external clock as the channel clock source
  - Normal polarity

Changes in v8:
  - Rebased on pwm/for-next (v7.4-rc1).
  - v1 to v7 were posted by Ben Zong-You Xie. I am taking over the series
    and will maintain the driver.
  - dt-bindings:
    - Reworked the commit message. The binding itself is unchanged.
  - pwm: atcpit100:
    - Renamed the driver to pwm-atcpit100.c, the Kconfig symbol to
      PWM_ATCPIT100 and the function prefix to atcpit_pwm.
    - Dropped inversed polarity support.
    - Used the clock giving the longest period not above the request,
      then the longest duty cycle, instead of preferring extclk.
    - Kept PWMPark set while a channel runs, so each period starts high,
      and cleared it before disabling, so a disabled channel is low.
    - Reported a channel parked high (100% duty cycle) as enabled in
      .get_state().
    - Stopped a channel left in a timer mode before switching it to PWM
      mode.
    - Checked the return value of every regmap call.
    - Updated the limitations.
  - MAINTAINERS:
    - Renamed the entry to ANDES ATCPIT100 PWM DRIVER and listed CL Wang
      as the maintainer.

v7:
  - https://lore.kernel.org/all/20260812-andes-pwm-v7-0-a806da8185d1@andestech.com/
v6:
  - https://lore.kernel.org/all/20260625-andes-pwm-v6-0-3aef11711017@andestech.com/
v5:
  - https://lore.kernel.org/all/20260330-andes-pwm-v5-0-01c59a659d2c@andestech.com/
v4:
  - https://lore.kernel.org/all/20260204-andes-pwm-v4-0-67016bb13555@andestech.com/
v3:
  - https://lore.kernel.org/all/20250123193534.874256-1-ben717@andestech.com/
v2:
  - https://lore.kernel.org/all/20241202060147.1271264-1-ben717@andestech.com/
v1:
  - https://lore.kernel.org/all/20241028102721.1961289-1-ben717@andestech.com/

Ben Zong-You Xie (3):
  dt-bindings: pwm: Add support for Andes ATCPIT100
  pwm: atcpit100: Add ATCPIT100 PWM driver
  MAINTAINERS: Add entry for Andes ATCPIT100 PWM

 .../bindings/pwm/andestech,ae350-pwm.yaml     |  61 +++
 MAINTAINERS                                   |   6 +
 drivers/pwm/Kconfig                           |  12 +
 drivers/pwm/Makefile                          |   1 +
 drivers/pwm/pwm-atcpit100.c                   | 439 ++++++++++++++++++
 5 files changed, 519 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pwm/andestech,ae350-pwm.yaml
 create mode 100644 drivers/pwm/pwm-atcpit100.c


base-commit: e6a37a5ed72997d4c5bce4ac35d7cb11b0e99dd9
-- 
2.34.1

