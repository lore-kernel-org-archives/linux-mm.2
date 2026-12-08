Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9ADE606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 13:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X7d6Lfi8
Received: by kanga.kvack.org (Postfix)
	id C555D6B05B2; Tue,  8 Dec 2026 08:27:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C067D6B05B3; Tue,  8 Dec 2026 08:27:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AF60D6B05B4; Tue,  8 Dec 2026 08:27:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8701A6B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:27:39 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 7F1A9A78AB
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:27:38 +0000 (UTC)
X-FDA: 85520892996.30.0EED377
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id B17BC4000E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:27:36 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X7d6Lfi8;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796736456;
	b=VKbBnyspL7h2FHeP3GaeXjA0WvO2L+OO4EzkQW2CoDvtR8Ux5PuQRDtQW1v/3m40BTXp+k
	/gsS6j5Qcqmt/Rr6FZMLOwgRXsrWF+F3Zw7Pv7OpSanYOpWEva3lp52EKNcBTMuJOKm7+K
	1ePMy0LXsoDXQDStnAnqwb74RLWHoQw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796736456;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Su+8YkQouPAMMOY2EdMXtrmDanHcnvC2MKGbYcp0g4M=;
	b=Bx3gawP142xDs97yxdFNKHp+w5p5E+Loew18ZYfv3Qo85pCZjWZJ1NreW768BUmCSDfdSA
	ZmItR/yGE5wyQFa52jL+wqiSSNusmubThyS0jnbSbQDFZg/p0y5rp9DLSW410/MZWxjlPr
	q41/CSmyu91T/jOWjGhpAkwLLblCAgM=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X7d6Lfi8;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 328CF40335;
	Tue,  8 Dec 2026 13:27:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E943F1F0092B;
	Tue,  8 Dec 2026 13:27:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796736455;
	bh=Su+8YkQouPAMMOY2EdMXtrmDanHcnvC2MKGbYcp0g4M=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=X7d6Lfi8B9fpDhK1aBQC7+FsfFjqR+8pCDKTt8FXOXPOfd52Pr1mDSEkQDMJVaAew
	 oOmqT0gLo+BgtgHMIonRjAEiM86ll7CNXq1rRcdNefuIMtmNcqdiQ6dQN0CQuIf4IS
	 gSulREac3tkw369KCDYhoqSKBcXooBWIoK0qXqHdIBHJ9fBkID668sdc1BPQI0hAox
	 W/YlZ0g1ja8CprZI//5sBLyP8OZ1yr2KwY1/tLDTbUfxp9i4+gFjjFA2ux8VZXRBOg
	 +2gMkBBob8oQqzWWgvsluCwZGCdPMbvzyVSL8JRAQ/MSWXWwgfGJrVY1htGyFv4NsA
	 G5Ym/wPu1YvHA==
Message-ID: <2c17745e-e5cd-43ad-b8a8-4e6c81ded7db@kernel.org>
Date: Tue, 8 Dec 2026 14:27:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/hugetlb: always wait for free_hpage_work in
 test_pages_isolated()
To: Hongfu Li <hongfu.li@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>, Andrew Morton
 <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 Ge Yang <yangge1116@126.com>
Cc: linux-mm@kvack.org, Hongfu Li <lihongfu@kylinos.cn>,
 stable@vger.kernel.org
