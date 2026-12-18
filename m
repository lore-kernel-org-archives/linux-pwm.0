Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590097;
	b=xB7ro9kB3zs/pztvhEJ/v9rlMkENQjDTy8ad74oHHBURVnoTOG6P98xMz1UqgSVY2S/L
	 EaGu/y5RVhR8oM4DGm7S+XJgq52h2V5x37Z5LSjdoy/NxwPh9kiWeklivrIITY4YoVEvo
	 VKQLA7N0+QVeoPTswoPJiBFSwIvg4mLqtewn8TsJ+QURIruC13+eHL8OI7cmZKNWkhIwH
	 Hdf9hRGGkKKM2Z6jymS7NDBQ+cMamYDd/ydF/XosC35M8L5Ute5Lf9zpfLgX1rHswXWbD
	 coYsIoRAMq7czmtsLKvRYNx3q4/UxplrcNJ0w77o354hpYxurJ7IynYmQMXVxaz6Vyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590097;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7+lrrwK3nYumdMcpAvk7eQIkPXPnTG+VnDA0RZhR4RM=;
	b=ZG9Ov0gHSlMbHvVOFfPMBOctKFwnTV0gH8pgCWx9buYI5HHqV4BxYjKEqVB0VqmxU74H
	 bOn0oULMC6iUn3E2JLQTlkWtOlpfm0aeyYh9ihFiRm8PsSTmouGvm2ePFIOFqgmRvMgxh
	 8qY0LPo1xsDu60Jsu82Pb53dq3GVaSazCJKmO9kK2NB3aSLkLfDY6zUpK3CVqaDpxSSeI
	 7YL6lUoa8tYWoNOspOi+9YKF7UPDpKo4+AWoF47LmMaw3/opR9RIBMbRUA4d4v6QsC5Jx
	 DKBBoaWhN74rhmCZbzphtMzAGduj6ukIRaxV4pgtsMZBElAnoyZnLu7Mzfb9vzFepbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U72HmfSq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dRI505VW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DECF606A6BA
	for <linux-pwm@vger.kernel.org>; Fri, 18 Dec 2026 10:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DECF606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U72HmfSq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dRI505VW
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIA4pZp3006539
	for <linux-pwm@vger.kernel.org>; Fri, 18 Dec 2026 10:34:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7+lrrwK3nYumdMcpAvk7eQIkPXPnTG+VnDA0RZhR4RM=; b=U72HmfSqfGM96x4t
	9+oSihDBrpUruGCKxKUGFqk+tDj+xZ8Sy/JCr7MpNjg3xm1RKcY1KYuNPs8WZYt1
	6OZSi2dXAuAoohBDclFy83sX01Aix/xMSls5gMgFxYXr4sCIEOxoeKGfvI25Ds2I
	rTFvI14CIqZOh2gi5UGC1Mu7evPgsS8Kw6BkTgVBP1kA3Ni/xg2EjFGN5D+6XSnX
	QXx6cdwzzokY7dJ7lb3+qd7tpnKXKlOW4TEOP+EzvO62QApi6zHWsbYaHXe9Gvrc
	MPEBNkDp/pLlYW/2PJKy1QEirJbLW1UuGYbB0hlZgNdct+dm3fMarKAQjVCaFxe9
	aMlHJA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryg3t3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pwm@vger.kernel.org>; Fri, 18 Dec 2026 10:34:55 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-139b62317d0so5443668c88.0
        for <linux-pwm@vger.kernel.org>; Fri, 18 Dec 2026 02:34:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797590094; x=1798194894; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7+lrrwK3nYumdMcpAvk7eQIkPXPnTG+VnDA0RZhR4RM=;
        b=dRI505VWmUOdL52pnaR7lmnsM1tnwgwlbf+T4+hwaCpPtHWAL+Sgev0tJktyxCLODt
         GfZxVVwKq7YS/vSgQe7A4apdfItpz8dptzw/DIqZ13MFwvBJNCLfkpep4+w0stcKN/oh
         Urd7FRJd2olXKetCTn+mRfmz4EDJcDSCEO+HbYD45xpMovRUrkFPAYDjURItBB1yt1z1
         Lsly+m7k6DDQ/bEP75R31bxXlUeYaLhNEUImOylA9r0jdeTeF3b7h0fNRvx5OQbRXKtm
         a9zPel9ECsV4tjWF0Ds1FvKqv9626vQItha1FUyf2b5ZdHvt3wJy5RMXaithXXIUoO6I
         NuwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590094; x=1798194894;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7+lrrwK3nYumdMcpAvk7eQIkPXPnTG+VnDA0RZhR4RM=;
        b=qL6Xaho1BGqRTpKEzMFnfdAovfiF2B6pJOOXiwYQbTsix+gq9rzZm2KgF1kyOlj0Nf
         GK7JbKvcgIeQGKHiPVX2fzUpCzrQglENcsTluyT5t1xqjg0Vx/62M5oDkXpN2XavXmsW
         7yPGUF2rSv5+YYaBiUveV2vtNYeS+yqqGUifDdh3q4/fwADFjCpZx4isejMK3X5toFQz
         v0TXumm4buWGASWK85/A0dAm19yrb/wco7wcBS2BlGC4W55z17Nx154Uk+vVXqcDo8e+
         aZq2gsfjPQ3bQPneKVRZirIvPZHN0FxQEgROEuSf7scYyE2oFMKSdVEghBRJKpoU3AUE
         r/tA==
