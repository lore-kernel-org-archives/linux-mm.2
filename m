Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 22DE7606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 12:29:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XxECoDcx
Received: by kanga.kvack.org (Postfix)
	id 8121C6B05B9; Thu,  3 Dec 2026 07:29:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C9646B05BA; Thu,  3 Dec 2026 07:29:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6649D6B05BA; Thu,  3 Dec 2026 07:29:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 38F946B05B8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:29:36 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C01CB1A0627
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:29:35 +0000 (UTC)
X-FDA: 85502602710.30.2CF5182
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 235BA180007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:29:33 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XxECoDcx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796300974;
	b=JtPl4yApr4ZZXbwRVfR+iAT5TOoHMu1cpqcYhPViQkNWbPJSCP0+OmXYZHPuWQnNEhEnUB
	fh2qmWTDLmRpEJbyXWHvnGRl9SJ+PSsyb0Q+I6tmIkiJFPAnEIGzrf/pJjNIB0CcRpQWeZ
	Oes2MClTKqvzWhbj26epcLOQTmmeNLo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796300974;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qKNC6kpuRbvZw2F4KcjmQQQ17OovyBztu0EVqy+dR1Y=;
	b=nDPwpLBJ1HCR1YiH35/QZHN4p/oaNnVQyYBQPaICWAEA3+ZhHrA9PKobDIaQQ33UHSTpcj
	//wjl3q6f3yKN585x2VxpFJWaETy9t4M6U0pV4U5jjiDYBc+ksjFs0W2KRnsuyjbElmXQ5
	brr8g7hZYKsogxLcoYwoestZDvka2rM=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XxECoDcx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 73F57408CC;
	Thu,  3 Dec 2026 12:29:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BB3D1F000C1;
	Thu,  3 Dec 2026 12:29:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300973;
	bh=qKNC6kpuRbvZw2F4KcjmQQQ17OovyBztu0EVqy+dR1Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XxECoDcxE5i5PzeZLrj8NaFtE7zutPDsj4f9CIDKL7CeT9w03NQqhbz15VhXo1/jP
	 HUxdaXZ4wVEaC+sqSZTeUrrskKzX+IAGBfwiCFsarNf0nwGuQqvFXUm+6TDrJuZ6c9
	 V5lJ310lSmFtii/SXVyTW3TtZjuRMwIjiCk0sH5Q+/8qpIscpD2MD75YfPEpxh1ZK2
	 Lhk1hpIsupUIQk8KpoH5JhDR67R8jCjO+z3yBQeUHQriJ2JRnpukO3N/fPhD9xyy6w
	 Y1+CBHzSDC9mfO2RFetuDbK1VQH2XdA6RPJcNkqtm78wXbhR54msHKEhkJu2HXXzZm
	 Hmb6RPZi20kyg==
Message-ID: <sashiko-outbox-247746@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 23/35] mm/hugetlb: check EOF for UFFDIO_COPY and
 UFFDIO_POISON
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Muchun
 Song" <muchun.song@linux.dev>, "Oscar Salvador" <osalvador@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Hongfu Li" <lihongfu@kylinos.cn>, "Jinmeng
 Zhou" <jinmengzhou22@gmail.com>, "Mina Almasry" <almasrymina@google.com>, "Davidlohr
 Bueso" <dave@stgolabs.net>, "Naoya Horiguchi" <nao.horiguchi@gmail.com>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Vivek Kasireddy" <vivek.kasireddy@intel.com>, "Mel
 Gorman" <mgorman@suse.de>, "Hugh Dickins" <hughd@google.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Dave
 Airlie" <airlied@redhat.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "Andy
 Whitcroft" <apw@canonical.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Barry
 Song" <baohua@kernel.org>, "Andrea Arcangeli" <aarcange@redhat.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Pedro Falcato" <pfalcato@suse.de>, "Jann
 Horn" <jannh@google.com>, "Guillaume Morin" <guillaume@morinfr.org>, "Yang
 Shi" <shy828301@gmail.com>, "James Houghton" <jthoughton@google.com>, "Rik
 van Riel" <riel@surriel.com>, "Harry Yoo" <harry@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Peter Xu" <peterx@redhat.com>, "Sasha
 Levin" <sashal@kernel.org>, "Kiryl Shutsemau" <kas@kernel.org>, "Christian
 Brauner" <brauner@kernel.org>, =?utf-8?b?U3RldmVuIFJvc3RlZHQgKEdvb2ds?=
 =?utf-8?b?ZSk=?= <rostedt@goodmis.org>, "Hongbo Li" <lihongbo22@huawei.com>, "Gregory
 Price" <gourry@gourry.net>, "Zi Yan" <ziy@nvidia.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Rakie
 Kim" <rakie.kim@sk.com>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Matthew
 Brost" <matthew.brost@intel.com>, "Byungchul Park" <byungchul@sk.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Andi Kleen" <ak@linux.intel.com>, "David
 Rientjes" <rientjes@google.com>, "Joern Engel" <joern@lazybastard.org>, "Aneesh
 Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, "Gerd Hoffmann" <kraxel@redhat.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Chris Mason" <mason@kernel.org>, "Jiaqi Yan" <jiaqiyan@google.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-23-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-23-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 12:29:31 +0000
