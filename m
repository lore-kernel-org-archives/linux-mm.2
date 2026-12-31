Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 881DA606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 12:40:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFEUlLGr
Received: by kanga.kvack.org (Postfix)
	id 2A00A6B05B2; Thu, 31 Dec 2026 07:40:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 249BB6B05B3; Thu, 31 Dec 2026 07:40:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 15FC06B05B4; Thu, 31 Dec 2026 07:40:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id ECDAD6B05B2
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 07:40:00 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id CAD8412026E
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 12:39:59 +0000 (UTC)
X-FDA: 85604235318.30.9DC6AAC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 21347A0004
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 12:39:57 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MFEUlLGr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798720798;
	b=Qbo3l3VklSSJHOfBSWlJbjJzaWT/Q8On4UVgCy1nimssJovatLxMlxrsjbB78NimMSA1HD
	IURg/ECFrj1PKR1z2RZkfeDRCCblnE+8ZfGBpshkyltwjQ7czX7q7vRgGuUs7AOhgBQbtT
	iQEFtoI4poYGqOf5IXzzzzi0oVJBra8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798720798;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7l5PNv1JUy807Xf3oWI8YX4tl8RiFZ4qbGeMwLzruWo=;
	b=mkXYG8IG+4Hq8tbgTiTol0CWlxIdlP94VG2TFIWgXYM5/xbPELYa8LZATpK+8xCJkWlVWC
	UgSNLNPJzaMVj+xkJ3vBKfFw0wXA2SwubpKLKuFODwmjB0W3kMkcxRVaypIvIFmGWX9788
	6bwUUkSmNwFmi3+jZ9Z4dYmHR6DwVIA=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MFEUlLGr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5DE6C41A5F;
	Thu, 31 Dec 2026 12:39:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE7E91F008B4;
	Thu, 31 Dec 2026 12:39:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720797;
	bh=7l5PNv1JUy807Xf3oWI8YX4tl8RiFZ4qbGeMwLzruWo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MFEUlLGrcbrJXLO45B97h7MS+PZhzEfKo8ucOljwuNZnfc40vdO8I808rBOzLggEn
	 o3QJgD4UL25ZLvxV7K4UyNhPMaRMenl/xJ3oFU1uZbqn6wcRnNywzrZyaRN28DepGx
	 klneWwHWW4P2thTap5zFz6CKYYTS35ji20Bfz0CU72vF12epeLhDzd9VKovlPQVgPU
	 Pz7Z8WBnr+gCnnHLW9FR0RNGJ9pQ7u5KNjP//gIropGd7DlhKSieqQLvKMvtFb04EB
	 bcjo6STPOIcpQ6VYSW6gSQi4PRR6jc758kCEHoZeolrB04hIPWtHSqIYngAxpEB5I+
	 NdyqZJ55xw3XA==
Message-ID: <sashiko-outbox-293928@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] mm/compaction: skip no-op move_freelist_head() in
 fast_isolate_freepages()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cao Kai" <ck@hitmux.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Suren Baghdasaryan" <surenb@google.com>, "Michal Hocko" <mhocko@suse.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Zi Yan" <ziy@nvidia.com>, "Harry Yoo" <harry@kernel.org>, "Hui
 Zhu" <zhuhui@kylinos.cn>, linux-mm@kvack.org
In-Reply-To: <20261230123826.288731-2-ck@hitmux.com>
References: <20261230123826.288731-1-ck@hitmux.com>
 <20261230123826.288731-2-ck@hitmux.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 12:39:55 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 21347A0004
