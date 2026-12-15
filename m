Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88E6E606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 03:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/hC//Xk
Received: by kanga.kvack.org (Postfix)
	id DEABA6B05CD; Mon, 14 Dec 2026 22:00:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC2316B05CE; Mon, 14 Dec 2026 22:00:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CD79E6B05CF; Mon, 14 Dec 2026 22:00:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 078546B05CD
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:00:33 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 892A3140E9A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:00:33 +0000 (UTC)
X-FDA: 85544714346.20.B06436A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id DAFCA12000A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:00:31 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="c/hC//Xk";
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797303632;
	b=3y7uz3f1uFIV1SAzv4VJgZM3o+/xBbv1PsRftTE9yqJ+P1jihJ0ub1XdPfuiYSZa/wFTTb
	daTogZ/IiSUATJIkLz/Kno37JnHcWa7IGihSUdy99C6yQs3XeF+uPfz1+QTnw2Krq+wZyX
	T63KGIAWAYt6cMUqpHVK4Z3cKMZqDOc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797303632;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7XVxvIyg3NgFQrj229ugdLZkZz0aL7gEAS1UY3xd6Og=;
	b=jXywZkJA23tUcsRYlllqeABgwfMO1t2ODP8LgkqsabSRu7dqEEGw3AyMmXx2NTGL3pqa3W
	KPfeybl4XxwTY+stEYRX2b1G9oia6P57sXIX6jRy6YrTY26xLuu5pgYVr+jeko3T/W+BH2
	toQYuvbeXmR6O//XDRqrnnvkGof4wJo=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="c/hC//Xk";
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 73775613F7;
	Tue, 15 Dec 2026 03:00:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1D7D1F00936;
	Tue, 15 Dec 2026 03:00:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303631;
	bh=7XVxvIyg3NgFQrj229ugdLZkZz0aL7gEAS1UY3xd6Og=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c/hC//XkURq2nza7XsYh4ggoinWjaRLvQOww1ALx/kR27DaP3luPYAN78SNDkEvKK
	 6wdnPXQUcAuuNGTAmCgM4Rt+J0Nr90FMJRgzh1neUj7FyTBlHoAUiESMm/cekr5z6Y
	 8KOibF/Mjjnq5GD0h2XlfqP3SzZvSnIjv7ZjoYsRrB1uUlt5+3JzAIAFKjh9bO6YK5
	 bmTUoez/bF43Xxm96dZS6pie8hyfuFR/Eo0+fK3678a3JSBHDi8hNnS88SW5AolbaX
	 u2ft+3bPer+T/sTvKkVo2EsP67FVuxq8v+4XlX+Pw2yFFGnMc8Ac9ueh8+u8oGVGoT
	 LCh9dDkaKzgDg==
Message-ID: <sashiko-outbox-269876@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 2/2] mm: swap: add debugfs to set memcg max swap
 priority
Reply-To: sashiko-reviews@lists.linux.dev
To: "Youngjun Park" <youngjun.park@lge.com>, "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: "Johannes Weiner" <hannes@cmpxchg.org>, "Chris Li" <chrisl@kernel.org>, "Kairui
 Song" <kasong@tencent.com>, "Nhat Pham" <nphamcs@gmail.com>, "Baoquan He" <baoquan.he@linux.dev>, "Barry
 Song" <baohua@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Yosry
 Ahmed" <yosry.ahmed@linux.dev>, "Lian Wang" <lianux.mm@gmail.com>
In-Reply-To: <20261214025956.3098618-3-youngjun.park@lge.com>
References: <20261214025956.3098618-1-youngjun.park@lge.com>
 <20261214025956.3098618-3-youngjun.park@lge.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 03:00:30 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: DAFCA12000A
