Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185336;
	b=EpPE5ENx9Bl40xnpsJG+77wb7xR7ZQuCLqoK5UfSZ7z3cYUUkvbSNQ5im8I2nvhQrJEK
	 a+5nwr/76fSqjYWq0CqC0guzoRNyUm1sY5bq+r14eY/2SWuNmEs4XrIESvY1SKbEohwVR
	 eoTuZvtbc6iaEMny5xX+L+Rpl1vyoemjwuMoYkBybH1FAOpFYCW4j0MluK62CkPE4l3gi
	 s4Sq1lFh0OPnmPanV8wqlwm/ULCOp6fis4DvOyA4HWjbXZAjGWK5gQ2fGPsAEOPpMiWFa
	 4WYioLX8e0n+zBFR0tGCiA6WytBS5RC+4/M0f6ObqseH6FmvAGi8EJltrYREJSpIKPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185336;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=;
	b=Dw+BEfP4WgATwQJbJ6I/79RqWrI/GLkaCFONKuxzO0E7VAiL8wKOJ7jvhz9L96jwIfOq
	 MUqBcqe/r4j2sT1iVqfRPHPnWIScAkB23AWftOo5aHNDpDvA5Yq+kciEEadrGkLjowv3W
	 q26rGorAgBKbDRya3yowuRub4snhsl3iDDvZWg5P/WINt0HvbzUi+YZ26M4vYiYX9gldM
	 JkYRgJiYZcDgsYHq0umWtBDvGs47JoTxA3edBjiJ9HzLtpQuuyzPF07X+bRBaIkfKRcbe
	 4oLyuXQBmGjhz+cV0t2cZ5zHyV38G1sAdUM1MtXxZ/Z5EyKrnflGJ5tKRAUxpwXuv/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k4+0vZRP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JThbH6BD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E399606A685
	for <linux-pwm@vger.kernel.org>; Fri, 25 Dec 2026 07:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E399606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k4+0vZRP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JThbH6BD
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP6JKEH2676567
	for <linux-pwm@vger.kernel.org>; Fri, 25 Dec 2026 07:55:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=; b=k4+0vZRPVbagrPWd
	aRQac9y/kJGKbinLZyYf66q7a9r7InqkGcs3HeKmvRs4GqtExQQRhvTI33O491vS
	aMRgxOxeuzRyh8XJS3/gYNPkJeHzgbL0cP+5v80c2n0reviGcGBAWtHg3zkjwYDh
	hmomFOODzw3neoNfb1as6trr1x2OBo2xAeho9sCcavLjK0FxuZL0SsV7mu9ncnTW
	1N2LWwgz56Q6PXjlYSKJK9SEePFwzR3+Q5yjkbSRN9Djql2fgUEL327vaJKbtxyd
	jkaL6eq4dKddSSIJpTLiK5KTSllmxxaIp9oXxYq3wNRtFIbjMaxJJ1fG+wg71L09
	yPKJIQ==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk46r6bs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pwm@vger.kernel.org>; Fri, 25 Dec 2026 07:55:35 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-139b62317d0so9223023c88.0
        for <linux-pwm@vger.kernel.org>; Thu, 24 Dec 2026 23:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798185335; x=1798790135; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=;
        b=JThbH6BDWOnp+nb5a3uRHOpb67I7FNK9P7XnvFs0Ru6v5cDQzGyNxM2GSFqEk/pC4W
         8z21ihFeVnRTWdRv+g0kQr8xsBgV1Q+99W234tiLvciyfNF0K43zt6ucw7GhItctg588
         BzgTY7RgE7xZoAbTDa/VxIZvk7NcVSj1TnACJQAgT0Ag+oY2Ar154Aoq0NwJQYDTu7Yg
         Wd0R+tSXDw9z4vh5RZIwSA3NRzBl4br/GZoJLnT0ERe6+CI7lO+cSuwXFK/8OVfVs9fR
         CBNqMNRgLtalebE/yYh1gJCqV0BUW7fVgGTVHsbrU61xn099k3IVHKPkiVd2BBHnyxh9
         QvgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798185335; x=1798790135;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=;
        b=PdYqU30q52VPbIjsVM9c7yk5LAJo7YoKh1LmJ74M9uVhgwmb6VVSnnryKNuUc/14+D
         phItL1d4sCPMkC+U0RWjIUdSl169DF8er0p4YaLIaiG8FOhYUGtoIuVQVKnj/0NjrUNM
         5/ybGFnd8pl/KWIgAH14l6HT48iZeWSJ8cY0oDhg/0KLFth2lvKi03Pthkvl1FRBtY4F
         IzSPTX6xwgDTi36gj87hqBtdlMgCoG+na+2AUemAWG2kYpNhduArpk9OfxwL7uQ+H2lP
         usydinHtfjnXiayyFXBU2UTajAfmDdKHL8KGOSvbPZh5aR72Z299XPZgQA3fitGDMH17
         IQhQ==
X-Forwarded-Encrypted: i=1; AL+hErHcnRqg0498CNxFdcXt53SDphAOGvgp1CYohM5gi8ff/pzU446oHVsr/rMc8YqcK//g3LbFYuEb4R4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGA1yNeAnR7iypM3Kvq2ZGGNaL/zN0wEipRmwhrtoPC5c7NEBzO
	mD65ueASr2X9a1Iwnbf7YQfWS+vS9SkJjQs8DPBfe2Lszr/FIB0eETSudAdQEY8Ex5n2S34YRyK
	hWA5QmSRualRpKqdCZxGCh24TOv9+nyVdo+nANo1MnHNJ4oCEqPumIForTI7QsRE=
