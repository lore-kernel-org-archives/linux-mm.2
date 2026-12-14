Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 77596606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ggehh45J
Received: by kanga.kvack.org (Postfix)
	id 664E86B05B1; Mon, 14 Dec 2026 13:28:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 63D7D6B05D3; Mon, 14 Dec 2026 13:28:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 553DA6B05D4; Mon, 14 Dec 2026 13:28:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1424C6B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:28:38 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 9DAE51A03CF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:28:37 +0000 (UTC)
X-FDA: 85543424274.30.9EFBFAC
Received: from mail-pi2-f8.google.com (mail-pi2-f8.google.com [74.125.227.200])
	by imf22.hostedemail.com (Postfix) with ESMTP id AF400C0008
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:28:35 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ggehh45J;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.200 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797272915;
	b=IQ027f+o/0wdmyieGpqjGCtc96WKGkh5LYSkO0UfiUN3syiDKwGJqSt4YEFgf2HD7l6Pbc
	YN1xLJPtgB4Fo9p0UhqTZy0/yZ8x33lZRSnB7nYpyM/Ccm+W7o1unYojpnDc5aLIUUDWRf
	lZRpXCNsozwHujrO+E4uLg7HMZ3SO7E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797272915;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qgBuE0ZNlmHoGRVsm70Tezf4et0lRigdpNlQiNKauDc=;
	b=LnH2IOQSbvGdotXNvcKu7K4rIBTKfZMbsNfLNtKcpgdSxgecA10ASzo3DoxPQ/YWAblsFk
	mOsteRy1JAzIX52CaXUkE0S4Utx2+FII7FMuU9rssCbMIwTsH/q9CR6SJunewbgLOjIiRZ
	kejBXcFVGsuCHLAzdfDJMXPI2TjbyCs=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ggehh45J;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.200 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pi2-f8.google.com with SMTP id 41be03b00d2f7-ce1c94c0bdfso626462a12.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272914; x=1797877714; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qgBuE0ZNlmHoGRVsm70Tezf4et0lRigdpNlQiNKauDc=;
        b=ggehh45JFQTE3xtnii9ZH7RGBDqPpLPsSTfjRb/WTf/2NHIlAML61HSlUJgjpVve6V
         pnn+v44CRtN2F6JLpINOTGiwkb3P1b+FyagQAxeH73/fVRaLXCDdCGiNaodV5YhgzZoN
         bija0vAjC3XAIC91SsFFVJ7Nk6m5JVD1Jyj+X96D1+4gmv5u3zkL+nM8ydEO4325FmK8
         k9RFVIbNWyxFlG8iwYJ4Jps0ZyZvMqjycSbZoceVqarQy4RxJon3lRPCUEHoS6iMEBOc
         CBPX3B4OsymtjuFOdkqUA6Fb0hvTt5kh/MJ/XCRUqpqEyLzV8j3hNOxddC4BO6VY06l2
         /hbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272914; x=1797877714;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qgBuE0ZNlmHoGRVsm70Tezf4et0lRigdpNlQiNKauDc=;
        b=S43pEn42DkSoAb01haqqDMH1p44kFD0GeymGdogi+9sAFtBZ47ngMgXMRSi5Hjy26l
         d+IDT8+L4SEK1+4jdpNm7ogWq9nXZ/p92eWmY8E/n1QiouIxOsfsNeYz3LTyCvdwMu0o
         rsdnJMtQnBAQ3nUVhk6P0UmIC8EUgKl0ZuVPC3Ymza5zB0i9kLXMfWSnaT5M105+qc01
         3oe53lZHV8ngpGk6omwFR0As8aT5icUWFRp/qAlcS1Lei/pkTXJTTfaHimBP8N9+jsYJ
         hW+ntHj35FfrmVBVDV4kA4rFUOL+lslpK8itnbDTB2rKZNAZZkgVGjQh2tGgdmO5gFUG
         W7+Q==
