Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7A7F860A3806
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMoaGqPG
Received: by kanga.kvack.org (Postfix)
	id 7D6F96B07CF; Thu, 10 Dec 2026 06:57:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7AE3B6B07D1; Thu, 10 Dec 2026 06:57:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 69D1C6B07D2; Thu, 10 Dec 2026 06:57:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0038F6B07CF
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:57:40 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 90D0E1C407C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:57:40 +0000 (UTC)
X-FDA: 85527923880.28.A4A8CF5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id AF87780002
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:57:38 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JMoaGqPG;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796903858;
	b=SQS8AT7b5vv6bcStokTdkN2GMpKraAEkfiex6xlBxVQwRFMxf0fD3Xf30zXcEWSKksAc3T
	hAymmprUbOu53l6BAUw/610hh9o+dqXQRtzJGDsT4lg7eMRs51m/kNrNG+xug8APe68b72
	OSXmJOwsKTBAcXFbxQPHTRkw6gRP/xE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796903858;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UPVUWPuPMRivoVZ77NDnigY6K1aCuFFcelrZbM1viME=;
	b=kp3V1Wysw82WOoV25u3U2jTGfshGtc1QpikI39BAE7LxuAzyyPQ5ym6Vmtcd7a/1L2Kb3p
	5eJFDPuqLQMCby8hoMfY+QuV7gJXGNEB8oljxIi0e3/tpQTDiBnYJrt+YoIMx5rrftVUdQ
	0mAK7hYL/xGWro6zkGVFLVS9xmYFLs0=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JMoaGqPG;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DCA77451F8;
	Thu, 10 Dec 2026 11:57:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3535C1F00936;
	Thu, 10 Dec 2026 11:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903857;
	bh=UPVUWPuPMRivoVZ77NDnigY6K1aCuFFcelrZbM1viME=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=JMoaGqPGDahzNGy1jx0f4wyCtwC6cZF1JlrPLasRSWTC1xy+oMU4bRdo2XiBGCjGt
	 fHYZXkPdkiq1mG8iVNNI9k4lK8RgMn6PWAIpzmWnxHCqusYJg2FQQnu/cWUQaJk/t1
	 GGKfJ6/jt4mYzcoR73FEWJ4sliO+bK2vLJzjjIBwOpkDtZp25OZahNI2XCDX2dYLj8
	 Vi0WEAPaoioweRZ3FT1HOfY8JtrOaAXIiE2iX3Lgt3gSPUlxCKlKRZs+70fSlMPiJs
	 sFk8BlPx191lZSt2bPgTt7nu4Wtygb3D1VDQwGFgB+24VMokiEgBt0fS3tBkNYuCML
	 Hr1ze7rerX90Q==
Message-ID: <399a0cf6-6dc3-4e68-a903-ad69eea1f7d8@kernel.org>
Date: Thu, 10 Dec 2026 12:57:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9] mm/migrate: don't batch the TLB flush when there is
 nothing to batch
To: Zhiteng Qiu <qiuzhiteng@hygon.cn>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Alistair Popple <apopple@nvidia.com>,
 Xin Hao <xhao@linux.alibaba.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 Yuan Zhong <zhongyuan@hygon.cn>, Shifei Ge <geshifei@hygon.cn>,
 Jianyong Wu <wujianyong@hygon.cn>, Shijie Huang <huangsj@hygon.cn>,
 Yibin Liu <liuyibin@hygon.cn>, Fengyu Wang <wangfengyu@hygon.cn>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261209100651.3001415-1-qiuzhiteng@hygon.cn>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261209100651.3001415-1-qiuzhiteng@hygon.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: AF87780002
