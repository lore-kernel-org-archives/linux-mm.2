Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70A12606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 15:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJv7lDDs
Received: by kanga.kvack.org (Postfix)
	id 3C3956B05B4; Mon, 30 Nov 2026 10:36:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 374126B05BC; Mon, 30 Nov 2026 10:36:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 262F16B05BD; Mon, 30 Nov 2026 10:36:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A776A6B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:36:46 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 328AD409C4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:36:46 +0000 (UTC)
X-FDA: 85492188012.29.485E447
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 7162B40011
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:36:44 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TJv7lDDs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796053004;
	b=K5HNkHgN+Zq3kMWe12tC8/KwBPdbXWt7WDLgNQQE/9+/gxVgqvd/HTOQKBvaByJZZ3iwU2
	WuD4LxYQjycDxPoUNz6BpA7LAE5ZhJBCM/hBsDgcYCXE3OcPit/KpLh8DJFrCs7+JKpDf1
	7kVRjDC2MskJAUVYlyO8gRTVFZwA7Bk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796053004;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DQYQTJX7xTRAtOFBU/T/oK6h0lTni6gR0TxN2xaKxn0=;
	b=fbEetVYpwT7haqKkn5v9E4fKwUMBj2owsYEw1CqpAeV8swzAZWtz9NLSvT3+/tjlnsAbly
	cHzcNBHFGjXptGKZtyTamJFWdAkvl4vwvTlRZJcTdKc66FpS0Ff8BCMzBV7/Fw5nlJgRi4
	aUQOHpZTHtL7Utc3EinASaF6Pk8sddg=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TJv7lDDs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 07F2E62182;
	Mon, 30 Nov 2026 15:36:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E2F41F0089A;
	Mon, 30 Nov 2026 15:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796053003;
	bh=DQYQTJX7xTRAtOFBU/T/oK6h0lTni6gR0TxN2xaKxn0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=TJv7lDDsmTYenpxrwjnGqKl53my5Gs4BEvyDtW0DMtd+K4mgEQwwkZygMJorfCtCH
	 8QVVgYtVfFo3+0ivyASwoJn+W4wdM4Fj08FInaJFUEX9eRtViAFUFyWd4S50USTY9a
	 HVmDy+7CGBYV2yNUHRhoeOjsColtTaFEI8YrNpEQl0G1DX5HXZuO782yTavBicQEzj
	 RF2ieSLxxM01nVFvh2XXLv+x39c7pz8osd6ShHfhbqlkrpgZ8jepTa7acD/g0C+eAi
	 nMydYysK+QzETBXwQjgBV282VJ0BBshnHpPHvjeyoH4iV9BDKLt4CabiMyoazJOpKE
	 wQt5dfuUGqg7g==
Message-ID: <1c5a7108-297e-4a1f-bece-c1c6be170077@kernel.org>
Date: Mon, 30 Nov 2026 16:36:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test
 before the huge_zero_folio load
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>,
 Zhenwen Liang <zhenwenliang@google.com>, Zi Yan <ziy@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 linux-mm@kvack.org
References: <20261129125223.1182465-1-zhenwenliang@google.com>
 <0f23727a-400f-44b6-8932-e06179b34ae6@linux.alibaba.com>
 <ef6a56db-d5ba-41f1-a681-a357fb64abab@kernel.org> <aw2G5Tl82ZQ7bvL8@gremlin>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <aw2G5Tl82ZQ7bvL8@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 7162B40011
