Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185338;
	b=ayXiisXTCSsLhyxbMdIu77cws0BiltcOxT9jNuT3vO6o1LrMrerixqalQ4kjGQeEHK7e
	 L+wvHKkgf/OZEYuMfGdchOOZ29PEW5kBhxX3PAeN6p83mCSCx8dx1w4zO8v++qaaSi4EB
	 RXxXfBEMElr3PiCODMQh/7xm6JOfSlCCm2JjuhKou90GBZHL0Lk3bYZ2BhSfVdmxpxtWp
	 MyWrYge7X2olWVH8MI6sF/P4lfdhozupY4t/xaaHygSSf0fRP9ihbXNdnWGqeIoEKSsX+
	 uYgdRZjv6bzrg13rK6SuzOVBuViYRNjJC/U6q6mBeP4AEUjeBsWHXbTmdbT47fX2iUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185338;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KllCt5l4mgLY3CRmTWEOxO2jBtH7/gCFoKGdomhKZ88=;
	b=bY9dUyhnt4X1mVGdCsEAipMO8UaJo9L3TtgRbBDln+j1Y4dre2e3MIXZqHcMqzukvBKZ
	 GoTnL3W5yAYUpMmwOcmWk/EmCFCE/uoRtBJihVr9ipNxVUI3XqpgVIss62YhI9HELIVT9
	 4/zGde981RYxN8SMJfk2WXOr6etpHiqExm/XGc1xI/vsgylloeMch7YFg/bDVNukt2ddu
	 GtnyVYG+7Z4MiCj/t90KSMssokBdbPoz1h79+MoK3rQ8UWJr3mRO71rDYqIX/6gik0Bfn
	 JXkAL71cICUdCcNJcJKMjdXHhXs9PxsLSY8KFitbJ8V4yQ1xbU+pbTaXsKetAfyhEXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FOmOAeJn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ckj6GSBo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6105E606A68C
	for <linux-pwm@vger.kernel.org>; Fri, 25 Dec 2026 07:55:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6105E606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FOmOAeJn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ckj6GSBo
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP410sD3712515
	for <linux-pwm@vger.kernel.org>; Fri, 25 Dec 2026 07:55:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KllCt5l4mgLY3CRmTWEOxO2jBtH7/gCFoKGdomhKZ88=; b=FOmOAeJnd3aB+Lsp
	gIErgkwm09xhguLFUwbuvotGSXZZsE8pmzV2wkh10BhPqDelmAdjVReYckxG+dkf
	5NXIuawt86qy2aU4h5OSzlIwRvXA680itlTNh1CkZJ8r5O0fhV4sggXnMG8q9zTE
	xBaxxDYSgsvfgO3pDYDhJE0917fuP9ZuU4UoHlRVhQJ0VL082uxsF804OvWGxVC9
	0NK7NldxoefTvJwNYJnBqGltJGvl9On7oeS5hJl+8mnAwvRwiJgaOBqXepUt+Fv1
	djGWlQn4jaPImffmjaOPNJlQOsR0jNbzVPyJmcnQFkzoJXT9URBJKyAodTOaBnpy
	UAlZ5g==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js278aq1s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pwm@vger.kernel.org>; Fri, 25 Dec 2026 07:55:37 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5fdc87860so4214124c88.0
        for <linux-pwm@vger.kernel.org>; Thu, 24 Dec 2026 23:55:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798185336; x=1798790136; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KllCt5l4mgLY3CRmTWEOxO2jBtH7/gCFoKGdomhKZ88=;
        b=Ckj6GSBoP3lC0a7qy0zHXGPW3cMIlqosl8Zfmr8ky9my3+TYLoioSWFFOmyFQJwNSj
         zcJdA8tL36HEAbIU1xqE2XKVMjuB+Me3Bi2qNxY2Ypzmenvd2YUcuBGr4xRX8GmocxCm
         OkBGS8T4vnWXI7/pwyZ2amw/oD8KgM+WgGEk+ND/aV9uEJMTo4nkZL+3HWnGRZLS3CKC
         veEfGurvnZnmog1AIltNB9VXi1uXvQhHLgIeW12Mi/6siAkZhAYQfAUz6L3gGYnit9r3
         sgoBzU0oZUfNvnLgUMrEKfp2Whb0bGJKCmVXXQJFyQ2FfxZ3nyhQ1PH88cm8QCZ5ixbf
         OI/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798185336; x=1798790136;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KllCt5l4mgLY3CRmTWEOxO2jBtH7/gCFoKGdomhKZ88=;
        b=pg+90cQ+54z3OVN2XgLlS2Esf5+Hof+MX215qDEDVCCl1mphLK9a3YHkcUU71C5Ah8
         MLcAcjLRwUIs7CxSjIapgXKSveQM8MFGSIGrIcCMxL+p1126Y+YYjhiT+fbeJGyNonBg
         1DXLjcgEmuOZyG2tcgxPcxiTdxa2Rw06rP/2h/IlKUXMeT+FrfAazh4Eil/JyeZ7l5Jj
         TEn8of18wB6mIOgf2Y998Zc0h9yY2ArHEbFlV2AaYZhz5RjiaJZlQ5ykzA6x+VzmnxAq
         jFRJ+VmGNN0LrQWVzkSh3TPTEWAUccub/st5Sl+SZyDTh9nGm12LPTTOikeXY0gLA4al
         5bwA==
