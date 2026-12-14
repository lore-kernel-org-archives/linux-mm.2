Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BEA14606A33F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 21:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxOSfJRW
Received: by kanga.kvack.org (Postfix)
	id 7E0756B05B1; Mon, 14 Dec 2026 16:38:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 78FB16B05B2; Mon, 14 Dec 2026 16:38:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6805E6B05B3; Mon, 14 Dec 2026 16:38:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2E5736B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:38:58 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8BB06160BEB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:38:57 +0000 (UTC)
X-FDA: 85543903914.04.D52E333
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id C0F96180011
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:38:55 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZxOSfJRW;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797284335;
	b=wX0sIZx+IdeBDqNRTq5krXEwTo20BnaKuHnBRJQsIKE5Uf8t7nxMiokANTk0lZx3pvi86w
	T+6Od8NflfiDQncmuCfDaz2syjbYnKps8vIGehiDh/oUjIsD+pxzofCjWKdXN2VEk8W3p+
	UhWeA7+78LO7dFenDanhiHfEq5UEC8M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797284335;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4PHfM+Nfnb4nX6Ihz4ePVln6sINoDIDLC6apVfnBC88=;
	b=jrWWB/msVYrUf+P2GYgqi0PHda2lLa1Qtysh5tYGp3riE0i9Qw2wsRDiZHPLJRvsKXggWx
	cUfyOoOjoiheXhB/7NOlQgCitbQgBKt95+rMc+QssYMh+ZjArARYYsOQtP4FSQCfY0an1z
	geNknphoxeZb47qQ3EEg4aN95qO1UQM=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZxOSfJRW;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 409FE61194;
	Mon, 14 Dec 2026 21:38:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 792561F00936;
	Mon, 14 Dec 2026 21:38:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284335;
	bh=4PHfM+Nfnb4nX6Ihz4ePVln6sINoDIDLC6apVfnBC88=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ZxOSfJRW4HbQfIClAxAozJiP/aNVx/By4Rq16COCDF3IQmKrhPfolq8VHF0UuyvOI
	 /OJEzu5j+gUKZf6/2yAem9uboDaNQ8tPwhVGktuuIs+RWwg9PfMyrcGuUQi6C/0BRo
	 Yu6C9QS7cTNFAoB+cmw/dyugiLaFfybWqaQ4PWOI3hMSVcBwAQPrkIP0sgH8yZZiw1
	 u/OgCvWNXSMo7l6SDF7088YdU4HtIYIGtuLkJH32wRi0B3DzSWkHBNgCImuIhCu5+k
	 c4dDNA0lu//EAMhv2Dlv5CMU6MQYZuhtDyYCGh4FvH3LyPGwkwJ56MqhlnpU0o6ehz
	 8z2XEbIUFM4NQ==
Message-ID: <7f872029-9f2c-482c-9848-3146f5aafe8c@kernel.org>
Date: Mon, 14 Dec 2026 22:38:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 01/14] mm/migrate_device: flush the TLB before dropping
 the PTL to split a folio
To: Ryan Roberts <ryan.roberts@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Nick Piggin <npiggin@gmail.com>,
 Peter Zijlstra <peterz@infradead.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Dev Jain <dev.jain@arm.com>,
 Linu Cherian <linu.cherian@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mm@kvack.org, stable@vger.kernel.org
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-2-ryan.roberts@arm.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261214164156.176202-2-ryan.roberts@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: C0F96180011
X-Rspam-User:
X-Stat-Signature: hb3r159kgs4uy753djij1kpzbjn38npt
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797284335-346110
X-HE-Meta: U2FsdGVkX19dTJUkX26L/uqOsi/MPDfPNtGBZjP42PRP2mFSJW4jEZnPfTd/AF+mIKgM/zW5+430UN7YuQuVcHXTInoDg42TYmIfVB0eactKCmWPa0VgggoQDreTbqM1nDEGTVL0JZZIVp4gKqZEL7JXPzOnI60ztM+QtpZIUbOnE77O+/ZqkiExjAg24s8SEJIHNCyL6X6j2QR42RVA7nFuE0kJaGLzGcHvSvE05HXsfyosHqFeUOhAzgk84U1nRoNFOUE/din3AQHJBBEQwxTXVKeG2miE6Yd3l80D0UIYdVQo99RakTQip7CRxH8TCoR7qubSTUgixT3+txjlFZxqUro4Mc0q1p3YaRXWnpnm7Os1N8UVR7Ad9Na0V8vUG2r3EidJ/erb+2im7RRAy2nCelMG+71jv8Gb34phQKZFfDMqncg+4qRFNEaGF+5TvZVdNfiD3HJxgSY2ksgVmjwotRKz/cYsn162p3DUAeLq4MUgEuyfzNMxyIh4z3BU+slZSm23e3JcMxjYa8gz54zaAERDkyj78Zl2iL4sW6blGjEGaSdQllDhSVkybPhc+V7U7ZueOn5gTdF1pvs+Hsff2SmGV+ph/ahIZ9TkmMg+8Y4GHCuEccFSHmhP0U+ecRPMQBU38yXcfwmAs3lS9xPcmf3tWLSXhY4sMsZJhp5psGqJ3gKzYHosUrpMfyB07T8S07mSUChjV+WkPiARbC2tzFx5IfpyA3pz0IMiCEeHfVzGDjAy8Dmniz9Dsk1V8L5jSgiMbSWYchQXstVc0h0HkvMyKpHwoCx0a+hR0j/O2PdawNjWE7KphNheAKE1P9TFY+uVbA9SEAq5Q5hQG5TKfT21VyXYbj6FLlz7chRiaRNCXA4s3qtx604EjtzV7157PG9EF6RlbLOCYYRJH6MF8okMro0pK/OOlq5hUtcdNDwASpE7VT6x3+qa03mHuXuzPu2duDC483YA9dt
 iHXN5raN
 u+O4rxb9uC/gDHIRduwJxn86hDFowcf1FEvgnXuZYB8U/2hIOrAGqSOWiCMTCnhmUViCBQscGVguGklZij8Pj4s7pxNeOTnWKAL6d7M9l/C92fnqKot0TKFvFSta32Q0F4N0XX5VmmKxPKn0RGtaYiZWsM8DwGc/EMPeW8k2RHf8aVJgrFnYyd4Ps6dVAZgzciiEanSJmOO1fHPA78mCQ6DKfTx5TOAGIDist5uoTtoe+u5se4uAOeUfDPcyc6UNRCjNsayPmqYIbewz3ycbnvQ1BpKa5ruMx9qmDVtrCmvQxOFpsJ4FUY2SCj+fEMsLen4ipeeD8C5ZumvVjx8WoxHUrCRJjNlrpsryXoGVAsYJjDRdPnaCpNjfSsEhGRt391RFSApnHcgMGurrTiUY41esiN5k7SZr2NrtlNjgwbpEyWqKyFyTfihWBbkphwO96yOZ7yVw8m25t0fmvU9GZQZSHKOgd4cLKKOczsTQUIgNhrDJqdsUOEgy77xHNCVvd+M350ID/Lkg2IRUlBntbMsanDbuEUg1lAslfeZe3FexDV5XNkN4WY8hNVrzXESR8AP1GUJaWAmfYUCH8c+vlKhmJLSHxdeovkiboi6Gb18wx9bg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 17:41, Ryan Roberts wrote:
> migrate_vma_collect_pmd() replaces present PTEs with migration entries
> and batches the TLB flush across the PTEs it collects. Normally it
> flushes before releasing the page-table lock. If the walk encounters a
> large folio, however, it drops the lock to split that folio while a
> flush for earlier PTEs can still be outstanding.
> 
> A concurrent zap can clear one of those migration entries without
> waiting for the locked source folio. Since the entry is non-present,
> clearing it does not itself require a TLB flush. A subsequent fault can
> then map a different page at the same address while another CPU can
> still read from the old page through its cached translation. This
> effectively breaks coherency and applies to at least x86 and arm64,
> (presumably all architectures are affected). Additionally, on arm64,
> installing the new mapping can also violate the architecture's
> break-before-make requirements.
> 
> Flush the collected range under the PTL before dropping it in either
> split path, as the normal exit already does. This ensures that a zap
> taking the same lock can remove a migration entry only after the old
> translation has been invalidated. On retry, start a new batch at the
> address of the folio that required splitting.
> 
> CPU 0 (device migration)   CPU 1 (same mm)          CPU 2 (same mm)
> ========================   ======================   ====================
>                                                     VA -> A cached
> migrate_vma_collect_pmd()
>   Replace PTE for A with
>   a migration entry.
>   Drop PTL to split a
>   later folio. TLB flush
>   for VA still pending.
>                            madvise(MADV_DONTNEED)
>                              zap_nonpresent_ptes()
>                              Clear migration entry.
>                            Subsequent access faults:
>                              do_anonymous_page()
>                              Map VA -> B.
>                                                     Load VA using stale
>                                                     translation VA -> A.
>   Flush collected range.
> 
> Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
> ---
>  mm/migrate_device.c | 28 ++++++++++++----------------
>  1 file changed, 12 insertions(+), 16 deletions(-)
> 
> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index c2c5dbe603d8..dd03f6a6f667 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c
> @@ -256,18 +256,16 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
>  
>  		if (ret == -EAGAIN)
>  			goto again;
> -		if (ret == 0) {
> -			if (unmapped)
> -				flush_tlb_range(walk->vma, start, end);
> +		if (ret == 0)
>  			return 0;
> -		}
>  	}
>  
> -	ptep = pte_offset_map_lock(mm, pmdp, start, &ptl);
> +	ptep = pte_offset_map_lock(mm, pmdp, addr, &ptl);
>  	if (!ptep)
>  		goto again;
>  	lazy_mmu_mode_enable();
> -	ptep += (addr - start) / PAGE_SIZE;
> +	start = addr;
> +	unmapped = 0;
>  
>  	for (; addr < end; addr += PAGE_SIZE, ptep++) {
>  		struct dev_pagemap *pgmap;
> @@ -312,16 +310,15 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
>  				if (folio != fault_folio)
>  					folio_get(folio);
>  				lazy_mmu_mode_disable();

I have a very similar fix pending here. I don't have the hung above.

In my variant, I set "unmapped = 0;" whenever we flushed the TLB, so we can skip
the flush_tlb_range() later.

> +				/* A zap and refault can replace our entries after unlock. */

And here (and below) I have:

+                               /*
+                                * Once we drop the PTL, the migration entries
+                                * can get zapped without a TLB flush.
+                                */

(I think this is clearer)

-- 
Cheers,

David

