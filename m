Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BE12B606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 02:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aKBsPivS
Received: by kanga.kvack.org (Postfix)
	id 7CBC56B05C0; Mon, 14 Dec 2026 21:59:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7A3E86B05C1; Mon, 14 Dec 2026 21:59:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 643BC6B05C2; Mon, 14 Dec 2026 21:59:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BFC606B05C0
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:59:04 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 13AC81605E1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:59:03 +0000 (UTC)
X-FDA: 85544710566.01.7FC6399
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 5BB582000C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:59:01 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aKBsPivS;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797303541;
	b=FL5i8d9z1v0fILVQKp+rcyMphyA2VlLSaNal12gqj1FFNYW8oZiklei+IUiepl9p/s1mb2
	Dr9FB41ffn+2eqEYYVlBmWHn1PthoozewLHhkVG4xvSK2rV2IBTtWyXf1Z3WgcO/OxsPu3
	1zNi/sbstvEOef/eaQQG70EkB2I1cMU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797303541;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MsakYHNVYZdNwY9y8XqgQk939sLoned1FJvY4wgS8TY=;
	b=HX/bcr2BuboWA13vmmbqVqDpw1iwEhu2JwqvIZNHc8xE53AsKBjuUYIgmgoCL19ytKEZ3N
	hmEgLjuLSOWqs1vZ0hf8iK5vI8CSK6ljEY/6QJiYhVKZrpXaH3mugS0mMPEXI5vdLOxOs/
	VuTxm021Yexq2tRH+YoEDBR7pwaWY1s=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aKBsPivS;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B2DF943292;
	Tue, 15 Dec 2026 02:59:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72F471F00936;
	Tue, 15 Dec 2026 02:58:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303540;
	bh=MsakYHNVYZdNwY9y8XqgQk939sLoned1FJvY4wgS8TY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aKBsPivSfSgviuIwj1Ra+pBsbp+Z2DqKJBTobbh0LgsXG09ifW0fo68g5XzZEdvM0
	 a3gA5QibD/y+VyF5M4P4zR7Q4+Ofcoskz23aEraLX4S5SQqd3QBWQNtOyGJddm7A+1
	 OTMz3p1+AkqmqqGaJC7X5nlHf37V61ZD0GUXBkYuxiF5A/t6waecEcB4SENg+YTSSt
	 e76kRYsXRBsIKdHoXE9Qs81114Zj8DTr4ZgtE/vV8qa2AmMin8pZ0PKuqq0RnwRK0X
	 dYHCrFZbS+G6rvTWsJtR4xpoknN7S9jsHbnThiDsA87/RhwT//7cIG8T2ve9yAVcSW
	 Dqn+82xfuolYw==
Message-ID: <sashiko-outbox-269867@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 17/21] selftests/mm: add page pinning outliving
 unmount HugeTLB test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ackerley Tng" <ackerleytng@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Shuah Khan" <shuah@kernel.org>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>
Cc: linux-mm@kvack.org, "Aveline Noir" <jm5905938@gmail.com>, "Chris Mason" <mason@kernel.org>, "David
 Carlier" <devnexen@gmail.com>, "Gregory Price" <gourry@gourry.net>, "Hanxiang
 Xu" <xuhx@hust.edu.cn>, "Hongfu Li" <lihongfu@kylinos.cn>, "Jianyue Wu" <wujianyue000@gmail.com>, "Jinmeng
 Zhou" <zhoujinmeng@bytedance.com>, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, "Josef
 Bacik" <josef@toxicpanda.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Kaitao
 Cheng" <kaitao.cheng@linux.dev>, "Karl Mehltretter" <kmehltretter@gmail.com>, "Lance
 Yang" <lance.yang@linux.dev>, "Lisa Wang" <wyihan@google.com>, "Usama Arif" <usama.arif@linux.dev>, "Wupeng
 Ma" <mawupeng1@huawei.com>, "Zhao Li" <enderaoelyther@gmail.com>