X-Stat-Signature: rjzfwjb3w69hgni5c1qcu5xkkewg5f4f
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796903858-201713
X-HE-Meta: U2FsdGVkX1/BQM32a4nO2j4ar5EszglydaPsSFcC54n9xvCMukeYNhhVmjuqmjCkfQJ2ejzGD8pHZgzAB9eC0N09GowCMdwzjjKL+ANbLHtJMkx2PxxgUpzZAFrbsljZtNiZke9stvQBrpLdAzp2uqbgWAQ4fO3HjBo75CFXT2+mEMwZEzbOTF6UqWb5KzopesIWa4ZiHGVIvYL8mga+T4Bi/DQ280y4jumLvcKenrOXX2Vuw5tB2xT2f9MglIST5hU480/OTKDETfP3YgLp55Ge70q8w9I/O5BWtb2rwZiAFzIGIy4JOrUMVk77YVMxgj2fLh3WmHPq70nfg1fU87FD4hv93LKWul4yxnmTMol78dXWlPgZO/O+jOfqew9vWT8ez3f4yXWOaeKhSZcZZx+8p8I3F/A3kBDKWI6H4JWIyN2ZGJQ1v7kEMXwaJ4rwWJNc7TAp7k9pGvM19uLsuSMtKZwqkrLpPVtOCpZU2BIUYnMEvsHIWJUkI0oVT12oHV0Jdonlyf9pRrD1GYYrI6yi6hrrULXaXhGw8C8tBzaURjRcFIwtVV3G/snjfk/XIW3PEm0f+wBqpqBCOnl3UTUYKh5IDXTjyBDP34nvHgHmN/YReQVUvhm5m7sipNi0jxyAw5MR62OaiE33o1aK5jc7rgM5T8/DO1xw2aqTHIWqnXoYJdknwpN8/2CAH2T0nnBd3ty+1LMPgydRgOENp6iKBd3XAAPwF5+cAsIeBj5yI3jHCUtbq+8WEpuzq6YA+N8pxzUXSuKYcO0+0rADQ1vSFJUAKW5cIz57kYnM2kdnipWWjupvdi4+zsNbu3vOOqpC1U3lzggrEjqYAbrpcbOFi3EWVwgI1U9fdv4bu2kdYzfbz1Blefp2rufkDcJh1m7xV9to59dhikEnGJ9YK8NHAxnr0qtki6HsvJi/cZu8LsaftPeQgK9nnaNCEoeQuBFdvTjThkrWfuw70th
 ulLRDR8O
 aZDrE5TeX3lHSS/ojCe4HJxKUAFzNu2TBBzDk9JmVF/uHKYvYVUbCkBYkOffVJWQK+m7W1NPrIF3+xLQyiQbpahuppj3tkidMI4Mry/zLHIXdd6IfKtBmwssgziwTZVlVbwokAm0Vofdt4/xfEPoNXH2+kF5KFCrNgAOcFcIrHMMrlsSG0oWKlMOw1kNNybE5hTYueSnmLcASUs6xb4d/cIQLQ0sWan/U5z32O+erD5zxxPnRBAgIJIzscfENJgqK15Glqu2+5PZGPtBVVcCOeJueJgWdxVwqf69+4E6JITVZQntTMevLNZAY2ghVA/NrnOVqgvawsauZqqs+2v4o9HcgHfiEJygJ89qqX1isdzDqzvFErswnHZqxeiQpCOJCHLaHev7lWvsNEkAeHtATgdyGiq/3XaQbFlVb9e0C+JoaRNqCvL5N2VCYLtcCIpCzbNalq/sYeYbaXyJykbGBEHkNszEaKZPvpC9sjyxX/pMOmQoM6D8EXiIa1fbOGjgYlypjd1ihPR/ZixigcVErWHubnKQ4e4DC8Kg/b5ORfaPyfh/cXc4fRQCb76gv6baorEGISVgdn6LHjnvhV7MTu8PbBvwDn5pA8sZuWHcDTgSmTCWZn03zWk8ovxB0XG2SrWww
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 11:06, Zhiteng Qiu wrote:
> NUMA balancing migrates one folio at a time. Since commit 7e12beb8ca2a
> ("migrate_pages: batch flushing TLB"), asynchronous migration has used
> TTU_BATCH_FLUSH even for these single-folio migrations. Deferring the
> flush can leave the mm with a pending batched unmap. The next
> change_pte_range() call in the NUMA scanner can then flush the whole mm
> through flush_tlb_batched_pending(). Concurrent migrations can set the
> pending state again as the scanner walks the page tables.
> 
> Repeated full-mm flushes can prolong the scan, leaving
> mm->tlb_flush_pending raised for longer. On x86, pte_accessible() then
> treats PROT_NONE PTEs as accessible, so migration must flush those PTEs
> too. On the test system, which lacks INVLPGB, arch_tlbbatch_flush() does
> a full TLB flush.
> 
> Choose the unmap flags in migrate_pages_batch(). On the first async
> unmap pass, omit TTU_BATCH_FLUSH when new_folios has a single entry,
> the source folio is small, folio_maybe_mapped_shared() is false, and
> the current task has no pending flush. This lets try_to_migrate_one()
> flush a present PTE directly. Keep batching if
> try_to_unmap_flush_pending() reports a pending flush, even if it
> covers another mm.
> 
> Keep TTU_BATCH_FLUSH on subsequent async passes. Unmapping a GUP-pinned
> anonymous folio can clear the PTE and then restore it when the pin
> prevents migration. Batching the retries avoids repeating the
> synchronous flush under the page table lock.
> 
> The bare-metal results below compare the baseline with v5 on a two-socket
> Hygon 7447V (384 logical CPUs, 12 NUMA nodes).  Both kernels used the
> same v7.4-rc4-based mm-unstable tree and the same two Hygon die and LLC
> topology fixes.  The benchmark combined pointer chasing and allocations
> across 384 threads on a 120 GiB anonymous working set backed by 4 KiB
> pages.  For each seed, both kernels ran for 180 seconds with NUMA
> balancing on and 180 seconds with it off.
> 
>              Throughput (million operations/s)       TLB IRQs/migrated page
>              balancing on       balancing off           balancing on
>   seed       base        v5      base        v5          base        v5
>   1013      17.41     27.88     26.85     26.98         207.5      29.8
>   1019      18.46     29.12     26.60     27.08         199.7      26.1
>   1021      25.57     28.33     27.08     26.85         181.0      29.1
> 
> With balancing on, throughput increased by 60.1%, 57.7% and 10.8%
> across the three seeds.  With balancing off, the changes were +0.5%,
> +1.8% and -0.8%.  The last two columns divide the system-wide increase
> in TLB interrupts (summed over CPUs in /proc/interrupts) by the increase
> in numa_pages_migrated in /proc/vmstat over the same run.
> 
> Link: https://lore.kernel.org/r/20261122171706.9376E1F000C4@smtp.kernel.org
> Signed-off-by: Zhiteng Qiu <qiuzhiteng@hygon.cn>
> ---
> Changes in v9:
> David, please use v9 in place of v8 when you pick this up.
> 
> - Keep TTU_BATCH_FLUSH on retry passes of the same async batch. With a
>   GUP-pinned page, move_pages() made three async attempts. v8 flushed
>   directly on all three. v9 flushed directly on the first attempt and
>   once at batch end for both retries. The unpatched kernel flushed only
>   at batch end, so v9 still incurred one extra direct flush.
> - Rechecked both tail cases in KVM. In the writeback case, the first
>   folio returned -EBUSY and the second page's PTE was flushed directly.
>   In the eight-page batch, the last PTE flush was deferred to batch end.
> - Injected -ENOMEM on the third target folio allocation. With the first
>   two pages pinned, neither kernel flushed during the call, and both
>   returned with the task's flush_required flag set. When the second
>   page could migrate, both flushed once at batch end and returned with
>   the flag clear.
> 
> I have not rerun the bare-metal benchmark with v9.
> In a separate 192-vCPU KVM benchmark with a 60 GiB working set, v5
> throughput with NUMA balancing enabled changed by -6.6%, -0.1% and
> +5.5% across the same three seeds.
> 
> The only change to the code Zi reviewed in v8 is that async retries now
> keep TTU_BATCH_FLUSH.
> Retry report: https://lore.kernel.org/r/sashiko-outbox-257997@kernel.org
> v8: https://lore.kernel.org/r/20261208034810.2845727-1-qiuzhiteng@hygon.cn
> 
>  mm/migrate.c | 48 +++++++++++++++++++++++++++++++++++++++++++++---
>  1 file changed, 45 insertions(+), 3 deletions(-)
> 
> diff --git a/mm/migrate.c b/mm/migrate.c
> index 7841968dd1f528e519d6eeeb4cc45229b06f2777..23646e9fe88b1d6d33476d79be0b4052b8426f45 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c
> @@ -1229,9 +1229,47 @@ static void migrate_folio_done(struct folio *src,
>  		folio_put(src);
>  }
>  
> +static enum ttu_flags folio_migrate_ttu_flags(struct folio *folio,
> +		enum migrate_mode mode,
> +		struct list_head *new_folios, int pass)
> +{
> +	if (mode != MIGRATE_ASYNC)
> +		return 0;
> +
> +	/*
> +	 * A folio that is retried in a later pass of the same batch can defer
> +	 * its flush to the batch end; only the first pass needs the direct
> +	 * flush that keeps the single-page path churn-free.
> +	 */
> +	if (pass > 0)
> +		return TTU_BATCH_FLUSH;
> +
> +	/*
> +	 * Keep batching the tail if the current task already has a batched
> +	 * unmap flush to complete, possibly for another mm.
> +	 */
> +	if (try_to_unmap_flush_pending())
> +		return TTU_BATCH_FLUSH;
> +
> +	/* A batch with multiple folios can benefit from a batched flush. */
> +	if (!list_is_singular(new_folios))
> +		return TTU_BATCH_FLUSH;
> +
> +	/* Keep the existing flush behavior for large folios. */
> +	if (folio_test_large(folio))
> +		return TTU_BATCH_FLUSH;
> +
> +	/* A shared mapping can have more than one PTE to flush. */
> +	if (folio_maybe_mapped_shared(folio))
> +		return TTU_BATCH_FLUSH;
> +
> +	return 0;
> +}
> +
>  /* Obtain the lock on page, remove all ptes. */
>  static int migrate_folio_unmap(struct folio *src, struct folio *dst,
> -		enum migrate_mode mode, struct list_head *ret)
> +		enum migrate_mode mode, enum ttu_flags ttu,
> +		struct list_head *ret)
>  {
>  	int rc = -EAGAIN;
>  	int old_folio_state = 0;
> @@ -1345,7 +1383,7 @@ static int migrate_folio_unmap(struct folio *src, struct folio *dst,
>  		/* Establish migration ptes */
>  		VM_BUG_ON_FOLIO(folio_test_anon(src) &&
>  			       !folio_test_ksm(src) && !anon_vma, src);
> -		try_to_migrate(src, mode == MIGRATE_ASYNC ? TTU_BATCH_FLUSH : 0);
> +		try_to_migrate(src, ttu);
>  		old_folio_state |= FOLIO_WAS_MAPPED;
>  	}
>  
> @@ -1858,6 +1896,7 @@ static int migrate_pages_batch(struct list_head *from,
>  	LIST_HEAD(unmap_folios);
>  	LIST_HEAD(dst_folios);
>  	bool nosplit = (reason == MR_NUMA_MISPLACED);
> +	enum ttu_flags ttu;
>  
>  	VM_WARN_ON_ONCE(mode != MIGRATE_ASYNC &&
>  			!list_empty(from) && !list_is_singular(from));
> @@ -2020,7 +2059,10 @@ static int migrate_pages_batch(struct list_head *from,
>  
>  			cond_resched_tasks_rcu_qs();
>  
> -			rc = migrate_folio_unmap(folio, dst, mode, ret_folios);
> +			ttu = folio_migrate_ttu_flags(folio, mode,
> +						      &new_folios, pass);
> +			rc = migrate_folio_unmap(folio, dst, mode, ttu,
> +						 ret_folios);
>  			/*
>  			 * The rules are:
>  			 *	0: folio will be put on unmap_folios list,
> 
> base-commit: 23762a6174f7c187362a51e959693a73970c43b3

Reminder for when I pick it up, on v8 we had

Reviewed-by: Zi Yan <ziy@nvidia.com>
Reviewed-by: Shivank Garg <shivankg@amd.com>
Tested-by: Shivank Garg <shivankg@amd.com>


And I think this is fine

Acked-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