X-Forwarded-Encrypted: i=1; AL+hErF7PAfeF7mjJGAdfRwo/dWNEarYbgzrlODp3YkshAz2uHwVoyzIngSk2Ha61Sr6CP9C+Xud2/bVtPA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUVjYsnByh+fNw8jrEdcsicQ3aKtUwECEwd4tgYbDE9g8+p36S
	su1gddtIRGmgrWlCXDybZGWnmcU/ULfjUfHQpLVCPL0MjHrSLGnd0EO4NzmZEQK6EHftAbBPJBx
	N0qgohr3EMAlV3x7c5XJJ2fCuRTY4ZkW+N7esRQPuFlESpLIAAVpKuPiUiFD7GAu8qFa9rI8yE4
	aF
X-Gm-Gg: AZFdTZcekkrZUPaUbX9gIkuFavwBTsS8kRfhmvC5qq4tblArkefVFKBbcpcghphmniD
	sncehnLXZjlZ+auDCMxyKHwataLLj6Q9aFFUBW970pImzWSMNa3DYOgQsaPjm9g0RkHXcdvzG+5
	gzdPPVdYVvaDNApXIincLrOEGEiZ6sQtvePpb+8PqzfHDYDAxYI0Pdp46HpH9qT0X5gsJmY6GaV
	8qQt8oCQN8z9mszF7BwceoKDM+v4eM6HeXql5rz61hO2eXNbgnL8DiopKZnYM61b81rPRlDYdhk
	92ogwonOtpisDWfK4PpkJ1kJJvNnppsGoAV+DouH28gWs1rKxFes6n0pMGlp2HTr5/vuuk9Gvo1
	LQ9DdUCXnyOYHR4wppC3Ujj6gtBsKf1pDQQ1gpy2i/MFqyCfIbNtHYdkfgJP7x30/T/HvUjUgBo
	DjUUgEjEg4fs9UbSxgaxDnbelc0RxQOvfM1WGP
X-Received: by 2002:a05:701a:cbd4:20b0:1b6:19f9:2320 with SMTP id a92af1059eb24-1bc0a21efdamr5278595c88.10.1797590093883;
        Fri, 18 Dec 2026 02:34:53 -0800 (PST)
X-Received: by 2002:a05:701a:cbd4:20b0:1b6:19f9:2320 with SMTP id a92af1059eb24-1bc0a21efdamr5278551c88.10.1797590093231;
        Fri, 18 Dec 2026 02:34:53 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bee8bfe156sm3687407c88.10.2026.12.18.02.34.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:34:52 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 02:34:48 -0800
Subject: [PATCH v5 3/3] leds: rgb: leds-qcom-lpg: Fix LED color balancing
 in HW pattern mode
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
Message-Id: <20261218-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v5-3-ece4e9005d76@oss.qualcomm.com>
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
        linux-doc@vger.kernel.org, Fenglin Wu <fenglin.wu@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797590088; l=22142;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=hb7/AKF0EYRzFiV+7awmcG2IdKb2oHUhOwJJRJN+v2U=;
 b=ADS23e/fP5YJT7M+735Ft+yB4VfL/l547JSKm3zVUsJRgopy7HfXkulZAFZj2UBYqtFMxY6UV
 y6YkalOtJhLCyFg8P1HZfI4InU1clsVPioajm98mZXyPK2RgGrtBo5J
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-GUID: _g1qpvm75t1CmzqjRrQttzW9OSmW8jsS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX5uZ/ICIZWakL
 6h/qduHE9K6zqrFQAZ35i5XnpdNg4Lo8ZyboCoGNaEqxld1Rh0PNqO7NgXcpsjSFPK5nu4nJWaa
 DG2rrZ8dA88BemG6To+uhMohdJLM63XMablJRn4IxjSp4Dd+09nx9176TOWmNv9L5e75+5H4EJz
 ncR3s8N3dBzRd0bbqeG1KurS/N69gBukqB+BDDuyR253Emm+2p3Ga8G3P357V13j3eYF+4U683t
 S8xS1dvajPg+ZtD5Ls4keAnygoiYDMbk14z8SdBeVUM3/Xx6nl4n4fa3vfDJc7tkpjL8k4WH4VZ
 TqMYhq48iN0mFJl57VJY1UiNTvfa99M3YpQTSGk/CeCJa50tacr8gGvs6jbyFeqjOL1ZfdiIAeU
 GkluZSbUWzdyJkVEEZbcfbDGQck0V8BnKyZDQ9+qRkL79ck9uhuSIDq0XF68wqKF8VcTZnQrxwJ
 3tQxKDwXfHUF4yD7qcg==
