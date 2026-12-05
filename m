Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A922A606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:11:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jowi8pWA
Received: by kanga.kvack.org (Postfix)
	id B43976B05B1; Fri,  4 Dec 2026 23:11:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF4986B05B2; Fri,  4 Dec 2026 23:11:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9E4536B05BD; Fri,  4 Dec 2026 23:11:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 689D26B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:11:23 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E106EA0273
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:11:22 +0000 (UTC)
X-FDA: 85508604804.07.82ADA89
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 432781A0010
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:11:21 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Jowi8pWA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796443881;
	b=1yDfbaEzyi1apkoxiJSaHvjhWQ87rdJZNd2MPtQtxCKodaclV0rvXWQQ129QBvmH9wnIoz
	V3+E6BVHF6BNEd3o1UVKBEekMsncgtgOTDxLpEU9tZhvx3H+vcH25ntvcxzyoc7vNRAq60
	v4Q5opZadmQbuNz00w74ri/+Q9MvmcU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796443881;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pv+aSrTvEU07lrNNKR1k5ksgQdYugW3tMqh4P+CUvmE=;
	b=GKAe5PwHEAn3e4Rpo1z3mV2+g+ACVz4oUeVFL47JIarp1qVa7tYRSMef9BlFhfd4/BVUQl
	9m+FfO3VfjpxcAhfFBcKuE7+rlSZdAKtl8lCEhjZD5IIf91QVqDiwqJCKBCzI0+Ewa8k1n
	WrQzc/lufBAwoGPVvse7uBzEZT4mWKk=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Jowi8pWA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7FC9E422AE;
	Sat,  5 Dec 2026 04:11:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88CFC1F0092B;
	Sat,  5 Dec 2026 04:11:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796443880;
	bh=pv+aSrTvEU07lrNNKR1k5ksgQdYugW3tMqh4P+CUvmE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Jowi8pWArTUGNGa+w2vMOQqMItVNQTDSkm8VqyMlkKrtiP5oXkk9FT6BXmabDwecG
	 gPfiTT6/WhavpVN41+KiZVahcBko7jDQCdwouyXG9NPYx5Lb/LoJcS2FDebg3ivXCn
	 zUlnBTOwTn+NJkQl1piHDg+6RlCt5whqqTWTt02KI9SRi4xfvgIQ9vcQkXXxxcgAI6
	 yfco9RsIol92vT0Y/f6zOFgPDVD+i9CWSp3Bk+uV0h0/8IT/dUxrl06Zn4qpd3OOJt
	 93DVPCvMi+H1majh4F9/G5l1YggjGh5eoyhwctRFFs4cP+sMRvUZAWiIP3WzBJcWt1
	 vKmLiUqMmK09w==
Message-ID: <sashiko-outbox-251056@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/2] bpf: use try_lock_next_vma() in the task_vma
 iterator
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chuanhua Han" <hanchuanhua802@gmail.com>, "Suren Baghdasaryan" <surenb@google.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Alexei
 Starovoitov" <ast@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>
Cc: "Chuanhua Han" <hanchuanhua@xiaomi.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Pedro Falcato" <pfalcato@suse.de>, "David
 Hildenbrand" <david@kernel.org>, "Jann Horn" <jannh@google.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Barry
 Song" <baohua@kernel.org>, linux-mm@kvack.org, bpf@vger.kernel.org
