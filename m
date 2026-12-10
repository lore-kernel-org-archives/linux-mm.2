Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EC212606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 13:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CXSo08rm
Received: by kanga.kvack.org (Postfix)
	id 16D6E6B082A; Thu, 10 Dec 2026 08:04:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 144E36B082B; Thu, 10 Dec 2026 08:04:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 05A656B082C; Thu, 10 Dec 2026 08:04:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DB90D6B082A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:04:34 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 812861C3F6F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:04:34 +0000 (UTC)
X-FDA: 85528092468.06.2CDA99F
Received: from mta1.migadu.com (out-66.mta1.migadu.com [95.215.58.66])
	by imf17.hostedemail.com (Postfix) with ESMTP id 6AA1640024
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:04:32 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=CXSo08rm;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.66 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796907872;
	b=0iTUB5C7YaQ/bDteibiXact+uvYlxKRBGQPnNLCBNnso5epYdWgtIQgHdNGadEaSVFzaaJ
	wnns3+93karOWCk08F6KAKye0LzGlykuRM/CutG7Hw+9yEvNeCPxs0vy9z1HU7zU03MWPH
	VI1DAaWQgxMxku66HgGsQpfEhSv5OlI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796907872;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QCrdr5vWBMAOAL5tAHRiUFYNVi/as1Cl3WShlF04Cf4=;
	b=Q34g1xhh40z5LDkmYgSMRx98fyojdLdYiZ6RzO9fsv0Cr9ts4nAcrxSNjNKc3GeJKr+HuE
	fHe2VOmTu4LZFezAD6CEI5i+LLgSjgBys3z/6VUC6OoGnq7j4y1kKssCkVlIgOVNf+auyE
	7i951aO6lGikpTunfd8Hfe/dBzuYWGc=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=CXSo08rm;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.66 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=ir7xv01Ae2b6cN/RYLNXjY5uoAGhpfU/AYNPIloV6jg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796907868; v=1; x=1797512668;
 b=CXSo08rma6vs14KItOQkehf4CNmqAYD6qBNpgtZD28OF6LXAAuGBazhzXSHSL9P9MX1/QBiZ
 lyVhryPzvlX9XhAg2imkTvDxOQkgk9LMh9phz4t1DnzfBUFDx+AQwpHuywH6Zq9u8XPy6iBiyZy
 Rh0J7iY0rB8TsIOnGRW4encg=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 781573202ae62e79;
	Thu, 10 Dec 2026 13:04:27 +0000
X-Mizu-Trace-ID: 781573202ae62e79
X-Migadu-Flow: FLOW_OUT
Message-ID: <ab561c49-154a-4b7e-98f5-8cdc1f743bd6@linux.dev>
Date: Thu, 10 Dec 2026 21:04:22 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/7] mm/hugetlb_vmemmap: rename vmemmap remap lock helpers
To: Muchun Song <songmuchun@bytedance.com>, Mike Rapoport <rppt@kernel.org>,
 David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Oscar Salvador <osalvador@suse.de>
Cc: Muchun Song <muchun.song@linux.dev>, Lance Yang <lance.yang@linux.dev>,
 linux-mm@kvack.org
References: <20261209113010.86993-1-songmuchun@bytedance.com>
 <20261209113010.86993-4-songmuchun@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261209113010.86993-4-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 81mbd6pb5d5s18iati3ak7roji17dfj9
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 6AA1640024
X-HE-Tag: 1796907872-830439
X-HE-Meta: U2FsdGVkX18Ss0rKM1XNik/b8kZa8ZRhDRG9TcJhhvc+o4SyrIBcHpvtXDzLNEWKMaoumAdnlUKRFu0OZbMxjVMU9ClsREjBAWmiBMGApCwlQORoYaNyrKbjOqk6MFSZMWrJocPfmVkHR1oJHKnwik46m3kSEi+XNE457M0AGvpEOahJyuAEU1+fQJEI251im7zXFYfm8vbKowHbcNpZSvkoT6dBUuxYCXFyYN9DEA5c7+MVj255+sPDdm72te63lM4D3jUUqgrObBLuDcCapnxqqvoXCtm+sh0JDaY+cSg21lxpYSERHFqyPkV0fw1Ct41SdpZTPlrnhRHMveV9o4vPcxA3Mdc3gFnaGHjUBsn7f7HfUldrD6T9t3z+4h/Yq33J/SbfGRJfFBdlDdpOpAzERGa1tCc2uXEF3NM3TGn1kvXmQSeZhHge+FICGLkw8yD61F3to5Hzu//5Pca8NxDzt7NE0SVC32awpq7p0pfamm3vYX20FdjIn9zIf60yhwtELiYU18+Bb04XIh5Fn1lmQCHrY1zOvDxKO4+8zM3IoBccsvaLvMy/fLyFYm6uMoCYJFbfDZvmLzazKV5+6IbXSOgEkTdXGyD2/EqP7cHLZgfXzXDh7MbBMUfjWo8A8sR3BRph7lGj+m+2wlat49f2rE/4F9g5bMIvlSnXG94VGI6tR5Bg6OBYVr1LOm0OBaWMspfQg6hhHsr2g1V1IvE0lyAarrwnO7FLp875MtY+qK3s43k5F8LFMX2NFamlQUfkZnZE4/eyBwyF0oExfyIDaEE5an9lFj9Oe+I8D6PO3c5Fm7ogco/ETrqcezWwDYBrbOm1MHaMNLCZ0eih0j8NBE/651aUXNrUcDtb+bnU+YnwhV3LJnM+H/qAE2kOZRJf4uwiAJEfHT0wMBgXegt3oixcvTz7WTv1CkZZhZ5AbMBJ6DBQ5HA3ceRhsEK42Mlj+GBWaR2uIw5nUr6
 VQLuqpDa
 NIZ2EQl1hoB1IbIglaig+tO16XgrHvwIDEA866n0UWnM1QXj1Ztp10FfC5c6oAkCKeAtrSbO1pJrzyhczQ5YD22U0kONfGuQcWvk+xoT2dzkKTrypHaaYiBp9vZduB2TIhchoZfsVWeRD8kwdTW/UyBQJLH4Nj+LZQs2hCFoIm+Ntfn0rmtb0XLJEgVrjNGQleRl7KRrPZYSFmQ1s4yury48IiYZ8xPXEGEiYncwct3hvQxPT4u3pYNq1vIp1UkB6dvjeeQxBLhOy7s4zK7FJUrq9W8mrUq69pP2irjbfU/MMOxg3Ve1RML/lWUOKwhuOVJh4tC787is6hSKXl4zlpPttZg0uQRH8csGCpnpX/81OuUjKjo1839UI5wUYxnwuurc5rlAOga/QHGMZ4z9pmdV9OpjbmqVaECRJ5M3+A8dCI2gpkTdSS9L7O1P3agC5SZsIfwO8b7hO8X9qZpJL9sZ04f6zKsVDgej0RZ9oJP25T6KQy4v1+ayt7hRClLEl7PnarcFYBHsxKBM7Bm6yf3UAnf4ZOXAUS5TIKTrBkL8WaaI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 7:30 PM, Muchun Song wrote:
> The write lock helpers operate on vmemmap_remap_rwsem, but their names
> still carry a hugetlb-specific prefix. Rename them to match the
> semaphore and the vmemmap_remap lock guard.

That's great!

> 
> No functional change.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> ---
>   mm/hugetlb_vmemmap.h | 10 +++++-----
>   1 file changed, 5 insertions(+), 5 deletions(-)
> 

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi


