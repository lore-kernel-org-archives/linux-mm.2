Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 083C5606A333
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:25:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/0tw8h9
Received: by kanga.kvack.org (Postfix)
	id 2B6376B0607; Fri, 18 Dec 2026 07:24:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 28E496B0608; Fri, 18 Dec 2026 07:24:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 17D016B0609; Fri, 18 Dec 2026 07:24:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id EBA4B6B0607
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:24:58 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B897CC03F7
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:24:57 +0000 (UTC)
X-FDA: 85557023034.17.D5F10BF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 18AE0180005
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:24:55 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="A/0tw8h9";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797596696;
	b=37HrVgeIBKZIvcB9u9LDGB3xv3RMkShehgbAE1+6AUh/quD/YUKfPfaRN+nnz0MXdaAWj2
	LNU+f9xcPBVgqmn82GDub49zxSsMsfFukH3LrO11WmTPb01UdX21q4AmZsVAx4aygoUxSj
	fKsUDo30DgRgW5O2Y7F4QY9o+euzFgQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797596696;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f0N6Db/jsaFSY5coI2jV62Hv7fa/dD+teD8+81MTdSs=;
	b=g7seLkAOmi5cQO6zZ29blAg+8QYmpd5cTNfKcjUx5Wj2/fxfrEAplzAtu1/ZkNVaG447Ip
	KrW2lE4okQ4ki8G6K3QoO8+0NRmaSkp4wc8MoGaroYAhvo1Rn68F9JGSpDFG2LkQ7YsyNc
	ocw5SV91HpysV/UGVFgaddqXBQk4S1w=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="A/0tw8h9";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 50D96447BB;
	Fri, 18 Dec 2026 12:24:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E693E1F000D9;
	Fri, 18 Dec 2026 12:24:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596695;
	bh=f0N6Db/jsaFSY5coI2jV62Hv7fa/dD+teD8+81MTdSs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=A/0tw8h9M7Ea1mDYT1xccJw7Trc7MNZ+O7EOM15Fqn6dLZyGhDKBgRu4ef3SrVh0x
	 qR0tLqk6I++anrcYd2apWa/s1nfV1X7C1p4j8NoB+HYvXB1d0fF8CmFFm77QofHMBz
	 pxszU5+SHd4thikcRg6+b4mHgfJ4FGrIzWcQqGJuwrH8/AeAhuaE6PEHRfkg70lAyo
	 yAN4d4H5jIvdjxa+zoxNgCwE31p5r8z6FqOBKRIIcxf9H/PDRP+98dmOsBdyGfNW4r
	 hbbd/PHy3cYVWaOHYEMf4BloWzMC6NBIazRXvL/I3H/RVh+2XVw8K/5EoZ+GF0q17B
	 LNgcubYfWicqA==
Date: Fri, 18 Dec 2026 12:24:38 +0000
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
Subject: Re: [PATCH 07/28] mm/memremap: remove the KASAN shadow under the
 hotplug lock on errors
