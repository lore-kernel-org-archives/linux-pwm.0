Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136164;
	b=Xx0Pq62YMc/mxm0YzBlkiIa3edy87P2ex3B/o9uMklhxzCLhQrMUm8RB2XrOYF1dnH4U
	 9dVxBWQaWxUPnYURNfhdOgRdauXFMxjz8p5RPigUP7g0pnMOBG5cb0jMKi3pPWr6bdej4
	 EcV/9weYqdcNlO8beeoAyDf8UrF/eNpnF4QjamuPYIUt6s4ZT6Z/wjr3bn/UNzewBt6R3
	 RMlqnThA3NsMMc58mEoEOoUnicgIYOQ3jrRI0zUHzTXyaNvRqaZLu68cHwHSbLPWbJHKU
	 D8t548gtCzrHyNK5dA3OX1QEV6jnUXf9+smfJoml3Z3QC8IB2vSkJZYZ9X5wvTyR1gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=BDfBT8/d0sbSCmLaj4hM6JgHJXcau0zwFymqaugkSVo=;
	b=la0EodaYxnGBVC1v84ZIPNvbb3+jmzBOC9CJTzXfbmK8WsU4HET0JrL4GBFJqNS71b8o
	 teXrOnAzzzelr425OSevpfiXJ5sHjJUMd6Rz7iXwuCSmTJQtyKdlR5IKxIDvgIAuE2jwU
	 aJI4n5Ku9kqEZZL2cs0q3RGFauOTVPdyfiLPr9Fq89yH74d5AzPxuabhXC1/rLezV7XD1
	 GmUrWGdEeKt+O1QXHP56L2LE5OjPl4lA0PTnkwytiuDu+3Bu0BcKDRSUlv9CstVd5/2Rd
	 B8tBz0RHfOzW9uuBZ948eKaGUC4VhKlE3bHfoT3BI88aydMBkqMgg+i2GjO4G7sNyoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=meyEqrPu;
	arc=none smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827AB606A32D
	for <linux-pwm@vger.kernel.org>; Tue,  1 Dec 2026 14:42:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 827AB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=meyEqrPu
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-745497ac8fcso4296547137.0
        for <linux-pwm@vger.kernel.org>; Tue, 01 Dec 2026 06:42:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796136162; x=1796740962; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BDfBT8/d0sbSCmLaj4hM6JgHJXcau0zwFymqaugkSVo=;
        b=meyEqrPuv3Nm4YyTe0zHg9FWkzYU4/QsE0HdCKKF8hrhVFiy69VrZoiWBDsoSbByHx
         PvvxeabDfEmpjOa4x8IujL0MrkTTVVxRJABpjNjnYYF9rULITswil6Xky9Za47CJ7hmN
         EPImGcLymg6+KYMzGddqPtBhirGpjA3Jxk/AE6HcoRM9+QnJ2cLbCmE9ooaDuFdSRyX0
         j6yXCfG7wFJv8IWNmT9TY9yzcqq9TpO44nAIJP/ximWqUgaxWm4khoJEOPWmeAaNg0wN
         win13koxvcna9F2Ld7yeNVs2+YTa19vPioYWWKaRnVyTlfK4pAfYtQzkD3dt06hncDve
         g69A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136162; x=1796740962;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BDfBT8/d0sbSCmLaj4hM6JgHJXcau0zwFymqaugkSVo=;
        b=eha7hunLu6lrUNjH1K4TMFmxTTfne8OTorIKGbpOBWfm4E+m0IOCBl8g8wIXIoZUsO
         CQgnb2m/c2lwK5/DuY619F0lmMvEWL5kxlu5ElCPqwv6DuGWmH0g1MVLOddWE332V+M/
         x+oqGMq+JlaEUqwYmLqnFIUSq4kfHna0XJdQStEle3xNICAwr0tg0nQqWi9+Ic7UgCVi
         OL+7ZVc/b677dwJ2aTbwTfEfTtXilaL66cdhyvb9ofVgOmGbZSoeqY6IbmOpKdkV0mYl
         Fc5c5vuvc4OkdAAzSNK4hOB4PDOehtniu91WnbAHbb7n/xJIQksKfkgFDKQZW3PW+b38
         XGkw==