X-Forwarded-Encrypted: i=1; AL+hErF3kPSYpIGlcw6hX13Cnon3MImhsGnuOpTcq1di3SD3U/cwfbNHaulBlV9gI4ghB4jtGO/eWvoU/x8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsLalaghGP2OReVwL6NTZ9K2jus0xpouU9ek79bPZEYi/k6fyl
	S3fEa/Z5WaQEW3E2KVkC+8oev/IeLZ96fj2cUnWK9IkWTNYn6rTwDghGuwM/reT60n6jv1fWYws
	6dq0UDY8il0MbIaDDGZk2FHlBT4g9HXUp5DYT/rpqmnnDIiGB29PlGETYKHaGY0w=
X-Gm-Gg: AZFdTZfv2z1G3X5ADgAb1HoDXf3LdXvamOSNliFF4kgM2Jc5Eado7CJGf0AE5DXw58Q
	E1LTrUhW3s7nLIU7o0U9S1b1XAGQYzXJPp200q39ej5cgeraT3Z7i4fr7RA3uRPDcY2ZdvpgSVr
	690fMtdnrNkF11PivKk+vmUlm5gWbyR44F8+QPNNdk2fCI/zfRqeFPiU4Emj11shzEio8KphT2w
	MV0/FK1RBOHQ9WOrY04ZDYS4X1hcGyYVZ5oICmji8QQhlLZIsrR60F07gBRD9KugoY1IGnZWEyb
	OxQNwSj4dHeuKlWzts0kO2mtf5IYAsRB9mFqdiDFxP5yFOM5gymr+VWRSl0FoNiXMRFsbdRKqA2
	iR6tmm1rAl3/spuKte4VqfglKhPl8qv7D9eEDb6V0P9SHbffVbSxitojs9TNi/QGCypdxyeQJqi
	P5yVvT/wItn27aQSphQsJB4SEiUIKgYFErVQt9
X-Received: by 2002:a05:701a:cc5d:20b0:191:a5b2:ef4a with SMTP id a92af1059eb24-1c9b7bc8203mr9879162c88.28.1798185336022;
        Thu, 24 Dec 2026 23:55:36 -0800 (PST)
X-Received: by 2002:a05:701a:cc5d:20b0:191:a5b2:ef4a with SMTP id a92af1059eb24-1c9b7bc8203mr9879136c88.28.1798185335524;
        Thu, 24 Dec 2026 23:55:35 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm56529640c88.6.2026.12.24.23.55.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:55:35 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 23:55:28 -0800