In-Reply-To: <20261213-hugetlb-accounting-v1-17-643564f4f9c6@google.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
 <20261213-hugetlb-accounting-v1-17-643564f4f9c6@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 02:58:59 +0000
X-Stat-Signature: x14qtg8txm1h4d64m4fzuyqyf5ei8sm4
X-Rspam-User:
X-Rspamd-Queue-Id: 5BB582000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797303541-482725
X-HE-Meta: U2FsdGVkX1+XJcNbY+J7pSIdez0hwaBP3UUEzjGt99i6auxc7FZFNnWyitIQ8DPQ8Ff3km3lVVts4jdUYp4Nt1iUS4UhPdppt8yz7lBRbXTGrZ0JzBqgdjLIONjivq+dvH7vUoPi1i5Iru4d0qP28bWkMP1VCPMXQhqSSl55c5QmtCA70E/V5WzfxYTsVW85bNcD6MCs6sA8NF807UQwaDWJvCWA1P96JRgUcfg+zg6N2T9n78fbzxrNQNoyC5r1wLXCS58rj0MjMPKXAoo+9KX5+gGX6wV7a9k95A98SQVyJlsyRxepAYc49Qm49pP9NkVsINAHoQ5acgOXqQKE9KRuZnhVgpUp5Thbofalyro7h2lWDLe9YLO3qpEjC6rpLyEftc9C69/sqahT2WrW1oLsLDv/lioIWC2AIar+a67pyJ/PdN0TOdWiUpN3IZs0qx0eyRYyQz7I2QqRHaiQ1RIgdn5su5ya5n+b6GrO0Bp1hlcbdKrAa51SAkfoDx92563g7+d+CN3GW/Fsql6itpKA47Sef1JNJ/xYTqGIW4VGWbooZ5yTaGeM4hWX10IM6vCTZA3YtiP0hFd+msADu/TaH2sXWpjpXbtqIBmzdD6ctM5FmYbslG9nPbQ/8ke91imPnkzaD/4clKEYm1u6yySnXrYo+ulD0Xxl48FCbt7wzIAAj7+AH3Kv1FwJKBqVSlSXvDp9c8nBTjGhQYoMF09N51khpSKQEDyIL9oienEuCiGKV5Cr31CqLXAa2LnH1M3tjYaXNaILukNXaY1rkRcvJ5pxIIdlt//zcroNmSrNUJll0NzENbT2QQBTzzI6GSFeIY5jvuSyaxZpyLesWX8nSCrZWSHnKAzK7ezPI6r6q55RkxKLOSzaGY3g6TGboftrlKlGSbSMKpiX3u/R7JjLHZ+UtwI0f0GihFGYsO3griB4OEVysxKabwR31wXW1cAlMBmDoqAGL05LRiN
 nsNvT+Va
 XBBsh1dGvnABBR47HGp90S4pbcB1WeuuD7crzh0G5pbWwc5jRyGbbAh9iPtT7G4x4o6r7HgNJr4Nzy9BZ3aLY6z8wnRjT1SA85psAsPWcbqMcIXINJ9Q4ARtwnVL1uDUarj0uhXUoDlQowicRrtHSlJugwlS3KjB/r2p1pwbjKh4MhnsePEBjlrkMyO2bhQP4S65+h6407WmcDby/HnxOlSsQiWEZ95qmaowreiPeJlngs6W05Ki1XeVevJeSOzM5MSL5ZrFhkmiO4/NN2O1oR8EZTTeQTyTsMpd6wT9Efil69bI+RtwEGCNmRt1eRy+KBfhXSnQZAHoijQj7EzDVouhdnMfV/tNPNOJnUN4cXjxaA4PBQZyYENf0JLOq1xsfwj76FdfZ1G4F1DHQMzrD1k+h0ns3oWaMYgGwJ4rqDP6a68i0rVTwLKMcpl/Gum6pXCM876jmwW0elyA7Nq8GmfBUNUA+OLTHA6CsBl01m/spKX9iLZTqEF7hFULxya5BYxx3i44hFqhQSoGlH0PAiHOI4xurj0fuqoKYJV9D4MNsy9sZ9c1hNOHho3zpriJXRkDBWj4ZHXZSNbqe0OHwnRWEPE4azOVm5/l5aQADRgr/QtYYAa5sIyXqMqWt8o8c9QZOufvy/RsJfn42SNeIFhuj0qePtCd0FZuMaQGXPnzZY4/H5zD7JYE6MaTTRKZRt5tPW9Ov5AXs+hlkL5w6UQrO9vR/VrZSQNsNQ+T10ugL5HB9BgOVcAaS8t9g7v1KISSGaxVqPY9+pdsXlyizcwN5ihhD1vizRknedYHk+VXqHU9b9+QqUitqcn7HK8jI0xWRqAR9CNfjhzIoF8tAG7+TTw4l47iHLdpVH0RHTBJ5zY9TATy0AY06ZxanBb0p4RyYRrtVLyp47tI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] selftests/mm: shared_pin_outlives_umount hits subpool UAF on
  min_zero
