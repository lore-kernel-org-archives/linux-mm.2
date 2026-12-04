Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 524A1606A332
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:05:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1HPnUca
Received: by kanga.kvack.org (Postfix)
	id 6009D6B00EF; Fri,  4 Dec 2026 07:05:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5B0B76B05B5; Fri,  4 Dec 2026 07:05:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C6866B05B9; Fri,  4 Dec 2026 07:05:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 996C86B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:05:06 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 2A5F11C39C2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:05:06 +0000 (UTC)
X-FDA: 85506169812.22.2470552
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 8EC2B1C0003
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:05:04 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m1HPnUca;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796385904;
	b=mOKUq442ndHTQOiRasMlbsSOc0UwkIZu3pHN2AZ3d6ceQDMPQA14cBAeSPz97kCKi5QfET
	y3wmEpa8eOWTM5I44NeWJ5L5iWvuj/rncCWPqUUkXH3l78XnX0UZkFWwGTDPHWvYHwGHMq
	zTtjc+ZX3uPp7S/C17Np3j4d6AoqCa8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796385904;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=luTwmA+Z9Z1L8tL3NMTlo3YGKqvb8ySFVH/J7u/PAgU=;
	b=GhzehGy7yvrbqlHG1GK04DsbM2e60h0/laPyAQ/RciyhVrc2QtugVDdG+M9FZLcsM1GCTl
	hkCCa7OyGaDkflvDh+7DNDPZpN/Ievp+PlIzgRodH90mbdWnH4c67jh69nNFhPFfCJfWOa
	34vv2YdiFyuh5ld3cFNJ+vAlOmDfNOA=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m1HPnUca;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2066363150;
	Fri,  4 Dec 2026 12:05:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B66371F0092C;
	Fri,  4 Dec 2026 12:04:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796385903;
	bh=luTwmA+Z9Z1L8tL3NMTlo3YGKqvb8ySFVH/J7u/PAgU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m1HPnUcaDpl/u7kgTSjZGAY9djMixdZiJdHDikg5sLYjygkCR5xi8bZW75w3nv3G6
	 jxpKHLPnrJJt4em+uRWzxW0fmW1kcMdSwRz8IN+V9hmuQsWA5p8nvop1z7kYtA2DdL
	 pi0X3m5O1HJJ7tDiiA9EA/YvJZBJU8HN2HnuDDo46MZeGTPcZWw0uw0BnamyeoFQ2S
	 9psmlVqNbfgCSD1wOPtDr00xtl1us0vTaq08jgm1UVSvOvfuc4VrbJijjWvyCSevD7
	 SL/9A+zcBEq5sW+ffcIMc1Mh51G/Y/K3b/BCUYfmLfQoFq8AdYn9wf/NLFTr57ufBK
	 qvCflCq5IL4DQ==
Date: Fri, 4 Dec 2026 12:04:43 +0000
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
Subject: Re: [PATCH 26/32] mm/ksm: look up the folio again in
 cmp_and_merge_page()
