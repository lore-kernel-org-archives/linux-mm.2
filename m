Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DBF69606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6yP5F0x
Received: by kanga.kvack.org (Postfix)
	id E016C6B05CF; Thu, 17 Dec 2026 02:45:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DB1D36B05D0; Thu, 17 Dec 2026 02:45:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C79846B05D1; Thu, 17 Dec 2026 02:45:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9B8466B05CF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:45:16 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B8BBF1A022E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:45:15 +0000 (UTC)
X-FDA: 85552689390.05.DFBF54B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id DF2BF100016
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:45:13 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=O6yP5F0x;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797493514;
	b=hcr4+7BHE7O+lpEx+y6HdqKB+eNr6hXz12IjvDpr+JTASfIbbf+xWCAh94Vsj+KKyzNwCm
	RLuU4UnASUqE8dizcpf6qpK2FA4wMPHkdNxN84o7pnBAy7OyOH7xNZZqkxiiak7gacUdyC
	hW/yobPk9NpLWKvxVnRPXG/YRJAX6mQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797493514;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PMi8rlMaudW3c0RKKEC9k6Rw9nT4kwu8YeBl/W9Mu74=;
	b=7FSt1++SMjoSzvMzT+60s+YvUa9uIDewyKlku52gzjbvpdPqUOPnJ93trrt5yYbX24hDo7
	tBMpk4FZR5mF4b65DOdMdvUc4QQUiS2qy1CgLn5fynm0ri0a5MnqauliYKuxprmCqceBk4
	AhXApr07CGgziSD/PA6DhS0bTXhuhBk=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=O6yP5F0x;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2E28740AB5;
	Thu, 17 Dec 2026 07:45:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 634161F00936;
	Thu, 17 Dec 2026 07:44:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493513;
	bh=PMi8rlMaudW3c0RKKEC9k6Rw9nT4kwu8YeBl/W9Mu74=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=O6yP5F0xma8OMpzAnACU3slr4PAwoHMVBQFRovtCWDK+gh/s1fidgQafvJe2VIku0
	 3CR17bga8YmfW8mMR2Xh80t5xZ8ZcBDVufIDoFdayTgcU+hSm0ybKFD+G2SgsFo+RC
	 Wi8djSwk/yC1JeA0bHbB8hPDAUIs0qNkf/teoxRJzElDwHUppwz/hqortz0mrwHaYh
	 cSYC8KFhPq/SkfwMYJ0dFQC/zayHB0IsS6ERt9/GTwyY6SSeNk6aGnc3DkHPCC+nID
	 T8100SOt5HxjLQ1O2b8HGFsiIDx1vYxMeAMbp6DrYbwwNDQJXALCgUerUdFHT0op5O
	 Bdl38MSOjbRJQ==
Message-ID: <9a09d2a3-180e-4163-9f96-f255089feb93@kernel.org>
Date: Thu, 17 Dec 2026 08:44:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 10/28] mm/gup: don't follow special PMDs and PUDs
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
 <20261216-fixes_core_4-v1-10-294d43c772ab@kernel.org>
 <sashiko-outbox-274702@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <sashiko-outbox-274702@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: wwwedccahxeiet81do9i4cxbujnbrnd4
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: DF2BF100016
X-Rspamd-Server: rspam07
X-HE-Tag: 1797493513-199848
X-HE-Meta: U2FsdGVkX1+AsXYKHAxnN33zpm9L59YQwGhQsG8bbbN05iXIoaL8jn08XMJTI2YbGGHYY/DeLmFwCMFxw5bASBzdPTHOOPnKIvKM0Y/yZfeOTZMopOkhR049ouFY8SWxF81MnEutppwviEI3F7xcrArMHAFjBTyViBXGI6h3LbSzl+ageR+z02o9zoaoRSZjM1uV/8kN5kjHs84zow4e28EUHLlCl3caMlImU/4ENdBmYg4VFC5XW6x3pz4b5Q3Nvw5SxhSs91ZhhSGnGRKWc5sxIZ/WaC5oYcj+JgmZO2g/9AElqQTdKnU6bhIYHT0yLA/0mbcq1ekXTE1aaatNOCbzxQQ/vs/LSAVtjwJSNOSaTh+Y89unm8jV1fhlrZnBl1kDFjYhyBp73eZQvafQxvw2rHol10V50MT6pJUlusoHmfKRcDp38Q/ziw78L9gVb4cQqmsfOfEX30mLvwePAjTd/Q77u7OvnYq79XgebSfxW30Ba350srpW+1Sv1NsnuDD5PM5uC7SS3Hly8QeX2JRTabNfy12MNYGEynpf9JFW2Exh4Z2gCziHsG6aGQJ7YxWxIPT5kFL7ajTClMcgxS9GdUo51Adc4IfkO8cD/l9BsNwkD1UANGoGmKiMG34bbEox1yRB9waviEniqBh0VbDvw0Ha0fSze1OA8qtpfCU0GbhS/5de6pJtPutXqcGlg7fJCs8D/OBBBn5WfpsTmCim/7LtsIjImJVovgLyU1fDq4gZmjqNBNCy4M+HwOJj3wEo0Jh1AFzpRx5Zcnq6QVdxSiHoeaLDSDyoXL7JkENBecSaZ/qBhRFYTNXjYn8YbVmaPvJUpOIVB0r9PuUgWleEJkOPrqQpjATWkANyeWKl88QEPQWlcXBJ5eyjvAXc5kr1uptq/jW7/fmSSo+gIM1eUZtrSCEilngaBTsGzpcczChwzuZf5aH0f4xBFftlukSv7Q/XoGDwW4NHcGP
 cLAifFRc
 GpBK2jhxEVv09AfMYBxbhjuKhrEzp5oo2nYg4OVvVeLVoivgF+PUJkkYAt5WNnSsh7FlWnGC0YC6Zqia4Vh2OBUVCSHqBKG7D8Xc4IjLULhdzv25XerfJ48rsI21DLCmPDBHsRdkr2lFVZeUo0c0Y70QzvzjZisTnjizn/4gr9AXjiBsSfWkywSspIKXmqfgXG8A63ZPPXrJqwutXVeAZ6hd3vRz8tCGT8I2VE2Ufqzu8jd8C/NgDp/DZJpl/gRnO2Hv14Vb492OL6K7pHOxQrx0KwfQLlOEPj4Znn034alV9sKPsCEJUNQe9ANqN4koaN+ep+BGKIHKledQYCR0qRSqeX+KxxTnsDStidiKpAqns5WNJBUtjXXeeN+JQ1auRSp/dVJV1K+r0dmtaqyOOvCJrmV7CRAnaq9x2OzFxX+YjLbYambC2a9xiKNs3yWbWrqsMNLncvEedK959ZznwVKtg99a1+yh8AUl2FZSMJLWDTKDkdWoFAyYb9rAtEpTznQpzRKJ6Xb6EI/98XQ/0sCbI6vWuNqwgLQgQxG8b1l7fEWFudfQbUSecDnwrteozzcMIgNUVSCh+r78=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 08:38, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/gup: follow_huge_pud()/pmd() leave page_mask unset on
