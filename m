Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 00F82606A33D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:28:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgcaK7PE
Received: by kanga.kvack.org (Postfix)
	id D44926B061E; Fri, 18 Dec 2026 07:28:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D1C326B061F; Fri, 18 Dec 2026 07:28:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C327D6B0620; Fri, 18 Dec 2026 07:28:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A582C6B061E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:28:16 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2979BC076B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:28:16 +0000 (UTC)
X-FDA: 85557031392.30.D14EC87
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 6BE69140010
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:28:14 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QgcaK7PE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797596894;
	b=6ZQovUddAtoSpwgWDVD0cOsUAJeIa0uMBfVhUWdhrLvNTIwarvsDwESy+3d67NIR6Q0SRW
	NH8gOuseLfZV9dIlDEhWa/o+W5pWy2nEvF+LBl7UYczhHTnMCWvsOmitdmgcq2d9Vbp4sn
	zxMPQ1HncisVQMAp9dyHMV1guAbTlUY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797596894;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dan0A+hNuQVSKaZ46+SN96qehRQ7q+4G4hZ/9Kx47/o=;
	b=BpTREzVeeIDLmpsw4e1xGP8EvLVrc4GY2kf8WELK09CoEgE2ryqAOBSF7VEULgIb25Ayj2
	3ULy5/CcOdS0NHZ2pMnwUIgxlR0/SGezlnCb1gajZ7AHEVXHZriAZKK0KfZgvHCuXKOIrL
	ue+gimz/iWh0bFV3nN4pub6NI/JT3vw=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QgcaK7PE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A428F411B7;
	Fri, 18 Dec 2026 12:28:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F36FB1F000E8;
	Fri, 18 Dec 2026 12:27:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596893;
	bh=dan0A+hNuQVSKaZ46+SN96qehRQ7q+4G4hZ/9Kx47/o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QgcaK7PEdGeT0aGZlyjUBYCK8GI/vc8p4pBRzS51e6DBKvYJgYf5mpq9Z7hT537Sd
	 5Bh4xlpa5IvFKCkiwmcin8s53dEZFm51jvTxEzO3eI3XMxBV9kRPTn9B0BIYntpAMi
	 i01sOXJ86VETfAR2LU8L1MdrjBxWa0M6tp4J/8jiGtRtepTxgDy0dU9oAn2VdrK64G
	 VW3n/f8/d1Y1KyGAawifWIYtRrycC0WrrfgeGojtdrn0/zXcpUmTe02TJ8W4sesT3F
	 4kKVXIy8pu0ggMftMepx2f5L9E0ADY8f4r/ruU8CWCIly0E98hITPzgiqjG6aoFgSm
	 +JtatY7IKrhYg==
Date: Fri, 18 Dec 2026 12:27:55 +0000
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
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 08/28] mm/userfaultfd: don't move KSM zero pages with
 UFFDIO_MOVE
