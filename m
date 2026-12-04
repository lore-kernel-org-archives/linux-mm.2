Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8EFE2606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 14:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=BLTvUXX4
Received: by kanga.kvack.org (Postfix)
	id 8DFAF6B05B7; Fri,  4 Dec 2026 09:03:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 88F166B05B8; Fri,  4 Dec 2026 09:03:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 756F96B05B9; Fri,  4 Dec 2026 09:03:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 04E616B05B7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:03:33 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B1EAD4028D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:03:32 +0000 (UTC)
X-FDA: 85506468264.16.E066643
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	by imf13.hostedemail.com (Postfix) with ESMTP id 93FA82000D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:03:30 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=cmpxchg.org header.s=google header.b=BLTvUXX4;
	spf=pass (imf13.hostedemail.com: domain of hannes@cmpxchg.org designates 209.85.128.181 as permitted sender) smtp.mailfrom=hannes@cmpxchg.org;
	dmarc=pass (policy=none) header.from=cmpxchg.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796393011;
	b=POi38VjuxZG441R8ChZd2k26vuVM9suSN4pOdn9oymv+9hIaVcJkPOrUrftB69kpaHbILj
	LneTgsvG7v2rd+v0hjCN0YX4LZg6iBTi7JQWK3YYiCCpz6409eq6nVTss7IAPUd7aOJN2m
	nd3G2QkGMiMhsuPfjAq/EQct+cAPx0A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796393011;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9GssfkuMGb4wrhpEbEwLqAB/nsLgsTHBOULzF6uGB00=;
	b=WPF6lZe75zwM6x6qURS2yYMr9NeF0BXjGNTVlmr4Qy+xfMp62rAlbrBOZKjs26lX7TNgCf
	V0JmUwfcfVg/Op2Aq2xh8BgL1Ov8GjydVtdeE6HoFJS+RdzeZkaXDAQtFOrSD4jq8CUmNx
	IYAjxpuIgfYsjVBeJIW3ZPUNJzOKITo=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=cmpxchg.org header.s=google header.b=BLTvUXX4;
	spf=pass (imf13.hostedemail.com: domain of hannes@cmpxchg.org designates 209.85.128.181 as permitted sender) smtp.mailfrom=hannes@cmpxchg.org;
	dmarc=pass (policy=none) header.from=cmpxchg.org
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b0dba37a7fso5666917b3.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 06:03:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1796393009; x=1796997809; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9GssfkuMGb4wrhpEbEwLqAB/nsLgsTHBOULzF6uGB00=;
        b=BLTvUXX4zO+rG+rCgfgJS3M5B2kSNJVxBzOMrSYgycbMjcOokobOYMFXjvpNfK1+N7
         2e2YRgpc8pSghdA1UEbpxvny3id+zLPunKOVAr3cNF70IdqLXuWssyc4tV/bhaE0YxAC
         T+PZpA0RVNQyjQgnRM96NQyB3i6+39mXZI2620giyGrbvYL0MOnUpgwe8hrBxw+66YRM
         NSTaOs624fkS16Gz8XKoBi42NIpDHZ+pqnrVLLo8veFjViYaPu7mydNROlChJNY+fvBb
         NbYizTM6MQAC5EiSL8w640hsTN9QLDJ9LdRg9xdR0eP7iZASNRajWZO1I8Juu2TWVzH9
         Nmng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796393009; x=1796997809;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9GssfkuMGb4wrhpEbEwLqAB/nsLgsTHBOULzF6uGB00=;
        b=a4/ZrDPO+/J0ZNM/1vwJeuy+iTOSLOvinVBURQF1zgIg3DDjXh0g0m3ozdSlVOuL4h
         Ke3kfE5wD3tN5xC3wYg5Kd+po4MtbFu6oZoToyET9saLXVm/7jAD9KaxrrP56BjTuRuL
         roA2OJw4M3g1MbVPMXveni99pdNjr8RmmHsyOMCxRyJaxte5jmhmVCXYaESoVUAivDuX
         s4rjHPQkuSkclJZ6Wp6WG+X7SuITVaDy8OdV5vsCGaZqLFLC3yqHXLE1M6WVe/yMgkH2
         hmFd2+dnIJesDf7ZPsaKFmQAwnjPOQv2nV4Ck2QhTlAWIMoO8AwRoZf5xNwL1inNTtnj
         vtmg==
X-Forwarded-Encrypted: i=1; AL+hErHsl0R8xFoLfeUxV0QqD//OQyWJKO4zlaOOiaPNq+XXDssieFIUPwJATetiwiIB3ENaZIPjfF0A9g==@kvack.org
X-Gm-Message-State: AB4q+uFoDDtKKoplTe8swZuJRsHQEGCEOXNZTFkHlVAc+kG0TRMyq8Eb
	vLTZdcXqOEuZcuALZSk3uSWhmLDklLLfG7UBKDgE/aDQbmu0Pwi2lcuMZfyGgIFweHM=
