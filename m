Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C685606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 12:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLtqtQsN
Received: by kanga.kvack.org (Postfix)
	id 8B2D56B05B5; Tue,  1 Dec 2026 07:49:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 863596B05B6; Tue,  1 Dec 2026 07:49:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 779A46B05B7; Tue,  1 Dec 2026 07:49:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5C33E6B05B5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:49:19 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E033BC0EA0
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:49:18 +0000 (UTC)
X-FDA: 85495394796.18.97BCEFE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 42F554000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:49:17 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LLtqtQsN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796129357;
	b=fQrSP5HYui3UNjcK3gjrhazKB79SBjpK15s1eNJm5npDCfkLbiiV/daSfqSB/rSM9dn/+N
	nGYIltY5sltURy06JgWRLZb6qEsRkxXkjNWAd2kFyirqAkQ3cGn6SuPzCR78hy5zZl4IWH
	5hYB4zEZqqZfmedE8BZMgTeeyfWTAh8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796129357;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=K7vPsZzAvcpDAC44g7/mfnvt5Sq1IYLeeJTSP5hdNj8=;
	b=wKolagdZwfLumpsax7Z7MyK+sOMtlgWOeoCfM8ThU0Lw6xFiw74OLjWqI0FIdetltZGHGs
	lbqW8OuZOQqotluoKzwVROwamGar9zuob4t0HzduTtnsXSC7zS+6UeoX9PZWYmAj3W3hbe
	xnIOcUrnnyfmiEiWjNjWr0YfyorZWIg=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LLtqtQsN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 09FAC6146A;
	Tue,  1 Dec 2026 12:49:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F7881F0089A;
	Tue,  1 Dec 2026 12:49:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796129355;
	bh=K7vPsZzAvcpDAC44g7/mfnvt5Sq1IYLeeJTSP5hdNj8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=LLtqtQsN/tegL9VYHDaTk/19PCL3uiyyqCxaV0F/RDvsmD1bsbtgc+5H+vw7ItLSL
	 pMhc4tRbju/xkOIGNO6luEoletRxJpEaCRf+OTkRCZiwmvOkJjBpJpWJBroLfsIWH+
	 bfW23NY8l+FUhmqL2BPQAGnpggBySxa3K2dm01v4qjvhK6dBq5HPFoKbGYRfHFoJYs
	 P9a5axgI1BN+Hi6DksE8kqrCeRu+/CwUK8EgXM5rINxrOg5r5evDD52EDq5Tak0D/R
	 b7AoUHDzhypunJ8V9DNpI1FIUNesTfyd15b6JrYe+SxPQCuSw2T2SY0G3vUX/+9UjS
	 PkvjG3E6NT6oA==
From: David Hildenbrand <david@kernel.org>
To: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Zach O'Keefe <zokeefe@google.com>, Hugh Dickins <hughd@google.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Cc: "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 linux-mm@kvack.org, Matthew Wilcox <willy@infradead.org>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Rik van Riel <riel@surriel.com>, Song Liu <songliubraving@fb.com>, 
 linux-fsdevel@vger.kernel.org
In-Reply-To: <20261201115332.88194-1-azpijr@gmail.com>
References: <20261201115332.88194-1-azpijr@gmail.com>
Subject: Re: (subset) [PATCH v3 0/3] mm: don't allocate page tables with
 the folio locked
Message-Id: <179612934784.21600.7678025931820477340.b4-ty@b4>
Date: Tue, 01 Dec 2026 13:49:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Stat-Signature: oreuouzka3ftj99rd5o7roo1qoa3a1p5
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 42F554000F
X-HE-Tag: 1796129357-197975
X-HE-Meta: U2FsdGVkX18ulGfXUh0naE/0LbQ9ufifWezeWQTsa9ItAqa0Hn0G9B91GcPiJiqN6NkJO3nGCf7kn7QeoWibXdYHCEAwvFsnJgWLv3jhsKKy+aaTlO5K31USQZMNpVNXJKTRTibYMd2iyXT3ZRydj7StJIeEzPeq+LImF67Gm7cHfOqmoqwefP8ITP8XZuCLqL/cF948AZTv/PVAm5U1nbk3l+GkoY9Fbv+oBWC80FUdj5Gjy4koPx6LeNVrjchXby/e3rt8DEFLmUuLA69j+um2Moo1kPG2+WLG60K/J+gmLgS0FOwZRJzABprosA3xgS0mo7Uowm3m7iK16rbRiotfvaSZi57Z6VG7GSND+bBHlyX/F2qZDnGBMIZ/Vnx8E8JCX+l2EnEigNWC0sjODyN9lIQPK76tB17vhaSqj72/41tlkyUUeHRFMAJGmyVFzr5YQ+lkFAi6q+dMYwdlRSXPYqgOCQnnNsylabw0NHW816GqfSe+R5KQnPAZI3zES3H/Yi671pvwQGjLoY9/YxBJWqcSCtRzRmEw+QOXXrzBfPygD8gpAJIPEbelt8wtwFxTQKjwAvYsXCa8+SV6UL7ZJNmCZvck3SViEo1dGEJaXGxUrpBw6H8gegl6Y9QZ4L5uFer1eN838/fEbRn4RNOalABrykWj4GbKxHWP66WwMbeSLpxsVvhkWOqzn2J4Ap5xTU0REB7F9tdwK25S2gEgIfVksjd/iEMGhLfmLNxfZ2LiyBJ08SyIrvJKo92tJWpRCo8It99Si2w0cUYKFXqSs8Pd/SDi+gyT+wyqNdwVQGUmhAz2xQqglJRqigAU6yozkgcTvMtMiGFTqtslQHyiit++EvBYYk9g+OD0At0wS6mzY9/c5OGfQoXY7ez1Vr2gXpKQko1gV8hIpKjo9xDpqA8b2jDvNo1pSO+bjU0pL1jEKqi3pt402yZWHo+mIg+85jhO6RNl63tlZwA
 F5eunQtM
 S4x5Dnutf2FLuZKmGuEuAsiL7o13W5qfom30E1PgJulrx6HrLZt3l6RwHeDAHx7RSrP7Z/JrLVkrA3Ouzu9aR9/ipNjYDAOu6ppYxQGfl1CUxJio2ttMoRVsSgYF70hE4A5sOvjJFOdLJ+Jwt6WxPLuNQ3IGKBcZGw2jrwKJ4o+r9jZA6uiImGvVwt98ZiQ8froIxF7UqKYT+fSwWdiZUJnzowXG9xjIpA8gH+97T3ATwEdFkBu96rHUZwfYEL3xKDeacgIEsaLuZkFGN3yg5UN3ZN4NSgCtSlpw0aPUyhCuHCizE/UcVo0VmXfrgs3VyIKigAYHBpPcjSY+1Kmd/X2LWbW77D/CWHyifinv6efi+Fazur2QyDOWqCMNnQZa4NgOIlM/pw0FbWhSf6ODnikDW5l0vrMTQXHPXzlJM1A0Br1WpTB8QEHDK5POGrfW65WIoPXPnuiwYNoAFPyViywy+GQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 12:53:18 +0100, Jose A. Perez de Azpillaga wrote:
> David asked for the remaining places that allocate with __GFP_FS while
> holding a folio lock [1]. The fault path and khugepaged still allocate
> page tables that way.
> 
> Patch 1 allocates the deposit table in do_set_pmd() in a NOFS scope.
> Patch 2 does the same for the tables set_huge_pmd() allocates.
> Patch 3 makes finish_fault() retry the fault instead of allocating when
> the page table went away after __do_fault() checked the PMD.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: core-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/3] mm/memory: allocate the deposit page table with NOFS in do_set_pmd()
      https://git.kernel.org/mm/core/c/d1e37409
[3/3] mm/memory: don't allocate in finish_fault() with the folio locked
      https://git.kernel.org/mm/core/c/72b22043

-- 
Cheers,

David


