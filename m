Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EA317606A333
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 17:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6CkMhXB
Received: by kanga.kvack.org (Postfix)
	id 193AB6B00EF; Mon,  7 Dec 2026 12:55:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1455F6B05B0; Mon,  7 Dec 2026 12:55:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 00BD06B05B4; Mon,  7 Dec 2026 12:55:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7938E6B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:55:13 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 135F1120A69
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:55:13 +0000 (UTC)
X-FDA: 85517938506.17.92D0568
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 4B8601C0012
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:55:11 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q6CkMhXB;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796666111;
	b=BUKKGso64zFxlCTMwVwcKu8uEdY2itYUDM/bN7G0mUrZ4l2Ntm6mms9/yAG91r34zwlzpG
	HYDTM62MleCM1ElfKmiHDdpokxoUBrtD28QDHN1YEyfz7UvjWCjw/dGrCAHigUzeInl/Zh
	tWAEpn8oX1tLk9Im2q4LxQkrIzex2d4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796666111;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2/8fF6a7oWhEnzzLeg0EIM5+APDJsMMAHD4Dw4HYeC8=;
	b=z0cWGa7qnjCUjdIJDGrYrdHSpFBvqAXpcGHq23/wKfcEqPhHEThaoMBmQgqx3WiyuS9Mcf
	tUebFFdbsIHaB4ewZGJFPzU7X/SroQLPJEGch3aqtW1Fr6yTXSiH4A+Of48+n3sVN2sB8l
	YqzTxnAzb7HZh03AxYOch/x+Gn0v13A=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q6CkMhXB;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C603A62369;
	Mon,  7 Dec 2026 17:55:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D53761F00A04;
	Mon,  7 Dec 2026 17:55:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666110;
	bh=2/8fF6a7oWhEnzzLeg0EIM5+APDJsMMAHD4Dw4HYeC8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Q6CkMhXBSAhM59d6QlXukG6Gjnn8t1lr7Q7CKo0aomZcOLYpMbS49KcXX/hXM9q07
	 +mSObnpzQRePUkYnihuT/E6WqMwi1xMIQNAlDXH2JCBjBmyPAukxHw4emq4kfjFUew
	 vdyx1JwMk9bTHk7sfWiQutd2KOLljg8dzANZu7Xu1ZVErWrtNzugQi95RjOfxjfmRM
	 8XpyXlsVnWXti5dAK2qEyjPzwCpf4XyEnGi/s9OfpuVxFI3jQPRfDRxo3t9s4OtcDI
	 HkC8vUQvN4cVv4kFSRFJwlX5rydVpA8lp/oXN9Lj/BAR1YdAaYVKDrYHOKqHS9j4ej
	 gkXreurUNSW1g==
