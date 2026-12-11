Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970898;
	b=u7cKxL1N4tEoUvwaQKSAu6UNTgGzWXmsDM6NbAlhIpvNZRp0ng799tlXUZ99/6jAx4K3
	 7dCIMkxaOJvAYz9ROcx06/gXgNbAz4y0KzM64+VgQmW5jR1yuC8Ct89/zz75B687juxDQ
	 +zRYiVGW5eIztAAtvXe7GtN7AyJP905zkzIa/QXxJYdOrbLFSntd5Iy5eDpQTNRKPQ8sR
	 rph6umWT4bHo1kQ1TX5MFQ33l3VxBgDy6m/sl3DVGt4y09mYX1JqlYj2b72AMFSxet3aT
	 xuwNvYs0UXB0Hg03w3BEDLr3lPZe5A5LqTRtdI8jKJSbD/7poY2XyspKCmEODLY8l1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970898;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0NDgLhoQRqApxiWe1Gk/sJN/Bpktj2XRDsHlgO1v2RM=;
	b=2yfNYUn2yP7DseM+NKT0/6y1hwdIcWPxFtPvRGFNA0rZ4epoD+QBL/BG3TMxF8/kJBzC
	 T0t7jjj7xnZje6IewLfugdahNZxJOY68if71tEwtj5ViJJcr/bi1xwTZ3uxw6qjms6oXs
	 sQrlNJRm1MX0KtndSCki42GBF3BVLrNTW4Pao9MlhXf+oiCj0c3Vqbg/0xlWT3lKrK584
	 POXfwXOP43DEaKFNiBAFDkKHJMs1J5wUeidhzd5EtLOOe8aqZSpSDrC6gbvOpmDtrPdIa
	 bbJEYZNSdvNQgh8OniOOUUbhS+Ccm+dFdyHAC/EdTX6zs+qfi5c0bBsP2RhxvV6uH9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="nYeCC/qX";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hBn8zWD+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03225606A680
	for <linux-pwm@vger.kernel.org>; Fri, 11 Dec 2026 06:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03225606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nYeCC/qX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hBn8zWD+
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4u3er1847160
	for <linux-pwm@vger.kernel.org>; Fri, 11 Dec 2026 06:34:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0NDgLhoQRqApxiWe1Gk/sJN/Bpktj2XRDsHlgO1v2RM=; b=nYeCC/qXODwKS/Hw
	tyJmQrHWWoiGvJRqnyV7K+JfCQ0TdFKp20lCPRSmXtCLnKVk+LpXNULDrNBOncpu
	58KhL6RR0qfs3K9P6MoMP2RSFKAfrUA0dPSgVDmcZgVl9CLfui0vjLomTzJM1xAr
	CjxrVsKwdOkJWOaP1MP+Nr0Lzx36BW95k+KpFTV9FTW1yP4sG9B82pLBx8xMIXJ0
	M9KLBRZbZ/EsW3U9Yn55cb4BniEfgiYW6GauxwrmtwCwALoNQV/7k8LoccPreoKJ
	Epg1kX3rb7z3i2+0Itoi6UVsoPcQBA0ca7MsNwlRj3j7JOEmFgSy25Yl58R/w1Gg
	gHsRNQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fb9574-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pwm@vger.kernel.org>; Fri, 11 Dec 2026 06:34:57 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b5c5797c3eso537146a91.1
        for <linux-pwm@vger.kernel.org>; Thu, 10 Dec 2026 22:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796970896; x=1797575696; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0NDgLhoQRqApxiWe1Gk/sJN/Bpktj2XRDsHlgO1v2RM=;
        b=hBn8zWD+WgQXZqnzEZplq/WRcUR1GqjQ2PCy9VIbrG+O33h7lBP6y5Ej6Nzy6hzIkv
         +/Lbzm9xRyT0pNI0x/HvbvBcivfSQT3p7ZstVN9L5iXUn53/sMMkG0I18s7/w+MIVxnQ
         nnQN11TrK8L3JiAw/8Uk1oH/HUioAcLcT+/u1mFwsOPYKyW8NV/g364AVU+y0W1kTQBp
         Ff1HXjbVkQaihJFoqkLRiqso+sCUt53Hql6NDsExO+u2qlM6HmDk+kLByQtE/OVTAhBr
         Ou4ztFEiqwntKFZBZVMa75bQexJW3MOYfV0yixAotXU5LuIoEBewYy5v9fuv2XCb3Aj1
         vdgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796970896; x=1797575696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0NDgLhoQRqApxiWe1Gk/sJN/Bpktj2XRDsHlgO1v2RM=;
        b=DRHsdku0oGy16dsnSws1Sv1Z9uG72eeapU0+rWVqwQAfhduYd1eOly+ubBTMDUHlIb
         vxHjqKMbfTq4mbNF3AC5yM/fscJMcwDb5CUQTsfLKNswrRn0L+55PD1FGF9ggBSWWp9X
         yrZHs7FvzNWvrCVcONW5W2il+1NHpHSbq9hDrKllZjNDX2ZVf9TawIkk7q3GwAm/kDpk
         Ymx4mh36b2QnGLl1xXWkwNLPHLB43A5xxR1cxH66sYAeAZoR1swVzBfPaNeY8H2cGOai
         MECB0VNdkJ2BJ9M4ZrcVMrj3AmoEfE6MKOvEYK5TLPf1t+rRZWrGFy/pagmG70PbYsee
         /ang==