X-Proofpoint-ORIG-GUID: _g1qpvm75t1CmzqjRrQttzW9OSmW8jsS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfXx36w4B3pBYU+
 Od+0xwpaUBzgl2ptOvCTy3yPTUzh8ABqf9v5riI2ORFfBLXzyVXhvPReHhgp4f5pc2ZQcHVBCGf
 YUtBPeQsbuZ5WSXKWwm/4HpUfE3xV9A=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b250c4f cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Io4XL-xShgZqACXwa3cA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180041

lpg_pattern_set() programs one unscaled LUT and assigns it to
every LPG channel. RGB and multicolor LEDs therefore replay identical
brightness values regardless of multi_intensity, making the output
white-balanced rather than preserving the requested color.

Fix this by normalizing the requested pattern once, scaling its
brightness values by each sub-LED's calculated brightness (derived from
the global brightness and multi_intensity), and allocating and
programming a separate LUT range for every sub-LED with non-zero
brightness. Check that the LUT has enough room for all of them before
touching the running pattern, stop the channels before replacing or
releasing their LUTs, and release all per-channel allocations if an
update fails. If the global brightness is 0 when hw_pattern is written,
the pattern starts at full brightness and the global brightness is set to
its maximum value, as for single-color LEDs, so that a later
multi_intensity update keeps the pattern running. Writing a brightness of
0 turns the LED off.

Scaling the pattern per channel means that it has to be refreshed when
the scaling inputs change. A pattern that is scaled only when it is
installed would leave already-enabled channels with stale LUT values
after brightness or multi_intensity is updated, and a channel whose
calculated brightness was zero at that time has no LUT and would fall
back to static PWM when its brightness becomes non-zero later.

Handle this by caching the normalized, unscaled pattern and repeat
state. On each multicolor brightness callback, stop the running pattern,
release its per-channel LUTs, rebuild them from the current calculated
sub-LED brightness, and restart the active channels. Clear the cached
pattern when it is removed or can no longer be played. This refresh
requirement was identified by OpenAI Codex when I used it to review the
original change.

The change has been tested on a Maili QRD device and confirmed that the
HW pattern of a multicolor LED could be scaled and refreshed correctly
whenever hw_pattern, brightness, multi_intensity were updated.

Fixes: 24e2d05d1b68 ("leds: Add driver for Qualcomm LPG")
Fixes: 6ab1f766a80a ("leds: rgb: leds-qcom-lpg: Add support for PPG through single SDAM")
Fixes: 5e9ff626861a ("leds: rgb: leds-qcom-lpg: Include support for PPG with dedicated LUT SDAM")
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 Documentation/leds/leds-qcom-lpg.rst |   9 +
 drivers/leds/rgb/leds-qcom-lpg.c     | 416 +++++++++++++++++++++++++++++------
 2 files changed, 359 insertions(+), 66 deletions(-)

diff --git a/Documentation/leds/leds-qcom-lpg.rst b/Documentation/leds/leds-qcom-lpg.rst
index d6a76c38c581..1b1209ea3572 100644
--- a/Documentation/leds/leds-qcom-lpg.rst
+++ b/Documentation/leds/leds-qcom-lpg.rst
@@ -39,6 +39,15 @@ described below). As the LPG hardware is not able to perform the linear
 transitions expected by the leds-trigger-pattern format, each entry in the
 pattern must be followed a zero-length entry of the same brightness.
 
+For multicolor LEDs, each pattern brightness value is scaled by the component
+brightness calculated from the global ``brightness`` and ``multi_intensity``
+values. If the global ``brightness`` is zero when ``hw_pattern`` is written,
+the pattern starts at full brightness (scaled by ``multi_intensity``), as for
+single-color LEDs, and ``brightness`` is set to its maximum value. A component
+whose calculated brightness is zero does not have a LUT range allocated.
+Changing either value while a hardware pattern is active rebuilds the
+per-component LUT ranges.
+
 Simple pattern::
 
     "255 500 255 0 0 500 0 0"
diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 9cfac8c1a120..b0058c610cc4 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -149,11 +149,33 @@ struct lpg_channel {
 	unsigned int pattern_hi_idx;
 };
 
+/**
+ * struct lpg_pattern - The LPG pattern normalized from the LED pattern
+ * @data:	The pattern data array
+ * @len:	number of entries to write to the LUT
+ * @delta_t:	common step duration in ms
+ * @lo_pause:	low-pause duration in ms
+ * @hi_pause:	high-pause duration in ms
+ * @ping_pong:	true if the pattern support reverse
+ */
+struct lpg_pattern {
+	struct led_pattern *data;
+	unsigned int len;
+	unsigned int delta_t;
+	unsigned int lo_pause;
+	unsigned int hi_pause;
+	bool ping_pong;
+};
+
 /**
  * struct lpg_led - logical LED object
  * @lpg:		lpg context reference
  * @cdev:		LED class device
  * @mcdev:		Multicolor LED class device
+ * @pattern:		unscaled active multicolor pattern; zero length when inactive
+ * @scaled_pattern:	scratch buffer for per-channel LUT updates
+ * @saved_brightness:	scratch buffer to restore sub-LED brightness on failure
+ * @pattern_oneshot:	whether the cached pattern is played only once
  * @channels:		list of channels associated with the LED
  * @num_channels:	number of @channels
  */
