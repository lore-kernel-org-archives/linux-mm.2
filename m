Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2D14606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 14:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAUkE2Gb
Received: by kanga.kvack.org (Postfix)
	id 865076B086F; Thu, 10 Dec 2026 09:42:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8157F6B0871; Thu, 10 Dec 2026 09:42:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 704716B0872; Thu, 10 Dec 2026 09:42:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 0A6046B086F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:42:08 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 97A5FC0717
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:42:07 +0000 (UTC)
X-FDA: 85528338294.27.1B46C6A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id BD9321C000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:42:05 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oAUkE2Gb;
	spf=pass (imf21.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796913725;
	b=15iOGPkyhK0ox0jwNHpPamBV0WRJ3UZWKxuAWUYEEaVIN38AeG2BZ3v+lPcfiYDBc0EyPj
	4QJqQIrcmzs8lyQ4pcNsxMSStccPXhOdVx2s5VLtAIVNfj1kJK4mWBrhOH6epKCW+zbf41
	E9WObFoArQ8Puxi+7rmD+g6/35BaGaM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796913725;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=st0zOARxicODzJkWoOu/buh5LZIcvKbwaaLta0u2jrE=;
	b=rVmKK64IC7wN1NgSYzTgAiw8ZjqzIeUGFwrNy+fHf1KfBRKH5KymLRxRuosOId5V8XV5j+
	TdaN9BnupdmoXc6UxihoLfAvHa4Ny5LPPIHvbHVQ3buwvBrvDr47Obe/DXcIw97yrLY/FA
	mOwn1sspDyyRambj/AUX7AVy0W3tg2o=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oAUkE2Gb;
	spf=pass (imf21.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1BE04457F2;
	Thu, 10 Dec 2026 14:42:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D7071F00A06;
	Thu, 10 Dec 2026 14:42:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913724;
	bh=st0zOARxicODzJkWoOu/buh5LZIcvKbwaaLta0u2jrE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=oAUkE2GbiXFRA4W+b/4b5ajNSMO9aVO58JA1IpnPb4RK0eNyjuVlUmmxAJLNfyr2W
	 D2z0qJk8NT4HOTwMSzbTC6yCoadSGnfbdEBfgenhcUGbPwa9/OVHzo695uN8zLljZw
	 OpYDw2yAXHrOHou2dAYZvdIl066SvEtovnFhxRbUW+2eMGK/J3bklC4CzGkiq251kV
	 br0uvqeivsDOHY2uix9dGsSSawscdzI9E6uyOBhOh8ORQJgNmNEF5KOtZPU/ImR5l+
	 yzCtMn8LphQFDw32KlNiYdMQIbzxzAfnA0gDt22f2SrSfXC+mUz96Yk/gP7RcCYaci
	 JjGnU3MLMDDvA==
Message-ID: <c5ccf028-53e5-4d80-a7e8-fe7e1336b04b@kernel.org>
Date: Thu, 10 Dec 2026 15:42:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH slab/for-next] mm/slab: fix a hang in sheaf refills for
 __GFP_NOFAIL
Content-Language: en-US
To: Harry Yoo <harry@kernel.org>, Chris Mason <mason@kernel.org>
Cc: hao.li@linux.dev, cl@gentwo.org, rientjes@google.com,
 roman.gushchin@linux.dev, david@kernel.org,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261209050705.18210-1-mason@kernel.org>
 <axq4QHNOsF2dkE36@minisforum>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <axq4QHNOsF2dkE36@minisforum>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 5pxsr1dedxfykwrmnbbfbdzqxp6rrh4n
X-Rspam-User:
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: BD9321C000C
X-Rspamd-Server: rspam01
X-HE-Tag: 1796913725-507951
X-HE-Meta: U2FsdGVkX18yjzHp416L/DKY7l0KBdEP134jY3FFYTsXXSe4K27zb0EQifvKLf4iSVFmaaIVxwoVqppt5+aGq4BCPmyqkcdyImsNEyLv4PKD7kzekYqQwocw1MnGFwRoVr7tGF224xG8jnQXYpeHyPw+l+hTw8LFAUxAjbhh+Z9ar3a1XkErUttOMcpWycSO8Q5i3zwp95/HtNxDoEaGGOsj9JLu7d54gknrgYdabmYIiW35DJ9xwtvS4sVsS6q89rIpSTGX/KxuVceHb9NeoaFAeYvKGpAjcyGvAAqGkMLOguHIRLC9G6VjbWo8qKt2/N8H++0dMZaGwaHUPOvXFDRPFsiCFWBj+z3gvhGNVy01Tn3AEiBxdbCoCM37nzJtnCyOitJ3tPvns4vmm5f5tIVbBvI7LY2BduZ2pUA9Ff5FIaUU8jvv1zgjEmJGtIJOIwSZglsQf3ghiHJisqtiQzuyLtkoSt25evM//7bCPudwrHwap20tA+WWmzzJJDGjrk41zoBINY7h/NZPWngkl3H0okKDDs2CL4QGuqLd2GKEg/bsNX/h7DIRlkZJraOiyX2qPREVPgblztqbiu+QC6LTKPrcRfaaLEdcfeSuUJHE7XJZob2aFy48HlNNyITJs8JiaHr1QKHegkKcjK9YOoypjbACx0X0RC+C2D/K7YFthpMH1RJptnxD/DWRC2+2lgOXSIemqPuYez4TOT9ap+uB4IBhDWcCzApf9JFRIEAOTD8nSG6QWX5VQK2EZnEeUtX0+2qZSnrwNyMpDg76iBu4YEgDq5mkjgH4AmQ3xFLxcciX3ijj7I2nmdbKrWhRLwVftNihFHuVVidxAo5LFs9jyH5LQEPbf+peHy6lOp2Agd7IywwW/Zf/0NJofp4TSm18N6ExleNwDk+cs0qiK+dPwRmQSqEIQw62jYDL9KN9+PUqR2qKR/H5J15/XQcNtysRocgmeLsCdMsp8J9
 nVQj+kIc
 wxXbdnrgu5BOd58oy3MMispJKdzFrpwaGskHeBHou2Fbm4Zca29hNHXYCb3ex2AfVhKFkZt9Mp2bogo+i7bDlIiCtr/wJaM6BJy+m/rflYpIkl8RHI7NmL71U+Z3wxNxVeLJhBBYlXE1/awA9hgsbSt0kNBQdkiUPP/EdfriIM1mEZg7Iwv1Q6ykgF85tQG0+RsSo3TiVNTFbgK6T2dDF0/pSGW99Qipr0jXKlzcdbd+KrHo7g9tH5k4z6ZkDCPl2F4uo4DrxKbMbEmlaxJqHMXxWtZuSbV8M5C1CGHllPxtQtvn5KukHUFQcIktFrXg7NA9UrKkBr9LxsM0pzsUqYmYaDYFVQhKposHxgzCAmg+ORyF3B8BENj+Ml9O2pYI16FzwJuStHstgMLeZPnrbkVvoC1UBj5mgDpzJ+lMXF5YAGEg3Nrk37/asSRNbSo8PXf4vsAOb3NbtILigIcyGdJNRG0FtAtIIzmxrYcZYK+2vQixYAQWI+n1nG/p+LWYZkAycm/g5Txu2YfACgtjkwYxiqQVB6VYk1VQ288L4zBUdVZ5joAkjgPOdeA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 15:38, Harry Yoo wrote:
> On Wed, Dec 09, 2026 at 02:44:52PM -0500, Chris Mason wrote:
>> If memory runs out, a slab allocation with __GFP_NOFAIL hangs until
>> another task frees memory, instead of using the reserves.
>> 
>> A sheaf refill drops __GFP_NOFAIL, so that it can fail if memory is
>> short. Then the fallback can use the reserves. But the page allocator
>> keeps retrying small allocations even without __GFP_NOFAIL. So the
>> refill doesn't fail, and the fallback isn't reached.
>> 
>> alloc_empty_sheaf() also drops __GFP_NOFAIL, so it can hang as well.
>> For an OOM victim, it can even fail, because the page allocator stops
>> retrying. But kmem_cache_prefill_sheaf() has no fallback, and returns
>> NULL despite __GFP_NOFAIL. The error path of mmap() doesn't expect
>> that, and frees VMAs that are still in the maple tree.
>> 
>> The fix used here is to let the refill fail early with __GFP_NORETRY,
>> and to keep __GFP_NOFAIL where there is no fallback.
>> 
>> Fixes: 7226265425e7 ("mm/slab: drop __GFP_NOFAIL when refilling sheaves")
>> Fixes: 73eccf8075ca ("mm/slab: handle __GFP_NOFAIL better with prefilled sheaves")
>> Fixes: 4c0a17e28340 ("slab: prevent recursive kmalloc() in alloc_empty_sheaf()")
>> Signed-off-by: Chris Mason <mason@kernel.org>
>> ---
>> This is an AI generated fix, on top of slab/for-next.
>> 
>>  mm/slub.c | 10 ++++++++--
>>  1 file changed, 8 insertions(+), 2 deletions(-)
>> 
>> diff --git a/mm/slub.c b/mm/slub.c
>> index c0068a7e47398..e68057b6a9d8a 100644
>> --- a/mm/slub.c
>> +++ b/mm/slub.c
>> @@ -4849,7 +4850,12 @@ __pcs_replace_empty_main(struct kmem_cache *s, struct slub_percpu_sheaves *pcs,
>>  	/*
>>  	 * We don't want refills to rely on __GFP_NOFAIL or memalloc reserves to
>>  	 * succeed, nor to warn on failure. Leave that to the fallback.
>> +	 *
>> +	 * Dropping __GFP_NOFAIL isn't enough to get there: without
>> +	 * __GFP_NORETRY, the page allocator keeps retrying small allocations.
>>  	 */
>> +	if (gfp & __GFP_NOFAIL)
>> +		gfp |= __GFP_NORETRY;
> 
> Why not set __GFP_NORETRY always if the page allocator keeps retrying
> small allocations?
> 
> Whether @gfp has __GFP_NOFAIL or not doesn't matter here?

Yeah let's do that.

