Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.128.198.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253345;
	b=3VOIlgQOhJpqMwqI0yz7zswy1BNrP4dtSqOOteZLPa/LRitAaU+Js5RDDxtzOymgH2+W
	 dJBJSOi8ey4Q0yymsNkbL0Oy5Z0JcnHHunrTzy6HCdUYRPlgUJT+13pxyyHPkls9LjBqK
	 0Fxd4CocfB3MmcfLqdYnzqo7F7PG0OiTLUJEzxO9TcvppuYplc/fzHE6zwNCXEABU9GbE
	 Y/l0gYHrFRTEA0WR3nOfH22tfQT/cl4+QYn1U3lCXaw+qywTXFEOaMnuA6kY6lKp2h/2n
	 lV4KVV/zW18tJWBe+GEXF3gzOcZfIi0kKcK6XQhi0UG+gPy/siZ8nrNzhd+0HNDWVvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253345;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-DKIM-Results:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=yCvIW6RQXZT/8WtAkH++yOyNw+cbm8BleQkgqjLZGVY=;
	b=peXqmibUiuEV0vaL2/mB9P9pHDT9OymKENvTI+9K0vcouWkRzz31gI0NRCcrvVgXKK26
	 9w9wVajaxqdM+6WI/P9gY07DluDb0F7OnWdyPRj9MLYuZf9/fCdqYxBb+2qX8vkGJnCj0
	 C5k28k+f7oVxisasn8NewstsIfDX107zQp5usY7dY/otB/ldtZg2L+gDHKFM1HLVhkqF4
	 QBJ+Ur/QjTQEY9Eo084fBClDh5Xe3lTGUjy+3Vf9FK5mA1AExzYEv1o/+JH8TFBBeAFrU
	 +4r2w3IW3CQVHSuiJBramlCGoj8LsEPkiko86QbiBuRIJDN+blM8O4vh41Z6qaUnTnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andestech.com;
	spf=pass smtp.mailfrom=andestech.com;
	arc=none smtp.remote-ip=220.128.198.184
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F06E1606A684;
	Mon, 14 Dec 2026 13:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F06E1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andestech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andestech.com
Received: from mail.andestech.com (atcpcs54.andestech.com [10.0.1.154])
	by Atcsqr.andestech.com with ESMTPS id 6BED26ha097078
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 14 Dec 2026 21:02:06 +0800 (+08)
	(envelope-from cl634@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs54.andestech.com
 (10.0.1.154) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Mon, 14 Dec
 2026 21:02:06 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Mon, 14 Dec
 2026 21:02:06 +0800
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
Subject: [PATCH v8 3/3] MAINTAINERS: Add entry for Andes ATCPIT100 PWM
Date: Mon, 14 Dec 2026 21:01:46 +0800
Message-ID: <20261214130146.1575633-4-cl634@andestech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214130146.1575633-1-cl634@andestech.com>
References: <20261214130146.1575633-1-cl634@andestech.com>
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
X-MAIL:Atcsqr.andestech.com 6BED26ha097078

From: Ben Zong-You Xie <ben717@andestech.com>

Add MAINTAINERS entry for the Andes ATCPIT100 PWM driver.

Signed-off-by: Ben Zong-You Xie <ben717@andestech.com>
Signed-off-by: CL Wang <cl634@andestech.com>
---
Changes in v8:
  - Renamed the entry to ANDES ATCPIT100 PWM DRIVER and listed CL Wang
    as the maintainer.
---
 MAINTAINERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..584ebe0b27d5 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2042,6 +2042,12 @@ S:	Supported
 F:	drivers/clk/analogbits/*
 F:	include/linux/clk/analogbits*
 
+ANDES ATCPIT100 PWM DRIVER
+M:	CL Wang <cl634@andestech.com>
+S:	Supported
+F:	Documentation/devicetree/bindings/pwm/andestech,ae350-pwm.yaml
+F:	drivers/pwm/pwm-atcpit100.c
+
 ANDES ATCSPI200 SPI DRIVER
 M:	CL Wang <cl634@andestech.com>
 S:	Supported
-- 
2.34.1

