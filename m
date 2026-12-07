Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81D2F606A337
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 01:47:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=0G0/H8NP
Received: by kanga.kvack.org (Postfix)
	id 82C016B00EF; Sun,  6 Dec 2026 20:47:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7DD8E6B05BA; Sun,  6 Dec 2026 20:47:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6F30E6B05BB; Sun,  6 Dec 2026 20:47:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3DE946B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 20:47:24 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D1492160885
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:47:22 +0000 (UTC)
X-FDA: 85515499524.23.A603002
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	by imf19.hostedemail.com (Postfix) with ESMTP id D301B1A0017
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:47:18 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b="0G0/H8NP";
	spf=pass (imf19.hostedemail.com: domain of wangkefeng.wang@huawei.com designates 113.46.200.220 as permitted sender) smtp.mailfrom=wangkefeng.wang@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796608041;
	b=xeRNKJS4i0uoOZeTTYr8Kq0vkPkxkc8ZIYiTSxLAZ0oCDhjaVbwg/EUlHKVC1qvoGtL1mw
	fqVbSO9hn0f70JnlWTCGZtVD/Si4+0bpX4mttOqNdZky6gdaOXmkJvZLyfQ9MvhFhhaRQI
	0ePBvnUlPuN7F70c8g+DGgZ9N/TeWcU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796608041;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=V3tuIeXPO5TOpTtejCyz4AuvjK82T+t3XZBYDzYeEvY=;
	b=r5yD8+BLPqogWZA97QHJEG6tZQSrBEzcn7lp9as9shlLlZvIgxSk92Anr3jTdHvdMRReQV
	bNF6pvbqUZ754bVn0ITq3CnvWLQUCx2Zunxug/t9LK68D4vxbA5/uUG90qAfstDLf/8W5e
	Mhz4xRactMsdTx1d+BYfyeeirLIWQSQ=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b="0G0/H8NP";
	spf=pass (imf19.hostedemail.com: domain of wangkefeng.wang@huawei.com designates 113.46.200.220 as permitted sender) smtp.mailfrom=wangkefeng.wang@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=V3tuIeXPO5TOpTtejCyz4AuvjK82T+t3XZBYDzYeEvY=;
	b=0G0/H8NPpIr6bYmpxOymh79P2++KhoA7OUMijx2LpYtW+4Cccd8ikIynUP+/gMG5TGupZOPIx
	CG48FtO/JMl4VrpXb0ImZ7fJHFKu8ntWglhBSk04BnXR1q66BWHVAUkkn60vswtNq3+iGEytMCK
	PV1nh4AeIYEjZBFNQJxcBhA=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jjQ1d6dlXz12LD2;
	Mon,  7 Dec 2026 09:46:29 +0800 (CST)
Received: from kwepemk300003.china.huawei.com (unknown [7.202.195.93])
	by mail.maildlp.com (Postfix) with ESMTPS id 4AC5E4057F;
	Mon,  7 Dec 2026 09:47:11 +0800 (CST)
Received: from [10.174.177.243] (10.174.177.243) by
 kwepemk300003.china.huawei.com (7.202.195.93) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 09:47:10 +0800
Message-ID: <bc41f99b-b52f-4ce9-9448-32cfb320abd5@huawei.com>
Date: Mon, 7 Dec 2026 09:47:08 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 06/18] hugetlb: Optimize bootmem folios that were not
 pre-HVOed
To: James Houghton <jthoughton@google.com>, Will Deacon <will@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>, Muchun Song
	<muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, Andrew Morton
	<akpm@linux-foundation.org>
CC: Nikos Nikoleris <nikos.nikoleris@arm.com>, Linu Cherian
	<linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, David
 Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, Nanyong
 Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, Frank van der
 Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-mm@kvack.org>
References: <20261201150801.2239894-1-jthoughton@google.com>
 <20261201150801.2239894-7-jthoughton@google.com>