X-Gm-Gg: AZFdTZfAEvZ3eOezU4jTUuLqrnB41DuepQ2iU+4AylhKyfBNh+I1k7IRpLBjy3ioxMD
	v7RSQOh2Na78WW58CJb8e/3LdJAeOByHrxz/A67Uy8VR1KD9DP1ogvMNRrvVI6U9kIGHTzGmDLd
	xLSPxpj1Ys1JrnQ4FNLzAWQF51IXbthUwKow88Q7sgX+Z89g6vAWFyUPMO83CCFYtcnID9w0vlT
	qgZhe0mH3ZK8DHf0ThWDsfwUraoNvXm0MbotWzrE817ZDvIIpWOJrBc80xWQNZEOczx5a0/RLOB
	PMnstE+dKjYRwtZJ/UuRHgmnich5Ztp2kLW3iMwY6ith0vChVyb84YJLxasOVtHIYKV2BzMWZq9
	ZAksX//qjzCtytNj53tdR/szOTRO3SwbsddVwGBAfDOM94bHCMEsjyGrBMYoBNQYFgJ6wTOSeLU
	34AS54+SeEIQj8n/7F7IXT74SUvOcx5C3B0Ebz
X-Received: by 2002:a05:701b:465f:20b0:1ba:97e5:8d82 with SMTP id a92af1059eb24-1c9b96c8de0mr11061473c88.32.1798185334859;
        Thu, 24 Dec 2026 23:55:34 -0800 (PST)
X-Received: by 2002:a05:701b:465f:20b0:1ba:97e5:8d82 with SMTP id a92af1059eb24-1c9b96c8de0mr11061448c88.32.1798185334363;
        Thu, 24 Dec 2026 23:55:34 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm56529640c88.6.2026.12.24.23.55.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:55:34 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 23:55:27 -0800
Subject: [PATCH v6 2/4] leds: rgb: leds-qcom-lpg: Add mutex lock in
 lpg_pwm_get_state()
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
Message-Id: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-2-04ebfb794771@oss.qualcomm.com>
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
        linux-doc@vger.kernel.org, Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798185330; l=873;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=O+nMddb/NhOCBBbKQFUZVuMXNSY6SJLOeOy4bnhXYZk=;
 b=qoOS5peL2KJqdMQZ9ZFQBJfwxfLKEk3iLr6Y0iHkAVeLB5s/xmAlPVz7Ou58NVTtlNAoQcKb9
 56vfGN+KOkdBOvpsJ/jbf0NsjCXQyXlgY4OmvLzCgQwU242jaS56pRz
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzMSBTYWx0ZWRfX/6BZCTJWL1Ls
 TsP02dLjObKKB4RkEHOdf4ra3EyCc8YybPwsgQMoVQ348b5FtOG9W9hlAsusBM9kFyE3Q1/gsWO
 oGLMrtU6hr7fOANDU4fCuuzPiVflfqU=
X-Authority-Analysis: v=2.4 cv=Urf2pOwB c=1 sm=1 tr=0 ts=6b2e2177 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=_SGh9dyU8YcHfL2lJxYA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-GUID: TeGVHzOQllp32ANZueLkC9AB-ZE8RXVU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzMSBTYWx0ZWRfX6a4q71+pQI1d
 w3NC88BvmBh+HChKqiaxq0LiC0aMpqW2pSKAqnISOrkL9phPy8/4pI5GsahXpQWkdo/zFd8h/ow
 +cRvJUVwxSp8Mdk7uqR0K/Xwr3ZDC6QLKqn+lf+tZSD1lJ0J4WMQ4DDfY3ujXEm0J+Sxy16NcI8
 0wBotzCXAklaBCboFplkpDvBLuk+n45V92A6F6sFS5llH/GgSZ720Kpb7cM0Em9h0TioNWTqKab
 nk4J1X78zGLksm9EbcX2Qy9JgMQRxOw6mSYKf3XYXk8IuUFfLlTgGyqjy/7SEvhFnvQxSPsKn0S
 EH4qUHsrf0s2vlABZptupIGzLKae3rbBBw5GFAMKD9vt3iL5MUVVjwQl4Yrkx/bDG7FP4lpf2jj
 bqicWvyTD+NU26wjtVweEHYV77TLt7wnyQKwPB6Q6zlkcqk1TTGFIZI5VVsGbdRjasb/h53HwG7
 THCtnEXFnnLz6krzudA==
X-Proofpoint-ORIG-GUID: TeGVHzOQllp32ANZueLkC9AB-ZE8RXVU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 bulkscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612250031

Guard mutex lock at the top of lpg_pwm_get_state(), to make the
register read atomic against the register write in LED callbacks.

Fixes: 24e2d05d1b68 ("leds: Add driver for Qualcomm LPG")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/leds/rgb/leds-qcom-lpg.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 653391c6f893..9cfac8c1a120 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -1273,6 +1273,8 @@ static int lpg_pwm_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
 	u16 pwm_value;
 	int ret;
 
+	guard(mutex)(&lpg->lock);
+
 	ret = regmap_read(lpg->map, chan->base + LPG_SIZE_CLK_REG, &val);
 	if (ret)
 		return ret;

-- 
2.43.0