X-Stat-Signature: uqbo6iryyd431dsp4iqu79r3hh99nqkz
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796053004-150263
X-HE-Meta: U2FsdGVkX1+4Sn67aQo0yaL6wUsNIsyqcHKKHAU2rQpHjS1kfL5qAgy8mOB+KmDJvKEa8mVKqOxCuHfCYzdMT57mguUZ6m/YNdA05gPDTuW0v84qQ75K4Gqa/QWY9r7Yy6TDKgacZJ4QCDP3TjC/izjQYkQOEvaTUjepYaDaym08LXXNikeovUQXTzIOUZ9N8EWDJX3HX6nSjgk+FoAHz4oysYQqaWX0gl+JBWtttqt7AGPDcAke9NgV2cgwcVyz/SNZkUH1kZ1bcH888ILof1vkNbEBjDKC2eCZaLFyejIN+v5j6wco3ZYItU88CREd1QZvgmkD0gPaFmoIEMTFKCKRfBfS9Q1xbbI2GllYzJjq2VXtSuCtNzvzvUI5hDLNw4L3Q6Gg+gPb/By64cSImW5CkC/+8o/1wRZE0sOkzANwYD9Q9eMz3JvF+5tAXqHQFSy8qivcDDwjytKEV/uzvlCKeZCerBnppFDeS7O96KoRG8H/q7HJ8WaPtd4tf+z28WU20psHm+0DrUwTuBYvQCZGCReVJ10Czwtmq4m38W3mAO9ATn2zV8UQuutbYiVc7wZLLFm9X01FVL5N/0x/p1TdVAolprPSapVqJ1nWOmNOHpr0Qv7XPKk2lfadOASojmcGJu7Re8cs59u5pc3shVSCBwU9880co1u9t0H/BGP2oJezlzmClhFz35kkRCr+aGYgLWE8zEHQz4pl+AdHSuIL4zX+rNuHeJ9H7U1e2aDfJKHRnNrt7xkdo0YvEDHU5ID1zrx9BP2EsMpQSogV9ps2Om072PX0bjFHSiQ0z5kTs98m+Vc/tZhQ/jnIAcNmNE6/5ey3x0PPS7CBxhOwx7jSAL+xuwf0OIl21A+WUKvAMW7YnJr4nTu3vwRS0UY31tx9twCbZrXqDuMIuAXrwnvwbmtucLMO9kDsHZw/747sdypSgmTpNQZQ15YfPOaWn0r1i7IH+UAafWeMdAU
 pX6SUmGM
 eyO10CclCmUZ7TDXCwpi+u9rg6pnDa8NCGs3Bm4Gd3g83wJDBvCOqzaTHmt97o6RZ8L1tVyHDGSUi+HZqrkGRwHJg28MsqTrOOzXxDnczlxU0K1lPieIPKyiwBccw9zz9SKl2ZhfbdSLiryB2xAi0a8js021tXrtNR+FAdhdQX5TCS9XfBxuflMjiBOS5NCl4nA2Whnh9Lj1UBBruPdmTORYZNJ/GZGqMxajD/GJw4s5ehFdXTYuxyjInnOPN9XpN74fj52H0mnxGa5Ar9gWhE+8Dshu3yUwPY6pRnSm3Zr7n+d3Bcichu1ftROJNV6hKluwf9m/M/D/EK8b8iFpcgqDuMeikxhSPEJj7Kup6UsmnygGKyb6g8DOlEtHnsho8xaHlUWBNPpK4Jgy6cxLjsAuCTVE/YY80JynMnBbpO8iVGB1Jn+sKGXXZBgEtNfvP53Ep0rgsQ55iPnlt9CrnRHPSLXKPhqJcSkNy929m7PlmxwMvs64K0CF9yk2F9nOF38KyDvlON0KC4gZdH4pelEQDvVN/Y9GtxUo0Zhpm6ecw+UUCRyevCXfZ+Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 15:40, Lorenzo Stoakes (ARM) wrote:
> On Mon, Nov 30, 2026 at 01:23:44PM +0100, David Hildenbrand (Arm) wrote:
>> On 11/30/26 09:11, Baolin Wang wrote:
>>>
>>>
>>>
>>> Yes, this is possible. But ...
>>>
> 
> I am not sure it really matter that much. The window is tiny, and the outcome is
> something has smaller folios, it's not a big deal.
> 
> I definitely wouldn't cc: stable anyway.
> 
> 
> This whole thing is another byproduct of the mess that is the non-preallocated
> huge zero folio. How I hate it... Utterly cursed :)
> 
> There was a significant bug with how all that was implemented that flummoxed
> many mm developers (because memory barriers always do that).
> 
> I still feel like we should still default to that :) need to un-RFC my patch on
> that.
> 
> Anyway I agree it's more cromulent to use an acquire test here. Thanks Baolin.
> 
> 
> 
>>>
>>> Not a fan of adding a separate rmb() barrier. Why not use the acquire
>>> bit test? Something like:
>>>
>>> static inline bool mm_flags_test_acquire(int flag, const struct
>>> mm_struct *mm)
>>> {
>>> 	return test_bit_acquire(flag, ACCESS_PRIVATE(&mm->flags, __mm_flags));
>>> }
>>
>> That looks better indeed. Micht still want to document the corresponding barrier.
> 
> More than might please :) Any use of the arcane arts (memory barriers) must
> specify what it is paired with, otherwise it becomes something that people are
> afraid to touch.
> 
> But I think you don't want that in the mm_flags_test_acquire() function you want
> it at the caller.
> 
> So something like:
> 
> < ... add mm_flags_test_acquire() to mm.h ... >
> 
> struct folio *mm_get_huge_zero_folio(struct mm_struct *mm)
> {
> +	/* Paired with full barrier of mm_flags_test_and_set(). */
> -	if (mm_flags_test(MMF_HUGE_ZERO_FOLIO, mm))
> +	if (mm_flags_test_acquire(MMF_HUGE_ZERO_FOLIO, mm))
> 		return READ_ONCE(huge_zero_folio);
> 
> 	if (!get_huge_zero_folio())
> 		return NULL;
> 
> 	if (mm_flags_test_and_set(MMF_HUGE_ZERO_FOLIO, mm))
> 		put_huge_zero_folio();
> 
> 	return READ_ONCE(huge_zero_folio);
> }
> 
> That version LGTM so feel free to add:
> 
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Can you take a look at v3, if your tag applies there or whether you want some
changes?

Thanks!

-- 
Cheers,

David