- [Low] selftests/mm: reversed cleanup order unmounts before unpinning
  pages
- [Low] selftests/mm: shared_pin_outlives_umount comment contradicts
  reserve release
- [Low] selftests/mm: model allows unmounted resv_map and adds dead
  subpool free
--

commit 86a2e3d9a32dbf6c19357fa8efa23614e68c908d
Author: Ackerley Tng <ackerleytng@google.com>

selftests/mm: add page pinning outliving unmount HugeTLB test

This commit updates the HugeTLB accounting reference model and kernel test
helpers to track subpool mount lifetimes and defer subpool teardown until
detached pinned folios are released, and adds the shared_pin_outlives_umount
test across all five subpool variants.

Link: https://lore.kernel.org/all/20261125-hugetlb-subpool-release-v1-1-739=
8c24d09b0@gmail.com/
Link: https://lore.kernel.org/all/566ddeb4.2ad04.1a202302fe1.Coremail.xuhx@=
hust.edu.cn/

> diff --git a/tools/testing/selftests/mm/hugetlb_accounting_kernel.c b/too=
ls/testing/selftests/mm/hugetlb_accounting_kernel.c
> index 96fc8685925d8..ec57a9fae0733 100644
> --- a/tools/testing/selftests/mm/hugetlb_accounting_kernel.c
> +++ b/tools/testing/selftests/mm/hugetlb_accounting_kernel.c

[ ... ]

> @@ -109,12 +120,13 @@ void kernel_cleanup_system_state(struct kernel_syst=
em_state *ksys)
>  		kernel_destroy_resv_map(ksys);
>  	}
>  	if (ksys->spool) {
> -		if (ksys->spool->detached_pinned > 0) {
> +		if (ksys->spool->mounted)
> +			kernel_umount_subpool(ksys);
> +		if (ksys->spool && ksys->spool->detached_pinned > 0) {
>  			long nr =3D ksys->spool->detached_pinned;
> =20
>  			kernel_unpin_detached_pages(ksys, nr);
>  		}
> -		kernel_umount_subpool(ksys);
>  	}

[Severity: Low]
Should kernel_cleanup_system_state() still unpin detached pages before
unmounting?

If a mounted-subpool test such as shared_pin_outlives_file fails while
detached pins exist, unmounting first exercises the unmount-while-pinned
path during teardown and hits the min_zero subpool use-after-free in
unrelated tests.  If umount() fails in kernel_umount_subpool(),
spool->mounted also stays true, so maybe_free_kernel_subpool() later
returns early and leaks ksys->spool.

Unpinning ksys->spool->detached_pinned first and then calling
kernel_umount_subpool() when ksys->spool && ksys->spool->mounted handles
both mounted and already-unmounted subpools.

Separately, kernel_umount_subpool() returns 0 when !spool->mounted, while
action_remove_subpool() returns -EINVAL for the same state.

> diff --git a/tools/testing/selftests/mm/hugetlb_accounting_model.h b/tool=
s/testing/selftests/mm/hugetlb_accounting_model.h
> index ce0be310af920..58bbdea76d014 100644
> --- a/tools/testing/selftests/mm/hugetlb_accounting_model.h
> +++ b/tools/testing/selftests/mm/hugetlb_accounting_model.h

[ ... ]

> @@ -319,6 +339,7 @@ static inline int action_destroy_resv_map(struct mode=
l_system_state *sys)
> =20
>  	subpool_return_availability(sys->h, spool,
>  				    unconsumed_resv + unpinned_alloc);
> +	maybe_free_subpool(sys, spool);
> =20
>  	return 0;
>  }

