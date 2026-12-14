Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DCBAD606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6rp4Dt9
Received: by kanga.kvack.org (Postfix)
	id 0B0196B05B2; Mon, 14 Dec 2026 03:15:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 060266B05B5; Mon, 14 Dec 2026 03:15:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB9556B05B6; Mon, 14 Dec 2026 03:15:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CA9056B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:15:22 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5B0681202A8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:15:22 +0000 (UTC)
X-FDA: 85541878884.27.7E3C146
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id AEB35140004
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:15:20 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c6rp4Dt9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797236120;
	b=mlxGTQCVCexfJILgt36mNx/F0MmeTT2bBmt8xkkx/FjTZzxAMiTF+zu8PA08i3t+GjDSZu
	EpzozJ8SCIEXo1U95tuy8UivCAGsmsFkgWEYaMsz2vQ0asvUCClxerXDg4zpHxrFXB+dTX
	R0aNrqi2LuIKOZpalf4ghZ4xp1vcdLQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797236120;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CNw/ycB9EfokpEuJ9k3iYQAAqlWSyqrppSWn5fYG0I8=;
	b=A1XJY+uoITtII8PYFXiYxL5eMzpaegBK0V7K4Aaqc9KmeFc6E8+O9ax8v8YG6n8VyGRmks
	SCzRarsVdLf5AQxRtU+oMoQCL/TmzosUOt4X/Vx99fyxEB3oRj1cCSWMOODzHOgzguvfbt
	rpM7TAAMFDv3wKW1Jy45T0Ngz4/Sa0c=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c6rp4Dt9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D569E43270;
	Mon, 14 Dec 2026 08:15:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 056011F00936;
	Mon, 14 Dec 2026 08:15:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797236119;
	bh=CNw/ycB9EfokpEuJ9k3iYQAAqlWSyqrppSWn5fYG0I8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c6rp4Dt94ft8a0lhCA2DIeTMpnIO6L/ctR3+JLJ261y5JbPxqscUvfnUewyKF4ny2
	 ujRw44MT2aTN27zv5eIxibwtypP5QKWAHpuoLvZk7kon2zG351jpk4pA4q651LSPd6
	 y5mJrk/TYg1G/adGp9g7XEMHMMxxWPAQCtlNfUSGPqhpPfYqvfBGpT3/ATxU1Jt7a8
	 3sku3BelqKxnbclpzK5niUOJJcugGareveHSsPd/NWWIrH5tuq67kpqhu6wEP/j3mb
	 u85i4LXFQFP2kNncb7Ruo9IZkM4xq0h9C/oQ/fkDtSMLF35I3fykVd70l1aI5L5AH4
	 vB88j3hV6xigw==
Date: Mon, 14 Dec 2026 10:15:13 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, Peter Xu <peterx@redhat.com>,
	David Hildenbrand <david@kernel.org>,
	Kiryl Shutsemau <kas@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
	"Pavel V. Panteleev" <panteleev_p@mcst.ru>,
	Shuah Khan <shuah@kernel.org>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH 5/5] userfaultfd: let UFFDIO_ZEROPAGE fill a uffd-wp
 marker
Message-ID: <ax-lkTE08MmYm8Mm@kernel.org>
References: <0fc41fa96449475ba93e5606298fa1a9.0@linux-foundation.org>
 <0fc41fa96449475ba93e5606298fa1a9.5@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0fc41fa96449475ba93e5606298fa1a9.5@linux-foundation.org>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: jtcucg75z7dxrq6j3zuj15tbj98oj3n6
X-Rspamd-Queue-Id: AEB35140004
X-HE-Tag: 1797236120-803945
X-HE-Meta: U2FsdGVkX18QIrixd1lgfskME3aKtHP7ixQ23bjo9ghFP1+idEFH2GRw9vnOJifEAm3zu8URK4IY4IYlusH6EQsOrN/bJrkcT1qm5CYX4nMCsF7CzAcDds3R/cQMhM1YpqE9Lj1Bw0eAlrz466TsktqDyue9fK8SNkkhIawG4P1qP4lsXCnNdJcHhNlLVT828lRvq2igdjDIxhBNkOLu+8xoe0Uv0n3k9zCHxPhgeqOSjx3mm+//0HNNnJY4OoRvrj4q7hyzrWsLzBDd64rAnErcOBmuvB+FuMidcvdZcUganqE4Hvo5BexjMSsjXMAPpVA1isiw9VuTktCEIogTd6IJIBf4t23v4q4yiaxSCYDTxCpMQevKClqfvc3TcwIs5E1VCtXaua/QHyhHiZizt9XZJVyHOKYB78fSGIWS6Bfu49JA3z/mf17myLLmcD4JlnQ+X4b7nAMiLmouHbxR/+DiM7OGEGxHeQuxvRxtnYfm2AEgeOZKXdalrBuwbcwJDjzHVS1pcbnxMIEzvMbO6nkKvSujhhvPlY8Tx+zHKFcCbvmWVdrBX2bZuPW9G+mJliXBhCwrUu4x4fKyz4/FyDEUuSt0HP2eHrj6iTSsjUISS60CdSGiXr1k3S1KFOJvLfBNcJmFnmg9G0nO3DSBJstL74k/irtPncXbcUByF6XfoSq5+yWJQw2vnOZAnE/YAlPqWyfl3qVlJNgJzz60OmrQXNl2Kuv3/HLOP+cBuUXDNkd4Yzs9tIzQYrC+s3c0io+vUdfZvC4HlOAAVMwLE3IYge4Nac7rCtVvDsjaxLQ6kCJ71+CMOZ5rK7eyk8LVL90b+SdPVgHVLiUUZGUW0awiX81ahndeNL2iqI3qHhVSQkL2EvlUfJUtei55Fd5vJQ7aKja3SY0LqMQ7mvAAMjIc4yKJlD/Ks+yi2JFlx4StMrVGBa+KsTZ5elkMGUZAMubm7Uh5bgg+RIF83Ks
 nibNm831
 omWpvSyKf6fokVOWzitvRCs27qbWU77KZ2/s896GHoeK7Rd0i7JyTX9Oks9Rar83UneIaFOP61JwJl8YJEPS453dgcpdNuq6gTAhtm7q/gxQ/2vaAkFzub5qbK+wDH5tMmgVJBR5z+Slkt+nxnWCQ1152roh4iix7/q/9b4LazKdpAiqbPHK0RjKwWLfhEf5NlqAol5e1KxejPwC/DmdelrHEFdF6MmQUqXKZlSyqVWzx8pSB0aRwY11ZBemEq8XJpfRsskAtlvRjUX3bnhb3WuYBydFNiOMey/QsU1Ua4JsJmFJFLp6KgtgrKlGCvztRHvDDJV4FnwqvYtV2eDHINS6CIFKxgAAIUvL8tmiJ3/JSFBaSeY6aGU/nsQiPyg84NKCGRbzpFNNtzrkiAGvlnccfe+TZnOqevpR2igE7kXGlS3iBlmZb81hgNfL9SF7YhgpqPqgysYd157I0wIaH/UalRhw3NtfP091Q2x34OLWS95EsUU5RhYRuEO1ARAHr4zX+tLiVJqKNeom6999zQsch3w53qBnsQiqpEKqfb0c4K84Xm910cl9gLR1sizIXu3eZoxg+jAdrb7eC/622bqjVd5J5PqfBWE+IY5JEyyaIlmU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 12:09:49PM -0800, Andrew Morton wrote:
