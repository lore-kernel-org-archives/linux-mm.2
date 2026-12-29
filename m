Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17094606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 18:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DQkHh7cG
Received: by kanga.kvack.org (Postfix)
	id EB5776B05B2; Tue, 29 Dec 2026 13:35:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E660F6B05B3; Tue, 29 Dec 2026 13:35:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D54A56B05B4; Tue, 29 Dec 2026 13:35:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 95BEF6B05B2
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 13:35:58 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 01579140946
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 18:35:57 +0000 (UTC)
X-FDA: 85597874796.14.B628BD4
Received: from out-23.mta0.migadu.com (out-23.mta0.migadu.com [91.218.175.23])
	by imf02.hostedemail.com (Postfix) with ESMTP id A9EF58000C
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 18:35:55 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=DQkHh7cG;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf02.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.23 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798569356;
	b=gOFCI4kca1Uq9H1JXgbi8FT8aoj4Rij7UXUliFet8EuNkhV33diIHKI2vFtDJ0zu37d1Cr
	dUQS491XN58uxT2K1vTW9/WZ+j3BW8xj881EzGybVMR+GTQCxw8FSdgsCpD71X3t2Yh9Jy
	Ri6MibcQtjritMIB2Jbxq0fesA4do4w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798569356;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NxGQjpAP49qnGQjVonsK01+XfDdIU3H11+ezGNr54Ns=;
	b=ioCZHnxDhKOkehcXqkcQ9swDWOwZaJJu2ItBqjeD0dLsqCBx1SJyXut4RLy0fQiShFxYHr
	i5Vf5gUcUo2tI20cwKXZo/W+tAGLcJM8AbjdABxZUsOLcYzLN2wunposwUU480N2WbqhHG
	TQuVkiQdvnKgOrN0HRUfjv+L+eDtbdE=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=DQkHh7cG;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf02.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.23 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=cMC2fPpSou3cyK4iCNhiNzr9gvZRffBr/Yj5ssAqwyg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798569353; v=1; x=1799174153;
 b=DQkHh7cGNa8f4L2rqocXymX081Zm+H8alAqPLM6ZcslFLJFNSFLqJ3LvV+LhpD79Txjo+HdB
 nFLhIYJXWy5eAw16CD3go/sp9eoLZkKXifgmKW7A1PIMrQM4y5ZamzaDUW+6mXsI1pky2MQV1uq
 +MBJe+XSSuBrEGXzHdmCliSQ=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id 626fb8cbd591fee9;
	Tue, 29 Dec 2026 18:35:53 +0000
X-Mizu-Trace-ID: 626fb8cbd591fee9
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Zi Yan <ziy@nvidia.com>
Cc: Usama Arif <usama.arif@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Hugh Dickins <hughd@google.com>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Barry Song <baohua@kernel.org>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Byungchul Park <byungchul@sk.com>,
	Dev Jain <dev.jain@arm.com>,
	Gregory Price <gourry@gourry.net>,
	Harry Yoo <harry@kernel.org>,
	Jann Horn <jannh@google.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Matthew Brost <matthew.brost@intel.com>,
	Nico Pache <nico.pache@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>,
	Rakie Kim <rakie.kim@sk.com>,
	Rik van Riel <riel@surriel.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org,
	dri-devel@lists.freedesktop.org,
	nouveau@lists.freedesktop.org,
	linux-btrfs@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	amd-gfx@lists.freedesktop.org,
	linux-cxl@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	nvdimm@lists.linux.dev,
	linux-mips@vger.kernel.org,
	linux-sh@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH for 7.6 23/26] docs/mm: document procfs and pagemap behavior for non-rmappable pages