@@ -162,6 +184,10 @@ struct lpg_led {
 
 	struct led_classdev cdev;
 	struct led_classdev_mc mcdev;
+	struct lpg_pattern pattern;
+	struct led_pattern *scaled_pattern;
+	unsigned int *saved_brightness;
+	bool pattern_oneshot;
 
 	unsigned int num_channels;
 	struct lpg_channel *channels[] __counted_by(num_channels);
@@ -177,6 +203,7 @@ struct lpg_led {
  * @lut_base:	base address of the LUT block (optional)
  * @lut_size:	number of entries in the LUT block
  * @lut_bitmap:	allocation bitmap for LUT entries
+ * @lut_bitmap_tmp: scratch bitmap for LUT allocation preflight
  * @pbs_dev:	PBS device
  * @lpg_chan_sdam:	LPG SDAM peripheral device
  * @lut_sdam:	LUT SDAM peripheral device
@@ -201,6 +228,7 @@ struct lpg {
 	u32 lut_base;
 	u32 lut_size;
 	unsigned long *lut_bitmap;
+	unsigned long *lut_bitmap_tmp;
 
 	struct pbs_dev *pbs_dev;
 	struct nvmem_device *lpg_chan_sdam;
@@ -393,15 +421,18 @@ static int lpg_lut_store(struct lpg *lpg, struct led_pattern *pattern,
 	return 0;
 }
 
-static void lpg_lut_free(struct lpg *lpg, unsigned int lo_idx, unsigned int hi_idx)
+static void lpg_lut_free(struct lpg_channel *chan)
 {
+	struct lpg *lpg = chan->lpg;
 	int len;
 
-	len = hi_idx - lo_idx + 1;
-	if (len == 1)
-		return;
+	if (chan->pattern_lo_idx != chan->pattern_hi_idx) {
+		len = chan->pattern_hi_idx - chan->pattern_lo_idx + 1;
+		bitmap_clear(lpg->lut_bitmap, chan->pattern_lo_idx, len);
+	}
 
-	bitmap_clear(lpg->lut_bitmap, lo_idx, len);
+	chan->pattern_lo_idx = 0;
+	chan->pattern_hi_idx = 0;
 }
 
 static int lpg_lut_sync(struct lpg *lpg, unsigned int mask)
@@ -870,18 +901,181 @@ static int lpg_brightness_single_set(struct led_classdev *cdev,
 	return 0;
 }
 
+static int lpg_pattern_mc_preflight(struct lpg_led *led, unsigned int len,
+				    unsigned int active_mask)
+{
+	struct lpg *lpg = led->lpg;
+	struct lpg_channel *chan;
+	unsigned int idx;
+	unsigned int i;
+	int range;
+
+	lockdep_assert_held(&lpg->lock);
+
+	bitmap_copy(lpg->lut_bitmap_tmp, lpg->lut_bitmap, lpg->lut_size);
+
+	for (i = 0; i < led->num_channels; i++) {
+		chan = led->channels[i];
+		if (chan->pattern_lo_idx == chan->pattern_hi_idx)
+			continue;
+
+		range = chan->pattern_hi_idx - chan->pattern_lo_idx + 1;
+		bitmap_clear(lpg->lut_bitmap_tmp, chan->pattern_lo_idx, range);
+	}
+
+	for (i = 0; i < led->num_channels; i++) {
+		if (!(active_mask & BIT(i)))
+			continue;
+
+		idx = bitmap_find_next_zero_area(lpg->lut_bitmap_tmp, lpg->lut_size,
+						 0, len, 0);
+		if (idx >= lpg->lut_size)
+			return lpg->lut_base ? -ENOMEM : -ENOSPC;
+
+		bitmap_set(lpg->lut_bitmap_tmp, idx, len);
+	}
+
+	return 0;
+}
+
+static int lpg_pattern_stop(struct lpg_led *led)
+{
+	struct lpg *lpg = led->lpg;
+	struct lpg_channel *chan;
+	unsigned int triled_mask = 0;
+	unsigned int i;
+	int ret;
+
+	lockdep_assert_held(&lpg->lock);
+
+	for (i = 0; i < led->num_channels; i++)
+		triled_mask |= led->channels[i]->triled_mask;
+	ret = triled_set(lpg, triled_mask, 0);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < led->num_channels; i++) {
+		chan = led->channels[i];
+		ret = lpg_sdam_configure_triggers(chan, 0);
+		if (ret < 0)
+			return ret;
+		ret = regmap_update_bits(lpg->map, chan->base + PWM_ENABLE_CONTROL_REG,
+					 LPG_ENABLE_CONTROL_OUTPUT |
+					 LPG_ENABLE_CONTROL_RAMP_GEN, 0);
+		if (ret)
+			return ret;
+		ret = lpg_clear_pbs_trigger(lpg, chan->lut_mask);
+		if (ret)
+			return ret;
+
+		chan->enabled = false;
+		chan->ramp_enabled = false;
+	}
+
+	return 0;
+}
+
+static int lpg_pattern_mc_update(struct lpg_led *led)
+{
+	struct led_classdev_mc *mc = &led->mcdev;
+	struct led_classdev *cdev = &mc->led_cdev;
+	struct lpg_pattern *pattern = &led->pattern;
+	struct led_pattern *scaled = led->scaled_pattern;
+	struct lpg *lpg = led->lpg;
+	struct lpg_channel *chan;
+	unsigned int lo_idx, hi_idx;
+	unsigned int i, j;
+	int ret;
+
+	lockdep_assert_held(&lpg->lock);
+
+	/* Release the LUT space even if stopping the pattern fails */
+	ret = lpg_pattern_stop(led);
+
+	for (i = 0; i < led->num_channels; i++)
+		lpg_lut_free(led->channels[i]);
+
+	if (ret)
+		return ret;
+
+	for (i = 0; i < led->num_channels; i++) {
+		chan = led->channels[i];
+
+		/* Ignore pattern config for 0 brightness channel */
+		if (!mc->subled_info[i].brightness)
+			continue;
+
+		/* Rebuild the pattern based on component brightness. */
+		for (j = 0; j < pattern->len; j++) {
+			scaled[j].brightness =
+				DIV_ROUND_CLOSEST((u32)pattern->data[j].brightness *
+						  mc->subled_info[i].brightness,
+						  cdev->max_brightness);
+			scaled[j].delta_t = pattern->data[j].delta_t;
+		}
+
+		if (lpg->lut_base)
+			ret = lpg_lut_store(lpg, scaled, pattern->len, &lo_idx, &hi_idx);
+		else
+			ret = lpg_lut_store_sdam(lpg, scaled, pattern->len, &lo_idx, &hi_idx);
+		if (ret)
+			goto out_free;
+
+		chan->ramp_tick_ms = pattern->delta_t;
+		chan->ramp_ping_pong = pattern->ping_pong;
+		chan->ramp_oneshot = led->pattern_oneshot;
+		chan->ramp_lo_pause_ms = pattern->lo_pause;
+		chan->ramp_hi_pause_ms = pattern->hi_pause;
+		chan->pattern_lo_idx = lo_idx;
+		chan->pattern_hi_idx = hi_idx;
+	}
+
+	return 0;
+
+out_free:
+	for (i = 0; i < led->num_channels; i++)
+		lpg_lut_free(led->channels[i]);
+	return ret;
+}
+
 static int lpg_brightness_mc_set(struct led_classdev *cdev,
 				 enum led_brightness value)
 {
 	struct led_classdev_mc *mc = lcdev_to_mccdev(cdev);
 	struct lpg_led *led = container_of(mc, struct lpg_led, mcdev);
+	unsigned int active_mask = 0;
+	unsigned int i;
+	int ret;
 
-	mutex_lock(&led->lpg->lock);
+	guard(mutex)(&led->lpg->lock);
+
+	if (led->pattern.len)
+		for (i = 0; i < mc->num_colors; i++)
+			led->saved_brightness[i] = mc->subled_info[i].brightness;
 
 	led_mc_calc_color_components(mc, value);
-	lpg_brightness_set(led, cdev, mc->subled_info);
+	if (led->pattern.len) {
+		for (i = 0; i < mc->num_colors; i++)
+			if (mc->subled_info[i].brightness)
+				active_mask |= BIT(i);
+
+		/* Check LUT space before touching the running pattern */
+		ret = lpg_pattern_mc_preflight(led, led->pattern.len, active_mask);
+		if (ret) {
+			for (i = 0; i < mc->num_colors; i++)
+				mc->subled_info[i].brightness = led->saved_brightness[i];
+			return ret;
+		}
 
-	mutex_unlock(&led->lpg->lock);
+		/* The pattern may be stopped already if this fails, drop the cache */
+		ret = lpg_pattern_mc_update(led);
+		if (ret) {
+			led->pattern.len = 0;
+			return ret;
+		}
+	}
+
+	lpg_brightness_set(led, cdev, mc->subled_info);
 
 	return 0;
 }
@@ -960,23 +1154,16 @@ static int lpg_blink_mc_set(struct led_classdev *cdev,
 	return ret;
 }
 
-static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
-			   u32 len, int repeat)
+static int lpg_prepare_pattern(struct lpg *lpg,
+			       struct led_pattern *led_pattern, u32 len,
+			       int repeat, struct lpg_pattern *prep)
 {
-	struct lpg_channel *chan;
-	struct lpg *lpg = led->lpg;
-	struct led_pattern *pattern;
 	unsigned int brightness_a;
 	unsigned int brightness_b;
-	unsigned int hi_pause = 0;
-	unsigned int lo_pause = 0;
 	unsigned int actual_len;
 	unsigned int delta_t;
-	unsigned int lo_idx;
-	unsigned int hi_idx;
 	unsigned int i;
 	bool ping_pong = true;
-	int ret = -EINVAL;
 
 	/* Hardware only support oneshot or indefinite loops */
 	if (repeat != -1 && repeat != 1)
@@ -996,15 +1183,16 @@ static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
 	if (len % 2)
 		return -EINVAL;
 
-	pattern = kzalloc_objs(*pattern, len / 2);
+	struct led_pattern *pattern __free(kfree) = kzalloc_objs(*pattern, len / 2);
+
 	if (!pattern)
 		return -ENOMEM;
 
 	for (i = 0; i < len; i += 2) {
 		if (led_pattern[i].brightness != led_pattern[i + 1].brightness)
-			goto out_free_pattern;
+			return -EINVAL;
 		if (led_pattern[i + 1].delta_t != 0)
-			goto out_free_pattern;
+			return -EINVAL;
 
 		pattern[i / 2].brightness = led_pattern[i].brightness;
 		pattern[i / 2].delta_t = led_pattern[i].delta_t;
@@ -1017,7 +1205,7 @@ static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
 	 * through the entire LUT, so prohibit this.
 	 */
 	if (len < 2)
-		goto out_free_pattern;
+		return -EINVAL;
 
 	/*
 	 * The LPG plays patterns with at a fixed pace, a "low pause" can be
@@ -1079,13 +1267,13 @@ static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
 			 * specify hi pause. Reject other variations.
 			 */
 			if (i != actual_len - 1)
-				goto out_free_pattern;
+				return -EINVAL;
 		}
 	}
 
 	/* LPG_RAMP_DURATION_REG is a 9bit */
 	if (delta_t >= BIT(9))
-		goto out_free_pattern;
+		return -EINVAL;
 
 	/*
 	 * Find "low pause" and "high pause" in the pattern in the LUT case.
@@ -1093,43 +1281,64 @@ static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
 	 * duration of all steps.
 	 */
 	if (lpg->lut_base || lpg->lut_sdam) {
-		lo_pause = pattern[0].delta_t;
-		hi_pause = pattern[actual_len - 1].delta_t;
+		prep->lo_pause = pattern[0].delta_t;
+		prep->hi_pause = pattern[actual_len - 1].delta_t;
 	} else {
 		if (delta_t != pattern[0].delta_t || delta_t != pattern[actual_len - 1].delta_t)
-			goto out_free_pattern;
+			return -EINVAL;
+		prep->lo_pause = 0;
+		prep->hi_pause = 0;
 	}
 
+	prep->data = no_free_ptr(pattern);
+	prep->len = actual_len;
+	prep->delta_t = delta_t;
+	prep->ping_pong = ping_pong;
 
-	mutex_lock(&lpg->lock);
+	return 0;
+}
+
+static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
+			   u32 len, int repeat)
+{
+	struct lpg_channel *chan;
+	struct lpg *lpg = led->lpg;
+	struct lpg_pattern pattern;
+	unsigned int lo_idx;
+	unsigned int hi_idx;
+	unsigned int i;
+	int ret;
+
+	ret = lpg_prepare_pattern(lpg, led_pattern, len, repeat, &pattern);
+	if (ret)
+		return ret;
+
+	struct led_pattern *prep_data __free(kfree) = pattern.data;
+
+	guard(mutex)(&lpg->lock);
 
 	if (lpg->lut_base)
-		ret = lpg_lut_store(lpg, pattern, actual_len, &lo_idx, &hi_idx);
+		ret = lpg_lut_store(lpg, prep_data, pattern.len, &lo_idx, &hi_idx);
 	else
-		ret = lpg_lut_store_sdam(lpg, pattern, actual_len, &lo_idx, &hi_idx);
+		ret = lpg_lut_store_sdam(lpg, prep_data, pattern.len, &lo_idx, &hi_idx);
 
-	if (ret < 0)
-		goto out_unlock;
+	if (ret)
+		return ret;
 
 	for (i = 0; i < led->num_channels; i++) {
 		chan = led->channels[i];
 
-		chan->ramp_tick_ms = delta_t;
-		chan->ramp_ping_pong = ping_pong;
+		chan->ramp_tick_ms = pattern.delta_t;
+		chan->ramp_ping_pong = pattern.ping_pong;
 		chan->ramp_oneshot = repeat != -1;
 
-		chan->ramp_lo_pause_ms = lo_pause;
-		chan->ramp_hi_pause_ms = hi_pause;
+		chan->ramp_lo_pause_ms = pattern.lo_pause;
+		chan->ramp_hi_pause_ms = pattern.hi_pause;
 
 		chan->pattern_lo_idx = lo_idx;
 		chan->pattern_hi_idx = hi_idx;
 	}
 
-out_unlock:
-	mutex_unlock(&lpg->lock);
-out_free_pattern:
-	kfree(pattern);
-
 	return ret;
 }
 
@@ -1150,57 +1359,112 @@ static int lpg_pattern_single_set(struct led_classdev *cdev,
 }
 
 static int lpg_pattern_mc_set(struct led_classdev *cdev,
-			      struct led_pattern *pattern, u32 len,
+			      struct led_pattern *led_pattern, u32 len,
 			      int repeat)
 {
 	struct led_classdev_mc *mc = lcdev_to_mccdev(cdev);
 	struct lpg_led *led = container_of(mc, struct lpg_led, mcdev);
-	unsigned int triled_mask = 0;
-	int ret, i;
+	struct lpg *lpg = led->lpg;
+	struct lpg_pattern pattern;
+	unsigned int active_mask = 0;
+	unsigned int old_brightness;
+	unsigned int i;
+	int ret;
+
+	ret = lpg_prepare_pattern(lpg, led_pattern, len, repeat, &pattern);
+	if (ret)
+		return ret;
+
+	struct led_pattern *prep_data __free(kfree) = pattern.data;
+
+	if (pattern.len > lpg->lut_size)
+		return -EINVAL;
+
+	guard(mutex)(&lpg->lock);
 
+	/*
+	 * Check LUT space before replacing the cached pattern, so that a
+	 * failure leaves the running pattern and its cached state intact, and
+	 * recalculate subled_info[i].brightness from the global brightness, so
+	 * that it doesn't use stale values from the deferred set_brightness work.
+	 *
+	 * Start the pattern at full brightness if the global brightness is 0,
+	 * and report it, so that a later brightness or multi_intensity update
+	 * keeps the pattern running and a brightness of 0 turns the LED off.
+	 */
+	for (i = 0; i < mc->num_colors; i++)
+		led->saved_brightness[i] = mc->subled_info[i].brightness;
+
+	old_brightness = cdev->brightness;
+	if (!cdev->brightness)
+		cdev->brightness = cdev->max_brightness;
+
+	led_mc_calc_color_components(mc, cdev->brightness);
 	for (i = 0; i < led->num_channels; i++)
-		triled_mask |= led->channels[i]->triled_mask;
-	triled_set(led->lpg, triled_mask, 0);
+		if (mc->subled_info[i].brightness)
+			active_mask |= BIT(i);
+
+	ret = lpg_pattern_mc_preflight(led, pattern.len, active_mask);
+	if (ret) {
+		/* Keep the brightness of the pattern that is still running */
+		cdev->brightness = old_brightness;
+		for (i = 0; i < mc->num_colors; i++)
+			mc->subled_info[i].brightness = led->saved_brightness[i];
+		return ret;
+	}
 
-	ret = lpg_pattern_set(led, pattern, len, repeat);
-	if (ret < 0)
+	memcpy(led->pattern.data, prep_data, pattern.len * sizeof(*prep_data));
+	pattern.data = led->pattern.data;
+	led->pattern = pattern;
+	led->pattern_oneshot = repeat != -1;
+
+	/*
+	 * The hardware may already have been stopped if the update fails now,
+	 * so don't keep a cached pattern that is no longer being played.
+	 */
+	ret = lpg_pattern_mc_update(led);
+	if (ret) {
+		led->pattern.len = 0;
 		return ret;
+	}
 
-	led_mc_calc_color_components(mc, LED_FULL);
 	lpg_brightness_set(led, cdev, mc->subled_info);
 
 	return 0;
 }
 
