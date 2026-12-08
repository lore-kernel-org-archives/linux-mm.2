Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D452606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 18:00:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EETVo5R+
Received: by kanga.kvack.org (Postfix)
	id DD2C06B05B3; Tue,  8 Dec 2026 13:00:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D83DC6B05B4; Tue,  8 Dec 2026 13:00:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C98CD6B05B5; Tue,  8 Dec 2026 13:00:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A3E436B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:00:57 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E49BE1401A5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:00:56 +0000 (UTC)
X-FDA: 85521581712.27.51ABF70
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 3BEBD14000B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:00:55 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EETVo5R+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796752855;
	b=6YCq27pOFbv/ZkNy38/Rh8J0u8Gb2bCJmqoHBRh96i8x0fHHO7jHTIJOEBPCwT8CTKWSak
	hRY7Qj1I8LLZOizbzEM4q52k/dYZwsvWkpANjhB4CPriEqzy3spmuWkE6IGzjnSYxwyQu7
	wtensHMoy6y33q02VjOCC3L3UTsKJxU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796752855;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nuGhB4uD3N32qDFPPasuFa+S0idQs06Gr1tmwdPE4tE=;
	b=m1Ymivyui1rBjwmYdZ/388HB6ld5uag5bclNLjadxakvutQ1Gc9jsyPDe6Nks7mS3GUTg0
	2FOGqRvl226IgXAYR+n6ludrU+qa17j3o9vTlu6bGd88uvZdFs5aHvvoHzgnCIQP/rKlXt
	RAgj3iFUPevAoBJy988XB6uKt40tABk=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EETVo5R+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 413DE62727;
	Tue,  8 Dec 2026 18:00:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98CAE1F0092B;
	Tue,  8 Dec 2026 18:00:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752854;
	bh=nuGhB4uD3N32qDFPPasuFa+S0idQs06Gr1tmwdPE4tE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EETVo5R+RMLTwNP+0Oq0K4RNkrAiF/G8zzAlDSVl5aRDod9+IRBZnBZ2DYKqPiD7A
	 LbdVlkYWLci2tZMf/K3IU14G8itDC0Mt8W3SwpnQ3qABPvEmIjahJhEmNyAyaWQ82M
	 hyJGztt9zKKefSA3glQ6H1l3ef/2b+Ypj05mJTQcHYk+/otCbYtwGM/bseOWWUjmJ1
	 uA/Du0TspAQPflGlwDGYXiTkh7Utg1Gf8j5mXuHQM5/1eFiCEyTK+4gywLR391JdgB
	 Hva35ZVh0oeKTIQvxqrkbIB2VzH7HO4XtGI45smcbaeoM76PTMAopR9YYq9MAVLLdG
	 LNmiGvFeGiMfw==
