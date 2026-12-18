Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590095;
	b=X67h7IK1Rn0lSiPFQYbqxP+8aRnwgTuvBO1EGgRJSH0DuvLsqgj8Sdo2k/F3TtJPoiI1
	 TjUHUwIwJdhwjCIin5BNGM6XvfSrLJn8zyNJJaKt7kOpBY7oOoP6ThLMcbiPA9zayAHOm
	 pVA4OYqYj3q4BIDrMNtvoJlblVrTZs0wKvhAWVHA3p2lrHDir8Ux1EJf8HXyFjJELt2Fi
	 weozSxd1k3+qBJlJImuWe1g7bJkgkSeVmA2LnnmDYBirQ1moSMVcBbFOKxKyG7AD+hHsR
	 Qg/AEIyu1Fyl+AuROD7t7mxrIWYH/nFE1gUxdwBUE3AHslA2CioefN6DgXwyUqp1XGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590095;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=;
	b=wAgoJM65ouhpiIjuDAXb7h+FWqH+rgP86gSWA7Lt4c7hmdiiAb/CtLR79VzkjBXAvSm5
	 Uj/xjwCvFn8U+c2/iL+RqVWeceWlkdnd+3EQMChPZ2OFoSzI/5wda0GehW9m4B0/YIZqK
	 gEyJY9OFLi1YwBRtjMCRFp7URthl0MRLMREbTh8xfZbNJrhqjFw9Tq8Fr98XX5SOUFCAI
	 LI5K0YsUXFgoZmEIyGgOj49YTqKzeaf0f1zo2mbvRQTensQEEZMqdq0gGLxCtAcKCN6If
	 k7nBCz2u6C4y/YG68nTPzXO9TgrsTufqQYddIP5D+FwYBziN9QYoI3Wbu7cl26yxUaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QjkGWwn+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZZqahhXN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D19BF606A334
	for <linux-pwm@vger.kernel.org>; Fri, 18 Dec 2026 10:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D19BF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QjkGWwn+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZZqahhXN
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QDAe2015948
	for <linux-pwm@vger.kernel.org>; Fri, 18 Dec 2026 10:34:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=; b=QjkGWwn+Lo4d0Wa2
	pfpTz29kPVFgD0YB0P42VBx3LaPajj3TmYpwApSoEQ/JTJIx/orYxjmilmdkW6ez
	f+41beEW6XxMhysQhuVwtOmeLaCPCH9j1z/DML13x2YHrqGAIsnERV9CgWzFiSeN
	Mi6v18utqHoiJtZeUksenzz4Xh82a42UgbT0Sl6YAyILljBiZu5tVQqpzK0Gfwpc
	6pXlm/xe1rjitNwHeYMdXyHdvMV4pniuLdUmxGQ/jVJRZKyfOQtXgCI69VbcUUCV
	nQ4c48cX+vpe7vAkBI2jz8PC7fggv0PDjX8ms2wiLvbG8qy5EUCoFCOJgWk97jwO
	/Bmxog==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ab7x1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pwm@vger.kernel.org>; Fri, 18 Dec 2026 10:34:53 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3425098ae4bso580356eec.0
        for <linux-pwm@vger.kernel.org>; Fri, 18 Dec 2026 02:34:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797590093; x=1798194893; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=;
        b=ZZqahhXNK6a3pC6bvtC0LlP0XUTMlrLLx+z37TRUmDhpTSkHqWnT4hbmV3gsy0PiOY
         fbw6Xgl2cym61pf69nUm2/0P8MUnRAFqEQQijwlrl5QE2ULuBI6torVeNhjh+wUrPtxD
         yTvg5jz+pzCjErupOQTrPwAnEMMaXoJTClk39VDoCJBeF9hF0ztCo5nvYveX4gXVhCae
         y3vet5FgvUh/Pa1snfKG47ChekBMdX47z5d2pcnxYX9+yf5lJJBx5npccWrUHbU7pi2n
         bYQXHBaVTSH3RRBSupvNrxthQjKK8UdAF6jQtjeK7I/ID01Os+1Sfae7Fk0yhYM1JotL
         IesA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590093; x=1798194893;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=;
        b=p+8YkY1Z+5B9kJaQwYhHW3CKVDE4mEu6SedmdIEqnsaoaiYklzo2aXxIpVyMK0BgQx
         zN4NfO3ZV5hDYX2pYSvdRuons6UJgKQd+3K5GZrxGy/vPshhCZkMk9zSU6zWiduFhx6q
         1DWlInQs+M8WffNi71jKjGM3c+oYOHda3pWFpgFG6t5ffZaF38FUiF9YjD1+u7v/RcWF
         j2P4qcpqcYiB+4oN6/7jpza+P/vdwGg25c5EzIeRl2BL0hj19CVeY7K+DYM86z1PZ6ma
         YrQSAHKZZGkUi34U71QgbNxD7i3h9HKEnXso5Ck3BeN4jNN4z958h7JXtBnYgiiqNRmk
         lxEg==
