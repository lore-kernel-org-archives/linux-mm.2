Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E144A606A687
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 22:25:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XjFJiRBY
Received: by kanga.kvack.org (Postfix)
	id ACB1C6B05B3; Mon,  7 Dec 2026 17:25:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AA0486B05B9; Mon,  7 Dec 2026 17:25:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 991636B05BA; Mon,  7 Dec 2026 17:25:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 546286B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:25:20 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CC8D88098A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:25:19 +0000 (UTC)
X-FDA: 85518619158.14.8A0209D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 3184CC000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:25:18 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XjFJiRBY;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796682318;
	b=HxVQ6KhFrSEtBwHogjcbaiPoahv16ULNTIfNVGpiBbaJ8xuIkdDT1iPKT9us1DF5Op0D1d
	ZU0ZlD+8DAvrT6MHvpceiP/ANE7A6KiUKoXcIkLdrm5fSPy7ssUoG2grSpcHpRzIn1sKH3
	h8XWiopMC7Ne8Uf6ZUp37fXVWLMAkkU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796682318;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6Nr6Az4LvqMafTGiRYFzYGUvVrJEf23FkxtcLMgbN4A=;
	b=4UuecgBRmk1vsY0qMTfw/1/YfFeZOtf6z10FyFR9BJcCQoC8Y0kpyvZCz47snJDYGzve4N
	8kLjm8JkR+sFAbTwfI4kd9HUL6Bu0V3X8/ESZuYs1KZEWVkSNoSoagsxz41BdL0ftcdF0P
	ynZHvicP4Nt2PQX3HklEzy/GrXtUcX8=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XjFJiRBY;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5285240B7D;
	Mon,  7 Dec 2026 22:25:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8710F1F00936;
	Mon,  7 Dec 2026 22:25:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682317;
	bh=6Nr6Az4LvqMafTGiRYFzYGUvVrJEf23FkxtcLMgbN4A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XjFJiRBYIdKiwW1YQcYuysUFjX7Of6PYbsj1+Yx9fi0F5iAMf3/MYfLo0x4K3HQPQ
	 t6YltDGdoaHXOkPCOvfyZGlA/mEry+okl93XwHyeDjyElEx+gK/p5SGX7lfGLGQDRm
	 IJEakHqnMVCO1FA391eBFfHNqjOlNS0IyedVyxK4eoys6FheA3wT0qUi6vrsJMjeEo
	 2FBpH6QgInxHBGtfb4KWQu0LgrV5Ion0Yp2nVc4nRcuzdXMpHQupfh1ZO3fab0uuO1
	 ohLhd6/4jhYNoyKAwSlpXBkDc9aa1Gk/BWjj5+s3jZVJLeZLhgsk8W7rQ6l1Jd4QqX
	 8/HCIlI5skfmQ==
Message-ID: <sashiko-outbox-255283@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] memcg: charge kmem pages through the objcg stock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Tejun Heo" <tj@kernel.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>, "Muchun
 Song" <muchun.song@linux.dev>, "Harry Yoo" <harry@kernel.org>, "Shuah Khan" <shuah@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, linux-mm@kvack.org, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Vlastimil
 Babka" <vbabka@kernel.org>, kernel-team@meta.com
In-Reply-To: <2788e8100836344fe8609e7b2934fdadeba496e2.1796670031.git.chris@chrisdown.name>
References: <cover.1796670031.git.chris@chrisdown.name>
 <2788e8100836344fe8609e7b2934fdadeba496e2.1796670031.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:25:16 +0000
