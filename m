Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79D40606A33C
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:45:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ctjZzy1K
Received: by kanga.kvack.org (Postfix)
	id A70236B05BB; Wed,  9 Dec 2026 14:45:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A1C966B05BC; Wed,  9 Dec 2026 14:45:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8C07F6B05BD; Wed,  9 Dec 2026 14:45:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5EB846B05BB
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:45:07 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id ED0C84052A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:45:06 +0000 (UTC)
X-FDA: 85525473012.03.108FF69
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 29C5540012
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:45:04 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ctjZzy1K;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796845505;
	b=Rucd/yJ3sa9ojp33S1g6UJ4uqvilpmASq2lA8FmMS+QvSjQm4vXdNuI31vENPpLy5zO7qo
	pAZ4YvyhTXDIsCxJsqM03qEVUO86NynMKPXQp2IsHdAIDphZ0zvZHoEm8VB3YlF9Co+a6I
	ViG4Blcmp7dp8zx+WG9csl3hc8H5F5o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796845505;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Fbieh8Ayje0MPpmA4H+ty/gU4RJ5xcmPLLwuwJiIxtk=;
	b=Fxg9v34944qvJwx4Q+ny3McsPDg49iye6eNuX2wBX/B+CdJPak8MuRi1brtAPPaLZ9Liol
	eBhczrtVOE0y0uEO5WwCayRc8W6+tSxZOvrqTzinZJeW3wLhSJJdTMOPKzvU/8IPxLE2bY
	/vlfGPJFaSZpVbmY12k3j+gYpRZQHUA=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ctjZzy1K;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7C3B8449A8;
	Wed,  9 Dec 2026 19:45:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 753881F00A04;
	Wed,  9 Dec 2026 19:45:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845504;
	bh=Fbieh8Ayje0MPpmA4H+ty/gU4RJ5xcmPLLwuwJiIxtk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ctjZzy1KZUnUUmCwP1f1fMc28b8nkrSzCpMtSZ7HWWF/x7S8wzoqGYNeWOU88fA7j
	 9g6sdMIE5js6SZtWJfmZ/TbxAPXpM+DV0OrwOz9zLB+2ZCKsIRn1ALqHfVMvExXIVc
	 YRp0hC+3ygEM/0uUf/kiC3QFk9qzibHKC4WhdMLfUcB7nZMA5Ci5+TfkrazgOypqtL
	 K0HZpDEhxgy51WGLVTdOalGiAT2rPLHE4PgOU67BpMYPRc74VnGqJSEbvJJ68Aehbp
	 cGUcHAd9fAKipa0YvZxEB/yaKd0rg2WP27wxB9ELTWffz4XQUv3tr8vEWqH7AOXwAA
	 LBa2sSuWZUWYA==
Message-ID: <sashiko-outbox-259536@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 3/5] docs/proc: say what MADV_UNFREE does to
 LazyFree in smaps
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Hirotaka
 Yamagata" <hiro@pisnp.net>
Cc: ljs@kernel.org, david@kernel.org, akpm@linux-foundation.org, chrisl@kernel.org, kasong@tencent.com, rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de, hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org, jstultz@google.com, minchan@kernel.org, raging@google.com, ishitatsuyuki@google.com, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261209183228.1312235-4-liam@infradead.org>
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org>
 <20261209183228.1312235-4-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:45:03 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 29C5540012
