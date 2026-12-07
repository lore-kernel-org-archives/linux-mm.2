Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD4E4606A33E
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 22:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IN4AO1tI
Received: by kanga.kvack.org (Postfix)
	id 91D506B05B1; Mon,  7 Dec 2026 17:25:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8CE796B05B3; Mon,  7 Dec 2026 17:25:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7BCBF6B05B9; Mon,  7 Dec 2026 17:25:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F38DB6B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:25:18 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 7116E804C0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:25:18 +0000 (UTC)
X-FDA: 85518619116.11.6836B06
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id C439F80012
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:25:16 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IN4AO1tI;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796682316;
	b=FOGqnQ+GIFI6YQrDvlI49xH0T9nGIb41C7GKEfgUIAauyHWrTvYEeRsQq+cKx6yPQTPw3l
	YXUGs8JSmS7+54eyesv6zScGrTDFkmAoYf+Ps3cuoCzv56vcGe7qfLyUDKxPwo03gN7vsK
	YKgTc0G3C/Q/dFOItxDg/yVJKU4XXiY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796682316;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NFppRYsLVvflmzeVUk004vWPAIB/41MPjT+VnSQhbX8=;
	b=nKtQWO7prvu8W4X+o/nOGd2yYNrsUof21Hzv4kd5oRQaLfxnJsS+ZIvR0jUXPCV4W816yv
	sgBkf6KZS8Xv51K5IMLQbNBpW25JtH8szqJXuAKAiQ20xjApRDHNMLkZBSxuVNelHFpX3l
	h3QPOlSo0nQt3Io04qYvIM9e5AyfFho=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IN4AO1tI;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 591F46231A;
	Mon,  7 Dec 2026 22:25:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1EA81F00936;
	Mon,  7 Dec 2026 22:25:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682316;
	bh=NFppRYsLVvflmzeVUk004vWPAIB/41MPjT+VnSQhbX8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IN4AO1tIGiDC+nRKfNTEAw3pnSdS52jL6vBsZvMzYOHY/xfzrftFlXu5JpYpr1QL8
	 EpstvXX7oSprt53VQsilw+cp3aIBzK3qEYSK9U+d8xE6EZYl4lN3Y81psIXjtLzL1T
	 Mpg00m883S9lKftpt56+pr0Wo+YK+Ua9RhQwoEMsFP7kjc0L/7E4WOVDwejuoNqU1R
	 Tf3amffKVFuhM1smkLyC53O9QVcv0OPxbmDoMKa46z1HC/DYqzDyB43ypdJpYJnq7S
	 jqulwcsy5zS085Vx81SkSU2FfcPOk0ZPy4XIxd6sRSxnUKPUJjq9WonrB+R6bjt/YZ
	 HeSE7UmFTjwpA==
Message-ID: <sashiko-outbox-255282@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] memcg: cache whole pages in the per-CPU objcg stock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Tejun Heo" <tj@kernel.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>, "Muchun
 Song" <muchun.song@linux.dev>, "Harry Yoo" <harry@kernel.org>, "Shuah Khan" <shuah@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, linux-mm@kvack.org, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Vlastimil
 Babka" <vbabka@kernel.org>, kernel-team@meta.com
In-Reply-To: <3cc982520a64babca03cbeb8588bb6eb32ef9336.1796670031.git.chris@chrisdown.name>
References: <cover.1796670031.git.chris@chrisdown.name>
 <3cc982520a64babca03cbeb8588bb6eb32ef9336.1796670031.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:25:13 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: C439F80012
