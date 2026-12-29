Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 57C3E606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 16:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWm2qNZs
Received: by kanga.kvack.org (Postfix)
	id AC6006B05B7; Tue, 29 Dec 2026 11:03:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A9E0C6B05B8; Tue, 29 Dec 2026 11:03:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9B3BA6B05B9; Tue, 29 Dec 2026 11:03:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4548E6B05B7
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 11:03:53 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 56CB816095A
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:03:52 +0000 (UTC)
X-FDA: 85597491504.16.DCA20AA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 92026C000F
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:03:50 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WWm2qNZs;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798560230;
	b=utzxW9QO8MIVoDv6VODDRDoz4HKiUTzl0k/zHn0J/HTtELAxkG5aqeSFBSxl6HbNstlt21
	Rzrkj5c6l2w8LgBHyz75K8jexLlMbNmJrwhADS7dKJCNc5sAzVZ/PCUWOIyMZu27ip1Ckt
	QkiPO5qlhNfW7jvBA66LglTrvLneGDI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798560230;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VSE6c8/3WWBkCJQdl9MR5uZsqWyYO0B2xTE95K0GS1s=;
	b=rrIBo2Q8+bFDTpp+R6v7/CH9VbK0hzSarN27biAevuHSq3/Uw92+F/1bsBGhwqQd5kkTgW
	4oIqHKzyWKh2zQUwH44EC9YO4/ZiJslw+Ulm1J3U27shQDsx4iYz33uEwBYAp82pU5JZEP
	TRrZvYUYv5hVMLnMaAHL95po1Pxe+Co=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WWm2qNZs;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BA340416D0;
	Tue, 29 Dec 2026 16:03:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E73E21F000DA;
	Tue, 29 Dec 2026 16:03:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798560229;
	bh=VSE6c8/3WWBkCJQdl9MR5uZsqWyYO0B2xTE95K0GS1s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WWm2qNZsvqlkHEZeIDbNai32RG082ejPd5YtfJX04TT4nmndHIMZV87O2sicVTV8i
	 GlKCflytkhgBgcNaH7nhm4S6gQDBain4ixbuLKxZ3+xnn2QyMK8z7Iq310rTazzsqR
	 2PAShCRNLI2myCcIXALo7ZI4S+6g8UPuGsNT4YRfUH704udAOKQFzh1k7mypM9Hq/J
	 78igpNchuLoZ+1uDQDkawPP+XScjAEamndKTk2NOVqQuufUew5M+tr3hnmIfp4vh16
	 IQoobAyX5/XRy2IHFSu/2cknALFY7KTivtWmIg3Pk7OR+lyMqGxANdLEtJB0gh3W3H
	 ZI1ahxA65nsqw==
Message-ID: <sashiko-outbox-291756@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/1] mm: memcg: do not drop stock references from
 kmalloc_nolock()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohamed Bekheira" <moha.bekh.pro@gmail.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Muchun Song" <muchun.song@linux.dev>, "Vlastimil Babka" <vbabka@kernel.org>, "Harry
 Yoo" <harry@kernel.org>, "Hao Li" <hao.li@linux.dev>, "Alexei Starovoitov" <ast@kernel.org>, "Tejun
 Heo" <tj@kernel.org>, linux-mm@kvack.org, bpf@vger.kernel.org, sched-ext@lists.linux.dev, mkoutny@suse.com
In-Reply-To: <20261229154955.141199-2-moha.bekh.pro@gmail.com>
References: <20261229154955.141199-1-moha.bekh.pro@gmail.com>
 <20261229154955.141199-2-moha.bekh.pro@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 16:03:48 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 92026C000F