X-Gm-Gg: AZFdTZcGIhSdUYhurG5Ixm6mO+GMut/nYEB7BM5fHwAwdiKE00g/YckZeVzurfKzG/a
	A9K2FPuWEjbMYKls2G8TCFvEu1H4QOMUhzjqKApuWEdvqDHSjEoxPZY0FyYP06ImOBtw1TLx34X
	OvBBehjo5Ge++iN4nnZGpqDunHTujeN+vjqLJmITn9YdP3QyEnHfMz0T9f51B+E4I3EE1klnsU7
	JT4F/AMWsf8QEcqFYn+JqjS73pn6cz1dQ+SskG5UIaPAFjtTHz4PTfqgnMP5dxur/jQo3MONvp+
	0QBJzXwTvnk1aHuYf98uZB9Hja3abPmE+au4OZvNipKKgR4Pa+MX9XxONLBHfKbRdKbYIxZMyXT
	RSagMHxUkolPL2K4WjwKYZFuBDoXXV6Xgnxp3pvc5TobANsvb2oq8FzS2SNH66Jj63RJJPpL7CV
	rNY/fSTec85wOHlc4diLFb0DgAU/wRx2eTOf3NG1PImmMP5/BDd3pSwBRnkkQ72xIKUOQKtpIdX
	h55P4oDCnGjuiHj2bnAtqQH25bGOI6k5fGA1JPSr2aQr0oiCXkdYnOQbeksV30+HYTg5YoKQ0vA
	aS+lu5J55ZzRGg8VYi58sa2leg==
X-Received: by 2002:a05:690c:6806:b0:8b2:ff8c:63b5 with SMTP id 00721157ae682-8b660d78611mr9145397b3.46.1796393009344;
        Fri, 04 Dec 2026 06:03:29 -0800 (PST)
Received: from localhost ([2605:8600:200:dc6:365a:60ff:fe62:ff29])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660869004sm9808797b3.10.2026.12.04.06.03.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:03:28 -0800 (PST)
Date: Fri, 4 Dec 2026 09:03:28 -0500
From: Johannes Weiner <hannes@cmpxchg.org>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Down <chris@chrisdown.name>, zhangjiao2@cmss.chinamobile.com,
	Alireza Asgari <alireza@asgari.net>, cgroups@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Hui Zhu <zhuhui@kylinos.cn>, stable@vger.kernel.org,
	Song Hu <husong@kylinos.cn>
Subject: Re: [PATCH v2 2/2] mm: memcg: fix memory.high throttle lost to u64
 overflow
Message-ID: <axLIMApn3qztLsYo@cmpxchg.org>
References: <cover.1796367145.git.zhuhui@kylinos.cn>
 <32198723709067dfefc0d7048e03586a25714453.1796367145.git.zhuhui@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <32198723709067dfefc0d7048e03586a25714453.1796367145.git.zhuhui@kylinos.cn>
