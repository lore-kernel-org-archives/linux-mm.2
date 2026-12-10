Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1091D606A334
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 09:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=MChXE6cL
Received: by kanga.kvack.org (Postfix)
	id 34FD16B0761; Thu, 10 Dec 2026 04:23:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2FFF36B0763; Thu, 10 Dec 2026 04:23:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1EE746B0764; Thu, 10 Dec 2026 04:23:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id EA6A76B0761
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:23:51 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 80285C069E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:23:51 +0000 (UTC)
X-FDA: 85527536262.13.C531AAC
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	by imf22.hostedemail.com (Postfix) with ESMTP id D6F9DC000D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:23:48 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=MChXE6cL;
	spf=pass (imf22.hostedemail.com: domain of linmiaohe@huawei.com designates 113.46.200.219 as permitted sender) smtp.mailfrom=linmiaohe@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796894629;
	b=xc2oScSx3JUEY5tpzwai9k/VItkitjBuLwHATqn0qz8PayR4fTmSn/o4XOeHH467kxYfWX
	5tLAP5OLMzVLDOFopRMmAFC7ZOyYQDtVkvlbs11hWzY7g3SIkOPadYy9UMlfH6RgVzNpHA
	eh/q+VYKCnh6MDU0sAWGEQnTLMdJxO8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796894629;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=piAVvcqAs8cQa1f7kMApsKk+mrUT7UDFpiINbReZIJ0=;
	b=vXLKk1mDhms/OtFG8qlz06o4d+3hsTEvYNqESMSMmTaxVO+29EYeQ4TwoiYpWJylp9zQHG
	RZ6vnRq3aPgkjDnVJNtkffupVjNbHYK15xE2CeltxeY69zj2NcSW7zjIYtGlOnZA6BOHAu
	+IJcp0f+Mg6JHtX4iRWPZOedbwmKBjM=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=MChXE6cL;
	spf=pass (imf22.hostedemail.com: domain of linmiaohe@huawei.com designates 113.46.200.219 as permitted sender) smtp.mailfrom=linmiaohe@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=piAVvcqAs8cQa1f7kMApsKk+mrUT7UDFpiINbReZIJ0=;
	b=MChXE6cLlo0MT4DFazOt3YXqSBYg2j0EJiPbRNwMd4kZNUt0C6FOQS64qE71A8vP7ov9z1JAk
	S++SVLW4SqJenFa7n5iVfkvDE1ej7rdgu1dByTgoL4UqSP1uBOIrwDXwK04jLOvwOA7u4f+9Il4
	Np0vD+2yO0mJREEow+pFYaI=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jlS071Fzvz1prLr;
	Thu, 10 Dec 2026 17:22:15 +0800 (CST)
Received: from whupemk100004.china.huawei.com (unknown [7.152.185.74])
	by mail.maildlp.com (Postfix) with ESMTPS id EB58F20333;
	Thu, 10 Dec 2026 17:23:43 +0800 (CST)
