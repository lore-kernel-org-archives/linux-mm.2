Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DCEED606A333
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 16:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2IKPiaY
Received: by kanga.kvack.org (Postfix)
	id E69D46B05B1; Sat, 19 Dec 2026 11:25:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E1AF16B05B2; Sat, 19 Dec 2026 11:25:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CBAF26B05B3; Sat, 19 Dec 2026 11:25:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A87196B05B1
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 11:25:02 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 36BB280D9B
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 16:25:01 +0000 (UTC)
X-FDA: 85561256802.15.C5223B7
Received: from mail-pi2-f11.google.com (mail-pi2-f11.google.com [74.125.227.203])
	by imf25.hostedemail.com (Postfix) with ESMTP id 488A0A0018
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 16:24:59 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Z2IKPiaY;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.203 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797697499;
	b=Zgv835hBvgQhnarfV5jaNlj9aoNSOQUgm7EQl4fJG+urnB3LjCw/QkOLWY2NwhOBGe2PkO
	e4F3tBlbxVSJpR9RQAgNrw3RKm7hLVI/1LiF2ovnapnwTxYNZcGJ2XzbF2kZ4OgZnKMfYU
	BWDPPwjyxFbwNXuLu0O261PNMWPGbsw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797697499;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1WhKvMUtr3qDO7Xf9ocu1wzl7Odz5WSZ3bBvzq99Q6Y=;
	b=zRKW4odYWGcoX3C96IYVk+3TiBRZ1RJcCRtHQruCjgAl/sA+KQtG4ayofBmY0k2SC2sgvo
	yQ6Nte4wrYPP6iRa+EHKE1fZ/kskX0CQVrR5Qc3/oTRJ5BSrusiDHUQ8vvKkJhfB0gh9Gc
	cDNBwqkwEDqkm2/2lU5eUflSOcybpME=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Z2IKPiaY;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.203 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pi2-f11.google.com with SMTP id 41be03b00d2f7-ce17beaecd3so879239a12.1
        for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:24:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697498; x=1798302298; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1WhKvMUtr3qDO7Xf9ocu1wzl7Odz5WSZ3bBvzq99Q6Y=;
        b=Z2IKPiaYdt9kg9YhDIqymVfmBuaPdlX/x375B7iQRUuVe3Wp2dkzZVJOW3NwdrNtdl
         clKxVOhTKgkk7Bdvgd6Gu0sI4BZJwDVKBQ8oNBI6ffNSqKANtWMfQsY27UjCL0lHwdQB
         Gpzb6zbwiFiJ4An/F1HhGgo4gPHX0+WqyshYTo+tSsZVXePz7f3aVCVtH0Omt4K3RtmU
         jQQNBOpoqXQzNEy01ozUghrAPHgEM1wqL5/IKup26twuyUYd1hDHWlCRhJVUFRAE3Xqw
         7jNTC42Kj/24UJZWiGSqya7fa7og/6chUDLcSDO5jlyD7ZVK8TriYh96ANPl+HBUb5Ua
         9lgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697498; x=1798302298;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1WhKvMUtr3qDO7Xf9ocu1wzl7Odz5WSZ3bBvzq99Q6Y=;
        b=U9Fddmd0V7x8m6JoO49m2cw3WiL2UCMHhEee4MP9mAAx9YMxfPl+0RhUkeYY4jXJvC
         jnf9epO3q/md/Wrc440MQRiRxnxv7/u3ieigQ+Y2cny/QL/usMLgeBDukWPO6pE6G6+7
         XHh2CclrxMbt5kijztzMsGLnViRATeyXxWPOQNwrls8mwVICUSvrJ/Nch48sqcd0KBLP
         C0TfFPYaH4PMtV0oaKZzpWECwJ556ckDtdmvKymqJfdt+MVr19N++rDvB1iPg/QccPk9
         poBDvSICKyErqUHWnisMkLwUju2nCv2R86XXnWRjrs86qb5P831xvgMUIyyQVZhnZsBb
         FqGA==
X-Forwarded-Encrypted: i=1; AL+hErGGy0yxBKt2Wt0YvgtSbvbRhP6JlKHKDfGOYovoXeBZf2AOv+RGjwswZn5qrTIbYGci19hXNvBppg==@kvack.org
X-Gm-Message-State: AB4q+uFq2858FNkD8fM0K8V5L76T6+BnNpPKdHENxVa0Lel+s6/8y3P+
	VB1d15eyp4mTfh+/Do0UA/7voaUrCUn8jMHSakz2qVuTCq1WSAP6fnnT