X-Rspam-User:
X-Stat-Signature: b1x47wjgmhd5bs333p6ynnq7dqyi34t9
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796845504-596163
X-HE-Meta: U2FsdGVkX19HhEHzaNa2zdL9EzHCcwpZVm1+9nc9n/QJWdfja37Gh9twBr/SNBMdsJ7wolwHC9f31EcG9hOMd08t2wkVIWbjQAMVbSKgc4Qvi/bUHrD3fxisrRHhH/57idG2e1Zs22cmyos0LceL/sFTdWtTzybe6VpH1LTucPqrUb3iMg+cn5t9x8PoR8vAXT80qlpNjEm9pSmkyPVCBXlj5ZTvCxlMkVSQHm4Zq+wNLTHJdHYeeniA1wtGPlsPwo851nS3FA7+E9j7GxBkIOI1puU89ext0D4oRvYHHTj2HQ4oL13Rsy6kfiMBImBBMOCrbz+dlFO54ZJHPvWj6KjnBhWiXGjMZr9S+vyGlMUgiS9q9KWamiEqDz3d1aiZOOyWxB7C+58iYwy462KNAXlGT2e9S/AkhSaCh6xE1qYv9m+wuAAtxU+2sh0+on9HBbgG2Z5uEuaUOgJkwYIkBbxKViD+h7CNl/5IyR8Je9weZkfkvFe6G9RBN/HqKC+sbH1TPATHMDlL+nMWGuq1C/ybNehirXHlyLnpknoAIypnxG5ZYwL5gP+sCuX/a6qiE9w3szd1t1wTzQt7pGryXQRVwOCfXOPCaH8U5bHPTrUqhbBWV0fg00xwOAp6BxjGnKCGs5u4RRbIXgAvxC48BMzhdf0cdWogme7YdDi34Dux52GljiEPdhpnvePq8xhfKPIS2wHo0F042EZs3dbQ47AE1DkzoxnxhWcuAf5gcKLMcpj96u6nRTWWt2fSrnfOQhEyJIA+gln7G55wd4+KSBr47K8r1WB/JA7UVh8CrPgH61S8Ei0O0cKSwUl9/WG9Q3gUkylss01Vhoe1E08yfU/N0qlxY1MLL8hLhyc6umgWVivmbFKGs+dMbTWTa7mCTCe42PhdSa68uFlGtHsSaSPjOjyAywtQ8IsxhRKFa1pMe0i+2pt6A5hbKR8eRcviDjyq0hTyQUGRMv/5O+R
 RrZbgyqB
 hE6ykTyUaixzEr5VcSyHUNNiDcSuTH+BHxV2zhOrIAJemRN1CN7m3TI0xrCe2Bel13SiTiAMYrfAYbxYwNQ2hv9pLAdDqIdSfOKtzpzg84njIBt3q3UmWKsvo6EMWmgEjgxCQlfNccl1B5sDcO+8DDEqQ/crJjTOosS5312cZalMbh8BLln1pPKNlhlv2umnR475LMB8RU5xSqE72wHLNgtVEA4C0LG7VbXLFegeL4xBWPbGjPYI9A3nWnKFs86+g3agWhrQzU+NSt72XV/rrEDIWE6EXAamVsFfobLrYC+NWL66GMKDu/5I5iH+ptFjdcfUBmp1urQMFmj3HuKKYFOHWBaN9lmHORAyalSrxPeza5MNVO3wksV9YljDHRdazLwWODMxFHEpUC0s7DE5TFPvFcipqf/iQnug/wtaN8a4tfMABNZZgEcdnNhIN2H4VtI0VccZIs1Q/DWzRVIQpeaASRAUlDl89iUxA5VrnVenuAsLAfffFfhPMORlnjZXAFFj9USehke9xrZoiPlBU4d1kb8qvalMtIu6UmFnMnT7kMMC9fe7xZjNAcgxNvAD0fSD6/DbW8SWRfPFUmTOahkRf0TKdyOae7dKWqA8DKuzKQ4fvzI41NgCzGyq+fBWL6FeK5DB8Bn0vHcYXV/EUvshpsM/Bql403r3kMjKKhGxyImwG3mOjL1+AnWtMnzFgjCJlwTZrBw8svEIOVsn2oUBkesrGxqdNx2zTdCUXNbluOPMHiFdnATcRYS68yhupsVMfd456ekUESUDacpZZVryX/jTpgEC3M4RlCShpJHagfqCqnUIlLJkcCkQUnB6wSdqwGhcYVpPeMBBoi9Nma/EZIbOkCPbRcD+iDBAEU6eDHFwyymbh/x/mdFKGUI0LNT1WwBfciR1P+2s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mm/madvise: madvise_unfree_pmd_entry() skips migration entries,
  losing data
- [Medium] mm/khugepaged: skips MADV_UNFREE folios as lazyfree due to
  missing dirty check
--

commit e47b03239b90cfaaa8be3d42c5e27585e911bd72
Author: Liam R. Howlett (Google) <liam@infradead.org>

docs/proc: say what MADV_UNFREE does to LazyFree in smaps

This commit updates Documentation/filesystems/proc.rst to state that memory
taken back with madvise(MADV_UNFREE) is no longer counted in LazyFree and
will not be freed.

> diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesyste=
ms/proc.rst
> index 8696359b06498..b2857f88a7e40 100644
> --- a/Documentation/filesystems/proc.rst
> +++ b/Documentation/filesystems/proc.rst
> @@ -537,7 +537,9 @@ are not included, only actual KSM pages.
> =20
>  "LazyFree" shows the amount of memory which is marked by madvise(MADV_FR=
EE).
>  The memory isn't freed immediately with madvise(). It's freed in memory
> -pressure if the memory is clean. Please note that the printed value might
> +pressure if the memory is clean. Memory that was written to again, or ta=
ken
> +back with madvise(MADV_UNFREE), is no longer counted: it will not be fre=
ed.
> +Please note that the printed value might
>  be lower than the real value due to optimizations used in the current
>  implementation. If this is not desirable please file a bug report.

[Severity: High]
Can madvise_unfree_pmd_entry() in commit "mm/madvise: add MADV_UNFREE to
keep what is left after MADV_FREE" skip a folio undergoing migration,
leaving it counted in LazyFree and still discardable under memory pressure?

In madvise_unfree_pmd_entry(), both the huge PMD path (!pmd_present(pmdval))
and the PTE loop (!pte_present(ptent)) skip non-present entries without
waiting on migration entries:

CPU0 (compaction)             CPU1 (madvise(MADV_UNFREE))
try_to_migrate_one()
  install migration entry
                              madvise_unfree_pmd_entry()
                                !pte_present() -> skip  <-- missed
                              return 0
__folio_migrate_mapping()
  PG_swapbacked stays clear
folio_migrate_flags()
  PG_dirty stays clear
remove_migration_pte()
  restore clean lazyfree PTE

After migration finishes, the destination folio remains clean and lazyfree
even though madvise(MADV_UNFREE) returned 0, so it stays in LazyFree and
can still be silently discarded under reclaim.  Waiting on PMD and PTE
migration entries and retrying should close the window.

[Severity: Medium]
Does khugepaged still treat folios taken back with madvise(MADV_UNFREE) as
lazyfree and abort collapse with SCAN_PAGE_LAZYFREE?

madvise_unfree_folio() sets PG_dirty while leaving pte_dirty and
PG_swapbacked clear, so folio_test_lazyfree() stays true until reclaim runs.
Unlike smaps_account(), __collapse_huge_page_isolate() and
collapse_scan_anon() in mm/khugepaged.c do not check !folio_test_dirty().

As a result, an anonymous range taken back with madvise(MADV_UNFREE) and
read without being rewritten is repeatedly skipped by khugepaged, preventing
THP and mTHP collapse.  Adding !folio_test_dirty(folio) to both checks
should fix this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209183228.1312=
235-1-liam@infradead.org?part=3D3