Message-ID: <67d6514f-13c0-4dab-82b2-58fb2c04d71e@kernel.org>
Date: Mon, 7 Dec 2026 18:55:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7] mm/migrate: don't batch the TLB flush when there is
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
References: <20261205103115.2552729-1-qiuzhiteng@hygon.cn>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261205103115.2552729-1-qiuzhiteng@hygon.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 4B8601C0012
X-Stat-Signature: mzunpm6cjsydhkdyrsu7fiqor7qruusk
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796666111-570682
X-HE-Meta: U2FsdGVkX1/KkBt3l29+Aba7nemVplSKJw/rH6PuHKL83o+MKwUsj1A75h1JOXWaNT+8bwuwq/vrN30QsHeM5OtPR6HC659ctKC+IbQyhxRUPKRZNyxQWFnr7hdU7a3+YM5/fO9wXmgn7NnfLk5CXPLcZRA5elmOuoB3HR6Zfz4vNk0Q5EUK1OFBScbeEc7Xpo8VLSwXLCPJuZe9XoaLtE/aYsF6m/QjdDXV878be/gEU+fVRXi5mronehDiGfqKH3Zt06GOTufvj8VCPpKVomFxetiAX4qCb2gv2lh8GPXlxG8LSE7PdTNvPe1c5el+zV93PyjDzEnAjahl64uqXv5MvB86Z9/R1qHdrChSw4ppBrW9nOKavINtv5a65+/GH80WEHTfV/ApPkcxFplvGBKk7kZI65BFrPJ1yib+GkzWuahBjatp4JcGj5L26zLybXYHYox410Wff35z727PVTzdtvhz69mST752AIp/YKwpJGy3osEi/13THxAMqsa9lFS2d0UzHzn6Cf6tVISqWAMwrEgrPEZKbwIr0QF3uoNvZ1lNdLswC0fWxpRJm+SfW23WhLAvWXPbo/wdcZP7lcfcMQH8O9PSpE9DkbEIMDqD+zDAOJvHIoROlKD6NCom8UT4MuD/me1673NaFRMkDMxNaV4O1g8IssajIHqekMB71gGfaMGqlgJE4ayQ9L3TKLyswIZDBRVZu8BiyMJ2ODekjKZsdyirScj575Q81GV8ezIy64uj1ZBKGkpGPP4PtYGWE/57zkyWRxkxsEtUrmzXIJkvVuc0sl1UJ6l3O3/h4IVfQFldyL0fnMv+M3dM7oGBpHAFZ4TWnnOMSGESeHGrJld7DFBwFMroIGBMxsGoFsqu8XQP0ex24t/jh1JgnG5lOhvaCJC+HSW2tkbPVNgIYYuMsUbZKK2qFmcAyYezzJEPC90Yzx5r3pJfSPaPwvvAuWlrkqKPYh5W+0I
 hQt36zip
 ho8xm/3RDEZdt5FYn9ljuFb0fFZ/yGzDO525i/Yac1Hk+zANEzeqru/4mcYEL4gt7ppeCWpcPkeSaT9YCkQTKVXS2tDUT4wAJS/7U1o88LfayZpZoFEVDVYkZRl4W2OLJKYxgptGF3HuLwJxDpjFNOSEcXWSCtWn+r8fr8FwOXo07LllzRslhvHg4p4iFWspRYA0h8OmafOVbMjwuUoGFZIgFTjJJKl+pAKU3wsT2SP8pcx/htcQ2hfC1UYqk7Rb+gDeo8buMRNaA5J8fFLDvdE0zJYzVYgNAO3Zq2UcCFupnN1Fnst9mAeuAHJqJXHdHQeVQS6ZmgjusQ6WcLBURDXhAiXENGmkA5G6XCCIgXGDlxcKsl1y5P/QUnH978oLXa9HYemgZ9aEFN9sNSIlHxZ6dxDmSdeg6pxE+HG28uEtPRNWZtz7RRpnI1GllXLGiE2KbV6bu30jHjway/N/sdXohBwIwncOZpn1blHqCPbGV/03bpyKPpu+hlG3k2ff8zPhFFeE0CicXRTUv706FzJWfbmoT59+zhFHtT6y1Kd1p5FJihtQ0e3TXq/SNHzvf0qLtPm9mui3zSzoNnsbLSg0j3JzPSojoeOeXl6Dk037ke9iqTg7tXoMjGOh4SgZO6yrxk0bGYivlOT9oes7i5Ny8LGUsk/PXRKYuu9H280kZUIXdEQbj6YznXw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 11:31, Zhiteng Qiu wrote:
> NUMA balancing migrates one folio at a time, but since commit
> 7e12beb8ca2a ("migrate_pages: batch flushing TLB") it still unmaps with
> TTU_BATCH_FLUSH like any other MIGRATE_ASYNC migration.  When the batch
> holds one small folio mapped only once, there is nothing to batch, and
> the batched unmap can leave mm->tlb_flush_batched pending, so the NUMA
> scanner's next change_pte_range() can call flush_tlb_mm() before
> changing the PTE table.  With migrations running concurrently, that
> state keeps being refilled, and on this workload the scanner often
> flushes the whole mm as it walks the PTE tables.
> 
> This slows scanning and keeps mm->tlb_flush_pending raised longer.  On
> x86, a migration that unmaps a PROT_NONE PTE while mm->tlb_flush_pending
> is set gets true from pte_accessible() and needs a flush too.  Without
> INVLPGB, the resulting arch_tlbbatch_flush() is a full flush.  The two
> feed each other.  In one run, 33% of the migrations overlapped a scan
> pass, although passes covered only 9% of the time.
> 
> The bare-metal benchmark compared the baseline with v5 on a two-socket
> Hygon 7447V (384 logical CPUs, 12 NUMA nodes).  Both kernels used the
> same v7.4-rc4-based mm-unstable tree and the same two Hygon die and LLC
> topology fixes.  The benchmark combined pointer chasing and allocations
> across 384 threads on a 120 GiB anonymous working set backed by 4 KiB
> pages.  For each seed, both kernels ran for 180 seconds with NUMA
> balancing on and 180 seconds with it off.  The throughput and interrupt
> counts below compare the baseline with v5.  The bare-metal benchmark
> has not been rerun with v7.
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
> Let migrate_pages_batch() choose the unmap flags for asynchronous
> migration.  If the current task already has a pending batched unmap
> flush, keep TTU_BATCH_FLUSH for the tail so it can merge with that flush.
> The pending state belongs to the task and may cover another mm.  Rmap
> sets current->tlb_ubc.flush_required after arch_tlbbatch_add_pending(),
> and try_to_unmap_flush() clears it after completing the batch.  When
> nothing is pending and only one small folio remains, omit TTU_BATCH_FLUSH
> if folio_maybe_mapped_shared() is false.  In that case,
> try_to_migrate_one() uses ptep_clear_flush() for a present PTE.
> Large folios keep their existing behavior.  For PMD-mapped THPs,
> set_pmd_migration_entry() flushes regardless of TTU_BATCH_FLUSH.
> 
> Link: https://lore.kernel.org/r/20261122171706.9376E1F000C4@smtp.kernel.org
> Signed-off-by: Zhiteng Qiu <qiuzhiteng@hygon.cn>
> ---
> Changes in v7:
>  - Fix the build failure reported by linux-mm CI for v6.  With batched
>    unmap flushing enabled, the CI parent (dd7acb657528) declares
>    try_to_unmap_flush_pending() in mm/internal.h.  With it disabled,
>    the header provides a static inline stub that returns false.
>    The static inline definition v6 added outside that conditional
>    conflicted with the existing declaration in the CI build.
>    mm-unstable at 2d2d9f22c9c7 has neither declaration nor stub.
>    https://github.com/linux-mm/linux-mm/actions/runs/47491537730/job/145585174003
>  - Read current->tlb_ubc.flush_required in folio_migrate_ttu_flags()
>    under CONFIG_ARCH_WANT_BATCHED_UNMAP_TLB_FLUSH.  This keeps the
>    pending check in mm/migrate.c and leaves mm/internal.h unchanged
>    on both bases.
>  - Built x86-64 bzImage and modules locally on both bases with batching
>    enabled.  The build on the CI parent included both MM selftest config
>    fragments used by the job.  On each base, also compiled eight objects,
>    including mm/migrate.o and mm/rmap.o, under UML with migration enabled
>    and batched unmap flushing disabled.
>  - The uninstrumented kernel on each base passed the p13a_single
>    single-page migration smoke test.  Traced both cases below in a
>    two-node, 8-vCPU KVM guest on each v7 kernel and reran the same v5
>    image as a control.  In both cases, the workload's first async batch
>    had global trace seq=2 on the CI parent and seq=1 on mm-unstable
>    and v5.
>    * Writeback: each kernel ran 200 attempts.  In the first async
>      two-page batch, the first folio returned -EBUSY with no flush
>      pending.  Both v7 kernels flushed the second page's PTE directly
>      and left no flush pending.  v5 deferred that flush.  The second
>      page reached node 1 with its contents intact.  move_pages()
>      retried the first page synchronously, so the final per-page status
>      showed node 1 for both pages and the test printed W_DONE valid=0.
>      The verdict uses the trace of the initial async batch.
>    * Eight-page batch: at least one of the first seven pages queued a
>      flush.  Both v7 kernels and v5 deferred the eighth page's PTE
>      flush and cleared the pending state at batch end.  All eight
>      pages reached node 1 with their contents intact.
>  - checkpatch.pl reported 0 errors and 0 warnings on the code diff.
>    With --strict it also reported one alignment CHECK for the two-tab
>    continuation indent requested by David.
> 
> v6 and earlier test results:
> https://lore.kernel.org/r/20261205062847.2517357-1-qiuzhiteng@hygon.cn
> 
> In v6, following Sashiko's review, the batching decision started using
> the current task's actual pending state.  v5 had predicted it before
> attempting the unmap.
> https://lore.kernel.org/r/sashiko-outbox-250401@kernel.org
> 
> For comparison, in the earlier 192-vCPU KVM benchmark with a 60 GiB
> working set, v5 throughput with balancing enabled changed by -6.6%,
> -0.1% and +5.5% across the same three seeds.
> 
>  mm/migrate.c | 42 +++++++++++++++++++++++++++++++++++++++---
>  1 file changed, 39 insertions(+), 3 deletions(-)
> 
> diff --git a/mm/migrate.c b/mm/migrate.c
> index f59dd50b3f229eb68098ab9b16b032f8fee36eb0..0737a373c850eadbaaa2710a4e77227e6069e1fe 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c
> @@ -1227,9 +1227,41 @@ static void migrate_folio_done(struct folio *src,
>  		folio_put(src);
>  }
>  
> +static enum ttu_flags folio_migrate_ttu_flags(struct folio *folio,
> +		enum migrate_mode mode,
> +		struct list_head *new_folios)
> +{
> +	if (mode != MIGRATE_ASYNC)
> +		return 0;
> +
> +#ifdef CONFIG_ARCH_WANT_BATCHED_UNMAP_TLB_FLUSH
> +	/*
> +	 * Keep batching the tail if the current task already has a batched
> +	 * unmap flush to complete, possibly for another mm.
> +	 */
> +	if (current->tlb_ubc.flush_required)
> +		return TTU_BATCH_FLUSH;
> +#endif

We'll soon have try_to_unmap_flush_pending():

https://patch.msgid.link/20261201-file_folio_flush-v2-2-994d587aec8e@kernel.org

-- 
Cheers,

David

