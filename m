Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62E83606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cCGx8iei
Received: by kanga.kvack.org (Postfix)
	id 37DB46B05B1; Thu, 17 Dec 2026 02:47:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 32EB46B05B3; Thu, 17 Dec 2026 02:47:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1F6B46B05D1; Thu, 17 Dec 2026 02:47:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E34256B05B1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:47:12 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 81687160224
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:47:12 +0000 (UTC)
X-FDA: 85552694304.26.CCB7195
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id B8AB014000B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:47:10 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cCGx8iei;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797493630;
	b=UL0P4oYvgGG6nR+UNGZvo8u6BoKf4706P4CW3eWNixU3vHuFWvsCHo2X3Zmb1cpj/YbraJ
	S6l4EdeK2Uox9WzLD27cOHU+9JuA8yEiNc2ilri/tVJAej1MKp4Hf+DH0WyJxBuveMegMr
	nTAiBNu1dLhibdjux3VzSRIQNwSt+WM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797493630;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rsxmkmqODN6Fd8tPBFd009C4y4+FNoT9Jq87YtdLZvM=;
	b=Hf/QWpWp/M8WdOgsqgQ3L9oewDbIGG263fC1UvPE1wF40DtHpqiGPX38vU848O/1gRJTup
	07jcbuO803dfs+9Ai3sfHyP+TQN4ylLiHR/SkJAJKkQiEkNRv6rrnK9uFx3tSwnzpI+Gr7
	fhkcQ/sh4IuES53JwoQ6zdqfjAuHXgc=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cCGx8iei;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 497EA618BD;
	Thu, 17 Dec 2026 07:47:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 949811F01569;
	Thu, 17 Dec 2026 07:46:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493630;
	bh=rsxmkmqODN6Fd8tPBFd009C4y4+FNoT9Jq87YtdLZvM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=cCGx8ieisVomOVoRCtaftwQ+HulD66xehLJVrAy6y4vhA+zRdCGJGDIiNsQQycCQg
	 9CcRAFLrfk57VkzI8GeqBwHU6hpD2x9zYmKqccDfsVfREwq30QzXjmGdbYILm2NKuD
	 /fdnfX2mT4gTpRyvj2lFQ9WkGxoCFjog//dCTPhHTJNd4Ax0NRTMC3vlh5GkrG4xO3
	 WGunOTVyxKGYoHsbbFPUDqZYzvAjnN6w8nwZCZrDlGT6tkViLIwatH5kLmoztMDT+b
	 aKCY5U7z4VM1ep5+sJVeFluWbj507QheGPTbiL3ITRAJ/Bee9ajLhGbMmLGMAub2cK
	 Wtw/VmzdFN4aA==
Message-ID: <1d2cce68-7037-4210-a17e-58889cd979d0@kernel.org>
Date: Thu, 17 Dec 2026 08:46:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 17/28] mm/util: don't copy a third page of an unaligned
 folio in snapshot_page()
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
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-17-294d43c772ab@kernel.org>
 <sashiko-outbox-274709@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <sashiko-outbox-274709@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: B8AB014000B
