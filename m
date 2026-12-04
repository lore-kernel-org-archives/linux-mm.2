Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 03573606A32F
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=etoNHD4P
Received: by kanga.kvack.org (Postfix)
	id 251126B05BA; Fri,  4 Dec 2026 05:16:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 201A96B05BB; Fri,  4 Dec 2026 05:16:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0F0D76B05BC; Fri,  4 Dec 2026 05:16:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E44126B05BA
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:16:34 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4AC52120304
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:16:34 +0000 (UTC)
X-FDA: 85505896308.06.CEB176B
Received: from mta1.migadu.com (out-44.mta1.migadu.com [95.215.58.44])
	by imf06.hostedemail.com (Postfix) with ESMTP id 03D63180009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:16:31 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=etoNHD4P;
	spf=pass (imf06.hostedemail.com: domain of ridong.chen@linux.dev designates 95.215.58.44 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796379392;
	b=VTEMK25vsYrHxjB2cnT6BGyGWX5M9dRXjdzPCCmp/ohkxJqZUqaWRAwYxj3VFABskz8Wo6
	T9ovmIhklIfvKrmo9CHmI6Qc8jDzqIBY6Gif3Ptb0rdg+CO6/2ODNJGi/kPXCLXNgZoSW+
	qkcgPn6gD3zl//4pGgvhtD2OajiNQzE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796379392;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fU0Z8jf4eZNOJyl2oSa5ubOPUmWJf+jfeWkqojeRgto=;
	b=STKHlH2spTPyMLopuLTArZvOueWzBCtgEuVmZK1YZ5nN32awaa3UVk6A/dp2kbBvE6p456
	pmq/HQMXUjf6HKfv7wxgF+FfUyfiRnArZJ3pWL6dR1lDQGtcTuLywk6u6dGoNZPnxLMOE1
	v87KYv3BSTUF4JWcyS/C7NSSIfexDhc=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=etoNHD4P;
	spf=pass (imf06.hostedemail.com: domain of ridong.chen@linux.dev designates 95.215.58.44 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=73LL5/KS/GU8SnzADJRkyvMRuDJgrZWJ4lsz2EBUVWY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796379390; v=1; x=1796984190;
 b=etoNHD4PIcuEKnla7Id9CFgKQOiIjBKjU6+XsUC6Qy3IpQMBhDB2cBdyobcvOOK2zWxk2Fw4
 V9RDAWpmgCm8O+uEZDwNUtO+agwtP1SUZWKrt7gJHxsRMoMnwlQ3xPJhUFUDD8c0XeD3BkUbzKQ
 ys8O5x9WQYTy8pHLAT++LYyA=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 8182b6a715d1fdb4;
	Fri, 04 Dec 2026 10:16:30 +0000
X-Mizu-Trace-ID: 8182b6a715d1fdb4
X-Migadu-Flow: FLOW_OUT
Message-ID: <f68eab5f-a8a7-4c2a-9b34-4b5649d66750@linux.dev>
Date: Fri, 4 Dec 2026 18:15:58 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 05/19] mm/mglru: make generation page counters atomic
To: Kairui Song <ryncsn@gmail.com>, sashiko-reviews@lists.linux.dev
Cc: Kairui Song <kasong@tencent.com>, linux-mm@kvack.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>,
 Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>,
 Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>,
 Zi Yan <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>,
 SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>,
 Yu Zhao <yuzhao@google.com>, Vernon Yang <vernon2gm@gmail.com>,
 Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>,
 Xiang Liu <liuxiang.277@bytedance.com>, Ehab Ababneh
 <ehab.ababneh@intel.com>, Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>,
 Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>,
 Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>,
 Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>,
 Aveline Noir <jm5905938@gmail.com>, damon@lists.linux.dev, tj@kernel.org,
 mkoutny@suse.com
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-5-64f81c876c15@tencent.com>
 <sashiko-outbox-248471@kernel.org> <axJdeK035BMK2hE_@KASONG-MC4>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <axJdeK035BMK2hE_@KASONG-MC4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 03D63180009
X-Rspam-User:
X-Stat-Signature: iuzg3pg7e8xn5z4e3ic3dqdcyyfyrwp8
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796379391-865893
X-HE-Meta: U2FsdGVkX1+ZjJVASgLYaZpw4pbmdDPILOvMMF8XOX9P94jcFV+85Aj1DutRkPmoSCN3x1nKQzyWKOyg8yJJfTZH2338AUeayCHZq1bG7mXlftirEoee6js1MKZXUypNmWwRH/aCEbZ14ZAy1iznTdzEEfLMWhPiSkT/J5QCZ3r08V6NRCBQltCk/2+WAl6m7O/3tITm4wYSLZzlEGWunSZBd51inmZAj/Y5PbOfD6M/TNLKGQpmERiQKj/XnVGmyLiXgpA+/XJ4/k4kNY9lCOjgcE+LlNp2mKqo9IBn1MgDPALi6M1OVCSX8xp32zrwXKolWEak/bVGlVJv+Yrw3NJQMIA0CvvIf9Gdhah/dNLwbu159AVKZfUTin1TqXNwS1qjjyt6giRp2Aju9Z9qs+ryiAbE8y9KHaMQ+7HWY0ww+qZZipUMXEAlSLazVXeNnqFq7VuZpupayC/0oxBUCJzR6tOYG9yfAxL4v8fNlnv9EEHfz3NiqWRRvImVvY7q3EewQgtzciK/sf0xTXELsPbG0rqbuMQBzlKRl59rT/+EkedJG6tLdIe5f/G2qq/cYKfJ0EbCyLFBqFiLsD78zdnPqrhG6NEv6yc7KyCJzew6Hv8lzSOux1WLZK6UKOlmzkGFKIjqMtgrWtFGQ19w+UZqTzweKYhT/BGB/7fLagBsaEC8oxgctaZFQLUJuQXaQga4QHWkx1kV+T0EAnKYFsw6uIupSgzRbIZum84CNyKrk6eA0R43vnJ2hHiC1YrqJElNwS0TKw2Ss8Q82+GGK42/5suF0vPiJtr+KuCqWA2zB2Kg5HnMM2YvvfqDRmOE7cukABMfn7ssLfQJ3iC1aTafhtu6QIAuVPorhQWN8QhW3iGBfxDU3I9LNqAPOLjxzhSLvAIHOBBMl0H5kM0dzpcubjTM9L6waUc4OCT/q6h7JQT0uKZk7TTGGLildjIieIg4jZZQESPMdFG+TCC
 pCY6UN3I
 CtBRmL1DG5treau8DxGqWdDsJ0+qjKr4bylSU3voHmgmDc/qGIQWzWTin9Lb4WRNgAuSOT+mf9z2RLlSmGrjlR3IRjQBNqvIBTdk+tJZQ8yiKxDzKZvcz0cjoQYuWvM4D+gizj9pJB0lhwFdmWyLSqzF6uDNbH3Ye3cRDbVjfbkHLZKP8LaG9T6yZaIiqOo2nEv81NxSbHtmZrelwbuZIrSX/gHpY7/MIOioFpoLyL9p3QGF9MoMufOo0pK7Yo1RXReKLhadbpGIZpU7IzlH2wPtotPpEDq0L9CGgj0okUlu2bSLzBf7I5rvPTyljnWRqvp8NWd2YTPl+LozHb4a/mOESiv6vdqemyk1Yo4bUyJv6maNgW2l8Gyf3jV7K0sBkTZqddDtZlDPMDO/yWrcosNDyW/dhD3L/2PEEuQBY2Dki7r5Gkt1uq/mFspiZVIsnGiKlgOZRG+ucgHP9ets6hqVIXsxMxA1KtbG4VmvQ88TCafQgCYUxIanwSozPixJH/70PH6WEWNHW1BPPdZsb6sGanGerUGcnOzSaQ7Rk+9oLSFveTrXLA0j9iToxyZ4OP/nBtvTJxlcSZo4ng9wgC53KlbPuxwcXkunHlQULuB4E+c8/UwttIPn589iWMVRPwg6IwKO/tgyEIttXAzvvpEs/ktDAPhRK6DaI5qUfO+Y3zA5ySxffR1oBCVxQ7HD02MoNTyWFdjkxmEazEnGBJfYJ/8ZwZ3Exmx6bCixDOYC4GPfzO3nJEWQWYQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/2026 3:49 PM, Kairui Song wrote:
> On Thu, Dec 03, 2026 at 07:11:35PM +0800, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Low] mm/mglru: commit message omits prep context and upcoming
>>    lockless caller
>> --
>>
>> commit a2034c75d6befdcd48b6458cbf4699dbb663c968
>> Author: Kairui Song <kasong@tencent.com>
>>
>>> mm/mglru: make generation page counters atomic
>>>
>>> No feature change, convert them to atomic so we can update them without
>>> holding the LRU lock. A temporary underflow is fine: readers clamp a
>>> negative value to zero, and the counters only need to be eventually
>>> consistent.
>>>
>>> Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
>>> Reviewed-by: Barry Song <baohua@kernel.org>
>>> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
>>> Tested-by: Andrew Morton <akpm@linux-foundation.org>
>>> Reviewed-by: Lian Wang <lianux.mm@gmail.com>
>>> Reviewed-by: SJ Park <sj@kernel.org>
>>> Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
>>> Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
>>> Tested-by: Tianyi Chen <hi@tychen.cc>
>>> Signed-off-by: Kairui Song <kasong@tencent.com>
>>
>> [Severity: Low]
>> As reported by Baoquan He on RFC [1], should this commit message state that
>> this is a preparation patch and name the upcoming lockless caller
>> (folio_inc_lru_refs())?
> 
> OK, I can update the commit message by a bit.
> 
> And BTW isn't it a bit too noisy for sashiko to keep reporting on really
> trivial issues like this?

+1

-- 
Best regards
Ridong


