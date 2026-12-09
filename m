Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89520606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 02:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a7OxQ+og
Received: by kanga.kvack.org (Postfix)
	id 091CF6B05B0; Tue,  8 Dec 2026 21:14:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0698D6B05B4; Tue,  8 Dec 2026 21:14:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EC2AA6B05B9; Tue,  8 Dec 2026 21:14:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 574B76B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:14:26 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id CB351120288
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:14:25 +0000 (UTC)
X-FDA: 85522825290.27.C0B4674
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 1F9EA2000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:14:23 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a7OxQ+og;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796782464;
	b=h8WtWBKhsNvfJj4iClbykJjjajbejw6WWo6OAf9YULjZQLiPrvM976EZo6MfuMT8LgZPZz
	LImNzc0aFrCEmgJ43sh/THLLyhHf9VUsVDulYglOJJxY8VR7/okhkv3POp//jtqW428nQf
	xVKuN2Bv9yRCNqrF2+Xm+HdwO1uSa6Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796782464;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CUzdH1OtOcfKJnJbabbqtRHfwNqCMJwnsMyYcJ+TE2U=;
	b=NtOvSnvWGBZKAmG6ZMucIbIH4p7xNdu1uD6avT5z5UayZAci/+JraaWizbstuDItZlbKNf
	CPFQKRJdvqdV0Tuy+tWn2einafQMg/816XWDYZWPHWLtZpi9fXBNG9XI0afluvAHkt38nS
	B81N6Ld/g+J/OQ3KJ/ungXtUq41dMnU=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a7OxQ+og;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 93159405DC;
	Wed,  9 Dec 2026 02:14:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CABCC1F0092B;
	Wed,  9 Dec 2026 02:14:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796782462;
	bh=CUzdH1OtOcfKJnJbabbqtRHfwNqCMJwnsMyYcJ+TE2U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a7OxQ+ogDrEGgjymwDGERRNgxtz8IJfEveFq606LxXVOjMtM1kDVPu4/heqiJy9PS
	 XhlkVQ8QNrfo/A0iRc7hWPOTwe2Zkn8yS1SqhesAaPAXdAS2N61SRAU1Y/3o0uJqVr
	 a6f/CMLytnblYAEdj8ls50RTK6QA0zpFgJaqIGi1jGj65mMLHcUPl3VTlNCUeJQbmT
	 IkgaySfZUOeTPx8BYKgGfmZ5wblEdNy+gl/21tgHjNdAffsHw77D82T+mN+4wQmGxh
	 kKbDZQ22XrjxEH3QMlzYTNBt+8hzht7uWIlpeO/uotScgBmTnOoOmCm4nq/Ytyvjad
	 nG+8F3yKDk6tw==
Message-ID: <sashiko-outbox-257841@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] memcg: charge kmem pages through the objcg stock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Tejun Heo" <tj@kernel.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>, "Muchun
 Song" <muchun.song@linux.dev>, "Harry Yoo" <harry@kernel.org>, "Shuah Khan" <shuah@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, linux-mm@kvack.org, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Vlastimil
 Babka" <vbabka@kernel.org>, kernel-team@meta.com
In-Reply-To: <615d0ab8e0c059511a173a73d7dccfd66dd7eb89.1796765404.git.chris@chrisdown.name>
References: <cover.1796765403.git.chris@chrisdown.name>
 <615d0ab8e0c059511a173a73d7dccfd66dd7eb89.1796765404.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 02:14:21 +0000
