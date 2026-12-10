Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877851;
	b=ZRGf02jdSO+dbhv0H7cM4MoXC78NgNrCL514uHER8N5LGrKTHR7pfg/6KjOB+dARFD9v
	 QriRhJnCj3pJ5PfghPT97CJB9Ptr8aEJqulRnhu/ZBoQob8EmrI4trRY/71kYSrdS4DkM
	 z3N/cx+op6+qhbaHoDgR2iSoiQSFeKjh/gTSMycwqWlfJ7tZKEWOUQvIKSoMo5NTf82gy
	 sYUpXrbnS2Wfo1F9C8fbGT3rOgPjfOVgkm2pu/U05SA1D5WxgEcX7+UgsA7McMVB0O0Ye
	 eXooHl+OeWXF1q+NaEMHIK5dFLAJ0Vr+/LPaKT1FuQkLeGwTXk2dqAGWF0/6S0uLv1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877851;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Sx2NOvBAbxNTr1/5yFyAem8hni9zVBm9+wr57eLjMZg=;
	b=KeGu0ITipT6x+V3mUyUZZ6QCQyQRZ0CmT1eQxWvYT//rb3cKnryARUvC5lAvz0uvcSi8
	 fk5jey15RAMVjG6sErW7UUCbYHJqkAHrcAD72RMbkd7Uaa8ODvQBThCzYSGlLcrfYtdzB
	 pYgQK5qMQ2fSJL0HGbIuaYfWINzV7UieoU1XSaPy9oOl3Al3eA4VhPZpMVe2dowopUnc/
	 0tCmTizLNZVVN3xDiI/rMvsghaIS8J26IwkGmiLnO4OlUIMJyxBiHqGSxPUx2CkYUZStl
	 HsBfHlUpPmFxgb4QZakHV/v+HKx9xDGKIK2nf6iy3V+tHzhCmPrqM8WDCdaBKrfcunw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FHYkDwhF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MGbPmHOM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D46B5606A330
	for <linux-pwm@vger.kernel.org>; Thu, 10 Dec 2026 04:44:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D46B5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FHYkDwhF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MGbPmHOM
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA32LEW008457
	for <linux-pwm@vger.kernel.org>; Thu, 10 Dec 2026 04:44:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Sx2NOvBAbxNTr1/5yFyAem8hni9zVBm9+wr57eLjMZg=; b=FHYkDwhFlJRcqoS7
	Nn3eEwM2oito6h5Yx4wJyRMIEVz3o/YnVbfh72IELk8p5YY4AoZnTDsCho/ckMth
	V592lKaqGj8VbRBNCuEwq4dp8kvw3ADQ58p3QgQyeFryymcpUtGWPZZ9glrgMhv0
	g+fGEXeOwqFc6ZRQTK205GlSDLeneiAOSw/rwJRJYYFi2tzuPBhI12DxcxRJgaZN
	QQUeTawXTWnvs+Fft5LwynR1B2e2chGhT8hM8BAdb0T3uXF7yKRTX28TBrFNo0+4
	RgVatvThEED/8oEsmxVhYRvBKY6NgrKfLzY3JBc8UKq+ZM6LIDJKqfPro1OyURAb
	oYz1Og==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg01uvj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pwm@vger.kernel.org>; Thu, 10 Dec 2026 04:44:09 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso2589232eec.0
        for <linux-pwm@vger.kernel.org>; Wed, 09 Dec 2026 20:44:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796877849; x=1797482649; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sx2NOvBAbxNTr1/5yFyAem8hni9zVBm9+wr57eLjMZg=;
        b=MGbPmHOMFvkJNYbnuE8DyPJg+h6olezb4kG7qeuxWhuyRSubGq3/4DEtPDpr1/n3//
         nlZk7VPSjLU5Log6xTA7OVXcC1/bkMpF6sLTpSlJ7cRjl+twDzxUwn3pNRzKKTXtVZHS
         +pcwTVPugCrWiLcJgYBXzIKzMmf7F8yG89dwmik0370mnca4U/Oa3f4gN7uvM+ou+t5w
         kHgCaL5XGBHC8kHnMHyjryaxUOD6ZhwxrSo1DBssFwRc4dp+7jXkqgmflc6QiRqkgZVR
         4rqQYQ+4EoAESTXxzZuYxVotGrY2NmpT3g2zwZSj8KyntzDvTg1QLzYDEK9JeJz1Zrzv
         eEDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796877849; x=1797482649;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sx2NOvBAbxNTr1/5yFyAem8hni9zVBm9+wr57eLjMZg=;
        b=kxlyNQnNBSKFRTatMACrcWjnoMIp8ZsUmcsD9uozDwzRMJOgnmyGPYvq9qF0XasJjO
         cBvkCUGZLGC32tzcrT5zrsmZUjBV6rNPPXoethl8xu1VklnwCYEhlC0+j79qc94/z9O8
         /Vz9jwP/4CHVfdk57/XqY+lNl1v5em2z397iNRuFOd2ovDw1O6mdyvnvWils7GqC0CEJ
         p/Jr8V5sa1u9/3dx9/zFmfl0ndCLT21Em24k1ll4yhycg+5b3ZisQRYYWOqQAnEU3xnQ
         3JL6/g9sMYPCqV8/Ait/j2TMMj+vZWWzkJ9MvxdHI8mt+Cj7zrUoF5CaOuKFAKObVdl8
         6ddQ==
