Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 31705606A332
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 08:56:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bX9lnSWG
Received: by kanga.kvack.org (Postfix)
	id CE4E56B0614; Wed,  2 Dec 2026 03:56:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CBBDC6B0626; Wed,  2 Dec 2026 03:56:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF8BB6B0624; Wed,  2 Dec 2026 03:56:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5E1DB6B0609
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:56:33 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 804B0401E4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:56:32 +0000 (UTC)
X-FDA: 85498437024.02.D082B2E
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf27.hostedemail.com (Postfix) with ESMTP id 71D664000A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:56:30 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=bX9lnSWG;
	spf=pass (imf27.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796201790;
	b=6E5oifbx9nk0DAYbB+xHOuDDyDJDdaFvcGVXxPqKFsPsuMhb+AKEy9btUhPTWBuJytJFhI
	GRsQO8ETOdNYFOfhJ6flY1VTnE4gHXE+F7lbqogzQkRdM6DzQwcx++Cv66KUyHDCLhsu+H
	FxJEM2v2kjq+jZg3T/uxkhtxJeKF4Ks=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796201790;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ksQhux31GDYu431RmYHcFJ1ZlTKBcSnFX2aLxhWbzls=;
	b=ed1CW4HUU4hzWSYq1qjrYk2f2P5VRZI0oXQzn0fN7Ri/RIMduSnMoWcU06e7yoPfy4iLUk
	4g9zyGkHLZUmVFslrIvGB5k25tpAQNeXf93qrrbNGta4XhoVnoyueQWcJmaF+m8EaOptUh
	/LClwgODTHi/cpYyuPLDeOxQj64Rx88=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=bX9lnSWG;
	spf=pass (imf27.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CC68B1570;
	Wed,  2 Dec 2026 00:56:26 -0800 (PST)
Received: from [10.164.19.62] (unknown [10.164.19.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4A4CC3F86F;
	Wed,  2 Dec 2026 00:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796201789; bh=eKoCsDgFTUOziK0ouw/u08L75iPLtCuZZnttj5VHZXk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=bX9lnSWGLt8Xe3X2+HeUUast1IJr86+V/zSENjJDVulusvJKe15NP8GQt2urmWFZe
	 OKyIBIXJAKKkn+1GRl7aFPXIY3SMGuI850AVivSolOoFzu7hlbmH/BKLk04ul+o5uu
	 5C1A5y1mvbHjohfe9pod33B6H8FFXpCxXp1TTSEA=
Message-ID: <6a433872-f869-41b1-9e9b-73d5828e1802@arm.com>
Date: Wed, 2 Dec 2026 14:26:20 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 4/8] mm/rmap: Add batched version of
 folio_try_share_anon_rmap_pte
To: "David Hildenbrand (Arm)" <david@kernel.org>, ljs@kernel.org,
 akpm@linux-foundation.org, hughd@google.com, chrisl@kernel.org,
 kasong@tencent.com
Cc: riel@surriel.com, liam@infradead.org, vbabka@kernel.org,
 harry@kernel.org, jannh@google.com, lance.yang@linux.dev,
 baolin.wang@linux.alibaba.com, shikemeng@huaweicloud.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 linux-mm@kvack.org, rppt@kernel.org, surenb@google.com, mhocko@suse.com,
 pfalcato@suse.de, ryan.roberts@arm.com, anshuman.khandual@arm.com
References: <20261123053543.295467-1-dev.jain@arm.com>
 <20261123053543.295467-5-dev.jain@arm.com>
 <bb5c7dd1-7348-411e-9bcb-cacdc1ac0097@kernel.org>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <bb5c7dd1-7348-411e-9bcb-cacdc1ac0097@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 71D664000A
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: 99yrty5m99djmmen6yoj8m1s7ziora64
X-HE-Tag: 1796201790-330684
X-HE-Meta: U2FsdGVkX19Zp+eiWghi7gkTM9m4+gW30BmhcfkM+jdeYdQTZ0X6N+dJ03k2FjW63cu4gBG74CtnbD6L3JxTY3ZSRlhqwR/ihb17ONnXDZgD3BOfWb5XYS0sfyGKX8x7b6UHRk5z6a8mqIcQH3vSn1cLcSjkevUie3MslpPCSoor+NLlT7/TiKckS0/GIR2u8//scjvqYyGgDXz0lp462lsfpHOtmVe9oxuGIKnYSmCSBCxZ0F3EXbsko1vmZvTGYY4Veo8PfcfA2PJBIvCd1ZAuKdLlWe2iH9FuhzSMEECliq2rDtbajKV7CXwG1E2pSmUQ7XYODPpAqTtDu6n9LNRVzL72/8mPljmSnzj1l3+yl2dw6nKGiYB2Tu1eeUmFbHv9Awq5ObHgQ0/UwFXsVCfN+tfQwtDjNAV+aRphKXW6ANd4tKl0jlUU/BrTIUpnTTO4uRJAbIPdMFLNETQSE8p848WxAa+bpIwWFOv007qFl/pboHmlNa0qk4P0VPIv0YK1n41iRt1Zm5Mhr5aa0qwKxvT7PLSgSkHRDuAkSV9uMHhPBibi/Qa/EJBgmCoEkEnP/tU7LtMvCvP5hlRpDSKzJqE0ZuVNmqaoZydorjDDDuuEyino0FBcJkAQ9m+vycKv4L8kz+7azx+h9KAtOWp1F/XmMb2H7FAWbS2rPGc6M8Vhhe7WFDub+Fq0eo4QPF1kMeNBsX8YBWSoZX1bAIKfzaTLDv2IPQPAKGqdl2d7Bm8Wkfh29f/16DWY+s+u/ZELoC0gLUgBoXkWfopIA0L72RSv3Px71gMmJulcIh2eOeiLCeUOsCl4FymhK6oJ2frv2dMkxRdLP1LazDs9Y0H2/mjRePyVbBYqM8S0SleZLccnH+5gc4MRwRfQsrVHlIlF20pWqgO6a5l60dK19RmLQQRI+8Gt4y7XCva4TPEhWCKqjjyMCJmwaRlaY3liWi9Fpv7ulIk2wcu+riO
 KEvY+BLY
 ccJrr/upMM+6JI+shllbmCfnXUcbdYa4aK8VaegOL3yJd6OCOJqAdkozM4JZL4getxkK69qwwoZQV+1h/lDP5hwOidwud3fmqkhU/uda/1Dm0s8xXWr30HrwGPQQ5MWfYFNA7Nt7a0oZKhCMCDWAVXZzXa2detougWMXXNVUA5+VOKsYlmO9KwUaZed8tYh4ldX+piWeOHc0NYXxvXKmsyEKdzJcvRerounH0W6cWTGFmdJ6u9+q+2w5nNScyoAajqM/KcrspMzt/yxLF5sEkDiDNIgzdXzQnb1ANQwR8Q2r0H7DuCHssyw+3ezApflFjNpwGMA1oBeV7YA8nRJE9QF3L9BIHq4+bDdJDz5YmXPAusVNJVtoKZICGVhrgs7+fLco+M+6blCzPXJajwHP77yhIlIHBNvMmWj3SCdWPwOZmSkr/FU7U7fQkdDNX/uZuYVH2vWI0L1nmwtLWWbSjvf5w+Ac7z42/loPdiwjVoTU6geVoJqNZwk1toP+Z3a4KXwrCx+5BROnNesK62FUzZ1G9E3CbdQWJ5xg20aonFozV0Ctqz3Y6tZ5x4acOjkdeXqJG+HFJ0sm0KRx4BPeg6XRGcg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 26/11/26 5:24 pm, David Hildenbrand (Arm) wrote:
> On 11/23/26 06:35, Dev Jain wrote:
>> To enable batched unmapping of anonymous folios, we need to handle the
>> sharing of exclusive pages. Hence, a batched version of
>> folio_try_share_anon_rmap_pte is required.
>>
>> Currently, the sole purpose of nr_pages in __folio_try_share_anon_rmap is
>> to do some rmap sanity checks. Now, clear the PageAnonExclusive bit on a
>> batch of nr_pages. Refactor the function such that the clearing of the bit
>> can be done at one place without duplication.
>>
>> Note that __folio_try_share_anon_rmap can receive nr_pages == HPAGE_PMD_NR
>> from the PMD path, but currently we only clear the bit on the head page.
>> Retain this behaviour by setting nr_pages = 1 in case the caller is
>> folio_try_share_anon_rmap_pmd.
>>
>> While at it, convert nr_pages to unsigned long to future-proof from
>> overflow in case P4D-huge mappings etc get supported down the road.
>> I haven't made such a change in each function receiving nr_pages in
>> try_to_unmap_one - perhaps this can be done incrementally.
>>
>> Add two WARN's: check that the batch is entirely exclusive (for PMD
>> callers, need to check only head page), and that there are only
>> PTE/PMD paths converging into __folio_try_share_anon_rmap.
>>
>> Reviewed-by: Barry Song <baohua@kernel.org>
>> Signed-off-by: Dev Jain <dev.jain@arm.com>
>> ---
>>  include/linux/rmap.h | 58 +++++++++++++++++++++++++++++++-------------
>>  1 file changed, 41 insertions(+), 17 deletions(-)
>>
>> diff --git a/include/linux/rmap.h b/include/linux/rmap.h
>> index ec1e85855be1..d65de8184ecb 100644
>> --- a/include/linux/rmap.h
>> +++ b/include/linux/rmap.h
>> @@ -746,17 +746,25 @@ static inline int folio_try_dup_anon_rmap_pmd(struct folio *folio,
>>  }
>>  
>>  static __always_inline int __folio_try_share_anon_rmap(struct folio *folio,
>> -		struct page *page, int nr_pages, enum pgtable_level level)
>> +		struct page *page, unsigned long nr_pages, enum pgtable_level level)
>>  {
>> +	/* device private folios cannot get pinned via GUP. */
>> +	const bool pinnable = !folio_is_device_private(folio);
>> +	bool exclusive __maybe_unused;
>> +
>>  	VM_WARN_ON_FOLIO(!folio_test_anon(folio), folio);
>>  	VM_WARN_ON_FOLIO(!PageAnonExclusive(page), folio);
>> +
>>  	__folio_rmap_sanity_checks(folio, page, nr_pages, level);
>>  
>> -	/* device private folios cannot get pinned via GUP. */
>> -	if (unlikely(folio_is_device_private(folio))) {
>> -		ClearPageAnonExclusive(page);
>> -		return 0;
>> -	}
>> +	VM_WARN_ON_ONCE(level != PGTABLE_LEVEL_PTE && level != PGTABLE_LEVEL_PMD);
>> +
>> +	/* We only clear anon-exclusive from head page of PMD folio. */
>> +	if (level == PGTABLE_LEVEL_PMD)
>> +		nr_pages = 1;
>> +
>> +	VM_WARN_ON_FOLIO(page_anon_exclusive_batch(0, nr_pages, page,
>> +					       &exclusive) != nr_pages, folio);
> 
> That's a bit nasty. Better embed that in a #ifdef CONFIG_DEBUG_VM block and make
> it readable + throw in a comment.

I can add a comment for sure but how does duplicating #ifdef CONFIG_DEBUG_VM make
it more readable? I can write it in a single line too.


> 
> 
> Apart from that, LGHTM.
> 
> 