In-Reply-To: <20261205033951.1811578-3-hanchuanhua802@gmail.com>
References: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
 <20261205033951.1811578-3-hanchuanhua802@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 04:11:19 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: prgua1kju9e9s87xfumix5s1mome647r
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 432781A0010
X-HE-Tag: 1796443881-658756
X-HE-Meta: U2FsdGVkX1/toN5EPhziEjTUdW2ZT0CtUZng/WGTqeoeqjV6sJUzMNpFv2IL2GlSi2sRN5mXa0AVhEGnCOQQoB3efGgmYgU14Btk+Df2KzxVasPU62/hSeVaygxjfluQT1L/oMBlhKe/B8vM0uaRbxzWkQ94R5pX0KKlWYcLuvmR2dUVFFPtlVY4FR3WSRKz+h3tF88R214V6GrKGseZzIaDXpBSpNKqZA0pYLYnENPBFCMJUC6JftjKKufmm1/ui7XlsvMghF3+izb/WyVYify2mf4notLzUGc7XD3RVrjt+RMDKirKep1NuchqIu0xYKcozMJdQykEA+icfPYxIRWa5lAZlH3AVvGGMO2TDQoqD60s5YP+KRlbQmhGHln8/Pt+FYU3NpBUczZUxYSwxJpMfU2Y9sEJKN64N5Mn6nQYj9tmwwf3Uf8sxGHJiVLB+2ZT5fDKAaiupNvrdZvaxZCsIBFUK8LuFYBoZdlRalCkdf8wxCrvWXhPt2QTnm7iflLT6ckYdT0OLzmCX0jpoJGr2sLsmeGs1vsDUtlh7owidHiaXMBHABXs/EmHISJDswBhxiW07DS/Yd58tEtx/yHy5Ywp7ShNS1E9vqEWvUkFuGt9xBCU/b8il14K7gs0vqMqcmu/7le5mdVW4OnKkwJUKYQseylHtqmcV/AAHPRz1rmtwAh9zbf5VVVF9eRo19HHNtkPD5nk3LVGVLSAbjksMPqAUp06ACdLD0G6gxnRSraUXlF+cTPDiTA6dWcvDGX98Mca7Pv0TAESG3I11iZOyjG7uOyO5kvPJ5Y4lNf5NH5a/MAXAMx2jqHlko+Mm1IeU/mAw/c+F1aA0aj2iuUdp4BaYgBhix5BcVS+wgnLgp2JyUhg34MpELIxq9UL5+KeVzy1oP3Ykp7bbh0fghk3MVSV8M5YY5C+aBgmC/Tq+u8Lc1RKB0VUwOPCrmDiXk30Ta5voWCd9wSVaJO
 ulRrtgR+
 0dEdNyeGvgYnrmC3JRaYytqt0NE/2yzi9D1P4QbT0fyZFinCKRpfGd6G1PMyDGUdXkRjjfUo+Wofn3nn6AkLY8SfcBZQzfDZLtX+g7rF0FIB1aHfNWOD5Lis2G7IXi5T+vkHmMpoHGiTZqCx4hoV7FjrYjkODgTQ2NAwwLEC53FqauCbVzgx1O0qXQSOYE4y2OmfiGeDcKSzRu0RdRbWbUgDAyEXwV1Skz35qEe/2EV6uirDy9xL2KigbVWsci+ghMkg3tJ28gCwQta/Bx5YEY1TMWCyXdPxNQNu6xkU8ykUL4lkn+MGIsQzkVrVa43n/zUJsSy3VQf0pO1UUEAE8BuDCaJPQ5atl7sZvcAk/CudQXvWx6jPiBWscsRDTMg+KYUvimv+LnGf0MkrfNsDTiZCHrt9KFTP/+q5CJXdVyDawV0OeXHTX+s2z0AN1hsxquTNIS7WaqBcJPSUadzK3njnXf9RE2QOkDaZOlrdoXqLuYGyaHjsggqvPSpuXkQ8E7ry6x2rTr6V+GZ2UgHwjZTr2gQkDtOoDmEomFOsOFqH9KWA3Py9S+mXPQsXHo2RFCWTqoTrhRAV8Ew+2KI4FVpr57BGgKNzxtrxXYL1fPTAh8urC0wh5dkIU9GV9xYYA4pm6fCfvlzJNicESDmP2ewNsaFBBqruIb8wAMCRO1mL2PaMs+ecdaDKZXq8mKYHzzoTmTDQ8+bRpnJYA7X2cTYuQr1u7Adpig3eiVE9i/1TMgKpaRAyDyOAP7/J4rZnjbySjBNu6Onp5AKptGG/ieAeV5q4WNaX5t4x3OJhGf/SPv53LPpkpelksCw0KBBW3zq8eO1Kc/m3Y/Y6xOLOcTt7PokjxXPr5+X2ZxM02VUdtLzfObtxh72IUId9i81YiUR+s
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
- [High] bpf: try_lock_next_vma() runs synchronous __mmdrop() inside RCU
  read lock
- [Low] bpf: 32-bit truncation of next_addr in
  bpf_iter_task_vma_find_next()
--

commit 775b83d9ac0b9c4a11b6a270f1f445469d3c8aa0
Author: Chuanhua Han <hanchuanhua@xiaomi.com>

bpf: use try_lock_next_vma() in the task_vma iterator

