Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4DB5A606A332
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 11:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8vUHX9b
Received: by kanga.kvack.org (Postfix)
	id ADF7A6B05E7; Fri, 18 Dec 2026 06:58:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A90BE6B05E8; Fri, 18 Dec 2026 06:58:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 97F146B05E9; Fri, 18 Dec 2026 06:58:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 703BC6B05E7
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:58:02 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 3228FC01C3
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:58:00 +0000 (UTC)
X-FDA: 85556955120.07.B7EC4CC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 7FEBF1A0007
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:57:58 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=A8vUHX9b;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797595078;
	b=DP2fEE0z1vRCvEiGhNvs0Zns3kns6Tz46/UEzhnejLZaKIp/40if4/382T7BgnPLqVMqJR
	btBYjGOV/ZWJ3ZalAA7g0HgcxQo/sAguw46BKLuR9qBQmv8gMoP3CDAfuWFBs8EGOhqwB9
	JHN2Dhal3/7gkZUx860GnUPn7Hhdu9E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797595078;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NOl3RZ++aXAMBwU8zIoD5HRmkU9Ew1CjQ9AEbjSEWZY=;
	b=Mmk852yd1uwEvfpT4iYBku1ZoQix2bbKaXblAJJTsEU/9N0qcMkvxr2lnCBaXsmC04hdzn
	1UEMVTtNdO7ibpLKOTrtgdb9I1TaRUnd4YJ1tIG2612CiQYavQLUY7tCXzJq7j7z6HQc9Y
	6RjxPx/mkYOgGmfs8PszUBNkccd+gUY=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=A8vUHX9b;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A23F043EB0;
	Fri, 18 Dec 2026 11:57:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 433D11F000D9;
	Fri, 18 Dec 2026 11:57:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797595077;
	bh=NOl3RZ++aXAMBwU8zIoD5HRmkU9Ew1CjQ9AEbjSEWZY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=A8vUHX9bcW48ugES+v5hJq8p4865iwgpTKX120aFcr/JvAXcUSN06FO3jLDJilMSY
	 p+5KOkcgfDL4M9WC/mHdXN894Nlc7pY4ZBv8zz6HD+CL1IqbgrjVU5s4db2fa2eD77
	 wnhYEjrXmI+ByI54fq7MUzj1SE2Az9xZWkf9+1VHw72zenmbwN+6Ar/Ymi4rROG28Q
	 vr+CnGz6dIziyHQFkOXk3Mn8goZ+1PfiuGsPsNWwPNyiIVOMEajL2VE4cs6BFXNRrU
	 A8kiUNlhckzURw8QCkutUEtGgqF81OUjZX6C8K3UYh1fcr7IY84D8wf/xt1oyLpZzH
	 xgGiprOTwmX5g==
Date: Fri, 18 Dec 2026 11:57:44 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>, 
	Xiaokai Ran <ran.xiaokai@zte.com.cn>, Oscar Salvador <osalvador@suse.de>, 
	Dan Williams <djbw@kernel.org>, Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Suren Baghdasaryan <surenb@google.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Hugh Dickins <hughd@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	John Hubbard <jhubbard@nvidia.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Naman Jain <namjain@linux.microsoft.com>, 
	Michael Kelley <mhklinux@outlook.com>, Roman Kisel <romank@linux.microsoft.com>, 
	Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Jens Axboe <axboe@kernel.dk>, 
	David Howells <dhowells@redhat.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Jan Kara <jack@suse.cz>, Muchun Song <muchun.song@linux.dev>, 
	Dave Jiang <dave.jiang@intel.com>, Steven Price <steven.price@arm.com>, 
	Rakie Kim <rakie.kim@sk.com>, Mel Gorman <mgorman@suse.de>, 
	David Rientjes <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Wei Yang <richard.weiyang@gmail.com>, 
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org
Subject: Re: [PATCH 02/28] mm/migrate_device: split PMD migration entries of
 all processes
