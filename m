Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989993;
	b=dl2Nv8rStKgepdUrt879l+HHVfjFJ7biPPw9yZtJBKzx9UX3nUPGj+ZyGuHWMHBEos1y
	 RmDuRq8JCV2r+yH0UF0361fvJBYrzdno0PDOeRAGm436K7jHlemUgl4eAcsmnIgIDzF3G
	 nnzBA/Yn824AcBvUCKi702AYl1l05TAeUJXtKA9UARSrpfJbBjXZEVfc2uWmmdSzLnwZL
	 KLns/H8Hw5VEzGp0t029Tts8Sgrl/kL8i6FxogNCJ7PV9iMHGEfUo2OKiPvJpBoFlbpdm
	 MMJ7wYKxcotugX/6nf1MJKBtN8jpFQNXBiQEtGkVmRzA2f7IYkx1NkMVbycFQ/iWP9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989993;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rJUULSJ3SOcYWAuy5zMCZF2pCytRLI3mKhet4r/B0pA=;
	b=UxQy9kJK9n4avqQz+5z0DWSLtghYu27t61KiixT1jKCsj/aVFb25R2/7lsABk7XDwtg0
	 yKapXqSHRMMDJCFuYNELuhpOSgzN+ylPEiRz17ymUKnmNHbmECs94GJ6HVkcXYriRVY2k
	 q42Y9dZqjTjlI9fW3/F+b9YFMjN3vewZNjmUX3ZqJqn35VSosZItyAh+h/dQzM15r5+gL
	 ybgsRFytl/ye49h0RuJpRsILdsfB4xlC0dsgalS5fs0KwwiwX5fT38/QsttyKCtcaXBlR
	 PjIup8nMH6jcqdSdcroZQFMsPfjCKg9QFfU3tkfaC+acfcsEAZIjjHJlaMaMRfdJzAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ispdp4Gk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZEGWejNw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D85606A327
	for <linux-pwm@vger.kernel.org>; Fri, 11 Dec 2026 11:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2D85606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ispdp4Gk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZEGWejNw
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pCPn074233
	for <linux-pwm@vger.kernel.org>; Fri, 11 Dec 2026 11:53:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rJUULSJ3SOcYWAuy5zMCZF2pCytRLI3mKhet4r/B0pA=; b=ispdp4GkcjU+VBJ1
	GeO+VKa6YTpgd0+4NO2ztVabbKOLAZmMwV/dH8cqydEB6yMj5Ip7SicD7zNEYL37
	cfx44egn5kR1MLf6WZ+pbr1ahrwHgvjTZst9hvhi3rlSPrvN91u3UR1KHZB6snoB
	W8kLc5VHrvmbTRxi9h9CLOsEwdXlf/XoGcYJJme4Sq9U7CDo+7Ehe59Fww9oBHbJ
	7pLJDONN7cCBvWQq+VttBA+jEUCGDtI98FB7xE65TUpNT41U43zuB+oPjL4EgZCC
	mneM98wF9qJkqoM/d6QU+EXzl3jACpYFbytOqHs2EVEW1A45fzL04a4Q6aGduadc
	LtM8yw==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt9162s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pwm@vger.kernel.org>; Fri, 11 Dec 2026 11:53:11 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92110774491so687896d6.0
        for <linux-pwm@vger.kernel.org>; Fri, 11 Dec 2026 03:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796989991; x=1797594791; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rJUULSJ3SOcYWAuy5zMCZF2pCytRLI3mKhet4r/B0pA=;
        b=ZEGWejNwNp9LieGPi+ISBpnPtps2DdVmNCy7Q1THzmzhmFVdpc+HLoFp4msRbAvNoO
         lJ570pBiq/qZEA7WHDaSUtTMki6NWsTUok6n2RnAEjlksadtdAdaZJqgTNU9k6N/lgy/
         1KA210Sb4wx4iCsWIlexsoLlaSRlnQ0cKk1ons6wcYjO/N7tfp6yccShfIDHGP+zwz1u
         Kn9h4/TULxAPX0pcZ/AtV+/r52peDo//rYyw1lt6O4XqGcTlWLc8sLzVhfDWl+3uis81
         Uy45ERn9p+Flyj7tbjExuXdNpb31julLB5DulCsf0VbYD7L6c+CIQ23aaJ1/AGtI7RCn
         l78w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989991; x=1797594791;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJUULSJ3SOcYWAuy5zMCZF2pCytRLI3mKhet4r/B0pA=;
        b=AbcEqsN3mCO0hQ956XRYfnT4CLeRVqlikjYCXrmaZizmRLqXfb41qxgQnz4DNDc679
         nSJNW1YubRPdonnCG2/HBROTcYEpgcnyNaxPjpHNX8OQ/eTdQjObcCIPyfCsgjIJ8n49
         eYU3M4vsNHzELkyEtZ6yeZPuttWNFD2pEIGy9Ec0wMExgpzzUUzydZbMBr+wdBo+HeVR
         wp1bKbunTsdOGqDRy7l6e9FSlAk1UWexi5xIqtU2DmlVyfLqhuLHGyW7z8kZHjqSJ/dA
         js1fbUzOIdFZV7NnfVsryrL2RcyJQNdBjiAeu40oJiYJRI6E1HThtkNbZRYWabOtb0bA
         QkqQ==
