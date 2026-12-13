Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F1B5D606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 08:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0n/d33c
Received: by kanga.kvack.org (Postfix)
	id EB7706B00EF; Sun, 13 Dec 2026 03:27:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E68526B05B1; Sun, 13 Dec 2026 03:27:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D7D646B05B2; Sun, 13 Dec 2026 03:27:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B73A56B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 03:27:34 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 1ED56A8C15
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 08:27:34 +0000 (UTC)
X-FDA: 85538280828.25.C86AC56
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 6CBB01C0009
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 08:27:32 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="L0n/d33c";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797150452;
	b=fc6+xOUUDfeuQB1V24+BotWuLHWkRvjIisrI2HnJ1U5BrsEy91nFoCpTD+K+3CxXA0r+a9
	QWG4Q79KWmHDOV7vahyLi4OxuwqX7UWtpRy29uKnSGhJzKKqO4BrbEQwyOSaBopHVkAKx7
	ZmLFWenqtD3ByReJlLR2yorUKlWh4Ik=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797150452;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VNM+qkgclERkkewkJVLLZAa2zXSZxWEUd8x7wx0wSuo=;
	b=cU43sW/B6EuTsm6tVPMzhFVTNPF2UMtTyAY7EMS7g2CR5jrJbIsNKHEqtC4RO80kF/fmHe
	AoFKT3htIbmIEE9evMzlujrM6WlEH6r8fYNuCp3w5Hh50ceukU3AcvbTKmKDXsKtFrWv/5
	aqSU1QphkyNsnfb89XEAj3Hlb/CC6No=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="L0n/d33c";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 583EF43F0F;
	Sun, 13 Dec 2026 08:27:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02FBD1F00936;
	Sun, 13 Dec 2026 08:27:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150451;
	bh=VNM+qkgclERkkewkJVLLZAa2zXSZxWEUd8x7wx0wSuo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L0n/d33cojtBfGh6Vnmyn2KKClfSN7BAuIID3yqejs5lV3p+SVx3LjBwphO2UTaAS
	 uv+9ooWJLRDv55TnAYv7ZF3LZ6Qph/H6tc0Goq8awr2R2mDEuLrotCRIdIPEYQxYaf
	 EUc6aZ8RP6Gxfk2UGW/tcxg8Y+a+kI6v9/kL9aJBoPSIyPoZSpHkk26+aBWfwDYgHd
	 r1i6u10ZKojojqMCBeNk3SxzB66tZ6kECPrk0T76wsG06lZyu6/GLYmSIdmyaQiRWl
	 BFobD0VCFR4ga2rR4vmV16CNilbt3W198zqbB4zxCsaHhzjHdsEUicqWxDP32f8eyc
	 XAUJBh2hx1t7g==
Date: Sun, 13 Dec 2026 10:27:24 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: Re: [PATCH] mm/vmalloc: Acquire init_mm write lock in vread_iter()
Message-ID: <ax5W7LOWYK4qoN-K@kernel.org>
References: <20261207103311.3071224-1-hca@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207103311.3071224-1-hca@linux.ibm.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: kc5umff3tdkuruupekb8a5o9kt164bp7
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6CBB01C0009
X-HE-Tag: 1797150452-511093
X-HE-Meta: U2FsdGVkX18tuAvM00iOc2J52M4CefD5yy4ecKxgJ9Ks9747AXqXp92k1wWdsbe/+H9yZdX4Ja2DmF5HDL9ZJY92DqifTHf/r50RPCth+ec7ILH/vj24hnZFt5PuRXoOQWtFXbvTFCDNprrpTwQg923tpfGDE0BhuRLvL84zP5fCRJw3UTBPe3D3nKyfCcSaJY18vxvGCWTtA7S3Cig6AetY/wXN//eSG2AeashqLVifJj2QTx/Lkzg2LmahdzpHRqN4/Tf2jcJBtA+9ufo72ErN90HpIAf5+POQWgmure1SM6rAvZWOYlU7atojuh6a6FKavrwoq/WeuMDYKkcH3WmE5v0WIzMURvAZ/M9XVcWTU0Ikk4XXIg6R/gYFdtBjiTswXGUoe6zQfGQRelvCCraP8aPZ4hnF/z1Tp2oGA45I1JrZysei+nMf1GBLFTzotABclS83Uy1Idn3CTrDX+s5kZPnHEDJpuASyMeuLK4492It26j3YPwhw6SFIcOP3NbmvXainzzfvy5nwe+jgTbLrJI2E/MOIgr7Lu6/ytZIvPL/DXmlxEYPxlNweQYIVcAb9gKW++sSZqdCvZnvq5JHun+hugDPpVRjsP+hVkehCE28KJVx2h7NZ6ifr3HJTD9XYxpdxgvXNx2v8awKOXBuCh6WZ2YJlBSNAKi2NjpDLQE7pag2Wb6CUl7plwnaU2l6j6GeKulVCa5yqixBoO5EK4hXFbAnAgwR+Z3163nwMU0NOR1154BF0g1atQ2XNx0UHD+zVyemDdI9XdxBjnsUoBh0clhwJQT/hvYn69ZtHSf5tW6xvCO/QzniP77EjdPY0CkSb9kJpUbqTCtyzsyeS6ZECN7PEI3kBWhvJt6MuvP5X6IWghub316cCDCcoGS2VAdSqlcNsDx23YnKP+1e3z7otxBu8uvdRP7/7JK9hp2l35expEYAIN7F67Kx6EZgqNHZyXxGmtTiHBdp
 +WMFnOne
 RKFx017SEP5aGyWqHsfbUSrZ/+YpuDO0kRZul0ViUM/GbAc/8v/Y4aFO2qs1sBhEnHCsav0snLG7ON1lb6O39DSCPZfOzOcdT4o/+ZfaDktn3hEILQee5loaIAEK7KhBD00Dvc9JIlBh6oAyOnB2DMsvBB7Gmnfvdwh+s9Gb0MEu2zvILiVS6Hi5XfiTPQ0RUoHbwqX8RhPlfFkL8z+a/VXIJbbOrW33X4xI4IxcQx98XniP/f4l2g/HCpDT2E+j+EHCbRc8miOj0B2qw70JmPE8h6MvPhhsi4XRYcKatlsKR5UjyFDhMaAjqJdKkPenrmCmByHD7BrVAOGE7EojDJAy6a1tIbBL1otDFBU/3fcqx7wftKEfxBUmicVF7/3I2q2rbK4CVXlmaJHUqfX378ftg5X9A/++CnH7niqVqob5c0spHLHffu+CGgLesLN5B93tK5pzkyvRPGVuOy3g2xDdLf6YdA8ZNkBeEIUySVK+xJOfLMy3efo9Rg10hKl45KqvtYsgUhFbySuhxEP8WaYJoav0Rj4NsdTu+Fjfuf/QGq1p9uqDqLm3GhNq+NvATYltd
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 11:33:11AM +0100, Heiko Carstens wrote:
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
> Address this by acquiring a write mm_lock of init_mm in vread_iter().
> This is similar to a recent fix in mm/ptdump [2].
> 
> The "Fixes" commit introduced acquiring init_mm lock on huge vmap.
> Therefore select that commit to make it more complete.

Maybe use 41d88484c71cd ("x86/mm/pat: restore large ROX pages after
fragmentation") for Fixes: so this fix gets into v6.18.y?

 
> [1] https://lore.kernel.org/all/sashiko-outbox-252751@kernel.org/
> [2] commit 27c32e553834 ("mm/ptdump: always stabilise against page table freeing using init_mm")
> 
> Fixes: 26444eb71465 ("mm/vmalloc: acquire init_mm lock on huge vmap to avoid ptdump UAF")
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>

Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

-- 
Sincerely yours,
Mike.

