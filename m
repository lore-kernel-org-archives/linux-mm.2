Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 36643606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:56:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a/OACGAL
Received: by kanga.kvack.org (Postfix)
	id 0279B6B05BD; Fri,  4 Dec 2026 22:56:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 004C96B05C0; Fri,  4 Dec 2026 22:56:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E7EBF6B05C1; Fri,  4 Dec 2026 22:56:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BA0BB6B05BD
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:56:50 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 41382405C5
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:56:50 +0000 (UTC)
X-FDA: 85508568180.27.000A2F1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 8D9D4140007
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:56:48 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="a/OACGAL";
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796443008;
	b=5oTvAQ7G5b7800pOp99l0EBUqPUO0EdTPSdwN4nU/RLWMux9TaHVuCFXp5YzRjnrBqoPgq
	uQ7V26HVsbggrKNHw2nZ+YHHkvn1loAhfkwzvg0B/dCVsNHAZEByuyrkQUSgeNI4tu/W39
	ziV/0zBIGKPcGMTc1AgmEoiRSAGVbqo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796443008;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LXLdHHTH83EECopkJl0CUwWSkNEHzl63oXlH4WjAezo=;
	b=gVAFzAy9cNQAoXFfof136nmD7UBeqmdqYcISb30kxx10BMZf71HCBz7gzI4kQUcZjGCA5X
	yKzTq3GrKaMji4Ugbs0wJ9APHQtw8Pki/92hvgU6ZWlgxOdfvZZVGHTCJq0XB298uwEbsn
	BFwY8GKPbCnvV7W3E+q7YPVx9bowTn4=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="a/OACGAL";
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B9E0D44DAD;
	Sat,  5 Dec 2026 03:56:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8FE91F00936;
	Sat,  5 Dec 2026 03:56:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796443007;
	bh=LXLdHHTH83EECopkJl0CUwWSkNEHzl63oXlH4WjAezo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a/OACGALkDTFzAA+ongVWKqz8LVUTm7SimtNb8p+EY7q7U4wt62fTrS19h/4iQeNx
	 AnYOIuO/kIhpVJi0IO0PB5ec/e28zdbw6V6U4DxD8ELyUxn/qiUz2UzBcpXoArSEpb
	 NAG4SCgO8r2Wt7SjAkiB++aWdLSWC7ovRftcSnuPkMEICScVQHXIdTJHJR/Q2j+M5g
	 4J6+w5YL1H+kYdRjqOq6AGSmKnvrsIRaWCfT5MgZLns1uddBGqjH5O33wlBTofD+2w
	 h0/fMnwAa6hCr6uMAIHIIjC1M3ZuDQ5sanhHgYFqNo3i1C/urx8yFU83E3wZdHuGnQ
	 08Cm0YkhoOlDg==
Message-ID: <sashiko-outbox-251025@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/2] mm/mmap_lock: add try_lock_next_vma()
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
In-Reply-To: <20261205033951.1811578-2-hanchuanhua802@gmail.com>
References: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
 <20261205033951.1811578-2-hanchuanhua802@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 03:56:45 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 8D9D4140007
