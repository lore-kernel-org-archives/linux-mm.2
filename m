Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DE0AC606A6B8
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 21:20:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUzRQofG
Received: by kanga.kvack.org (Postfix)
	id E68CD6B00EF; Thu,  3 Dec 2026 16:20:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DF29D6B05B1; Thu,  3 Dec 2026 16:20:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CB9FF6B05B2; Thu,  3 Dec 2026 16:20:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9B12E6B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:20:57 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 2B9301C224F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:20:57 +0000 (UTC)
X-FDA: 85503941754.10.3DB4429
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 7976B80007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:20:55 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cUzRQofG;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796332855;
	b=dJryXNvqk9EPasl6QIYzvAN4ZDU0mXgesiIh7Af2WlsLmuQy2M9bBcjKW5hZjO6vdSCncJ
	5nPZMP0V7VLRUR5zY941uQdx9/yWFyvthotEpBI30qxOCfF6KY5uMdztkY8LUE7vHlHFeD
	Qgen1bzdpFai1dNZsCFgrpO/xMC3GRI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796332855;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iyNt9q2jgFAvv+ssxRpCSWB9Jils8OkCwSiXj6SozZ0=;
	b=CdZtQ4hqBo3wjRLQ9P0fKSLnmEPmmIfv79kTiG/oBqUtCwtRlKbRgyFqaO07SCoo17q4DK
	ModkJ0Pwdnjx8XEWUfhN5DwlPCDXo3eIIEo9Z+/ILHUyx0rqb1aaC9lBiypKtB8bhznL8E
	G9nygKz7UMp26SGbXg1O+Ftw8WbMtlw=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cUzRQofG;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7D18E42B72;
	Thu,  3 Dec 2026 21:20:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 970821F000CE;
	Thu,  3 Dec 2026 21:20:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796332854;
	bh=iyNt9q2jgFAvv+ssxRpCSWB9Jils8OkCwSiXj6SozZ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cUzRQofGIjQZALx3APMexvKalLCf+2Neq5tylYHE1p50mfLhmXvQ4pfAeh8BFqrvi
	 ZwjgFI/oMr7/57FVY/bK+hGLNGnBQBk2NGqgLKo1rYGSfSiHKMb+b5mUKNynRS0EEz
	 tfaddD2ADoLTGtkFSsU2lU9/3vFoQUM/SDdVq/EdBqaWGM3gngTbEW0OxrAOsoXPug
	 ceZkdFzGmjwUfMlipISYwKS6NMXg2BDD9DDpbHoTY78bsk8qSSJRj8jnlBWs48Vni/
	 b89T+W/MjR9bVym2QZ1VXl9P/+V6wu0Cv2ku6QmdXE6Gm6cYiYk7fhy63O1tcxJJSC
	 dY2/0gYkEWCNA==
