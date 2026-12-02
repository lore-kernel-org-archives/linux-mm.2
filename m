Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 31B47606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:37:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vf8fM+do
Received: by kanga.kvack.org (Postfix)
	id 5A0496B05D6; Wed,  2 Dec 2026 04:37:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 550486B0645; Wed,  2 Dec 2026 04:37:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4405D6B0604; Wed,  2 Dec 2026 04:37:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 23AB66B0645
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:37:07 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id BF4921A022D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:37:06 +0000 (UTC)
X-FDA: 85498539252.19.6F27299
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf30.hostedemail.com (Postfix) with ESMTP id CC44380005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:37:04 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=vf8fM+do;
	spf=pass (imf30.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796204225;
	b=FDyy/UyVTpqgUj4n2JA1XhAZ1ippLOmrKMdJBrth2MY+HRTfKWfHRnGBkbK+vAuYo//7o0
	Ye/GJTb9j+pPmjVv45x9IRJWAyYJm3YyXwbO4hu3Sj+Clixcz5YFejxnvsdpGdk7QgfQ+N
	kc3d7ybxjRv1tDpUE6eywE20DLGMn1s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796204225;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3Ye/5VpyA1D8Pb1PNoVSfdThhuKxnOGjDmbVC9f6c9Y=;
	b=W1FlgiT9uObuoOPU5RA5kGZfWEBcttvF38VjzkgP0e+J44BSiYl2ZQPH4N5auuY3Mm5pLp
	aRa73b1KpESWap6BQ6VmQR8fi/q4r0cufFUwNOeJvE8L3kNHBZpe1GEYGfStQGkJe5swnR
	AEegF3EMMCDr+rlV1bpU5hgSfcizll0=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=vf8fM+do;
	spf=pass (imf30.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E42591570;
	Wed,  2 Dec 2026 01:37:00 -0800 (PST)
Received: from [10.164.19.62] (unknown [10.164.19.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6EA683F7D8;
	Wed,  2 Dec 2026 01:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796204223; bh=LhGGJJDyU59i2Pyh/QmMoRDIjZU8ao3INsoluLxdqjc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=vf8fM+dou2z0gLtxyRzwbyrK28EVEZeajRBQVuAn0sPGH3/x7F96dEn8Pr3GHCHM0
	 Aj7pbCjgrfSCk+n7D7TavPiPIc/PAHTt0AbhC30giEk1nIf9HW0UKvSXMWdvWQcaRY
	 MzJq4hOQ2kcJqsGVupNDqkzrA7TyuoIAB34eThrs=
Message-ID: <7cb3d1d5-431d-4326-bcb9-6787dbd627f8@arm.com>
Date: Wed, 2 Dec 2026 15:06:54 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 6/8] mm/internal: add set_softleaf_ptes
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
 <20261123053543.295467-7-dev.jain@arm.com>
 <8bc630ca-34ef-4617-af58-ec4585bf687c@kernel.org>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <8bc630ca-34ef-4617-af58-ec4585bf687c@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: CC44380005
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: db3bn67kkuz9hu3kmiucoyp5s8tagjwu
X-HE-Tag: 1796204224-352548
X-HE-Meta: U2FsdGVkX19qHpOa7KHmNilEIGb7n5u1onbHZKS5WxAB9HmrmuNLLobqCWDR1GVDsBAF453O6shHPrWwdSCD4myFwX4FZhrk0F+jAOLZQsIboI0WPzB/jiM5R6FLH8Et3aBd8BpG6TP4Qy3nu5U5ff4rjBNznKmQJY1Kgd1oKJNUvxvn+dg180WVAlfth1gTELi2OuCB447cICp8EDusYTeAhDxVxrSwjjZf/PR/8g1HE6tuCNmF4OZ+Sf3yGAnZkLCixghbm9ZD1Z47d2PT2XYBd1FxDmI4J7JMVuIiiW1/xcaQD0kQtD3XXGanfFjeQZOPBHbVpfrTRBzFF6MRatmWV0cfD5ctmCOwRt7lDo5E37p+ckt0Ji0wPtD3L225VtkRQD7QRGjswZwWBVVAsnl0uO6aFLYprjZiJaLksVBOxXooMNLNytipSVhtn0PWCvjUaNzZ4lhhMly8CME54j1go8I335b8/aHdC+NZoxG17lO0ickwyDtx2BkYsuf+AyK86njt7QrCtWEBjGFM6qGUqootag8KC9hmGsatwD6aSZNNWjsTyI483EFLsC8H2SbV4/koubdem40BraZPXMpkNFjLvgW55vSOk+zkOqgRr6h5/JYvGKV7P07YHMhsIGHMVSoe8XWloAoRN7hpqejo7c6+v6cI4cGKGuZ6cmm6/Guusvmn3R54E8/Ay6GFvpiWSTcgRkku9RV74I7nasf43HL0kE3KqwYGtpDhhUX61G9XmhJANEfUa5APB+14FlEMVu30KQmhZt+tsP56mqZTPz+N5bPggyXbyCBqTaxf76FN0WhH3s5XbGZAPX2hkcul1QpKBUIQpyXjGgecPJM23c4qgnZcJhJDGyjCocUeHPeICvH7Rjtr619UlC9VZWwXuCp86EF4oYlZ4Xg80NwzVa+OWtldOsn/30jexNt+N8c+7TlqFbEKRTMfVMepOk7LVsjwQU3bzVea/pa
 P3blfhNo
 N6DBssIuNox02Rjuco9rCh1ypuZvwJXlaltPiMO5ceZAuvIMliRDIRIxeW+AhNAtXSry4qzh9yFpn5TQRx+ooEp50dbJmSzXjF2A7DBLeEi+lt5niMgHx/Ugrswmcz976e0M1XVQfRbTMRdPrRMqujzHYpqe4lGMkNrJ+jnp0Rls0dyVu6BhW829Etw1hBLOvtbRAhePLIOfUJtwSLpu+3LReHRJQ/nW5FT0YW4GlypWyxttIyEw2beiUdcGQn2HSrunOXazMjw18xzdNU23BVtgPoo+rlYTyFI5NOOa/v8AnHycmTrW3J7Y7o+of6QV7juUtjf4P6275VUfTi68yHuhP2BwKg4AW69ebuFSEjIfz+pcgTyoR89QiKnXCAmjpRj2YPWRHzp7/XVrRS6WQV6eEszD/UudKYqK5T8dr08AO6qw+hdV/9xfhuWa09nE1u8854FHSF6iPKLEAyp2+yIoBG92lsDrRzWyyQXkkuEW6Fg/r7462twGpFXxM5piPLto7Ksbas3D28FcD54/rors+7p4+Awl0aGZEAkecTY/cG76giKtPyh5h5Nj8mW3PgktkHm6hwBaHSuxKjFn70eMEcQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 26/11/26 5:41 pm, David Hildenbrand (Arm) wrote:
> On 11/23/26 06:35, Dev Jain wrote:
>> Currently we have a helper called set_ptes() which is used to set
>> consecutive present ptes in the pgtables. To do the same operation but
>> to set "consecutive" nonpresent (softleaf) ptes, add set_softleaf_ptes().
>>
>> The softleaves which have a notion of consecutivity is swap softleaf,
>> and those grouped by softeaf_has_pfn(). The latter is trivial; future
>> code can convert present ptes pointing to the same large folio to
>> swap softleaves with consecutive offsets using this helper.
>>
>> The other case is softleaf markers. They do not have a notion of a swap
>> offset or PFN, so future code can use set_softleaf_ptes() to store
>> multiple (same) markers on the ptes.
>>
>> Reviewed-by: Barry Song <baohua@kernel.org>
>> Signed-off-by: Dev Jain <dev.jain@arm.com>
>> ---
>>  mm/internal.h | 33 +++++++++++++++++++++++++++++++++
>>  1 file changed, 33 insertions(+)
>>
>> diff --git a/mm/internal.h b/mm/internal.h
>> index ae0c37ee3406..e72f9571617b 100644
>> --- a/mm/internal.h
>> +++ b/mm/internal.h
>> @@ -519,6 +519,39 @@ static inline pte_t pte_next_softleaf_offset(pte_t pte)
>>  	return pte_move_softleaf_offset(pte, 1);
>>  }
>>  
>> +/**
>> + * set_softleaf_ptes - Set consecutive softleaf PTEs.
>> + * @mm: Address space the PTEs belong to.
>> + * @addr: Address of the first PTE.
>> + * @ptep: Page table pointer for the first PTE.
>> + * @pte: PTE to set for the first entry.
>> + * @nr: Number of PTEs to set.
>> + *
>> + * Install @nr softleaf PTEs, advancing @pte when its softleaf entry
>> + * represents consecutive offsets. Swap entries advance through swap offsets,
>> + * PFN softleaf entries advance through PFNs (encoded by swap offset), and
>> + * marker entries are repeated unchanged.
>> + */
>> +static inline void set_softleaf_ptes(struct mm_struct *mm, unsigned long addr,
>> +		pte_t *ptep, pte_t pte, unsigned long nr)
>> +{
>> +	softleaf_t entry;
>> +	bool advance;
>> +
>> +	entry = softleaf_from_pte(pte);
>> +	advance = softleaf_is_swap(entry) || softleaf_has_pfn(entry);
> 
> Initialize both directly and make them const.

Okay.


> 
> I do wonder whether we want a simple softleaf_uses_swap_offset() and sue that
> already in the check in the previous patch.

You mean softleaf_uses_swap_offset = softleaf_is_swap || softleaf_has_pfn.
I like this, makes it clear for which softleaves the swap-offset is meaningful.

But the name is confusing. For eg make_pte_marker(PTE_MARKER_UFFD_WP) uses the
swap offset to store this value. The semantic we want to express is that the
offset is "movable". We can do arithmetic on it and it is still meaningful.

So then, softleaf_swap_offset_movable()?


> 
>> +
>> +	for (;;) {
>> +		set_pte_at(mm, addr, ptep, pte);
>> +		if (--nr == 0)
>> +			break;
>> +		if (advance)
>> +			pte = pte_next_softleaf_offset(pte);
>> +		ptep++;
>> +		addr += PAGE_SIZE;
>> +	}
>> +}
>> +
>>  /**
>>   * swap_pte_batch - detect a PTE batch for a set of contiguous swap entries
>>   * @start_ptep: Page table pointer for the first entry.
> 
> Please squash this into the next patch.

I think you are coming from the PoV of introducing a function along with its first
caller. I did not do this since this function itself requires some thought,
but if you prefer that way I'll do that.



> 


