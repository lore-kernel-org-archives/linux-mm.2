Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DA596606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 16:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXnc8gJE
Received: by kanga.kvack.org (Postfix)
	id 686FD6B00EF; Sun, 13 Dec 2026 11:05:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 637706B05B1; Sun, 13 Dec 2026 11:05:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 54C9F6B05B2; Sun, 13 Dec 2026 11:05:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 309176B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 11:05:15 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 17102160DEA
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 16:05:08 +0000 (UTC)
X-FDA: 85539433896.24.98358E5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 4E7EC4000F
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 16:05:06 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GXnc8gJE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797177906;
	b=fQye04WetDml9y+bLRg/4BoQr1w+lFqa5qg+80TES93e34SyVm7ORKWHCh72Srxp2yLqm0
	tJPyLR+NgMx4tqZ9x+MS1w3AuFIKgcCNPabeW6SziB8J5tZEJGbUZWP+2XZ+DjARvJL099
	eEP5iTLhDaSaW8PAYHTm2bPTbJNICrM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797177906;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Twb6CW4J2XjZQF4HiF4h+kVaf29XRdccriiFs0TQVj4=;
	b=5bwFfOn4lE0PBl8qh4842ZxQde6NKQ2kwJorDa/zRi4ZPcaVO46sKpH+e+98HUQnKRZrNZ
	TVAmmLlGP0B1wwEi+lhIbijLjbhryrgFkudtPSinnKntYsXyR5Y0oi8BRB0kix9EfhSK2R
	x/bUWHDSqmvgXcTt+Pbjhs68lwWnBj8=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GXnc8gJE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7848941E40;
	Sun, 13 Dec 2026 16:05:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D56BF1F00936;
	Sun, 13 Dec 2026 16:05:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177905;
	bh=Twb6CW4J2XjZQF4HiF4h+kVaf29XRdccriiFs0TQVj4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GXnc8gJER7A+7kLcJYzp+s8vwa6g1h2g6U1hH3qIoejqNF25xHLfIlUA6nTrxLdND
	 nSl12qbxFeUIon2Fj9qq/sg2pqmySQYZGhcs3B7FmThKnpn6gH9ku4dRyleB3Wh6+5
	 a/7F0aHau6XqtB6kJ8piWxzAa9LE6QBYD8k885W5h5LKlbVbqwZiLF1cIDHhnzqjSh
	 0qAQIscBcrZ1XLZkrJwNXHnbTz6Wx7aIF2raZbtBGS1ZsCdQl29ShkLl40K9uO+/dR
	 uSxSjcJt/7RZ0BitPPj8E25sDOy7IkoSljV2jDgZEiFc94NchVgRilQ3mPR6F4lNpd
	 781t+Cfs5cjTQ==
Message-ID: <sashiko-outbox-266925@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.18.y] mm/internal: implement mmdrop_async() for
 !CONFIG_MMU
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
Cc: "Liam R. Howlett" <Liam.Howlett@oracle.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <lorenzo.stoakes@oracle.com>, "Michal
 Hocko" <mhocko@suse.com>, "Mike Rapoport" <rppt@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Vlastimil Babka" <vbabka@suse.cz>, linux-mm@kvack.org
In-Reply-To: <20261212160448.159894-1-sj@kernel.org>
References: <2026121213-treadmill-veto-9357@gregkh>
 <20261212160448.159894-1-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 16:05:04 +0000