X-Rspam-User:
X-Rspamd-Queue-Id: 93FA82000D
X-Rspamd-Server: rspam03
X-Stat-Signature: q94fnx4pcm4ajgxmmq5df6ob7sctg3mn
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796393010-243242
X-HE-Meta: U2FsdGVkX1/hdLY8zjWvGSF9e7bY7uCr3rrEzFnycuE+mw1f92uSWdyAQIUXFZBVNE1S30UycNnQyG85u91ruV/vE+8OUZlj7Uax2T3wZf1igUJThMDWfC8dy8pf6Sfr1hYmuWzVgbBdhBXEw7j958iTSA+4EbltqM+ch8FLBjRaJR24Ltp+Pl8g/6e5VmZC3HwatdRm+MIfxAmtrE/vZ4LOAmRV6N4Ue7VleTcG2oF4SnthUDPmgubZ/spiXtg3FNpElmtEhFofkC+u47+Riggz8Xap9Dh07hd5TZUb3aP93vDiFRABES6jbz1OrSJUJZpaSLMHdDnTCWAIKCjfs3xX1Kn+B76eS0UCr/PoId08VmOtgN+f8syqEzkqOziwCB/tJqQlYvEdr4+KL3Kf4boggBsw28VUIf7s/rYKHrWSGI1WP1c0qD/RJdqFdfBZSDULkQrM+Exy5CbbCODQtQGPR+VWop+X5EbxA4FDE42IapZpwkDjvzWKa9lF5LQXbEc5sRVNIUvMy4QQ56wnUHIRAQa6vLmPDgimcVRd8/9ioHKKHI0qxUD4Wu5HH33oTZGTviVQ7WVnKKfOlQS+XBu7GpFwG8/6nyp7WfgxI7fp/VJtRuKa5AoCNdhFE4pT6TA0pvSvU3NhUf79G8hg3dQQmRKWBDIRk19PkfNZ6O9ih/xjSnpNCZKPe8MSG0vTJ6Sc5ivEFzoKkJqzBsVAT1avv2HvlHbsBgfXv6M/Dju+PnUyQxIFODIeebhBUxCNdHn4ZxpvdR/HWtkza5duimaXGNTweU2To2VcgucVjp+ItK8g143fIa6s1yFB9GGLlJMWS0j5sVrsEZp+U7UW/Bq09KRGNYNGXTVcExYw9kCQJ9p0BMApagKvZuoIAj1s1DhsKubWUFGx2PwC2EMnMSAIsDVnv0Rugu+kS01ifIcPJC97aiVZg4HyxAFUvAqaavSjL9ycmibYwzA1YrB
 M6rJtn1V
 lLuARHLKN372GMj+ztndNfT4kvAe809JvcUNBEjvjmrevQhJUTR9VRkevSDLsiZVA1H7FjAmd93dBIP2XFjHxvJOjEeGNit2n8bMcWZ8ZzcAyShyZyL29WMHy7UXR5/lg+fD9d46OqsqoIuCt06bFbB/eVvoVN/yPjysC8SNgKbf+9RJKp4XmzCZ8699c+aSUC8bdkWOY7naBJtl7+l3yi9BaUrVUQSLfvWXSj6rUevIaorSzbvxOH2UTI6d/0HXs5iye+337Ly2nsGBX8NsupCI1RUi2gmP46fnmXJEX0jGQUI0hyeCISXbgs/i4CkgDzNfPPgUh+q6kXk1PPxNbXO56/9T4oXOpWghujMyCirXUSddD+ez9Ws6sWp8kKZUBT+7x8zXMJXg5jWLBXWkUkUHWXzhVjYR9hPYuWFQG9YvtX+SOw3QsgBUYe6fxJ0I06gibAlsOlfPXOdCN0J5zofsGK0Ke7fEr4XfGWFdNAqYJPfc406g10ePv/mfgKpHQ5/7c00rUAiOskAiNAP3/vT7DU+8RjZ18XrBHCRLnhfcS11d4/74q+h7CAHlMhD7fuDfDiknEAjVOD2O5jK/AmIhAi7V+plkUVWrcPEro1OqLU3+glA0tey/ali2shij9721lmS83MyZXczuO6IXRxILrkdkEjJUwHDRhURTkvd4h05goBUlHPX1kOHqpN/ZWEZw6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 03:18:20PM +0800, Hui Zhu wrote:
> From: Hui Zhu <zhuhui@kylinos.cn>
> 
> calculate_high_delay() squares max_overage and scales it by HZ in u64.
> max_overage is the ratio ((usage - high) << 20) / high, and memory.high has
> no lower bound, so the product wraps once a cgroup is about 130x over its
> limit (at HZ=1000). The wrapped value is arbitrary and can be exactly zero:
> with memory.high set to one page and usage at 2049 pages, max_overage is
> 2^31, the product wraps to zero and the penalty comes out 0 jiffies instead
> of the 2 seconds the formula calls for. The caller then takes its
> "penalty_jiffies <= HZ / 100" exit, skipping both the throttle and the
> reclaim retry loop.
> 
> Use check_mul_overflow() for the two multiplications and return
> MEMCG_MAX_HIGH_DELAY_JIFFIES when either of them wraps. An overflow means
> the exact product is at least 2^64, so the delay is past its cap even when
> nr_pages is a single page, and the caller clamps to the same value anyway.
> 
> Song Hu reported this and proposed check_mul_overflow(). Zhang Jiao posted
> an earlier fix using an overage cap; per Johannes Weiner's review this
> version uses check_mul_overflow() instead.
> 
> Fixes: 0e4b01df8659 ("mm, memcg: throttle allocators when failing reclaim over memory.high")
> Link: https://lore.kernel.org/all/20260818012115.65838-1-husong@kylinos.cn/
> Link: https://lore.kernel.org/all/20261029073857.974-1-zhangjiao2@cmss.chinamobile.com/
> Cc: stable@vger.kernel.org
> Co-developed-by: Song Hu <husong@kylinos.cn>
> Signed-off-by: Song Hu <husong@kylinos.cn>
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>

Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>

Andrew, could you please pick those for 7.4 still?