Message-ID: <sashiko-outbox-257202@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/page_owner: use per-CPU buffer for saving stack
 traces
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanishka Solanki" <kanishkasolanki456s@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Vlastimil Babka" <vbabka@kernel.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Michal Hocko" <mhocko@suse.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Zi Yan" <ziy@nvidia.com>, linux-mm@kvack.org
In-Reply-To: <20261207175806.82385-1-kanishkasolanki456s@gmail.com>
References: <20261207175806.82385-1-kanishkasolanki456s@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 18:00:53 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 3BEBD14000B
X-Stat-Signature: e1y5aw64ntawiios3s5zytap3iyfg99q
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796752855-959114
X-HE-Meta: U2FsdGVkX192De8Hfp7UVQnV+EnpFGHQ6QOIlBNc7LW7k7FpWU548CHGT4VsjY3paIbZUiRFLxAC8X020h0bPruIsBdOyEbeNgA9uxZLFPj7/h/5248dEmRTVk+LV0S6NW+hlanmcsAJqQ+26CYzT4eilqOaqHn2K8xykiKsR2z4k6053ZA03c6iQAsawAp0knZ1J3C0J1BCYZw3JuFFOZiuhqBzWvD8co1mPwX7kky80n6WlSuOCS4TPWdMFrmAZ7ugTqBv3DD7/iePhIiVZwVz5huhDJ+q7ixCTlbnQOpvrNs5qT2ZXak8vTzOp4srJkSwBWul2S73ljFXjLF16aQUMVxlxp3sqOe/Pe021UyEtDe4/FCTKeuidnNw4UmEqBlZ1+nSnQwNx78suckEU16OWBK7Ihf4NJJ8r+3dFwSGHL2m7TvRuASdQkEOzdyRcg2n9xzbQ0ECE2acqAHnuzoArQNBoyg0VMYFnnNlyCXWDio3mEZWFnDJmqijst0ugI2D5HHpFos0HUC7T7V01TyMWXiEiZ/9EHR0kB7Cg28DJaDY0cuKlYBu8m9btD9LeDDuBxtAH4SgqbVTE44wgk+6yVy4fkWchmKXNtwZVn738kdOWLmiRSKf27sVQZTeJ+jrtmRdpnYIGB7zuT+66OjLGLI8i+BvYJZdIDASOQWn8nWfcNsjM7kcugDV5YzHK9AExNaCCX7cow6oaquqoWddpdnAuYgoKqfiYNiO6FZguids+5vFV0tms3LOqbyb40pwR4n48Jcta06zhaMZTe9J4TakPfIoNZne0jQP4+RHsIyh0WOPY+AcEZigXHPAY6OKhNlcq3iLUhejsgVYAIN2pdCEBWqQFFw+/v2mbigyjFOeEi3OCsK9hlyU3E2CHXjrSY8rjDYSpeeI0BGFc33XW4iVlm7WPP2SRw2VVNoS5GtLffUhwOwypY694AzAAB9QVt+IsB+tW5bWEvx
 4luHE7hz
 uD4Lc4Q4joDzq8Kq90OYHVaKtnk1HC5xKNsuSHrJlkE3iIRZrLXss6oj+GhlJWgIDhUCMBvnQYthD2cDVGdTqTazOnBeeZUB3CHVu9YOmbuaDMrme371jOr8/cY0PNNl/SIRggcTKlpAUVadZ9lz6c4Ltcfpra71DHoF/t6dNUbOMaCqSWx20ax5+9CSvSb8prlkYfWHAFP3eX1Mx4luNsbmm4m/W1TZXdlxmChudECeG9KjET8ZS/VmXPwFeWL1RzSiESBKeMoWAG7W2U7yahek862FFdrtFngRWO7BrlRSCStm16Qh4IUq0Zljv4S8sId27a7w3BpNnrFInrDuIYBeMJ9AYNzKwwSlTbcc+euf9oyLbYOH+FEKEPHWGVL+cFQ9yMdn2ev/sJroUO4ZlBYxmOjzev96jkXmlc9pp6IRPtCwZ9kyiid943swDSwO71ZgwwoBNKKh0p5gso1fs9Yi/uwR82K5p6s8CSIMZaDPm22D5DPe/2L79Rr7topQPrdx4L4H7d7cSjbAmReMXxBAqhxnahCmr2IOMUM2lzIAZcX3N1VWZegryZp6kQXA5KkFVFsfWUnTztBgSJRP6RcpDLcXlDlJtHEXCn/89hnG7pN4hqBTUkgsjm9Yb3pPSISi3S7AzEEIcda6x/f9JR4H1rLB9rCJOfb6mWPKRpZW5sj7k0D/W1eDOxV67spj7z9UOAqq9knDDYKl+GIJwXt/YZIlmq8wBgGlVkdW2V5njGGQQNMGnKQfutDL+KPZWB7tXVEnt9re9221L0O3BGucxeVTrk85Nd2W7lwKaOd1OsVPW1eJH6wPgfdmdh87tXOty
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm/page_owner: save_stack_fallback() increases worst-case
  stack depth
- [Medium] mm/page_owner: hot-path atomic RMW and false sharing in
  save_stack()
- [Medium] mm/page_owner: preemptible per-CPU buffer bounces and worsens
  fallback stack
--

commit 757cd2e80d3b888c5e5f0f475b34c46e188516b0
Author: Kanishka Solanki <kanishkasolanki456s@gmail.com>

mm/page_owner: use per-CPU buffer for saving stack traces

This commit replaces the stack-allocated entries array in save_stack() with=
 a
dynamically allocated per-CPU page_owner_stack buffer guarded by an atomic
in_use flag.  When the per-CPU buffer is unavailable or already in use, it
falls back to a stack-allocated array in save_stack_fallback().

> diff --git a/mm/page_owner.c b/mm/page_owner.c
> index 4c040a06f314e..09e6ee88ce3f4 100644
> --- a/mm/page_owner.c
> +++ b/mm/page_owner.c

[ ... ]

> @@ -79,6 +77,13 @@ static depot_stack_handle_t dummy_handle;
>  static depot_stack_handle_t failure_handle;
>  static depot_stack_handle_t early_handle;
> =20
> +struct page_owner_stack {
> +	atomic_t in_use;
> +	unsigned long entries[PAGE_OWNER_STACK_DEPTH];
> +};
> +
> +static struct page_owner_stack __percpu *page_owner_stack;
> +
>  static void init_early_allocated_pages(void);

[ ... ]

> @@ -142,6 +147,7 @@ static __init void init_page_owner(void)
>  	if (!page_owner_enabled)
>  		return;
> =20
> +	page_owner_stack =3D alloc_percpu(struct page_owner_stack);
>  	register_dummy_stack();
>  	register_failure_stack();
>  	register_early_stack();

[Severity: Medium]
Can holding this per-CPU buffer across preemptible and sleepable calls cause
cacheline bouncing and false sharing?

save_stack() acquires pos via raw_cpu_ptr() with preemption enabled and hol=
ds
pos->in_use across stack_trace_save() and stack_depot_save().  If the task =
is
preempted or sleeps in direct reclaim and migrates, it updates CPU0's buffer
remotely while CPU0 keeps contending on pos->in_use:

CPU0                              CPU1
save_stack()
  pos =3D raw_cpu_ptr(...)
  atomic_cmpxchg(&pos->in_use,
                 0, 1) =3D=3D 0
  stack_depot_save() -> sleeps
                                  <migrated task resumes>
                                    reads/writes pos->entries
save_stack()
  atomic_cmpxchg(&pos->in_use,
                 0, 1)  <-- bounces cacheline with CPU1
                                    atomic_set_release(&pos->in_use, 0)

Because in_use shares a 64-byte cacheline with entries[0..6], each allocati=
on
and free on CPU0 bounces that cacheline against CPU1 and falls back to the
deeper save_stack_fallback() path until CPU1 releases it.

In addition, alloc_percpu(struct page_owner_stack) only aligns the 136-byte
struct to 8 bytes, so remote accesses from CPU1 can false-share boundary
cachelines with adjacent dynamic per-CPU allocations.

[ ... ]

> @@ -170,20 +176,62 @@ static inline struct page_owner *get_page_owner(str=
uct page_ext *page_ext)
>  	return page_ext_data(page_ext, &page_owner_ops);
>  }
> =20
> -static noinline depot_stack_handle_t save_stack(gfp_t flags)
> +static struct page_owner_stack *acquire_page_owner_stack(void)
> +{
> +	struct page_owner_stack *pos;
> +
> +	if (!page_owner_stack)
> +		return NULL;
> +
> +	pos =3D raw_cpu_ptr(page_owner_stack);
> +	if (atomic_cmpxchg(&pos->in_use, 0, 1) =3D=3D 0)
> +		return pos;
> +
> +	return NULL;
> +}
> +
> +static void release_page_owner_stack(struct page_owner_stack *pos)
> +{
> +	atomic_set_release(&pos->in_use, 0);
> +}

[Severity: Medium]
Does acquire_page_owner_stack() add unnecessary atomic RMW overhead to every
page allocation and free?

save_stack() runs on every allocation in post_alloc_hook() and every free in
__free_pages_prepare(), including bulk allocations that fall back to single
pages when page_owner_inited is enabled.  Previously, steady-state lookups =
in
stack_depot_save_flags() -> find_stack() were lockless RCU with no atomics.

Here, atomic_cmpxchg() enforces full barriers instead of acquire semantics
and executes a write-intent locked RMW even when in_use is already 1, paired
with atomic_set_release() on release.  If the task migrates before release,
that remote write also false-shares with adjacent per-CPU allocations.

> +
> +static noinline depot_stack_handle_t save_stack_fallback(gfp_t flags)
>  {
>  	unsigned long entries[PAGE_OWNER_STACK_DEPTH];
>  	depot_stack_handle_t handle;
>  	unsigned int nr_entries;
> =20
> +	nr_entries =3D stack_trace_save(entries, ARRAY_SIZE(entries), 3);
> +	handle =3D stack_depot_save(entries, nr_entries, flags);
> +	if (!handle)
> +		handle =3D failure_handle;
> +
> +	return handle;
> +}
> +
> +static noinline depot_stack_handle_t save_stack(gfp_t flags)
> +{
> +	struct page_owner_stack *pos;
> +	depot_stack_handle_t handle;
> +	unsigned int nr_entries;
> +
>  	if (current->in_page_owner)
>  		return dummy_handle;
> =20
>  	set_current_in_page_owner();
> -	nr_entries =3D stack_trace_save(entries, ARRAY_SIZE(entries), 2);
> -	handle =3D stack_depot_save(entries, nr_entries, flags);
> -	if (!handle)
> -		handle =3D failure_handle;
> +
> +	pos =3D acquire_page_owner_stack();
> +	if (pos) {
> +		nr_entries =3D stack_trace_save(pos->entries,
> +					      ARRAY_SIZE(pos->entries), 2);
> +		handle =3D stack_depot_save(pos->entries, nr_entries, flags);
> +		if (!handle)
> +			handle =3D failure_handle;
> +		release_page_owner_stack(pos);
> +	} else {
> +		handle =3D save_stack_fallback(flags);
> +	}
> +
>  	unset_current_in_page_owner();
> =20
>  	return handle;

[Severity: Medium]
Won't save_stack_fallback() increase worst-case kernel stack depth instead =
of
reducing it?

save_stack() holds pos across stack_depot_save(), which calls
alloc_pages(gfp_nested_mask(alloc_flags), DEPOT_POOL_ORDER) when allocating=
 a
new pool.  Because gfp_nested_mask() preserves GFP_KERNEL (including
__GFP_DIRECT_RECLAIM), a task can sleep in direct reclaim with in_use set.

Any other task or interrupt allocating or freeing pages on that CPU then
calls noinline save_stack_fallback(), allocating the 128-byte entries array
on top of save_stack()'s frame.  Since stack overflow safety depends on
worst-case depth, deep reclaim paths use more stack than before.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207175806.8238=
5-1-kanishkasolanki456s@gmail.com?part=3D1