X-Gm-Gg: AZFdTZejqp+Y+DGju6yPTS3LP++NDorQglkg40BnK1uLJkudchV1Ygd6gFhpseOkc4p
	xa+q7FzwSS9AfIbkmq7oue8rar8HVdv6Rqr5aFsuv7Zi3bYu0LIemB+i8cRTAtHcbFvg8CZwKF4
	oagae5hFCuhAU3a0NhrDnIKA4yxH4UoczKEhU30awq07AKpqPj1TRob8e3F53Hg6mWQvrMGDvEF
	JK7co6lkq3P7MAg34pX10C8T4y8aqKMSjWzealChot/dfA7YMZK0AVWifx5PQAoFgHsVV//BEUj
	eKkZAX/wu7cRKkrlNc3uYyyBsjhnpwWWIj60vlfAO2F/Vz2o0IcC7pQDSvvbjEAxGrNIbRae7s0
	GoBlwqpoC8BqDZ9ICJaF0OePEX+ERM1DZsARgxMTfOa9R9+0qgiqHWXr/66VE8idP6uUqUeoS8m
	xN9RJnzsQ8PxoApTWtWtARTyFYJBJzcQksODFknT4eqK4BAmd4QTNIkW2XeAVbW9EDg4PLrnCPO
	UpnfJonZSIOLBvRLTHiTeXopmlYlOziUry9K1eLFRbdt+wQ2xlPS+wwKh++0w4F7Bt9KMdfRgyW
	HV2JNucdxxUVk9PqXBS8AVU2drv1Qz7E00kKf2o1g7g84iklIByH09SRi1b9TsJOTu2/2L62QIL
	GXp2TXIHjAcgoVINX+IvXHa1Vh7BznGwKHP/qchEOG7QaCG9JGWczw6grYvCFALPf6fTh37J2QZ
	jX8buahPeSO6KEetChEGOE8qM89RCHtF8=
X-Received: by 2002:a17:90a:e18d:b0:3b0:9a1b:b708 with SMTP id 98e67ed59e1d1-3b9b6a8ab8fmr1620293a91.62.1797697497812;
        Sat, 19 Dec 2026 08:24:57 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4e290bsm5244901a91.2.2026.12.19.08.24.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:24:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: MGLRU: memory PSI misses swap-ins of repeatedly paged-out
 memory
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 20 Dec 2026 03:21:52 +1100
Message-Id: <179769731253.6.16826453572775898066.b4-reply@b4>
To: Arijit Desai <arijit.desai@crusoe.ai>
Cc: damon@lists.linux.dev, hannes@cmpxchg.org, 
 Kairui Song <kasong@tencent.com>, linux-mm@kvack.org, ryncsn@gmail.com, 
 sj@kernel.org, yuzhao@google.com