X-Stat-Signature: k5xnd57jsyt8fo8hkd4ded9stktzqrrd
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 4E7EC4000F
X-HE-Tag: 1797177906-174694
X-HE-Meta: U2FsdGVkX19ODBFk4b/PNWPCJys5PJ6cBvInPP+bHCPJxOjddmes94+bd35d7tO5So+H/BxDituqtD+ZjKDrracBK2bzR+7inXJpemzVCxae+87NZggiDRcIvy9m9Z/DIcYKheoA2hTLKhZdlVa1obhb6hfWKoulxYuGNdQUdT2E7T9tEmWbEh8S/QWTBvumQoiOTVugFNqY0XciKcfibMvwfHYLtWEk+cCmq2OAg99dYxYPYO1+ZO4IO1WdTvtnGMl7+V2Jauw+Ru/JixnNd8i4i6BF3HAgMbCD5xmkbEpM8rVnpbNBlXeDOSlS0tpLsOT4IA07oCjGaXzGVe+6NhL7ePb1fwHF5dXOWAsYsJm77YTeJ0kfm0bNykpQl4/vmnv3UtVfadUl5BFbVcm6w2efPEWivy8MpvZgoPMmCY5KEwfvw275GMNFT1sgl9lbJGZ2Y8575OJh2EIodZS4dlfcdwYMC0NKW4hPfdxyyKsntBKphIHayd95L/AHZ7zfeK/1Zjr8hmnuRgoWY34ojrUeJxdV5hFCJz/bIaRBN2hJyEuioH5ipL8TytrKaoK81qeCsbjmOAGINw5JDovsyTA4i2Qgyl1RE82rK6g0unXpy6NVWqIdsCRGmnLF322j1JxApGAcUd0WVFYBBrojCaJrivevbnprGHvsHiPA1LurFjKbRefcx5+3DCNOoxOWUtFILcAC9rBURRBT0RsSoI9/4bj14ShRL59BqdurvgRYgon38hf1wqy4POaEyxNqI33iTDBggkUzv7H/cU3ZEGjA78AUmTH1vk1FP6+4zJkJNoRk/7gOKdtx4SxZBFBC2qACF7RRLBUoEPIIu9U/HTXN7jawd9usmIoEXfvakQ+gOKtCEQzBiQ3OO3ruxfxRPCd93kV5H0zw/HmNtC5vsAcUGbPlC5LqTAmQQm4shbim7A16myHYya9yQjMmofxGSQyo4LkpAI1X+0BzKa6
 mghEGCG1
 LpzKLGbkmnmB0Ql9y06ZjYOdzeeuUYOUJgQDARyrdHZr2pbgQ6paUrFClTzYaBzdN+2ev6NByDbyl/E7j2hByVSfIJWZF4MXwCt3BjT1F3BvzpSjIvAKeq0yAJwyu1o2b80dBvbu35MUmALL+qBi+kR6xVllzNdFrCxnpqVUy+S79EnaSOHRN13L2GiUpLiZV4XFfMrGLi184llMyChbK2OMiO3IeRPxj0tVH73cqp/b0K7mDxTKhpC3maI+WnKU1e08PtAprxol2GapKBOXJyg4Mm+V08T9Gfwqkm81WvOaz7tq2Pmv/vmIMkUQAMoYPrF/bGCup96b7V3ugcN5+swsLP3I9UwF9Oo7BKOcqFT5Re0KAU4sHvJeU9XJE+c865zplfn16kvcWRZq1WHJDFP8uipweMs47GTARipF0UZvxZSLEMAyHFrWJxxLLSs38uF98N9sHTAh9U/qYBzfpMK4w9ATi7Wc1GOp10Q8DCL1i+Wwg/7pKnLX0ObHyoQC2MLDEKh4n0rWsgRGTQnY/YROcIjiyTeSCwRnAtH/uCae9c+De5gJFVwX6IvOkLLEmxHotNdTwPJxmexPUAUg/G0Z/3E7MYG0oydoCYrYJUi2xWC5iR9capQWn1XZV0EKhHb4XRJ7SChtTanQ/nypo+46OMWEIpU3tbIfpx2JH9jSNJH+8L+aNzKV2EIiB9eBNhdrkwAuTlq3Du1wL1lFZerMGNN93qhpG54lj1xT9D9IdxrBFppLcfxE32/rqNj+wYt8UJmFkebZbl0QqTtnJmWKFWE3Gztv+lO+AgCWrW8Qce4BiLTVstxSLeX+LEKvxxXqafVwEDI9BAdnLwrX6sR9IA3hDbpscEM/wi4Wya6kDF5M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mm: empty mmdrop_async() stub for !CONFIG_MMU leaks mm_struct
  on OOM kill
- [Low] mm: missing Fixes trailer for commit 05ba2b7861c2
--

commit 2870ecbdaff932903d0fb23ee37615239c0901b4
Author: SJ Park <sj@kernel.org>

> mm/internal: implement mmdrop_async() for !CONFIG_MMU
>
> Commit 05ba2b7861c2 ("mm/vma: drop mm asynchronously in
> vma_start_read()") fails build for !CONFIG_MMU, like below:
>
>     kernel/fork.o: In function `__put_task_struct':
>     fork.c:(.text+0x7e2): undefined reference to `mmdrop_async'
>
> Fix by adding a definition of mmdrop_async() for !CONFIG_MMU.
>
> Signed-off-by: SJ Park <sj@kernel.org>

[Severity: Low]
This looks like a build fix for a regression introduced by commit
05ba2b7861c2 ("mm/vma: drop mm asynchronously in vma_start_read()").
Should this include:

  Fixes: 05ba2b7861c2 ("mm/vma: drop mm asynchronously in vma_start_read()")

> diff --git a/mm/internal.h b/mm/internal.h
> index bd513f35b139a..db022055cb64d 100644
> --- a/mm/internal.h
> +++ b/mm/internal.h
> @@ -1719,7 +1719,13 @@ static inline bool reclaim_pt_is_enabled(unsigned =
long start, unsigned long end,
>  void dup_mm_exe_file(struct mm_struct *mm, struct mm_struct *oldmm);
>  int dup_mmap(struct mm_struct *mm, struct mm_struct *oldmm);
> =20
> +#ifdef CONFIG_MMU
>  /* mmap_lock.c */
>  void mmdrop_async(struct mm_struct *mm);
> +#else	/* CONFIG_MMU */
> +static inline void mmdrop_async(struct mm_struct *mm)
> +{
> +}
> +#endif	/* CONFIG_MMU */
> =20
>  #endif	/* __MM_INTERNAL_H */

[Severity: High]
Does this empty stub leak the victim's mm_struct on !CONFIG_MMU when a
task is OOM-killed?

mark_oom_victim() runs unconditionally on !CONFIG_MMU and takes a
reference via mmgrab(tsk->signal->oom_mm), which free_signal_struct()
later drops via mmdrop_async(sig->oom_mm).  With mmdrop_async() as a
no-op, mm->mm_count never reaches zero and the mm_struct is leaked.

mmdrop_async() and mmdrop_async_fn() in mm/mmap_lock.c have no CONFIG_MMU
dependencies, so moving them outside #ifdef CONFIG_MMU would fix the build
without leaking.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212160448.1598=
94-1-sj@kernel.org?part=3D1

