Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590093;
	b=2V8m+PC18/0cYsD8dH9oDXZ0t6IzKR+jT0ItcZKfOvYB8iZyxxDPdr33v2vhfbfeC6GB
	 FzXIbYek3CiMgHCBAgZ9MPGc8x8Xfro3hPPztvWzSnNsEnPdIpMenUGJyEFRQb+fEFNi7
	 YvY/qsLTxEX1lxNvTnwQ9KhHq5ZRYsKIOX+Jae12SvnwCq5VtbaI9Mwwh08Zx3dtVH3eO
	 R0gd/TZn7p3ol3L73VLRh1ECpr4Y5aHTaS0b+sFoiNo0+rsuL7bSRQndttv923LGTqIWc
	 F+sKHQBg+tp9tNJNyW1x1hom4kP8AhFgljMW8aNsqWv3p+D+lPYRP8ViHzy09LpGWng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590093;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9hCai3JXPbxC6/mF9g9erUBBf14Wm8ferQp7+Bqk9BI=;
	b=r0S1teJAbI9T2PmLWmx7jS9Z0syUvub5CpOqqZ0pETPaRk2U8TM3YV0he3Y3F2tGwJ1I
	 uzVMK/txqDjLKhGM8h1us6BiWQNMMDWiKUlLUoJTiq9nFhgTa2KeEPtzQk0ea8X+yk7Kk
	 3UW+3oFK0BEw0Dd58sKsY2xMsCsCCaHZBgDBUd6yoc9MEW93TRqokbMKb01K65zy3WIJ+
	 atm4poOCt5phlxYQ+OoZSQeXWaR23CKJjKjTmeyH81ht9EDOnWwQUJ8KMtrMY1Y4AMvEF
	 XCJgqkEVElpQ9P2rpwvyZe6dbjPDOwAdWAJInDvZ1VRwOOUyjJBnjF9i0jokKxdkDKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=diRCRNmn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IpI9vqQm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20645606A338
	for <linux-pwm@vger.kernel.org>; Fri, 18 Dec 2026 10:34:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20645606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=diRCRNmn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IpI9vqQm
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QIbn924878
	for <linux-pwm@vger.kernel.org>; Fri, 18 Dec 2026 10:34:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9hCai3JXPbxC6/mF9g9erUBBf14Wm8ferQp7+Bqk9BI=; b=diRCRNmn6+4UtWsb
	awM+8V5TIndxnJkyu3rlLY0QWVC8agjBkK4m592V9/cOX4jD1M1I/VJx/jfbw97C
	DhJlIqvqAQ5ik00sJGBxIMlLB+p+Gf1oi2X8B2z8kKvVx+Gho4pohTHfjl5wjgz5
	dcP02IwbbpxcT8c3RBAjZNK5Nooi03BDvTOURX3yk0WPxaYYNUyLbWEwJkvX4d9G
	L8BAaMXbp8UMC9/Y9rXCr5F8GJAsEV0E7MvBF+2AfOZA6MwJ6LHoDNBaUPSuC/Hz
	mQ6SzCq5MrtQaoWjw0inxaQQfPSNlwfD+skEG4o2jMt51Z7rsyVItqTnHwzajBV9
	AlKYyg==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hu5ur-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pwm@vger.kernel.org>; Fri, 18 Dec 2026 10:34:52 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b6202bd000so3394216c88.0
        for <linux-pwm@vger.kernel.org>; Fri, 18 Dec 2026 02:34:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797590092; x=1798194892; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9hCai3JXPbxC6/mF9g9erUBBf14Wm8ferQp7+Bqk9BI=;
        b=IpI9vqQmZ1S0W8Up7xs1Btr8OcPCwYMm5rl392tZvFCCJlNIAMytUVo6f0rttZv4PU
         TgCdByvcvMdt/x0kYN+IBoZX8F4J8sePGwlh/9jnwBY2RMA4Vrh3d+UvYzfReWga/O3a
         kQVaxOBKTuupQ4cdm2v9zA8ZJQnU8eSkQkKzwnX5eH1wKwhIZbptPtrRzdP8QyCmjQCR
         sX9igdaoWXEsTfxUo4YovjgC+o/iMZD3kfCMdZ9566YtYfiFjZnjaQS+M1VDvYEziM8Z
         z8aHTM4ZY1t8JkhChoJBZcTwQqA6U+sU50+PMUiOi6553fqcp1iC+JxhD4Xrc4zxkHPH
         mwVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590092; x=1798194892;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9hCai3JXPbxC6/mF9g9erUBBf14Wm8ferQp7+Bqk9BI=;
        b=qWVs3LFypHpk2nN9sLfTzvhrOD6HA1H7fZUWbZYvoVGKF51iVul5kysKPRmCoOodKr
         8FizyVwDkAM7XAwwa7KkK7nuVmd9RxOqu1B5NikALAM4cyiMXODyCi5pMCCsZGcXGgts
         FQ4MsRWYaGh3NOflAKKvpVPVKq5igatGa3D0RvevUN8MqnxfSTuGvH+Z4Ld3oEG1X3qg
         XD0LlcknhevKYJxjJcs9XwEmJiojlSvJUR52m5d0WVKhfTZyRx6jxgSFX3TjkV4/MBL9
         0XcwiQ50uO5igXY4UdbbvrAnVEuPyJrB3/yss4AEx7ufQGhSbxufmGokZwTDg4r/3MRh
         +nvg==