X-Rspamd-Server: rspam03
X-Stat-Signature: fpg4fpyzqqs6emfcq1u749fcpyaim71r
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797303631-598504
X-HE-Meta: U2FsdGVkX19XhhLXmGfkJUtoBVhshCNNHkj+gRodzuVjk0OSZsrcuKAD4SjIv7pjRf7wBguBON1KskDuWfUXPoaNzowy3Vt0gVZH0YcTZGXrDDLDsCHvfDs53JTzLNaateZmGRKhgg2D5i85/W2tfEBRP3KDmsrl0ndTDsHmkTeGDB8/icBg/hgVUHCK71DRMvrlGWMlxVJt46f1027AiRV5tAyOelv+jowkc8m7qW6HzlOPGjvBmM0fIKkuW9PlNYbg+r3MzaHE8XQmlVLT4aaMaJyTWLxbF+i5TcxPqTDf2kKMXTSHwQP329kn3EZlh7DR/TtxFX8hJ3P+OhPutyklEhOf0h8Hul5Jac1dsYvod2K6Raj0k0rSGM4fdmLJgYJ3xwxSKna4lNmG4FCa0TZmO4KTdb5oW+CjytFdnsrm0H/U5XjeHo126qRSS7u5e6a0yR90vmaC0C7gTz6UPrRT+lqv7D15iLY23fxzePre473ZfoCFXPQZkS6PLYL8ySjVTM6CPjZyiDT6e3XgExzhi6NJiKe8SQXXJN99GxQQ2TQevko0CogkDyRlW37HfsgChxHoC7uVznb/3AERNKDyKYd36xC68S5Eh5Lxysf1qfeloffOszggejArR4vRSO7IEWwbPE/JTZ47u9+tCGVruuh8c3ZKCM8UjWm3CgEMmOu3RAJB0sWrRpcxKblJOGkRHpi3K+2eKN7YhBBC8tX7JWYwaO353yg5HiXEUwmnXbFFBVG7QnNpjldml7wHuswMz1ipnu47HVhB22ugGubzochQ7lFgPfUQe/ldXQ1Y5c3/fG8br8wWWvyChyXlmbBSghiquN28oXP/bZqHaAl+k2BW7mfv4uGru8Wxho6CO51vApUIgOCKMn6mAR4sg/LZLWTJ1pDFC9HEHTYIOZBJY363vX1svEXXJ/ueTA+ubdnUWBv5ycHwkuw62aA38UARQjuSslME2qgd9c2
 cHsvr7gs
 XIO60iIDK2NsdBKUQdt0J34Crrl8qS5JL+O3KyRYv8XXs+s/oZ0F26RBzulbu+dyEZoOdNnFAmEr88GcD6ehJc/KDpyQ1Xm0VT+suKfoeztdfVXcz/ipdNKLjL9FGPpig7yDYHQi3rs4bQ4md4b7TbQgSw6QQO9OQAmIAycn3400U2IKo1D0zP61RDe8lziIvf77wmWKpqnVb52F8ZVpX44NsGjo76pl3j7BtrHqJgM6J5uPT7VBfDiSFmupcxW5iXGAKk2CIaY4vS6vwVU8k7gRqo8crgr2wDhr2JV8+J0aDwXCyM9SUx86yKzMJ3Qt25lPhgdMWMIQXw6YPog/g4JGs98zJf18K2Ls55XT2ho/jjtRsIHkVU3FUPEBJ9ghmqcp5DG6nplsE9wRHpYEkw1c3DCdalXCWVNCj1eZr0VsF/NJEXTDRqG9otDfZesz+bUD8r/2JMp6yrh42bFA27Alo6cwKC2QHAHRbtfDARMRGYr+quTljB3GkHxtSyPh4GTkzEEvtCNZ5uTePV4D4UTSzTGqSOiP7vRrrVo8kicIps8lM1/crUhtjJYbP1K3YwZaEo67WxjDV3TTiagnCjSwkOiJHn7Hn839mpYV0BqxwE/zC600qHImN2OiTidtHQq54WekOVLI1yudZj5IqWSaZ47AJka27OUehtNBkin7mhpJJYD1Aj4AdTl26zcDRkl8D8tumk2GHoSlE3vQJeFno68Fdu7dpZtQqlb8n4HclYBh6hGCNvEaEZGi3r7rukkE+RXsPVS+p8y9x6xfUpjN/BFo+HDPI3UXPAPlFhQcOmzAlLEwfFgslMyS+tnLpeQQgkrIE/dBeN1h3tGjJ+1Kt8Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [Medium] mm: swap: missing cgroup_subsys_on_dfl() check causes v1/v2
  ID collision
- [Medium] mm: swap: swap_alloc_fast() reads si->prio before
  get_swap_device_info()
- [Medium] mm: swap: O(N * depth) list scan in folio_max_swap_prio()
  swapout hot path
- [Medium] mm: swap: restricted memcgs poison shared percpu_swap_cluster
  fast tier