>   -EEXIST
> --
> 
> commit 3d974c35cc6e540dfddc49433f22d2abdffc3cbc
> Author: David Hildenbrand (Arm) <david@kernel.org>
> 
> mm/gup: don't follow special PMDs and PUDs
> 
> This commit updates follow_huge_pud() and follow_huge_pmd() to look up
> normal pages via vm_normal_page_pud() and vm_normal_page_pmd(), returning
> -EFAULT on FOLL_DUMP or -EEXIST for special entries other than the huge
> zero folio.
> 
>> diff --git a/mm/gup.c b/mm/gup.c
>> index 00e61a5aebcf7..86a9447d3ca91 100644
>> --- a/mm/gup.c
>> +++ b/mm/gup.c
>> @@ -746,10 +746,14 @@ static struct page *follow_huge_pud(struct vm_area_struct *vma,
>>  
>>  	assert_spin_locked(pud_lockptr(mm, pudp));
>>  
>> +	page = vm_normal_page_pud(vma, addr, pud);
>>  	if ((flags & FOLL_WRITE) &&
>> -	    !can_follow_write_pud(pud, pfn_to_page(pfn), vma, flags))
>> +	    !can_follow_write_pud(pud, page, vma, flags))
>>  		return NULL;
>>  
>> +	if (!page)
>> +		return ERR_PTR((flags & FOLL_DUMP) ? -EFAULT : -EEXIST);
>> +
>>  	pfn += (addr & ~PUD_MASK) >> PAGE_SHIFT;
>>  	page = pfn_to_page(pfn);
>>  	folio = page_folio(page);
>> @@ -797,16 +801,20 @@ static struct page *follow_huge_pmd(struct vm_area_struct *vma,
>>  
>>  	assert_spin_locked(pmd_lockptr(mm, pmd));
>>  
>> -	page = pmd_page(pmdval);
>> -	folio = page_folio(page);
>> -
>> +	page = vm_normal_page_pmd(vma, addr, pmdval);
>>  	if ((flags & FOLL_WRITE) &&
>>  	    !can_follow_write_pmd(pmdval, page, vma, flags))
>>  		return NULL;
>>  
>> -	/* Avoid dumping huge zero page */
>> -	if ((flags & FOLL_DUMP) && is_huge_zero_pmd(pmdval))
>> -		return ERR_PTR(-EFAULT);
>> +	if (!page) {
>> +		/* Avoid dumping the huge zero folio. */
>> +		if (flags & FOLL_DUMP)
>> +			return ERR_PTR(-EFAULT);
>> +		if (!is_huge_zero_pmd(pmdval))
>> +			return ERR_PTR(-EEXIST);
>> +		page = pmd_page(pmdval);
>> +	}
> 
> [Severity: Medium]
> Should follow_huge_pud() and follow_huge_pmd() still set *page_mask before
> returning ERR_PTR(-EEXIST)?
> 
> In __get_user_pages(), when pages is NULL (for example during MAP_POPULATE
> on a VM_MIXEDMAP mapping such as /dev/mshv_vtl_low), an -EEXIST return
> falls through to next_page and advances start using page_mask.
> 
> Because follow_page_mask() initializes *page_mask to 0, leaving it unset
> forces __get_user_pages() to step one page at a time across the entire huge
> entry, repeating the page-table walk and page-table lock acquisition
> 262,144 times per 1 GiB PUD or 512 times per 2 MiB PMD on x86_64.
> 
> Setting *page_mask to HPAGE_PUD_NR - 1 or HPAGE_PMD_NR - 1 before returning
> -EEXIST restores huge-page stepping while leaving callers with pages != NULL
> unaffected.

It's hard for me to see why we care about optimizing some corner case. Can
always be done alter, if we really care.

(but all of this is getting reworked by Rik soon either way I think)

-- 
Cheers,

David

