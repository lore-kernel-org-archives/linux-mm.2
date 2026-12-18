Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3AD25606A337
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VdSa0Prl
Received: by kanga.kvack.org (Postfix)
	id 1BD266B05EC; Fri, 18 Dec 2026 07:00:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 193FF6B05EE; Fri, 18 Dec 2026 07:00:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0AA096B05EF; Fri, 18 Dec 2026 07:00:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D62FD6B05EC
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:00:18 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4E46FC0750
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:00:18 +0000 (UTC)
X-FDA: 85556960916.11.3F4474B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 9A9902001A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:00:16 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VdSa0Prl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797595216;
	b=KyzsKaqjjVeUJ9JWHgL7r3b2LOzW2Ufip5kjybB3tr8x7kI2vbVh3NDCNLREkw3XoyLT9H
	BFlFUFZ3IWoluShFpVWW9VkwBfQj667AfoJRceFjXXSTEexBJoeZoT3WuOh/1bCXUJvtTc
	m1hAHhHjzv71hS5lwmR3V8eMc7AgUjs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797595216;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ie5UaAzh5kh5l8trgqr514PWojHAIc6Zj/6/d0Tfwbc=;
	b=JbS8Lng9TmSVe8pPivzIQ2ULF43qtzkQEtFesOim09Nsys4gc0Z9RY/qPQnSFYkWrQp6sy
	aE+4HhSigg+uHcBc87A4iWiut8Ir+CbyXk9LBtZncB5zfqmO59/MzUIOqy8YYbDpquIRi/
	pGjDvTR4uzgrPWzkFerN0oqBhpuxfLs=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VdSa0Prl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1CF8162709;
	Fri, 18 Dec 2026 12:00:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A77D01F000DC;
	Fri, 18 Dec 2026 12:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797595215;
	bh=ie5UaAzh5kh5l8trgqr514PWojHAIc6Zj/6/d0Tfwbc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VdSa0PrlkBYvikChHkB4AfGENudW6toRkVD10jgvoUeKnKv3aFcbIVrQF1WIKhbYS
	 R//3b9B3FaSBDe9BZJItrhoRZTdiZFTAgCzdkM8Asu/oPuwEwFpk++Q5JOobQtUWPl
	 XwZgME6Eutkcsn1H7M9EXb6Nm45WH47TFpZTMZRti/1kgCXW+Dsu/UY1AoRheKQAj8
	 /o/18zvO+t1qNFhfydGdEjebbkOzwBqcV0Clo2mB8t30nLG47imayArvF4wtyk2eVn
	 EwRIuZ7D9s/6WRBizYkdWGKpixUIMDlolf03Nux6yYxRs4VO6zvKdHDS730tbb5lVL
	 9B+EExTC2r3Kw==
