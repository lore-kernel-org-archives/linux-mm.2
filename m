Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6DFDA606A330
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IiN+OgJn
Received: by kanga.kvack.org (Postfix)
	id 67EF76B05BE; Mon, 14 Dec 2026 03:33:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 62F086B05BF; Mon, 14 Dec 2026 03:33:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 56C4D6B05C0; Mon, 14 Dec 2026 03:33:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D7BC86B05BE
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:33:32 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 89CEF1A0312
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:33:31 +0000 (UTC)
X-FDA: 85541924622.21.DED41F1
Received: from mta1.migadu.com (out-231.mta1.migadu.com [95.215.58.231])
	by imf27.hostedemail.com (Postfix) with ESMTP id 74AEB40006
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:33:29 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=IiN+OgJn;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.231 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797237209;
	b=OtAP0PX9XREqoI6mvbpAeIoHH30NcyHkSOAL+cAwKtx+PJLpk18qg5YeB8l7pfvO7x1lwv
	oeSpqNlmTXgqbeFlOooOjooDLkFFUh+D+RDUm2TpsS8k/S8uLJkIJ/pzW9DtuP6fSg2+4A
	mVvs0k0uZTOcaqEMX+UdrGMpelbJsyE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797237209;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7K2Yd+TEUC6CuUcr6tVDq8TvnNFpAhtw8ojlWNwRRm8=;
	b=8oBTpKlVS8VsjAMeaHiADmajdwHB8rZwzQgqqVx/A7LPtF5C+G9H2yM2vKKBZ3sfivT/Fg
	ubrWT9XVz0YQUoBD1PukSYYllQGbf56s7B/kBQBxfEFCrqn+FRYJ9heAmGFIww0zUfyslH
	+/zYlUrC8li8Wko6slEHmYqp5tJ0pd0=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=IiN+OgJn;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.231 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=JkUB+xHdLcdc8HmRBHD22RqlObe3U0weOhZBLNMNMY0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797237208; v=1; x=1797842008;
 b=IiN+OgJnSjOH4joJdo0L7I3v5PoKj2UD6FLHFCQiLZUnbzrk7WSU04uE4KbfwzjFYTbgnVPi
 zcROzm73F+YzSpg3AKA4E/GSJNOkjYmCYHNHN11rwu33WYt/izVlmxLZAqwSaqG4KZC1GtXSJiS
 rrobwKDRNSxvhZqQVt0Ochn4=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id ec03d8e6099abbeb;
	Mon, 14 Dec 2026 08:33:27 +0000