X-Stat-Signature: 6ftb1pn15yxt89oj8fkk4peznponfkqy
X-Rspamd-Queue-Id: 235BA180007
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796300973-28136
X-HE-Meta: U2FsdGVkX1/C9Yr/x4yEGe6PML3b7kHkSeu48kLIPiSK5j7tJHV5xhIhLRter1WWXgxnIfewh0cHF0a7wOH15SnsLYi6NVuHDjLMF3Hl1yb9c5xEmIT3Zd3/Kmc0g3WO0ehA6W7MrVOc2A5E2RRmQR10QPsHXljTMC9byXiedS1lATvBTCpkgy1QNPwtIX4Rz+TOZa3zc2CvkDt/IULqfKq00nGV6g1UwPBcD93hPXwR3f2dJTOM1PRh+01aHTvaAUuN//kb7MUCsnHynlbdzQmTr7NTzyLXsJWLnNymD5Pv6WIYDY4b6kvqa6LI1DeXqvGhfKjvSbEfUBmMZQP/ESwR1UKftBY0Yc84dC5r8dnc2c7pIccddzPewMNXlsU+DNJL8Ei3OMGe8OZU/oVhm70v7p+iVvj3ySknifaeroa7xCdG3gColknQtmh9sllOLpeueUqGBacP8cdwaGAkqqyYlOPTZFjvlnXrtODWd0GM02VnjQ400IFILRQt7YX88K7291myoM9RiZZdJOymJauPIAk/YUNFsG0udSvZpoLPpk8AadLcy+epP8hsIENYT6EZ37cVz0C3/25JSkxHSpTwqvUiHltc976/PB1vJ2laSSqKRp2q7W8G3P4NHtO8byHxFipnbqNBDVuIV6qj0X4cleCtif7mgR/+10h3hekYxHvRyY/fxTIWfmPHaeu5yg194zqp460fOZhDhzmY90j2lOB2Fh+c+FhU/Y+6utbLit2n6lZ1V3yjkjZFIXnliw2tDaSAXCJeQsIY5u1h3JySd0FnluFe2qcshsHkx8JIrPiwmcC/No6KwDa8jOGShk56ZO8UCjjUPzPjrBlcdgbF2WIkSjQ2rOEsotMQ770dLKHLq+7rJROh6Nb1lruIKJyRGHUW4wVLuVxfXKIoLh2hRGnIvEBcj2EU3xpImHa0WD6J5gN5Dv8UwbHzvaaBxszUbVyemsIMho6Bw67
 FJFWCy3O
 zzFstlsycdJ5i69zRX9dtPnPZDUdW5NowBkOU037F7R/YIIcXPS+wHfsMbgHa2CNExwzP8ZFYD+2YPu92WwLUy1JI/4ZQSFtdxH16ID4KyvYYVVqx/ISJSS95M+mWpQ5qcRki+8tr34PqOk+zXTmpMqqUNEEaRn91yiA4go+UFfqcLqG+bMxAttOSOZZzzwWx3l3fEbxAjIOT2tXv9a3eyjMoTgWIguRUU8k7eIfVUUSy4ZPdpd8FqkdHrjY4Q6cNrSK6BwSOx7tL0xP2VTyMwgd1DY74G+G4y5wRadUQZIauPoNjWUxFd8F9ADnUydTR7HIe2qacCjieQ6pjceH996eCt9p7SiiVtmOeRdLSDhpVmNquE0zO5EL5rdfWay3ZqGs5cJ2uLugzFgVzG7QGdkpJAmqWL2Onsw0F7/VVL+VWF8eYbMBYk+vEr3E7C92ZTJIRKrQ5ZaFnQjQ0e1TbtTMFJRqEqSqiAFA6kvSz2FL2Y42W/C9LJu5nMovoKJRyAoGEsDz9RP6afS5bm8GKDZ8fzvrpfrrqktogk5eXQN/Pjor+s6USPEoDUwnlE8JdIeQuYngd5Ga4A0DphJKIo2Lw6R7I/4YnscCaGz1ge5RE6hODShJn82joo5Cu8j5i6RVfh7urN6AXLoEofnu9N9gZkkQMkPH1r25J9HTmFECQqwU7WslJKWuYpXgTXPeuGrbIeBNcASiwgKoSmFpMbWDcB9bradARgK2i88GftnYgMO8fsxZkLMsfvh9cowkMXYLPr4KbyrT9c1GRwEvYmNrPNJ33neWSEUvXKbsPN+NYECJx7CHFEW6C/dB0RlQDmun/Q3VbvVo//XX1/G0xjMJcQT7YDqGY4oWBurJTNh0r78myfw5yTRpmekJMpbILD+hLmEynS0JHLp43HCk1N9DPMfQOhneGWuvlTZfz9ievDvakq2OKKWmpbaKAqPZj6jl2BTwZKM3N7fKiMhQBRPpuz/1R
 +6leA6PF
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
- [Medium] mm/hugetlb: MAP_SHARED UFFDIO_POISON can leave poison marker
  past EOF