Received: from [10.173.98.82] (10.173.98.82) by whupemk100004.china.huawei.com
 (7.152.185.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 17:23:42 +0800
Message-ID: <050187b4-7115-4014-91c9-9a2587b2f146@huawei.com>
Date: Thu, 10 Dec 2026 17:23:41 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm/memory-failure: fix races when handling free
 HugeTLB folios
To: Andrew Morton <akpm@linux-foundation.org>, Muchun Song
	<muchun.song@linux.dev>
CC: Muchun Song <songmuchun@bytedance.com>, Oscar Salvador
	<osalvador@suse.de>, Mike Rapoport <rppt@kernel.org>, David Hildenbrand
	<david@kernel.org>, Naoya Horiguchi <nao.horiguchi@gmail.com>, Joao Martins
	<joao.m.martins@oracle.com>, <linux-mm@kvack.org>, <stable@vger.kernel.org>
References: <20261205121205.83068-1-songmuchun@bytedance.com>
 <20261205173355.b23201f43437ce8a182a7d27@linux-foundation.org>
 <E5A4AC14-C85D-4FF6-8C1B-878AF16F5E16@linux.dev>
 <20261205191252.7d9d0b3b2d15b00cef8aefe0@linux-foundation.org>
Content-Language: en-US
From: Miaohe Lin <linmiaohe@huawei.com>
In-Reply-To: <20261205191252.7d9d0b3b2d15b00cef8aefe0@linux-foundation.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 whupemk100004.china.huawei.com (7.152.185.74)
X-Stat-Signature: yui8n8azjfp86oyw3rjmwqhm7a9rrthp
X-Rspam-User:
X-Rspamd-Queue-Id: D6F9DC000D
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796894628-587332
X-HE-Meta: U2FsdGVkX1/n+1d8UFDWHZpF+Fi9TLRu9Tma9EAPceD7kTyuPyzLMthrZmELXEV85zs9eUxkJqQIvZNMXHui/15244oXOtsN+WIeCYYZ3O/iz4+IYyrIjVwJFXzUVnXZmZtlgCA5cStPqhK5Vuj9BsEeF35f6SQKrvB+4OjYq843zwjSa/LFcwqZRo8NgbJRgX38bayNrKKMjEoQEXKUGqm0KGMpFVTWpEml9bsTvIDxxs4jelkmOFvOdwuZGm4MqUD+NjUKHRU4ptdUwRm3jUjS0geYEvibyfHOa0OAQ2PHmna7l0Ox+iu6oGv6ImZvb6qWXh+GAwxSeFgkOQkaiJRMxdnCkubUU4hvqRgo0OyDkvl9wffHylGj/PePWrtXph+kPa1TBLLGbNoUpDxgQPKqXkpkKtK80AyAe19i9YZvFTSpQgDcPKQ20T103NhzqpCCB+MrUnxYt/AnWS4ZdEtrwVrGJ8PNyu3/R6qVTRhs+C1TKaWoq7JmAltVTCl53cN5rgWZLZotSdpGBaS5XNCrLeBok1AtAaQH+S9ZEQl7P1e03NI3Qq0WOFGkgklcA2X8K6eunhJdeDta5KwrEz4MM21o9rnlF3FqqDyWXT8xrAkkOXummLo+7KP7UePioe7O6rweqH77DKWtvtQHR6L7B9mwjP8Ht4hO0Mqu0hol1QXDNNc2liGJvHR61QE2McrqZBNJBhgtyjBOADaxDv5XAzwjQdYm/a8hJaLEFntJEi1Ua8pvaZBrQTpEPCwPaFRwRm5+tUDKOQzoHgm5V760wucSTTNktmXrqwp+01zJ3ZVqLDQt5AdLSpQCAxUlF16LXX66iSHSIxZC12l/TJ3/qk8E354Jw73QST5yuSg+GsiR/K3SbihYrZcOj/ZrStlV+mC8bcs98YBv0ff8q9lNsbbyCnJtn3hXOfz0a6E3BDrkuLnwzfdpvQWrMEUHVxL7I5RGCd97PyTEtr0
 aY/sTY3B
 l9+BhbfOB0iud4jnjinhtPj8HS1iC+BcBQT9b1PFyPSaOiPnqZ2Mphir/kzFTDuXv/2YaalgaZAwdGeKNAFzUj/9cqJgmtoGPMVcMbdfFJIrONrqvYeBNx7kQroGpkCfqYq3DAqrHIgK+vmQWLTUB/I9WHCMXmevlUMC/FmTuApfh9PWt8w5l19ZO9SFyJWGPpDBLnvdAlAbT2H4+1hSIGhQGGdP4Er7YoozdxUCnMYfjTWHL8a9RhFX6NjN8CTofG7UmFL/ZhrAvwJZlIjghBCDGYuciZ96wikxWemLJKrfSSGBN0GYNP/ER4uFvuFi3vakbPlxuJWQBD+Vwa8CXiyOR0b0AQAykoq1lt9/vWuxYktDJwmLhhnxJdPccIdWvWWuSk0B70wYT0Kl1Kz8t+c1csrvsg3JlwHJ0buA029qi7qmfG9sKVvzEqGsXsUGKF7Ccdj5MHunS/B8Y0nN8i2EtMFCqP7CgcpCG3vNGiJqtIT+92XblgzI4zjZ/kFdyNr9hEGrte11aoA5R6DPmfOwpqX807DBZY5UUn9Xu/Tr+s+kL114N4bm44LOhA6bznd9YuMmlQxIeTI+y7DdaXSDWM1QmQdGlt8gAfpQ1iULblXLA38hYjkcSO+JF1OaC2A8Edmxva9GDPgtvxfvDCGwSLt2xIfsgTn6x
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/6/2026 11:12 AM, Andrew Morton wrote:
> On Sun, 6 Dec 2026 10:26:05 +0800 Muchun Song <muchun.song@linux.dev> wrote:
> 
>>
>>
>> LGTM. But some nits bellow.
>>
>> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> 
> Thanks.
> 
>>
>> I think these comments were generated by AI, so they're not very concise. I feel
>> we should rewrite them.
>>
>> This information is suitable for commit message, but it seems a bit too clunky
>> to put directly in the code.
> 
> ok.
> 
>>> + * Context: The caller holds mf_mutex, and either a reference on @folio or
>>> + * hugetlb_lock.
>>
>> We usually use lock-assert. We only use comments when the code can't express it.
> 
> yup.
> 
> From: Andrew Morton <akpm@linux-foundation.org>
> Subject: mm/memory-failure: don't leave a filtered HugeTLB page poisoned
> Date: Sat, 05 Dec 2026 14:50:00 -0800
> 
> When hwpoison_filter() rejects an error in a HugeTLB page,
> memory_failure() returns -EOPNOTSUPP but leaves the page marked as
> poisoned.
> 
> The filter rejects a page when a tester has used the hwpoison-inject
> module's corrupt-filter-* debugfs files to limit a memory failure test to
> one filesystem, one memcg or pages with certain flags, and the page is not
> one of those.  Nothing else registers a filter, so only such tests are
> affected.  Found by reading the code.
> 
> Depending on where the error was, the folio stays poisoned, or a tail page
> still has PG_hwpoison set when the folio is later freed to the page
> allocator.  free_pages_prepare() only refuses a PG_hwpoison page at order
> 0, so that page goes onto the free lists.  When it is later allocated, a
> kernel with page checking enabled (CONFIG_DEBUG_VM, init_on_alloc,
> init_on_free) quietly discards the allocated block and retries, so the
> memory is lost.  Other kernels hand the page out with PG_hwpoison set.
> 
> The filter paths undo hugetlb_update_hwpoison() with
> folio_clear_hugetlb_hwpoison().  That function is for a folio which is
> being freed to the page allocator: it moves PG_hwpoison to the raw error
> pages, and it does nothing if the folio's vmemmap is optimized or
> HPG_raw_hwp_unreliable is set.  Add hugetlb_undo_hwpoison(), which removes
> what hugetlb_update_hwpoison() added, and use it at both places.
> 
> A/B testing result: the same hwpoison filter rejected injections into four
> distinct HugeTLB folios on adjacent A and B kernels.  On A, injections
> into the head of both a free and a mapped folio left KPF_HWPOISON set.  On
> B, the head flag was clear after those injections.  Tail injections did
> not leave the head flag set on A, so the observed A failure concerns the
> head cases.
> 
> Fixes: 161df60e9e89 ("mm, hwpoison, hugetlb: support saving mechanism of raw error pages")
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Cc: Miaohe Lin <linmiaohe@huawei.com>
> Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
> Cc: Oscar Salvador <osalvador@suse.de>
> Cc: David Hildenbrand <david@kernel.org>

LGTM. Thanks both.

Acked-by: Miaohe Lin <linmiaohe@huawei.com>

Thanks.
.


