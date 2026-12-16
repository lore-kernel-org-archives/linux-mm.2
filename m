Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB1B6606A33A
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 12:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VL9UYHcM
Received: by kanga.kvack.org (Postfix)
	id DB9BC6B00EF; Wed, 16 Dec 2026 07:28:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D93486B05B1; Wed, 16 Dec 2026 07:28:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CCECE6B05B2; Wed, 16 Dec 2026 07:28:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B00E06B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 07:28:56 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 47B281A04AA
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:28:56 +0000 (UTC)
X-FDA: 85549775472.09.7FAAD01
Received: from mta0.migadu.com (out-35.mta0.migadu.com [91.218.175.35])
	by imf29.hostedemail.com (Postfix) with ESMTP id EAC0D12000A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:28:53 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=VL9UYHcM;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf29.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.35 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797424134;
	b=RuZraiKcRbkJTUyalWcGaZZvs+2PgkDIkGUv2wmJz8tjlYfqn8PaRhyz22OJ3dxBYiRMVU
	Iz0YH9Nn1Zq3UmjXdhs4BOTSaPXvZVNK3BlllVrA+E058COi9uv6PF+LJdoqf7/6SelIRb
	ex2JS01Pu5aPaRZ5ESbjpuQUQWv+ma8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797424134;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JFBlvdLtzTyPaaBFt9OIVG/Ixiz8klpPhaUuKNxCUPU=;
	b=pmP8bMD7pe8cdgyvjrAI5JBU0jWh+9x2T51yUjYHMj38P+iprLC6t8KvxsVfp6MU2LuYZS
	8xwLtz19c0wk5FHgWXsQKrx7n1j3I8xlUuHiuRliGSoczVfT8fgC7Cd2gPkkvTrY+jg+ZD
	lZY3xf5pguNrfGfQwmMLCbWnpleE5DA=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=VL9UYHcM;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf29.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.35 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=WuaVCXq83n5Svtz6bA5or/xXFrCfgS07FOGDZITWK0k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797424132; v=1; x=1798028932;
 b=VL9UYHcMB1wf0bIice9BrJD/oru4ytAKFZQ8HSnw0oyn+gkwwkOM99D1ySlK4wKQRnCJ9Y9P
 zPUwu7Ux/fWk/DGmS9B2bTDeXGuXcgLKdgyhB/xlBH4MFqjcsGnqDIGGe5TshTkHBo3h2i5FyNl
 DFfzDt75/Sgqhwu9eUQLxILM=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id ef06852c24dadac5;
	Wed, 16 Dec 2026 12:28:52 +0000
X-Mizu-Trace-ID: ef06852c24dadac5
X-Migadu-Flow: FLOW_OUT
Message-ID: <a7559979-0ec6-4220-ac96-3afaa8583ca8@linux.dev>
Date: Wed, 16 Dec 2026 20:28:33 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/mglru: account refaults regardless of the evicting
 memcg
To: Baolin Wang <baolin.wang@linux.alibaba.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>, David Hildenbrand <david@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Yu Zhao <yuzhao@google.com>,
 Kalesh Singh <kaleshsingh@google.com>, Suren Baghdasaryan
 <surenb@google.com>, Charan Teja Kalla <quic_charante@quicinc.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Ridong Chen <chenridong@xiaomi.com>
