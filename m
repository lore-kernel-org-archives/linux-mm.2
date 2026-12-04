Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B502A606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=ZVrg/Nnt
Received: by kanga.kvack.org (Postfix)
	id 78B626B05BE; Fri,  4 Dec 2026 05:21:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 763846B05BF; Fri,  4 Dec 2026 05:21:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 651F96B05C0; Fri,  4 Dec 2026 05:21:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4361C6B05BE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:21:09 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A519A1C37C1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:21:08 +0000 (UTC)
X-FDA: 85505907816.27.AB5F609
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by imf25.hostedemail.com (Postfix) with ESMTP id CAC1CA000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:21:06 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux.microsoft.com header.s=default header.b="ZVrg/Nnt";
	dmarc=pass (policy=none) header.from=linux.microsoft.com;
	spf=pass (imf25.hostedemail.com: domain of namjain@linux.microsoft.com designates 13.77.154.182 as permitted sender) smtp.mailfrom=namjain@linux.microsoft.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796379667;
	b=xOiKAuVzh/RTeEYIIXCVN/xIfbVbVF1bZ1RJTJ76D7kJSg/4FA/U5WNQGzpI7Lqa7oTczU
	XDv7forEWgUBvpwExTc09LVYXGTxhXDWwapFX+worqXWDsLW2pepYnzym50f9Ry0ALlBJZ
	3CXjWXNkqRkfJLMERiL3miPliD1mzZk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796379667;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CWzt2tGFtJoWs7yQokrPEzgq4OSWatTowrAUHdCJgNE=;
	b=aOMKCevnu5ktyzw+c2xRN2eosSZa0TEJ9we7QDBLi3M5J8NwdUj9cR+NbWi4TsBnPFFPdi
	d7InnkfpkrCO8+fZVd+yuskZMFaPCwOuASr9+XR6BVR+Y38uDGbK3/00Z2pS22yg/p33/Q
	7pCOE4FemyU6k/iyEi6ujkNnPHlNYcU=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux.microsoft.com header.s=default header.b="ZVrg/Nnt";
	dmarc=pass (policy=none) header.from=linux.microsoft.com;
	spf=pass (imf25.hostedemail.com: domain of namjain@linux.microsoft.com designates 13.77.154.182 as permitted sender) smtp.mailfrom=namjain@linux.microsoft.com
Received: from [192.168.1.70] (unknown [52.172.102.222])
	by linux.microsoft.com (Postfix) with ESMTPSA id B8F8220B7175;
	Fri,  4 Dec 2026 02:21:01 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com B8F8220B7175
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796379665;
	bh=CWzt2tGFtJoWs7yQokrPEzgq4OSWatTowrAUHdCJgNE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ZVrg/NntbkSRfNypmo4JIIgwf9dWds8hkP+dZiuhGN5sIG8iCYP1TZtHnB5wi0hnR
	 Og8zLFIk9C/STFq2qBnY0iTd0y5phzzP3mpdgP/JFBDBA1Lj+yg8EIRVVinV9gTHCi
	 yHTndT8S1VIz6TnwBOCnjibG9DrgRHXQmLBwPHNo=
Message-ID: <dcefde13-1df5-4bfa-a879-805716e41b33@linux.microsoft.com>
Date: Fri, 4 Dec 2026 15:50:58 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] iov_iter: Allow DMA-compatible device pages in bvec
 extraction
To: sashiko-reviews@lists.linux.dev, hch@lst.de, david@kernel.org,
 axboe@kernel.dk, akpm@linux-foundation.org, viro@zeniv.linux.org.uk
Cc: osalvador@suse.de, logang@deltatee.com, leon@kernel.org,
 kbusch@kernel.org, ssengar@linux.microsoft.com, linux-mm@kvack.org,
 linux-cxl@vger.kernel.org
References: <20261203084315.3776182-1-namjain@linux.microsoft.com>
 <sashiko-outbox-249422@kernel.org>