X-Mizu-Trace-ID: ec03d8e6099abbeb
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] s390/mm: fix vmemmap for memory above ident_map_size
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261213174714.10198B51-hca@linux.ibm.com>
Date: Mon, 14 Dec 2026 16:33:08 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 linux-mm@kvack.org,
 Luiz Capitulino <luiz.capitulino@linux.dev>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 David Hildenbrand <david@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <23864DA4-A3E5-4AD0-88EE-2A424EB28341@linux.dev>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <20261213033405.3936029-1-songmuchun@bytedance.com>
 <20261213174714.10198B51-hca@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: xikd74x8nygw338cagf31suph5y5udde
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 74AEB40006
X-Rspamd-Server: rspam07
X-HE-Tag: 1797237209-539364
X-HE-Meta: U2FsdGVkX1+CdHp+rjUT/d+4fTg4ZF81BQoEz+tFM9ko3ZroFIpy6Jn4gIvvCSEUXq9+UQdCIYzDKc/mJheV58NHzmUWLUZDFn/CCEEtyhEjmwl2o2ZPv8z7en72K9xTBEQJmY/BkHJcGsWlgruIpQcg8FNK9zdF3+VW86IMM2bBOPagjBiDG50xQaO2i09Xd+ksrv3uUAKPwLvdcYGGiVFpc6wV2/guQ7fPWUcitCToqF3ze6ZWmhAM12nXFqzbx8BrPZpkIpq+AGUwXoWSN6YtnRQiaO9LmyYvMzjI376aJeddNpiPZeRe7JPYVwDqrxS7+x6HS9EycLvQkz5OQlw5FJ+MeAt1FpcryaR5VZu9khbo6n/tZYNqHSp7tAdRsqLUTVDtpXbxn2xiLMUeX4HLCXxcxKx7DHVKr/jO8Z68o1W2sMtpFvSAZbQBlj361pvQQee0fXsEWGUCIt+JiwcJLjE5Hp55c0hsOhP6gStxC+FEd3Vq2JxCSdT5D2c/vdI7z9cwnDXZNCZ76UjgJ+Rpap8fNB1N8R2OSMe9Fyz1e0owLtKfw4WX8juzJ0uSv4avofuh3ayz6mb98swLnj2B3Qc2C6LYMQtmy3PXuYEtm1BjX5B13210evf4zZ0h3ECwREyTbjr6Fnexh13SWVe9Tf3LZJxigKA4kb+i101KB3YGoyfxqKzzQ8vCJ3GBwzO5zeDHFNRdfUw55daW9TyOTUTuIgqosqlBAoLy9v3Nr4pPBHV0XNXuqA7FguxxrlUrWIW1BQ/FmLYbi6I38GbgC0e744vl5SU1TPCM0/oaotlASe5juJW2+t9Xg88wDMblR832XKD5g61uG7lLoeWlZJ2qdOIE696XmhelTqm81Tma3SnjdTWwMF9X/Q7lkGo67OOhBOkIndSiw/snBXGVd0cfZnNpADnwSslAQ8fKT+3hP3UnjxqUZQmjbCx2O/1Ykjg+RZDypPdVmdQ
 aWIAmPTe
 WPdbSicI4Zmr73wa8gMF5ccD6DjuBeKsA/z/flOfUgx2KgHOGVXepqwKT+V7FwY97EylBjiIytEDwBl5ZQKlw21hkAVH1FVhBa5MiKz70qbJngx3qcnwjhyWWnBqurYiVt5Kzctn7d+YzOKQhPlVrMnUQLEZTSofla4dKbUytbzRaNBirZQ4Y1JU9Bty27ZgRa6561KwYeZHY/6EKnupzfreVl30oP2qrmFH6SBdon9dLRC7z6ujljUklNJkeA5Bibw9wcvC+T2xhCFDik0aTtBB5+yBd7hzufftlEYaVH7o/mJpDQ1CetAFszY8YXGJLg92Ko5b4DL83YtkHAKnF5GQo196oa2k5t/dzAcnm4gbdcoLeZSrATjjyhQz/MxwzqVVNnoaZxMZMBMdu7M8NFfO0QpjBGAycIprJrkQLA8SrEZaGZCrknqsHmqYHg/ZpugM0PXzy76V2xNZCvdBfPD/86XfiTzwO5NbOeykJdcoGy1RPcxW1WPD5gzGpuIu8eBuVfCgqhboN8DxTDyJZM/GEj2rgjAe0X6Qn2nER0b14lOQa9nhU9Zt1XS9vOQmZrE9lQZQ40a0DrItG3HmkmgEzNg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 14, 2026, at 01:47, Heiko Carstens <hca@linux.ibm.com> wrote:
>=20
> On Sun, Dec 13, 2026 at 11:34:05AM +0800, Muchun Song wrote:
>> The identity mapping and the vmemmap only cover ident_map_size.  =
Since
>> s390 does not define DIRECT_MAP_PHYSMEM_END, the generic fallback of
>> (1ULL << MAX_PHYSMEM_BITS) - 1 is used instead.  That limit can =
exceed
>> ident_map_size, so mhp_range_allowed() may accept and
>> request_free_mem_region() may allocate physical ranges above it.
>> vmemmap_populate() and vmemmap_free() then operate on vmemmap =
addresses
>> outside the vmemmap area.
>>=20
>> Define DIRECT_MAP_PHYSMEM_END as ident_map_size - 1, the highest
>> physical address for which the kernel can create struct pages, so =
that
>> the pluggable range stays within the area covered by the vmemmap.
>>=20
>> Fixes: 4ef589dc9b10 ("mm/hmm/devmem: device memory hotplug using =
ZONE_DEVICE")
>> Cc: <stable@vger.kernel.org> # afe789b7367a: kaslr: rename =
physmem_end and PHYSMEM_END to direct_map_physmem_end
>> Tested-by: Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev>
>> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>> ---
>> arch/s390/include/asm/page.h | 6 ++++++
>> 1 file changed, 6 insertions(+)
>>=20
>> diff --git a/arch/s390/include/asm/page.h =
b/arch/s390/include/asm/page.h
>> index 56da819a79e6..32a13d6d4358 100644
>> --- a/arch/s390/include/asm/page.h
>> +++ b/arch/s390/include/asm/page.h
>> @@ -203,6 +203,12 @@ extern struct vm_layout vm_layout;
>> #endif
>> #define ident_map_size vm_layout.identity_size
>>=20
>> +/*
>> + * The identity mapping and the vmemmap only cover ident_map_size.  =
This is
>> + * the maximum physical address for which the kernel can create =
struct pages.
>> + */
>> +#define DIRECT_MAP_PHYSMEM_END (ident_map_size - 1)
>> +
>=20
> Ah, just replied to the other thread. But I think this should be
> max_mappable instead. Guess Alexander can adjust this.

I honestly don't know much about the S390 at all, so I'm going to leave =
this issue
with you. Does that work for you?

Thanks,
Muchun