- [Medium] mm: swap: futile anon reclaim scanning and global swap lock
  contention
- [Low] mm: swap: TOCTOU race in memcg_prio_write() can leak removed
  cgroup entry
- [Low] mm: swap: memcg_prio_write() rejects multiple spaces or tabs
  between fields
- [Low] mm: swap: missing mem_cgroup_disabled() check in memcg_prio_max
  debugfs
- [Low] mm: swap: unbounded memcg_prio_list growth and single_open()
  amplification
- [Low] mm: swap: asymmetric cgroup namespace check in
  memcg_prio_write() removal
- [Low] mm: memcg_prio_check_id() rejects stat -c %i cgroup IDs on
  32-bit kernels
--

commit a1032c19b704db370b1f5af0acb3514624f061d1
Author: Youngjun Park <youngjun.park@lge.com>

mm: swap: add debugfs to set memcg max swap priority

This commit adds /sys/kernel/debug/swap/memcg_prio_max to configure a
per-memcg maximum swap priority and implements folio_max_swap_prio() to
return the lowest configured limit across a folio's memcg and its
ancestors.

> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 2f5674324b685..de765be604326 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c

[ ... ]

> @@ -1430,10 +1432,179 @@ static bool get_swap_device_info(struct swap_inf=
o_struct *si)
>  /* SWAP_PRIO_MAX, the highest swap priority, means no limit. */
>  #define SWAP_PRIO_MAX	SHRT_MAX

[ ... ]

> +static short memcg_max_swap_prio(struct mem_cgroup *memcg)
> +{
> +	struct memcg_swap_prio *r;
> +	short max =3D SWAP_PRIO_MAX;
> +
> +	for (; memcg; memcg =3D parent_mem_cgroup(memcg)) {
> +		r =3D memcg_prio_find(mem_cgroup_id(memcg));
> +		if (r)
> +			max =3D min_t(short, max, READ_ONCE(r->max));
> +	}
> +
> +	return max;
> +}

[Severity: Medium]
Can a cgroup v1 memcg accidentally inherit a stale cgroup v2 priority
limit here?

memcg_prio_check_id() and memcg_prio_show() resolve IDs only against
cgrp_dfl_root.kf_root, while neither memcg_max_swap_prio() nor
memcg_prio_check_id() checks cgroup_subsys_on_dfl(memory_cgrp_subsys).
Because each cgroup v1 hierarchy has its own kernfs_root with an
independent ino_idr starting at 1, a [removed] v2 entry with ID N will
match a newly created v1 memcg assigned ID N once memory is mounted on
v1.  While memory is on v1, configuring non-root v1 memcgs also fails
with -ENOENT or -EINVAL, whereas writing root ID 1 succeeds and caps
all v1 memcgs.

Gating lookup and configuration on cgroup_subsys_on_dfl(memory_cgrp_subsys)
would avoid cross-hierarchy ID collisions.

> +static short folio_max_swap_prio(struct folio *folio)
> +{
> +	short max =3D SWAP_PRIO_MAX;
> +
> +	rcu_read_lock();
> +	if (!list_empty(&memcg_prio_list))
> +		max =3D memcg_max_swap_prio(folio_memcg(folio));
> +	rcu_read_unlock();
> +
> +	return max;
> +}

[Severity: Medium]
Can the linear scan in folio_max_swap_prio() become a hot-path bottleneck
during swapout?

Whenever memcg_prio_list is non-empty, every folio entering
folio_alloc_swap() from shrink_folio_list() or shmem_writeout() walks
every ancestor via parent_mem_cgroup() and runs an O(N) traversal of
memcg_prio_list at each level, giving O(N * depth) work per folio even
for unrestricted cgroups.  Because [removed] entries stay on the list
until manually deleted, cgroup churn keeps the list growing and prevents
returning to the list_empty() fast path.

Indexing entries in an RCU-safe xarray or hash table keyed by memcg ID
would remove the linear scan without touching struct mem_cgroup.

[Severity: Medium]
Now that folio_max_swap_prio() can return values below SWAP_PRIO_MAX,
can swap_alloc_fast() race with swapoff()/swapon() and bypass the limit?