[Severity: Low]
Can maybe_free_subpool() ever do anything here, and should
action_create_resv_map() reject an unmounted subpool?

action_remove_subpool() returns -EBUSY whenever sys->rm is non-NULL, so
spool->mounted is always true in action_destroy_resv_map(), making this
maybe_free_subpool() call dead code.  Meanwhile, action_create_resv_map()
does not check sys->spool && !sys->spool->mounted, unlike
kernel_create_resv_map(), so it would allow creating a mapping on an
unmounted lingering subpool.

> diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools=
/testing/selftests/mm/hugetlb_accounting_test.c
> index aa05d2073ab19..5e5cf51ac4d75 100644
> --- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
> +++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
> @@ -812,4 +812,50 @@ TEST_F(accounting, shared_pin_outlives_file)
>  	ASSERT_KERNEL_MATCHES_MODEL();
>  }
> =20
> +/*
> + * Test pinned shared folio outliving close, unlink, and umount. Unmount=
ing
> + * immediately releases remaining subpool minimum reserves while the sub=
pool
> + * object stays alive until the final pinned folio is released.
> + */

[Severity: Low]
Does this comment contradict the behavior being tested?  The commit
message, maybe_free_subpool(), and the inline comment below all state
that unmounting defers releasing subpool minimum reserves until the final
pinned folio is freed.

[ ... ]

> +	/* Unmount defers releasing subpool reserves while a pin remains. */
> +	ASSERT_EQ(kernel_umount_subpool(&self->ksys), 0);
> +	ASSERT_EQ(action_remove_subpool(&self->sys), 0);
> +	ASSERT_KERNEL_MATCHES_MODEL();
> +
> +	/* Unpin releases the folio, subpool reserves, and final subpool ref. */
> +	ASSERT_EQ(kernel_unpin_detached_pages(&self->ksys, 1), 0);

[Severity: Medium]
Does shared_pin_outlives_umount trigger a kernel slab use-after-free and
double free on the min_zero fixture variant?

On min_zero (min_hpages =3D 0, max_hpages =3D -1), hugetlbfs_fill_super()
still allocates a struct hugepage_subpool with min_hpages =3D 0 and
max_hpages =3D -1, and __alloc_hugetlb_folio() stores that pointer on the
pinned folio.  When kernel_umount_subpool() calls umount(),
hugetlbfs_put_super() -> hugepage_put_subpool() drops spool->count to 0
and calls unlock_or_release_subpool() -> subpool_is_free():

mm/hugetlb.c:subpool_is_free() {
	if (spool->count)
		return false;
	if (spool->max_hpages !=3D -1)
		return spool->used_hpages =3D=3D 0;
	if (spool->min_hpages !=3D -1)
		return spool->rsv_hpages =3D=3D spool->min_hpages;

	return true;
}

Because rsv_hpages =3D=3D min_hpages (0 =3D=3D 0), subpool_is_free() return=
s true
and unlock_or_release_subpool() frees spool while the pinned folio still
holds a raw pointer to it.  When kernel_unpin_detached_pages() then drops
the final folio reference, free_huge_folio() calls
hugepage_subpool_put_pages(spool, 1), acquiring spin_lock_irqsave() on
freed slab memory and risking a second kfree(spool).

Should mm/hugetlb.c be fixed first, or should this test skip the min_zero
variant until subpool_is_free() handles it?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-hugetlb-ac=
counting-v1-0-643564f4f9c6@google.com?part=3D17

