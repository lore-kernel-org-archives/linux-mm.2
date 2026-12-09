Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D446606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NfJ8kmPt
Received: by kanga.kvack.org (Postfix)
	id 984F86B05B2; Wed,  9 Dec 2026 14:26:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 935716B05B3; Wed,  9 Dec 2026 14:26:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 84AF16B05B4; Wed,  9 Dec 2026 14:26:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 592536B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:26:53 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 6B4C41C3B06
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:26:52 +0000 (UTC)
X-FDA: 85525427064.05.78E9F35
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 9D76E8000F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:26:50 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NfJ8kmPt;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796844410;
	b=LFBeAg6l7hWfREEC/c72abCRNrOTi9rTYOWBIuU5UE5mTBAhkkkeVb1W0SFGlkUUFhEgUi
	UFLQ+rJ8BczU5wAenYx9j8iJn0lHNhwIlS8DiShScJvqPWiHrWqCnTx/2ad58uwQ3JL6Bd
	5c4ZU8H1QmhM9DSzDzdxfq/cI1c6FqQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796844410;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M+3J/GmGw2eCqKiZ+Fl7603uo5X1lO2ETrD/QokvqQI=;
	b=nj7NJq+x+euZ1aIWvAuRn+kZlg1m7QKOLOXW95ftNsXoFjEeQGIYdOn8VOL+Y4BwCgnG2B
	dgVn8NpMJvb3ABpgLCFfCvvWs5QmJ3Tma71UadDVRIHraTI0gRcMxfjTfr9MdZPs472J4B
	fksKslYS6vgSU5m6o6WpM/8lT+XWceU=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NfJ8kmPt;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C46D541A05;
	Wed,  9 Dec 2026 19:26:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73F0D1F0092B;
	Wed,  9 Dec 2026 19:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844409;
	bh=M+3J/GmGw2eCqKiZ+Fl7603uo5X1lO2ETrD/QokvqQI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NfJ8kmPt20354dvR+RhASVL0UOEH+sJnUXeHs2VXdDETSH3nG6SJKSUiVHRnYRbbN
	 umTIz1CMdHGWCtW8bCgZGdX2UC83uZ0mKdsJ/YDQCDk293qMMRYUcdn4om8AeJk0XA
	 uvhQMHQ+vK2ZzvnBygZKXe9uDNEywEYBgU35ONZQ+EtZlDyrgGP7S1xND3yB0CqN98
	 nbhd8TRiP78x5GMZo7RGic/Dlosstw7pbOXxLqCOcwftf1SD5RJuncQL6DPqM8qlxl
	 IGAxej4BXNngU1qZiN2GJG/Npc7bCB5EBfb+EO1H8MBSty6GDg5H5g8pM7SL+vcLCC
	 msB2IEsEo/UGg==
Message-ID: <sashiko-outbox-259459@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 1/9] mm/memcontrol: introduce objcg map
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kairui Song" <kasong@tencent.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "Harry
 Yoo" <harry@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Matthew
 Wilcox" <willy@infradead.org>, "Chris Li" <chrisl@kernel.org>, "Kemeng Shi" <shikemeng@huaweicloud.com>, "Nhat
 Pham" <nphamcs@gmail.com>, "Baoquan He" <baoquan.he@linux.dev>, "Barry Song" <baohua@kernel.org>, "Youngjun
 Park" <youngjun.park@lge.com>, "Jan Kara" <jack@suse.cz>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>
Cc: linux-mm@kvack.org, "Michal Hocko" <mhocko@suse.com>, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261209-b4-objcg-map-v1-1-a896dc7ca970@tencent.com>
References: <20261209-b4-objcg-map-v1-0-a896dc7ca970@tencent.com>
 <20261209-b4-objcg-map-v1-1-a896dc7ca970@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:26:48 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 9D76E8000F