Date: Fri, 18 Dec 2026 12:00:03 +0000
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
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH 03/28] mm/migrate_device: fix splitting the fault folio
Message-ID: <ayUgEAK62VUFj7gg@gremlin>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-3-294d43c772ab@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-fixes_core_4-v1-3-294d43c772ab@kernel.org>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 9A9902001A
X-Stat-Signature: uzupsfb4rgnrourtnwm9tqi5ttspkdq5
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797595216-101487
X-HE-Meta: U2FsdGVkX1/JRVlPNd5jjx845O+HpdNgKzlq+fp/EHhOyRlccP+aggiwuLvZdl3/vh6wb07ILCTgAzllyMLqK3+8JIAqbqMqifVxOkLqAwp38arJHb+PKB9hppLA7hXC5zxuyjOC+mnqKhQzBdLb9MwSpRdjvpUboR0JWlvDkiY8FuxoHYA7Ia+jdLlwt55id1505bIn0DllSpCdZL/QLGhcVPx2+e5UyuY8xqkuzJt31ZiuERFNN1g+5jAZlWjXUEjCx9n5m3APlR82M7UAXcU232A0Vp0iRhB5IV5LvHo7no6SO1GG354lJLfSV3qs4p/Ryo9zYd+5C3u1mqyi9xuH4QeT08CC/JKCbD3tY4fam0/bODhTHd1LEbLaQG7vb9me7t+EENhTSRe1qhF3ea84rczVMqxf2Eu7fCxNdbcSzZqoEDvTt1LmxFVWaiWe4mdnkmoK1vg8BtXXqG6qLt75nlI318x2yFglAEh1lFyXIJAXrUJaRGpEayzyrcvUno0HzCze/LrZxx42uoUx8gUqVRI0hLCcqFIjMWkBfq2WXTv8PBwnIovaN9XTabCaCymucJUW8tvI3Qbgg+CiE1NRxflXikLronPfGUIunJ4HC9XDUoksBi+sBZTQMYAJyqUk9v2bxNoK4PgdNCeKdrcsr3qxHiYtVALvwymWugY0YOa6Ns5tls4rMMedsJLerYHKdkNVbCEpzo527zQUNKQ5hJXNbvf7f2rNjQqTX/9pemLY8cTeTvIztSezT/TzaX8y5uQsSlb4uGkrvp3F8sZVdyQ4BgdMArTlcJXZ3bycmUDVVFzuyQqR4V2gS8DzHH0Hp/5YzRNTKUd7IcHOcsQXJ6p8ovxs/4y7LFowiB3Vb0oQlYDruEgijF3Q4N30958eYQ2K/vVSXL+1MguRgpKM/HmPSCTMf15WpPryJbTh1qRAusmDjxR3acYK++qrlNfoI4kk7L4A2AfzeQu
 jTYfrTkg
 UBzn58ZiC2Tb1EByieu7gPfHNWiEHm6p/L2X3ZbQ0ddP8cjfgzIQLyvaDj0C0H9/933xN/SMOkvE1GcETuLjerbRwmPhketvr7NoSJzgtKPbIPQxHNV5avSplqIAHBWlnGf8URIN66xSE/9acOG20KJBbvVHx9IVQwQZE3lXj3AHrdG1Ddpsl0qtOPR+UzGVGI3C+vUGwfjPuvZFuEqxz+fOcXxEogjekr39B4mD3H8pq20rJaSySgaGUl+UmZibRBpzI9nsAig7v4Vm7xUH5DjWWW0RZkskS6Cytrv5BlSCtiLgslMbuhQajU+85E7Fy4bSaFJJutMjFuY5KNXuTh9NfdwudWUZumskvWs0a6z4tlK+3gXikeT00+ngPG4mG5W/VGUjQ2DHIU8YwS1EQzvHUaMlnr/ZljjWy4xxDCipJc9JAowi4dnCVXtaHDjy9bAGqsWbjr00+xG5LM3DTu3tsfd0b/xwppjobxiHmLaOqLMDboZN9Qb3TSSEnTXcJZ59gfDCI2JVXuRZxmsUe4YhmngqF2tmH6Fxq0VwgfsZp4Xw7cd9T72qrl15YxCb0BbrH52vG/tfzMQTev4qhvMC0od/EpGBgeIyZzFDYHvDxo9eJtl6Jbc6toQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:03:03PM +0100, David Hildenbrand (Arm) wrote:
> When migrate_vma_collect_huge_pmd() cannot migrate a PMD-mapped
> device-private folio as a whole, it tries splitting it.
>
> However, the fault handler already holds a reference on the fault folio,
> so if we take another one, split_folio() will just fail. And even if it
> succeeded, the lock and the reference of the fault handler would not move
> along with the fault page. We really must use split_huge_page() on the
> fault page instead of split_folio(), like migrate_vma_split_folio()
> already does.
>
> Let's fix it by splitting through migrate_vma_split_folio(). Then retry,
> so migrate_vma_collect_pmd() looks up the fault folio again. Retrying after
> splitting makes the check for pmd_none() unnecessary.
>
> In migrate_vma_split_unmapped_folio(), drop our reference temporarily
> around the split; the lock and the reference of the fault handler stay
> with the head page, which is the fault page for a PMD fault.
>
> Factor out lookup of the fault folio from the fault page in
> fault_page_folio(), so we can reuse that.
>
> Reproduced with test_hmm by faulting in a device-private THP with
> HMM_DMIRROR_FLAG_FAIL_ALLOC set: folio_split_unmapped() fails with
> -EAGAIN.
>
> This has low urgency, as no in-tree driver migrates only part of a
> PMD-mapped device-private folio on a fault, and only test_hmm falls back
> to order-0 destination pages. No need to CC stable.
>
> Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
> Fixes: 4265d67e405a ("mm/migrate_device: add THP splitting during migration")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Looks sensible so:

Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/migrate_device.c | 41 ++++++++++++++++++++++++++++-------------
>  1 file changed, 28 insertions(+), 13 deletions(-)
>
> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index c7c7752657298..4f2f9f5576005 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c
> @@ -73,6 +73,11 @@ static int migrate_vma_collect_hole(unsigned long start,
>  	return 0;
>  }
>
> +static struct folio *fault_page_folio(struct page *fault_page)
> +{
> +	return fault_page ? page_folio(fault_page) : NULL;
> +}
> +
>  /**
>   * migrate_vma_split_folio() - Helper function to split a THP folio
>   * @folio: the folio to split
> @@ -86,8 +91,8 @@ static int migrate_vma_collect_hole(unsigned long start,
>  static int migrate_vma_split_folio(struct folio *folio,
>  				   struct page *fault_page)
>  {
> +	struct folio *fault_folio = fault_page_folio(fault_page);
>  	int ret;
> -	struct folio *fault_folio = fault_page ? page_folio(fault_page) : NULL;
>
>  	/*
>  	 * The lock and the reference of the fault handler stay with the
> @@ -222,14 +227,17 @@ static int migrate_vma_collect_huge_pmd(pmd_t *pmdp, unsigned long start,
>  	spin_unlock(ptl);
>  	if (!folio_test_large(folio))
>  		goto done;
> -	ret = split_folio(folio);
> -	if (fault_folio != folio)
> +	/*
> +	 * migrate_vma_split_folio() expects folios other than the fault folio
> +	 * to be referenced and unlocked.
> +	 */
> +	if (folio == fault_folio)
> +		folio_put(folio);
> +	else
>  		folio_unlock(folio);
> -	folio_put(folio);
> -	if (ret)
> +	if (migrate_vma_split_folio(folio, migrate->fault_page))
>  		return migrate_vma_collect_skip(start, end, walk);
> -	if (pmd_none(pmdp_get_lockless(pmdp)))
> -		return migrate_vma_collect_hole(start, end, -1, walk);
> +	return -EAGAIN;
>
>  done:
>  	return -ENOENT;
> @@ -250,8 +258,7 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
>
>  again:
>  	/* The fault page is in another folio once its folio has been split */
> -	fault_folio = migrate->fault_page ?
> -		page_folio(migrate->fault_page) : NULL;
> +	fault_folio = fault_page_folio(migrate->fault_page);
>
>  	/* [start, addr) is collected if we get here after splitting a folio */
>  	if (pmd_trans_huge(*pmdp) || !pmd_present(*pmdp)) {
> @@ -608,8 +615,7 @@ static unsigned long migrate_device_unmap(unsigned long *src_pfns,
>  					  unsigned long npages,
>  					  struct page *fault_page)
>  {
> -	struct folio *fault_folio = fault_page ?
> -		page_folio(fault_page) : NULL;
> +	struct folio *fault_folio = fault_page_folio(fault_page);
>  	unsigned long i, restore = 0;
>  	bool allow_drain = true;
>  	unsigned long unmapped = 0;
> @@ -981,6 +987,7 @@ static bool migrate_vma_split_pmd_one(struct folio *folio,
>  static int migrate_vma_split_unmapped_folio(struct migrate_vma *migrate,
>  		unsigned long idx, struct folio *folio)
>  {
> +	struct folio *fault_folio = fault_page_folio(migrate->fault_page);
>  	struct rmap_walk_control rwc = {
>  		.rmap_one = migrate_vma_split_pmd_one,
>  	};
> @@ -991,7 +998,16 @@ static int migrate_vma_split_unmapped_folio(struct migrate_vma *migrate,
>
>  	/* Process all PMD migration entries installed by try_to_migrate(). */
>  	rmap_walk(folio, &rwc);
> +
> +	/*
> +	 * The fault handler holds a reference on the fault folio. Drop our
> +	 * reference for splitting.
> +	 */
> +	if (folio == fault_folio)
> +		folio_put(folio);
>  	ret = folio_split_unmapped(folio, 0);
> +	if (folio == fault_folio)
> +		folio_get(folio);
>  	if (ret)
>  		return ret;
>  	migrate->src[idx] &= ~MIGRATE_PFN_COMPOUND;
> @@ -1374,8 +1390,7 @@ static void __migrate_device_finalize(unsigned long *src_pfns,
>  				      unsigned long npages,
>  				      struct page *fault_page)
>  {
> -	struct folio *fault_folio = fault_page ?
> -		page_folio(fault_page) : NULL;
> +	struct folio *fault_folio = fault_page_folio(fault_page);
>  	unsigned long i;
>
>  	for (i = 0; i < npages; i++) {
>
> --
> 2.56.1
>

--
Cheers, Lorenzo