X-Forwarded-Encrypted: i=1; AL+hErEplatnmQqEFVYmynOwIzDsbsGIKXifEal8GgxhUI2Dg1uctxlpzRbMskgaVv8jbKf56VWgvymICJw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8F7Z+Hf9ZxxHlxIasylRnvMO1/2juFwhYJGlny2kk8CXXdCt68
	vFnlipXPievgyXsDKMpAGF87lcxK3O50qRkFfULlG/CzDi42YIvICg6WRKQaGYmr1QI=
X-Gm-Gg: AZFdTZc8K+byD/DESH/5V9ugUduMwrlCEhmYseslwBUauTAJ3UYScgeQM/fWkr4f9Ed
	coxny0NChFMlEh83/jOMyV96uaawGKr2affXeeHveAYbUaUlkcbTXPoECtBDRZzsBcIlubBtsof
	ap8RyTzIW99r+RNRFJAZbekJIey0+wK4E7R0Y4dsEcWYf/Sn9/a/tDGaHeTueut28amNx7ZdYSB
	jzHb5BnkFYZDm62iKdMo5GcVyNeoyWYyh0SFGIohTRuEqhRzz9WPwjGl6+391O1QrGWceMjDfy8
	evLpPi47QMl1pfljJkPUAVCvUXH1AXwquHg5Nh8Uvy1yCPOq9rBcnu9q0RxmgrafMR2KH1S7cOv
	r0he1+xC9v4aWrznKJ5atxVvxi+x7lqBCiC4JdYXMNc3/P8USWJP/bZVoa6VbAIr7ydtpIdRNJ1
	MLyKoIeH5Q0is/XLgeUFG/VNEqjlRgI/Kz3DBfSeSFCYwIolldcSz2DJyCgFl0vVG/+mFLrpTpO
	H2Up0LXxXyWr6Tugk0iK0g84XIvSGKPF34IJT3tSgpqzI18T2IoSZsC3Zh2QfFqF0vkCDM4c8ag
	ox+TqGo0admgWZVxG9INboKqZ3rJmgTxJi/Die4cPsk4Fj2W8WGV4S3J9ElT+Ep4g0AmRmYCQ6T
	trtsoY9sliQ==
X-Received: by 2002:a05:6102:5813:b0:7b2:508e:3d57 with SMTP id ada2fe7eead31-7d72b3688c2mr22848097137.4.1796136161898;
        Tue, 01 Dec 2026 06:42:41 -0800 (PST)
Received: from [127.0.1.1] ([2804:14c:4c5:8bf0:2981:b589:f3d:704d])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d8dc6cfc97sm18513522137.5.2026.12.01.06.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:42:41 -0800 (PST)
From: Hiago De Franco <hfranco@baylibre.com>
Date: Tue, 01 Dec 2026 11:41:40 -0300
Subject: [PATCH v2 1/3] dt-bindings: pwm: sophgo: add PWM controller for
 CV1800B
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
Message-Id: <20261201-milkv-duo-pwm-v2-1-8878b93f0db9@baylibre.com>
References: <20261201-milkv-duo-pwm-v2-0-8878b93f0db9@baylibre.com>
In-Reply-To: <20261201-milkv-duo-pwm-v2-0-8878b93f0db9@baylibre.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: Chen Wang <unicorn_wang@outlook.com>, linux-pwm@vger.kernel.org, 
 devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.2

The Sophgo CV1800B SoC has four PWM controller instances that are
derived from the controllers found on the SG2042 and SG2044 SoCs.

Add the "sophgo,cv1800b-pwm" compatible string and update the binding
title to cover all supported SoCs.

Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/pwm/sophgo,sg2042-pwm.yaml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pwm/sophgo,sg2042-pwm.yaml b/Documentation/devicetree/bindings/pwm/sophgo,sg2042-pwm.yaml
index e0e91aa237ec5b7e917b86d132a2c1a356d0616b..11544b47c1b373f55d984c0b0452a22c1aa26be5 100644
--- a/Documentation/devicetree/bindings/pwm/sophgo,sg2042-pwm.yaml
+++ b/Documentation/devicetree/bindings/pwm/sophgo,sg2042-pwm.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/pwm/sophgo,sg2042-pwm.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Sophgo SG2042 PWM controller
+title: Sophgo SG2042/SG2044/CV1800B PWM controller
 
 maintainers:
   - Chen Wang <unicorn_wang@outlook.com>
@@ -18,6 +18,7 @@ allOf:
 properties:
   compatible:
     enum:
+      - sophgo,cv1800b-pwm
       - sophgo,sg2042-pwm
       - sophgo,sg2044-pwm
 

-- 
2.47.3

