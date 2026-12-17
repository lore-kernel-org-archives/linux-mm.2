Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88116606A6AC
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6XSmtbL
Received: by kanga.kvack.org (Postfix)
	id 2CEB26B05B5; Thu, 17 Dec 2026 02:21:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A6066B05B8; Thu, 17 Dec 2026 02:21:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1BBCB6B05C2; Thu, 17 Dec 2026 02:21:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E7D1F6B05B5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:21:33 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 76EE91201DE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:21:33 +0000 (UTC)
X-FDA: 85552629666.22.54CAE3B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id CC633140018
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:21:31 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q6XSmtbL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797492091;
	b=KcvCGz53rAqmqhZOMiTqtiETzDiNNFuwm816wJ+tO+kdS+s4uuL1A+w0NVHNBWLp2hX4gc
	cO6xgDORAAzp8LOzfbqkElDQtKE3uNlWpqj3wrC9wzNb5uUkkkBxZH+d5DkxskNhcjKiwb
	0Vg9fRJ3x2Op+01URtNLXAjyaMkZEcA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797492091;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0mAy0l7DFCzXK+v/dkr/K44pLkCN1ed0ytp5Obh85jk=;
	b=VN01fLpK1TTJHxmCyFCkqba+BQxU/rxSwca+xTs1VYwZfrbfZJrAzEamGWCL4K+YIkEua2
	sTovu3rrV7iez2gj08zR4/0kw328zh1jM/SGNqYwKpxmB5q+rmTvirubplxxkhlssUlyhX
	LmCturso4OGByifFSBlFYVgMjQJLU0g=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q6XSmtbL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 385E8611E4;
	Thu, 17 Dec 2026 07:21:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EFF81F00936;
	Thu, 17 Dec 2026 07:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492091;
	bh=0mAy0l7DFCzXK+v/dkr/K44pLkCN1ed0ytp5Obh85jk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q6XSmtbLsg4JO9hOtMQ5OFnlCa+YbbTUxj7mU4byQ83wykdFXq/A9GWHLugCZnXdL
	 B8zgbFi2IbnZdteQ3cyQeOlxrsimKB4SZDVve1xAJBHRmgDRiCUEa9va7yLVJkC6sx
	 A9N6hVk7bCErwxkdEeBR42KrRCONzfGVKQ4xeWsVCzkVhNOyYMbJSPjkJNpvWmOxTc
	 lhtUL4Ip0Y74eVqziUBWXXpQy+7wLhf5+JUQaV9TWw2QxrDVIcEOCpbruwM4NcE6t7
	 K5RuH7FH1o3QtiBj7nr2Ix3ZbxvmeUyJDkMfPp0dYy6V2l7VUaOKFFiAoXDIemUPwS
	 ejDpfPyCq0MBg==
Date: Thu, 17 Dec 2026 09:21:08 +0200
From: Mike Rapoport <rppt@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Balbir Singh <balbirs@nvidia.com>,
	Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>,
	Xiaokai Ran <ran.xiaokai@zte.com.cn>,
	Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>,
	Peter Xu <peterx@redhat.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Hugh Dickins <hughd@google.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	John Hubbard <jhubbard@nvidia.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Naman Jain <namjain@linux.microsoft.com>,
	Michael Kelley <mhklinux@outlook.com>,
	Roman Kisel <romank@linux.microsoft.com>,
	Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>, Muchun Song <muchun.song@linux.dev>,
	Dave Jiang <dave.jiang@intel.com>,
	Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>,
	Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Wei Yang <richard.weiyang@gmail.com>, linux-fsdevel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 08/28] mm/userfaultfd: don't move KSM zero pages with
 UFFDIO_MOVE