Message-ID: <sashiko-outbox-248681@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 14/19] mm/madvise: adapt for LRU refs based
 operations for MGLRU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kairui Song" <kasong@tencent.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Muchun
 Song" <muchun.song@linux.dev>, "Qi Zheng" <qi.zheng@linux.dev>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Chris
 Li" <chrisl@kernel.org>, "Baoquan He" <baoquan.he@linux.dev>, "Nico Pache" <nico.pache@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "David
 Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Barry Song" <baohua@kernel.org>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Nhat Pham" <nphamcs@gmail.com>, "Youngjun
 Park" <youngjun.park@lge.com>, "Zi Yan" <ziy@nvidia.com>, "Gregory Price" <gourry@gourry.net>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Lance Yang" <lance.yang@linux.dev>, "Hugh
 Dickins" <hughd@google.com>, "SJ Park" <sj@kernel.org>, "David Rientjes" <rientjes@google.com>, "Yu
 Zhao" <yuzhao@google.com>, "Vernon Yang" <vernon2gm@gmail.com>, "Zicheng
 Wang" <wangzicheng@honor.com>, "Tal Zussman" <tz2294@columbia.edu>, "Kairui
 Song" <ryncsn@gmail.com>, "Xiang Liu" <liuxiang.277@bytedance.com>, "Ehab
 Ababneh" <ehab.ababneh@intel.com>, "Zhao Zhengzhuo" <zhaozhengzhuo@uniontech.com>, "Lian
 Wang" <lianux.mm@gmail.com>, "Joanne Koong" <joannelkoong@gmail.com>, "Kunwu
 Chan" <kunwu.chan@gmail.com>, "Hui Zhu" <hui.zhu@linux.dev>, "Maxim
 Muzafarov" <maxmuzaf@gmail.com>, "Tianyi Chen" <hi@tychen.cc>, "Aveline
 Noir" <jm5905938@gmail.com>, damon@lists.linux.dev, "Ridong Chen" <ridong.chen@linux.dev>, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261204-mglru-fg-v8-14-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-14-64f81c876c15@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 21:20:52 +0000
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 7976B80007
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: nzncancf45e3hhoi1zuamkq38ewif8pe
X-HE-Tag: 1796332855-769227
X-HE-Meta: U2FsdGVkX1+pXbvQD6dozxjFvBbir4hyUoEfHyQRjfY9WVN28Ipg5if0S6myG1Y4w5iocDUqkcL2YmD2mRRh8dPk1rnJE1jz+X9A+zCJEYIDH/b2wMQGyP1qiCw1Wy7MHH8sahzWHky4mSxLDInByU8bQuAU6LBiTTUJ1RXVgfodwAWbHFcmIRMz1JymJmWoY6rmGQ+6XTl13m8Zj2Bs+xrwqBAV5M6QH2vhkwXSg2yFp0mzDPCS3MwyWXqcZuZHblHELhpImBV0AnX+LdovIOHHV9hiTxlWL+deIlrPnKBTE/q9uBa7dNzXO0+5172F0qNTo7gxy5ErhII84xbtnMEe0yNTuaVRGsserZpYQ52SP+gyhgNPo6CTxy6B2+UkwGD6F28UPnKl7A5eYpYwNiCDDNQZg6uO3eh4nXOfFXzQHcrqa7yp7ZuN07IWX98TTG0g7R2Of6BOIvPVE21wD5vMDpgGGUpSEa0jCM8s421Qqgep0bUHds4+Hdr3oRrq3nL3LP6Z2JJJQubIbQ2RZ5SrrHNWYGprT4n7Iu+DovaewJDw3gJxPbKKwgALc8bmnEaviMNN/hbrf9QkinKSVJ3wDoLslZwASoE01fIUt/l/EWdfga0zRdPesguTyVS4/8w4/2KVIBXHo1qfbz2XW9cHbzm6TwwT4O/JDFkrqF+Km818+dE7CEaU711bhOedDWTDJQXC6zdH1rw9hH1wNWZNQgcZPGL4D2HZKCiJtLVJ1gO4wigOba+3BuewS2kKsHo9IAQgSxuaJkoELd4ol3Gmhszq3QpxE2aZkLiMcCjUA+M29xTM36ajoEEKBIzuQo4arlmP2rPxMS+j9LpAh9+fC/AKjMewB94EyUDaJqWgbwh8boQ9DZ+eqeEVFe5oHzrVtUJgw8w1HZ2Ym+fpERYWoqduQ/0+UATtjrOTqSbrFPSUA+fIZoniBwC3CFu9aJruA9Sz845/urLxJsB
 FBG+MiH7
 lhYqJsW1tLxTPGx0Bw/tORazOxJSieDfpkh4m5nfQHM4HgsWKgyWNHB9XLa6cE4Rnr4PlOuF2r4jG32/gcp1wwObQzNcX0/mXc0tNjzBxc/+b+zI0gc0Mk6klT2QJebvCiC3uB+XrgFhS2wOmhugHx5xOVIJGwT3cr3NlEwgLa9uZoVpPA6VflFiEnQ3ZB/og+KuvmLjy8qOlDWoeJAwNpxpLGfUWTa2KOGOyxnhug+lFXkjxpGABWMHbBdFEeAAPlquA4oRdbQLjc/5gY68/noWQ/wWyJ2AJgT1K3GYInGEc+aN5STssY8WPGiFnAc9aIGSqaHuN3Bp/4nbzccbNceGC8XjBxZaxSPXcnwYrC5p/3Rchv6brN984IE2zauqflax8V43VcUg8NAa9Csj9Tsbx9ku4tUindG4pfFANprlSm87EKjedbJscNF7aOKUhr4O8Ja91X4mKmvpyhHdRU6I/5R5222I8eJ1Hls9YDv9Z1oXqpJaaB1j45EBgaocZTX5sUBZFqL7Z8p8CRkMVR7mbBIj2FhUuLpKqaOcHP8UV/ZnSjyeJSuoXo0fZ4vQSpjfxHjKDDca5trWWGH/mIWaVcigSN080L8By+CLs69zwdDWRGfn3s7HwI5xPELjDE70vYknDNTJjNVEP2J3jG7LjCDvkf9Rp31zvskhAqG4o8RlZVnw/0Q0xmMm1sQ97P0k4Qa7P/dU9viVY5Srblbi7wOh/sB9N+OmhlnJko4qoZoLypwdVED6dpCbV6NbuWrWoVkuhlV6asWashb/vfl6UfxynxDyNmf4ZOv6oRBM966T8SEMJjxJnXZgBp2pdkrGDrf6rqQ5aGIFpO38btVmTWR0vN/K2mcjVpRN15RT3w0z7kas4E6dDHa6SqeJtfRnqOkxW2aaBxXX0NZkNkIWfLbVC9M6YJVTU2GVvO1Nbf0Kjc9ctBTBmmEssaBGgFs/9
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
- [Low] mm/madvise: open-coded LRU and MGLRU ref manipulation in
  mm/madvise.c