X-Rspam-User:
X-Stat-Signature: 9y38jonzm7hhj8ztqabc6cpk4atb1f8b
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798560230-976762
X-HE-Meta: U2FsdGVkX191uVEJB1zZOup2NUpW3s4lvgAVoqBAXBqHjgECHxxNBx9b30mldVNj2tIJiiy2yDkPktuvPhCint4j0Zziu7UqPlNV3E6hran2zj9yESvH6/q3iyKBrEJUGW4GlN+H30/XYcSLVCeNR3tgV7mB0JtvJFJJpBMVHPnZkEOG6uSwS4OJJSWwQik4RA9bjspIVt95mRESLPVTrrC01UoEF4szDYien6JJcrjufv1mZqPxXeEtiRr5Xm5yY9VW1ThwFMlE51lYopMzMaO7prXQC+ld9fvjjegpliN/p6Ov797DpnF4lXK4OwAn+pWyGAsy6mqjOsV/qRX0FElFmu3BQ14/4cqMGO2HW9cAeTvInsv7/fz+2qaj7cODdb1x9vDUfmR8sLDkoPeAseVPM51OCaQTtqrk9Pp5MxWA1pvogJ1XN02Q5w+x66nibZdXER9PePL0d4TWq+JT1LVLhDOcfKDD93e1QrLt7jW0MWkcEEpT1KoDEANmZsduHqOKBzseZ1VPvd7oB07mt3OQ+9pt6B016MWgnJJsS831Gwyzm+qpzVVTojyllPLaUa3SsOyscu+1mbOOCp+hBeuoIxMt4RIhWW08jylS5XgcTPOt5XLjxiFkrQX/10qjlpKOiTuVHGeQkxWUE6widLQ4i0YbAbcyUvzv8Dkidpi9F2+2nZodJZEkAF+gsa9N9Hwnrrzy0WU4sJLcpldaE6FwSjqTH33vpGbzmOtxsWvxhD12ggbZsqunYXGTAR4a6NpoBW/Mojp6QOYJCjhokBQVki42blQZo5zX3DGv/Mv/lhO7uR4qFj63pyLI3OQXoDuRDdSdHoe0ZTJ8x12UWMd8dPJINQ9m1gk6Pg1a57uZO0BzaPBg1HpEPYMkByjZ2t5KhnHja9zGaSMRMGgKbR6Zz4ol1xbyYKTYE5v2FfRtwtPvuoC0h6iuEDiCJ+wklaKii/S/q9wa/CJtkKo
 CU4WUy3X
 jBH9+IKuaOQ1OenStxwhFHiE5G0JaZx60/2wekWbnLuTXwFmizyvIjilyTuqU68dD0KA1CccVcjsigensqlAHNnxbVubwb9SbX31rYc1h4Hz0xlYYMwgR1Qk0575mxsUwQYkOkZgxsp4eyHbtrbiCh+Byg1aLd1IBeM6VLfOvYob+nwJaVD/6VEP3ylm+Zr6xTG3NrPdHi6YqoUkLyo90mJIJ3GDTqgSSRPK6UQmiNOt0dbH6PuUid+2D8T5VFMNB9fBGoVXcAz6t91OFXKAlCQamaUV0f10MbpFDwM4WcKhD5F/TcIhoMNG7DJt+IzL4iQTX1zvD9OzcpB9Qg2I1ln03CRVqjp+G16NvYVG6I1RpWm+99D/ekhfh2DPdrDon5hUaPBDNxlGMtSfdWmo6BlNooxZ8ddx5vzcucHCOXGd+Zv1juaK+L1dECNZ2BNoijDLcaITFeHSGU6gX6cUOgQfy68aezucZ5380t+OlOGuCJsoA0axJGhRbMY0a3FAjVpP8nHZOoKg/mBxDzudiLuMrt5UzdI0XZ51BS3FMLDmbz8wlOhXq4n/Cmzb30JmHN2ytb0ZLV+Hq3XIKBe2ctxkc9i8wK5UXFZjX1/Mkv7VMjsVeONZX6SKKVo1zpIvJCICRRrxAljOA9RVRijbJf98ClKbzuymgTAb2wWDN7Oll1zSD5LVxHUbButuqpUfJ3kSfcGHIUZohiWxt6zU+rTCx4DMyfzEqt72USa6t6Gn+bqx1beY1NNjRl17wmYEHW3BNMqvjPkd3sjY9ubFixfP5W1GTqVsIBJj2psE+OWEIZ45EMzVbIOE8B1KUUkWXNvJ2Nj4reqUTUWEyBw2Bra5IIfDtSr4edYbMinnQ+JqP1uu2Ay095Th019t/s3pSsB8E9miKEcVHgMM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mm: memcg: skipping obj_stock eviction demotes kmalloc_nolock()
  to slow path
- [Medium] mm: memcg: obj_cgroup_uncharge_pages() bypasses memcg_stock
  unconditionally
- [Low] mm: memcg: obj_cgroup_uncharge_pages() duplicates
  memcg_uncharge_kmem()
--

commit c1e9b140bf6bd5b96bc93328d861eb1d7c3e5b54
Author: Mohamed Bekheira <moha.bekh.pro@gmail.com>

mm: memcg: do not drop stock references from kmalloc_nolock()

