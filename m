Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65CA9606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 19:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GWJbQ/B3
Received: by kanga.kvack.org (Postfix)
	id 84FCC6B05B2; Sat, 12 Dec 2026 14:46:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 825EA6B05B3; Sat, 12 Dec 2026 14:46:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6EDDB6B05B4; Sat, 12 Dec 2026 14:46:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 31E716B05B2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 14:46:10 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9E42080D25
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 19:46:09 +0000 (UTC)
X-FDA: 85536362058.28.3AAAFA9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 04F3E40015
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 19:46:07 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="GWJbQ/B3";
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797104768;
	b=XTXrG95K7R3UoWpbKFBYoSiI5ll9UAJoaEjwUHEvNKmMNxFrmBy0RHPUUmczumz7tUb5M6
	YvfzJt35/r4xCEEeqzZ+jxv4geSavscX7bk82PuCGTqszzn7ChJfCN2GFlKbCFqO+wyvDm
	qh8QUX8mB3lSINpqnoosVjE9dMtBWAM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797104768;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZzROa7evcW4f3vdAgQVu3wiClWL5QoGONh7b0RjOcDo=;
	b=pxVFfZQWlQkDLDmrqaFGz/V+Sjc1xrv1w5HzYZOZjAUeZjzzNC5Vv64Z/V+81e5l3SQZLY
	vWMKmNVvCYa7xqCKInq+jXKyu48/pQ6klUmABgYtOj6ZD4xux73Hrxwo3MVT88KkhKXUq9
	enipAjqrSx6cHAJCQ5f/7RZ/wXMhibs=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="GWJbQ/B3";
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9ACCA60E26;
	Sat, 12 Dec 2026 19:46:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F7751F00936;
	Sat, 12 Dec 2026 19:46:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797104767;
	bh=ZzROa7evcW4f3vdAgQVu3wiClWL5QoGONh7b0RjOcDo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GWJbQ/B3tuyzMve7stzaoJkpf5o+KFuJfsCB9GzRbOScg7eVTkqcgN+LVcS76Q5g7
	 HQfnz0Df2+pIOKM10l2SZxTziokohzkrYYXN+I9JvfX8VMjYslia7dOtHtEYld9Gr2
	 Pxw2Ysb08jlOZ+eiYHGpMPHizLX75vB+dDr8JFVlvi+4Lho8l5xiJwvWsOEshmzoAK
	 RuoD04QNbaBmF4W1NaY4MP5D5vOyxv6fv0zWIKAcL6SLzDPkVXTjToSHmBVgKvLBSa
	 AKaVfGQUX1X3ROnBKGB5gdf6IGzLOPU1noCrKf2a9yTLVwEQYJaUe9tR21MBeHb+Wi
	 WTp6Zm01ygVqw==
Message-ID: <sashiko-outbox-265977@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] mm: Zero tags along data on anon PMD THP alloc
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UGllcnJlLUNsw6ltZW50IFRvc2k=?= <ptosi@google.com>, "David
 Hildenbrand" <david@kernel.org>, "Zi Yan" <ziy@nvidia.com>, "Hugh Dickins" <hughd@google.com>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Ryan Roberts" <ryan.roberts@arm.com>
Cc: "Will Deacon" <will@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Nico
 Pache" <nico.pache@linux.dev>, "Dev Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance
 Yang" <lance.yang@linux.dev>, "Usama Arif" <usama.arif@linux.dev>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Lorenzo Stoakes" <ljs@kernel.org>, "Matthew
 Wilcox" <willy@infradead.org>, "Michael S. Tsirkin" <mst@redhat.com>, Samridh <samridh@modal.com>, linux-mm@kvack.org
In-Reply-To: <20261211-mm-zero-thp-tags-with-data-v1-4-7503207c0d31@google.com>
References: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
 <20261211-mm-zero-thp-tags-with-data-v1-4-7503207c0d31@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 19:46:05 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 04F3E40015