X-Rspamd-Queue-Id: 1F9EA2000C
X-Stat-Signature: anxjcwrtem75sgo6n9dk1ooq37ywgn1t
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796782463-45296
X-HE-Meta: U2FsdGVkX1/Zvu4pQOmSrLn1mt5nEZO0BsFqg3o4T9MzQCQxqZpLE19vBmwRiy4JPu4uuMkEE+H7XgmXe+qIIzpxrOXrKs9D0FeamfVZ55+JTP5z3aM3k0S3+cs3S7GKq61wuGFdBaZi1YbjsrxR1RYvUZK8NbnrQjgjS+y1jyDn2fBSJcvYFtZVGZ3bUBDOR1L/ToSXdMNNkj3sZp/C9Ykl9nQikkx1uyKEPbCOsaMmyCvB9gz4b+8PttP3QvcaVX4TKkt2oSOx/V0+0kcVg/Z2DRx2yGZB17ZhNCAxy7ZXSp4dSoZnNBhEEmMtEItcjLu6NdvCEcLmMl4SCBMlHK2rBZ1nz78Q6WnPLDBcOud2DMgVJgllLLO2VYzymMCTT6IG2wqogYiDcX06T+Ak3CClKHAwzZ+JJJ7ihzuzmVjfXh7sTiigad+RUBu7wHTbg6pJAEDA2gWPHCfLXR67xJ+nm77cr+lbqbbwAsJ+kFUtncWwhVj5TUqkKdgsehtw/B8/8N68KP1X6vGkj60FfbFWth/rBFo/+szibA/uprPwprdom+eSynDygKIjQPKgsD/HZayEeP0pIv3uCZJcZB5ZSfQdVVRxZ8dvyyQ1OvJyDAcOejV3862wkVXvuJ8/hUtH9N5p+DQGpRiJapWjDfFHCWZc6OlpV0e6kKFTrSXFHgAyvEdH/A69ffWusm+J18zehM1iskyNU2NGkIOumcQEe0X5jNmg7aPmeQzt7t8T+aHZMJaax9+0J+fVHmni9nZtxfvArz1EAA7s0caBa7fxs1hz+p7GXOPotx4cmndxRiLx28GhA8kbOg6s3Q6ak1dOwf3lT6naWCtSKzQlinw2oQQXZIbUFQIb0iTxpzZxpcrmp9QD/sPW86KhkteFWCuyo/e+fxX5wmIJNuVE1gqnbGxq4HDmbbQgiJMtp6qWbTy6UJexz2ZY4iCFt1Bz7d1GBJLJuGM8qj0pjRz
 2J5jypEu
 ndLTlR2tdmUBiWZGR7ii/7/6f9EulqdQaP7ZNFqvSVjsg9i2UKyKXT3ypVUauR+L45BAlFr3+HENrSV5TqoWO7YrFiro598sJa6teNSqNXYAAz/FLxB8V7N7sf6+KZO6+cXSo7oHEQ72CdI1jaiNXKFRs3+JNptrz63z8frrs/j5povqzdfAPE8x7pMojKivlHXUrMcD4M78u16huu5ioD2QROLgvidhy42oHjVOSph3fAl81A6Mz+KKakBOBi3+6hQVMiFSa7Yl9kQTrRKFKlwzu8ch0YDpFSKbdRJEwiuDXx4SLqObHGoOQrI/RRuDFrXCSPxJLAMM3mOb1U5pqBMpw+VVW9eioYviDf+PeI2zB9xUeNIoVzZWCsJDq43QpHGfFfeR2sOgNsoIMnQ8USI37aHiQaD2KLhg8MlZLZz6j6G5fdrCmbTZXk9AHkLtN5YYvL2wXcsCttq+RB2kgMn4TalIdYw+lOh78G9vwfnMqjkypj2CqDxkpkylU/yyrhXngu1OF/1C+8n1+lOGWmzVQ7xNi8SDk3IMGdp2abtz9pvizeBd2tUmdQchy2ZJyWLUMgCVwE9YystgVJZEBjAmOaDO4JSvvoXgenaobNQOam0trBzZJ5U49zOG4c9daTnjCyZJVChT0yLV7OmGAj47GrXErPwdkFsGwIAvqjONZRChafgZG+cZH5KPsAb0rYOWB/F1zujJub7sFSanmgiP3kcOyq1+RmO79VRkVrRS5hVOHhpaJg9OMKIxDw0S+8AZcJSwdbct1R5D/CgO/ex+hKXObRBe4m3doPjWm2lMdypPV89ugTHPG9k/qszrxH8xT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm: obj_cgroup_release() locks in free_pages_nolock() via
  obj_stock
- [Medium] mm: __memcg_kmem_uncharge_page() bypasses memcg_stock on
  obj_stock eviction
- [Medium] mm: __memcg_kmem_uncharge_page() routes dying objcg through
  obj_stock
--

commit dd924f901806bf68cf335a4c30e6e1f571fe08ea
Author: Chris Down <chris@chrisdown.name>