In commit "mm: swap: skip swap devices above the memcg max swap
priority", swap_alloc_fast() checks si->prio > max_prio before calling
get_swap_device_info(si), which violates get_swap_device_info()'s
smp_rmb() ordering contract.  Because swapoff() runs synchronize_rcu()
before flush_percpu_swap_cluster(), a concurrent swapon() reusing the
same swap_info_struct slot can race on si->prio:

CPU0 (max_prio =3D 50)                CPU1
                                    swapoff(si) [prio 50]
                                      percpu_ref_kill(&si->users)
                                      synchronize_rcu()
swap_alloc_fast()
  si =3D percpu_swap_cluster.si[o]
  si->prio > 50  (50 > 50, false)
                                      flush_percpu_swap_cluster(si)
                                      si->flags =3D 0
                                    swapon() [reuses si, prio 100]
                                      si->prio =3D 100  <-- data race
                                      enable_swap_info(si)
  get_swap_device_info(si) (ok)
  allocate from prio 100  <-- bypasses max_prio

Calling get_swap_device_info(si) before reading si->prio, and releasing
it with put_swap_device(si) if si->prio > max_prio, would close both the
data race and the priority bypass.

[Severity: Medium]
Can a restricted memcg poison percpu_swap_cluster and demote unrestricted
memcgs onto a slower swap tier?

When a restricted memcg misses swap_alloc_fast() because the cached
high-priority device exceeds max_prio, swap_alloc_slow() falls back to a
lower-priority SWP_SOLIDSTATE device and alloc_swap_scan_cluster()
unconditionally overwrites that CPU's shared percpu_swap_cluster with
the lower-priority device.  Subsequent swapouts from unrestricted memcgs
on the same CPU then pass si->prio > max_prio and allocate up to an
entire 2 MiB cluster from the slower tier even when the higher-priority
device has free space.  Conversely, while a high-priority device stays
cached, restricted memcgs miss the fast path and serialize on
swap_avail_lock.

[Severity: Medium]
Does reclaim spin on anonymous pages when a memcg's eligible swap devices
are full while higher-priority swap devices still have free space?

mem_cgroup_get_nr_swap_pages() still uses the global get_nr_swap_pages()
count across all priorities, so can_reclaim_anon_pages() and MGLRU's
get_swappiness() keep treating anonymous pages as reclaimable.  Reclaim
then repeatedly isolates anon folios and calls folio_alloc_swap(), which
acquires global swap_avail_lock in swap_alloc_slow() and global swap_lock
in swap_sync_discard() (or swap_avail_lock again in swap_avail_within()
for large folios) on every failed folio before reactivating it with no
progress.

[ ... ]

> +static int memcg_prio_check_id(u64 id)
> +{
> +	struct mem_cgroup *memcg;
> +	int ret =3D 0;
> +
> +	memcg =3D mem_cgroup_get_from_id(id);
> +	if (!memcg)
> +		return -ENOENT;
> +	/* An ancestor is returned if the memory controller is off on @id */
> +	if (mem_cgroup_id(memcg) !=3D id)
> +		ret =3D -EINVAL;
> +	mem_cgroup_put(memcg);
> +
> +	return ret;
> +}

[Severity: Low]
Will memcg_prio_check_id() reject cgroup IDs from stat -c %i on 32-bit
kernels?

When sizeof(ino_t) < sizeof(u64), kernfs_create_root() sets
root->id_highbits to 1, so cgroup_id() has non-zero upper 32 generation
bits while stat -c %i reports only the low 32 bits from kernfs_id_ino().
kernfs_find_and_get_node_by_id() accepts gen =3D=3D 0 and resolves the
target memcg, but the mem_cgroup_id(memcg) !=3D id check then always fails
with -EINVAL.

Either resolving the lookup to the full 64-bit mem_cgroup_id(memcg) (and
comparing the low 32-bit inode number) or documenting a 64-bit ID source
such as name_to_handle_at() would fix this mismatch.

> +static int memcg_prio_set(u64 id, short max)
> +{
> +	struct memcg_swap_prio *r;
> +	int ret =3D 0;
> +
> +	mutex_lock(&memcg_prio_lock);
> +	r =3D memcg_prio_find(id);
> +	if (max =3D=3D SWAP_PRIO_MAX) {
> +		if (r) {
> +			list_del_rcu(&r->node);
> +			kfree_rcu(r, rcu);
> +		}
> +	} else if (r) {
> +		WRITE_ONCE(r->max, max);
> +	} else {
> +		r =3D kzalloc_obj(*r);
> +		if (r) {
> +			r->id =3D id;
> +			r->max =3D max;
> +			list_add_tail_rcu(&r->node, &memcg_prio_list);
> +		} else {
> +			ret =3D -ENOMEM;
> +		}
> +	}
> +	mutex_unlock(&memcg_prio_lock);
> +
> +	return ret;
> +}

