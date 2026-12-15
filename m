Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8B20606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 11:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XkDGvW0i
Received: by kanga.kvack.org (Postfix)
	id 8E5B16B05B1; Tue, 15 Dec 2026 06:47:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8BC4D6B05B4; Tue, 15 Dec 2026 06:47:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7D22F6B05B6; Tue, 15 Dec 2026 06:47:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5F1C96B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:47:12 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id CB9F81605C8
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:47:11 +0000 (UTC)
X-FDA: 85546041462.23.7195E88
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 1FC1B120015
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:47:09 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XkDGvW0i;
	spf=pass (imf29.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797335230;
	b=vOSrFY0wCZmEJPYQK9jojtX/GCgfz8oHe5qSijXDpZaPYKrNPfma1hMq3/AI+37mNRXqPA
	ksOS5q6ldc291zb6ghjntYJ2sn8vR2BG6XWKDQcDrET7lxwYEy56NQC+znx3LpNGmwTzN3
	/+JhoQVaAaj1U6G59ona4m7CibMsIyE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797335230;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DKCj4tIN6lA3Mboyk0oeBLJQlNYbN34x2Q9dhODRcRU=;
	b=V890eWpXidLYppLFXvBdy6Gux91Uo9afCI0eeMPA2Uw2EdVDCSyU5gaso67atp7Ianx6Pd
	fGe6D8xL8Z0QpLHKhrnTs0ETMdf8Bp6hkLaR1acfC86vNFPbBUCAfmyQMlzTVaUNoTK9GL
	9h2obze70VgsPXVcDhWT9e+eQBR9GyQ=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XkDGvW0i;
	spf=pass (imf29.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8B12A40389;
	Tue, 15 Dec 2026 11:47:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45BE41F00936;
	Tue, 15 Dec 2026 11:47:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335228;
	bh=DKCj4tIN6lA3Mboyk0oeBLJQlNYbN34x2Q9dhODRcRU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XkDGvW0iAKBbED0Fh8FZ7QzsQE3ll0Gn+MWbYhjj8G3uQO8ooePqxYZ+GcgGJRJcH
	 EhRXseV1wSfsFoPV1l5IyOdfm7674GKJGWEpKNmRujOKI8SEYb1jZHwAyvLcd+8+/X
	 iuWwokXVHt/ldIzVBLZaj6S04gwYRSX1mM1566tGWwUpYBxQ0sy5CCvvnt/z0jMr2s
	 sVcK0BlaOQZ1SWfbBDjFJg2H4xhFqU4lEAIFnH4HlJFAIoS0wgBICCzj3h5EhFU/Bb
	 C5SK4L1EWv4CxO3rxMNR2cPfUpeFb3sY1r4stIhLOv7GmcgS32Wl3JAwR4a5e1yKAG
	 /rSml56XGVgMQ==
Date: Tue, 15 Dec 2026 11:47:02 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Uladzislau Rezki <urezki@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Gerald Schaefer <gerald.schaefer@linux.ibm.com>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: Re: [PATCH v2] mm/vmalloc: Acquire init_mm read lock in vread_iter()
Message-ID: <ayEosByI0UE3iZ7c@gremlin>
References: <20261214183458.976462-1-hca@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214183458.976462-1-hca@linux.ibm.com>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1FC1B120015
X-Rspam-User:
X-Stat-Signature: 7rfk8ph55177wkrr3wttmi8eruz99axu
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797335229-726902
X-HE-Meta: U2FsdGVkX1+rBmCuR+ezEq0zwIRY3LdXQ5P4pdXrxCQUCsDxO0nY5/gA04gXACiBn83+H279rKXvjIhAnJWKrBWwaFwZjpnJ8BCWhFLjcifym52HsSiUKywQqTLk8PfnkzGv1IuAiACShsmzSr9nedo2dMj8woXTOuU96ufIV3RZBSY4LVIl//OY0WTPs/KGbaaKkwVEWKypsKGAR5M7Kp5SgqrL+MvlvxSUgVovXoI6FKpBxWyUQ01o23b2i41tDW452ALYfMuyc6+JnUggLqbxQVK49JXn3jvi5Di1d4i2DrNao/wM46gaKeKrkqVb0x47jmbwxY8M3KLRdtcRM7U/h6d0Dp5L3fKTJ76tTYjUtDHKy6zG3TuphcpuiEH3gWLPIenwZNcHaOVKs8FgA3hTu0b0LibNJCzuHi8J1mbjnkSVPzQDkUbKyAAwA614UUYeFOZXnGgoT6E/xzOolzVeXBa0jU065bvfcNG/EvXEN9lgepmdCyrUtjPqKHfoUT29DLGf/tVwlq65MXDVZmZ1Wdy38ZjAE/+M0OZpK2Qltn+LCrLgWUdvF7yb4Z8wMPIrMmd9jn9z+m5eljzIfQz6/jGWwscR9ixUso1FsWw64d8ttlYr4ScUHJTt0y+CuMTWR03Rr0WS+ELtECHrIznifvX6yCHrn2xxfdOhUAR8WnqIPCnSxlMa2xzSx/xZohndh1nstV68cietCNRTB9QEoUpJ31/fVzYtEdZSeU92atvyLT7yDaV1dxMxBVlaikhEvO9meHBluiFWDDyM5Vcol9n/jVTMSB1P49uj8TXt/gEIOxFd7RkJPfeSroObVcVzs/jqCXfnwhlr4GnRYKy4hz40r8Qcd01yW+ah7vAy8Xg1T6A7HaFqfUE9TJxjNKJVgF4y4Lcj/FQmwWsajYdnu3EOaCXZX4gmcmYbj39XYmVaCfu0UYdUPOs1uhVSRZiuhob1XFYkk3LoHvs
 Urk7y+wu
 Myn4HP/ZrdkYc94Xbe0vcJwcDaXKIf0Izs4pPBCdZwKST+ayML/Z5P8H5+5XPtaZXjHcZe8WEwetf8oLdL8jyVcJobblvmd27/Be3rxwuCrF4El/5oQJlL3f5IpwbGNnmKyhsG+IPrxdnaZZFIcZ3RecgRPuTKejxwLU5G4ncoKwXbkvpxr8peRJBwA8yQivU4zv+gIuSFiY9ptpeLneByKoRBn3GohgVhPA0bNv3vJKEywzhePYAMZeLh5eBbYueLS9qBhG+Bw17XykWYrt81zrpQ8lrw1fC9Z3b+6BouuqPTueFycFb9iElffGP2ssXTFXTDaFAtcku5e0OV1JXQGkKXDTYMBs8c90Jp5VgMPwgRqspzvG08KdaY7LAEiR/I+RsAFVE/E13Yj+q9RDcEd4Rlh7a+gXIxESt+P5d7EqpMYNpZzSyOoeH/AkAHb5bhwhXks+anVAz/mwgCc0pDsWzFkQwlEwxkqlciTJDWJpjm7LZnc+efCbV9WVUa1OezY7NeqTTWtsZUFM94isJ5kzXURtTPIezRNJ1RDL7AUsNOPTi76Bkvgh4pPopqeY/cfdk
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 07:34:58PM +0100, Heiko Carstens wrote:
> Reading /proc/kcore calls vread_iter(), which walks kernel page tables
> via vmalloc_to_page() -> __vmalloc_to_page() without holding any lock.
>
> Concurrent page table modifications, e.g. via set_memory(), can lead to
> use-after-free races when page tables are collapsed / freed.
>
> This was reported by Sashiko [1] on a patch series which enables large
> vmalloc mappings for s390:
>
> "
> __set_memory() holds only init_mm.mmap_lock, while /proc/kcore reads
> live vmalloc and module areas through read_kcore_iter() -> vread_iter()
> -> aligned_vread_iter() -> vmalloc_to_page() without taking
> init_mm.mmap_lock.  Live initialized areas such as BPF program packs
> (alloc_new_pack()) call set_memory_rox() while visible to vread_iter().
>
> CPU0 (set_memory_rox)              CPU1 (/proc/kcore)
> __set_memory()                     read_kcore_iter() -> vread_iter()
>   mmap_write_lock(&init_mm)          aligned_vread_iter()
>   ...                                  __vmalloc_to_page()
>   collapse_pmd_page()                    pmd = pmd_offset(pud, addr)
>                                          ptep = pte_offset_kernel(pmd, addr)
>     pmdp_replace_kernel(pmdp, ...)
>     vmem_pte_free(pmd_deref(old))
>                                          pte = ptep_get(ptep)
>                                            <-- use-after-free
> "
>
> Address this by acquiring the mmap read lock of init_mm in vread_iter().
> This pairs with the write lock held in the page table collapse paths (e.g.
> cpa_collapse_large_pages()), similar to what x86 __text_poke() does via
> poke_vmalloc_pages() when walking vmalloc pages.
>
> [1] https://lore.kernel.org/all/sashiko-outbox-252751@kernel.org/
>
> Fixes: 41d88484c71c ("x86/mm/pat: restore large ROX pages after fragmentation")
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>

LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Thanks!

> ---
>
>     v2:
>       - Switch from mmap_write_lock() to mmap_read_lock().
>       - Update Fixes tag.
>       - Applies on top of mm-stable.
>
>  mm/vmalloc.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index 24ec24580f13..f918a0dc3ec0 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -4912,6 +4912,11 @@ long vread_iter(struct iov_iter *iter, const char *addr, size_t count)
>  	if ((unsigned long) addr + count < count)
>  		count = -(unsigned long) addr;
>
> +	/*
> +	 * Avoid use-after-free by concurrent kernel page table
> +	 * modifications, e.g. page table collapsing.
> +	 */
> +	guard(mmap_read_lock)(&init_mm);
>  	remains = count;
>
>  	vn = find_vmap_area_exceed_addr_lock((unsigned long) addr, &va);
>
> base-commit: 7e88edffe8d5810a4e2d64e6d46741918ce0ab80
> --
> 2.53.0
>

--
Cheers, Lorenzo