References: <20261211073611.3162162-1-ridong.chen@linux.dev>
 <4c75cd3a-b8c4-40dc-a029-6e23fbfdb6f0@linux.alibaba.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <4c75cd3a-b8c4-40dc-a029-6e23fbfdb6f0@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Stat-Signature: eczib8xhpbayp15nxf4k6xrtehtew9kg
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: EAC0D12000A
X-Rspamd-Server: rspam07
X-HE-Tag: 1797424133-694583
X-HE-Meta: U2FsdGVkX1/OypS2nJMpFO21jmkK2OGqjS9g7HU00ofQeyz6F3UKs8HwvxhFfMzd+FKJQKSM91SYsP/CAlFP7/dMvxhbSZ/0EmlcbpZJ6upPl/QruyGfHuAKcH4cGq1P5J8EkdK+wKZXtGNj2a9Vez5IW+D+fGQuWYwb4cZ7YBAJGKe22dEO4XWHwY2fz6LJzdH/PZg9mkt1PPQPSm+WhGiB6R7yYJ2tZ8LpdqhmKd+5iVFiWjTksfbdR4FuFKC6bpGWmneCHzgqxrVQAvn50OPcEhKcQswK3CDxLGlN9iC0Yl/lI2S6/VOKSNt0y9/aQbvCzK5QPHhmZ+V613A78owpyYNQj+ReKq8Wj/z8rJsOjzpQzfSHa5HAz+p9QTy9oeNMRwNWtbVooopZiyOAfuscfDRSp2CSqcU5CRVR9gkuAZ77gu+cZ47mVWQvSXS1Q00ZvYkNUj2f45r8h3tbYvV2ssFRk81Ig3gJjE0XQV24opTTvoNcJwpn92PK3Cqj449E99ePFOzuxL6KnLuhZY4tGeq8F8bSusJO/JOllbe84vlWgjw7FSeiBR8QcE/gPrGBuCyUbRCbpzSijEWgTBJ4DP1fb15Uf7nPmcn7NmLpMJpVLUjpIa5mS06NWI5c4wYocM0EqrTuMH3I6OiuOI7L0uaFRCWI1hHoVHZQD3zVCtEntUNCFL40eQtCGnU+n8KSV2bI0h0BxgDzZoj5gZvd5qw48Nkt91cfd7568gpCwtzrnnWRl2ynXdhF86bHiBaZEPbDFn4ujYRCQYyhVYtILVS4/y89IetcVdqRFNbtwm8uuu+KzXkWMJBMvmHdAid660boPI7xv3U5WcsYyvvMm8cxKUJrakyaWjdzeQ0cIkPB1c3ZLaonqKb4eCl74BX6H6WgZNWU7L3Gn+7ywTdgOJd68PRr5DTpfs/iHdTh/9pY8j9B89FdetvtRU2uZyTlFe8/WeL8uDUE2AE
 wTx7RP/r
 5LxqdwcDFhu3HnH5YNBTZcWSpbYEMGLYWvn3EK/7PjBEm+2edJ/zDO5krMGT5M/9rrJcEoQHNYu9cuD6SHJU/8wCeS3689lrvdzzI9HYhEKMYa/jkp0/iVQ14h9lQILPNC9V1ZP75YOuRjIElLqG2a4VXnNdj5OPxUxwvO5GqicyZ3Ynbm4JPI8pz+keexpW980ZAtabHqnUjvOjseLDGZWA9/T5BzZmeVy4dv8tV9xbU5hAej/4fVdXtVJ8A5G08agd1AW7ibnU9M5sYK0jbXr28XZbEfh4QiJQruSyE8qlFmfpi8juUj86EfAIHJGbfEbeI8LzFuxNmWVjCEoaSNYy8BiCU9I+Tud3H3jB5ZGbQkRaNTxAtc+PIiiNgHRicoHI7QZGFl7BBMNUZ/9jyUmNp0FjcQlZO5aEaQGyZ5nxl8PtwZCvuqa7Exbysp3yRsVWv6ddXGXEphGk6xDaOPBl9JMGeMRP2pxFF93pIY3lgAwqTUVW5AndyFe+YUE/00nvMdOste/zCxLFSWge41xErOEyqBOK6GuJO1UpbhNN5nanK8I/Tr5EWWQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/14/2026 4:11 PM, Baolin Wang wrote:
> 
> 
> On 12/11/26 3:36 PM, Ridong Chen wrote:
>> From: Ridong Chen <chenridong@xiaomi.com>
>>
>> lru_gen_refault() only counts WORKINGSET_REFAULT when the lruvec
>> decoded from the shadow entry matches the lruvec of the refaulting
>> folio.  When a folio is evicted from one memcg and faulted back in from
>> another, the refault is dropped from the statistics entirely.  This
>> happens whenever file pages are shared between memcgs, and also when
>> the evicting memcg has been removed in the meantime: its private ID is
>> gone, so the shadow resolves to the root lruvec.
>>
>> The classic LRU accounts the refault to the memcg that owns the folio
>> now and only uses the shadow's memcg for the activation decision.
>> Reading a 200M file in memcg A, reclaiming it, then reading it again
>> from a sibling memcg B gives:
>>
>>                                workingset_refault_file
>>                             classic   MGLRU   MGLRU, patched
>>    A kept                    +48648      +0          +48643
>>    A removed                 +48648      +0          +48643
>>    read back in A            +48648  +48643          +48643
>>
>> Userspace that watches refaults to detect thrashing, such as Android's
>> LMKD, does not see these refaults.
>>
>> Account the refault to the folio's lruvec before looking at the shadow,
>> like workingset_refault() does.  The per-tier refault stats and the
>> workingset handling still require the lruvec the folio was evicted
>> from, since they feed that lruvec's PID controller together with its
>> eviction stats.
>>
>> Fixes: 3af0191a594d ("Multi-gen LRU: fix workingset accounting")
>> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
>> ---
> 
> Good catch. But I don't think the right Fixes tag is 3af0191a594d, as the 
> problem already existed before that commit. So I think it should be:
> 
> Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
> 

Hi Baolin,

You're right. I built ac35a4902374 and ran the same test on it: a file
read in memcg A, reclaimed, then read back from a sibling memcg B
(with A kept or removed) gives +0 workingset_refault_file, while
reading it back in A gives about +33K. So the refault was already
dropped there, and 3af0191a594d only moved the counter before the
recency check.

I'll change the tag to

Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")

in the next version. Thanks for the review!

> 
> Anyway, with this addressed,
> Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

-- 
Best regards
Ridong