-static int lpg_pattern_clear(struct lpg_led *led)
+static int lpg_pattern_clear(struct lpg_led *led, bool stop)
 {
-	struct lpg_channel *chan;
 	struct lpg *lpg = led->lpg;
-	int i;
-
-	mutex_lock(&lpg->lock);
+	struct lpg_channel *chan;
+	unsigned int i;
+	int ret = 0;
 
-	chan = led->channels[0];
-	lpg_lut_free(lpg, chan->pattern_lo_idx, chan->pattern_hi_idx);
+	guard(mutex)(&lpg->lock);
 
-	for (i = 0; i < led->num_channels; i++) {
-		chan = led->channels[i];
-		lpg_sdam_configure_triggers(chan, 0);
-		lpg_clear_pbs_trigger(chan->lpg, chan->lut_mask);
-		chan->pattern_lo_idx = 0;
-		chan->pattern_hi_idx = 0;
+	/* Free the LUT space even if stopping the pattern failed. */
+	if (stop) {
+		ret = lpg_pattern_stop(led);
+	} else {
+		for (i = 0; i < led->num_channels; i++) {
+			chan = led->channels[i];
+			lpg_sdam_configure_triggers(chan, 0);
+			lpg_clear_pbs_trigger(lpg, chan->lut_mask);
+		}
 	}
 
-	mutex_unlock(&lpg->lock);
+	for (i = 0; i < led->num_channels; i++)
+		lpg_lut_free(led->channels[i]);
+	led->pattern.len = 0;
 
-	return 0;
+	return ret;
 }
 
 static int lpg_pattern_single_clear(struct led_classdev *cdev)
 {
 	struct lpg_led *led = container_of(cdev, struct lpg_led, cdev);
 
-	return lpg_pattern_clear(led);
+	return lpg_pattern_clear(led, false);
 }
 
 static int lpg_pattern_mc_clear(struct led_classdev *cdev)
@@ -1208,7 +1472,7 @@ static int lpg_pattern_mc_clear(struct led_classdev *cdev)
 	struct led_classdev_mc *mc = lcdev_to_mccdev(cdev);
 	struct lpg_led *led = container_of(mc, struct lpg_led, mcdev);
 
-	return lpg_pattern_clear(led);
+	return lpg_pattern_clear(led, true);
 }
 
 static inline struct lpg *lpg_pwm_from_chip(struct pwm_chip *chip)