X-Forwarded-Encrypted: i=1; AL+hErGDC0quxIvtEHL8/IeuzGZtVVfv3iGCyn3KyUnKn7AW/QIRT3qBXgbSFE9kNsjIO4FF1ymtphYQPvQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/e3WAJiBgGrjAPa/XRE/2uNxpjEbAKn0uHSt/M1wYrPIXzbF3
	tq4VYuoQo6/bDJph5Ho2FngL0ao3wpt1x1pZKeI+stmmCmgijYQkW3Pr7KRAwmZPwRAPanteXmg
	Cv62Avg5FFmektZtx7ozkQWLRpgEUYSw2gPrC9pTunoHGIDj+F/1kTMob1aJLmuE=
X-Gm-Gg: AZFdTZeYmwWI02enLpUPPOn5swDUGbESSFQqUIhjOVYRqNwYZgW/zaQ7ZPPLrv/hc14
	oeEuLaxjKpwsmupDqbVgnNfww7VYqJgK6MYfH3WkQONPnafstjakmDP6j73H/CO9F13cfF22Xe2
	XY2E1iuf1BkkpbTDU0eCGdoooJnDB9+YmQ0zDxuUdsY+0D7TAR/CnUlXKJKzgdp5pbPlVpKmz4C
	82e2331guUt9Bck+7oGOA4oYJRBAY0d74i7EiJtuaL3OrHWbQ2r7gAl93L9XMTE+4OPuwjFUNvR
	VLfYhvcstozP7jQFE/rtzVA4ObvJ7/0CpS157g5M3h8Hs/RkLdQ4vuhkvph2Gs9iUptL0a0f30O
	CN4VE/25eEnbTHBPSgltk/vr87nYkXPNVvtPckxQ2cQO1tLIlxBTM9tCrcYXN4vKB8ED4xQ6iUL
	C6vf8zLqQzpRFm6uzWOtSqUC3P
X-Received: by 2002:a17:90b:1646:b0:3b0:96b4:ceb7 with SMTP id 98e67ed59e1d1-3b8ba1c6699mr1434395a91.8.1796970896089;
        Thu, 10 Dec 2026 22:34:56 -0800 (PST)
X-Received: by 2002:a17:90b:1646:b0:3b0:96b4:ceb7 with SMTP id 98e67ed59e1d1-3b8ba1c6699mr1434368a91.8.1796970895443;
        Thu, 10 Dec 2026 22:34:55 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc421227sm1213606a91.3.2026.12.10.22.34.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:34:55 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 22:34:47 -0800
