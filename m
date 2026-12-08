Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8320F606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 03:09:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YJQmbDVW
Received: by kanga.kvack.org (Postfix)
	id 7EBC46B05B5; Mon,  7 Dec 2026 22:09:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7753C6B05B7; Mon,  7 Dec 2026 22:09:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 63C756B05B9; Mon,  7 Dec 2026 22:09:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 280006B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:09:52 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D1A7CC0B76
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:09:49 +0000 (UTC)
X-FDA: 85519336098.11.2BDB034
Received: from mta0.migadu.com (out-57.mta0.migadu.com [91.218.175.57])
	by imf25.hostedemail.com (Postfix) with ESMTP id A6381A000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:09:47 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=YJQmbDVW;
	spf=pass (imf25.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.57 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796699388;
	b=JbYxbzD4T/zZvos5emUaXWHnnv7TcOMLQei2AmZBASKLaAeOp8KBpG3DigC8DMRkRuaOID
	MasFnE12vN+JQ5TcN97hMv4e5xrhJFNMiYAlMDtWm7f/J70Wrz/pk1rm1AqSZ9DC71AZlY
	dCQ9JldbfuC6b8cxXYmSZLYmuZ6w644=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796699388;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=B1H6kTEMRlJGrlvmDUTnhCsW0YGG7hP68oU0ik5E9Yw=;
	b=2tFQcIbRDPyIc4Y6i49n/6VcjQ5L8vDPd8N/kLgU0t/oAvnVVxwiKkdqBEcvYm7I0LA4Zt
	ino8F0qZhiUVdxF2qDKYDPJgw8NpjaeHCKIaNM/XZq54tGY5NdsAdY8bUqcQ9DuQ/KHLMX
	uh65/yD6W/wAlAKgI6YgOFpCwdUwvbI=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=YJQmbDVW;
	spf=pass (imf25.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.57 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=tTYlCOmhYlq6XYFaYcz3Sik41fI4cNIp915VQ/2MVPI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796699386; v=1; x=1797304186;
 b=YJQmbDVWHLbcBsuU1EMRqD79OogN9UZox9q15cIWvXfMkhbH6cKa/QMGsfmoY34mryOeMJOK
 Memq2RPkpOxoi/hIFejggfj5J/7MOlo/fVg9GEbgjSnTmZHDiL6EgY1VM66FbokxRjcjRmQ7vt9
 N9AYO/S1zljCyxFCSEK4aG1U=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 1a8c44b20900dc8f;
	Tue, 08 Dec 2026 03:09:46 +0000
X-Mizu-Trace-ID: 1a8c44b20900dc8f
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 11:09:37 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Muchun Song <muchun.song@linux.dev>
Cc: Harry Yoo <harry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>, kernel-team@meta.com,
	linux-mm@kvack.org, cgroups@vger.kernel.org, stable@vger.kernel.org,
	Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
Message-ID: <axd08Xy4XsmKroq4@fedora>
References: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
 <axctWWujs0DKWQF4@thinkstation>
 <axdh31IhAVHrPvkS@fedora>
 <7F23A447-9C76-496C-8982-E14AB2A6F3CB@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7F23A447-9C76-496C-8982-E14AB2A6F3CB@linux.dev>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A6381A000F
X-Rspam-User:
X-Stat-Signature: fzm6b66f6ewcx3tr5hdyxey7w3aok855
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796699387-695562
X-HE-Meta: U2FsdGVkX1+7Bh2n+K/uJJk+eiTEdM6BV5zdCYtw31+Fno414Bvpxqk2JRbY0nFZFR8uUHluUHauYGNh+Uiey80andClRiXL4sK5Jp74cmqIaE/0Kedu6LvfCC1EVSFbLuJvRupfeRG04pJq/DHcZLwF0H8zzXc0XjAohcSfVTSV/0/wxLTDj+JFnioECNPqPQsggwqWF8J6E7ohni4dlUoVog28cgAixR9KrQdR+y9kMARHaQe5C5aVVppP9UAEVZb5vvBqg8pDRl8FFE5efEVbR+m7mr+eFYF3k3CGKlVIK7Ac8ANSzR53Cna2NC1X63/pjDU/t81QZstciiBGiD7B8BMNr2QmXEePyjdl3FfoGbm37ikJaEbnxL0umeNqZOWFVN1qvANJIqiKBwU+fJne2E4UjWfNYUaA6OROtnt5q69r24Wkv/2zie+TMOjPb0wZHwv1/h+XTKV7JdRCzfwxuUP9sY86wf9gdC1JyGBqskwuUzetbzgY2sNo6hycQYTN08MFtXkq1JUy6LI92Xe1HkTr29qUhRCRwEp9ZILcGOAMWTGdorUvN76T9lRi6Z4pUq5jQBm67W3g+ZDgS/aYm4nQqnUDULTkvlZIyXxmvk3w4iMhNrn6tzV4woggoaGXlFjBSLLCenbHwSWZX6fhsPX9qSpH+dDwxeP60ZvVXUKb6o5m1Q6PsnOOXBKqwy/LNkwYyoqaOqCg5Q9b1AjQlg/DHR+D/GSE7Uc8URDbSNwakPzdmvmaiPU4rh/JHwSJJQT94aZONN9ZREIl/in2yznMSkGJE+wUksHA9LwSywxH7H0cljSfD5JGGCcJxznkv2exQnkiBipD3R08WiQp+ijpAG/dPQxNomk32v6sG3scVHFQGt64UyPHMzFgz41qKWPXpKkOueqTnHxw3HQ3kO/3kNW8nj3loM70FNjP3h9e+D1lf38m0dZyzaqXDivWOdB/j1xeQ8QyN35
 e5gW/4S2
 vxJTx3w3oJ6PGVz8fQMUnX2FtQ4r6KyoAOASgWH7j1KkfIiDS+ZJxZMXd+gbIP32fpcZYoXTxLT+xsolFc2GhJvxKOhZduN1J8BcuKpRElW11No3gzfmnaWHlGy6R2SSFJasauzQsDqmfgetixgqPLs2Ko1IlWXhiW8FbnVu8GXU9xoaL0paYrq8VrccDpg0DSxe4ymgiVjomUpteewrH+f3wXOCBHH1P9v88+UOallMZTbIuggUoNZaXLwFKgg7Wvdb1tAaDeFLrZiW6WMimiVTHRJCuXphrEJXG2y9OADin3U8iwFrLgK0m4rh2o6xQCKWjJ0MI/5NlSjRw7ZzrId7Fj8ByeUWQo2kDJg3QCSiAQUN1I2wQ84dildkG/WKH4q08IgcagMWDW5u2uOiMaL+AHeIMYzY3f9iQInVq3RlD2CkbwZuY19F6+uXGFddaMmtl1/lYfrEk0LzFhjvAnKNeXpk2RhVLfnLmIhTGYf6HLhKEXJEgx0xoNnnBP2/itWhVVa/GPfVAavpjWR8jR2XhOGC4aBskF49VOCdj740jJZkQuvYZOCz4usO8BmroB5sZ5hNzkuYCp16lbaJACZo3NwUxkZtmhT2YFMqJYIg/FoKfNXp/5B3CWPpsXq5RheMmXirtTYsMtYdXp9b18Jgg3B0VxpT5JfrL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/08/26 at 10:35am, Muchun Song wrote:
> 
> 
> > On Dec 8, 2026, at 09:48, Baoquan He <baoquan.he@linux.dev> wrote:
> > 
> > On 12/07/26 at 10:12pm, Harry Yoo wrote:
> >> On Mon, Dec 07, 2026 at 09:07:25PM +0000, Harry Yoo (Meta) wrote:
> >>> When a memcg is dying, commit de4660898b7a ("mm: mglru: fix stale batch
> >>> updates after memcg reparenting") made the MGLRU page table walker apply
> >>> its deltas to the first non-dying memcg to make sure they are not lost
> >>> on a child memcg whose memory might have been reparented already.
> >>> 
> >>> This implies that the parent of a dying memcg may have inconsistent
> >>> lrugen->nr_pages[] until the child is reparented. The deltas are applied
> >>> to the parent first, and then the child's folios and nr_pages[] are
> >>> moved to the parent at memcg offlining, so the stats become consistent
> >>> again.
> >>> 
> >>> However, if either 1) MGLRU is turned off or 2) all memory of a zone is
> >>> offlined while the child memcg waits for offlining with its deltas
> >>> already applied to the parent, nr_pages[] stay inconsistent and will
> >>> never recover. This also leads to inconsistent Active/Inactive LRU stats.
> >>> 
> >>> This shows up as a warning in lru_gen_exit_memcg() when freeing the
> >>> child (it triggers even when MGLRU is off) due to a non-zero value
> >>> in lrugen->nr_pages[]:
> >>> 
> >>>  WARNING: mm/vmscan.c:6223 at lru_gen_exit_memcg+0x2e3/0x3c0, CPU#2: kworker/2:0/32
> >>>  Workqueue: cgroup_free css_free_rwork_fn
> >>>  RIP: 0010:lru_gen_exit_memcg+0x2e3/0x3c0
> >>>  Call Trace:
> >>>   <TASK>
> >>>   mem_cgroup_css_free+0xc0/0x190
> >>>   css_free_rwork_fn+0x121/0xfa0
> >>>   process_one_work+0x98b/0x18b0
> >>>   worker_thread+0x4e6/0xdb0
> >>>   kthread+0x314/0x3f0
> >>>   ret_from_fork+0x5dc/0x770
> >>> 
> >>> Split __lru_gen_reparent_memcg() into __lru_gen_reparent_folios() and
> >>> __lru_gen_reparent_size(), and add lru_gen_reparent_size() to move only
> >>> the sizes. Move nr_pages[] during reparenting even when MGLRU is turned
> >>> off at runtime.
> >>> 
> >>> As pointed out by Sashiko [1], walk all zones (not just managed ones)
> >>> during reparenting. This means __lru_gen_reparent_folios() will now go
> >>> through all zones, but the reparenting path should not be frequent
> >>> enough for that to matter in practice.
> >>> 
> >>> Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg reparenting")
> >>> Cc: stable@vger.kernel.org
> >>> Link: https://lore.kernel.org/linux-mm/sashiko-outbox-253315@kernel.org [1]
> >>> Reviewed-by: Chris Down <chris@chrisdown.name>
> >>> Tested-by: Chris Down <chris@chrisdown.name>
> >>> Acked-by: Kairui Song <kasong@tencent.com>
> >>> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> >>> ---
> >>> This was found while testing Kairui's MGLRU-FG v8 series. The series did
> >>> not introduce the problem but patch 7 made it much easier to reproduce
> >>> the problem as it exposes a new path (folio_mark_accessed()) to the race.
> >>> ---
> >>> 
> >>> Changes in v2:
> >>> - Skip gens with zero nr_pages in __lru_gen_reparent_size() (Qi Zheng)
> >>> - Walk all zones instead of managed ones only when moving nr_pages[] (Sashiko)
> >>>  - I was able to reproduce the issue (quite artificially by inserting
> >>>    delays) without disabling MGLRU and confirmed it's fixed by this patch.
> >>> - Collect tags (Chris Down, Kairui Song)
> >>> - Link to v1: https://patch.msgid.link/20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org
> >> 
> >> Now Sashiko looks happy, good.
> >> 
> >> I'm bit less happy because I feel like I'm overcomplicating the fix to
> >> optimize things prematurely.
> > 
> > After fighting with Sashiko for a while, I personally feel that we should
> > not follow Sashiko's threats and suggestions completely. We need to find a
> > balance between maintainability, readability, and closing every gap to make
> > the code bulletproof in theory. Sometimes, when a scenario is very unlikely
> > to happen in practice but closing it would greatly increase code complexity,
> > we should have the courage to say no to Sashiko. Personal opinion.
> 
> My personal view is that if this is a frequent path, we should do everything
> we can to resolve all the race. If it is an uncommon path, I think we can loosen
> the rules.

Hmm, sometime it's hard to say, I don't oppose your saying on frequent
path. Maybe need judge case by case, because people may have different
thought about 'frequent path' and 'uncommon path'.

As for this patch, I tent to vote the simpler version Harry pasted
later for a hotfix.