In-Reply-To: <CAFb32_Ax-zueaN69FuMF26KUnw2sJePDzXaCm1T2LgMP0SoOaA@mail.gmail.com>
References: <CAFb32_CnxpWywxFYmhH5BZqxx1CoYZ9XmJtDWqyyCm5TsN6dUg@mail.gmail.com>
 <179681450814.135692.1840946302951004101.b4-reply@b4>
 <179683307705.459353.15076767731974111661.b4-reply@b4>
 <CAFb32_DRLVQL-nfzvQjWfz+=5XSnvW2WmKM8LG4CKKVujUzAMw@mail.gmail.com>
 <179683654190.630058.17035695178112558014.b4-reply@b4>
 <CAFb32_Ax-zueaN69FuMF26KUnw2sJePDzXaCm1T2LgMP0SoOaA@mail.gmail.com>
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 488A0A0018
X-Stat-Signature: gyigd4dghta1uachdxyod5j75s5rzwzc
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797697499-48084
X-HE-Meta: U2FsdGVkX1+ds4IdMl7NwpvT8HqnlbDkaCnAKfvAQkt4JvzvcPaZk3rSYSwCSkddz3DL2myk6tTUFY5mgHdUFeVJfeidz4vhKy0SocZFdItPsbxe8q1567dLnR/bVZNA/ILkrgccqnQ1XMnDsoCb92likxMDOony/Fl+R5g6jzr7kYdenmT44PQvJcdwYFnF37grpc7pDgH/4O7bh6QJXIJ1i1wkxbkKytaBCcL3eiEVHz9p5MbB1q5OnSPssMJbM8OxDjr9eJw/TeQCF7po5IzBeTcjdPhx6UkCrV5Cz1rQdoeVT/dOflJbOjnQpfY6NZxB6X23tklK2aLhMriCGRvdmIwEC0GN+pb8XDLRlJRPr78XM3cj34sjo0dkzTcp/J+jp/nXAB+ygp/GaCk7YU+/DLRNCHRhyT5gJHd3NuMjOJN9LEUCIEDiafDc5MoTwhSXAOmur66qTg3Tp472guxCzYiDR76TneZJhXKXHbRQr4XzHGPcpf1Y7vUyIkFAAOcKcV7jmsi15LCbEXBNH6o3H36wRNpVdlnjDIPXf/5VOga0wT2mSQCk1BC503ylKZNg9+uQHy240Hf8WFD2t+lkHFJ7+J5tyUC1ZEUTe+KDtROs+9GjoAUsikI1/7AhrF9bjCrIZxfjLWsxhvnXl8L9mjEzfeAw/hYeOVWifTI92nETw0GiApgA6NzR0cpvijseZHs9qh3Gy9TIEdf/8URMV2l88Y/4YDqa6bkCARnzxG+L4G1FJfGSHXJSGgq5czKr9L0wdCsbANtRqH036JVns2Y+93PnbHMiy1sDi+NASbPa0zqEZxau51ztP2ppk+zINMDp14eucQK29z8N8zDebxw7/R2NHhlnmfgTmSXRHAX3MjhZQOaJS++S1ObYKv6eSL2czqS4iFVSll0vdafrvf3aoYnz3KHbFfuD3vM2UqiqRmKwvjcgjSLCfTg0rjXPmgC34PeDukzPfaP
 bmNaKB+U
 IagB+zIHCG5bGusXEisjmep0VF7vKqBLo+iVUZ2tNt3A88+W7XyMptp/NKCqfW4A0azvSsbaVMStCCM9GOmD0ygy5nOSlm0p91rjpux3w9XZV6uacUXImUtrfFlH3+O4AqCWXGLEiCvFVE6i8z9S1A23kuWmSZL+jerQaB6cdnWTAxEVokMOM0VrA6HuzD21u90fAUDVrvJZRfeMuD8YxbeUYsyHXxsK1UEfuwi6/94ZPU1wPrs9orPVbeGwg5TcVSyiQQN99o9FGTnb6wXA9Km/2KP42ZDgGBxlcAQ8PCF160RuTaEnJ9c8wPpRMKW074yt3O+rgur1hSvbiHTLYzUYvTzFUvyG8yX0/DiGo0WJb80iTvum2YbQaSGOfotiSPV+nSrTFZTfkG/2wymqHPF7GVwMpwppcJX0n93CqobwXoHHK1tgh60RVKQhJndHW6q39RcUNwqmdg5l+pJxNuD5LL62c3VvRYRVy6HBisCUe/1l5/CqIRiTx6zayIOcSI4nXay9v6GkDzsaCfKmsv3xIZOgcPQzqkZwTIVds+XTfFgpBNnNwi+9HFruVpmmyvXNs+54jh0gXAMIjDf3r8CkT3tjUx6ryBSIUi5+VPavme8ESgQM9jL6MZ6MYbCgKUW/8sqSdPigE2zoD6nDKpDPVRbq6ISkOF4Xr
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Arijit,

On Fri, 18 Dec 2026 20:24:44 -0800 Arijit Desai wrote:

> If you have time, could you try it on your setup?

I got the same results with MADV_PAGEOUT and DAMOS vaddr. I did notice
a couple of things though.

One aging walk before the first MADV_PAGEOUT gave most folios a ref,
so PSI counted even their first swap-in.

For the readahead test, I read the first four of every eight pages
and used MADV_COLD on just those four. I used DAMOS paddr to reclaim
the swap cache after each MADV_PAGEOUT. On the second pass, only
readahead of the other four pages triggered PSI. With readahead
disabled just for the first pass, PSI stayed at zero on the second.

I also hit the x86_64_defconfig build failure with patch 1 alone.

Thanks,
Aveline Noir