References: <20261208-for-hugetlb-patch2-v1-1-0ef4fe6c7bed@kylinos.cn>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261208-for-hugetlb-patch2-v1-1-0ef4fe6c7bed@kylinos.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: B17BC4000E
X-Rspam-User:
X-Stat-Signature: zmpr3byn7cqcfc7e849zi6uwc1bizexf
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796736456-213790
X-HE-Meta: U2FsdGVkX1/qhaKIOAGE8Nbs+36ddpNJ/3Ylr4IBYa5+BGJmwsPMwKsdrehslnmKK+ockPDjzW9WuLtJXum4VxVs7VutsQzUGSp7JDJKzsVx0hHiLObTZR52/hn6xq5Ue/dfh2G416TqILOoaCyGN0+XBIzLdFkeTxYcpIS2SSJJN+RNA9O1YRkEr4V9xOSl3dWSxX6aFlNUV6zzkH5Bs5x7kJceDvyuUcdCJecBhGVJIAh9K1fkrd2DSXD9jmDrYbYlsOhxB0PNrjRIyPT3ilW6gfJP6kSM4rZY7XQ7nrCpW5/2YnXr7gqMetEZxxSfDgVmCXuwlHh+WNl9deFndKr7OuHs0xarlMbRAYnj7ybMKZs7jqisymiHLjSU1QyPb2aS+BpMmE5AsFk1yQRHui8mB0cJzkCYQIpbcJwYS7+QBIzXBrW0y9g+QhXDgSpJZvK1GXi6SqTZoQzPQVAsri6etRdFSuCqOZX07RE6fzJIjKMcNvyMtM+OxKxt0vdfHJy2qMMG7YCQ7FPWwXAZx3IyXWVif7DIHBMdkYzwonXWOldysbK0U+slc7bjIcd15nrZoXGOMuuPPTdSspmOcQ1GJa3eDcWMFuRGy/FtGAjUFVF3NZeNi5I5WNzFGpKFK4BIzRoeIqamT40ZSkmya4T/OuzMmLjydy7wbmyC9LfX/FNj+czYdzapnEHT2tuBZkA0P7Ma8kMyb5slJrfo1jAc8WxpQK4jnD7KeAXEx98I/ftZlESo1/yUDvWvD1+zB/hPP2hoBByz70mTNfSXshmWEu4vh2gl6lwNbGpk6UhSg4eMJ+pDyB9dd7Lry9Ou57JeV8FB6j6UiakyQjD+kWaiq8Zv8B4aJ4dNDeT/SaCd4wLeEKZPS6r6TcWCpxMk3Tv48LdyEv6EJRCQH9hYFnkHY8CdXc4dagXzVF12xAX2IyGBP6hzoAmdTQ9VkWEIANSbCMaNOL9COJjMR50
 J/M7RHSd
 zNqg/G5pa16Zx6I3PKwv3ysLg8eg3aoXe+pX/Q5PdNSikjTd6TBOdWQnYJc3O44BcKAmjx9hL7By3aZlmhb523G6tpHE5R6CW/8sIHrP2YiIXtyOyN2WeUMjaR6tpOXUroJ15cxGhAFI4o3cJcvEQiUG8iNqq1slx794fgF9GUmBkvqyi3uGqdSXMQ2XX1USCd2xsy6QDDMBrAkjRn+janKstF9enZizPNuzocJR/s4AkHEHk8YUhXAFB9WKl8hh6XL3r/iDeUgSpP7YHHsaMTiXGDwL4RpYEdd2PCbIpezU3zVq44wNrMRvF88xH7yK/zSwg1tAezWOTwG3RpklTLSWOKv+ZptnGFYNi3hCfR0qF+exr3pOjbJ+Rq1PrryOsc31pbC9JSxPU5/rK1eQ86eOPhs71fUplzcPVd7kP35NUt43/t6rdI9409A9DTmCPSJ8Gfn+gCfe+LPMNOIPONwnFlvsloXvz9EfJEqYV1NVEY4ugK14Ha4iyIpwbPqgyphfIgzqrkc7HntANFaVlOUtLYwwh64lAZmVVb45RlqK8f90=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 14:15, Hongfu Li wrote:
> From: Hongfu Li <lihongfu@kylinos.cn>
> 
> wait_for_freed_hugetlb_folios() skips flush_work(&free_hpage_work)
> when hpage_freelist is empty, but free_hpage_workfn() calls
> llist_del_all() first, which leaves hpage_freelist empty, and only then
> walks the detached chain, restoring the vmemmap and freeing each folio
> with cond_resched() in between. The list gives no indication that the
> work is still in progress: while the worker is walking the detached
> chain, hpage_freelist stays empty and the folios are neither in the
> hugetlb pool nor in the buddy allocator.
> 
> test_pages_isolated() can therefore run in that window, find
> PageBuddy(page) == false for the folios that are still being freed,
> and fail with a spurious -EBUSY. cma_alloc() then returns NULL although
> the memory is already free.
> 
> Flush unconditionally; flush_work() returns immediately when the work
> is not queued or running.
> 
> Fixes: 67bab13307c8 ("mm/hugetlb: wait for hugetlb folios to be freed")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
> ---
>  mm/hugetlb.c | 3 ---
>  1 file changed, 3 deletions(-)
> 
> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index a0f25fbb1a74..6264a0495a0d 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c
> @@ -3058,9 +3058,6 @@ int replace_free_hugepage_folios(unsigned long start_pfn, unsigned long end_pfn)
>  
>  void wait_for_freed_hugetlb_folios(void)
>  {
> -	if (llist_empty(&hpage_freelist))
> -		return;
> -
>  	flush_work(&free_hpage_work);
>  }
>  
> 
> ---
> base-commit: 6855c02e7d65a8539dc3f8a24946c1ff9bd81361
> change-id: 20261208-for-hugetlb-patch2-531c0845b3e1
> 
> Best regards,
> --  
> Hongfu Li <lihongfu@kylinos.cn>

It's probably best if you send multiple hugetlb fixes in one series. Easier to
track.

-- 
Cheers,

David