X-Stat-Signature: rph53beau9fkrgdd5ex4um8ii6pcukkq
X-Rspam-User:
X-Rspamd-Queue-Id: 3184CC000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796682318-214619
X-HE-Meta: U2FsdGVkX1/6nKD8OuTvsNEtpds215rv1L+i96TJ5+oo9G2mgjYhEVy7Orcb+0w3mDt6vLpbV/33cvo101+spdTYtgREIAR+5QYZPM00fDUl4LvXcnjwA6E1LFSLUajh30mbDX5JAoX2/zS9WQtLYwyiDf+Tf6FwQUQr+JaO0Hp+B3e3Oe57/F7CrqjBpy8qE2ZKR7ah2a5Vo57NoK552Omfb0s3wT4VItCUdS6vJWUFS+1q4tU/aiZiy+ngH63aYpyUbYOzAgZ/0eNm7dq/PwpDD7gQQ37dhF6UkHE+DW8VQluVUbfkfovEPwsl/zfE3zgUfpLByxGRiuvI6QjWu4kIwnXlF9Z3vDjcwng3rrCyhwXjSBerxBMdUDFhYmH5uo5sh4rPzv8SBIJ5EsIM0E3krWL70wvVP8Sct44ZOwIDR2E/Rl66aCzwZkLUFynhXrbDaaoh8WI//Me0doCc3GmFfCYWnlx14H/iozG9rEMbV5bYXa+TmEQSx+knT+zS6yW028knkCLmLcfSBRCOExssrgH3j/SOWdgUcvXO2BQb9iw/9TCjU07GGe+4UiwhPDsqa3VwJsA+E5WHznyuyM7PsYEsm33murfwF1SOTSmfHRjy/jOcKCrirKIH+jzCawkFIJVRbKIOGR8HKr1gLQIazQnRRHRHvH7HKxAOKzQhV6WEMNDUyKx+4BQb1lmwGKS69B7YK4JfHVwIyMImiCSvXr4nx+2dfngkuiHx6d+TnDp/oX0GGhlnVhasPC+Bs6upP62Sx5S4XFGPFpOJqXF9PIhwOZAIsqWev6kd3K8kB1bV5HN33do2WT33nGea0qdYjEYgcX38VsE6ZnMuExGF+1wwn7l60xL91WnOu9Nps8gyBP+LsnOn78N20Xk6os+QZPRK+b1/ZsqR0bg4uMKxK7GKZC2e3FpB55w0InPicqyNBF7gXzTfZciifmwuRQxAnAN8Yuho8S4lTht
 MZYdg6IK
 cgO58KkmFO4FRC4Cv7RUNDnSbxSRv88EMk8SDu68SIvoU1LSnxExuHazAIn5QvZZWaY8/CmsehN9QznaTpAuESTAbWDDqA2QcWO1VkjvAv+80tLtFMDT63fkeuVUZUdM6h97heDltcAQYSboO/BmGQU7kAG/M+C+59VFwDanY6Wnfqgn55/ESH0EZKSs8ZRYGsOnR+qRwZSydQPz5QHKcTOlM602F6EstB7KjZPF3ixkaQMNqj6+4PmL7UN7SlvmQkC/KihU7VVx4z/F08fe30mzPZGfAkiFvt8LIZgfqyO2cH368AUIzVGUjCBSqYOR4fXp/THPa9LOl9Y53teUm+zeb+3dOP9d/mOKoG5zR9ogxAQ+3zar3x7vrAorTNf7pV/K56ATP7eHEWdguPjnL9mJx9dMlMb9g56yI0nfj0AMmkrKzU3aBean6N/8+bdk3iC7dQA2kHWINDXS2FzuMwxaqOmNnqKMFDPCfQBmKBnAkkdg2p8rd0KXWl601ogrCDpeF7+u5cDfX6oca5IU5YJVermUU4jCTAZY1czbfpjSarVDTe9RhyNQ2rA7457zCojGLxK3EtF9FFNk0x4P0Wtva2HnwcTXZWCTepHqgJ+om7yS5ZrA11k0cUTqZwu9kDAlGpifUqEa6IY1yCyG9EK/uW4Y6ZfhwGB19MmTLV1a5R+PHIFqMm46Aw7YAGkTMv/+/b7axrKRzrvoL25ieJIvBFnZ0YrI9CIDS9NVgsUgjBanxlR7qgIiX9ag7KSwhlBGPyskJusvSTT2BUaHtxUSpYzYT52pxfWRA4AD+td7qNcFOSynWHdCtS0rc8OvK62vJNIVlQgxbsIhbTixwuhuE7Jqd8bJJdNpv7ygM8dmR7S8=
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
- [Medium] mm: obj_cgroup_release() spinlocks in NMI/raw_spinlock
  free_pages_nolock()
- [Medium] mm: order >=3D 6 kmem pages collapse stock caching in
  __memcg_kmem_charge_page()
--

commit dd8649b62d29f1771e70c179afe289847efc448f
Author: Chris Down <chris@chrisdown.name>

memcg: charge kmem pages through the objcg stock

This commit switches __memcg_kmem_charge_page() and
__memcg_kmem_uncharge_page() to charge and uncharge kmem pages through
obj_cgroup_charge() and obj_cgroup_uncharge(), and marks
obj_cgroup_uncharge_pages() noinline.

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index fb766ef066e4e..d47c1d98282ec 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c