Date: Tue, 29 Dec 2026 10:35:45 -0800
Message-ID: <20261229183546.2500940-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261216-add_pg_folio-v1-23-ee31b3b253a3@nvidia.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: A9EF58000C
X-Stat-Signature: xhagcifzi7g9fopnt48ujxi4a7afg59i
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798569355-344505
X-HE-Meta: U2FsdGVkX192ELDTrTRoGxKooLlOYCFgqKHjEhbYRUn0Gajth2MwJGumqvKhyOtlp1xrBrxPEHYmivcpyf0KrV00bQcASBsfw1uLvDeS4WUG+FgwADYmZXFLMumCK+b9PIIZ2oX1yWiazBXK6cMv0ArgJeHUAQFfHn2APewsQMfm53OaeVgtMpYUikTBud2E6C3n5LLHO9TECe6OnhocNKR5gI1XjB0JAqiT9w53vFkOZqHsc9W9H0V5I6XWwhrqkupBfLYYu+MzJeB557Bc96dFD02dMUrhCl4kxUZVSQx18uhE66cvYvwRiyD0/LnBasgodUCtsQbnZtfuHWPf1GNk/IlquG0yGc0aCYWqT4crY5V2mz6EGBM8r7QMD8vfsqR4XCl0VV8dHtK76PH4K5dL/aobhrgmIngt+TwfZUCecQFGItRhXBvGdAj8xP589G5tBUmbBYzcSEXrnhkpCUno1ywCrt3/bECmkStwQrIiaeFcS4AT9o4VBHjj8MoH0fK8yezXX0V7nyo+K9TaOtd1TGlx55d0vz9JBWbOnezBSOtMXFtbOD+UsJSAXB/bkzlLjqtPfYTH/jQpN249SWKibiToJyGMPthkgFJOFxyAcqRVTQdbHp2FQo7Uw+Eifg36VwvdWuow8stoTRHE748vF9TT991dP33btBAtsbbHgypmhGMdoH0YM6nA53mBaOCSyLMPGHmxG1CxnLOiL9JrvZKfWCpxgV6Kr2ltqvl0YO+uVfNxET0AR5OE0AzrZirUcZiYRydK/LR0j4bcLhFSWbh2FSTu1YBQLhsQEC76D+ApAccktvrdv5Fcqd6TTMepBtUsDoRA0qFzOcrptmbOrCoqVEXWWM2J+/JaT6DqFRrRyN3+IJkK6FUkv2TcoCaMsiE829gh+HmxsiGxewyuCbaK1BuSXMsOZBkJHY949EmKeej22HiQw5ctHdEK3zT4SLokREGk9eJeuvK
 pqp4xG9i
 rxguIfi+kFV7CiKH4ml7p6wNvQJscbOB4XnCl1CBRz5NhT2PW6U8byEkCoIK88K+/CriwOKnXJtNSQAGkHidIyRN3/KS4VYkks8KvNV7RtKRsnLAs2rRV5L7dHII8stKE763ED6QxdaAx6DlbAt9lEmezOAqhO8BVpyTrd1HCcDCDoWl4AhpYU3NJmbfIVY50ytgPwA4gys5jHeESwd4sTXtLdw/zP+9mrCpQhu6KMHzmypbBYNV2x5ic36eBE02we6pCY7AoFcsL+NcF9SmcFWAidG3II2AJzxTCeyeAYH0DtDAsIBfCVCPtWN/J1iYyEQ4uICgf2C2ubxyYS+gjvFvLjxr+Q4BDQyDyk81qhuyPIidqVdPpgnh4YTYinPm3/3mXcwiK4y2wB3wVE7u1ifc3aYRP2YGp6Frw6Yb9TbpU08P8U5siEPGErZaTHmhq3cuPWE5w0gCIot1sX45obkZCC42Dkn2BZ0R1l5HJUNnlSeIAoJBHfb5uc7RFESsjJy0aAVYIZNrHk8nIqve0Y6xdoIwRcFzPB6HjazL0EYP493wbiws9F0CDDrooIfnk3Bd36lypQh7oCs/QyoYbR3UlkO5ABW/WSYvU3vhWqAftdaDhYoqBQIG4ctfPPJ24a9+MRHk2/e4Ty6djsm8XVZ0lq6hDwjoUUfj8CcKKUs286htrluKVg+h0l1xNrtQD0RfDhp8+C9Bo0cnsWifg9DF740osYeXVHC+JglVpYOb3euY9yqmy5KJKnahfVzwBpBMB9wmQvO7t/dGGNuoALNI4hu/wlnebbIz2Ezo+h5EuQOelynfbuDNV0g425ittTPn6QLpRmQFEZz+dCUMx60pMB+skixAcbVYiD+JVdj1DXW6BQggbsaa9FsMxokQw2Ms8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 15:03:14 -0500 Zi Yan <ziy@nvidia.com> wrote:

> Pages that are not tracked by reverse mapping (PG_folio clear, e.g., vDSO
> or driver-allocated pages mapped into userspace) no longer maintain a
> mapcount or contribute to NR_FILE_MAPPED.
> 
> Signed-off-by: Zi Yan <ziy@nvidia.com>
> To: Andrew Morton <akpm@linux-foundation.org>
> To: David Hildenbrand <david@kernel.org>
> To: Jonathan Corbet <corbet@lwn.net>
> Cc: "Liam R. Howlett" <liam@infradead.org>
> Cc: Vlastimil Babka <vbabka@kernel.org>
> Cc: Mike Rapoport <rppt@kernel.org>
> Cc: Suren Baghdasaryan <surenb@google.com>
> Cc: Michal Hocko <mhocko@suse.com>
> Cc: Shuah Khan <skhan@linuxfoundation.org>
> Cc: Randy Dunlap <rdunlap@infradead.org>
> Cc: linux-mm@kvack.org
> Cc: linux-doc@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-fsdevel@vger.kernel.org
> ---
>  Documentation/admin-guide/mm/pagemap.rst | 12 +++++++++---
>  Documentation/filesystems/proc.rst       | 13 +++++++++++--
>  2 files changed, 20 insertions(+), 5 deletions(-)
> 
> diff --git a/Documentation/admin-guide/mm/pagemap.rst b/Documentation/admin-guide/mm/pagemap.rst
> index f000296e5ab37..b48960de5d272 100644
> --- a/Documentation/admin-guide/mm/pagemap.rst
> +++ b/Documentation/admin-guide/mm/pagemap.rst
> @@ -50,7 +50,9 @@ There are four components to pagemap:
>     process. Bit 56 is clear when any page page of the larger allocation
>     is *maybe* mapped in a different process. In some cases, a large allocation
>     might be treated as "maybe mapped by multiple processes" even though this
> -   is no longer the case.
> +   is no longer the case. For pages that are not tracked by reverse mapping
> +   (e.g., vDSO or certain driver-allocated pages mapped into userspace), bit 56
> +   is always clear.
>  
>     Efficient users of this interface will use ``/proc/pid/maps`` to
>     determine which areas of memory are actually mapped and llseek to
> @@ -62,7 +64,9 @@ There are four components to pagemap:
>     (e.g., THP) is mapped. In these configurations, the average number of
>     mappings per page in this larger allocation is returned instead. However,
>     if any page of the large allocation is mapped, the returned value will
> -   be at least 1.
> +   be at least 1. Pages that are not tracked by reverse mapping (e.g., vDSO or
> +   certain driver-allocated pages mapped into userspace) report 0 even when
> +   mapped.
>  
>  The page-types tool in the tools/mm directory can be used to query the
>  number of times a page is mapped.
> @@ -183,7 +187,9 @@ LRU related page flags
>  9 - RECLAIM
>     The page will be reclaimed soon after its pageout IO completed.
>  11 - MMAP
> -   A memory mapped page.
> +   A memory mapped page. Not set for pages that are not tracked by reverse
> +   mapping (e.g., vDSO or certain driver-allocated pages mapped into
> +   userspace).
>  12 - ANON
>     A memory mapped page that is not part of a file.
>  13 - SWAPCACHE
> diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
> index 8696359b06498..5c7c4c3337fd0 100644
> --- a/Documentation/filesystems/proc.rst
> +++ b/Documentation/filesystems/proc.rst
> @@ -525,6 +525,11 @@ average number of mappings per page in this larger allocation might be used
>  as an approximation for the number of mappings of a page. The PSS calculation
>  will be imprecise in this case.
>  
> +Pages that are not tracked by reverse mapping (e.g., vDSO or certain
> +driver-allocated pages mapped into userspace) do not maintain a mapcount.
> +Such pages are accounted as "private" and contribute their full size to PSS
> +even when mapped multiple times.
> +

This makes the vDSO show up as Private_Clean in every process, so it looks
like memory that only that process uses. Could we account these pages as
shared instead, like smaps_account() already does for non-present entries
("maybe shared, but not sure how often")? That would also match pagemap,
which never reports them as exclusively mapped.

>  "Referenced" indicates the amount of memory currently marked as referenced or
>  accessed.
>  
> @@ -722,7 +727,9 @@ size, in KB, that is backing the mapping up.
>  Note that some kernel configurations do not track the precise number of times
>  a page part of a larger allocation (e.g., THP) is mapped. In these
>  configurations, "mapmax" might correspond to the average number of mappings
> -per page in such a larger allocation instead.
> +per page in such a larger allocation instead. Pages that are not tracked by
> +reverse mapping (e.g., vDSO or certain driver-allocated pages mapped into
> +userspace) do not maintain a mapcount and are not reflected in "mapmax".
>  
>  1.2 Kernel data
>  ---------------
> @@ -1191,7 +1198,9 @@ Mapped
>                files which have been mmapped, such as libraries. Note that some
>                kernel configurations might consider all pages part of a larger
>                allocation (e.g., THP) as "mapped", as soon as a single page is
> -              mapped.
> +              mapped. Pages that are not tracked by reverse mapping (e.g.,
> +              vDSO or certain driver-allocated pages mapped into userspace)
> +              are not included.

Does Mlocked need the same note? mlock_pte_range() now skips these pages,
so an mlocked KVM vCPU mapping, for example, still counts in VmLck but no
longer in Mlocked.

>  Shmem
>                Total memory used by shared memory (shmem) and tmpfs
>  KReclaimable
> 
> -- 
> 2.53.0
> 
> 