Message-ID: <ayUfqsAP2ATaX9ur@gremlin>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-2-294d43c772ab@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-fixes_core_4-v1-2-294d43c772ab@kernel.org>
X-Stat-Signature: 9ro6jouy4yeg78dcptt6acj8j676m6yw
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 7FEBF1A0007
X-Rspamd-Server: rspam07
X-HE-Tag: 1797595078-241223
X-HE-Meta: U2FsdGVkX198j60eRnKr3H35tJNK3jDRr2oXXwdD6w1eMucgTFPZpy1O2ZFe+i2EI/UGcIuakjfKB3XV0iY7K9SFaQMtx1JXRPGOI1VJG4Fs8m/Qz+mD8A4RBd+VqZI8DbhHZDbv/novwaZBxgYVXy530I8tDcfYI4+XIlCfM/XfaL+YTJ4ecDqCNjKexu8ADxI/aEOsMo1IpkzKISjPfAPV5D9+NkjXvs8tH6n/H1hcSngljfu9HJwewmiyJDGJiwW9XXs7oF21ijLwjjArISxVi0pGfhGBoHANV8UeuP1NkK3I+HyHax9pnuPxixMp2J30EuCYXKr72AaLiLnhga8AIgYkqyQoNzpePEBj9bNctroczslNmzg09UPsyuCAjKrPa5G/t1yroyKngxrRGnEWawBJ8kqfh9ePk/Zdn6uOmpibhpTfiIEWdUyiUmmgUFmjR8HH9BKfMx/G/4wstCqRlvB21RA4ET/EdaE5XpOMzRrN+TTZaTHkanYpuD968TqmjlTc84z2+uQLVMp+Fb6qfofLo0wqBtAbebiUzpwfnyULHcywG5wF6pLtgm4+F1DAO8sHyhQ+OFFTtBYJnlc4v0BAW4AwQKZmCQjsfLQy6tCpGJ7O/N9bTGiFGgjV1F5WYylWpM7HLd3mZrG1dG5S1u17pmDbJezFQFBgaSQqvZm5xtqpmDWz6DqMser3JQ4R7/92zQZgDtNlmagZ/nswKXUcWCaVQ+uJ5dCeZzA0qLA+UZLPSVNQbRQMm+vbBGqI6Idx2OXIDN+utprxZ4qEXmCPOU4eMcE/IxSnxzogxrgkQS42CHZAw59u54ngz3ySlO1r4u6bF7eV/+B7VOCyDXCnoN8lphoTe4vOm0F3xcWEfKJYywt78EBfDFrxR6aix9GAqiSSPOa2mxFOiI5Ieu87IpK3OxKbgnHuPl2ea3zhETrUsriz5+SeFzum73k8PVW6Qy8p8aIlTvq
 ef95aO/w
 1DJEudM2gRXzgz2+RWlkTtx2qWvy31kQny7nxfA1Ommq5909C0R2WDEQv1fbOJ5PlifinU/KwtAjq03TuKzISKobgS6bParEhLSMtRwpXqxhOVOMfRAmjGoN1K6nQJKzFUyacaMuHWiAOZmPKcmDVRct9dyl3G5hg7gQKzMXpzLYu4RapJG8LYye1GRNuU1/R5+xTt7omrKeffuC+adHeewpBMFYcEorq9kLz+zWC1F2mcIrnWF5XyXXMIrWiyuS6ac3DE8jzmoCtuG7nwArk816z+l+RFAl7RuDDtQ1v8txnwFUd0y4zBoyMdPa9R3JDtt2H7pVpe0t0qFEY0ISlHNOJWhvc3gtSL9vAq30b1nKJ/3iQ8Za668QzIEaAHldIMJxC8Unll5kT2I/5sq5IRX2A+0mPRJWpwA7/n2kDtKMS9tS/0U3NJMcs5qKkrzArLsQey3cdkjokxxLuP6g+omwrnc+b9aSSssZetCWgddTzgRT1jeadWkEW5gpf6G71mGu4Vx10z2b4Q7Y8QJW6xA+4auhWa3anCBiix+ookS20bin3nbv/gVrXwk0a6WokvZPVMBsjIpCPidPbljcgKtpwpempKaCEhyluA7ZCgnfHHJICc+FIELEHBg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:03:02PM +0100, David Hildenbrand (Arm) wrote:
> Ordinary folio migration allocates the destination before unmapping
> the folio, which installs migration entries. If it fails allocating a THP,
> it splits the source folio while it is still mapped, and only afterwards
> unmaps the source folio.
>
> Device migration, however, installs the migration entries first, and
> the driver allocates the destination pages afterwards. If the driver
> falls back to small folios, migrate_vma_split_unmapped_folio() splits the
> folio and the single PMD, but leaves PMD migration entries in other
> mappings in place.
>
> If the THP is shared with other processes, for example, after fork(),
> remove_migration_ptes() then finds PMD migration entries with a folio
> that is not pmd-mappable, triggering the VM_BUG_ON_FOLIO() in
> remove_migration_pte(), and installing a PMD that maps a small folio.
>
> Let's fix it by splitting the PMD migration entries of all processes
> through an rmap walk.
>
> Reproduced with test_hmm by migrating a THP shared with a child process to
> device memory with HMM_DMIRROR_FLAG_FAIL_ALLOC set:
>
>   kernel BUG at mm/migrate.c:377!
>
> This has medium urgency, as it requires migrating a THP shared with a
> child to device memory and failing to allocate a destination THP.
>
> Fixes: 4265d67e405a ("mm/migrate_device: add THP splitting during migration")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Looks sensible, so:

Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/migrate_device.c | 30 ++++++++++++++++++++++--------
>  1 file changed, 22 insertions(+), 8 deletions(-)
>
> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index d59413d92b089..c7c7752657298 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c
> @@ -964,16 +964,33 @@ static int migrate_vma_insert_huge_pmd_page(struct migrate_vma *migrate,
>  	return 0;
>  }
>
> +static bool migrate_vma_split_pmd_one(struct folio *folio,
> +		struct vm_area_struct *vma, unsigned long addr, void *arg)
> +{
> +	DEFINE_FOLIO_VMA_WALK(pvmw, folio, vma, addr,
> +			      PVMW_SYNC | PVMW_MIGRATION);
> +
> +	if (page_vma_mapped_walk(&pvmw)) {
> +		if (!pvmw.pte)
> +			split_huge_pmd_locked(vma, pvmw.address, pvmw.pmd, false);
> +		page_vma_mapped_walk_done(&pvmw);
> +	}
> +	return true;
> +}
> +
>  static int migrate_vma_split_unmapped_folio(struct migrate_vma *migrate,
> -					    unsigned long idx, unsigned long addr,
> -					    struct folio *folio)
> +		unsigned long idx, struct folio *folio)
>  {
> +	struct rmap_walk_control rwc = {
> +		.rmap_one = migrate_vma_split_pmd_one,
> +	};
>  	unsigned long i;
>  	unsigned long pfn;
>  	unsigned long flags;
>  	int ret = 0;
>
> -	split_huge_pmd_address(migrate->vma, addr, false);
> +	/* Process all PMD migration entries installed by try_to_migrate(). */
> +	rmap_walk(folio, &rwc);
>  	ret = folio_split_unmapped(folio, 0);
>  	if (ret)
>  		return ret;
> @@ -995,8 +1012,7 @@ static int migrate_vma_insert_huge_pmd_page(struct migrate_vma *migrate,
>  }
>
>  static int migrate_vma_split_unmapped_folio(struct migrate_vma *migrate,
> -					    unsigned long idx, unsigned long addr,
> -					    struct folio *folio)
> +		unsigned long idx, struct folio *folio)
>  {
>  	return 0;
>  }
> @@ -1166,7 +1182,6 @@ static void __migrate_device_pages(unsigned long *src_pfns,
>  	struct mmu_notifier_range range;
>  	unsigned long i, j;
>  	bool notified = false;
> -	unsigned long addr;
>
>  	for (i = 0; i < npages; ) {
>  		struct page *newpage = migrate_pfn_to_page(dst_pfns[i]);
> @@ -1240,8 +1255,7 @@ static void __migrate_device_pages(unsigned long *src_pfns,
>  					goto next;
>  				}
>  				nr = 1 << folio_order(folio);
> -				addr = migrate->start + i * PAGE_SIZE;
> -				if (migrate_vma_split_unmapped_folio(migrate, i, addr, folio)) {
> +				if (migrate_vma_split_unmapped_folio(migrate, i, folio)) {
>  					src_pfns[i] &= ~(MIGRATE_PFN_MIGRATE |
>  							 MIGRATE_PFN_COMPOUND);
>  					goto next;
>
> --
> 2.56.1
>

--
Cheers, Lorenzo