X-Forwarded-Encrypted: i=1; AL+hErHl2H5Awb9PGMVYORXfxUAPbUwGyRGyhRX7tGhDLEhUSuFZE/5R9HAy9zpD4KkLRgpasfITYpt3LlI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNzfRzDs8LWAMEUH0KecRxa5jrt0z3LtgPLEnE1JzUNVQwpNqj
	vPSW+1bswA119wIHGGMCBESbmi47jAhf+ok6WAWcivnKKM5WgiDXkjmMoDZlErPFGs0mfQ0RBqv
	0WNoV0Sy/cDXtg7eO6tHR54pRm7q1t+/WoJXj9BnW18jhYg3Gi6qlZ3j84WqBqAI=
X-Gm-Gg: AZFdTZfz2+IyIKi8MWhWgmQuNGulybUX5ov7X6GL4jr/KWZ4gKsE+CMUTdUtaIRmk7b
	MulRnEM4muDiuhn9H0Q5XkN0OyMzGl6XJ0F57eP+624hRRDyLO1udMXzus6MU12PzZFqoIid95t
	3SVHtOh5Wn2twQKcCh984r0xAaKDvPmJgpI2PtbgVw+teP72yJ9YWSHtVFTfxktpZiB+BtgmsOu
	4XdlOiSP7/LGPcBEM8nnKThBOLCF8fbm6bYiZ4IRR/B/NCp/SxfRCBTid+TV4fJRr1FQ/6vPaQl
	MV0aOEJzVQVtqQQ2kwmoi9OqCWVWmi8p1sogjHlkrHPnCGQ3ZWJTqDK16d4sFQhy01UKZotEHes
	gPgaaEqz5Iw6Pc02DpwlXAjKn6gsBd5vO1o3zQc18TUTwY1FtfzhHbTN9YG9soG0QjodI3lE=
X-Received: by 2002:a05:6214:c8f:b0:921:de0b:11b1 with SMTP id 6a1803df08f44-923e447ff5bmr46170396d6.0.1796989990641;
        Fri, 11 Dec 2026 03:53:10 -0800 (PST)
X-Received: by 2002:a05:6214:c8f:b0:921:de0b:11b1 with SMTP id 6a1803df08f44-923e447ff5bmr46169826d6.0.1796989989929;
        Fri, 11 Dec 2026 03:53:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aafa55sm76157566b.58.2026.12.11.03.53.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:53:09 -0800 (PST)
Message-ID: <5bac2bef-d412-49d7-9d41-1b81b465630b@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:53:06 +0100
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/4] leds: rgb: leds-qcom-lpg: Add mutex lock in
 lpg_pwm_get_state()
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org
References: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
 <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-3-0c26c69df009@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-3-0c26c69df009@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfXxgRR7g0UlK4M
 uOaAz87ajM8ngyTzw4ETI9/pB99R5H2DAVmpNOwjDptrCMvUY4SQItw4nNvjSb9W1WvWo7VSBjJ
 QH/TrOYFB+s0bKQtzTO6b88jaSOtySM=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1be427 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=sxZLbOfgB03FKy39VwoA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-GUID: NzvYv14maypXtNsfNAa0-wY1zA_ZC1aU
X-Proofpoint-ORIG-GUID: NzvYv14maypXtNsfNAa0-wY1zA_ZC1aU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfXx7B6CTTjY8RS
 zyjcfvIjWzByinJRvze0eudBmRgaW5Dep8++bEzU2dk47Haibf7J6bIQxRK+ezUv93osMQVPPAi
 HTpgEwyMTOw/MhY1RfM/kJoBUWdNbqTnLkyyQO2vBaLhQUmsK1N1TCz102PNn/6kR4Hi9yE5txY
 oxj8/jAvUoSAokWW9NeeMzJpl14A0oapmWUcoYvxazjbU+OsGkd2+ooK5Bbxi/skZo7EBGi7kDm
 f0s9PF39hRjbXPdF4iTfNnuXnsRDMP+dkVKYoeIlSbcPInbvAuYwPPEEa4YzAbxAW1LPEHqU5b7
 A26jw5C9YNpokO5Oa4/30XDoy9oiEy2mTie1CkxD6O07cMLkfGycsHQwVWRD5J9kjjKYro20l9C
 pE3bw/kDWv51HLT2Oj86BpFtvw/29O4howJjoIiL3pQWfwbIa4qi4XWK+vBeCQ3ttfNTbaHPPj1
 tcTHvwVywPTDUg01eMw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110047

On 12/11/26 7:34 AM, Fenglin Wu wrote:
> Guard mutex lock at the top of lpg_pwm_get_state(), to make the
> register read atomic against the register write in LED callbacks.
> 
> Fixes: 24e2d05d1b68 ("leds: Add driver for Qualcomm LPG")
> Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
