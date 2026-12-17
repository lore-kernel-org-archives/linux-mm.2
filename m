Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D16B7606A32E
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 14:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAaQvN0f
Received: by kanga.kvack.org (Postfix)
	id A30866B05B6; Thu, 17 Dec 2026 09:12:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9C9E46B05BA; Thu, 17 Dec 2026 09:12:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8DD836B05BB; Thu, 17 Dec 2026 09:12:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6D9526B05B6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:12:59 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id ADA8F1C34B5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:12:57 +0000 (UTC)
X-FDA: 85553666394.08.245BBC9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 1EAD7A0010
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:12:55 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AAaQvN0f;
	spf=pass (imf25.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797516776;
	b=vc9czOKzskENv7skp3nwejPljVeJqEDqmE8zvmF6bF9LhSelP0IsJ+rV6kD67xn+KNkVSA
	6Jr8eHaR27ywHxqkoBpgGuBd4ehXRKpfrBF3y5TC0gfU07mh+smAC4liY82fZ4Pr9zY6Vj
	OEOv5iNTlb8YSuHB6ICuhcg8sOGGehw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797516776;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4Lm7juT0z6ocDJzdcikOQe00X9lXnusaUcYvdC7HtoI=;
	b=V4HXl95LOSUAjk3kXmaf/Z6XbcOuiMNpKtV6q4TTZd69mSB2sTlFZ7qLCgM6zYE6zm6dSB
	DWzFKMMlU/8LWTvQ3V+3TNcPi9wu2GbTi0OfMEtrocbVsD26H7k+R0+e/VSvvdG1b4ujmn
	eb1Sjb93sVTyM2+l+hp2k06Rq4VF/4A=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AAaQvN0f;
	spf=pass (imf25.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7875D618A6;
	Thu, 17 Dec 2026 14:12:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCDF61F00936;
	Thu, 17 Dec 2026 14:12:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516775;
	bh=4Lm7juT0z6ocDJzdcikOQe00X9lXnusaUcYvdC7HtoI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AAaQvN0fQ0nub3Lz7+EhLZNYzQc8wwkfUQGbsFDRFxsf3UTegI6ZSwfkFCp8G2DcF
	 eBPNK5EO8jFk6SqDCk0cbUcZiWw45JmmAXC2tvN/OWe5ZTg0KHmSCtQ1bR2RXtdoZo
	 /t5vhvZK49KIMLAuQp6c5K2lrmY/B0oLHnoL57MUMQVXe0ZgP07t/BCngSMiReA0f3
	 ujdQNIfHgu3MZbNtKppDCFqi7AZ3RIiZ2hMVvs/7+Q9en2YmWRXpv0uwmcqYqSar3o
	 4Je1mb9Z7DbI0DPto5IBhQ/OQ3sJkX/fO/DJpFXeWY2bLKrwGwFxlBADJtPbKusM0N
	 /QDlEnRZ5d36Q==
Date: Thu, 17 Dec 2026 14:12:43 +0000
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
Subject: Re: [PATCH 01/28] mm/migrate_device: don't block on folio locks when
 splitting
Message-ID: <ayPt1KCwifBKhFBC@gremlin>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-1-294d43c772ab@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-fixes_core_4-v1-1-294d43c772ab@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1EAD7A0010
X-Rspam-User:
X-Stat-Signature: a3cybr6zg831pa8jdntut1f9hrdda8t8
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797516775-778509
X-HE-Meta: U2FsdGVkX1+rygrQQrokNllXlvIf/xUrKOUjwDwlrBjwcqUmPusiQtlAGW+6NGB0X6S6YJTat2z6wq9twgunkwBwKwC2vx0dpkEfzIKaZu7ig1udcJwU9z1UadDkx84QPVIZ8S5aZ2RNBzHnxczZCaMqL3uS4OzwxwkpagqjnoreJwD4jSGatf6MGEElwB712ylJlKPzPyEcHYW/znGjEEPTOKSKJFZoQS/v8u0ljuLVYUaXy5NYfedxupnNty+2FfuLoAdU430BUj5G9cpMVaCfjQFbvkhfilXnQGA+hUSGI7vclVADAPxgE0s/NhVyxpqYvoewqr3yChYsZkPROM/BOGGRc3b0nGKZoBCdauL/AO1YbcC1cEh7BASqR12HMUu2fkM66HpeLTKquUifmYnUtE8PA+VplUr7hVeBrnFP0xOlIcL6PMYYYzUAlkE3bzqts1cBcg9kr5EX2L2JGOBDqY59yJdgtzGQkL5wWbC97GOxC5JdiJjKM8YAFASWCPJhO+KGwcLdgxs9tF1tHtdvsj7C8zxT2TsqDxCJNrDRbd83HzP8DxBoWBwb1hb3EZZwWqL6HEISVcpg5aDiY6a+U3RHGMnruqbKFzfANgRH9LVkMC3y+Br5dFgDG4F58t41/7ZZZt5Rknm9Wpf7cFbANEfZo8iYYiAuuujwHYDQywhRZT4jDPR2srFzTZhw2cRmEZVKIJOLNjgjgBrlKvDTeFCD9xCYNEMdM7ktLzhL0+q/U5vCJbCgP86Fo8QlyqcrZPxaLiJck6VtCEouQ06xfb31mAsYPWrHLRBDWhi+vxkxEbTp1cUvzMen/JStawAnGOOuxNQ1pmNo9GbYWn7LKaGBFn2WxPc7IEhDnGj+T6RnYDkkKg9Ms4jYTA7Fe9IoSNtDilAc/CJTr1gQfthgPFPafpZIf88+2hI7FAEShq5c2PvmeJ7pO9IP+u/1gwvnVQZlXmgdEVUFE01
 gRVIO0/F
 XEfDtS5tLyhk5lmzmS3NxbUu6I1c86H0O478TvzNhQjyv0FTZAZcbfb60yL6kj4bNobL4KPkp+eIlLlTv9XLm974yDLKYfrr2Cy8/iKUSVVvFsE2NFS3r+ht7CpgiqYMqlFDuQIw3q47wFVco1uw5kV1SUoXztjff7wv/IZKs6WJp5VanGGl2pE1ynmo1r+7lqGDf3rs6zOUDjgD5GKvO10ufY5MBz88g9+4qzMsFXgusngOFAFCJRVwUbus0DX5+Pbx+TFCJW8DeriY+YbY+ZF1Q+AqbdD/+flGjtDViTLLjREKJkiNGnm0/JIUuc7Yqv5gE+o46AzlUxT6heQmggDYbG9aMlqg5WIq+kgU8J+rNi3b0ytk2HP8zivxWkLqx0mZZAZvYcDQxODIo/+qWYxnLcW18JwOg5lKwlCTX96lU9duZD67Swa8Qsr0fH+gv7znmw8vtsg9cGcpwPPwnd9qCPQnzkQew8TQmlBhZIx68Yzpa+9YPgz6piyZLWlVlHpAqqtHfwocJoHXzmwjmwsvmenM4T/kJb/FUxvf024mr9Wf2Y9sn3W6/DNPpcPaLDUGcX911wWYRJ2BN+SORN9aD1UUngGTy3SBYI8bpWq7QFxMoXGmwJsUiBw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:03:01PM +0100, David Hildenbrand (Arm) wrote:
> In migrate_vma_collect_pmd(), the fault handler still has the fault folio
> locked, while the function collects and locks more folios.
>
> To avoid deadlocks, it only trylocks folios it collects, similar to
> other migration code that works in batches.
>
> However, migrate_vma_split_folio() uses folio_lock() on any large
> folio other than the fault folio. Therefore, a device-private page-fault
> can deadlock with a migration that already collected a THP as a whole and
> now wants to split the fault folio:
>
>   CPU0                              CPU1
>   do_swap_page()
>     folio_trylock(folio_B)
>                                     migrate_vma_collect_huge_pmd()
>                                       folio_trylock(folio_A)
>                                     migrate_vma_split_folio()
>                                       folio_lock(folio_B)
>     migrate_vma_split_folio()
>       folio_lock(folio_A)
>
> No in-tree driver can trigger this as is. But two page faults can deadlock
> the same way if a third thread zaps folio_A using MADV_DONTNEED at the
> right time.
>
> Consequently, both tasks hang while holding the mmap lock in read mode.
>
> Reproduced with a modified test_hmm that migrates larger ranges at once
> and sleeps in the fault handler: after fork(), the child faults on a THP
> while the parent migrates that THP and the one before it back to system
> memory.
>
> Let's fix it by only trylocking the folio, and failing the split if
> trylocking fails. The callers then skip the remaining range, which is
> fine as migration is only best effort.
>
> This has low-medium urgency as we can trigger a deadlock, but the race is
> hard to trigger.
>
> Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Seems reasonable:

Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/migrate_device.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index 3e5bd8a2ee136..d59413d92b089 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c
> @@ -96,7 +96,10 @@ static int migrate_vma_split_folio(struct folio *folio,
>  	if (folio == fault_folio)
>  		return split_huge_page(fault_page);
>
> -	folio_lock(folio);
> +	if (!folio_trylock(folio)) {
> +		folio_put(folio);
> +		return -EAGAIN;
> +	}
>  	ret = split_folio(folio);
>  	folio_unlock(folio);
>  	folio_put(folio);
>
> --
> 2.56.1
>

--
Cheers, Lorenzo