@@ -1432,6 +1696,23 @@ static int lpg_add_led(struct lpg *lpg, struct fwnode_handle *fw)
 
 		/* Register pattern accessors if we have a LUT block or when using PPG */
 		if (lpg->lut_base || lpg->lpg_chan_sdam) {
+			led->pattern.data = devm_kcalloc(lpg->dev, lpg->lut_size,
+							 sizeof(*led->pattern.data), GFP_KERNEL);
+			if (!led->pattern.data)
+				return -ENOMEM;
+
+			led->scaled_pattern = devm_kcalloc(lpg->dev, lpg->lut_size,
+							   sizeof(*led->scaled_pattern),
+							   GFP_KERNEL);
+			if (!led->scaled_pattern)
+				return -ENOMEM;
+
+			led->saved_brightness = devm_kcalloc(lpg->dev, led->mcdev.num_colors,
+							     sizeof(*led->saved_brightness),
+							     GFP_KERNEL);
+			if (!led->saved_brightness)
+				return -ENOMEM;
+
 			cdev->pattern_set = lpg_pattern_mc_set;
 			cdev->pattern_clear = lpg_pattern_mc_clear;
 		}
@@ -1548,6 +1829,9 @@ static int lpg_init_lut(struct lpg *lpg)
 	lpg->lut_bitmap = devm_bitmap_zalloc(lpg->dev, lpg->lut_size, GFP_KERNEL);
 	if (!lpg->lut_bitmap)
 		return -ENOMEM;
+	lpg->lut_bitmap_tmp = devm_bitmap_zalloc(lpg->dev, lpg->lut_size, GFP_KERNEL);
+	if (!lpg->lut_bitmap_tmp)
+		return -ENOMEM;
 
 	return 0;
 }

-- 
2.43.0

