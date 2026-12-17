Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70011606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUEvK4os
Received: by kanga.kvack.org (Postfix)
	id 8B1236B00EF; Thu, 17 Dec 2026 02:48:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 889776B05B3; Thu, 17 Dec 2026 02:48:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 777926B05B9; Thu, 17 Dec 2026 02:48:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 556266B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:48:21 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E64508022F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:48:20 +0000 (UTC)
X-FDA: 85552697160.13.BAB31F2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 0B80940007
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:48:18 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YUEvK4os;
	spf=pass (imf07.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797493699;
	b=X+c9MD2tdlVtkcbPkKk4Or4IAzaQ0ZgOha/8hrfcbzb05xY6A4/QPDnKqUsJcI0jFdtqpO
	wrWZ6mkZaJZU7z+PDvPF58dAswmwCTljHmU34jN91LLjq+k+SFSbJyzUmlxDkXqcY8AiSR
	f0GbFXYdouYaZCUW6G8PHhsaEe/DXrc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797493699;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hUY/2s1hwaQX1Q4vOC97kYa7xCcM/zAOehSpFijcSTc=;
	b=7qwY1s+pbzSla5qrZKJQ9n+sMxHDaaolI1xqnV2QZ3Qv0mHhZmGyW+ODXCbO+JoszzQ8Oz
	GTCNF8AGAbJ0Sq4AHARyxaHYOSVysiRQYeoASZ/KejT+57EaGVQyGAPe4fBWFCtxs/rQye
	bCMcRqm9JGZwuB/eISZYgDdoYajgDh8=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YUEvK4os;
	spf=pass (imf07.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8D94461948;
	Thu, 17 Dec 2026 07:48:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0C011F00936;
	Thu, 17 Dec 2026 07:47:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493698;
	bh=hUY/2s1hwaQX1Q4vOC97kYa7xCcM/zAOehSpFijcSTc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=YUEvK4oshHrOOuIx2eXlS2/8PxmacLFr+/aWDvY2Wl0cwNQk1+sY9Af1XFZ8hpDja
	 DZBJVa3sft5hBOjHlSFWYMYxrkK8Y03/UrVVeNlvOyyoOX/w66FWpbnVzeqianseT2
	 INCZDKQ/kE8JHLSnXxeJwh9BI+Jk1MmvKgTgvqPE8yCeH7TYben6DgysUfgKFVrlsF
	 phbMKjfmkk3g8cPk8IWEbLvxvhzNNlwKIJzckgbVmqbYn5gvqYuBgYCu40PSxs4g7U
	 2yrlWsypfAlA4Ny0WvKG7vHC9KNcSZlsUD859QiiCzKkSjfs7bJTcMqYnFORWRieC/
	 g2sxsCkvUz+bw==
Message-ID: <c398a184-a224-4a83-89ae-10dd7c883012@kernel.org>
Date: Thu, 17 Dec 2026 08:47:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 18/28] mm/shmem: don't pin inodes in the huge shrinker
 without __GFP_FS
To: sashiko-reviews@lists.linux.dev, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Balbir Singh
 <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>,
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>,
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>,
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>,
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Naman Jain <namjain@linux.microsoft.com>,
 Michael Kelley <mhklinux@outlook.com>,
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>,
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>,
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 Chris Mason <mason@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-18-294d43c772ab@kernel.org>
 <sashiko-outbox-274710@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <sashiko-outbox-274710@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 0B80940007
X-Rspam-User:
X-Stat-Signature: ktd96gy69qybxgczqed4m4jhicouxddr
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797493698-299113
X-HE-Meta: U2FsdGVkX18FvpFcrNJ5WE0fsklfNRvPJuq/vtQi3X7VWq9fbDyIH8x342UAtFyZ51aF/0AIuglReKaEhNUGCi5HztGzcpUxvGZ7riMvF1PgHCU7MgcXjEWpKuGXSH925xK7pI46wv1tk+2r4c1zlpDORcmmBkInyXfen8vSv5zmS9/8ZRxss33oHizU6l5UvWtn71KR6l4MbICYu7bb10wbRs2niE1D9EnMjQK3hpA6dVWAAKoTb393QXBb4ne5FPMZOAvqVOH3FXwG5bmkX7aLikiZKm6a+R31eEhVrnvn11wwzrL4ScWxh0O9EjAE5ZCYUiJBCMdAXL5JDNBELKDS/hnCDfeIYhfeAlQM0KdrFfryazNeE8PUig57KIGDhfMs2zOuqEeMcnXNHHMjYIH1orJLg0wi1tTVVbtY6eWXXHdNelxRu+4e1d69bsqlK6JqzDfaiTLO3U7BGaznb4l5Mg47Aj4MjE7ywheIZlGvBMuQt8P4xUV8mjEZ13/xmBizNIu2MnxLQhRUlPdWDpKzZj9Dtw3iyM0XzA1bI1AtSPnVTrymhpflJcklCHrjICHYa8IkrjhTKbHbj6wVxQJMJRzc7AXH2q/2Ripq414XYPSbqhitjg38CHf6CxjGAdFaaVfCCoo9G0QrsnT+9tZ4m28hPK8vavRbQqn7raJ3ClDwdsOtpOGdE+2XaenGz6NWa5hJie+MLPXo+FTq96b6L1+O9GaxBbqtwOLQ6Ag9GUPu9JQJXe93VUtrHemBYhiyBhJjvnLFtZNXSqLGO1oxznEWh6Hfd6ckQTdCXgoPOvd01SjfuAh2AGe91nvXtKYMBVqcmIDqDWsndUwO9SQZ7siYPfLa5D1ez5iYceQoUyBBg6H1bf945UsJAMMHMC91rcsC+zh0n/VURAWHgsZNYLuq+6ESha3kBshkfJDdEBBfEm0x2YLCQ8MdrDWUi2WQO2WKaBg7XTU/qAD
 7YcbswGS
 F5Th43f47cLYyRsvBuA2ULg6C2XPU/O4j7EVwmk+lFtiVs9XYmSIqmqjlt4jx65QwUx851M1MYiu9CH8UXkS8TKcLEF2gabNxMBZdCqVnIiviM2vFy0ymds0UI3sU0jZZacEkfb/ToKc8+417Ioreg9duw82h3ayRWYBrjn/1uPGk1x71Xh1XQmuzgNpu9iXz9wlkck+pQxcGqMTeC35p20PBZJMHlq3YDcPyrY0jqBfEjoGeGmJluqMvpd0w0NOX/9yGgmU5gCBvg/uOqFjg162kg5pkvedCmjlWe3CnajnfRHpwus/zet2eYFg1ekYI7Ao/NMPG+C6BhZE26bJyLVpcMq0oZSl/BcXsStwxENDcpRjOKaziU/bJB9wXMQbFWrbCvRUjfIgL71zblWARj9Fz7g4lE97WKElNibdb0sgM+VvdvJbP6fVqc9rItQYh9RfvMnqUlsEDL2PtPASv59OPX3ailFEZsUdo/Yu6Zo43+VWOEBmLZcPtEMhGnrh5TWXn4Pzo+Pycr6Bf5XejCBV1hkfgasslrMIeNZMXpU2MyM3PAEVNTvCZbo5t/OHOQAeH37TgVJ9e2Dkcs/kb2nK41kAGCiHpcIU99T/LMo9xBjwEeb94MIy4eA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 08:39, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/shmem: shmem_unused_huge_shrink() walks shrinklist even
>   without __GFP_FS
> --
> 
> commit d2254c7eae8b4c3ef58ad5fe6fdfee29c5e96242
> Author: David Hildenbrand (Arm) <david@kernel.org>
> 
> mm/shmem: don't pin inodes in the huge shrinker without __GFP_FS
> 
> This commit passes the gfp mask into shmem_unused_huge_shrink() and skips
> grabbing temporary inode references in shmem_unused_huge_isolate() when
> __GFP_FS is not set.
> 
>> diff --git a/mm/shmem.c b/mm/shmem.c
>> index 52d061d054562..44311de947be5 100644
>> --- a/mm/shmem.c
>> +++ b/mm/shmem.c
> 
> [ ... ]
> 
>> @@ -885,11 +886,11 @@ static enum lru_status shmem_unused_huge_isolate(struct list_head *item,
>>  		return LRU_SKIP;
>>  
>>  	/*
>> -	 * Do not grab temporary inode references if eviction is disallowed, as
>> -	 * we might later put the last remaining one and deadlock (e.g.,
>> -	 * swapoff).
>> +	 * Do not grab temporary inode references if we might not be able to
>> +	 * put the last remaining one: without __GFP_FS, or if eviction is
>> +	 * disallowed (e.g., swapoff).
>>  	 */
>> -	if (atomic_read(&info->stop_eviction)) {
>> +	if (!(scan->gfp & __GFP_FS) || atomic_read(&info->stop_eviction)) {
>>  		spin_unlock(&info->lock);
>>  		return LRU_SKIP;
>>  	}
> 
> [ ... ]
> 
>> @@ -1002,6 +1003,7 @@ static unsigned long shmem_unused_huge_shrink(struct shmem_sb_info *sbinfo,
>>  
>>  	INIT_LIST_HEAD(&scan.list);
>>  	scan.sc = sc;
>> +	scan.gfp = current_gfp_context(gfp);
>>  	if (sc)
>>  		list_lru_shrink_walk(&sbinfo->shrinklist, sc,
>>  				     shmem_unused_huge_isolate, &scan);
> 
> [Severity: Medium]
> Should shmem_unused_huge_shrink() return 0 early when !(scan.gfp & __GFP_FS)
> instead of walking sbinfo->shrinklist?
> 
> Because scan.gfp is invariant across the walk,

No, I deliberately moved this close to the actual inode pinning side, because
otherwise we start creating an unmaintainable mess with random __GFP_FS checks
all voer the place.

-- 
Cheers,

David