Subject: [PATCH v6 3/4] leds: rgb: leds-qcom-lpg: Stop the channels when
 clearing a pattern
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
Message-Id: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-3-04ebfb794771@oss.qualcomm.com>
References: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-0-04ebfb794771@oss.qualcomm.com>
In-Reply-To: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-0-04ebfb794771@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798185330; l=4205;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=tutkpkWXn97qLvkM27XcTfI6bYgxDdyW9MhfH1sBolM=;
 b=XsnNkjQARqT3LK/FsXLn7Xp7G9DemiSz2JrdCJtbedUdpL7XSQ83UF/eRVhX1sf/tadymwdyg
 /2oBG/kCedeDbmu+MBFUWTzhHCe5CXvIV5Ow2fCXpMjIULpdQsyBt1M
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzMSBTYWx0ZWRfXyrQ1JKNY0ISq
 9/tEU2DF+3nYEFiEVWQ9/bNP4KC8j4qdqkY+4Zwi5rRwkbOVu61Ps2ptaqU+NRWojr1gj3C9v7s
 ASuwVkAYb8+FjIEnRAnC0Jq+c1PNckaeXeOJ+OGHc3Aquhuc9U32z7H7lvNPovBnElnWlyAuGFj
 D/2qaN/Aq8CHiv7n8SFAw1xHL/CyCS020J9iPvEze8NCV2CuN7EgwBRKbEGbdRHCaQdqqL24M5M
 DOj0r+fLGWbHt1/Uco2Z9x53QHx0Z8s3j7IWhzM6Kwmmfvwcu2bwEhzrRRJkVVyVKMKzz/kwQBe
 qhVG1Is6GkWB7ZKfBfe00PwAxKrqv1Rxp9qBiiNFINUIHHygfxS7vvQo/rkR8spTCRhmCJI/lET
 kgDiiL4aS/Q9ycPIZSQg+T4fKrpw/ANPTlYR/vmHycCferaaqfXtEw+oczt+yrr+KETSY6s3+np
 RoBDkPvr/tdrrFB33Iw==
X-Authority-Analysis: v=2.4 cv=FP6OVOos c=1 sm=1 tr=0 ts=6b2e2179 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=JwN4WyBOuAHebKbHXuwA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzMSBTYWx0ZWRfX2daSjFTnunVA
 IT+9K91pWsqaWEef0+7d63Q7578a4k9ueGoicC0eM/ia/wvP1LjmeQm8xwU0yDQlk/E6MP7b2/O
 /jzf/gTbO5PrtgjXXM8eT6tfxNZsKuM=
X-Proofpoint-ORIG-GUID: FOLVxrStvYW6SIGsXYw2gxw6HSgQtBUY
X-Proofpoint-GUID: FOLVxrStvYW6SIGsXYw2gxw6HSgQtBUY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 bulkscore=0 adultscore=0
 suspectscore=0 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250031

lpg_pattern_clear() releases the LUT range of a pattern without stopping
the channels that are playing it. The pattern trigger clears the pattern
before writing a new one, so until the channels are programmed again
they can keep playing a LUT range that has just been released and may be
overwritten by another LED or by the next pattern.

Stop the channels (TRILED enable, PWM output, ramp generator and PBS
trigger) before the LUT range is released. Add lpg_pattern_stop() for
that, which tears down every channel even if one of the register accesses
fails and returns the first error, as the LUT space is released
regardless. A LED that has no pattern is not stopped, so that a LED lit
at a constant brightness isn't blanked by a clear. The brightness is left
untouched.

