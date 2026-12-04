Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6736D606A330
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 13:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lV2L1jgK
Received: by kanga.kvack.org (Postfix)
	id 7B5636B05E4; Fri,  4 Dec 2026 08:00:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 78C856B05E5; Fri,  4 Dec 2026 08:00:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6A2816B05E6; Fri,  4 Dec 2026 08:00:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3E7046B05E4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:00:23 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C43BAA7ECE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:00:22 +0000 (UTC)
X-FDA: 85506309084.25.8158C2F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 1AB5E100016
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:00:20 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lV2L1jgK;
	spf=pass (imf14.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796389221;
	b=QI/ETYnFh+i9RF/5Vk+lj63gz/iZTh6apmmTthJnWtXtKXjRilyjKojWtoGrQJtfy2vuqK
	16a4q/ZH1k/dGO+Mdof4hCrn2H5iFx6WWpM7OKgL2ht0Gj9VO0SZ9PvKBcXjZpJHWPNBsf
	sS0w2cve732U39nhxu5l60QjP/5ZGtE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796389221;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=374rojk9gTR7v2FgxImu66R0mEYxmLFttT2IpvB5N4o=;
	b=LLXFXx9vmq9KbO79vUHDqGp6yN94bNRudS8lZgjQX3EJRffOVekDp3zISCkQqSwSeDAKyx
	7pS2tzYi5i8bCf9SoprUNaaIW4aDH1gEYTUOlSMv2qnpBOeSpENLzWh87812BhMOuJDfJs
	eSXaojnUNxIjNWXQgm1Oyp/GDwwDYLc=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lV2L1jgK;
	spf=pass (imf14.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 607A744EC6;
	Fri,  4 Dec 2026 13:00:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2442A1F000C2;
	Fri,  4 Dec 2026 13:00:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389220;
	bh=374rojk9gTR7v2FgxImu66R0mEYxmLFttT2IpvB5N4o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lV2L1jgKjFnEE0vxVNwYzkkpG1Api1RXDl7ABqZ4YA7wWmD8mKyhc+1fdlvBOiaB6
	 Oi/g7+TxAv42O+uP3r/1HZmeRbIb3dsWjBVYoHXNLIGsp2u9zo6NWcSFQZmAwH5uJa
	 hBKJZX28xnZiUz+2DnS+11cYDbnQ6FHTZQ90xl9oPr0BOr1aPaYA3JonkFjDPmf2VB
	 q/gq+mWRgwEpjXDHK5HenmnC3owMQcUhfrxIJs5UHBelE6v8I/Rf18o4pysjRkOqTI
	 ISZW9s0PHUQzybwy7Ravs5L9njjgPzgCDwbyG1y29LR+pLHz4tU7hbXRqaeQ6H2OTv
	 jFdnxGx1jltqA==
Date: Fri, 4 Dec 2026 13:00:00 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
	Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
	Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
	James Bottomley <James.Bottomley@hansenpartnership.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, Balbir Singh <balbirs@nvidia.com>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>, 
	stable@vger.kernel.org
Subject: Re: [PATCH v2 26/31] mm/ksm: copy KSM folios at swap-in without
 VM_MERGEABLE
Message-ID: <axK5PqxT4KRUbpG8@gremlin>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-26-9aad65727632@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-fixes_core_3-v2-26-9aad65727632@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1AB5E100016
X-Rspam-User:
X-Stat-Signature: sh5imxas1wd3zqiu6mekin5ckrekioxr
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796389220-386207
X-HE-Meta: U2FsdGVkX18kjzxBaGOJ1F73rjhznZVhZi21EWgR8wpd72fPFidP77m2H6Ys8YvUGyQ3UdMKcS9W4U/sPKLkw+qqNIWhF8ViYOCOJb96UIifwtoDdA3TDkICnUR1PvWPRfNv1Gv0wcFOQJUK86TSrA/hfZ5eOc/DEo9hjgTLp+f4fn1UfOdwIOfjDvqR8VeSonlkvbZGZ3FHD1WmX52rBOQ/trPRH002qp0CPrbpX5ZiTTG2GRj8Bw20nLvP7yiMPPJRkFqwibZJyfTUS7KwxzIq29u+xumEaV2cRMyXhcVdQf92yTl2Q/jzmxzSZ6ZBMc9xzni/DKcyn/CcrJTtJlU36Z8xnjv5WWY06u9y71P44WYA00oTv3imo/JR8pTehbiqIXZaxNgDJz4MEJ/SMG8vzyp+P2/XIYc+7IjFut6sQYSF45zVhgXlH/w88ef0GYH/qTT8X4mM262YMH3KwK6hRqYasQtkrB7PphTWFjKCMNXKGC6rD1niCAttTwq66H9qTyruEI9au/4p1L1hLUSwNfTBz8omCyiL5JFY6fdoAr7xBDOAVrp9UxqAGjth/mqW+s9FDYzxcgmcLbFVOu5nvJ3P6lMlH0bSDcbC+cjviYWxHrydV5e/Azzp7jItE9xQslBWrQPN3te945WApnwk5wtHOLLYutG5olsV49xkwjtaEtIOzmB/jW0Uj9OTXWAcmWNwUNqGQuXHbB3J1sZ1cdxlZKdXghcSqSzs3Oy2Or5Yhyn6csF9+ESSnUP/1IZkX+qKmkiDmPfNndI2qkXyDsp+lkBjL6dZLrRzJKLlUWLJJ2ADJXWeEFr3J0qiX/XCfjESNihziwl3B0/LontkgRqPkivNxQuV2QvO3vzZwx1A7oddHu9VmMdDqOlJ/s0Q/Ao3lqTncAAN97eRSrc/03tjnl+muKmNQX8lvRAv6l2SGc/FvMzVrfdh1EF9eB1EyNGLj8QjlWSuiMK
 loEsNfYW
 GPNDBjlCi5zDaYyoQPUCyWbwA3JRJRMAPwjHH2c6XFgFTap21W3mfnTwBoad2HKkHi+82c5Je7L6G8QbAk2/LsztFg5il0rTL3cn5mnqqQveFibWJxtbpQZmYFUIbhlmRz+j6PCgeH7bkYu/1Zn+KnrOlkY3GR9gRJ1qdilSjQN2JCLLMs5m6ZkxYNcmPvXJSSp3t54vTHz7K+phF0FqozUdyvdeV/2+kvxSt8EL6IPdZMKU9lyt1CFedKyKbFVwZ5y7hYEM98kK/kbcdP+tVsMPF/SQOZXHPlmpYmKGgrEDn0VrxMIiDcICMnAYyXy7jaMVPSn7KZsWh7BXWQ/2wwrR7teB299PDZSHXxdvLza8kOhyNlEks9C1rwKG3jL5AwRQZy1CeR0w3u8qQtZ4duSItnD2vGmnfKtaOSx580LWSLaYkN3NSIi8r1VxbNr3QZPPh6e/cThlziuvsyC3dhL5ROR6F8WSGdp+q2HyWLRY1BsGoQvoYyQf7qPbWeD/CPeJ6VuMvzPkUfLuoVYeqvMfl2mWeN42gXEWuBkvAMbBvBsXrqQuDGY84/5MT76OK5N2V5e0obzrJs48XpS/m4cX6uos8bzgg4HtP+UJSKaH9EXj3P5SCj4J+M20xu2F58vdlnO1H4EedQmlI0o7tti3Rsi7aK/4NhoC3fmiJOX6+WgBPyQzmxWcjhg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 01:50:17PM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
>
> So far we were under the assumption that only VM_MERGEABLE VMAs may
> contain KSM folios, because we unmerge when clearing VM_MERGEABLE, and
> KSM only merges within VM_MERGEABLE VMAs. Various infrastructure (e.g.,
> rmap walks) relies on related properties: for example that a KSM folio
> is always mapped at rmap_item->address, also in child processes.
>
> We ignored one scenario: when unmerging, break_ksm() skips swap entries.
> If the KSM folio is still in the swap cache, swapping it in after
> clearing VM_MERGEABLE will map the KSM folio in a VMA without
> VM_MERGEABLE.
>
> Consequently, rmap walks can miss such folio mappings, resulting in
> the KSM folio no longer being reclaimable or migratable.
>
> Worse, until ksmd notices that VM_MERGEABLE was cleared and drops the
> rmap_item of the process, rmap walks still look for the KSM folio at the
> old address. If the rmap_item belongs to the parent process instead,
> that will never happen. If the process calls mremap() while the kernel
> is migrating the KSM folio, mremap() moves the migration entry that
> try_to_migrate() installed, and remove_migration_ptes() will not find it
> at its new address. Once migration frees the source folio, the moved PTE
> still holds a migration entry that refers to the freed, and possibly
> already reused, folio: the next access through that PTE will hang, or
> worse.
>
> Let's fix it by copying KSM folios during swap-in if the VMA lacks
> VM_MERGEABLE, like we already do while KSM_RUN_UNMERGE is set.
>
> Note that mremap() in a VM_MERGEABLE VMA can similarly move a swap entry
> of a KSM folio, as break_ksm() skips swap entries. But in that case,
> rmap walks will find the KSM folio again once ksmd scanned the new
> address, and we cannot end up with a stale migration entry, so we'll
> leave that for another day.
>
> This has medium urgency, as an unprivileged process can trigger a
> use-after-free if KSM is enabled.
>
> Fixes: 5ad6468801d2 ("ksm: let shared pages be swappable")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: code cleanups; clarify comment and description ]
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Oops send the tag while you were respinning I think, so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/ksm.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/mm/ksm.c b/mm/ksm.c
> index 90cc83275764d..509bd78156583 100644
> --- a/mm/ksm.c
> +++ b/mm/ksm.c
> @@ -3211,8 +3211,9 @@ struct folio *ksm_might_need_to_copy(struct folio *folio, struct page *page,
>  	 * So test, and copy, the page of the slot.
>  	 */
>  	if (folio_test_ksm(folio)) {
> -		if (folio_stable_node(folio) &&
> -		    !(ksm_run & KSM_RUN_UNMERGE))
> +		/* Never place KSM folios into VMAs without VM_MERGEABLE. */
> +		if (folio_stable_node(folio) && !(ksm_run & KSM_RUN_UNMERGE) &&
> +		    (vma->vm_flags & VM_MERGEABLE))
>  			return folio;	/* no need to copy it */
>  	} else if (folio_anon_rmap_compatible(folio, page, vma, addr)) {
>  		return folio;		/* still no need to copy it */
>
> --
> 2.56.1
>

--
Cheers, Lorenzo