X-Forwarded-Encrypted: i=1; AL+hErHBN0+SNo3S+8Y4nzDILwSMF8mR1coOz5P3yMNlel/bYGzEmcPtJKnuq8WmPNMwoDnmDtvC5XfzviE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEb4XK8iiuSkQs8+uYK2gePyvNtKNIcYax/jC/eBQB7HDU2fqh0
	z6CAPpoUK/MjgMlxziVPEF9oNXaweQKlyt8wJpJaFnRkmvsegLhzkfE8j7ZMojuKswLtcNW+pkZ
	NVugT16nWdEiO4u/aG2FZuvTKClaB+Vxvztuphv2X3TbShykLr7xONqdLuqwoDND8VuabvuoLt3
	f9
X-Gm-Gg: AZFdTZeTh339S7l7lva6OISs2oCro0kLi1Ifv6LjvT8ZgdqfL+TthswSaseTO9flZeC
	6JXGMbd+OnpUwDU0zWXZOaKdWKKtlOKXqF6IyV+822C/mpJs05c2gNduQYcBtMyKlaV+GTDYoZb
	wO6maXXU2IRhSN1MyOgA9pcrglHKhrCZtqCAfgj1kJ5iX9MLY/xaWS4y8qq+A5lJT4HRwTpYPGB
	UTz4FsTn3RThQPvaZwQb9ixAP9FGl2hrHs73Yi/w8NpbObnTFq7tQwIEuMF3sRcpmjj4ZZlhgFJ
	5pT9LcuTmfsxUcvv1rXArwbtsZAwhR3hBHcysHeaMJUNPT2DhwxsATUIx4fyLN9hH83ZG/WNjRC
	uIfaik4V3BIGK/vMUYaKtpdnTDF390PgX6uW0c5nHiAEmjJTbFVzT6UUR+kWobJSfk4Se684Z2W
	2vQCx4jiMOchJVJthK+UjKN7Q2nD9l4Jdi2+kN
X-Received: by 2002:a05:701b:4193:20b0:1b6:2e32:f5d9 with SMTP id a92af1059eb24-1bc0c4e6d18mr5077689c88.30.1797590091621;
        Fri, 18 Dec 2026 02:34:51 -0800 (PST)
X-Received: by 2002:a05:701b:4193:20b0:1b6:2e32:f5d9 with SMTP id a92af1059eb24-1bc0c4e6d18mr5077654c88.30.1797590091063;
        Fri, 18 Dec 2026 02:34:51 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bee8bfe156sm3687407c88.10.2026.12.18.02.34.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:34:50 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 02:34:46 -0800
Subject: [PATCH v5 1/3] leds: rgb: leds-qcom-lpg: Fix single-entry LUT leak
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
Message-Id: <20261218-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v5-1-ece4e9005d76@oss.qualcomm.com>
References: <20261218-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v5-0-ece4e9005d76@oss.qualcomm.com>
In-Reply-To: <20261218-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v5-0-ece4e9005d76@oss.qualcomm.com>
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
        linux-doc@vger.kernel.org, Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797590088; l=1876;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=yep+eRbGrhC72QOhTHP5B9jJsZcmjKg04IbPtidsOMY=;
 b=JQmXBIeGyqRiq6ddT9lE201NUHEJfvAoSCFTLldRnQ8q7PtNM58oa5byeOSSvxWtxzJi1Iotr
 kra1D2DoO2DCQptyFxrMh4OAg0ggf/MbtzthB1HQmHZZMLB+TLnQcSH
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b250c4c cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=D5s9qnzRQ8v5-tUEqgcA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-ORIG-GUID: Ev27qBuy3y8_ed0RiajWD2RH_aqZE2y-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX0dxUH4WeszWt
 s6hiQEj84BO0x1AqYsBqjSMOELOya/kvLcEE6vgPjtDDEfwkCGN7N1PkKJ/dQiPQDjO5+nKew4k
 FBJ4aFgDaF+bpS5r0pC+Rmd+5jeyyEKdE/MjyuDkdRc9Y/pbKSR1t3SHrUfaSp8roa4HF0h9/Lo
 CQtpb6MQevuioV94Zbvaway6qwBOfAW3bTl5hstC56dSod9MFFMsFeYbcj2puSVqycdlW90DZIJ
 if3001hQFDC0NeOi78xTNKBE/s/f+WCPr4z8GNq0RgDmQFpOccrTuQHPL0se3H4EyFE45jkeyKU
 v0HPzQWOsxRQziY7IpNiYx0gMwbAPvMzITXF/4Juow3H5N7AhDH6CVeNoTKtXcrC1yzAEswWtQ5
 HrJoGAfme0Y2+W7kBbMhxPJAMu96dldjmJ1CCOoEM3vkXzlTppMBxeykzSFyVeqLRwUBxRcxZX6
 0ErFspACFoogzH2d6bg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX7XnfhkN8Dnmg
 l2GEYmOBf1Nh1/dw6eprh1r7X9hSoqwuE5mUGGlj7cLFVEdBynZa3OAeatiM/yYwz9wD0yUjmc6
 S2iLgpFOk3iucuodLGQo/4MlB7iqcTY=
X-Proofpoint-GUID: Ev27qBuy3y8_ed0RiajWD2RH_aqZE2y-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180041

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
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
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

