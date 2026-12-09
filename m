Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02134606A692
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 20:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uoaz3wtt
Received: by kanga.kvack.org (Postfix)
	id E88D96B05B2; Wed,  9 Dec 2026 15:34:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E61136B05B4; Wed,  9 Dec 2026 15:34:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D9D946B05B5; Wed,  9 Dec 2026 15:34:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AA6E16B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:34:40 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 029B91602F6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:34:38 +0000 (UTC)
X-FDA: 85525597878.30.417BC1F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 2CC58140013
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:34:37 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Uoaz3wtt;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796848477;
	b=uo7tDmPvTTuSPSq9Y1Aspq5adfJ0Bxg1fJvJkQ8mskX0bn1OcOeeT/sczD547ocNBtRY3r
	71d7DwcXv5bRoNIiNJQEI9O1LJiWq0zybE1aBDRRDSt7UH2PdiBJkLW7gmZaQtrTQ73mwf
	yI7x/yTRSeqpw0cquHJOcS9JVzrfusE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796848477;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FIUbfg3vpG+dDDjEy4i06tmHkhdcKBsIJjYGOQFUzSk=;
	b=yheC6YA9ghCh/3Sjdj2MWYACuHKr2WEY+xK8I7vC50rnF84o0/TEfSyxZeaHMzAz5jog5l
	eqaBvCmqnkXaCvfixFy/Wm6Dg3sxqlrlLfqMV3YkY6VdJ9W/ynK8+X7oSYP5T1QYT5qtw1
	lZJAPmtUfBuz/O4M0Vc5ooXEKGUzW6I=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Uoaz3wtt;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5C72D456FC;
	Wed,  9 Dec 2026 20:34:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8911F1F00936;
	Wed,  9 Dec 2026 20:34:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796848476;
	bh=FIUbfg3vpG+dDDjEy4i06tmHkhdcKBsIJjYGOQFUzSk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Uoaz3wttj9tVRPS39WY+v2SzGXWFcPbzBj2GSednvEIZUdeHZ7x6dbDnJiCAX/7of
	 HJZyCIJrKFvdUDuQZEM7Rax8ach12sIiwOT9/aFzNYSuTrqgTZU7mlM4iNIV5ze9+E
	 SLXYm5clO86eiDPTcmFtaU3xoVYduaZ4nHaMs9EyKzVe0PWq/YIyMgEgXxrHvGMSyp
	 Z9yWs4ZVBaK8lY5wyPN3nDHGNFLwHr/QBmCWXoeFrPj4kSdQZIPt/1tX9OvXHtfbRZ
	 akuCvwxTg1Afq39xlSmdoKrGOtqdp6/K05L25nw6uH0cdbCAoApDYsf3GFytCUlX6f
	 FYGQ67jF1xkGA==
Message-ID: <sashiko-outbox-259614@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] mm: free swap cache that migration or a split
 leaves unmapped
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shakeel Butt" <shakeel.butt@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "David Hildenbrand" <david@kernel.org>
Cc: "Michal Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Muchun
 Song" <muchun.song@linux.dev>, "Qi Zheng" <qi.zheng@linux.dev>, "Zi Yan" <ziy@nvidia.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Kairui
 Song" <kasong@tencent.com>, "Nhat Pham" <nphamcs@gmail.com>, "Usama Arif" <usama.arif@linux.dev>, "Hugh
 Dickins" <hughd@google.com>, "Meta kernel team" <kernel-team@meta.com>, linux-mm@kvack.org
In-Reply-To: <20261209193504.737094-3-shakeel.butt@linux.dev>
References: <20261209193504.737094-1-shakeel.butt@linux.dev>
 <20261209193504.737094-3-shakeel.butt@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 20:34:35 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 2CC58140013