memcg: charge kmem pages through the objcg stock

This commit routes kmem page charges and uncharges of up to
OBJ_STOCK_PAGES_LOW pages through obj_cgroup_charge() and
obj_cgroup_uncharge() so they use the per-CPU objcg stock instead of
charging and uncharging the memcg directly.

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index 770153e99a480..ea34eecfb0550 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c

[ ... ]

> @@ -3371,7 +3375,10 @@ void __memcg_kmem_uncharge_page(struct page *page,=
 int order)
>  	if (!objcg)
>  		return;
> =20
> -	obj_cgroup_uncharge_pages(objcg, nr_pages);
> +	if (nr_pages > OBJ_STOCK_PAGES_LOW)
> +		obj_cgroup_uncharge_pages(objcg, nr_pages);
> +	else
> +		obj_cgroup_uncharge(objcg, PAGE_SIZE << order);
>  	page->memcg_data =3D 0;
>  	obj_cgroup_put(objcg);
>  }

[Severity: Medium]
Can this deadlock in NMI context when called from free_pages_nolock()?

free_pages_nolock() is callable from NMI and raw_spinlock contexts (such
as bpf_arena_alloc_pages_non_sleepable() -> bpf_free_pages()) and reaches
__memcg_kmem_uncharge_page() via __free_pages_prepare().  When obj_stock
is full, __refill_obj_stock() evicts a slot via drain_obj_stock_slot().

If that drops the last reference to a dying obj_cgroup, obj_cgroup_release()
runs synchronously and takes the non-raw spinlock objcg_lock:

memcg_reparent_objcgs()
  spin_lock_irq(&objcg_lock)
  <nmi>
    bpf_arena_alloc_pages_non_sleepable()
      ...
      free_pages_nolock()
        ...
        __memcg_kmem_uncharge_page()
          obj_cgroup_uncharge()
            ...
            drain_obj_stock_slot()
              obj_cgroup_put(old)
                obj_cgroup_release()
                  spin_lock_irqsave(&objcg_lock, ...)  <-- deadlocks

obj_cgroup_release() also calls percpu_ref_exit() (which takes
percpu_ref_switch_lock and calls kfree()) and kfree_rcu().  Under
raw_spinlock_t or bpf_res_spin_lock, this also triggers raw-lock nesting
violations and sleeping-in-atomic bugs on CONFIG_PREEMPT_RT.

[Severity: Medium]
Does routing order 0..4 kmem uncharges through obj_stock regress
multi-cgroup workloads by bypassing memcg_stock on eviction?

Previously this fed memcg_stock (7 per-memcg slots); now it shares
obj_stock's 5 per-NUMA-node objcg slots with slab, percpu, and zswap.
When more than 5 per-node objcgs uncharge on one CPU (e.g. 2 containers
across 4 nodes), __refill_obj_stock() evicts via drain_obj_stock_slot().

Unlike the overflow path in __refill_obj_stock(), drain_obj_stock_slot()
calls memcg_uncharge_kmem() directly under obj_stock.lock instead of
obj_cgroup_uncharge_pages() -> refill_stock().  Each eviction therefore
runs hierarchical page_counter_uncharge() atomics and skips memcg_stock.

Spilling evicted whole pages through obj_cgroup_uncharge_pages() instead
of memcg_uncharge_kmem() would avoid this regression.

[Severity: Medium]
Should __memcg_kmem_uncharge_page() bypass obj_cgroup_uncharge() when
percpu_ref_is_dying(&objcg->refcnt) is true?

When order 0..4 kmem pages are freed after their cgroup goes offline,
__refill_obj_stock() evicts a live slot and installs the dying objcg in
stock->cached[slot] before checking percpu_ref_is_dying().  It then sets
stock->nr_pages[slot] to 0 and calls obj_cgroup_uncharge_pages() anyway.

Because stock->nr_pages[slot] is 0, obj_stock_flush_required() skips the
slot, pinning the dying obj_cgroup and delaying obj_cgroup_release().
Checking unlikely(percpu_ref_is_dying(&objcg->refcnt)) here would route
these straight to obj_cgroup_uncharge_pages().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796765403.gi=
t.chris@chrisdown.name?part=3D4