X-Forwarded-Encrypted: i=1; AL+hErG8bEiFP+78P6Wq3GjVpqYw4bjas/b8COvaSynO7vhM7NYkcRZJFjJ9RXdRahyJYIjqHWmIjrYobQ==@kvack.org
X-Gm-Message-State: APuU4Z+YKqweRcmDSgVmJHy8216tNgkiDOqiu6K6TBnhuVH6XFnxAIlv
	9o32N1t4IA1W/AIOKA6AJJN9B+xr9BpqMJ2kwySGTPj21QCCm9D57wNx
X-Gm-Gg: AZFdTZfg9F2DzVzU2u0LursDSthL/l0J3zuaJpxs1R+l12KUK5pTIBtfcPc66HlgksG
	Isn5kwPIATp75jS8V12APrWpCAQOZOVGPIAGHM6wWJ0XVcqmoyN9gAL6zWtvqXGj9wApzAYcVdv
	y2NQGaIiIWYAbsSVEmW3pB1GSs1jcNH7w6kQ2HQXpiQPey170H5IzOGihnmQ9H2N7ff1rR+UyIW
	mjS9FnanpsUM7xEh1oRWIi674JetjYe5sQcR4d12IqeGrglBofvwYjp3x6o/HuBdBOk0L4gisV3
	1vhzQejv0C3/4U0MA1UViCBgzi08csY64Zhthg9KFFMi5Mc1YJacBdNn8T9vVi3T0WrYK997ASA
	fiqbFuzK2Gl8PMRW5Pu2UbY8CNIOZskRxQ3Dh+VyCoAut5EpkrJcrAG05QcMxY0NIY286FXPZ6W
	nsqZMH977YUWO0+S+jjYOO/D9G9w3HGoGWy41xDuzd8kYjt7VgUWIZPb9GrEIRVenxRpNj5wFvX
	2T0fueP/4gGmLHQd2FkzbbDQbv0Gn0CmQlecHAHtw/fceAEJ65s/cFEcx/YWJI0NDrEVxylCkKW
	3HAiM/hZO6BzS1OYaI46YTgfgOiYvkksJC8b1LVN7Mniw6JCWphR3z/mt7JQKKcrZ6GaCvRzrLj
	IVARAYL5yLCLRAzAE0/ypcMuK8JNBYFG8WVs9amnH5a71gGfGrB7PKdiBRzJxtQ==
X-Received: by 2002:a05:6a20:eeca:10b0:41c:291a:befb with SMTP id adf61e73a8af0-422f362da16mr3988361637.14.1797272914430;
        Mon, 14 Dec 2026 10:28:34 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.28.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:28:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 2/4] mm/damon/paddr: prevent address wrap in LRU
 action walks
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:10 +1100
Message-Id: <179727157082.121.15341682643867397930.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Honggyu Kim <honggyu.kim@sk.com>, Hyeongtak Ji <hyeongtak.ji@sk.com>, 
 Kyuwon Cho <kyuwon.cho@skku.edu>, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org, 
 Quanmin Yan <yanquanmin1@huawei.com>
In-Reply-To: <20261207151050.88453-3-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
 <20261207151050.88453-3-sj@kernel.org>