> UFFDIO_ZEROPAGE fails with -EEXIST on an address whose missing fault it is
> meant to resolve, when a uffd-wp marker sits in the PTE.  The faulting
> thread is not woken.  A monitor which takes -EEXIST to mean "already
> filled" and does UFFDIO_WAKE sends the thread round the same fault
> forever.
> 
> That happens for a range registered MISSING|WP in two cases:
> 
> - a MAP_PRIVATE shmem or file mapping: UFFDIO_WRITEPROTECT on a none
>   PTE installs a marker, and UFFDIO_ZEROPAGE on a private mapping goes
>   to mfill_atomic_pte_zeropage()
> 
> - an anonymous mapping with UFFD_FEATURE_WP_UNPOPULATED
> 
> A read of the marked address goes handle_pte_marker() -> do_pte_missing()
> and reports a VM_UFFD_MISSING fault.  mfill_atomic_pte_zeropage() then
> refuses anything but pte_none().  mfill_atomic_install_pte(), which
> UFFDIO_COPY uses, already accepts a marker for this reason.
> 
> Then userfaultfd(2) manpage tells users that with
> UFFDIO_REGISTER_MODE_MISSING the faulting thread stays stopped until the
> fault is resolved by either UFFDIO_COPY or UFFDIO_ZEROPAGE.  The kernel
> does report a missing fault on an address which holds a uffd-wp marker,
> and UFFDIO_COPY resolves it, but UFFDIO_ZEROPAGE fails with -EEXIST and
> leaves the thread stopped.
> 
> Accept a uffd-wp marker in mfill_atomic_pte_zeropage() too, and keep the
> write protection it held on the zero page PTE, as do_anonymous_page()
> does, so a later write is still reported.  Test pte_none() first, so
> the common case does not pay for decoding a marker.
> 
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

with a nit below

>  mm/userfaultfd.c |   12 +++++++++---
>  1 file changed, 9 insertions(+), 3 deletions(-)
> 
> --- a/mm/userfaultfd.c~userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker
> +++ a/mm/userfaultfd.c
> @@ -618,7 +618,7 @@ static int mfill_atomic_pte_zeropage(str
>  	struct vm_area_struct *dst_vma = state->vma;
>  	unsigned long dst_addr = state->dst_addr;
>  	pmd_t *dst_pmd = state->pmd;
> -	pte_t _dst_pte, *dst_pte;
> +	pte_t _dst_pte, *dst_pte, dst_ptep;

ptep usually means a pointer to a PTE and here it's the old value.
Maybe just name it so: old_dst_pte?

>  	spinlock_t *ptl;
>  	int ret;
>  
> @@ -637,8 +637,14 @@ static int mfill_atomic_pte_zeropage(str
>  		goto out_unlock;
>  	}
>  	ret = -EEXIST;
> -	if (!pte_none(ptep_get(dst_pte)))
> -		goto out_unlock;
> +	dst_ptep = ptep_get(dst_pte);
> +	/* A uffd-wp marker holds no data, only the protection: keep that */
> +	if (unlikely(!pte_none(dst_ptep))) {
> +		if (pte_is_uffd_wp_marker(dst_ptep))
> +			_dst_pte = pte_mkuffd(_dst_pte);
> +		else
> +			goto out_unlock;
> +	}
>  	set_pte_at(dst_vma->vm_mm, dst_addr, dst_pte, _dst_pte);
>  	/* No need to invalidate - it was non-present before */
>  	update_mmu_cache(dst_vma, dst_addr, dst_pte);
> _

-- 
Sincerely yours,
Mike.

