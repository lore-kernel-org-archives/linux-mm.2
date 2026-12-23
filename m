Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C198F606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 23:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfFdvMOX
Received: by kanga.kvack.org (Postfix)
	id D97116B05B0; Wed, 23 Dec 2026 18:17:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D47616B05B2; Wed, 23 Dec 2026 18:17:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C5CA86B05B3; Wed, 23 Dec 2026 18:17:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9A70D6B05B0
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 18:17:56 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 13A081C43D1
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 23:17:56 +0000 (UTC)
X-FDA: 85576812552.18.017E171
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 433401C0013
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 23:17:54 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hfFdvMOX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798067874;
	b=g21zuegZKTOpI//uZZtXqeTew5pQEz0hNQQalTidRXEkTesE78krFm/b1Gs3Je+BartCbw
	NWjPHia47PmzDOlKog1tRlIu7Jw0ZnYhc/+PDDHtAygQgw7v39EOOHNWGtMKSd8TAt5ORa
	D4sfbWn3+N+X4z+TxctS3nvynBWIbjM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798067874;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CIEJmcz6cEGCqAlEzgZ16/bf852JUEhutDu2o5dkou8=;
	b=zHK339ygTKsErUVyEAXEVtgeIfCu9hy5iGsvRwfYwDU4gdlgxrR0q1MT7+EvmsXK1df8gT
	PUjHcm4usgbJpAB00XCABwTo1ykzK03Muqdak1ilmOC9YAfRBk3LT4lqcIOoDcILmbipqF
	WqO59oSxkUC8NvAYV2VxXP8y40kUHJE=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hfFdvMOX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C9CC8605CA;
	Wed, 23 Dec 2026 23:17:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23DF21F000D9;
	Wed, 23 Dec 2026 23:17:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067873;
	bh=CIEJmcz6cEGCqAlEzgZ16/bf852JUEhutDu2o5dkou8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hfFdvMOXtPQPhFBMm7qC2TctOF8pCizp1wChz5dwSsP6vLOlptxpADEcd/8U1g3C6
	 5oljy7IRCc9cOmzs+Ky5RyIhvgOEhN4C56o4sWg6gf07cUfEPqb9Pd6fnUVgRKovTV
	 yBkmaghX9eitficdDis5bUTyxOLQT+16Q43CeCyJSzpqpH/iJbjBM6TP3gjViOD2aa
	 twAhDBlXlCUlfHSsgB6wMPYP2lYlOGYYlN6zKcH7aIk9geH6+o3gMVKd1/1vj5XBC1
	 fmv8ZcZfns78OkqonkcgiGmzVtbWkB84rL5HUcItFD/TBazHOLD/LBNEdcp4209YYH
	 GaC6Fi0JKBjGA==
Message-ID: <sashiko-outbox-286646@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] fs/proc/task_mmu: skip non-CoW VM_PFNMAP VMAs in
 smaps
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q29saW4gU2Now6RmZXI=?= <colinwsnm@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Lorenzo Stoakes" <ljs@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Pedro
 Falcato" <pfalcato@suse.de>, "David Hildenbrand" <david@kernel.org>, linux-mm@kvack.org
In-Reply-To: <20261222231710.319374-2-colinwsnm@gmail.com>
References: <20261222231710.319374-1-colinwsnm@gmail.com>
 <20261222231710.319374-2-colinwsnm@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 23:17:52 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 433401C0013