Fixes: 24e2d05d1b68 ("leds: Add driver for Qualcomm LPG")
Fixes: 6ab1f766a80a ("leds: rgb: leds-qcom-lpg: Add support for PPG through single SDAM")
Fixes: 5e9ff626861a ("leds: rgb: leds-qcom-lpg: Include support for PPG with dedicated LUT SDAM")
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/leds/rgb/leds-qcom-lpg.c | 80 ++++++++++++++++++++++++++++++++++++++--
 1 file changed, 77 insertions(+), 3 deletions(-)

diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 9cfac8c1a120..0c78697c86f0 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -1172,28 +1172,102 @@ static int lpg_pattern_mc_set(struct led_classdev *cdev,
 	return 0;
 }
 
+static int lpg_channel_stop(struct lpg_channel *chan)
+{
+	struct lpg *lpg = chan->lpg;
+	int first_err = 0;
+	int ret;
+
+	/* Attempt every step even if an earlier one fails, and return the first error */
+	ret = regmap_update_bits(lpg->map, chan->base + PWM_ENABLE_CONTROL_REG,
+				 LPG_ENABLE_CONTROL_OUTPUT |
+				 LPG_ENABLE_CONTROL_RAMP_GEN, 0);
+	if (ret)
+		first_err = ret;
+
+	ret = lpg_sdam_configure_triggers(chan, 0);
+	if (ret < 0 && !first_err)
+		first_err = ret;
+
+	ret = lpg_clear_pbs_trigger(lpg, chan->lut_mask);
+	if (ret && !first_err)
+		first_err = ret;
+
+	/* The hardware state is unknown on error, force a full reprogram */
+	chan->enabled = false;
+	chan->ramp_enabled = false;
+
+	return first_err;
+}
+
+static int lpg_pattern_stop(struct lpg_led *led)
+{
+	struct lpg *lpg = led->lpg;
+	unsigned int triled_mask = 0;
+	unsigned int i;
+	int first_err;
+	int ret;
+
+	lockdep_assert_held(&lpg->lock);
+
+	/*
+	 * The callers free the LUT space even if stopping fails, so stop every
+	 * channel regardless of errors and report the first one.
+	 */
+	for (i = 0; i < led->num_channels; i++)
+		triled_mask |= led->channels[i]->triled_mask;
+	first_err = triled_set(lpg, triled_mask, 0);
+
+	for (i = 0; i < led->num_channels; i++) {
+		ret = lpg_channel_stop(led->channels[i]);
+		if (ret && !first_err)
+			first_err = ret;
+	}
+
+	return first_err;
+}
+
+static bool lpg_pattern_active(struct lpg_led *led)
+{
+	unsigned int i;
+
+	for (i = 0; i < led->num_channels; i++)
+		if (led->channels[i]->pattern_lo_idx != led->channels[i]->pattern_hi_idx)
+			return true;
+
+	return false;
+}
+
 static int lpg_pattern_clear(struct lpg_led *led)
 {
 	struct lpg_channel *chan;
 	struct lpg *lpg = led->lpg;
+	int ret = 0;
 	int i;
 
 	mutex_lock(&lpg->lock);
 
+	/*
+	 * Stop the channels before their LUT ranges are released, and release
+	 * them even if stopping fails. The brightness is left untouched. A LED
+	 * without a pattern is not stopped, as it may be lit at a constant
+	 * brightness.
+	 */
+	if (lpg_pattern_active(led))
+		ret = lpg_pattern_stop(led);
+
 	chan = led->channels[0];
 	lpg_lut_free(lpg, chan->pattern_lo_idx, chan->pattern_hi_idx);
 
 	for (i = 0; i < led->num_channels; i++) {
 		chan = led->channels[i];
-		lpg_sdam_configure_triggers(chan, 0);
-		lpg_clear_pbs_trigger(chan->lpg, chan->lut_mask);
 		chan->pattern_lo_idx = 0;
 		chan->pattern_hi_idx = 0;
 	}
 
 	mutex_unlock(&lpg->lock);
 
-	return 0;
+	return ret;
 }
 
 static int lpg_pattern_single_clear(struct led_classdev *cdev)

-- 
2.43.0

