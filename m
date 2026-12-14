Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0591B606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:57:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=qPluA5B8
Received: by kanga.kvack.org (Postfix)
	id 1E9066B05B4; Mon, 14 Dec 2026 13:57:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C1466B05BE; Mon, 14 Dec 2026 13:57:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0FDA06B05BF; Mon, 14 Dec 2026 13:57:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E2FF66B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:57:24 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 82F7CA04D6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:57:24 +0000 (UTC)
X-FDA: 85543496808.10.4AB86BB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 8C5324000E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:57:22 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=qPluA5B8;
	dmarc=none;
	spf=pass (imf12.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797274642;
	b=smbNOMC5ocTDzKOOcNPFo9k6RDJ9F3M0JhTRjBTnfLA9naXbOAIwLiEdm4nkFqvziUiJcj
	jp95mgwvKFC1OwicVbbRiSxG46mxv1U/uC63qeI6muPEuXGfHoh9PWwZOVwGJo2rdpnTI8
	S1/XxP++e+gwKSuta4agFg4o/uNVeY0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797274642;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=R7TcJs5IyuNps+XU0R5cN8KLxkla2EDRjmz/WpWHgNc=;
	b=ja8jv1qGwvw1n3KsLrfDV8Th0EX/l8qN6GJau4d0GyybKYWdzNx1BpWqWS4s3irYRroH0r
	Ec1TBAK1jX02z5R1NRB1M6nctGfA0bFCP0NsE3ENvnx7+7LN4jLxngAgsznjxL3NAQ3uGG
	FantB3LKIwotWi5EhfSECDjYGidxjK8=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=qPluA5B8;
	dmarc=none;
	spf=pass (imf12.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B0C4641F3A;
	Mon, 14 Dec 2026 18:57:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A6371F00936;
	Mon, 14 Dec 2026 18:57:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797274641;
	bh=R7TcJs5IyuNps+XU0R5cN8KLxkla2EDRjmz/WpWHgNc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=qPluA5B8Bj5StW3EZtbPr/IEFqKANbnGhjmHhzqaeqM9yQew+zcAkMqCj4p7bVrX2
	 hr0cUhP42bxz38QobDO+c6IBYhPybXWcO1yYT2hW8J1RA+uZbXnabYB9uVD1o71UN8
	 B1P+3OJL/teyQDbDgRBTqeYLFkMnAA8tvybtO/wA=
Date: Mon, 14 Dec 2026 10:57:20 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Uladzislau Rezki <urezki@gmail.com>, Mike Rapoport <rppt@kernel.org>,
 Alexander Gordeev <agordeev@linux.ibm.com>, Vasily Gorbik
 <gor@linux.ibm.com>, Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-s390@vger.kernel.org
Subject: Re: [PATCH v2] mm/vmalloc: Acquire init_mm read lock in
 vread_iter()
Message-Id: <20261214105720.8bba26739b704f6482180ecd@linux-foundation.org>
In-Reply-To: <20261214183458.976462-1-hca@linux.ibm.com>
References: <20261214183458.976462-1-hca@linux.ibm.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: gx7biqgp4j1384maa99er9jg8djqnm75
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8C5324000E
X-HE-Tag: 1797274642-74286
X-HE-Meta: U2FsdGVkX1+tHKEkux1FV73pJvUBtDeXPGGb5GRfelFan8glBZUB3hTk5Ovxo/spRICh6M859p9YJSsOcRyxukTeCnFs5+tjBkbyVdtGRgD7bXQAifd+VWCkbevCXg0A4tPtqJZTHU3X7HYv5r5c5RL3ksBNOotVfrWymbDI4RiqQs5rpwwYKM7KIhw1WrjPM6WuBOx39gi1l8ucL/dw5iSfs3bBoWdXx2YbXBn7rdvp9QdKNx/MKr+hpsZfbNmtN0gr0ZZHmb5QZmnYLOFapNxDSIZLFdqddPivOePLAyY1ZHDIGWQc+qhhW7UOCpaCZkOUMsEa27AC5x7drAQM1oXnWKvwFzqgLginmK4x8qAipDl/mAVX9ENY7JvKWL/JcrQz2KcZDsJHuRLCVuEtddIJgDeaee66GQpkK+fYJAPytmCRPXk6g4/WdSlk4dCz7S0isT8FKRHFTLqGWE5vfooP7WxdPZdxf8Lqr8JwmnNgl9R1Mu9NHAu9Qj4YhuOc9dmsbxHFsg0HOdlCweuo+4QXqAZRZLBpIHwsuPHkKQC1QdDgIiTC9V08kEeyYmOV3aYnG1cLYLzwADCGIlfU9MvKPNqNPwMLgSI9L8GE5EMNWg2RamdJtyvivYBKRl0y+RS04yVTg/zThCQQzoHfadVkbNr6ArRLpcYDaDodFF9BnNLmTsB2cdbfQEiWmHPLsfdo8EJzGzq4w/EX5mDqqR+e4hlxchTNPeO+GPzERce72R+CpJ7gXbtAvgM2IpaHmjzqucbluwAMkD1vBXRFJtx4IPCqCsN/mWhRwWqM54xp9cvkAJdKhHQm2D5GwXgUEdxfjzneNZqn+SGI8mTs6xboykw1c1D9LgAf6PakB+oc/Az8ZNpO9b3Ux32SftlllYvmPn8uPkO39YLZzCGvM71c+jLHJYOuCjlx2gIXlq/mSVqmwLxyRGtA4bfxEAZFqBBPYNoBEG1hQmQdddo
 vOkpk+Nt
 aBOhpXB2BdbvvTA7dDVZMwIWWPSLEZ51ckGyTu+e1Uw301yqEiMi3Coin3FCkVpSF6Dewbi7i/fG1bQX9A7ly0O7eiFriI9Hy+h1sSQJCbdGM5NiB01AW4EoiA4dwn61KDA8LIYrhyAufzAN4xCsPCqJPF82o+rMwvyo6991Xs0ucghicSRtnEXxEau9YbAhO5TVNwY7pW6620NReTRZDSO2xOrvnaOg0oxLJWYqqdGQFzva6NNIaamAmbl4JLEZfvKfI23ZqL0TEHmwEEJRZHZKpH3kUGPFRBFpuejIVdLFvYyPobe/A+eCjqAq9DTyxNmg6AE6jqIFuodgLCtvf5Hvhi0C54Xzv38bhK/51/cn39pPclhX4FroP9TsGSg3WYcnkdAtcRvrc6ROe8x4dUoW1/tVwWnl/Og4gucYYGe3KyevhNIGRz9hpS1BAlxSIFrDZGEdfPsCP11pmxKZPszcVe5P6GcPH96u6roEgfiVf24ceRwr4cP35l/SujB142z5C9QuiRoe/uoz5bCIoN4mivQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 19:34:58 +0100 Heiko Carstens <hca@linux.ibm.com> wrote:

> Reading /proc/kcore calls vread_iter(), which walks kernel page tables
> via vmalloc_to_page() -> __vmalloc_to_page() without holding any lock.
> 
> Concurrent page table modifications, e.g. via set_memory(), can lead to
> use-after-free races when page tables are collapsed / freed.
> 
> This was reported by Sashiko [1] on a patch series which enables large
> vmalloc mappings for s390:

Seems this also affects x86:

"A race needs a concurrent set_memory_rox(), such as a BPF program pack
or a module load, to collapse a vmalloc range while someone reads
/proc/kcore"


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

I'm thinking no cc:stable.  Race is tiny and /proc/kcore is 0400 and
requires CAP_SYS_RAWIO.