Message-ID: <ayONZBdGlk2RPBOI@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-8-294d43c772ab@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-fixes_core_4-v1-8-294d43c772ab@kernel.org>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: zk3s3g5t1doznhe5ngegrkti1m18ktui
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CC633140018
X-HE-Tag: 1797492091-253061
X-HE-Meta: U2FsdGVkX1+aiulrKUbas2IoHju6XZebWuf4Eo6uhIVviJPpWwxZfc1Xrcs+A4M5jl7XZIJRU24/IL5Qsjhv4Tbx67XjyZqHKMSRjuYqBNFoYZKo643cZDlPE5/9129MQpGMYU1N24ngzzRTIsvPZsofQubpHfo6PrG3+5AxPWSZV7+KuC4cSttHkigD70xk5rCphnVeRQMQFmKFw6t8q+OoTfzhDddOmz+wJ7+Alfpc2h90fIcVwdKEe1C7wpsNm7xjlFKjpUq6f0WGF52yVk9ec7O1nDf9cE3sK10PD0VudJUoPkQEQq8tS+e2OtujIieIaRk5xS35pI6W1VWESpoUQmO0h71Vy30++Bk8XUtB8aqMka7RpWSM7z47lAGQw53LM8IsMRSZBA2UH6K2rDQ+CCRmh38WOgcAagryhvkENNssSTj8cpleJ1hQvtn33Hpxn7woAP/XxG36VARm/zWt7+lxJRtedqPKFyNelBM+gw77pB5fubrD52h224O60OHxngT65ehkiv9pgy+5HS5eMWlG2E+BANi1J3QJfeLCbwSgp8qpUz7Ey26BQia/jDIS2II15hIxJb151MyGx2RMrvvTCwV6zFbgPcCZdumHpLW5JKQJadG0td+TSWfmwu6YMv+yqcMC/jjGzzZW78kG0ZLKES4voBJPLQ39j9fffaMoCigqkGxwifkmlfSpzFohHGejsDep1WO2kaiK9smKpYY6VefFPTAMBLYMbbKo2GuTBqiztxfNHpgbVPtHMxXYjAVRJhXFTG9KuSb+awGbxzKo0DM8YQQHSHiMUswqs8dxsVT+XIIWssbaAGX+HZUvEpdQFURG3BE1eR/2lIpYPMw5W3lmjxAop0EMXrrWME+z1M6VZCJCediPGpiCFfBrz3ju6Dj2R5HDnZHw+GitD520WrLoLvHAvlfK1/2MP1VpiwqN7q3oi+aW9HJ28oBHNjLKIX7KApcgtiJ
 eT5xXsfi
 O2tLpvXC3dTNWCIau1JmYHCyLhC7WKKL95DILkets+Ja/BZhRYQf6IWVWp9ukSxOyqIq9CPdz1BJ66U+QFk9lndG2sS/N/NjUgLIYI9XfL585UuDpZP8BLD1hDSFbjh/gqV95ecub2/0Sql56WuLFSAnI3L6REfaN0fs/va1ocSYsSB3MeKaeUCHx7+blHuobLEiP+JNuCCpT55dMRiVVfd3oz1OEXfhITRvhcoOe5Jb8YyGpx+Iwmuqy1prw8++fUpS0flsWbPsNPv9LwyqkbELVDdpC7TEY9LXfDnLSGgigfpE7Xv9ElXKqz8dYKwYYITtc8xMweWhj/MCqz5kVKICs0DVv0h2XnM79ZSlvlVpJLlAN5Mj+a0vrIzMWnb56fPrV33raIR21EvimusvV9TQGqjpT15CosJ4SRQ94raxw2ru9cnuYt4DawUV9naRePSEGUSLh8WRCe2BE1NxRShanmUWFWPx3Q2NcDDGBafyrgZzfymzwlHLBDfR2RPdUzmIpGVXHFSBMx8V10vQ9x87r2avra/mKMbh7Q0GrJGinrp2wRTROMlkgZ85vMrsd0W1/61wNr+LlawlCZk39XeIXi+6kyYSXVr3cuDM89s7ebzwwz06WR+wJUWelUwc58km+lgn4U7QAJUkMUMdFO1gPGg==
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

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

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
Sincerely yours,
Mike.