X-Rspam-User:
X-Stat-Signature: 57ni8zpydyyw3rb5um5wk4iso6cy16hy
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796844410-382127
X-HE-Meta: U2FsdGVkX19WFoaL8dh3Xk5gpGtFXjBxxNHZL3g+/kFehSI6Xkg+hBYHXCxDPKceSECbUfJ6zIG9iQ7bIGn+7dO032JVy67atIh1QTDNy3bB2/sAZg7/Z116DwYWS9IodcplYEfoG7p5npErA86I5sRUQl3Xm7W6EIq1iwS81Y32LGuISQLPyNpbTYkpGWAuw6r1iUQfTMf2Pxdm2O8HN+GbeW1zMAufY+9sKytB4E4+1P3H0jqoZ/Yuq72CP2lLzxDkmBnC4BRSPgnzNalAov69TUL7N9VjTbOu6WCUaGutu/+Z9HNMRMqeeB3FHa8PBdvIKnjqFLbLIfi8N87+3Npz7csyrGq5RtF5Gl7gM8164VRFoMe1kOxL3/tx/trkpBGJ/SmLrqJWYoM6eVbq7O3vqB3/Kuzp/Hiu2rsE5rPq2xQm85tmLZ1vkAaJvLeUPkQcqXS7vgEMC/5nKI9/tve8mXwwA3oxa109FQGA/+Nu0CmFeY5OWd30L2iIZfqmYYwjj5UOoBDp3/Lhq8IOh1xZVhLoED+1ywF4C9/OwnpZyHhEx73SO3Fmlmsu2O7Z5zmNOD/00tifNNyXar63Y/HQHqRVzNnPVf3r27cUbM4M4P4bfi9sbr3AdDE2nlh+TZKJ61h7jrHs8m59jpqeyQHupKbxKXmPIiwbbB1G6gJWIRD+wLweSZXgt4YBe564087hh4UcKWwo3ZuOdDtyOpc0bOmk8zM6rEwMjgIaNmdaEC1NJp6/vBkKWggyvnCUEku08SQHlRdz+oJD/OcvizWSabY0HTamCpe1UTEwFuRrKWQ495S929nfAHp9EmWorrBfYBZOvzMjm/eXjSUwJdGkZo7x4xj+tztT+Uhs+shVY2vLBJsoLQCzr4Fhfj4ZlxnqOjYveVMhjqLw7aJVsGvpwgTxIS/zHPmlfvFjCJGk03fvAKEHrdurzgYJ8z2xFxkLDNYAb6/13NZ4I+O
 McbqMgAx
 1845VW2dqYaDz94Rr+c/0jZ0to1Mf70viDoHDihNejvETq2xT/DUHmnoYXtnYweASv+yWv3wwHTvLYfa+g4zLfq19qu9lioDCKFp5XEpcP/GnlJmr7xxNat5cBZfW+vFxGF7C26NnuKALbayyl0Lv65Q9jKCjyGvgLio8pjHCszQbMv1gDwyh4VjZgm71Zc6EUGXK79K9wfa7/r/JLl4cXcRk2NkjjhDWdXXk8eXh8QgydzOocT6iCFYi21wjjGS/9ED1VGVei0huOBtXbLn4XSlBsfREmzsjYlpmgI0Fyb3PsxDzIzWLPdikbaVFiuvXM83/iPTFzZGVrrea4hT/OGW8gT0ButE38RT7jazuFOCSgN1farDvaMnh+f+Jv0UQ6i0fLHzZXo+tGIpwaN9xOFI+eZQ/SNcW6IRcBJPw/GqJAwaV8prDhaEm9RL7lc/OqDTwfJ21DoyAp5jOgKwXl7I01qSm7UvuliybcaGPYBPG9M/HBH4WWnK8DkU8d2kd/nSVksJ0+uKEwXgPrulAH4PxQQqDz2nQZZX58Kj4oqfjOj+cTbH1zuL/d4Uekn9OehDgNoUOKPCvEtzGrAwo6Mt9zqfrzE+ezUN3iu5suDGoEDVUaTXjRI91+Y3Tm/5AGVqZa99OPrRHGZTJeQD4eUi1EvxwDlO4Ghnzws9bpVuNfHWLj0/+Ri9zoUZ7cpaQ+61Xnir3s5Zgz+v8Wja4TaNzy0CN/j0aR+UjVvPNgPwex8rbkx6YbGCQqLvnsAH0d9RT3vWUordjSm9/caWPbyCxvQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm/objcg_map: bitmap_set()/bitmap_clear() race with lockless
  test_bit() reads
- [Medium] mm/objcg_map: objcg_map_array header spills past kmalloc
  power-of-2 buckets
--

commit ef6fddd42cc3b609c29bc1e1ef13f58221688933
Author: Kairui Song <kasong@tencent.com>