Message-ID: <axKsVUeksV8TnfCO@gremlin>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-26-f66094116801@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129-fixes_core_3-v1-26-f66094116801@kernel.org>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: bzugkbg833y7k3xoi5yqkohzmo8ad8wn
X-Rspamd-Queue-Id: 8EC2B1C0003
X-HE-Tag: 1796385904-184071
X-HE-Meta: U2FsdGVkX19Nif2d5T1LxYYoaI2WLXtpy18jTlZFLSvJGSR0NWVWaC027p9BSiEK+hw1uq8t9byiAS44n8IsueB2Z5gNjw8dy8TwbnkjPAm1no4lOphPTTTaK4CWZ5QQ42h/C2vGUNp9yS0yeD7xX65n/AKdbmgEoZ4j8UHDVRHITVfgxsdnQgbT4VVhOsyfanQrlUDyTJtkGRn2AgD7vwxdGxz0Gi8KmDYmmLvXnc8MVF/PC0Divna2Rf46ntg5WjPaKgkLT9cYzMtfgJfp6vXToslokltpfQVSrklvWC9J1MFGHmStrzpDb7T1WoiIBg1VPc/6+kyqEML5dxqog7yNAavbB4ErEUKzaRkLPSZyGXjsSZJGtDKe/P7XUbw3wZv7c8puvhFVjfjfr0S1oklUWF6/bucgV6Gl596/mCQsmaf8VXX00ky9x7XGUIm96PJmh4aAjiVIVVZFbt4FuS5VAoyLRFyv7EO1VXBhEMC2m8XjU+rEpbJaKQR10tIR8MUb3Yby6dRB93gO0LYVo9uTXh02UdsLy1K2Y1v0JIRaLXpMFpWGCfB1D8mLFQonQIb4waxZKBRfgwV2pxohTKp4W7m0jWRAsHI7tzH9d/U3jVmRPTzkMjFlf/xmZVLI2d6e/B86+/nsgqornOpueNXDuItjAgcaWnPjCxaCVgd7d4h4Qx+FB+9EIncwu9JvhcemzGGJdPt0M4N2iD7KnV7tn1E8r57GytY9OLazO1bKgkd7SD7sIqD9I4GDhbiYSmZpuJjc05qks4HFHg8wAVAnngbmifMFJyZIAwygyQ2q9mOBB3IlOCCG8qcUiDudPHO4E8Mz5N4RAA+JGZt58KG3Ray2AHs+5RlIKOQO2Y0/zw1QGAILIs2Z3QDQQUf8dJ0J4dnkobAxz3TKELqAGxhvnQkqOGV/B2cHsWOF74hPs7KpGTvzC5zmorGecCHeq7S+TJfmM4sofMvcd1V
 Fms0od4/
 kFA+vUKI+F3YWexgrWWjvHMfh/5YkMnxyLd08Q/MDh9wfwhWomYXcmRC4L0cPiDzEOO+1eVrCpiBJ94Tjr7ynl4QIr5FdKLxn8nZOyBK1/1povvhwadpHO3SWDwxEZEgUeEjLSxk9mwR6iNU+QkNhc8plGoQaFTTc0IxL2cUFBuP1g/DyWZqLwZjupBAL+ivG2MgqpRHXGcLhAb+8eRBmF/hF22yItNT/k/EqFeD5AMr2hXMqt219GONexJ8CjZLOXBG/HdeUIe1SBJuvo/pxD7iF80OubebAJgZDzm1YTzjYZvKqtGEqL+8qtneqVmdz596sFWOkAZ+jrJVcMRi77IXXp1Of8LMTHAhI5TBq/C6bmp+q1aBCl9U1gF3einjDNSq1CEY9jAkNCfxZ4JPpCPmgxhypzHRveQQ2Sj1AiKPOri4u9VMgruJT9L40cY8I0omkUxwLnBC8+QybeRrL7rg66uYuqhflMcz/U5mqamH83HW9ff+wgT23ndhc1z91VGg+UlXvT1dOjSdYsuJx+vRInni1LW4fpGOAgK32227PBTVL8QsLfF9rDt7b+CW+sBzt+rNV40RCyO4ErFay1CPz1WEGrmHgQB73fOwNIrRVrFnQ683Xq7bsnQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 11:06:57AM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
>
> try_to_merge_two_pages() gets a page (not a folio) passed and can end
> up splitting a large folio in try_to_merge_one_page().
>
> However, cmp_and_merge_page() does not look up the page's folio again
> after possibly splitting it, but compares the stale folio against
> tree_folio since commit a35d8872dae7 ("mm: remove PageTransCompound()").
>
> Consequently, we can end up locking a folio we hold no reference on and
> never unlocking it, but unlocking another folio that someone else might
> have locked instead.
>
> Let's fix it by looking up the folio after calling
> try_to_merge_two_pages().
>
> This has medium urgency, as ksmd can leave a folio locked.
>
> Fixes: a35d8872dae7 ("mm: remove PageTransCompound()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/ksm.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/mm/ksm.c b/mm/ksm.c
> index 444bb7bb62cfe..90cc83275764d 100644
> --- a/mm/ksm.c
> +++ b/mm/ksm.c
> @@ -2361,6 +2361,8 @@ static void cmp_and_merge_page(struct page *page, struct ksm_rmap_item *rmap_ite
>
>  		kfolio = try_to_merge_two_pages(rmap_item, page,
>  						tree_rmap_item, tree_page);
> +		/* We might have split the folio. */
> +		folio = page_folio(page);
>  		tree_folio = page_folio(tree_page);
>  		/*
>  		 * If both pages we tried to merge belong to the same (large)
>
> --
> 2.56.1
>

--
Cheers, Lorenzo