Content-Language: en-US
From: Kefeng Wang <wangkefeng.wang@huawei.com>
In-Reply-To: <20261201150801.2239894-7-jthoughton@google.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemk300003.china.huawei.com (7.202.195.93)
X-Stat-Signature: mmbdqiz5usjc3rx6884eby4awc9mcah9
X-Rspam-User:
X-Rspamd-Queue-Id: D301B1A0017
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796608038-35185
X-HE-Meta: U2FsdGVkX19OuMuf3MC4QJZRiKEuMjuNEDzH+tvGI+xvOK5DIwPCqLTGMa8aqKqSfbQAANHqG8MAr9Ic2jW+7vIJlNQhMKxfZiqrnvEGEBwdV/CxOrS06Du2wjPNeRgxOx4w3kszHrn7qwlc9CoEv+Cu+y7psvN+O4QYEwNDRNeOAG11+PRhVIABmiaDgZzDmWScOkCPAor/pOdk2rs3QWWdi6/ipzYNWUzqFnUaLa9WOXUwpruFugY45ql4swmKVwtd5DSMHOt8eP3shzmwdWGSUKmt53UDpFpIrDw3VUGqM5oft3uWNfmHx/K1/tRwB1UFdtuYz4FFgcQgYTfgS46X99/tsUltRTHB29De69Mjuni/rCRsJvudrfZ+SRZdxcbYpDBqAut1VSZSCwB9U2eDN8ijmkrB7ojOeCE9W/IONpWmAlUaSDgaoTL5F6WO27FKTLZD5jIkIB/6oGXSkOxxFaKrt7TqHb2Lzd9gmEEI5qiRmwZzqCc0cQWANFBvNx0qyAFfErgfyE9OFGXQMbEKCs3ur0uxxaywojSdqGQ/4Sr96AMei8YW+IOjXSh0t0hKRxJVuGPhPTs8Se6tnoCjHEh9EH55D2rnpjQagnw9Ys1Bbx7supXPGLJ9xqGSdsN+M0TlhK+O5G3o03EldTWov6a41nn4LQKgeah3X7dFbO1cVSc9CGRQ9dCLylMDk0nBZ2PZw88gTJGjB3xKDHjAznlASEOlKODEa2p1xlY9Oasy7IZURcCsYikZ6RuHmS3ETHZoQLQg/xHosmd5X+X93QWDCzdZCCaf4BasMq/VVjLTuPf5TkK/q/dGghgIuDRN6X9AcyDvMSVglrekBPFZUOk/s2fg4z2ov8sMXwHnkoWvFViZLKMjdoyxbce6i7v8KD/ZbR56M64SPtmuI3DUqR4LSlb04Vsh97txdvZMLO0YyRxL4HTDehC5MUk4Bxw2QJQO+x0GtWaSlN8
 1sE4VrvP
 L1GLjA/e9ilmioiX0aNqX/cdcu9qX6eCV4QoR8X+5t3tsF2EZ4cu5s7sa5RiJBFEV8Fe0gc/ntaQ3v37j4iCwNJUrgR9XGOReKdiLwsbu8RThJK5sjfSwZ4jkiJtUg2FTbbiCs/KWM8BJ6a9j5IMQQOJqxPNv1SDvz1DddwaPiJ3rujMsau7d4lCX1tWRX767XfYq+Uoe5XyAtcX/42nNxiqD89QrxkLZUYXPfEEQGV/095zn0hnZ1ofnXC7QfnDzT9MlcoXtF7nsmXa9s27d4ppIzFu7F9tw49x/sXq/xEUGGKgpddSdNRKesuMNGHpqOao9Taby6MRXbjxOoRbceCO/6gcrCfSDJ/MXzstW+APQDYWZztTwsFkJ8AmW43OasZQx2jLxsM/kl4XaViKTX5BpZfBkRg2/1hL3TsUSqpKbqKEnxSiOgkiUJVK8cxHOl0lhn9fuNuTf9HnoSExSrsMFYF3eG34lhamlvICCCLbkGz8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/1/2026 11:07 PM, James Houghton wrote:
> Boot-time gigantic folios are expected to be pre-HVOed through the
> section-based vmemmap optimization, so the bulk optimization pass for
> bootmem folios was dropped.
> 
> However, arch_supports_vmemmap_remap() may not yet
> return true when bootmem folios are allocated (e.g. on arm64, where
> support depends on a system-wide CPU capability), while it does return
> true by the time the bootmem folios are gathered. Such architectures
> disable the section-based vmemmap optimization in their vmemmap
> population path (see section_vmemmap_optimization_disable()), so the
> folios are not pre-HVOed and would never be optimized.
> 
> Optimize such folios when gathering bootmem folios. Their tail struct
> pages have all been initialized by memmap_init_compound_page(),
> as they were not pre-HVOed. Pre-HVOed folios are skipped by
> vmemmap_should_optimize_folio().
> 
> Also restore the early return in hugetlb_vmemmap_optimize_folios() when
> no folio needs to be optimized, so that systems where all bootmem
> folios were optimized through the section-based optimization (or where
> HVO is disabled) do not take vmemmap_remap_rwsem for write and flush the
> TLB twice for nothing.
> 
> Signed-off-by: James Houghton <jthoughton@google.com>
> ---
>   mm/hugetlb.c         |  7 +++++++
>   mm/hugetlb_vmemmap.c | 15 ++++++++++++++-
>   2 files changed, 21 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index 6a4af46ddded..54c1dd955a29 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c
> @@ -3364,6 +3364,13 @@ static void __init prep_and_add_bootmem_folios(struct hstate *h,
>   	unsigned long flags;
>   	struct folio *folio, *tmp_f;
>   
> +	/*
> +	 * Some architectures do not support section-based vmemmap optimization,
> +	 * so their bootmem folios should be optimized here with folio-based
> +	 * optimization.
> +	 */
> +	hugetlb_vmemmap_optimize_folios(h, folio_list);

This could lead to NULL pointer dereference of hstate if folio_list is
empty, eg, without hugepages= or can't alloc bootmem huge page on some
node.

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 08e278c398b3..acd82aa7a702 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -639,10 +639,10 @@ void hugetlb_vmemmap_optimize_folios(struct hstate 
*h, struct list_head *folio_l
         if (!READ_ONCE(vmemmap_optimize_enabled))
                 return;

-       if (!hugetlb_vmemmap_optimizable(h))
+       if (list_empty(folio_list))
                 return;

-       if (list_empty(folio_list))
+       if (!hugetlb_vmemmap_optimizable(h))
                 return;

         down_write(&vmemmap_remap_rwsem);




> +
>   	list_for_each_entry_safe(folio, tmp_f, folio_list, lru) {
>   		/* Subdivide locks to achieve better parallel performance */
>   		spin_lock_irqsave(&hugetlb_lock, flags);
> diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
> index 8ec80f450123..df145776aa6b 100644
> --- a/mm/hugetlb_vmemmap.c
> +++ b/mm/hugetlb_vmemmap.c
> @@ -610,6 +610,7 @@ static int hugetlb_vmemmap_pteify_folio(const struct hstate *h, struct folio *fo
>   void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_list)
>   {
>   	struct folio *folio;
> +	unsigned long nr_to_optimize = 0;
>   	LIST_HEAD(vmemmap_pages);
>   	unsigned long flags = VMEMMAP_DEFER_TLB_FLUSH;
>   
> @@ -618,7 +619,14 @@ void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_l
>   
>   	down_write(&vmemmap_remap_rwsem);
>   	list_for_each_entry(folio, folio_list, lru) {
> -		int ret = hugetlb_vmemmap_pteify_folio(h, folio, flags);
> +		int ret;
> +
> +		if (!vmemmap_should_optimize_folio(h, folio))
> +			continue;
> +
> +		nr_to_optimize++;
> +
> +		ret = hugetlb_vmemmap_pteify_folio(h, folio, flags);
>   
>   		/*
>   		 * Splitting the PMD requires allocating a page, thus let's fail
> @@ -630,6 +638,11 @@ void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_l
>   			break;
>   	}
>   
> +	if (!nr_to_optimize) {
> +		up_write(&vmemmap_remap_rwsem);
> +		return;
> +	}
> +
>   	flush_tlb_all();
>   	downgrade_write(&vmemmap_remap_rwsem);
>   