[ ... ]

> @@ -3348,7 +3348,7 @@ int __memcg_kmem_charge_page(struct page *page, gfp=
_t gfp, int order)
> =20
>  	objcg =3D current_obj_cgroup();
>  	if (objcg && !obj_cgroup_is_root(objcg)) {
> -		ret =3D obj_cgroup_charge_pages(objcg, gfp, 1 << order);
> +		ret =3D obj_cgroup_charge(objcg, gfp, PAGE_SIZE << order);
>  		if (!ret) {
>  			obj_cgroup_get(objcg);
>  			page_set_objcg(page, objcg);

[Severity: Medium]
Does routing all kmem page orders through obj_cgroup_charge() and
obj_cgroup_uncharge() break per-CPU stock caching for order-6 (64-page)
allocations such as 256 KiB GFP_KERNEL_ACCOUNT kmalloc() calls?

Previously, memcg_stock cached up to MEMCG_CHARGE_BATCH (64) pages, so
repeated order-6 alloc/free pairs hit consume_stock() every time.  Now,
freeing 64 pages exceeds OBJ_STOCK_PAGES_HIGH (32), so __refill_obj_stock()
keeps OBJ_STOCK_PAGES_LOW (16) pages and spills only 48 to memcg_stock.

The next order-6 allocation then misses both stocks (16 < 64 and 48 < 64)
and falls back to hierarchical page_counter_try_charge().  After the next
free, obj_stock stays at 16 and memcg_stock trims to 32, leaving every
order-6 alloc/free to miss both stocks while acquiring both stock locks.

Order >=3D 7 allocations and frees also now lock obj_stock for a guaranteed
miss on charge, can evict an active slab slot and strand 16 pages on free,
and hold obj_stock.lock across page_counter_uncharge().  Order-5 (32-page)
pairs similarly miss obj_stock once a slot holds any smaller cached pages.

Bypassing obj_stock when (1U << order) > OBJ_STOCK_PAGES_HIGH would
preserve the existing high-order caching behavior.

> @@ -3366,12 +3366,11 @@ int __memcg_kmem_charge_page(struct page *page, g=
fp_t gfp, int order)
>  void __memcg_kmem_uncharge_page(struct page *page, int order)
>  {
>  	struct obj_cgroup *objcg =3D page_objcg(page);
> -	unsigned int nr_pages =3D 1 << order;
> =20
>  	if (!objcg)
>  		return;
> =20
> -	obj_cgroup_uncharge_pages(objcg, nr_pages);
> +	obj_cgroup_uncharge(objcg, PAGE_SIZE << order);
>  	page->memcg_data =3D 0;
>  	obj_cgroup_put(objcg);
>  }

[Severity: Medium]
Can calling obj_cgroup_uncharge() here deadlock in NMI context or violate
raw spinlock nesting when reached via free_pages_nolock()?

free_pages_nolock() is callable from NMI and raw_spinlock_t contexts, such
as bpf_arena_alloc_pages_non_sleepable() -> bpf_free_pages().  When all
NR_OBJ_STOCK slots are full, __refill_obj_stock() evicts an unrelated
cached obj_cgroup via drain_obj_stock_slot() -> obj_cgroup_put(old).

If that evicted obj_cgroup is dying and the stock slot held its final
reference, percpu_ref_put_many() synchronously calls obj_cgroup_release(),
which acquires objcg_lock via spin_lock_irqsave() and calls
percpu_ref_exit() and kfree_rcu():

memcg_reparent_objcgs()
  spin_lock_irq(&objcg_lock)
  <NMI>
    bpf_free_pages()
      free_pages_nolock()
        ...
          __memcg_kmem_uncharge_page()
            obj_cgroup_uncharge()
              ...
                drain_obj_stock_slot()
                  obj_cgroup_put(old)
                    obj_cgroup_release()
                      spin_lock_irqsave(&objcg_lock, ...)  <-- deadlock

In NMI context this self-deadlocks if the NMI interrupted a holder of
objcg_lock (or pcpu_lock / percpu_ref_switch_lock inside percpu_ref_exit())
on the same CPU.  Under a raw_spinlock_t, it breaks raw-lock nesting and
can sleep in atomic context on CONFIG_PREEMPT_RT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796670031.gi=
t.chris@chrisdown.name?part=3D4