X-Rspam-User:
X-Stat-Signature: b3rqp4gx8jobs3kjgnqtmcsb7rnjq9ug
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796848477-836068
X-HE-Meta: U2FsdGVkX1+LRsOslRfBNzvuMKDjqqkRDKu+7HhuocHMWKYGiE9xGxw1E6XY2jXxEnrQjWZ69KZMky7OMdIktm2Yl4NxGYAeISb0sVaarH9IF3bpZoliTkVRD+eidugYy4Q6O0/Q37EzSWWlnEPkfUVm/t5nE24wR/DtEBT4US4one4c1xhRctUm0TAVlIuD52S9gSqu2qv6bBBMlwGiWvDH4IW95Ef4IfxC8ds76nWP5H7UBUtfnZ6v619G7vJDi7s6HJ7htdzk4x9voWe6Q2w3B64OxjNQFC/upVdsOWlI5/Cme/QeqCe5ovQriXlRtbuAgKvlu36kvx/JrhwIRt6dbIIaXOkLVxj8uy6Z2RLthNN39KEbKA7cqhSvuRXc+0SWsqK4PwRHrkSmhZOt3/XiCm70yVKtT41zI2Q0G7YM8bBueJ8jrn62cbowZYFakeFLven5kbXjdMH5JQ+n5yln8agMTrbAKnUX+b3QZMPlsfQJyTg4BfgqBDGrElnBbWF6aYV9CnsjDRCPkipJQFtICNV2qDq8gETNnOujMtYw/E/FFPpQVD71EH8Iu69IiDMivCtPLmgCklGBysvWqVrJ7TuWMm2gHyC3zos9alQq9Q/lVVVxdDb0ZGpWFKehgVGoH40DMZYyIKRkjV+tXPd0qaCV7Sjura2pqM6Zk18O15NskpbJGSh75DN77Bs2neGnUFjYuX9uokMGV/oUXTZT4hqfEoS3d4k68m32ZP0dRFmuq/v8oqDGs+jbicclv164BFy9aiuV60fih7bhPI9NJRrOfXBAbSBOpfGVwR+DF4c88rfFWVCMiVzc+ZaQZWs7vN82UL7sH90a9Sk+5gMh59FndQpz6YUTAh39DTyaY9jGfpThpy1jZOnuCDakLsdix2o2j38BVu6YEUac/yCXDlTCYOsPeugx9qy76Vhbv5GawZqETFdSgdUj1o4ciIMB0GHmZmOYXpwwflk
 hMGtErFF
 HDSCbnI19XEVBymOPd3ufGgxFn8HT5Oz8tcfQd/LYZ/QxtrF30iuVGG4DOkXk76cX3USJDBbGNc4lL4ZSqTVo2u47VAhFMi/q4TVmNVVqQMOK5tzG6xBT7Q/PRLDH5wGV9/iZKHvktiQinVUm7egsMOOl6pICgFG5AR5c4tQcaUeHKF03PlxLGTwREaVq/dbMm5v4z6GwoWFolRn3fxuz8i8nLj7RUxTrwlJVnuFr/SDamn7cYDQlcLowkhxd1vdR0CFwxcUubg8N9ufbIkZcvfeS4DBnfmxvEu7xXWyf4UqsgY24v5QlLrb3NTSm/f/Mn30JEAXpj4LnYn3vvIidJDfN8pdKeO978UAZyI3x69PX18sFm6u4AIeO6y4Oy60sdiRgUbWUTCUfHdVAzZcOoiV1UgW0tZ9zCDT14Nym+RyEmr+Na3HhnlKUmevEu1ID7AWke2cN3SOcJMmpqbl/L9hwd4QGc60Swy9+oNNzGeOGkKu7V0g62GUtXEJ0aMbmWfU9HKutyZY9DeZmIzLUItqdfsqpA8dmMNCz2EKUjys4xeaZeSGAv/vG2tBv3mpiKj1+aD5t+IhnvhOtnnIxwQq6H2PhB1icn2jSqEVAuiGGEtfzeOLKoLRWGbSY7dxK/vXS6LusoYF97p3RbtcrZwz+1fOEheLi7QF6Od4nyMxbEuFmfG8rsr5Ix3oIdlIf1YZSVw5PZUpW5nIo20V/nU8aU+SS33Um9yTRPI2le1yuLKSY0E/kYxWbZA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: swapcache freed under anon_vma_lock_write() and twice on
  THP split
--

commit eaeef93345b77adfaa35bca28de9de176725ee87
Author: Shakeel Butt <shakeel.butt@linux.dev>

mm: free swap cache that migration or a split leaves unmapped

This commit calls folio_free_orphan_swap() at the end of
remove_migration_ptes() and in __folio_split() to free swap cache entries
for unmapped folios whose swap slots have no remaining references.

[ ... ]

> diff --git a/mm/migrate.c b/mm/migrate.c
> index d033f149d6969..997e86748ce42 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c
> @@ -494,6 +494,15 @@ void remove_migration_ptes(struct folio *src, struct=
 folio *dst,
>  		rmap_walk_locked(dst, &rwc);
>  	else
>  		rmap_walk(dst, &rwc);
> +
> +	/*
> +	 * If the process exited while the folio was unmapped for migration
> +	 * or a split, no PTE points to it now: zapping a migration entry
> +	 * neither drops a swap count nor calls free_swap_cache(). Every
> +	 * caller holds the folio lock, and the folio is not under writeback,
> +	 * so this normally frees the swap right away.
> +	 */
> +	folio_free_orphan_swap(dst);
>  }
> =20
>  /*

[Severity: Medium]
Does calling folio_free_orphan_swap() unconditionally here pull swapcache
freeing under anon_vma_lock_write() during THP splits?

When splitting a mapped anonymous THP in the swap cache (such as a partially
mapped THP in deferred_split_scan()), __folio_freeze_split_anon() holds
anon_vma_lock_write() across remap_anon_folio(), which calls
remove_migration_ptes() with TTU_RMAP_LOCKED for each after-split folio.

For a PMD-sized THP split into order-0 folios, up to 512 unmapped sub-folios
now run swap_cache_del_folio() (taking swap_cluster_lock(), uncharging swap
memcg, and freeing swap slots) under the root anon_vma write lock, stalling
concurrent fork(), munmap(), and rmap walks on that anon_vma hierarchy.

Immediately after anon_vma_unlock_write(), __folio_split() loops over all
after-split folios and calls folio_free_orphan_swap() a second time.  On
successful splits the first call is redundant, and unmapped sub-folios that
still have swap references pay for duplicate swap-table lookups.

Skipping folio_free_orphan_swap() in remove_migration_ptes() when
TTU_RMAP_LOCKED is set (and handling an unsplit folio after
anon_vma_unlock_write() on failed splits) avoids both the extended write-lo=
ck
hold time and the duplicate pass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209193504.7370=
94-1-shakeel.butt@linux.dev?part=3D2