X-Rspam-User:
X-Stat-Signature: 8qefunpreicrbwiws3p5gwpf847imwhw
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796443008-183157
X-HE-Meta: U2FsdGVkX1+FNKSO61qaaiO+RWdIxbWn5m50xKvO4Sua8n7p+t5izdMEtM6MSjY/OSJXkCHoXbEN7L4o4qmyuljTPwpzrjRtCYkn4QVLlWfZkqfSd8tM8BuUS3O381UlDPnA5UgfXt0NHiYV5t9lcEiuy5TB4QfXnSKzqVRlSn8fkSjZOe6Vk9CTp92G7hJEKfqmyJfZLxrlEMS0nixhoQT/mTatVO0yMIUhB7NSFTI5s8j8onwjy1o3LasWXVeGHtrca34RuicrhVDfoxaf8NkKVsI6NbicOTkiRO0Kf6G8AX9z2vKAhZKUeK92u6hpIBU0mdv5l9XfbVLBpbhmJVeWU31WhREDKrPB7PfG/QzZTIe5rpRipBseAydlwo5z+LAVfbFv6qyht42/i4ZGCZqR1+gK9AGbSB09FhNfzNH0UMZgzPk/NJJOdYAXrMtUtRYuXb9KEKYTtO8sBuELjb6c66toXGoHpPDFHAkix9f7ypt9vshp1m0s/TBDNk6/DAXrZv0syRi4zJq9jQBqMfzgwu6j7zO7Oen4fM4JYHDclpEotVioddlB7lBx9y99bw9D/QyEy9q2kyX/z11jufnCJkjs8Q04fgnCsTCUsiGiugYSm81R+1ftAQ7zBDGvyF1iu7G+Mopmc1/riJZ88vlrtHFXct0+jt6ZzBl3IsSMAaSBCBAvXmqiQLgobKAeC/bOMR/3TJiKCDhjVDdejsDQalvrDrC1WXNkh06VFLMkMlT1j5Vulr0BPbRJ7/krWUUnmuTyoVcXOwN/787lx9IFImnBMip6FKnWsKQMNtMRqDhJHHvhMtykktjJ/4eWeBQjF3wHVtDzWM0Inv1aX9v+8dquFEMa0s3nmAAQcRTiRE/p2jzta7j5mRnRQNlk2vrGcLsKM6DiIGxczkmTllRFVGCnzKlAWVqWzm1Fx7lUQzbn2k0X+h11Vi9s/kydNNmhj3zmh5eaDIN6hHc
 vOCqZold
 sdzd96g1SEH+YEZOJlSt3ECU9mV14fUc8eOwnIQnXKuoGCZfPTtfsNqCk0pKOBEkTKci+3g0N+QmBorU1eAfkJDRw+wNNd1crkMISF1vjfzQsdQu0f1UvFw0/QOP5alspQHApr28owI1kgmL7MuHxuQhuELi3DapicEfAd67N4ObXq6GJ+C7OTMUFkAXNGClYYs8jAYRJlwD6gjEDgYQ36vzN9kMtL5TgMuyIB9NKgU8vveiDwbyyW79IcczLrvabo8Vf6K9+Wy76Q0YwICz/XvLo1HFus1MFoSzC81mOfiHcO/rFqcbHAp/LckO3Gj+/dvhqep/o7no1N6KWYLBjyBMeDRJZ6BnOl6I2MFN9ISE2kFEcgF/9enlqOex5HXmtts7eN8lx/c1wTn1BVJXDyrHvvLXOp6RVjyTMNXzw/7ZNi0ZFdScM7nyIzIdkpk4ERhY+ACwGES70k0Pw3m3yswzncWN2ILRzxeZhb5fDURTwCBo/VqB9+tUambbSPciMIsbztQg27MVPVfGHeDLY1E2DdTDBKRzy3RHS0j8VzBM7VmfY025mABv3E/lfhNiDLKPmtUmn7dlH3B8UTaeuvtjYdO7Pm1p2roRPBCIsOYUk+lbUUtN2ZbZWbjxMQ0I7ihi24WybOZTy1GBrB9RFHHtPTKbiPFu/UoCQnksY3lP7TfMe8wfjw5R2H5MdW+zxNHAoEIcZmXiuN1hea8YKuplo1YoNOpNRPtoYCUSzZEBqR8+1eIhpa4VA8RyuG2W/Ln5AXx4uokIzUzIeRzFd7XxOgoAaBKluB9TOv4H7/xT9ZfOQ14TgZpFg2g/+aBgj3RCPO5jhWggVxCf2Rb3nMKLWpY//faqIwZSjzyrtKFNWUZQtwUdIY0R38ivhDzM8ES8bM1I9200gJOY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm: try_lock_next_vma() runs synchronous mmdrop() under RCU
  read lock
--

commit fd43adadc737249dfd917dd44af112219f9309df
Author: Chuanhua Han <hanchuanhua@xiaomi.com>

mm/mmap_lock: add try_lock_next_vma()

This commit adds try_lock_next_vma() to iterate and read-lock VMAs under
RCU without falling back to mmap_lock, skipping any VMA whose lock cannot
be taken.

> diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> index 073c5125b4247..8933735d7bad9 100644
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c
> @@ -523,6 +523,68 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_=
iter *rvmi,
>  	return vma;
>  }

[ ... ]

> +struct vm_area_struct *try_lock_next_vma(struct mm_struct *mm,
> +					 struct vma_iterator *vmi,
> +					 unsigned long from_addr,
> +					 unsigned long end)
> +{
> +	struct vm_area_struct *vma, *locked;
> +	unsigned long found_from;
> +
> +	RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "no rcu read lock held");
> +
> +	while ((vma =3D vma_find(vmi, end))) {
> +		/* the lowest address of interest where it was found */
> +		found_from =3D max(from_addr, vma_iter_addr(vmi));
> +
> +		/* vma_start_read() leaves RCU on failure: keep the caller's */
> +		rcu_read_lock();
> +		locked =3D vma_start_read(mm, vma);

[Severity: High]
Can vma_start_read() still run synchronous mmdrop() while the caller's
RCU read lock is held?

The commit message relies on commit 44926897b6c2 ("mm/vma: drop mm
asynchronously in vma_start_read()"), which is not in this tree.
vma_start_read() still drops other_mm synchronously:

mm/mmap_lock.c:vma_start_read() {
    ...
err_unstable:
    ...
	rcu_read_unlock();
	mmgrab(other_mm);
	vma_refcount_put(vma);
	mmdrop(other_mm);
    ...
}

Because try_lock_next_vma() takes a nested rcu_read_lock(), that single
rcu_read_unlock() leaves the caller's RCU read lock held across
mmdrop(other_mm).  If the VMA was reused by another mm whose last
reference drops here, __mmdrop() runs synchronously under RCU.

In non-sleepable contexts such as the BPF task_vma iterator, __mmdrop()
-> mm_free_pgd() -> pgd_free() -> pgd_dtor() on x86 takes plain
spin_lock(&pgd_lock), deadlocking on the same CPU if entered from softirq
or a tracepoint while pgd_lock is held (and sleeping on CONFIG_PREEMPT_RT).

cleanup_lazy_tlbs() also issues synchronous cross-CPU IPIs under RCU.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205033951.1811=
578-1-hanchuanhua802@gmail.com?part=3D1