X-Forwarded-Encrypted: i=1; AL+hErHvs+ytoR9agQOcQgKS5N163RMpjYBPwfmDUT0q3sty2hpnSR26MSDt2iqoOXgyq7Qy39WNFE+jsSQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH80PMBd3dAnVRjL+UI9VMJnuhcWoazoqV/n1sIWLWaGNrCB9FE
	LUjdekebDwYet4pMla9ffY0ciND28B5gzrqIpT+D67hM+NN5ChrQeUy5q0D+N6EpgMETJN8G1zz
	kl9ZsCe/FRIQsS1q6BXvHMlASbIgKSh9f4SuQrnFoFWe77kFedwhsJLL5ItuzS1o=
X-Gm-Gg: AZFdTZdh4bdT1gEglvbwkAfXDyPzzXCgux4OL2INDvkCe2AsLqimTEaQHWWRhHnmhrV
	tyXkkEZOE9tKtSdDRxtjwzUJqZA5G8qowxB/tYnQkYrYGHEwGvBlCL4/dxIM+mCeNI+eYnMagJn
	62ehzOIAt1shW0ZwnoAbkhPeOid0yS/O+pb0WkRdHUDSjk0MQAJnFZDd1A/Ssb3W/LH/Q7QDLel
	9w+p50Mab9GoqjGIxq2+xgD9UczK3jEmDhJZjcMd0mXRNEuVcafR6MEAm6Pq0zETsMrAu+5mZ/I
	PPI0ozTa7noVEzaEMzkvA6W0dNpW53iBtJ4pts1xeeJVVI61hD+JfYE4B8agMvwbAMpxzcuNPE5
	GMaKzSxlLnblQ67wWTsRIWm/6ne503XsGxFZkla6juyEyBv8u3HegdBoYZmYmnwSbCsj/Zz9Mz0
	l6FDaKn6e1MN4aYtSP5ffActYIcWjI3unwe5S8aTZ7ghiqA6klLhDBrVGtRv6t2a3uUKu/0YF9+
	2McD0vQcI1W
X-Received: by 2002:a05:7301:470e:b0:387:7161:6326 with SMTP id 5a478bee46e88-389bc5d2ec1mr4074132eec.18.1796877848557;
        Wed, 09 Dec 2026 20:44:08 -0800 (PST)
X-Received: by 2002:a05:7301:470e:b0:387:7161:6326 with SMTP id 5a478bee46e88-389bc5d2ec1mr4074112eec.18.1796877847888;
        Wed, 09 Dec 2026 20:44:07 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc42f3sm13243617eec.24.2026.12.09.20.44.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:44:07 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:13:58 +0530
Subject: [PATCH 1/2] dt-bindings: pwm: qcom,ipq6018-pwm: Add IPQ9650
 compatible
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
Message-Id: <20261210-ipq9650_pwm-v1-1-0641124dc69b@oss.qualcomm.com>
References: <20261210-ipq9650_pwm-v1-0-0641124dc69b@oss.qualcomm.com>
In-Reply-To: <20261210-ipq9650_pwm-v1-0-0641124dc69b@oss.qualcomm.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        George Moussalem <george.moussalem@outlook.com>
Cc: linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: mICHai8vAeDI2qpxlZUxGbhjlTuvjxfP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxOCBTYWx0ZWRfXx9MbacE0s+QH
 4khVzgVb5LLjuwesS/MK3bhYA6rWmRe6/KvBI0bsUNjtjpRHxXRY/ADVFfLFIP/xW1eTguaXwWd
 +ouG+Jo20VAdH3rCzX3m3DOqLUnJpejDYYCOVSWJERnll3o+q/Ro6caCGuL0lPCWetrcsbuiBZq
 /NDdXx/bwNRtj+UNsLmLk9UgMY3iYsMrdEmtkVvXUVrzqf3GjLiYynWQBKdoO8Grnqr/mAETCWR
 61+6M1qMS6MuHSi5JeH3hcicXOgLBQkRpKpuMxV96e0bMmn7/FdV+ToMY9zDu++W08VtiY7Sxf6
 IuSQHZ+Tmek016U4LgXVDnrw6UndLFGdudiLa7/+l0laxYTCbmUYFTI7bwB2w80zr3yXouc7RJs
 gMEoyBSZojd3fZnUyJ6lffMaajBCTYk8okcH9s6ePzjGMkcEU+cuLVlXjeFRocLNnhkQ5v5NpyN
 KDFCfBaoxNcDeaEs3LQ==
X-Proofpoint-ORIG-GUID: mICHai8vAeDI2qpxlZUxGbhjlTuvjxfP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxOCBTYWx0ZWRfX2YKCNjweyi6v
 YmIZFIvCVcHNn/KUkSSJedsi92DUVWHs4/lptOnmeML7mjPmqKGutxDBfA7zeotb3+pOiwCqBiY
 wdEzYgLSStGI5b182vGZgTGXrUubI4A=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1a2e19 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=QOcQ6_y9bndPR1DPzJUA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1011 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100018

Document the IPQ9650 PWM, which is compatible with IPQ6018 but has six
channels instead of four.

Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pwm/qcom,ipq6018-pwm.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/pwm/qcom,ipq6018-pwm.yaml b/Documentation/devicetree/bindings/pwm/qcom,ipq6018-pwm.yaml
index c6b9004dd30e..9bc569446538 100644
--- a/Documentation/devicetree/bindings/pwm/qcom,ipq6018-pwm.yaml
+++ b/Documentation/devicetree/bindings/pwm/qcom,ipq6018-pwm.yaml
@@ -18,6 +18,7 @@ properties:
               - qcom,ipq5210-pwm
               - qcom,ipq5332-pwm
               - qcom,ipq9574-pwm
+              - qcom,ipq9650-pwm
           - const: qcom,ipq6018-pwm
       - const: qcom,ipq6018-pwm
 

-- 
2.34.1