X-Stat-Signature: cm3azeeiy4pxu4uo6exr17ae1dna9o3f
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798720797-95604
X-HE-Meta: U2FsdGVkX1/P/Dq8mExU3GEejlc3sEXkSbW2N7/63FpjCeJ1UgdyxTyTJ393gG9Jb5YcdgX/jItU+u+Di3D78JMAiZ6aVgflzmnHESyvsZK6oMhbqCriAxdN4W+bYZ4I7eTXUiqDvtCSGGvNjFG+sC/NAPDu0GtfT+YR+bJi6+u7vnWTfpjZaOrqnjGFshGtMclfpczlOBvTgeb+bUFtjb9nPhkO7YBLfCUyjs8/7PusMG6wBRjfgW35anzckzqQIBuAsbGnCj0rDUnBVfjuSSfLENVYvRTHNA8eBWGX/HyQi6xRGBwAF/QNj/tF+KRfRJLOUxjtN7Gc1VP1af0j1OtenRVFHf/1Jnz9xH1ZsWQFODlt11wk7SEB5WIQeIZzSlgTtiuK1BqLv84zWj5uvlcggM8JRwHmvvsYPxb0IgnR2LLrv8ZegdpG/u/f0k1eQWs2dgCwY7fS07T6wuuhTnMPHUJr0RiGqQU5jSrFM8WwhCcl6X3cWcFH1ko67aYWXq3n5OF0drveYsDhtIPONKgCXI6j71SkKg9kn/h/hFhezpW0dpv7czLQGGeKpk+mdIx0qhhyE2nJFF/LakLpZ6tJufdhSAzrpMbUzBukMxQ9p48nXIPwb+gugLES+h8u4E9yf0/U0o6Id2uhTrE06rGO0thkFvfkJ/qcYL0IzHqWM9/QhfVC1QnaZ46X2iT3W10niQMhheZkxMx5X1FgpJDFFRf1sMY1YhIV5ymH/O8dEeRgWgpmhqSxQ6FEV18tNRkEsm3OGM1q9YebjePZYSjy4vTESkL4Gwb9+xR6SPJ1kshzqJwp5Yl1wXhNy/YaHwGHaq5KsgU9I92RrD9xZ5SzKQWc+jscmAWBf4i5JCFEQR0Rrjc3df+vQb5OG26at4eUzdE1gUhNoYJBckE66SUlr0bbTL3tTcjw7naj/tyWQv/CTNIznrUeOKTFxeGhA+4AqJyyQ8MjQ2zt2AE
 We7kG3Nx
 G8IkLP6mNFTmw1QMMla8nYIwHagewhyG/kgqti+lP/g1RhsNeDZR6HG24PQH5sCgIknw321YA3yJaVvP2bGQM1YPeKqpM4lLe1WLT8hhh5n7WT36ps8zlFagLy75t9G76RbuKBD2rBQABBXVVq8qoJ1p3kX6OxxzAzj+sqaYv6u/i6Z1oKArLjp9010lJHMlGp14WWuBCwJ5ZPb2kgt7YEmAOcLxpvD4S1cX8IvDoXBUucOgLJfN1VV772DqVwxsXEUsVIlUldIlzccA5jJ93PQGH9hLxgcgB8oVCQXjggE6tra4B7RmZUu6C2wCf+ryKzJznXLeTUk0uFF3f2rL2nW77TFHlrR82cX+0ln6EK07lCOlogErkqGk4k4hdSoL8nnMv60YySA3jDgF5aTp6BNUQuV0C4frq4CqS835OdQ1gWR+XNJAqcvXFaHO51cm5fCnMdEyzlOdQC+7/ZSGo0pDb+U23r/jZeBp3vZEcjizu/wd9cAskPx55e6+CN3r1Z2kr98Vo9/vAdGnaTeQHHm7WcId1ry1IIDaZx/Hd0zxrzgHH0ae+ZCvI2tmEOjOwM7LdXWpVocOiZPyoepXp2MvwLxaMHY0XAQUpduxwxK59WbZoULDUjTk0a5uya/UQEzs6xX4gK549pDDaplbCI6o+w4OiqqOTZhZm/0ktR2qZ4HhX/ZA0853BQ31lFY8HV3JOs98+sQlAsnMiNnA/bR1TGeUxHxMne6l5lj64HCcfnEYQxUrTOvZ5EqTUULM82DnvT0f7v6E6w4durWta69iVZP5Lepwr58/GTUqMYQmLwyKgCSWPYHwxDquiO5n2fQ4ysHEwK9PFiFXYvpECyEhFjh6bR85JjO8k
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: missing Fixes trailer for fast_isolate_freepages() bug fix
--

commit da1702094d95294bf6186f633bded0436cb20541
Author: Cao Kai <ck@hitmux.com>

> mm/compaction: skip no-op move_freelist_head() in fast_isolate_freepages()
>
> In fast_isolate_freepages(), when the reverse scan over the
> MIGRATE_MOVABLE freelist exhausts the list without breaking and no
> fallback high_pfn candidate was found, freepage points to the list head
> sentinel. Passing that sentinel to move_freelist_head() on a non-empty
> freelist fails the list_is_first() check, so list_cut_before() cuts the
> entire freelist into a local sublist (transiently leaving
> freelist->next =3D=3D freelist) and list_splice_tail() immediately restor=
es
> the exact same order.
>
> Guard move_freelist_head() with !list_entry_is_head(freepage, freelist,
> buddy_list) to avoid these redundant pointer writes under zone->lock
> and to prevent the transient false-empty window on the freelist head
> visible to lockless free_area_empty() readers such as
> __compact_finished() and __zone_watermark_ok_mt().
>
> Under fragmented order-9 THP direct compaction in a 1 GB 4-vCPU KVM VM
> on linux-next (next-20261221), instrumentation confirmed this non-empty
> head-sentinel path triggers across all tested workloads (hits / locked
> order scans, with total fast_isolate_freepages() calls):
>
>   Deterministic direct compaction (720 MB frag, 5x 1T + 5x 4T):
>     176 /  9,993 locked scans (1.8%, across  9,778 calls)
>   Deterministic direct compaction (760 MB frag, 5x 1T + 5x 4T):
>     1,883 / 45,347 locked scans (4.2%, across 43,199 calls)
>   Concurrent THP + slab churn (5 runs):
>     614 /  8,084 locked scans (7.6%, across  7,408 calls)
>
> Signed-off-by: Cao Kai <ck@hitmux.com>

[Severity: Low]
This fixes a bug in fast_isolate_freepages() where passing the list head
sentinel to move_freelist_head() creates a transient false-empty freelist
window for lockless free_area_empty() readers.  Should this include:

  Fixes: 5a811889de10 ("mm, compaction: use free lists to quickly locate a =
migration target")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230123826.2887=
31-1-ck@hitmux.com?part=3D1