mm/memcontrol: introduce objcg map

This commit introduces struct objcg_map, a per-container ownership map
associating fixed-size container slots with struct obj_cgroup pointers
using an inline default, a bitmap chain, or a flat pointer array.

> diff --git a/mm/objcg_map.c b/mm/objcg_map.c
> new file mode 100644
> index 0000000000000..dd0eed0509c6c
> --- /dev/null
> +++ b/mm/objcg_map.c
> @@ -0,0 +1,362 @@

[ ... ]

> +/* Flat pointer array node (low tag bits 10, head only). */
> +struct objcg_map_array {
> +	void *next;		/* Tail: NULL or inline default node (immutable) */
> +	unsigned int nr_used;
> +	struct rcu_head rcu;
> +	struct obj_cgroup *slots[];
> +};

[ ... ]

> +static struct objcg_map_array *objcg_map_to_array(struct objcg_map *map,
> +						  unsigned int nbits, gfp_t gfp)
> +{
> +	struct objcg_map_array *arr;
> +	void *old_head, *cur;
> +
> +	gfp =3D GFP_NOWAIT | __GFP_NORETRY | __GFP_NOMEMALLOC | (gfp & __GFP_AC=
COUNT);
> +	arr =3D kzalloc(struct_size(arr, slots, nbits), gfp);

[Severity: Medium]
Does embedding the header inline in struct objcg_map_array spill every
promoted allocation into the next power-of-two kmalloc bucket?

On 64-bit kernels, slots[] alone is 512 bytes for a 64-slot xa_node and
4096 bytes for a 512-slot swap cluster.  The 32-byte header pushes
kzalloc() to kmalloc-1k (544 bytes, 46.9% wasted) and order-1 kmalloc-8k
(4128 bytes, 49.6% wasted, up 5.3x from 1536 bytes for 16 chain nodes).

On 4 KiB page systems, order-1 kmalloc-8k under GFP_NOWAIT | __GFP_NORETRY
| __GFP_NOMEMALLOC also fails much more readily under fragmentation,
causing __objcg_map_set() to retry the failing promotion on every later
new-objcg insertion while keeping lookups O(N).

Separating the small header from the power-of-two pointer table, or using
dedicated kmem_caches, would avoid both the slab waste and the order-1
allocation.

[ ... ]

> +	while (cur && !__objcg_map_node_is_default(cur)) {
> +		struct objcg_map_node *node =3D cur;
> +
> +		if (node->objcg =3D=3D objcg) {
> +			bitmap_set(node->bitmap, start, nr);
> +			return 0;
> +		}
> +		nr_nodes++;
> +		cur =3D rcu_dereference_all(node->next);
> +	}

[ ... ]

> +		if (test_bit(start, node->bitmap)) {
> +			struct obj_cgroup *objcg =3D node->objcg;
> +
> +			bitmap_clear(node->bitmap, start, nr);

[Severity: Medium]
Do bitmap_set() in __objcg_map_set() and bitmap_clear() here race with
lockless test_bit() readers in __objcg_map_get()?

With runtime start and nr arguments, bitmap_set() and bitmap_clear() call
__bitmap_set() and __bitmap_clear() in lib/bitmap.c, which modify the
bitmap words with plain unmarked stores (*p |=3D mask and *p &=3D ~mask) wh=
ile
RCU readers inspect the same unsigned long word via test_bit():

CPU0 (container spinlock)         CPU1 (rcu_read_lock)
__objcg_map_set()                 objcg_map_get()
  bitmap_set(node->bitmap, ...)     __objcg_map_get()
    __bitmap_set()                    test_bit(bit, node->bitmap)
      *p |=3D mask_to_set;  <-- data race on shared bitmap word

Because up to BITS_PER_LONG slots share one word (all 64 slots of an
xa_node share node->bitmap[0]), updating one slot races with lockless
reads of unrelated slots in the same word.  This allows store tearing or
invented writes under LKMM and triggers KCSAN data-race reports.

Updating live node->bitmap words with word-wise WRITE_ONCE() (matching
WRITE_ONCE()/READ_ONCE() in the flat-array path) or atomic bitops would
avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-b4-objcg-m=
ap-v1-0-a896dc7ca970@tencent.com?part=3D1