[Severity: Low]
Can memcg_prio_list grow without bound under ephemeral cgroup churn?

memcg_prio_set() allocates unaccounted slab entries with kzalloc_obj()
with no upper limit and no automatic pruning when cgroups are removed,
so missed cleanups accumulate dead entries and permanently disable the
list_empty() fast path in folio_max_swap_prio().  In addition,
memcg_prio_fops uses DEFINE_SHOW_STORE_ATTRIBUTE() (single_open) and
memcg_prio_show() walks the whole list under uninterruptible
memcg_prio_lock calling cgroup_path_from_kernfs_id() without checking
seq_has_overflowed(), repeating all work on each buffer resize once
output exceeds PAGE_SIZE.

[ ... ]

> +	rest =3D strim(buf);
> +	target =3D strsep(&rest, " \t");
> +	maxs =3D rest ? strsep(&rest, " \t") : NULL;
> +	if (!maxs || !*maxs || (rest && *rest) || kstrtou64(target, 0, &id))
> +		return -EINVAL;

[Severity: Low]
Does memcg_prio_write() reject inputs with multiple spaces or tabs
between the ID and priority?

strsep() consumes only a single delimiter, so an input such as "142  50"
yields an empty maxs token and returns -EINVAL.  Calling skip_spaces()
on rest after the first strsep() would accept arbitrary horizontal
whitespace between the two fields.

[ ... ]

> +	if (max !=3D SWAP_PRIO_MAX) {
> +		ret =3D memcg_prio_check_id(id);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	ret =3D memcg_prio_set(id, max);

[Severity: Low]
Can a concurrent cgroup removal and cleanup write race with
memcg_prio_write() and leave a stale [removed] entry behind?

memcg_prio_check_id() validates the cgroup and drops its reference
before memcg_prio_set() acquires memcg_prio_lock:

CPU0 (write "<id> 50")            CPU1 (teardown)
memcg_prio_check_id(id) -> 0
                                  rmdir cgroup
                                  write "<id> max"
                                    mutex_lock(&memcg_prio_lock)
                                    memcg_prio_find(id) -> NULL
                                    mutex_unlock(&memcg_prio_lock)
memcg_prio_set(id, 50)
  mutex_lock(&memcg_prio_lock)
  list_add_tail_rcu(...)  <-- inserts already-removed ID
  mutex_unlock(&memcg_prio_lock)

Moving memcg_prio_check_id() inside memcg_prio_lock would serialize
validation against concurrent cleanup.

[Severity: Low]
Does skipping memcg_prio_check_id() when max =3D=3D SWAP_PRIO_MAX bypass
cgroup namespace confinement for live cgroups?

On the set path, mem_cgroup_get_from_id() enforces
cgroup_is_descendant(cgrp, current_cgns_cgroup_dfl()), but writing
"<id> max" skips that check even when id is a live ancestor or sibling
cgroup outside the writer's namespace, allowing removal of its limit.
Similarly, memcg_prio_max is created with mode 0644 and memcg_prio_show()
dumps all global host cgroup IDs and paths without namespace filtering.

[ ... ]

> +static int __init swap_memcg_debugfs_init(void)
> +{
> +	struct dentry *root =3D debugfs_create_dir("swap", NULL);
> +
> +	debugfs_create_file("memcg_prio_max", 0644, root, NULL,
> +			    &memcg_prio_fops);
> +	return 0;
> +}

[Severity: Low]
Should swap_memcg_debugfs_init() check mem_cgroup_disabled()?

Even when booted with cgroup_disable=3Dmemory, cgroup_init() still
initializes root_mem_cgroup on cgrp_dfl_root, so writing the root cgroup
ID passes memcg_prio_check_id() and adds a rule to memcg_prio_list.
Because mem_cgroup_charge() is a no-op when memcg is disabled,
folio_memcg() is always NULL and the accepted rule silently never takes
effect while disabling the list_empty() fast path on every swapout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214025956.3098=
618-1-youngjun.park@lge.com?part=3D2