X-Rspamd-Server: rspam03
X-Stat-Signature: 3ni4fjxatjz1muo76wnmn4g4f4a4ts3u
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796682316-677272
X-HE-Meta: U2FsdGVkX18xH+DtJBaBX3+NVQxLpD40bhfi6crJQPjc+dW803W1gv0B3YRzfZDOr6kM7HG6/eUWoRt/woYsQdXGOl1qAHfBxUn8KrHVKsbJvJf4eV+BbEENudvMKj1zgtTEKzWEjcubPWr0chvAN94DMBZuxyuWzLufPNeRd6zn7EaVEpu75taBUQFP1JEwd0neSrihtlp7xOdo5eEYrUOBzyAqCtUukp9S75vmTZCFj2d9Q3Gfkgk7bVrDDNT7Gu+20auuOjlv6BaOoy7UYRb9WUqrjigFcGP8vU2cB6qSLnz1yOU1pWmU3DHTKOEr8Rb44mV4UN1xY3+jLi7blKbIeXG0tfaYAym7tWXuGq2iALkvU47jPVMF4R8h1yngSr68EHfC4W6TVP/g5D5W8AOjcZFQcjYepZ5E0TPTtnFKTspzan1hp+XDGIu88h1f8Vg8Nank/ZjGmgVxCJMZ8JfF2HrzoMnWMFWMrirjNC9d49XHP1T4bsy4yUOT3CDT8YxJSYd2kmAbZgVGCBUp+UYcl6+S1IUCbUgO8wBKgJxXK0JHb/T2QxInGdHJA6r2UdtV0lawHKBmLPlD+7jAZuG5qF6Lk/mz7gzqYnQG4iSMRfxiPpWOMRk8a7/Rgm4jccMOZ6bXzstOWtouxrZ9w0FbRqjXvKMRV8L0VGdVIvgW80QJ3+Ri98gmiypWHFRWDq4cTMBtI6qvyooFZ6aftlZop9tQB57Aolx/dAcEzZ2DeWo6SeaKU7ID08OlN/Q6JYzBrEMRKCZOQAFMvnZUZBGyuSVog4YAE4aYkECwMSLy01UGEw5lc2VSj593fvegON7yVy+OAgECFRw1aSxduaTf5hOywIlvRiyGyc1dZ7TD7rG5AS8Z0wKc1FUFNTC5NOxuijiT5Vp56dxjOBF1XL90lhrkmbm2cFM+mz3Yi+ThEvaMYxTS5NTYe0fxNDyPWIvr1QXTPRm/AEgcWRy
 DjWb1eqY
 Vlt68A6z/tJ59UaQP3c7FoatDopCnY7DTPBNGgv3TyODvSqztbKS2fh9JmOmJaeCUof8AjFKE80HtqKhjeVW1vmSbvp++fgwHRAgPKZOMmEnA8Nuw4yCScl8KWFoh7nWGlWP0sT2OeG1H4ncxz66d+DgoLNoX0akcY/TaZ5A5t5jLEgbiWulkdUXw6KeTmqSOG3VkD+HHNajDbVic2P06mmY/7NC7UVbkAVB2p3xvC6SunGFWLGnh38lelFwpLSl2Ywzm/ropCF5ru+u24MoYS9sxEimdcsNDBdzujev4X01Plg6NqlFbAF2x1v/WXxMTj3ERnpV8F241rSW/OZZN+UZHnzmFru/T4Urib1RE+/p9qFPC9fccYqO5yLBCG3f/BHI647TWsjJd7KqEE2WKLiwOPS3X9apI5ATNAasjp68OXqi1SxTkJs4VsZww8hLr8ztIkxK9CW7/nHcyAdEZdBLsJtQ/MA52FzvcAsPuMv3EQF5F66iZpEyI26cnOlMJ4qSNLkufBVoEbbR1fbqLppN4lnzQiRoD0f5hlIiKKZMbIxOmkCbpLypwEh+BdOjuL7Y6K2AMkFqZbLYJArCzmTQKr3CK9CKwvSNmArS7pvIS7KA2jw0WpYd9v3I8+bTDwM/bDThRk+mv5V8sF/dE/cQN2b2M5MPs69F72RCngTHdsemF3doptOsJ0ENE8ES2AouhP9hcHQW9fo5e2I+q3V+2Bl3MdUU6RshZqNwlUpcKZ8NgoL/C8y8+SpLhJFDo3uLIPVDPRH06EBWRwkv4qtZOEpRq0FEfMbuj+U2efvdnAC3QGUfzzt6jvC7sNLThFSV50PvNaxCrvGPyr5OYYHpCL+u6RvMGmkwpxyGUD8YK2HI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: obj_stock slot eviction bypasses memcg_stock to global
  page counters
- [Low] mm: unsynchronized percpu_ref_is_dying() calls on objcg->refcnt
--

commit 8bc9e7441620fa4e6b17922dd6193a9049471f1b
Author: Chris Down <chris@chrisdown.name>

memcg: cache whole pages in the per-CPU objcg stock

This commit adds a per-slot nr_pages[] array to struct obj_stock_pcp so that
per-CPU objcg stocks retain up to 32 whole pages per slot (trimming to 16 on
overflow) instead of uncharging whole pages immediately, and checks
percpu_ref_is_dying() during refills and drain scans to avoid leaving cached
pages on dying objcgs.

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index b2bbc1c0fef8c..fb766ef066e4e 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c

[ ... ]