X-Mailer: b4 0.16.0
X-Stat-Signature: rc3mof9pa6sqsrtiejtapuy7ben6n1ek
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: AF400C0008
X-Rspamd-Server: rspam07
X-HE-Tag: 1797272915-293884
X-HE-Meta: U2FsdGVkX184i4nKTaoKU8IK4DZuT5U1s2fBi+HCLyp6K8tOvIPI//MzUBmEFftBFFcwFLkAf7KydKbMxfSY8qgyJIuTJjWjpjSD4qOnq1Nn4xeaPqpQs1Jtszy88rdhtwlc7htSmanPCGyvd6CpnifA45v4lxdqd/x4pXeazGxUFce1QRvYyR4olG+GXAb5Q5IXh/mJaY6zsgjeyl8u1huBCc1RZ93J3PE0vbonusonn+n/unt6sECpA9f6y+89L/yWRSzLqVEfFWmOqpLXPNVOVhj/u1TbM9N48aDvS6tFWDEj06aKrbxRi4zcxlaY/cOQfkHiEFkySbGVMBujQBTQvWRt0dTbpH3sNh094EOhRslvNm7NBLdOTyeQw4m9Qz2xrAXE+evDl4yfnkKUFZQHn7X4ACPS4VXvJ69Jx/GLqLQV1fJQWD93Ip38CRRaHQxuRw63HA8iFu1sa4WmnTPbzPvFUqwMHe2fPJs2KgQCnGk0a9gQ/Okp5lc9mqZGaXEk4qCkSWZ6VKakYOTb7/CZITtQQ1iQB2lTmxq0c8sSSL5GlWWGRpmTnf3Zq1RX83LoNR6V7QPeCBWVVh6SkULCEaata2TDreSnFyWMFOtiER5RotS0BqEa0Cg6lroiXBJStC/CCGaCHYvqY1gRDjUHVQlYscovwY/hZ2AtR8txdfDQK/WcnP1ZRZZh8FKjt2YTl+8lwGdpXYoRJciBq6k8awnzoMe1NEcsjd9zET4FCavSYcXFLhvSQDLVQzzxUqRkE+ZAwJcYH99Fke5f+xC1Z55g0nk8738LeAtgDgKb8hgsgkkjSwis1V9J0BRT1tg019n5eqpsrZXgEMHCzWuGdrl9gsKGCm1m2kDk07oZnn49rhwFDPhzOw8QnuOztXOSNEL0+6NFY+zmhdzryAwEi6VcWKW5c2QIv5RPZmNprtolqTyMCzoegiZQToB9TxRlr/BLaheJ3vYQVIg
 WWririnU
 2cHNoPbZ3b/s4LPQ1W1zChInBliBwZjjfQlRelPruZf+fvwJGr8PGaF74ZkQv7faxi/01Rhfzo9hJB/OT5Yn0nhNGC/hLPjt6URHaNwEC0puWP8sAq3P/t21ySmJBb9MEOjzeG70TDIv4ECz55iKenx5hCGeWWXfFj5NMIzBPUuwLilzHUTcrifPr4Kp52JzewozHYeyEE5t+BTiIhT2S6SQYfiSDTf6yDai9A+sS9XTjFaZQbGcoKq7KmXZ3t07D6k3k6nXW1VGqs2F7qbSQYNiAIRvIeKF0ENyNocj1UF8X41FAg3Ct+2J8MRDI73EqEo0eO6XU1Pz9z89tHuJqT2T3X9LpLgvrSim0l786xt3idZ9GhW9Fl9emdHscSU6rFkdZZd2dnZONXXT+LoHFFnRTk5dmH3MWhkH1QiuW2MVzQYSzZSdoBk0SreAB1j4aa+uDG28AlG/6QNdt1uCPC2HqMFHbA8p1NC7QsbdVrn3IEhlbTWJRYHf9tUyknThHupkR/T/gQYeA2vQJIcp0m3x2Af2FNVQvcBopauqjvSH9hIunRT28uCsdEylvoryYb1frYI3kotZcQMLuRcq8ClE0/GCq6b18YDXf3VCciNuu/NLYVH0kucrF6W9cGN924FylaHw+tsLFJmmJgsMDBSo2/yX2+pLn3w59gXMwdzBatOtl8icmunRDueJ1D67JEacSm3J7YoN04Oc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ and Kyuwon,

On Mon, 07 Dec 2026 07:10:46 -0800 SJ Park wrote:

> Calculate the converted end once before the loop and saturate each advance
> at that end.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