X-Rspam-User:
X-Stat-Signature: w1sio6y1qizbjfmznbdbbsua5pgpppe4
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797493630-61592
X-HE-Meta: U2FsdGVkX19JSVpD6z/yXeDOJSIxr5RkA1jRYO6NgUDeS7MTuuw73VjhqaFvtE7rbZmsNpSN8vM1am0uvmC0ysy/00yChx05EBPSe6EzpreQjr9D9FfzPkQ/01YDh/jZ4yjPlSZuozQgqOtpfkCRHffNMpIjny3a6KltFKYYA60LpMGFGIW+MrYm1DPYoodzxvlKNHdkoVtlznS5Ahl/D+ceUrhbilPbKgWRxeckjiUcv4bgEq2GGXFcSbLQ7ZamR5ThIyxAcNaOnL3zuZ6KGi1tsVn+tLhU5M8q2c7sbDXY3ZUvv4pK7NIN3rB0U4A60B3iDNoF+hvdkPyERdmcwEIXz+AOz8/ERJ75hecJnp6nAm0bHNKR/e/xNr2hAec/N0+yh/YTSLAi6qbtiHtU5+oehCukW0TYzgBPBv9qcC2h5HduNpBAAF9ezElRybftwh4es2icayDqbYzudk+7yDOPNg41gdSZ3FX8Fiz/Diyh+uj4nuI7E8lUxC66ikBXYYnpohc+uexO69pRjKV1osYTP9skhJCHxdwXHYhLkLDKcUjK25YgQ0UbscGuNYfawGIMKQJK4TuDWH0kU/tvhc3umKDAUY+Yce3WxxTkPvJKkMreSVha6PLWS//kwDZYgXaWtmD08jOfqZc+hPsI/1bwUjpVC889YBxEGdIzXsovJAYAbNuwlSzjI/2i/gTW+k/hkiJR2+jJZMqwzm+ZILlrbL1wYGCZPHMXMwZ3hdfD5bHgfF2NhsvfP6lXPthqdltNblvs2f/woXbI/GWF7yL9InbYRRvZobyeyhpUaUBEd1m3ad7Sje+wpsuwjqEeC8/U1oWzqETD5Q4q+uhEpxq91EnGIDotIzyfQo2uNEY+nkpU/OmXJXaBJXvdWY/w7gMQCHstQOVD+B9lMHzKjyGUY607LWFhfpEX9x93orlAYwsIh3Zbmbi0BMZ1joyux1W7xGsaAAsUPmUDOCu
 wgBoccM4
 srzsY4Ch94d54Xwcrw0kfGHq/eomiUwlOne6N4WkI0duoCRJS2DABH4Tcq6dhWFH+gfIaxOOVxeIubz3Akth6p64S8O9+gMiYySriwOKm0PE4/yJQTsuXLC1seDaUXSAVxYfpIZVaTGDmEUYpdVl46+90u+joUUHEkSpz5cpYZLeG715LkHm9ShL5fTx/4WDAvHKElhhqB1tZSO6lJLNlaXdUgr/99Eqvpqty1+Qgj89ovdiCPEAzGMrK77cFApJKuD9TSQTqxlPlS3CR1smEbubX27Fn1JZvGVp7+BkSmJzVd1gOwOdhzKuYQ5Ycfr/WT25GhdvhzlHZbKRqAM/1PvukZ2j3QavQo0QqYPKJIjnVjQ6quS7kUMMoP9qHCkkIjinyi6CoYYeNYPAxdlYRjd3iIVfDoV32jzdCNfRE7IAB2C8U2edoe7H2Nve8lILX5mdm0vEzVC0sC0js8eDYa6grS4o3ZtlVMG1nNzRsDNpeIm9YmQIuPmX5qEVo6wdVZOUjjontvxQwGwnAy9wqcAS2jP1wu/v22cuKRl94qa4hr5shEyAor1CkpAbHdxKKxQcx9lw12189jh8S+Flc0XeieDnkWZ9kHDqLlXpospzvQmZOOctenDNC7w==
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
> - [Low] mm: snapshot_page() skips retry when unaligned folio fails
>   nr_pages > 2 check
> --
> 
> commit c542510f3862cb6a0f67100e7b8656c83b667398
> Author: David Hildenbrand (Arm) <david@kernel.org>
> 
> mm/util: don't copy a third page of an unaligned folio in snapshot_page()
> 
> This commit avoids copying the third struct page in snapshot_page() when the
> folio's head PFN is not aligned to four pages, preventing an out-of-bounds
> read during a concurrent split of an order-1 folio.
> 
>> diff --git a/mm/util.c b/mm/util.c
>> index 8073af6708fbc..ef572bdff4a1c 100644
>> --- a/mm/util.c
>> +++ b/mm/util.c
>> @@ -1438,7 +1438,7 @@ void snapshot_page(struct page_snapshot *ps, const struct page *page)
>>  		memcpy(&ps->folio_snapshot, foliop, 2 * sizeof(struct page));
>>  		/* On races, or when freeing pages, we can read 0. */
>>  		nr_pages = folio_nr_pages(&ps->folio_snapshot) ?: 1;
>> -		if (nr_pages > 2)
>> +		if (nr_pages > 2 && IS_ALIGNED(ps->pfn - ps->idx, 4))
>>  			memcpy(&ps->folio_snapshot.__page_2, &foliop->__page_2,
>>  			       sizeof(struct page));
>>  		set_ps_flags(ps, foliop, page);
> 
> [Severity: Low]
> Should snapshot_page() also retry when nr_pages > 2 fails the 4-page
> alignment check?

We really don't care. In particular, we will not make this code a horrible mess
because of some corner case that is just hard to handle, and likely will go away
once we can pack things again more tightly.

-- 
Cheers,

David

