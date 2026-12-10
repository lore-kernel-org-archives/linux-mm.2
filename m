Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87BAC606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 13:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZDc/uqWL
Received: by kanga.kvack.org (Postfix)
	id B0EA16B082D; Thu, 10 Dec 2026 08:06:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A97586B0831; Thu, 10 Dec 2026 08:06:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9B51D6B082D; Thu, 10 Dec 2026 08:06:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 74D5E6B082D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:06:28 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 17217C073F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:06:28 +0000 (UTC)
X-FDA: 85528097256.09.3AC2303
Received: from mta1.migadu.com (out-87.mta1.migadu.com [95.215.58.87])
	by imf01.hostedemail.com (Postfix) with ESMTP id CCB974000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:06:25 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="ZDc/uqWL";
	spf=pass (imf01.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.87 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796907986;
	b=eqGqrMnwK3B9uvmvThKxiaTh6+6OzClO1zu18scD5ydv1jyRVYFaJzoxy86b/+wkh9Fu0X
	WLFpZVQk+U35gw6b60ZglbGMkmN6kYMOWqKe5uuHmzSTAw/03YeYED0M4B6/SQxT7IFNHs
	fYPzjEOxNScVLGh9xAIlmD0X3ID7CDY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796907986;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N8RtQWAA8git/zYEfskC6Yv1ihrBFWM3ILCdStPhdp8=;
	b=7xL1dXND65cYHTBOtBKZz8znmLPvBjobAIXfG262qFoKoYm1/QcPYviYEYmefzOxyrNr97
	rh3Urx06p3fopS8PkwtPAz0knbkaUhHXJmCHidxF2ojRRa2+92NCbWwnH4/TdrmXQ0Sp0T
	4FIRzqr9D/H9xYawCTJjZJL2406QXnU=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="ZDc/uqWL";
	spf=pass (imf01.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.87 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=DJt9QudoIv9opBO1TfufbE35ILj3bfTp8UcGUvzMckE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796907984; v=1; x=1797512784;
 b=ZDc/uqWL01kXMA9/MQFN8/MTIL7H00I0mZM2JNmKrKY2U8hbhX+ziBHszjt0QguFU905E1rj
 J8HLMNaxzmtT8X20P7jG0TXnkKcRC2JLtQnvJcQsI+bEKd+6dP1fqxU8JMxcsFfAwhfHIGQsj1x
 AhEjsoq5NDTo8XLo51SEFVEk=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id f59267e9f5e53cfa;
	Thu, 10 Dec 2026 13:06:24 +0000
X-Mizu-Trace-ID: f59267e9f5e53cfa
X-Migadu-Flow: FLOW_OUT
Message-ID: <2ce91cab-ab63-4299-81d3-5fd2bda5e403@linux.dev>
Date: Thu, 10 Dec 2026 21:06:18 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/7] mm/vmemmap-optimization: move folio vmemmap remapping
 helpers
To: Muchun Song <songmuchun@bytedance.com>, Mike Rapoport <rppt@kernel.org>,
 David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Oscar Salvador <osalvador@suse.de>
Cc: Muchun Song <muchun.song@linux.dev>, Lance Yang <lance.yang@linux.dev>,
 linux-mm@kvack.org
References: <20261209113010.86993-1-songmuchun@bytedance.com>
 <20261209113010.86993-5-songmuchun@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261209113010.86993-5-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: CCB974000F
X-Stat-Signature: dpe9eh311dxrkph9m3ohni1w8ryu8aoa
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796907985-573579
X-HE-Meta: U2FsdGVkX19KSgWjMEY3Qovu9AFwrWzD73+hWzY908BgKqmqBR3gETvmpOWm5b2VOjHEkIBkcYS60DtEnNZJYG4/NwJ9WBjTG8IcAnyuLYoXHM0Zkxdr970sxwv4Zl2Xq81M2oU1IVoCp20Q6XRyg+0TG45dtlqavAnsJGIlSlfvoW7GtQWZEeBQmxSHq88JPK2KxGZkVjqxD2yo/3jC5kS6/QfiM3zin+h7q+zBIMqjnlEy/GN53nOCdB1Wjeub11KATksozgjQTcOb//0xNQ/XquMoUN5XhWAF2rJdenbj+WpTpI/QMKGHABHd3+aCfjgdnLA9D1zs0aq8p5q25Vqsp/S73dwP2ns2goZZ0uomExkA0AqdBWa5K4/0/M923w/VE8bBIzi7SFwjy4/Pj7kNcIWN3Qn/jbWAx2vRRR+tbCzespbDB7ETJud7WyeNET5pJc0o0uJ6LLTk3YVYXFMNjtNoorYQHWXy8wOdn/sM1f8xtfR61+ZyAfUCBqr5vX+EiA1H33mLYirgYPTThdZUa8be+EaB2oercOSRS5m5bV0bfOCTRl3LXBa+AaDACIMd0Fqotl4Vw4SdXmMBaHxz6Cz0snZ0nHvoOPZ/MRIcoZDBSxTtZCEC3VwqlqOJsvzyYtJ4h+7LFEnB/UtD22gYlvNwbonzW4lXzTRGJkyYd615y9KjSjvi8K7fgzCxThEWMA9dNbQhgA0QSfhLhakyZlNaa1gvvbsgQ+1f1PnbTUT3xRon+unFJcen4UDozwHtceVhQBlC7pCfrppU59ry53gEBjaTeY5fPcT07SL+wLTIseTfaJEN9Jw6GeNmk8G/sqHCjYOJok02sX4H3cpbEiOm1us3ub40+biGpC1nRgjjtUU6QV0lkB79ZiD/82JqCcimrxERVbKSk5L4TEQiNo2o65YY59bEM0l+k49YcQrzPTKGswbOyZ5XPi5aMcLTa0PaPQoaBOVIsAR
 yKBlxejy
 VqokLMBluFrt7i5d25oY2pdmAOIc0OSHkqaXe/iVWPxGHUmeMF3P/vW69MX5DIZla1m/gus/RSLTMO52zaxbOkKyigU82uiqXgVtLIshSnFV6ZQsYYdEfTeuMXCP0eWzxuddEtqCm7Izzh1RHU3+5TTVtIc71J+FtGpnJCzC+CWY9os1dEmNM9VNGODjV9oTdFEZ3REwRH1JMDv1MtyoG+87vDWMfbvnxKUpnrh9J7UWQ1iuDK8gJ+JY7inNq4G2eZlBFzeeSnzcwULBEAcMXn4TBf8VtJ2MYOK8zq1jgo05iqZ04PL+Flnkqw70jKOwz5LOOBlBQ7LLqXCMSlav+mMniRhf1ms62Ut4o7FbYjzS/bTLT/7m7jKARCfKuj+JVEaLUzRd/auO7rdkjLJv9tp5pntZT/jMesDQstjldFmv9G17jVq3JAZDbEqYFAVK+YR0eI/gR7Ijzh8jSr1NscjZrpyEZLKvFTGDgkuTeq0bM+eB6GBeRohga8Ynaf/6uGgJz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 7:30 PM, Muchun Song wrote:
> The vmemmap remap, pteify, optimize and restore helpers operate on
> folio vmemmap ranges rather than HugeTLB policy. Keep these mechanics
> with the common vmemmap optimization code so HugeTLB-specific code only
> owns the enable policy, HugeTLB validation and entry points.
> 
> Move the implementation and its locking interface into the common
> vmemmap optimization source and header.

Make sense.

> 
> No functional change intended.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> ---
>   MAINTAINERS                          |   5 +-
>   include/linux/vmemmap-optimization.h |  32 +++
>   mm/Makefile                          |   1 +
>   mm/hugetlb_vmemmap.c                 | 400 +-------------------------
>   mm/hugetlb_vmemmap.h                 |  24 --
>   mm/vmemmap-optimization.c            | 404 +++++++++++++++++++++++++++
>   6 files changed, 443 insertions(+), 423 deletions(-)
>   create mode 100644 mm/vmemmap-optimization.c
> 

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi



