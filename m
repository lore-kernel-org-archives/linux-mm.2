Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 28E53606A331
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 10:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=OUBURqDt
Received: by kanga.kvack.org (Postfix)
	id D8E716B05D3; Fri, 18 Dec 2026 05:56:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D3DE46B05D4; Fri, 18 Dec 2026 05:56:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C2D8A6B05D5; Fri, 18 Dec 2026 05:56:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 512896B05D3
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 05:56:17 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C6D0F12069E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:56:16 +0000 (UTC)
X-FDA: 85556799552.19.94978CB
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf19.hostedemail.com (Postfix) with ESMTP id 0FC9B1A0012
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:56:14 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=OUBURqDt;
	spf=pass (imf19.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797591375;
	b=gUM/cBY/cEbQiv/y44Dm3usRarmK2o8AtGMFx7Rsl4C7D3FLps/F/7BbqCFG3Bh2VOUfhL
	mN2WqFu3EqzS/tRc4gmcf4ysYDWNVhnSOKVttSwMvTStIp4ICVUvrxFKhQ4rZbdJVZVMJM
	URE2IAPYwFhQbL6onLqDfKU17OCQMH0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797591375;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TFUUboHLSyVY2xeKIE/b4D3yEfKp3IR4CZTVMM67wCk=;
	b=L8AaqVkYRvMzHgt6MO4UkFpp960VPloT86+/+MXjEs2mt1Y9Y4VuzECBWv59UzZRbAp2Lo
	jhAA49mf64m0g1er5RP9hHR+I0mKuYnvfNYsEhZdfXbFZ+PzAB24MnoTmpa4ajswHKeqIs
	2u6YsAF+XjlCgla8UqS3EXeyhTMhBEA=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=OUBURqDt;
	spf=pass (imf19.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 682371AC1;
	Fri, 18 Dec 2026 02:56:11 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7F0983F86F;
	Fri, 18 Dec 2026 02:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797591374; bh=uQ6XGx0VCZsN5EVsjrgRcePz7VjdXeVa41V57q/+VY4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=OUBURqDtYfQSGnjQwHvGju52leZHYVcpa+nV1DICNjoZxIIQJuSEfj3MdunhZjhzn
	 XTm/gsWlAOWTHZwdxEoqodkjQl1OmqufO9FRZiiisgaDuhCAUc6o5gIiIU+fUA4vps
	 pwXjzxEbyLJ2NPfoh+lytDESHzs3yQVnFrihPpyQ=
Date: Fri, 18 Dec 2026 10:56:02 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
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
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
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
	linuxppc-dev@lists.ozlabs.org, Chris Mason <mason@kernel.org>,
	stable@vger.kernel.org
Subject: Re: [PATCH 11/28] mm/gup: don't treat truncated folios as
 non-secretmem in GUP-fast
Message-ID: <ayURQvZbirqoPWr-@e129823.arm.com>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-11-294d43c772ab@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-fixes_core_4-v1-11-294d43c772ab@kernel.org>
X-Stat-Signature: u6ussadk8ciotko4i4cofg7mxeammzh6
X-Rspam-User:
X-Rspamd-Queue-Id: 0FC9B1A0012
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797591374-871699
X-HE-Meta: U2FsdGVkX1/euPwhWcSRqI+VKhqtMMObhMbZfDmd6e3jFqSzV0FwY8RjA0TF3SHyzHUduVpsxtBMs+b5KGuOEoKU8LUJKOofnu9/roiSNu9Q93tbfBAFHgNrgdLDaFl22OwCgik9LWVu5TQhmjhOUEIh9/fIGCkav5sHj8H9kQ/MFQfZLMCZLpaGbjeO+TI2r/FaPR5X+kqM1IqiT0l8ZuDdGepTBrm3ERvr248NOiomUiBCZ1QJnZx+kp5Jc2gcAGOrwycEmv1F7OIVjVWC2jWZa/vNOC7o7dYnvT0kL20F6IxTnNS0+w8WJS8c0Q7kwb1gpmSShbAYsHLuSriBvSLxFQuUR1KdNeCB3UTuvvXzOGNa8lDLt648GY95wEDeYRS++6Gqkr+/XtCo/yqIR+9Sa4nGcLqDUdd6WkWilrjsSQ93+wqfbRfOXGanL5zuJOUtB/sGWBgloiDvoGlwcxfLGIz10OniPny6duEQTltCyaadeDfjhLg+r05D5tmOtwR+T5Hggrm2KLl26j90XkMOspimKDFa7JuWGyfc4aPKXmnbGieAVPEsdy00N/uURFF5UsQVZ4VbhsS23D9DIvzfG6jH4AnNC4uzGAwf/MC6OPESgHPdDOJDpjie2tjbW4Hg49BfVRh6wl9lqpG3thw3KZ/zm7wxPanUKnYj43gsHK48UE41yI/hBKx+4r7PAHyB7QWCUGEs/Al0OEHSinjJDQvLmcVxVZpdUzhZqllmc4cC2X4iEPur+ZHb3oHf0UQ6NgWMhFgThqMd3HJVgsiaUTMTt7KOHeq/DbKqv3hsBQY70qyuno/9drvwM6PnDu96xMIO7P6kuW/sHxOBzhl6cSaavqw5Q2/DOyUsNOlF5CH6TaEWBUHfgPEWPk11qhf6MMHKS0IvRxKUntHDIkR7IxQ/Gqi9ASXPBJYJp1YcLqFHYrRNcWtfKqPWtGNaceFMqT9Nl8jY6e627LW
 bAC7rJrV
 um+89Prk9yoey6jyDV7OOzN2n5q/FxUYK9JOsV9kFG9i1OL1qKuYL3ECVRm3ygIZWg2RRhvIkthHWBNSciiMw0+00iPZfRi8avY/a9ZAgoo5Fv11qKd/j0SkYbkv0RHnBC4LKe6bOXFl5MyW2p2S2tofK5tyQC6q7NQWF1zT7LZBnDfJN0ARO4c2D/i5jh1mLGNVLhqkJIUCk3mrMZJp5bxZl2JSZHbIcuiB+oTXiMhmjsvy28mU+n9CkUOmiyCP/Wwag7Ut0KJ2TodRk4kCzZ/ev/8EYSCtUGEhfz0hMsbCU8zUfwWUMXEL55zgN6km+Uuq/zOP0LXv1vzXV6McZezKY6QreCdoWBv5RWQljmyq829Rb/xf1znFAHoSo2YmW9OGJVUeXwJX7Sg0CKjEoxdM26uO+z9Zgqgya/YjawTtayyIHkinx/WLSsEvCnHbW6cEkITDoKbMIi3KrgiAeCrANSkLjNrwgKb5wsHSx+x5A5zb2ixC293a9JnGwC3LMPr6n6kjzJ2OlRFx5suvzxdyUiwYfo9LUift/JiUczzRbvCkYfqIP97S8meXpFhw118UvBYej2OTTuJBLI3E/evsSjJOBDGwsfX24JIO5g4eJV42FohSt/4JUkg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

LGTM.

Reviewed-by: Yeoreum Yun <yeoreum.yun@arm.com>

On Wed, Dec 16, 2026 at 09:03:11PM +0100, David Hildenbrand (Arm) wrote:
> GUP-fast must not grab secretmem folios, as they do not have a direct map.
> Since commit c494788faffe ("mm/gup: fix GUP-fast fallback for
> NULL-mapping order-0 folios"), gup_fast_folio_allowed() treats a small
> folio without a mapping as not being secretmem, assuming that secretmem
> folios always have a mapping.
> 
> However, truncation clears folio->mapping while GUP-fast might already
> hold a folio reference, and secretmem only restores the direct map
> afterwards, in ->free_folio(). Consequently, GUP-fast can return a
> secretmem page that is not in the direct map, and the kernel can oops
> when accessing it. This only triggers if IPIs during TLB flush do not sync
> with GUP-fast.
> 
> Let's fix it by detecting concurrent unmapping+truncation by looking at
> the folio mapcount: if the folio is now unmapped, we must reject GUP-fast
> and fall back to the slow path.
> 
> This has low urgency, as the race window is tiny. Still CC stable, as
> unprivileged users can trigger it and it is easy to backport.
> 
> Fixes: c494788faffe ("mm/gup: fix GUP-fast fallback for NULL-mapping order-0 folios")
> Reported-by: Chris Mason <mason@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/gup.c | 15 +++++++++------
>  1 file changed, 9 insertions(+), 6 deletions(-)
> 
> diff --git a/mm/gup.c b/mm/gup.c
> index 86a9447d3ca91..b3a914ff041f0 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c
> @@ -2922,13 +2922,16 @@ static bool gup_fast_folio_allowed(struct folio *folio, unsigned int flags)
>  	 * determine whether the folio is file-backed, so a long-term writable
>  	 * pin must fall back to the slow path.
>  	 *
> -	 * Otherwise, a NULL mapping proves this is not a secretmem folio
> -	 * (secretmem folios always have a valid mapping to the secretmem
> -	 * inode's address_space), so in that case, we can continue with the
> -	 * fast path.
> +	 * Otherwise, a folio that is still mapped cannot be a secretmem folio,
> +	 * as truncation unmaps folios before clearing their mapping.
>  	 */
> -	if (!mapping)
> -		return !reject_file_backed;
> +	if (!mapping) {
> +		if (reject_file_backed)
> +			return false;
> +		/* Pairs with the fully-ordered atomic in __folio_remove_rmap(). */
> +		smp_rmb();
> +		return folio_mapped(folio);
> +	}
>  
>  	/* Anonymous folios pose no problem. */
>  	mapping_flags = (unsigned long)mapping & FOLIO_MAPPING_FLAGS;
> 
> -- 
> 2.56.1
> 
> 

-- 
Sincerely,
Yeoreum Yun