X-Forwarded-Encrypted: i=1; AL+hErF/Egq1mQpNPJaEBy9iAPgm2ToStUn9CJFvnx2CK6llZas36n/5txFvhaS8DHlE5c9leZPY2t0VhCE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEC/G466PXqAMAWg4DFwm1Xz70bb8MFDSlJugvPS4bFan/b4MAL
	nGCYaPRq/gz26s+RWApTxx7huBaDtV8W1euzjMC8zK/RAJSnBb6cnL7yWOWKS0K2XXFmBJr4IRT
	pGS0JwqUmvF3QW0I5KQFvRJOkFpoJ7q7HPG7CjrthlkhuDXvhUAJZQYQdq+LqvlYqUfPWG/aglq
	Zo
X-Gm-Gg: AZFdTZfUZnhzlGVq45rBLUL11m+z55DiEEZsXLtH4Lb1HOgomeULT+nhulhTl78iMU5
	92Tn0+j1Ep49hWHAkMhm7KaeyITO44NkvrfDmIQDqrImEpu43mc3xyw7MQsubVAPO9AmGBTGSpt
	k5le4oUXifJPBt8HUHWTqi22Wn2P3QdBNtTKdjpJD/FYreYz6d8Fa1MY4bSBp6PGRj9QMNGW31V
	dGk4UmyVhma9GTi2o5P8O/s5mOLKld/apvh3TJjoTufWP+/huMjv8ZD34kfn6pmZCen9EWmnpRA
	IYD0QyUHs9Z3Gq5BuWu42niF276XBmBUd9B1x9XZtpOooBgaMuWZ9wcOpjg9ppsEDP64WAvuJ30
	t2EC/udNwmslW6oke0lwBk7pRMK0p7QKo1dpR5Sn2ilqfIQ/bBRt335PU0F7YgRcGc/iKYduT1A
	bCJqR6em7MSmRkLg0VpSIcrWdoxETUdJnQC0Ej
X-Received: by 2002:a05:701b:450c:20b0:1b5:d170:6393 with SMTP id a92af1059eb24-1bc0948efbbmr4401442c88.6.1797590092649;
        Fri, 18 Dec 2026 02:34:52 -0800 (PST)
X-Received: by 2002:a05:701b:450c:20b0:1b5:d170:6393 with SMTP id a92af1059eb24-1bc0948efbbmr4401409c88.6.1797590092070;
        Fri, 18 Dec 2026 02:34:52 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bee8bfe156sm3687407c88.10.2026.12.18.02.34.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:34:51 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 02:34:47 -0800
Subject: [PATCH v5 2/3] leds: rgb: leds-qcom-lpg: Add mutex lock in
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
Message-Id: <20261218-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v5-2-ece4e9005d76@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797590088; l=873;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=O+nMddb/NhOCBBbKQFUZVuMXNSY6SJLOeOy4bnhXYZk=;
 b=MaogjsHGgyzDACGwsU1Isin7Qyt/U3vIgQ4CpJl/XWIlWzy1q1I21HsWLFkunQ7bA0MXutqLR
 RSct6FE8QYoCx1y9eT+cY2lEtDEz79u+J1ove0+xpZVNII7D0y2f1wt
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b250c4d cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=_SGh9dyU8YcHfL2lJxYA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfXwR0+r9E7naEV
 Z8slv86bW9m71Gn5lhJ1QNeG1fyJG2+A1sligDvk62lgYOr7KoBF9jTFKmReylyrubyN+PHY5s5
 zt3bYgVfJ5BZG3rxzti7jbKkV/ipU/s=
X-Proofpoint-GUID: m3P1a6_aiz-1unIJgzG2NorCq-5EH2nI
X-Proofpoint-ORIG-GUID: m3P1a6_aiz-1unIJgzG2NorCq-5EH2nI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX7PcmVnrRu22m
 EoXCtez415cSxnQoXnb+VZzggShLaUU/hJKLmVjiQuGxsG6jZ8b5mRTo++SmUEpwspLOVs9brAM
 lLL9HeJDBkCWD4083M8Ouc5I+yh72cba6V1VLFPEOe76pVsMOTGFxF2sl7kzLNm5nlrgIb/6KdQ
 NoJI8qWJ6T/WG0D/6rLf3lwjeg1xnVjZxLifmyGJFK8dhuwwcM+uanQ/D+LhnaUiLllRcO5SKPb
 Syy5KuoTmaHj/SsUZPHsN9WghlpPZg16LokBqusL9BicDIUtyk2atYDFeHQmH9Z5p1dMAaEG1V3
 5fBsJau+I0gXk0OtrX+DBB5GNL6yll/Zm6CQ8fc9U1Bk1zfa9XCRrtWu3f57MjnCxA02ySUakVe
 vZ+KeU2QcLq2U7K8m6PlER1L0KBlzR+IghcEiipxh5YdPqL0AtBYzpS1C/k3CIih233FzFAcgkV
 wKAPeROX5BElAy9/V8w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180041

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