--

commit fc7c744a30464213e9e1a5e43f610a1bb8e8a4d7
Author: Kairui Song <kasong@tencent.com>

mm/madvise: adapt for LRU refs based operations for MGLRU

This commit adds madvise_cold_prep_folio() and madvise_pageout_prep_folio()
to update folio young, workingset, and LRU reference state for both the
active/inactive LRU and MGLRU during MADV_COLD and MADV_PAGEOUT.

> diff --git a/mm/madvise.c b/mm/madvise.c
> index 227f1c759668c..28ffaf921e9f0 100644
> --- a/mm/madvise.c
> +++ b/mm/madvise.c
> @@ -368,6 +368,38 @@ static inline int madvise_folio_pte_batch(unsigned l=
ong addr, unsigned long end,
>  				     FPB_MERGE_YOUNG_DIRTY);
>  }
> =20
> +static void madvise_cold_prep_folio(struct folio *folio)
> +{
> +	/*
> +	 * For the active/inactive LRU, a folio demoted out of the active
> +	 * list should have PG_workingset so its refault is still accounted
> +	 * as a workingset refault, and the referenced bit always needs to
> +	 * be cleared even for inactive folios. For MGLRU, MADV_COLD clears
> +	 * refs in folio_deactivate(); MADV_PAGEOUT handles refs after isolatio=
n.
> +	 */
> +	if (!lru_gen_enabled()) {
> +		folio_clear_lru_refs(folio);
> +		if (folio_test_active(folio))
> +			folio_set_workingset(folio);
> +	} else {
> +		folio_test_clear_young(folio);
> +	}
> +}
> +
> +static void madvise_pageout_prep_folio(struct folio *folio)
> +{
> +	unsigned int refs =3D folio_lru_refs(folio);
> +
> +	/*
> +	 * For MGLRU, clear refs below LRU_REFS_WORKINGSET and cap
> +	 * the rest at it: MADV suggests the folio is cold, so the eviction sha=
dow
> +	 * should not record its hotness in the high tier counters, but
> +	 * the workingset classification is preserved for PSI.
> +	 */
> +	if (lru_gen_enabled())
> +		folio_set_lru_refs(folio, refs >=3D LRU_REFS_WORKINGSET ? LRU_REFS_WOR=
KINGSET : 0);
> +}

[Severity: Low]
As reported by David Hildenbrand (Arm) on v6 [1], can the LRU and MGLRU
reference, workingset, and young state updates in
madvise_cold_prep_folio() and madvise_pageout_prep_folio() be moved into
folio or reclaim helpers?

Branching on lru_gen_enabled() and manipulating folio_lru_refs(),
folio_set_lru_refs(), and LRU_REFS_WORKINGSET directly couples
mm/madvise.c to MGLRU internals that otherwise stay inside LRU and
reclaim code.

[1] https://lore.kernel.org/r/fe08f69a-0e62-4e4c-b87f-d4f3f9fb2a0b@kernel.o=
rg

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-mglru-fg-v=
8-0-64f81c876c15@tencent.com?part=3D14