This commit replaces the open-coded RCU maple tree walk and
lock_vma_under_rcu() retry loop in bpf_iter_task_vma_find_next() with a
call to try_lock_next_vma().

> diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
> index 2ee7b3b3c10be..a12c125eef9d1 100644
> --- a/kernel/bpf/task_iter.c
> +++ b/kernel/bpf/task_iter.c
> @@ -941,53 +941,17 @@ __bpf_kfunc int bpf_iter_task_vma_new(struct bpf_it=
er_task_vma *it,

[ ... ]

> +/* Find and lock the next VMA at or after data->next_addr. */
>  static struct vm_area_struct *
>  bpf_iter_task_vma_find_next(struct bpf_iter_task_vma_kern_data *data)
>  {
> +	VMA_ITERATOR(vmi, data->mm, data->next_addr);
>  	struct vm_area_struct *vma;
> -	struct vma_iterator vmi;
> -	unsigned long start, end;
> =20
> -retry:
>  	rcu_read_lock();
> -	vma_iter_init(&vmi, data->mm, data->next_addr);
> -	vma =3D vma_next(&vmi);
> -	if (!vma) {
> -		rcu_read_unlock();
> -		return NULL;
> -	}
> -	start =3D vma->vm_start;
> -	end =3D vma->vm_end;
> +	vma =3D try_lock_next_vma(data->mm, &vmi, data->next_addr, ULONG_MAX);
>  	rcu_read_unlock();

[Severity: High]
Can calling try_lock_next_vma() under rcu_read_lock() run synchronous
__mmdrop() inside an RCU read-side critical section?

Commit "mm/mmap_lock: add try_lock_next_vma()" takes a nested
rcu_read_lock() around vma_start_read(), assuming commit 44926897b6c2
("mm/vma: drop mm asynchronously in vma_start_read()") is present.  In
this tree, vma_start_read() still calls synchronous mmdrop():

mm/mmap_lock.c:vma_start_read() {
	...
	/* __mmdrop() is a heavy operation, do it after dropping RCU lock. */
	rcu_read_unlock();
	mmgrab(other_mm);
	vma_refcount_put(vma);
	mmdrop(other_mm);
	...
}

When a SLAB_TYPESAFE_BY_RCU VMA is reused by another mm and that mm drops
its last mm_count reference here, vma_start_read()'s single
rcu_read_unlock() leaves the outer rcu_read_lock() held across __mmdrop().
Because bpf_iter_task_vma_new() only rejects irqs_disabled(), a softirq
BPF program on x86 can deadlock on pgd_lock:

pgd_alloc()
  spin_lock(&pgd_lock)
  <softirq>
    bpf_iter_task_vma_find_next()
      rcu_read_lock()
      try_lock_next_vma() -> vma_start_read()
        mmdrop() -> __mmdrop() -> pgd_dtor()
          spin_lock(&pgd_lock)  <-- deadlock

Under CONFIG_MMU_LAZY_TLB_SHOOTDOWN, __mmdrop() -> cleanup_lazy_tlbs() ->
on_each_cpu_mask(..., wait=3D1) also hits WARN_ON_ONCE(!in_task()) in
smp_call_function_many_cond().  Applying commit 44926897b6c2 ("mm/vma:
drop mm asynchronously in vma_start_read()") as a prerequisite would keep
__mmdrop() out of this path.

[ ... ]

> -	if (unlikely(vma->vm_end <=3D data->next_addr)) {
> -		data->next_addr +=3D PAGE_SIZE;
> -		vma_end_read(vma);
> -		goto retry;
> -	}
> -
>  	return vma;
>  }

[Severity: Low]
Does removing this check introduce a 32-bit wrap-around regression when
data->next_addr exceeds ULONG_MAX?

bpf_iter_task_vma_new() stores the caller-supplied u64 addr directly into
data->next_addr, which is implicitly truncated to unsigned long in
VMA_ITERATOR() and try_lock_next_vma().  On 32-bit kernels, passing an
addr >=3D (1ULL << 32) now wraps to a low address and returns VMAs below
addr instead of NULL, whereas the removed 64-bit vma->vm_end <=3D
data->next_addr check previously prevented returning them.

Guarding data->next_addr >=3D ULONG_MAX (or rejecting out-of-range addr in
bpf_iter_task_vma_new()) would avoid the truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205033951.1811=
578-1-hanchuanhua802@gmail.com?part=3D2