X-Stat-Signature: d6qbtmemjcfio1ck1ez4iwgu3qdpoit6
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797104767-279603
X-HE-Meta: U2FsdGVkX1/LUwEDfpZJ7vHuVjg0Ud1T6lQNrwOUZZfjS9fdukJ3nteGUO01ZUFVC1xH3ZX6nQWEfXH0ybLwCP3CS+9IME+BUXeJdmYvmrTBkRlc0ZpniNhvcxMOppMcT0tGlIKJSxiiD/1GDmcLlfFYT/cSyOALgCh7RYTQQTJ8pTYzgfcvAcKg7vCHjtinqqFxzpQvlLpgRmvm+c4UFCetEh4x9VTFq9qsVDaHru/Rx5o7m29nREX4BBliI1TIUNGqfeJUqBQ5Zoon3Z5r4QESLbxHaodIHfxC1j8anZ5MCF8N9j4uZEU1Gyw6do4expXuaaNHIZhHZkGbhyx0Y4IK3JsnGUKBUKgQ2XxJ+YDcHWCN1WflYF/eAyAHLCi79c26gwNZx6IsX40KsnGzi4LpA5ITp07Qym0tmeZ7gtVQ3Tx/a24MFqXsIEKRXFZT+UfTNnBgr17uEaJ3jt4tl5xBtohf0kFIj9+41YcA6ibbiI16Sm5pcNY51SjTou0WevLEEKgnrrmpMUue2TTmqX1h9bxQ4Mm3mVmojhfmITnXNfvjlHtwa6cw8LL2zW0OvIHg4ltO6zgwyKjDiWeb3G1zisH5yhbjgFoC964BfkerUipWik1nOtDo68fSVtTA+iE6aAi3ekabQCN2el4a5CyNtZNMogf9GYP46enAdzKNpd99awCr5oSq8Jkv6S3A6/slZnMKyi5oCRRzFuRzBbrbOMCjJFxzqReTDN6vhaXg+xYAflttRxGj0CTfsqeupjXR5ujTyX9u/doU0VvP5GJjgEYTUY8cQbhcYRUElU7up1ui7Cv8BPcX769jTdYL3pXOzXG8CE6/S2zySRbfvLC6kWFmcVpC3TUrG7TaAahLPR8JBVwW1kK4qRnuOMu6DwfuiGgvPLsH0DyGpVX0MmZTyBsACmOCmsjT7RhJhqm99P2+gYAdXR9lfHLeTggnhosGpSZYXcEIrs5/Adp
 a3a2wo5Z
 +Oncg8tMhxngUHydfhHPoAebGmjOZSI7Yo59nm+HeIGOOb2KjJsz1Q+kSiZ8Ptd8wMDxlNrMk2zcFOtL8ieJlf03lCtPPE+oidNGdPmAIX9mrUiMBYLZbZDhXOjyDflFQj/xT5CQMyAKciG4YiSCxb8F0/18flqJNIVaX4HEUL6I5X90RbG9/ZwaCVUsVQCMZs8+ghW6n/xjr8iWlbeex7UW+dMdKB9Y7qpuP46L6+Gnw1zybUJuyieTRYpoS2Da/dkRyQee3MVS3mnH9is+VNk1Xto/WvFSPE2lWfVVYTJZTQbiC7Uptlv7Pj7OcSMRzCHkTr068MlIQEg8QaDxy53ZfaUvg0Hi2MEt6p41+XpyLJOMrwfPiC2D7NgGxt197hN4BFkKQFaJactKMyT5TBU7MdC80oP+wGBo0Ksv18gQzUnSvck1EXFZTrzX9JcRppGgBD/Z5t0ptkv1c+e8ev42mVzqVDpNXX74aEPTObKdSePWinedEi0YGig4oGaz85p1QHk3nS7N2DVdi9Q6HR4zUds9163u/eLzgbPi49nvHDMggV9RyWEcnxrKjh+fTZc/uXCiqfX/vU5gzGFW1ImJDyWZRuUu5xZhxWJPjvgmB+nq0qCwgsZ4cZPFFq8CiBFcG/D3cEegOTchkKFQu/QJg/wCRJmRAljla7O5XFBUtcYhduCJmSnhIEpaY9BKxAGAlp77Cr8gE1liiGW68U4XUVl8GSYHQ3LcM1pi2sHVn4rdmYTaVH+ln3LOqRgrWKJCN7uvyJ6KTg50=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: missing cond_resched() in tag_clear_highpages() for
  PROT_MTE PMD THPs
- [Medium] mm: wasted PMD zeroing before mem_cgroup_charge() fallback on
  PROT_MTE
--

commit 183c08f198a3ec3bcb66c6bf6809cb91a78dbc6d
Author: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>

mm: Zero tags along data on anon PMD THP alloc

This commit sets __GFP_ZERO | __GFP_ZEROTAGS in vma_alloc_anon_folio_pmd()
when vma_can_zero_tags() is true, so PROT_MTE PMD THPs have their data and
tags zeroed together during allocation instead of in separate passes.

> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index 5d3abfbbaa276..78a65e5fc4850 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -1352,6 +1352,9 @@ static struct folio *vma_alloc_anon_folio_pmd(struc=
t vm_area_struct *vma,
>  	const int order =3D HPAGE_PMD_ORDER;
>  	struct folio *folio;
> =20
> +	if (vma_can_zero_tags(vma))
> +		gfp |=3D __GFP_ZERO | __GFP_ZEROTAGS;
> +
>  	folio =3D vma_alloc_folio(gfp, order, vma, addr & HPAGE_PMD_MASK);

[Severity: Medium]
Can shifting PMD zeroing into vma_alloc_folio() cause scheduling latency
regressions on non-preemptible arm64 kernels?

Previously, folio_zero_user() -> clear_contig_highpages() called
cond_resched() before each page when !IS_ENABLED(CONFIG_PREEMPTION).
With __GFP_ZERO | __GFP_ZEROTAGS set, post_alloc_hook() ->
tag_clear_highpages() zeroes all 1 << HPAGE_PMD_ORDER pages and tags in a
single loop without yielding.

On 16K (32 MiB PMD) or 64K (512 MiB PMD) arm64 kernels without
CONFIG_PREEMPTION, zeroing the entire folio without cond_resched()
monopolizes the CPU for milliseconds on every PROT_MTE PMD fault.

[Severity: Medium]
Does zeroing the folio inside vma_alloc_folio() waste a full PMD of
memory writes whenever mem_cgroup_charge() fails?

Previously, folio_zero_user() ran only after mem_cgroup_charge() and
folio_memcg_alloc_deferred() succeeded.  Now tag_clear_highpages() zeroes
the entire PMD folio's data and tags before charging is attempted, and
folio_put() immediately discards it on failure.

When a cgroup has less than HPAGE_PMD_SIZE of headroom under memory.max,
every PROT_MTE PMD fault burns full-PMD write bandwidth and cache
capacity on a discarded folio, and fallback into alloc_anon_folio()
repeats this across smaller mTHP orders that also fail charging.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-mm-zero-th=
p-tags-with-data-v1-0-7503207c0d31@google.com?part=3D4

