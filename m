Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70BE2606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 09:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QOEtRowE
Received: by kanga.kvack.org (Postfix)
	id 8291C6B00EF; Wed, 23 Dec 2026 04:18:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7DA4F6B05B0; Wed, 23 Dec 2026 04:18:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6F4DE6B05B2; Wed, 23 Dec 2026 04:18:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4D91B6B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 04:18:18 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C2FE9141950
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 09:18:17 +0000 (UTC)
X-FDA: 85574696634.24.0DAB07C
Received: from mta1.migadu.com (out-12.mta1.migadu.com [95.215.58.12])
	by imf15.hostedemail.com (Postfix) with ESMTP id 206FEA0003
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 09:18:13 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=QOEtRowE;
	spf=pass (imf15.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.12 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798017496;
	b=ohmvuzYUt/XLOljaTTD7i7US67AO9adOGFldFmB4gB8ZMGFLKk49GzNaMb09DCw9i/WuUC
	OHFSGgdaGsndds7WVs+kPSHHkNIRh+ibcz2mfLo5F44dSLlHfK/rfnYilro1YWKHQ4D6gg
	SLLo6lUwygbWswkrbNkdRWCi5lCsXtg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798017496;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qo4i4F/y0ooFk2Xsupji9L43WmSJgvHeHH92Joz4//o=;
	b=A2OYU1BcN/hibe5GOBt/a9tbYEUapMAeq0a4wfZNw4EgLOfQMu/3nLRv9ObBPeKQHcbpUf
	2nmtaA7poILeRDavpVhu161xukqlnFIspM6Dr6KdQ6an+U0aPQyfaCeEOaHHW79Ok/sVRK
	8TEQ4SS7z8A+CXHGKwqtHnwrTKob/uU=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=QOEtRowE;
	spf=pass (imf15.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.12 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=jZAC3z+syiY02fMRivyLJ+T32PYy0S22AAjdRAkv0hU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798017488; v=1; x=1798622288;
 b=QOEtRowEi5ACKdRrHYNgz1UikwL1rV1b/fQyjSOP23oIpX00iM6Rt7sM84fh/7SkSO5YJaIK
 vr3mfnxngqMojPrPJa+CPay1T2jKRuKBdAhDK0EaOSHtVuzqBTdGKv0hWKAMitnwoSVE0tMUuvV
 Fr07yruuGCQLtCf9YVVAocxE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 2c1cf6bad23d29fa;
	Wed, 23 Dec 2026 09:18:07 +0000
X-Mizu-Trace-ID: 2c1cf6bad23d29fa
X-Migadu-Flow: FLOW_OUT
Message-ID: <8630ba2b-0b0a-4f67-a653-a8866582ea25@linux.dev>
Date: Wed, 23 Dec 2026 17:18:01 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH -next 2/2] mm: move multi-gen LRU implementation to
 mm/lru_gen.c
To: Jinjie Ruan <ruanjinjie@huawei.com>, akpm@linux-foundation.org,
 hannes@cmpxchg.org, mhocko@kernel.org, shakeel.butt@linux.dev,
 kasong@tencent.com, baohua@kernel.org, axelrasmussen@google.com,
 baoquan.he@linux.dev, baolin.wang@linux.alibaba.com,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org
References: <20261223085442.2106710-1-ruanjinjie@huawei.com>
 <20261223085442.2106710-3-ruanjinjie@huawei.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261223085442.2106710-3-ruanjinjie@huawei.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 206FEA0003
X-Rspamd-Server: rspam03
X-Stat-Signature: cy3otmu9hh5sphig8wr339rz41tuw8qk
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798017493-114922
X-HE-Meta: U2FsdGVkX18mC/ZEjl9xVsJdQ6tOej0cuAPUicJNqejiQxZo41dilNLZ0mk4n1fvR8xfpZiZ5mM0sKbeHuGQ6PSS/MHxNDl0M9qCBdRoG5em5BTCvOcCIHGIEvSfN+n9LO8cUWXa/MxZKVRYtvvrCpQ9JmF8XmgInHEx4g3LS1QIuXSLoZ60pJ20HPVvXr4CbBI6Yqzlj96MkcCMFcaikY9aDOskohwm6cIHKHKRphYmYebgduR8yJ8iXEND9hjGBs3rJ40iDt4RgOVNYVXKNSaCUMJJxz1Mgro61FhAOteoT9VR7jQGN7+28xBHiFld2j2pkkxZcFjghDm3armrpA4eXDaL+rmtC6u85AKa/0UFcsf5wTfnyJg3w7NJfd2B73cbvAW4c0r9nLlBuN15Fv5JlPkungJnih49RMGPLzNM1mHJALYPwpUhXxs2pnqFHxTvQN3f2PVarnx1V0XLLYqyjMc5I76C89z3QykhmhQZj7S7ZkoHZT+mzcpQahwS/ZY5FNSHyXbAG5G3BHqKKwv4JRKAsiMBDzAB9qR/AheI076NUYb/2ra25Szjdo2IdWtyTl6HHpOkah9XAEY5xLdq3HVO0a0Fe5bpmqf0BDd4WOkYGAEWOzhlmiaVaPkhBGoZOKfbZlFf9qf/sP4VCFHhLIYDaPMn76DSmgvkeVLFI1Zqo/lhG27Psk+tokhgwzCsuEcWH01/N2uelSDuH/PwtqE8KpskQudprIk7RVLJwv4fYKV58h+/YtBAWLMGJ1Z/gY71HnD29n6LgUlF5FfdYUZMmH36VaFGSFZz0YeegoKV4cpjseRte1XbAZPeGvZbggB/Ywb4X1sBxAOSazpztvCjPMaN1p7a+hrCdSrGnTcUYXTfkAiy7mhm44UTVVBT9eAxvywxafy9xCQb3DSmJa2GdqmwKet4CA7FVtkcqFt6vJvYWnmkr325i1QCMfckkDtUUErMCXiKyZq
 wtTpmkoy
 cSOdi/Tvqc7zhUbp0os94nDqaj2tk5sKBqY+OJEnH7qUaHuaqjTmEqzYGjIflpLgYE03oVl8OX/exdLvm+WFR+caqZILwpFu8+qxTXxu9rrdLwHMpKCs44rwphicicXw2G4jljkCz15J/EzxyqCEF1dz3tQLxxoKM1IiXli+XM4sgrTYJbt79YoLKdj3p39A4JXRXPbrUwkE/HnUm1tkAsZt4dy61+VDWf5Rm13ZhiiDCvzx8jlw2tQAsB3FThdOyh7cdz5Gc6CBr3TADVqSQfx0uNnMLeSFHHDSzC0BFKsF0BygQA5xG/jkw+R+eC4B81h1R8YL8eaZUMd/cs/sStMcqcn5i/h59hloqHHlKxz0jMle8CzhWky74QkH7cJngOdF5BU+Iwo4RrxCwFhtSSYryIwOUHa7Q3qxq0vRWgeev4Ga7tsAeYzMSJKf37glh+B7NWIo2LF89Zgt3ezxDWxOLdGWi7td7+5xQYSEva+OLBoPidpoXW5LY+JV0Wk+YM7s7GqXPo7JgHkrtGcLqNcPj38gHsYXO/hE0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jinjie,

On 12/23/26 4:54 PM, Jinjie Ruan wrote:
> mm/vmscan.c has grown past 8500 lines, with roughly 3500 of those
> lines being the entire multi-gen LRU (MGLRU) implementation wrapped
> in a single #ifdef CONFIG_LRU_GEN block. This makes the classic
> active/inactive LRU reclaim path harder to read and forces anyone
> changing MGLRU to navigate a very large file.
> 
> Move the MGLRU implementation, along with the referenced-count
> feedback helpers, into its own mm/lru_gen.c, built when
> CONFIG_LRU_GEN is enabled.
> 
> No functional change intended: the code is moved verbatim apart from
> removing the enclosing #ifdef and keeping the entry points called
> from vmscan.c non-static.
> 

No objection to the change itself.

But the `MEMORY MANAGEMENT - MGLRU (MULTI-GEN LRU)` entry in MAINTAINERS
should also be updated.

Thanks,
Qi