Content-Language: en-US
From: Naman Jain <namjain@linux.microsoft.com>
In-Reply-To: <sashiko-outbox-249422@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: dpuq4uhdbmcs11eimc8tqiazqhcur1di
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CAC1CA000E
X-HE-Tag: 1796379666-166068
X-HE-Meta: U2FsdGVkX19U0TIeWE1QA3cPkFJUKwCD59lP9obdL22j3GYBpm832swPG8HA85wIZ7PfJJikxoOVlvpFSwZMk+LdImpsSMdQrTEu53j3PIgtsXV7MI4YF0/NhHkeQS+rnBS+a1e1IIgh9NGmWqWGu/Dyhg8Lqwntt3YaH+ZqutqZZG7aYZEvZFc9nYloZXACARhXMks0xD1qj8F50DbG+wQMR6U5nPNoarsueoVWiS0go/NMql+SfohHLBS0iCWrPw2w+qBoELcNjGCZ5KWoj0kpdSUxQBN/Z4QLV0MDR5LqUmOXmvN/BlfYcVbEhSdY+5jiHCZCufiIHZIiJgc3aR3Tu8jDUM255wzRBCc++K0GEP2V0VcHlujHPOfDDNgg/1HSf67fHBxJeJG7/2FiDTIfrp9APUISYG8v211vsozd/eaWtFJJ4NcMvj8erb1OSZ0JXgG1ovIYFRlGufh9KS06PfCM0NTQu0wwFarO5ASS4sl4SxLssnzKCoFyeOp+5tpDdcf3wVK7LbPoomxLtH0qZfiFp1qxATMG/VyurQQ7P5pOQ/mYKoNBl2S6GxEY1RvHP8EZ5skU9VesP4ftxxt8im+Z0wHpfZfNQBaKfSobyMlzhClvqbSWybn9PL/xpqOAnqXwR5UaRk9IEHt1rCJs1iEqdPjs8q8JEHAxDA+neTsolm1brUykfJN6ITVgAC3XvSqz+0su6F2qUs7qD9JABzEktsYTDnMbSXw/SMEy0ZXPjMj74rroLAsU8DXcccP0wkpgqZ+qJNJ0uqhWuFC3kUOhH16t4cQuJecm8k7hIrvnNaKJQZaQSQhGCdnq04MUDWiZH1L0pbWjt2hWm63chZchdmGXnhwwKiKPMShtKoxYIzYbA6m8JWqy7UoAYu5egXEGJVUZrAYm/7k1dGnC37x72kIDdLl60EFMjFyVa6BvIe1/EgH+MT4am5Pdz7jhykGcWAVjx1wpGCy
 QXs/OmvA
 RhQafjYW1qTHvsFPVUbcHBwp4tFZhjZyM47qC30LNXDvAVO63451WwrD7+EcgCVyWbgmjOlSfy4X/xOaotoBY+EjGeI/DDF+Ut00GBQ6kUI3cKOp9z1FrjWBsnOAm6pMqAWbXJrhb0Tl/bnK3HmQU/4eDy5osH2FjyGN//8dulmGe1JufQNKyU4nh/hGeKZXQ+JMNJ6F7yPTVgLgJrUktXVu30LRG7Nni/CNTHP5fqzDXl0pNRs0RffYu7Nl9PgqmFbP3KeIbqoOJaFSE3NKSHQFbCNAmjfBp9QggDVHOebe3P7+n2SFPAyu1vf7mmzY6/8VH+HlookzknJsHAqaquRiZb/ihGQ3fiSponhrsR5hUgsPI1aw/2m32Mu4C/aCeNAsMYcUVb0xe8wXi/7KDv0DWozWCbxZMznJoT3ighK9w1yf72fFzheTQe1FdLRZ3s5JLvRpXSuMpwLkvZhyl8IJRXmCDQEKaUFPGbtu8P1VokGqb+femyeJpB8TpIKr9qzMveJv7jXpDAyIi8kHahGYhQxVBbzphok32Z6wsoXL2kOSi4F8gncfArw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>



On 12/4/2026 2:13 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] iov_iter: inaccurate Fixes trailer cites 38446014648c instead of
>    12da89e8844a
> --
> 
> commit 41e8c0f2dd22c3f923973ea161eb22f302ba5525
> Author: Naman Jain <namjain@linux.microsoft.com>
> 
>> iov_iter: Allow DMA-compatible device pages in bvec extraction
>>
>> Commit 38446014648c ("block: don't merge different kinds of P2P transfers
>> in a single bio") made bio_add_page() reject pages from different
>> dev_pagemaps. This was needed for PCI P2PDMA, but also rejected pages
>> with compatible DMA mapping requirements.
>>
>> Commit 41c665aae2b5 ("block: relax pgmap check in bio_add_page for
>> compatible zone device pages") allows these pages in separate bvecs.
>> Commit 13920e4b7b784 ("block: add pgmap check to biovec_phys_mergeable")
>> prevents physically contiguous bvecs from different pgmaps from being
>> merged into one segment.
>>
>> But iov_iter_extract_bvecs() still rejects pages from different pgmaps
>> without checking their DMA compatibility. Direct I/O uses this helper,
>> so a non-atomic request submitted as a single bio transfers only the
>> data before the pgmap boundary and returns fewer bytes than requested.
>>
>> Fix this by moving zone_device_pages_compatible() from blk.h to
>> memremap.h and using it in iov_iter_extract_bvecs(). Rename the helper to
>> zone_device_pages_dma_compatible() to make its purpose clear.
>>
>> Fixes: 38446014648c ("block: don't merge different kinds of P2P transfers in a single bio")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Naman Jain <namjain@linux.microsoft.com>
> 
> [Severity: Low]
> Should the Fixes tag cite 12da89e8844a ("block: open code bio_add_page
> and fix handling of mismatching P2P ranges") instead?
> 
> Commit 38446014648c ("block: don't merge different kinds of P2P transfers
> in a single bio") only touched bio_add_page() and
> bio_integrity_add_page(), which 41c665aae2b5 ("block: relax pgmap check
> in bio_add_page for compatible zone device pages") already fixed.
> 
> The separate check in the page-extraction loop came from 12da89e8844a
> ("block: open code bio_add_page and fix handling of mismatching P2P
> ranges") and was moved to iov_iter_extract_bvecs() by 91b73c458182
> ("iov_iter: extract a iov_iter_extract_bvecs helper from bio code").
> 
> With Cc: stable@vger.kernel.org, the current Fixes tag targets older
> stable trees that do not have iov_iter_extract_bvecs() and already carry
> the bio_add_page() fix.
> 

I think this is correct, we should use the Fix tag suggested here:

Fixes: 12da89e8844a ("block: open code bio_add_page and fix handling of 
mismatching P2P ranges")

Please correct this if possible, while picking the patch, or let me know 
if I should spin v3 for this change.

Regards,
Naman