This commit adds an allow_spinning parameter to obj_cgroup_uncharge_pages(),
__refill_obj_stock(), and the slab free hooks so kmalloc_nolock() and
kfree_nolock() avoid dropping stock css references from contexts holding raw
spinlocks.

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index d2f747b0c5614..8497675b9f02c 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -3267,12 +3267,34 @@ static inline void account_kmem_nmi_safe(struct m=
em_cgroup *memcg, int val)
>   * obj_cgroup_uncharge_pages: uncharge a number of kernel pages from a o=
bjcg
>   * @objcg: object cgroup to uncharge
>   * @nr_pages: number of pages to uncharge
> + * @allow_spinning: false when called from kmalloc_nolock() or kfree_nol=
ock()
>   */
>  static void obj_cgroup_uncharge_pages(struct obj_cgroup *objcg,
> -				      unsigned int nr_pages)
> +				      unsigned int nr_pages,
> +				      bool allow_spinning)
>  {
>  	struct mem_cgroup *memcg;
> =20
> +	if (!allow_spinning) {
> +		/*
> +		 * The caller may hold a raw spinlock such as a runqueue lock
> +		 * (e.g. a BPF program in a scheduler callback). Refilling the
> +		 * memcg stock can evict another cached memcg and drop what may
> +		 * be the last reference of an offline memcg, and css_release()
> +		 * then queues a work item, which may wake up a worker. Neither
> +		 * the css reference nor the stock are needed here: uncharge the
> +		 * page counters directly, under RCU.
> +		 */
> +		rcu_read_lock();
> +		memcg =3D obj_cgroup_memcg(objcg);
> +		account_kmem_nmi_safe(memcg, -nr_pages);
> +		memcg1_account_kmem(memcg, -nr_pages);
> +		if (!mem_cgroup_is_root(memcg))
> +			memcg_uncharge(memcg, nr_pages);
> +		rcu_read_unlock();
> +		return;
> +	}
> +
>  	memcg =3D get_mem_cgroup_from_objcg(objcg);

[Severity: Medium]
Does bypassing refill_stock() unconditionally here give up per-CPU
memcg_stock batching even when memcg is already cached?

On high-rate kmalloc_nolock() or kfree_nolock() workloads across nested
cgroups, every uncharged page will walk the hierarchy with
page_counter_uncharge() instead of buffering up to MEMCG_STOCK_HIGH
pages for local reuse.

In refill_stock(), the hit path only takes local_trylock() and updates
stock->nr_pages[i] without calling css_put() or evicting a slot.
Passing allow_spinning into refill_stock() and falling back to direct
memcg_uncharge() only when eviction would be needed avoids the deadlock
while keeping batching on hits.

[Severity: Low]
Can the four lines under rcu_read_lock() reuse memcg_uncharge_kmem()?
That helper already exists in mm/memcontrol.c with the exact same body.

[ ... ]

> @@ -3628,6 +3645,13 @@ static void __refill_obj_stock(struct obj_cgroup *=
objcg,
>  	if (slot =3D=3D -1) {
>  		slot =3D empty_slot;
>  		if (slot =3D=3D -1) {
> +			/*
> +			 * Draining a slot may drop the last reference of the
> +			 * cached objcg or memcg, which cannot be done from a
> +			 * context that cannot spin.
> +			 */
> +			if (!allow_spinning)
> +				goto direct;
>  			slot =3D stock->drain_idx++;
>  			if (stock->drain_idx =3D=3D NR_OBJ_STOCK)
>  				stock->drain_idx =3D 0;

[ ... ]

> @@ -3657,10 +3681,17 @@ static void __refill_obj_stock(struct obj_cgroup =
*objcg,
>  		stock_nr_bytes &=3D (PAGE_SIZE - 1);
>  	}
>  	stock->nr_bytes[slot] =3D stock_nr_bytes;
> +	goto out;
> =20
> +direct:
> +	nr_bytes +=3D atomic_read(&objcg->nr_charged_bytes)
> +		? atomic_xchg(&objcg->nr_charged_bytes, 0) : 0;
> +	nr_pages =3D nr_bytes >> PAGE_SHIFT;
> +	nr_bytes =3D nr_bytes & (PAGE_SIZE - 1);
> +	atomic_add(nr_bytes, &objcg->nr_charged_bytes);
>  out:
>  	if (nr_pages)
> -		obj_cgroup_uncharge_pages(objcg, nr_pages);
> +		obj_cgroup_uncharge_pages(objcg, nr_pages, allow_spinning);
>  }

[Severity: High]
Will skipping obj_stock eviction when !allow_spinning permanently demote
kmalloc_nolock() and kfree_nolock() to the slow path once all
NR_OBJ_STOCK slots on a CPU are full?

When normal allocations occupy all five slots, a BPF map's objcg can
never be installed into stock->cached[].  Every sub-page
kmalloc_nolock() then misses __consume_obj_stock(), charges a single
page via try_charge_memcg(), and misses __account_obj_stock() batching.

The direct: path also contends on shared objcg->nr_charged_bytes (in the
same cacheline as refcnt and memcg) and ignores allow_uncharge =3D false.
Small allocations with a near-PAGE_SIZE remainder then trigger a second
hierarchical page_counter_uncharge() walk on almost every call.

The comment assumes draining a slot cannot drop the last objcg reference
without spinning, but obj_cgroup_put() already defers release locklessly
via irq_work in obj_cgroup_release().  Using an RCU obj_cgroup_memcg()
lookup in drain_obj_stock_slot() would make slot eviction safe here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229154955.1411=
99-1-moha.bekh.pro@gmail.com?part=3D1