X-Stat-Signature: 5m1p8hgr6enwb8cojxeknt7qnbh5cxhw
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798067874-949575
X-HE-Meta: U2FsdGVkX19OTrR+jJpTu19M1ueilDyYheySk2oS5ng3ZqHHoAtqhND7S9MRKNgDpgjV/pG1CvBGksf1UD3Dg/ZJtq2zE7/dpfyYDTDj9cyrsJKPdQdZE5+e50RrPMJfjLcNTAbNRCpK/ni190HZ+XJZK/Ur1cUeK0YA093fMhamrBGKtZJs15S8uGZqUQOnAt5WGn1BsUltwezcaHg4xMQgLhj3Ylabca/Kz0k3FLbT6gfQthsh1LCRBfLrr4yutD0+QxKdQRLYTEXxPyn9V/i210g6LGbX4epA0XMmvgRJY1+eycfeh4amajfqYejz0ljqELvq56D94MCEUIFU/FsRjDJCPWCmVp4Td4U4/xzi2hGZvc+pWkggs8itcJE+lIYA2dMS1XbkG7Su9T4/AymT8d1WD2UCMEvg9+3CEd5XeSpf4PHOLNn4Hu7bxcaqTEJyQpPEIm0nudTcgrGjPb1jbe75KWLv8keD2n1qXfMxD69H+gffRB2gMvAT8wXRQ0Zy88UYYZb97hl6tkfolt+Kfo8Y54P2OJP1XwtpENaJGgKzjC5XKGeZlaGoNX+ho7GYqIf//u/dh4i2d1I7poxd/5wMyoBjrNVsNDdwbOyGNw22nHufYnZSCWInFLAviwATmHzjl/uXjBy0EPiZJ1IniZSbOpwLFyixVAqF6fG6SgMrD+r9nXO5tlForF/HvHUhIqWyG4j1Rvwg03Gw6IuKFW+8OsRk3pu1Jyc0yOjUD9xw/feHtHCC5ayhb9vLH5LRf15Xd5RBT2aUp1C33UQymGwb4AWoZjwEGoFiNOOPb8an6DaDe0g9ssASm4uMj0cWtTpzlC8QqyV8FfJKef8e4T9elZvbwFdGMGyqFZyx71utId/0UBTOP/9MiPjlh14WtNxq6bayCbVlkjCyDQBZRfY8plCyylWL0Wl3zwliEbbs4+SVFrzUrO+T8p/GMobjNERvz+PefyU3e8U
 WRdYHY/T
 pq9brmsvSxDrEdxKkeBTkajuBu3n/8orrAvEeGTBkvM7CuWJn1Kba9/EVAYbeBo7zQHpOGfIM14hhtHhWRTmcP+RwCBZd2SCEy4GxiUjEg1nTctrHwoYEZj+NMtRXbPcRUdbe9UcAg7B0bSWDElPrLgW4urqXjIFeXDTVLA4ugc8suWUfV+O/VPBJlXQ0wd9ug1GYXeGovkEWXaTKl7Kxt5g4bitXmqnfSCB/9VS7AxJFV60ZeZYCpNdZgGyEQuf56fNN4ZFMea5d+PDaj2tGUwK2XO4BpM1UE4lpjFsWMMv1xIHaTb7Oh4oMzpcAF93cccBiaPnqK5+l5D/LmPyKXZM4TZGSJGG5Cf7DwNPrJWJ3tfVvSn25A++xCipUiqX9lDW+95O5jsbeW2X2SbaHmEub42XXOJZVcrVPwZq6pNvBE1pOlxO4qmGcYEoaT5QmEZ/hxOeIRxQESricRE6uomCGZP6BzbZ52DTUgPSbvrG+1KykMZ/ndSRsmOGfkb/5SKP/za3NjMcTbZ8viDIGBgI5jGJvgJk03mSIg8/YvWwI2bSncrod021kC3VrvqdZhVyITqyn3/7OC41X/7Xm8bYqP/QQ3lz0euJCr7p8PEt+c6w0avN6u5okT/yXsYNuswB7opUBJiP8iEiuQ2KzNMYyb0xOKvbavGy8gkWNpmFNgKkdoh4JbmSKgAAK2rs8q/hFOaUXXPHA6E4XAIy3+hgUXSqqZ6t48cewqoREhIpe3mShMb8D6vJCnpnhMY5E/cvWl4cpd0CVAERbmpNSzuy4YloH9yVzu8utZHvABkrlt9UG0aD0wbXLtQaHURQx6P49
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] fs/proc: unbounded RCU section without cond_resched() in
  show_smaps_rollup()
--

commit e6ede51f78f2f20c173d6a3a970bd7a5fd991049
Author: Colin Sch=C3=A4fer <colinwsnm@gmail.com>

fs/proc/task_mmu: skip non-CoW VM_PFNMAP VMAs in smaps

This commit adds smap_should_skip_pfnmap_vma() and returns early from
smap_gather_stats_range() before drop_rcu() for non-CoW VM_PFNMAP VMAs
without VM_MIXEDMAP or vm_ops->find_normal_page().

> diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
> index 1a3e04c4fd78b..876fddc7afcc3 100644
> --- a/fs/proc/task_mmu.c
> +++ b/fs/proc/task_mmu.c

[ ... ]

> @@ -1295,6 +1310,15 @@ static void smap_gather_stats_range(struct proc_ma=
ps_private *priv,
>  	if (vma =3D=3D get_gate_vma(priv->lock_ctx.mm))
>  		return;
> =20
> +	/*
> +	 * Non-CoW VM_PFNMAP mappings without find_normal_page() are treated by
> +	 * core mm as special PFN mappings with no normal struct pages, swap
> +	 * entries, or hugetlb folios; skip walking their page tables (e.g.,
> +	 * large GPU/DRI VRAM mappings) and avoid dropping RCU for them.
> +	 */
> +	if (smap_should_skip_pfnmap_vma(vma))
> +		return;
> +
>  	/* Might sleep. Drop RCU read lock but keep the VMA locked. */
>  	drop_rcu(priv);

[Severity: Medium]
Can returning before drop_rcu() here create an unbounded RCU read-side
critical section without preemption points in show_smaps_rollup()?

Unlike show_smap(), which drops RCU in m_stop() as the seq_file buffer
fills, show_smaps_rollup() takes rcu_read_lock() once and loops over
every VMA.  On the uncontended fast path, proc_get_vma() ->
lock_next_vma() moves to the next VMA without dropping RCU or rescheduling.

Previously, smap_gather_stats_range() dropped RCU and hit cond_resched()
in smaps_pte_range().  With this regression, reading /proc/self/smaps_rollup
on a process with many consecutive VM_PFNMAP VMAs (up to vm.max_map_count)
can delay RCU grace periods and trigger scheduling latency or RCU stalls.

Checking need_resched() on the skipped path (or periodically dropping RCU
and calling cond_resched() in show_smaps_rollup()) would avoid this
without hurting the fast path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222231710.3193=
74-1-colinwsnm@gmail.com?part=3D1