--

commit d6d01fb801c8f68f26cd739daebebd40d5e13f59
Author: David Hildenbrand (Arm) <david@kernel.org>

mm/hugetlb: check EOF for UFFDIO_COPY and UFFDIO_POISON

This commit moves the EOF check under filemap_invalidate_lock_shared() in
hugetlb_mfill_atomic_pte() so that all UFFDIO_COPY (including MAP_PRIVATE)
and UFFDIO_POISON operations check EOF and hold the invalidate lock until
the PTE is installed.

> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index 105cc2840f988..a23d36e7b8e93 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c
> @@ -6559,13 +6559,31 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
>  	bool folio_in_pagecache =3D false;
>  	pte_t dst_ptep;
> =20
> +	/*
> +	 * Check EOF and keep truncation out until we mapped the new folio or
> +	 * installed the poison marker: truncation unmaps or removes it
> +	 * afterwards.
> +	 */
> +	if (!is_continue) {
> +		filemap_invalidate_lock_shared(mapping);
> +		if (!hugetlb_pgoff_valid(mapping, idx, /* partial=3D */ false)) {
> +			if (*foliop) {
> +				folio_put(*foliop);
> +				*foliop =3D NULL;
> +			}
> +			ret =3D -EFAULT;
> +			goto out;
> +		}
> +	}
> +
>  	if (uffd_flags_mode_is(flags, MFILL_ATOMIC_POISON)) {
>  		ptl =3D huge_pte_lock(h, dst_mm, dst_pte);
> =20
>  		/* Don't overwrite any existing PTEs (even markers) */
>  		if (!huge_pte_none(huge_ptep_get(dst_mm, dst_addr, dst_pte))) {
>  			spin_unlock(ptl);
> -			return -EEXIST;
> +			ret =3D -EEXIST;
> +			goto out;
>  		}
> =20
>  		VM_WARN_ON_ONCE(size =3D=3D PMD_SIZE && hugetlb_pmd_shared(dst_pte));
> @@ -6576,19 +6594,8 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
>  		update_mmu_cache(dst_vma, dst_addr, dst_pte);
> =20
>  		spin_unlock(ptl);
> -		return 0;
> -	}
> -
> -	if (alloc_pagecache_folio) {
> -		filemap_invalidate_lock_shared(mapping);
> -		if (!hugetlb_pgoff_valid(mapping, idx, /* partial=3D */ false)) {
> -			if (*foliop) {
> -				folio_put(*foliop);
> -				*foliop =3D NULL;
> -			}
> -			ret =3D -EFAULT;
> -			goto out;
> -		}
> +		ret =3D 0;
> +		goto out;
>  	}

[ ... ]

> @@ -6757,7 +6764,7 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
>  	spin_unlock(ptl);
>  	ret =3D 0;
>  out:
> -	if (alloc_pagecache_folio)
> +	if (!is_continue)
>  		filemap_invalidate_unlock_shared(mapping);
>  	return ret;
>  out_release_unlock:

[Severity: Medium]
Can a concurrent truncation still leave PTE_MARKER_POISONED installed past
EOF on a MAP_SHARED VMA?

mfill_atomic_hugetlb() holds hugetlb_vma_lock_read(dst_vma) across
hugetlb_mfill_atomic_pte(), so filemap_invalidate_unlock_shared(mapping)
wakes hugetlb_vmtruncate() while the VMA lock is still held in read mode:

CPU0 (UFFDIO_POISON)                CPU1 (ftruncate)
mfill_atomic_hugetlb()
  hugetlb_vma_lock_read(dst_vma)
  hugetlb_mfill_atomic_pte()
    filemap_invalidate_lock_shared()
    hugetlb_pgoff_valid() =3D=3D true
    set_huge_pte_at(..., POISONED)
                                    hugetlb_vmtruncate()
                                      filemap_invalidate_lock() (waits)
    filemap_invalidate_unlock_shared()
                                      i_size_write(inode, offset)
                                      filemap_invalidate_unlock()
                                      i_mmap_lock_write(mapping)
                                      hugetlb_vmdelete_list()
                                        hugetlb_vma_trylock_write()
                                          <-- fails, skips dst_vma
                                      i_mmap_unlock_write(mapping)
                                      remove_inode_hugepages()
                                        <-- no folio, marker remains
  hugetlb_vma_unlock_read(dst_vma)

Because __vma_shareable_lock(dst_vma) is true for a MAP_SHARED hugetlb VMA,
hugetlb_vmdelete_list() calls hugetlb_vma_trylock_write() and skips dst_vma
on contention.  Unlike MAP_SHARED UFFDIO_COPY, UFFDIO_POISON inserts no
page-cache folio, so remove_inode_hugepages() never revisits dst_vma to zap
the marker.

Subsequent accesses to the truncated range then hit
VM_FAULT_HWPOISON_LARGE instead of an ordinary EOF SIGBUS, and extending the
file later leaves the stale poison marker in place instead of faulting in a
fresh folio.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-hugetlb_fi=
xes_2-v2-0-9bbeabb555d2@kernel.org?part=3D23