> @@ -3525,20 +3539,18 @@ static void drain_obj_stock_slot(struct obj_stock=
_pcp *stock, int i)
>  	if (!old)
>  		return;
> =20
> -	if (stock->nr_bytes[i]) {
> -		unsigned int nr_pages =3D stock->nr_bytes[i] >> PAGE_SHIFT;
> -		unsigned int nr_bytes =3D stock->nr_bytes[i] & (PAGE_SIZE - 1);
> -
> -		if (nr_pages) {
> -			struct mem_cgroup *memcg;
> +	if (stock->nr_pages[i]) {
> +		struct mem_cgroup *memcg;
> =20
> -			memcg =3D get_mem_cgroup_from_objcg(old);
> +		memcg =3D get_mem_cgroup_from_objcg(old);
> =20
> -			memcg_uncharge_kmem(memcg, nr_pages);
> +		memcg_uncharge_kmem(memcg, stock->nr_pages[i]);
> =20
> -			css_put(&memcg->css);
> -		}
> +		css_put(&memcg->css);
> +		WRITE_ONCE(stock->nr_pages[i], 0);
> +	}

[Severity: Medium]
Should hot-path slot eviction in __refill_obj_stock() demote cached whole
pages to memcg_stock instead of calling memcg_uncharge_kmem() directly?

Before this patch, freeing paths flushed whole pages to memcg_stock via
obj_cgroup_uncharge_pages() -> refill_stock(), so evicted slots rarely
carried whole pages.  Now that a slot holds up to 32 whole pages in
nr_pages[], every slot eviction in __refill_obj_stock() calls
drain_obj_stock_slot() -> memcg_uncharge_kmem() -> page_counter_uncharge()
while holding obj_stock.lock.

When a CPU touches more than NR_OBJ_STOCK (5) active objcgs (for example,
across multiple cgroups or NUMA nodes), each eviction incurs hierarchical
atomic_long_sub_return() contention on shared ancestor page counters, and
subsequent charges for the same memcg miss memcg_stock.  Full-drain callers
of drain_obj_stock() still need memcg_uncharge_kmem(), whereas eviction in
__refill_obj_stock() can return pages to memcg_stock via
obj_cgroup_uncharge_pages().

[ ... ]

> @@ -3582,6 +3594,12 @@ static bool obj_stock_flush_required(struct obj_st=
ock_pcp *stock,
>  		objcg =3D READ_ONCE(stock->cached[i]);
>  		if (!objcg)
>  			continue;
> +		/* a refill racing with offline drain can leave pages */
> +		if (READ_ONCE(stock->nr_pages[i]) &&
> +		    percpu_ref_is_dying(&objcg->refcnt)) {
> +			flush =3D true;
> +			break;
> +		}
>  		memcg =3D obj_cgroup_memcg(objcg);
>  		if (memcg && mem_cgroup_is_descendant(memcg, root_memcg)) {
>  			flush =3D true;

[Severity: Low]
Is calling percpu_ref_is_dying(&objcg->refcnt) safe here without
synchronization or an objcg reference?

percpu_ref_is_dying() performs a plain load of ref->percpu_count_ptr and
requires callers to synchronize against state transitions and only call it
between percpu_ref_init() and percpu_ref_exit().  In
obj_stock_flush_required(), only rcu_read_lock() is held:

CPU0 (drain scan)                 CPU1 (owning CPU)
obj_stock_flush_required()
  rcu_read_lock()
  objcg =3D READ_ONCE(cached[i])
  READ_ONCE(nr_pages[i])
                                  drain_obj_stock_slot()
                                    obj_cgroup_put(old)
                                      obj_cgroup_release()
                                        percpu_ref_exit(&objcg->refcnt)
                                        kfree_rcu(objcg, rcu)
  percpu_ref_is_dying(&objcg->refcnt)  <-- races with / after exit

Because percpu_ref_exit() and percpu_ref_kill_and_confirm() perform unmarked
read-modify-writes to ref->percpu_count_ptr, this triggers KCSAN data race
reports and relies on internal percpu_ref_exit() layout.  The same KCSAN
data race applies in __refill_obj_stock(), where local obj_stock.lock does
not synchronize with memcg_reparent_objcgs() calling percpu_ref_kill() on
another CPU.

Tracking dying state via an RCU-safe READ_ONCE()/WRITE_ONCE() field on
struct obj_cgroup (or annotating percpu_ref_is_dying() and its writers)
would avoid both the data races and the post-exit contract violation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796670031.gi=
t.chris@chrisdown.name?part=3D3