Message-ID: <ayUi_fln7u_-TIqd@gremlin>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-7-294d43c772ab@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-fixes_core_4-v1-7-294d43c772ab@kernel.org>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: w3t644km3rresh875mh7k5enfnoqrrut
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 18AE0180005
X-HE-Tag: 1797596695-244600
X-HE-Meta: U2FsdGVkX18yZ4zacQvAT/nPkI8B/QiBhTcjSKxvP0gyIe/FM21nAe+QtpM5oWqd1Zf4R7a1SYm9GDIQ/G1KSbLo6S/aCkq8o1ViwvFBxWfddor4yFTjBAzsF+pAAWEyCQ/+nAuDoQy5jmqOAsHbU3hI1RGYgQZFsHn6QSCsB4x9NKEUn02t6mXjWpy/8VrpyutzBX2dJLjkAxGJIOnmLn9LxmeQoiAPKIg2RZkBqW2g+z0kfrol0dBJ8wFYznVd5U7agNnAmibDyEzOih87KdGZqLRuMFLP01c8OEqJbwb2FHwiOVg0kJVNkWRXAFLj04f8vbP6RlxoynDzyjMjdo+s+FS7aR+eVmbov5mF4E5VV4npf764kApQZGHf1pKvOiGUt0VCUNilgvi6X0frnL0eWXG/nyGThV5eHvPOJH1Y/nrlzAcB7nw6y0QLqRF+l4Ie0iiKu7+yQOv1yCoDnp/iDuQXZRXr7stuTpbXQnLivre0U/nMJ6azf9EnZwtTI9kQdZE8IxEs6b4f7haeIWAEYem05yw0wm6xFJTomh9XTJeZVZNHsRn/bIqMZQhtMJNem/RZg9BAScKxCrBPB9BL+vK80xZA0VHsropq/btIN1ulTsXdTegzsb4yHdptN5FewBo0m6Fn40aJyfcWnB5vptcw0lXt7H3wdB+O/KqLF/UBrhT+qWOwBb7z694++c+xQj8FDlGKNb+Scb1BqFrjPhPuAujvcYH1L3A1qfnQF7JZRNq4Or+NWTz6/k+GUHY4XWr3C7GuWjWOjO+sFfmBsEed7KqScJ2rkj/vP+EckGSEYUSmggcsSFo5IzBz4MH7vQdPFHoawBMXu0X4kTTnb/kaazyOVFW9PKxv9ZWubyIsdZqKtVFT5l0aWMAK4a2vmoRA6j0O0CwQ/XLS/njjJJc3JGkkURX99VKcj52pPTaBK4LQ7h6vaK3W1RldOnfYrLeSVsoPNeaJQAs
 k98yyigJ
 D/2ZdKLDJ00FjRtn2HLAOOn8MwNFnaWZSD8Ov5lA95fPBCvCDJMz63tdGN6eph5sXBi85kR1druJM0ebgIyWV3GCPdKzXonDfGn0T8hnoJwqxkgAzAghLcIkIv3JalDHGz981sLpPafUFLh0YB2GDS4flaX2d/XlvDh5fWnSmWXfT/ZFgZwbBND/eAKdQSerMUO7r7fRFlaV6na/b0nngGQAdwj6UyaNZ+OgKMqoD2lxit1zHIqVUOm/HCfx86mHHT9/FY3AR/ouFAxqhuATUB1vxGOKWLFG+xMqt7hSY1oXcE9EtS4gKnUBaoInyaHIt2r9yBkKnk8+lZXzukYW+lV8xrIQ/Nr5gH+wFYYJfYhnVJGCnZjB037zK4OFtDfxlmHhfDr03pFxrVC7poH/it0FUWCXybSf7hQHnqe6cM6mfDjOveuFYJ+llgXu0nVBN1yLYvy3VYppYtNmsRSKEIE2D60RmojViivU2tIwB2Gds6hLjgLUNZsXXHGvUFlP9MJbk+g5s/6hcgwrSe5s/pe+xoHVN3rf6ZLnGuDGRYh4urfhgCaK6J7E9JTFnDBDm6fZkMWDe73yNx/c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:03:07PM +0100, David Hildenbrand (Arm) wrote:
> pagemap_range() adds the KASAN zero shadow for the range under the
> memory hotplug lock, and pageunmap_range() removes it under that lock.
>
> However, if arch_add_memory() fails, pagemap_range() drops the hotplug
> lock before removing the shadow in the error path.
>
> Consequently, kasan_remove_zero_shadow() can free page tables while ptdump
> walks them, or modify them concurrently with other users of the hotplug
> lock.

Ahh, good old ptdump!

>
> Let's fix it by removing the shadow right after arch_add_memory()
> failed, before dropping the hotplug lock.
>
> This has extremely low urgency and was not reproduced as the setup is
> pretty special. No need to CC stable.

:)

>
> Fixes: 0207df4fa1a8 ("kernel/memremap, kasan: make ZONE_DEVICE with work with KASAN")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/memremap.c | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
>
> diff --git a/mm/memremap.c b/mm/memremap.c
> index 96e61b93469fb..d5510b133a394 100644
> --- a/mm/memremap.c
> +++ b/mm/memremap.c
> @@ -220,6 +220,12 @@ static int pagemap_range(struct dev_pagemap *pgmap, struct mhp_params *params,
>
>  		error = arch_add_memory(nid, range->start, range_len(range),
>  					params);
> +		if (error) {
> +			kasan_remove_zero_shadow(__va(range->start),
> +						 range_len(range));
> +			mem_hotplug_done();
> +			goto err_kasan;
> +		}
>  	}
>
>  	if (!error) {
> @@ -233,7 +239,7 @@ static int pagemap_range(struct dev_pagemap *pgmap, struct mhp_params *params,
>
>  	mem_hotplug_done();
>  	if (error)
> -		goto err_add_memory;
> +		goto err_kasan;
>
>  	/*
>  	 * Initialization of the pages has been deferred until now in order
> @@ -247,9 +253,6 @@ static int pagemap_range(struct dev_pagemap *pgmap, struct mhp_params *params,
>  		percpu_ref_get_many(&pgmap->ref, pfn_len(pgmap, range_id));
>  	return 0;
>
> -err_add_memory:
> -	if (!is_private)
> -		kasan_remove_zero_shadow(__va(range->start), range_len(range));
>  err_kasan:
>  	pfnmap_untrack(PHYS_PFN(range->start), range_len(range));
>  err_pfn_remap:
>
> --
> 2.56.1
>

--
Cheers, Lorenzo

