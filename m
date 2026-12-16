Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4DB89606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 17:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NF/65EGF
Received: by kanga.kvack.org (Postfix)
	id 54D516B05B6; Wed, 16 Dec 2026 12:04:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D7F46B05B7; Wed, 16 Dec 2026 12:04:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 39E5F6B05B8; Wed, 16 Dec 2026 12:04:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 05CD96B05B6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:04:07 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 35C2180AD4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:04:06 +0000 (UTC)
X-FDA: 85550468892.11.BA61A97
Received: from mta0.migadu.com (out-127.mta0.migadu.com [91.218.175.127])
	by imf25.hostedemail.com (Postfix) with ESMTP id B239FA001E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:04:03 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="NF/65EGF";
	spf=pass (imf25.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.127 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797440644;
	b=Rp6Srji+fERqCvF+fHREiFDLMyW0YgDjy75eOcF6N4mEjg3sVsy/UNa/DfsqH6PGfzW8gH
	7DGSyA5BR/WgyYAMAk8LbMyUcq30szw3ey4mp9jo9HtLnYZIQ+xulWZutXLtCdV9PoWfDT
	4C/NOrBxcWdjDinoYFHix9naQfEoEHM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797440644;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=foBPgX3QkVX7EzLbKPPQuMmJ5GtKi6B9Tz/C0t3pwAc=;
	b=5kMIuZbqi08fmSDZTf2B+X5lu1NsywqVub8wUrgxkpLl8Bkmib31sTyYsiJAmAC9dvoIcu
	FL2zdw84GyFq2/saFOHaL7QknJPyk9QVhNzbjYYyAVEcu1kVpkfg4+4rHuSafhM2ZaDl2m
	/sLgF37zNhLh8G0NXa8gqOJunkOpxjU=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="NF/65EGF";
	spf=pass (imf25.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.127 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=x6MOwwerdHEBhMw9Ti2PiNtFvfmNv7u8SsCDwwEOKAk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797440642; v=1; x=1798045442;
 b=NF/65EGF9ok57zAZfDv3TXfzfTscxp1mMMO9mcL32tTohyVteOIwDrMnRPyVcPn/kDLLD/d4
 fU+zrHHnKp6VwLw+mFdTYAel89inVHaDviEce83v4v7pizNmypupbpW7w5lj1HOB+nin5dBa9Nb
 WYybtuRC72a7ZffJavWvZBBg=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 750eeaa1cd64d1db;
	Wed, 16 Dec 2026 17:04:01 +0000
X-Mizu-Trace-ID: 750eeaa1cd64d1db
X-Migadu-Flow: FLOW_OUT
Date: Wed, 16 Dec 2026 09:04:00 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Vlastimil Babka <vbabka@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Meta kernel team <kernel-team@meta.com>, syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, 
	Masaharu Noguchi <nogunix@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH] mm: don't disable IRQs for swap cache removal in
 __remove_mapping()
Message-ID: <ayLEDoS37zHr3qJ6@linux.dev>
References: <20261216154455.2928575-1-shakeel.butt@linux.dev>
 <CAO9r8zM2iA0x8yHbpW+3=6bO0=E0QQ_Ka2n+uDUU-w68db1hhw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAO9r8zM2iA0x8yHbpW+3=6bO0=E0QQ_Ka2n+uDUU-w68db1hhw@mail.gmail.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B239FA001E
X-Stat-Signature: h3h14rtp893tsa841kd7qn5uxj5h7f48
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797440643-623283
X-HE-Meta: U2FsdGVkX18TsWhxESbv8irEHykRoILv8S/Pr7ztFOGYgoJhjl1bhOk2BFMwE7QyxqhnO+XqkGUcWqzAWdtdPbFVEYYZbaRWG6ce6CgJ7exbYKXVmNo6DGPJpVZt+wEOR9tm03jl5ixDmSJQA8bois4gQB/+y4OGIeEZ9tXw2BiO5S4n4EpnXxRALxl1CsEg6OsqDu0f33nrAj6GJWXIGQw0JYwNDJ5je67K9NqlteJcBPnx39n4XTwXuHUGdQXwXoz579XLx5aG1ndfPSaDXdTTpeJ9AIGQV/DH9UoTL91ZMyU8fx1RXNV2niOhhAKXuftCR2GsRNKCiwK9BM1PwikFi5CUh+oWicf4aYjD++5bgx5RF5aLBSfT2I3zI5yFS8KEuXWT+0zmARmFo5s/aviwaY5cRIrMH31/9FrWdHyJEAvgKSr3CJfn9MTJVz1KIXcTqpBXhw3wpOq2hY/d5g4AMrc7XUBG5+39ntB5FY9nrk7FT3QgzC6WkC449Wb4RfeMeuRBzJaQ27GOdQkL+EzJwX3uqXhxTi3xJpx/PoROVGSbXu2mFVy0PBHJ8H1fAEcEtMMdwu4cDHumlWwVnQDc9mpsnqu407+jzWNi9jxvaIzbNxiTcKcQ9wSEcM0dEPRCHVFGxFjcB0SriEOdlCUhnuwodSXsq3AxhG/lc9sxsgUjDmrj3cM9WeHgg0KNYy5uASnnRVadAS9NR9L3GDCIrQ6CuYGEF9iV3CGYNVz2m3RR+FMQ/pLt7tZKAPW0mzSnWDv4xgD127lsv765/21PVAL3AgagK7SUFvKlm1ozJxHXCM0AHI1/o+TpKEjHSANz5toEpkNP0fTEAkqeXdcEXcdDmr1IirXCGrqx95fHFO6f0lQxzbNCu0djIYDTFrNuaXsA7h0+rH3e2UBWUKQ3NaQmijSvXVMIj3eUpw99KU3L8tQzzNMwT2JSvZmiqCSKjcLdaVBIbYdcNiH
 WhQ1yrUL
 3owfa0LNCjOhGleKJZ9wdtYAg4CA078jPRlokV43Zylwh/97MeWkKDD99H4GAi5JGwwyggPYbP32bU+gcxAY7tAZPYdBcddipZWpkdABhCh3G/PXpY+dvYIHkOy7IJnjvefB7YBpdwS3ZfWvA+TAP/CRsX7A2QQxD4hshCmjEzU8cRQX5mf56i83V5hrULZeKEKtGdITxLMISiYeBXO10Wy81PG8z8MYTezPjrOyfqG/vqVk0R6sxtwu4Ly+n2T8QUGA6dCfkQym8+35tuYQWlv0ZTYOxEVnaKUnkACK/zibdBgSJZU6TCsoF4DzgcCB+M4Mrr/8VOcFFAL/xPPYX1f0+elUF2ZNVkmc8xVgslET6Pmm+Lhku6CMWtlT5hByc7Q6VXinjn4+q9G9fgvvNXlUDJ/rK0d39WsOrgAP23Wr53ZCI5Fmok2G+gsg4G/gQMF6WqAoaGpZuOhtp9BU3x7JHD2IEg+Q05or2PMe+UEw4X85V4duNs6qykeElWs7b94c7+k+i9myrmBoueeL6KfyApEMtv5xvzAZpJe66p//rQMSn4U5N5Ep6gwpN9opAw4EUuaXWTOrLMMrxkb6NEytzYkST1dQsn9hbovKQLqZ7N/+O5IJZmRi5vw+aqG6rMVdbOZz3Ua0wW73dZFUTCDWaoTF6K+RMD3nqKjXubFUdmrQpR0H4lK3+L/7bLbn5Xm1qj9cWPZ+sY5OPkrbdQ0yCUmhvowMeNyAZZeE6xJkfgAg2nhQG/d0W6p0XqCaPGQLilltWrBZX8OG7gxLzIqUK/ytI5K5dXvtXUXKqaLkkwehyKmYkYDt+NfIGS0QMA1BqpAC+zFKPlSX7U/3+fZxhl9zlyiuHVtuP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 08:37:33AM -0800, Yosry Ahmed wrote:
> On Wed, Dec 16, 2026 at 7:45 AM Shakeel Butt <shakeel.butt@linux.dev> wrote:
> >
> > syzbot reported a lockdep warning in __zswap_pool_empty(). With IRQs
> > disabled, __remove_mapping() can free swap entries through
> > __swap_cache_do_del_folio() -> __swap_cluster_free_entries() ->
> > zswap_invalidate(). When that drops the last reference to an old zswap
> > pool, __zswap_pool_empty() calls xa_erase_bh(), and spin_unlock_bh()
> > warns because IRQs are disabled.
> >
> > __remove_mapping() takes the swap cluster lock with IRQs disabled when
> > it removes a swap cache folio. The lock itself doesn't need this, as it
> > is never taken from IRQ context. The only reason is __memcg1_swapout(),
> > which requires its caller to disable IRQs.
> >
> > Only one part of __memcg1_swapout() needs IRQs disabled: the update of
> > the cgroup v1 per-CPU event counters in memcg1_charge_statistics() and
> > memcg1_check_events(). They use non-atomic __this_cpu_*() operations,
> > and the uncharge path can update the same counters from IRQ context.
> > The rest of the function is safe with IRQs enabled.
> >
> > So disable IRQs around these updates inside __memcg1_swapout(), as
> > memcg1_commit_charge() and memcg1_uncharge_batch() already do. This
> > replaces preempt_disable_nested(), which was needed only on PREEMPT_RT
> > where spin_lock_irq() does not disable IRQs, and
> > VM_WARN_ON_IRQS_ENABLED(), which checked the caller.
> >
> > Then take the swap cluster lock in __remove_mapping() without disabling
> > IRQs, and drop the IRQ requirement from the comments of
> > __memcg1_swapout() and __swap_cache_del_folio(). Nothing else under the
> > lock needs IRQs disabled. workingset_eviction() only does atomic
> > updates, the swap cache stats use the IRQ-safe helpers, and
> > swap_cache_del_folio() already calls __swap_cache_del_folio() with IRQs
> > enabled. Reclaim now removes a swap cache folio with IRQs enabled,
> > apart from the cgroup v1 event counter update.
> >
> > VM_WARN_ON_IRQS_ENABLED() has no users left. Remove it, together with
> > CONFIG_DEBUG_VM_IRQSOFF, which only existed to enable it.
> >
> > Fixes: 2732acda82c9 ("mm, swap: use swap cache as the swap in synchronize layer")
> > Reported-by: syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com
> > Closes: https://syzkaller.appspot.com/bug?extid=8c0d16449ca24f4c9d82
> > Suggested-by: Yosry Ahmed <yosry@kernel.org>
> > Tested-by: Masaharu Noguchi <nogunix@gmail.com>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
> 
> LGTM, thanks:
> 
> Reviewed-by: Yosry Ahmed <yosry@kernel.org>

Thanks.

> 
> Aside: I also wonder if shmem_replace_folio() should be disabling IRQs
> while locking the swap cluster.

Yes, shmem_replace_folio don't need IRQ disabling and even
__folio_migrate_mapping can be converted to not need IRQ disabling. Let's do
this cleanup after 7.5-rc1.

