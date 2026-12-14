Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.128.198.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253344;
	b=IwqvTDF0NJuzXvM6p02StKNrjnE+Pg5GfkcrzTphMC5vZTzvAAFghM3Um1Vzb/CspnTq
	 59QSiTjEDjW+Wi6Ug7uiq+BgP8Nenx9bI29TErKgTZeLVLAt295kueeclOcIIU1dZPj9W
	 LxFFaZezQl5ijsn9Sk4bS+pkxaeYvAjGnqwBcm+TP8616QX6FgUwE75GWFWcAAy7vVVzN
	 uVvr5u73D7X2okiF/qpa8StuEuE0y3cPklz12YqlJEwVUiMlL+LQJTdSZYK+L36AAbz6v
	 6geTiQWuW+R/ogFzA32+6M/WlnQIsYgAK1PcaRSLKUuFDDOAzQZ0HLir4/c41ut9Cgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253344;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-DKIM-Results:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=JzgR5ggbPHGsunV+rhDkM2iiWjhicDFzIgXyzzVjgJA=;
	b=cwqHlWpcRDwpb0yjmX6n4IgdXCJvExtPH8e9xSgjrdXm0OV60xA13EFNV2KY4eRoPGkS
	 n8KYHDo4LZ/uVx0oVybYj3J8PaJ3RT0f42G/74G3w3SZD2eyhofBmv980ENcBVDWaI0cs
	 oVbCJheT2oKxUb5XCZ0n+C2jdYeQv5+bem+XL8LKvMYysu2ZccV1lbBLW8s1ZCUm24UMK
	 olghvkSGXGzhrk+/fG2JGMPO4MMv9DlPZNpsTcrG79B8gAU7yuBcR8yoK0TTFVP6NACrb
	 fchAw2lxdF+jM45U5cBLqkeJIPCOifWYRf2hK96QVKSKqn2EsOEsboBi/ei4SUXb49g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andestech.com;
	spf=pass smtp.mailfrom=andestech.com;
	arc=none smtp.remote-ip=220.128.198.184
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF33606A327;
	Mon, 14 Dec 2026 13:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FF33606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andestech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andestech.com
Received: from mail.andestech.com (atcpcs53.andestech.com [10.0.1.153])
	by Atcsqr.andestech.com with ESMTPS id 6BED20hq096967
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 14 Dec 2026 21:02:00 +0800 (+08)
	(envelope-from cl634@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs53.andestech.com
 (10.0.1.153) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Mon, 14 Dec
 2026 21:02:00 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Mon, 14 Dec
 2026 21:02:00 +0800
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
Subject: [PATCH v8 1/3] dt-bindings: pwm: Add support for Andes ATCPIT100
Date: Mon, 14 Dec 2026 21:01:44 +0800
Message-ID: <20261214130146.1575633-2-cl634@andestech.com>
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
X-DKIM-Results: atcpcs53.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:Atcsqr.andestech.com 6BED20hq096967

From: Ben Zong-You Xie <ben717@andestech.com>

Add the devicetree binding documentation for the PWM function of the
Andes ATCPIT100 controller.

ATCPIT100 is the IP name, which is embedded in AndesCore-based
platforms or SoCs such as AE350 and QiLai.

Signed-off-by: Ben Zong-You Xie <ben717@andestech.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: CL Wang <cl634@andestech.com>
---
Changes in v8:
  - Reworked the commit message. The binding itself is unchanged.
---
 .../bindings/pwm/andestech,ae350-pwm.yaml     | 61 +++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pwm/andestech,ae350-pwm.yaml

diff --git a/Documentation/devicetree/bindings/pwm/andestech,ae350-pwm.yaml b/Documentation/devicetree/bindings/pwm/andestech,ae350-pwm.yaml
new file mode 100644
index 000000000000..287f3c62965f
--- /dev/null
+++ b/Documentation/devicetree/bindings/pwm/andestech,ae350-pwm.yaml
@@ -0,0 +1,61 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pwm/andestech,ae350-pwm.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Andes PWM controller on AE350 platform
+
+description:
+  This controller has 4 channels and two clock sources. Each channel can
+  switch the clock source by programming the corresponding register.
+
+maintainers:
+  - Ben Zong-You Xie <ben717@andestech.com>
+
+allOf:
+  - $ref: pwm.yaml#
+
+properties:
+  compatible:
+    oneOf:
+      - items:
+          - enum:
+              - andestech,qilai-pwm
+          - const: andestech,ae350-pwm
+      - const: andestech,ae350-pwm
+
+  reg:
+    maxItems: 1
+
+  "#pwm-cells":
+    const: 3
+
+  clocks:
+    items:
+      - description: APB bus clock
+      - description: External clock
+
+  clock-names:
+    items:
+      - const: pclk
+      - const: extclk
+
+required:
+  - compatible
+  - reg
+  - "#pwm-cells"
+  - clocks
+  - clock-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    pwm@f0400000 {
+        compatible = "andestech,ae350-pwm";
+        reg = <0xf0400000 0x100000>;
+        #pwm-cells = <3>;
+        clocks = <&pclk>, <&extclk>;
+        clock-names = "pclk", "extclk";
+    };
-- 
2.34.1