Subject: [PATCH v4 1/4] leds: rgb: leds-qcom-lpg: Fix single-entry LUT leak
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
Message-Id: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-1-0c26c69df009@oss.qualcomm.com>
References: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
To: linux-arm-msm@vger.kernel.org, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org, Fenglin Wu <fenglin.wu@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796970890; l=1815;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=YMWRIDXyPBG1SSZb3nKSx8QJ5tuY7K+AmXfS57hQb9Y=;
 b=a/1UxpLl5sB2eQC8JpbUEG0b4xpRAoC/rRtJb6JnAqTNHF03zvbeyqu6Nmgwn8EY4t2wr5+Wi
 4KCns0fma02DT96esGlN4Fv+nQrRrd54wcvtD4X1U/DxibB4wl4Tq6o
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNSBTYWx0ZWRfX10Ffbe1fVKhF
 nnqt/xm96CGPuESrbhuoWwnxmhfepzD34kUYRBLI7rmfwBy2FVk2IKWeGfNwR3Q6i9ieo8zLNX3
 UQGSOkGvwnP/UK0HnMN1Hjqcin5efJ0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNSBTYWx0ZWRfX0MsvK5lOLn8I
 gboxqlkBYH2L3XyxpnT2mS5kpOwSVaGaJryU0PLKC59crJZat+9rg49e1EJK61X2dGaPwQxdR+L
 yPF9kRSJxRL3OQSqrjlBPxvlHUAZMIR2SMUAOE4XbCyrJ/Cskta/K3KqIX5ZvGSf1fSSueDmWWs
 4vvhmMRjrUt0y+DfdxhIxiuR4ho0bARf1KIrESGcvvpD02Y46emyM8JG3OwdKaiD+j9/2C6KyYY
 MXuye/m49Nu8YIDP5XapCxvLMOzsADcM5uvqEyQyT0jmVIio3i2ZMGd7rqBUOE0MHyDimnLqLnn
 ELGS1gg56eUV5e7gLGYkGIPjcsTG52dIx2qNJ/ipuc/pXr5QZxGovXkGvhf5MEc4P+rWEcsgl4N
 7CO5RUJuGK1i7EZdCxXcfFggpBceNrZkZQ3Lcw+FvDmB6YcL+B57KG3TITD3t/Wi+Kb2wQY0EZ2
 E0MFEtgQT3ah+EmhCZQ==
X-Proofpoint-ORIG-GUID: xLqLPStaJ9xa9VuYMBA8_PuN7Hft3Q-v
X-Proofpoint-GUID: xLqLPStaJ9xa9VuYMBA8_PuN7Hft3Q-v
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1b9991 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=D5s9qnzRQ8v5-tUEqgcA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110025

A 2-step palindrome pattern is compressed by the "ping pong" detection
to a single LUT entry, so the high and low indices of its allocation
are identical. lpg_lut_free() treats identical indices as an
unallocated range and skips clearing the bitmap, so the LUT entry is
leaked. A single-entry LUT range is also something the hardware must
not be programmed with, which is why patterns of length 1 are
rejected up front.

Avoid ping-pong compression for 2-step patterns, so a LUT allocation
never ends up as a single entry.

Fixes: 24e2d05d1b689 ("leds: Add driver for Qualcomm LPG")
Closes: https://lore.kernel.org/linux-leds/7e474cdf-fcb2-468d-844d-f8afb5976d16@oss.qualcomm.com/
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/leds/rgb/leds-qcom-lpg.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 24ffe079f221..653391c6f893 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -1042,8 +1042,13 @@ static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
 	 * "low pause" and "high pause" with a dedicated SDAM LUT.
 	 */
 
-	/* Detect palindromes and use "ping pong" to reduce LUT usage */
-	if (lpg->lut_base) {
+	/*
+	 * Detect palindromes and use "ping pong" to reduce LUT usage. Skip
+	 * 2-step patterns, as compressing them would leave a single LUT entry,
+	 * which the hardware doesn't handle (see the length check above) and
+	 * which can't be told apart from an unallocated range when freeing.
+	 */
+	if (lpg->lut_base && len > 2) {
 		for (i = 0; i < len / 2; i++) {
 			brightness_a = pattern[i].brightness;
 			brightness_b = pattern[len - i - 1].brightness;

-- 
2.43.0