Message-ID: <ayUmvUG6F3EocKfi@gremlin>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-8-294d43c772ab@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-fixes_core_4-v1-8-294d43c772ab@kernel.org>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: naf3tswqb7t64mag1377mcxuyknkjwoq
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6BE69140010
X-HE-Tag: 1797596894-512587
X-HE-Meta: U2FsdGVkX18nFRauWQm8FXndW2LllAdwwqnmtGC3kta83UjNwmkImSMf5X5ysM0I8lej21Q1R8sy7niSAsPt6n5DOUJHTluaPKtNfQ0TPviPutQSuF9Mv0/i1PpTQao4CSVovMlT9n0Cq8eDJFnnuQ0lzuTfHTQgKeHyZhoPv2PA/ryRNPbQEB/sH2swPjeKWsl2LvPVM3UhNyBJmxH8r44Pq3Drx5kPFFDcBww1uNAhyW2a+ySBfQ8g3ObKxXsicNsZEdDcGe1ns8zKBpN6+SAFw/kQDljqye7ScKd1gZ8npKwlOkoysKThdXZAcpx+5WNgcS11g1Sgwp3/1KfimYaGTc9u0AlipWA69OmmjoN6hsTOhtFiwM0P9OLAZJO82hTAjqVhyZpieo8Jt04URsrIQtlA/b7NJzt6e2LNR+TXkJugZDotOZYN0AGQy92afzOjd6i3CvFSVzaIzdNp+vb8VSJmc8QfpeyYZHPRo0d+up/mVC4jcOWay13LdykvPb1/FYjZYui+Zfm+gw8knQcCOe3/2X4WkT7RlLYczKm6YFUr8fSUEiR5qxqaiursLJgpuoFzzsWm8ThwpSD8VuEH73J52cYuYWphpdWAizzoz5qrUp+jnaZh01gj8qv1SeqXFOCeqYe8SHf+FoH9Zb4/PpaqjR2QgJx2I5a/7Yy3HPmnMUM7My0acggox07876HmouwI+kZiJKJhKaufnxNchXD8yThno8LDeIj6xF5h3nPQwkT7FQ8Y7Zu+JVKX4YtyxrVdEYY/Qfw/BblTeiE5Rpuwesnq66CXt6hqpSHTmD50AglqzmxJvwbmenjlwd1pfNZGfD6whcLHOoOEik+oHTN10fUaisaH2o5Uvm48vO4CWSbBUCn9xz0l2lskl4iUUt3z0F7BDD4bMyXBHDqVZwJR6dROF87n8OrMT7o5J6DwuzrbUzhteDpQw1/MAuxOFogJGov5zDPPTLM
 DgGpiiN4
 bUzywA3VbGZmEvTMrQZ5qLFEiL/fdaz6w4Qz/PlAgtNrurw+yjoeqhfXxelHRtWmU3drQn7TwCL9VCsr3QiYLVA+PWuh5W5O48fzRTMrFul4LvgZOBVCbt75MWv9zpejMzqo80cy9NvUNaGMt/gqJHXzRXEDzSAzxTn9SAUWFrsaRnXgzx0AReXhV1P7MECUYUXdH/AHe8MC8YaRwMmFz6Sgp+xNRmDQN4kB6HTiNhPty+qMtbzomyEDZazbxeXevJXxiOq6qWYsTAg9SGOKYGOOHNJF4fK1OnDvuv+RKBw6wuU8J22NOn1iCwY4QcGMpbpO7fOdYqC3s5pwYgOT+tE6r4y5Rnxsj6cPXPstuo5Xsosm+wEUvYeFlNwfrAFfMmhv8WrJJQc2+OrJsUJXVBHWVgd/0ME/XPZwYHBvWq/KPO/+yu+ptUtYXnJIS6hcpSqOPo1hWrA7QXMks2LxqcWZTD5PF112Vo7Ck7HzZTgzIPlNsA3qy9GHWyLoBtxkK96O1xEwLJQdDMZdp8z1Np8iiV/TgMP69epdQMm1m1s5TGYydLItxxs3Tq0cFNMxMctsTizcy3XZ4Z0CUyKP6nrCYum+86EcX9wM8hnOZOcZEj0eF4OFjMvGzS9oqBYyDxSnfDFCxQIer1WqnkFewLzC6lQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:03:08PM +0100, David Hildenbrand (Arm) wrote:
> move_zeropage_pte() installs a new zero page PTE at the destination. If
> KSM placed that zero page, we lose the KSM marker (dirty bit), so the KSM
> zero page counters never get decremented.
>
> UFFDIO_MOVE refuses to move KSM folios. Let's fix it by refusing to
> move KSM-placed zero pages as well.
>
> This has very low urgency, as only statistics are affected. No need to
> CC stable.
>
> Fixes: eb1521dad8f3 ("userfaultfd: handle zeropage moves by UFFDIO_MOVE")
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/userfaultfd.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
> index 4bcf18a2188b5..8f95f866311b1 100644
> --- a/mm/userfaultfd.c
> +++ b/mm/userfaultfd.c
> @@ -19,6 +19,7 @@
>  #include <linux/userfaultfd_k.h>
>  #include <linux/mmu_notifier.h>
>  #include <linux/hugetlb.h>
> +#include <linux/ksm.h>
>  #include <linux/list.h>
>  #include <linux/sched/mm.h>
>  #include <linux/mm_inline.h>
> @@ -1455,6 +1456,10 @@ static int move_zeropage_pte(struct mm_struct *mm,
>  		double_pt_unlock(dst_ptl, src_ptl);
>  		return -EFAULT;
>  	}
> +	if (is_ksm_zero_pte(orig_src_pte)) {
> +		double_pt_unlock(dst_ptl, src_ptl);
> +		return -EBUSY;
> +	}
>
>  	zero_pte = pte_mkspecial(pfn_pte(zero_pfn(dst_addr),
>  					 dst_vma->vm_page_prot));
>
> --
> 2.56.1
>

--
Cheers, Lorenzo

