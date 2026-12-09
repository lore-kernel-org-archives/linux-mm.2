Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F0794606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 08:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YESdE+LO
Received: by kanga.kvack.org (Postfix)
	id 75B106B05B1; Wed,  9 Dec 2026 03:58:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7324E6B05B2; Wed,  9 Dec 2026 03:58:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6219C6B05B5; Wed,  9 Dec 2026 03:58:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1C0F46B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:58:59 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5B67B1A034B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:58:58 +0000 (UTC)
X-FDA: 85523844756.28.7307D38
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	by imf30.hostedemail.com (Postfix) with ESMTP id 7A25D80002
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:58:56 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YESdE+LO;
	spf=pass (imf30.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796806736;
	b=Pq7pM5Di+fJz83P0OfdINKQ8iLGj5rci0Y05w3dGtEaE3NFXZh/8qDd+qZBRe4m4Qf6vzk
	HB7AkdjUq4BMrb/8JsqyvqPTxiEHdVhIN0JF20HB7O4aT3J9hpPEUneefB8OyZ359gt+6G
	D5Wh8NYVP6e9RrNnikJEdHRMq4SBTF8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796806736;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=H2uJ1Y5xnQCEBghwvwX30VC19KuaiCdjINcpSXuscds=;
	b=8AlI4de4YKJ9uzLzp1fZHgN1lrgUrIdEm7D3wdQG62M0MkOrnGDn3pH4SG3u3bECuMjE8m
	pJruGvuJtBfa0Z6ajZwne5yR/13jSb0dWQ7fsa+F9xESRyWNo1ifG9Aqsh3UNKDsEebNE5
	hdMf/jcmvH7NiA80nKHWNN/18Z4ul7M=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YESdE+LO;
	spf=pass (imf30.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so4350455e9.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 00:58:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796806735; x=1797411535; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H2uJ1Y5xnQCEBghwvwX30VC19KuaiCdjINcpSXuscds=;
        b=YESdE+LOS5W3dZsEpR8oqli+gt9+yxmaIEyncFwWDzVYPeZij0VbS1cjvtWfOrdoNj
         Pj4f4JJA9cSjnvm71103TYAU1Nspo92xPPaV770GRsRHR7pPv7zvxR9oNDQ1Dq/zQzhD
         V6JwxST1HPs0vvhQk+D2sitwC3Ok+BoneoljvNxSfoNKnTz8b9efCBZO5Lcsw3s9jcRd
         Fo+UhLEkw1TJZZIbcEWNS7cSbx9CdekiI6WfYDn6jRyKN7EU7Vc62fT/3+pjS/xiq/KQ
         wc+29deu6vOEZvIki5ObzOSsk8G6ghwr47JTeqv3CWadPrVyZS30cPjsjdSLVx2a12GJ
         wkZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806735; x=1797411535;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H2uJ1Y5xnQCEBghwvwX30VC19KuaiCdjINcpSXuscds=;
        b=bnHaqDYMN9N/pyCGZq9buw5wfoWYjsxA2YVe9FSHSU/jdEXDuwd2EJO3i4Z6pEBO16
         g9wUI2hoC2KmcGdXKGhV1HHNXrnWE5dgmlm6OJrcb5ZL2mvEHUeAB3NZ/QxEIjuCDRg+
         LL1Yf7BwEw+u2asOUa4jfpM/K/OmGAYbhkYDcFkazOrHAdoXuntXF9Frem7uw/NynpFz
         /9S6h1CTBhaSpzze5H5fq+4YWkEmzV12nRJmXnDkfG9k79R1NSaRMq9mJg+viPgfI7Fn
         WaryTnhYTw5AUzbplJ58U0cmCuALj8oiK8FhTayENiaUBTkbyZjpSdYTv5NdN2MyK4de
         rqiQ==
X-Forwarded-Encrypted: i=1; AL+hErHP2DEbBXo+mEQUB8wC4UM9sdHzmMr1nSnXaAV3pc6Lg/XmRjWjAkmRD9mC+gi5yhlsyHZUaelIVA==@kvack.org
X-Gm-Message-State: APuU4Z9I8hGG/w4ghSSGhVIJ0I81nQjB8RcWMiDw8zv6Y1UaaV13Kf9F
	2epZxSGvnZMi4PFqm8cl7IZVOjhqcas0o5jo4BqCJERAO4vGBkcQ0vV6
X-Gm-Gg: AZFdTZcz1rPNJyesHsuwQt3VS5Lkpas1w4aaQz1FzjhOiZ29LifMyDLPQ8F4wii5xVC
	cyy5+IONZHSzNh7AUzGaiu1fu0k0rfFNyU1mYIBR6Za0jHy4ZM4Vvvao66RGm6fp+CoCQePERh6
	ID5qo1lmCH2XLw8R098/P72KP7tn1XTJxn4Ew0htWfcGya/IPpVvzXN5KNECKwZGHbnX77IFbUI
	R6MRfnxUEWESoW4EaBSHx2iyjR39r3QQ7J0N1J2X9M9SnlOzmhbGKST9kcIt8Dz7ju5Q3iu1X60
	+ZyEYUgS8YmNaGcbI1UwMhhQ3rK5g7NtZrENKRcuhTRBmCpaFiFc2WDwpBqXNsYpzmNx/jTHIX1
	2BnwMnvOBFxt7QJxCG+yXgHAno23PQBJr5hXc2LWlxa/4pQSXnJA2xjZx7z5FmASYCual45Tce8
	uIHMBBR4Wij26yJrfBI90NnIQ3VX0MCfDfF0tP39urjFiSM9gg7fb+sGVlqASkf1KLDQYWDC0jS
	BSbmNtIreNq7qfsarp1cBuWJxMQZaZuGSoiCSdN5IOdjYfIkPVG5FM4QFMaKGNWt2n54jkm654o
	PzPBUUHeXa7BD1rvQs1I1MnKa23OW0wFlI/TpYR4qz4jLJJg/d2+P/NKwMbQj8cBxiMSFJ/1d/P
	j
X-Received: by 2002:a05:600c:8b28:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bc0ed11509mr37203885e9.18.1796806734857;
        Wed, 09 Dec 2026 00:58:54 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11cda50asm23038865e9.5.2026.12.09.00.58.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:58:54 -0800 (PST)
Message-ID: <58fc373a-a6e2-47ac-ad10-3249d86593df@gmail.com>
Date: Wed, 9 Dec 2026 09:58:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v2 4/4] lib/tests/slub_kunit: add a test case for
 kvrealloc()
To: Sang-Heon Jeon <ekffu200098@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>, Harry Yoo <harry@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>,
 David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>
References: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
 <20261209-slub-calculate-sizes-dead-return-v2-4-cb6b2be5e5db@gmail.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261209-slub-calculate-sizes-dead-return-v2-4-cb6b2be5e5db@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: mstw7xu7en3ffnma9j7mpdfozeyma9m8
X-Rspam-User:
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7A25D80002
X-Rspamd-Server: rspam01
X-HE-Tag: 1796806736-8644
X-HE-Meta: U2FsdGVkX19l9E+RNn81bo+BhNObvf4LvchUqmpCRSPCrtCoC2pV6zcQStmNOO8iAdcES0FcgkYqx1pNqJPrj6FXfA5xbZAWEMyo5tqLZRDF6QVgN3JHaTGs4WBBpXscuyMfFpEhnOjzjVhHLIrkcMFKMx1+ck3yVzFYLzNt+0/TMjUERzGTf0i6pFK7D8LW4DfhUXDBlI+og2Ng+IcxrS5bKrNeV8dhZmuPMuGc2wjJVjeXBVIN7Cs0xD+6AAFrnmF0g2NygsCESG3b1MefAysnNsOHfLpngXDrd/pTLiC4Jm/aV9f1AdKp4pBnQ3w0TgUyz5j3ppdSzQNvPIAIH3hkAmubmyAf6Z13bN0DcyTjIkhLaWv65Vc7Im1ckfH1rdAdxBDnVw6e6Th9fggwFkODUIMcin1iIG+UJgeVtlGSI3RHpy/oYMiGFcVEOW06fPN/Aw0OewD68OGCKAYRLxt50YJcVEnSClPSfZ6KG1JB9d4KciZ6av7tWT7RccUbCkEgWPhH82uY/or508dvvCH06C/o4QiisdJ8YB96AqSszrp8pgK9FsHlEend2/KlaopNhX0Corc5KkywaW27zM42FbYr2vqakuYkmJmWYwczYlFs/B/55K5PQbMIMMA1Tqove8jggtxiOdh1WJMeA3ckbqFyWJXrFpL+mAKLKnQwWKIqxGL5OMe1o6FWwlif0ShCWOzkhB4rd3bUhehR+yhgX6Q1T28KtA4jDgqHPcD4Izy4E+SMjepWkJGOaXBInWwdd/EM6++g4kMbhvTmsnRpiyXCu4jsqRMV2RZQyBDMCCgksVEl8/76o3VY2qzYv4zenumI8JRE0eqP00g69Rs5VcsePfuTCKbWn5c+vX2tNEBj+RAEH8N0zQxT7dCLvZh19/wg41ecl4H1CTCz1hK5bS3yUIqI7SN96dfxW9amVAEQRMCR1og1m+VKmtWfPL/ydjX4vtdyHFfzpJF
 K6y0+msI
 UlOPzNX5xyigt2vu4etDBnhADkaEfVONwneYQis31X9xI8FaKlaFPq+YE5FR24lavkudX14m2HyQXMMyZV1fuOQYGpEsrDSQlKPOfgAdX6oxKGc4OpuuFoGcrXrAb4Yh0pQeNhr111yTVRk9hQpZYQA4mhHgwlY2Z1r40sOzHTzxKSIx+A1fWeA+ibrE6PrawgwLYHKPgAkG8DKl0Ltzqzn/lSpx67evCby2oj8KHSw5O3/UMkyCPuu4na4LNMSfdIfjj38qzWPNRlCMEq+KOmumeY/Sfbb5/JPKdM0R/mD6mRH1McPzhVOAgi5+5yxp8jvpvdguF7HsGmfiM1Z2QzS6lrQNyZLUhIXmfUOW/5S5UyG0jrWyJ9WKH7V/byP1u08JX+SS84cnBXC+6SBvTufdZlZLnntOXpqB/vfTItx7Cn1sZz7E8g+DV14ZkQVaqoMICkd9uSBeBdsDOM2eHuRxPIozrsIw4RoerqvL3Oy4Jt2nfzVLQPcO4xgP3cK8sMyLbBO0403WcdgNRuFjH9/vaZVCsHlizkWcKZComeuN3rUsEWZHKVbv0xoXry1UwHgLePB0DOAOQbBBsHudyF5f9esxYgMFjmgs36kzYmWH/xR3CKwjjslIQUCHF+rkBkx1DCCYF/4VQTIj8J30OC38iIxdhYG95A+jYe+K2att6b8zVkrInuviWsYRuoM/cFhOfRaIP6m35qR8f4PIMVlq0FLldO8JsxDk+B32zfXO2JECU6J/Hqmf+lYo5oX4UsQuI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 5:58 PM, Sang-Heon Jeon wrote:
> Add a test case that kvrealloc() zeroes the bytes beyond the requested
> size when it falls back to kvmalloc() with __GFP_ZERO.
> 
> Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>

nit bellow but either way:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

[snip]

> +	p = kvrealloc(p, KMALLOC_MAX_SIZE + 1, GFP_KERNEL | __GFP_ZERO);
> +	for (i = 48; i < 64; i++)
> +		KUNIT_EXPECT_EQ(test, p[i], 0);

nit: maybe a KUNIT_ASSERT_NOT_NULL() before the loop?

-- 
cheers,
jose a. p-a

