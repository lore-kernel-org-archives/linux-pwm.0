Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893677;
	b=2S3wibERdNokJ4T5ch5c8wWrPoHzN2ExG0s6K6pcIvr+8jnqjOMJ1UBKhDKSq5AN3FOh
	 PSmg+Gs8u4uBwbUSkrssbC57+hZSjIy9j/fJDDYS8VH+SVic63TfWBW9+fIDUYvJVMLyA
	 ZcvkQ1Ho196A1Uz+Xl26/Kv+eZu+1HSDI6EspSYur8WV23xZZmRHes6rHFjPITBLu7tRx
	 /oBIOIGSrYSIQKzJJHNV0zWTjw4dZMliFBM5l+xFD8jbpM5KDPiRiQhNbtVr5PS8Imm3q
	 5vtxxV4aHBJR8wxUsmLy3kzO6hZAf4r1ESgXs0duKdyT95g5mHENKzmiCsROSAMFIfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893677;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=Pi7KRFuZzEV+Gz85/mmtAvlAD9FQj0li04DXAdA7p4Q=;
	b=hD0sv2aZ2SnFA3WYK3fPHx68xdEsmFK3eoZLeYHXfetrS5KbOP1noFccW8WWmc1dVZ+8
	 39+S3F1xs3YGU8/R6F/6bshPACtvZBINlfA+FRsfl96Dxowzyl871F7yoytXXEXFZIGT0
	 tOJpPil2UCFpWp4EGC0NHE0O8sLHw0gYzkMgD0mxtbwuucVopMLOtJ6CSLY27Z212WfLV
	 ohn0iZy2ZxTYpUOOEJ/edx5YF2LSoS2L6RXjaURtExlOJ9OnCiWGAK7wCEW8s4hMbeBYD
	 rlHiPCyEt30q+jbQtEHDGerBstlLFb3lMeAQkTholwVqNcJYj7VcrbQez1nPFVF8b8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=7KnTKZ1M;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=S2ZFlmhM;
	arc=none smtp.remote-ip=23.251.234.6
Received: from e234-6.smtp-out.ap-northeast-1.amazonses.com (e234-6.smtp-out.ap-northeast-1.amazonses.com [23.251.234.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A792606A31A
	for <linux-pwm@vger.kernel.org>; Thu, 10 Dec 2026 09:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A792606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=7KnTKZ1M;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=S2ZFlmhM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796893676;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=Pi7KRFuZzEV+Gz85/mmtAvlAD9FQj0li04DXAdA7p4Q=;
	b=7KnTKZ1MmhR1LIpXeCOYBTe0r8P55H+JaGRBwC5kckdtDgtE0ulpZ5+iyx/USkCS
	cSH3WrK5BoTfoHc43gXRHvFMlcIpvv5ZLmDqJFsbblQ3JlNfEnB8zp1tkuD7FuyhdlK
	tqBZxY9bczaUoc50WCARj716ZWPf4a1H+EbUqlQVe40/sci+UL9YwUuFPFkvRMwQBGN
	yT979hhaQBJ/Xxw+8oE4Jp1wpl82S75wb69jIOZQzfNIiyzHRUest1KInhMf4bOxD2R
	/QOJO7vnp3VmAOk4q3l3CyZRIqx1XZy7vOI77EwZGWg3ocCIM6SNVd7xwtM5FzpkWGw
	fmQXF/r9fA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796893676;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=Pi7KRFuZzEV+Gz85/mmtAvlAD9FQj0li04DXAdA7p4Q=;
	b=S2ZFlmhMNo8LbV0ao2o6g51aioDqWo+iLAqpt/wK7Fi9KrIZ9RRzMsC+qMhmecsN
	5ZzMkuxykYEyNIDFKfcG53geaGOvnZHeXo+thgtF1XfObRpGu8i+LfgolCuCrbV/cG7
	rFVAplSbDf4yic8BBXNLLENvRToq9K7sbn8ui1hY=
From: Customer Care <care@chinamailservice.com>
To: linux-pwm@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8D=E2=80=8B?=
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a25f3592ac-1f58272a-e843-49e8-befe-54163fac3ddd-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 09:07:56 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.6

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8D=E2=80=8C
