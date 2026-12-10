Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2FA19606A327
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 20:31:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VPD9pQ+j
Received: by kanga.kvack.org (Postfix)
	id 50FEA6B082E; Thu, 10 Dec 2026 15:31:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4C08C6B0834; Thu, 10 Dec 2026 15:31:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3AF096B0838; Thu, 10 Dec 2026 15:31:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0568C6B082E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:31:34 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 56F1540838
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:31:34 +0000 (UTC)
X-FDA: 85529218908.30.9F655B8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 80082100019
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:31:32 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VPD9pQ+j;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796934692;
	b=V5NrGXPVWiyBCxKE4DxUWOS7gJdMfb9Eqv55sx7p7/dVryxwcsM2JJCefQCj+ky6w/cbxx
	TsDRMOgM/eyRG9Ab3UJ+lbOCPvKKw8FTzFyIVVSoatKIsb9UjU5OiCZ0J+SwjZMS7g+wid
	iVLznt/A3Sw1xdov1q5CUYlMmr7AFTk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796934692;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Q8f0UmimG4BcCAWRa/PQS3BfNrZu0wF6NzNFcaugw/o=;
	b=ItL2CsokbyhpK3jksgnol4OfPSZ5Th9VnUpAZO4Bb80zNY2E/vMX8LujCDoi8YzG40n8ue
	W5CGY/nlflt4XoxkPz94PcV5AoYbHwAJH+05Ee+9j+A0q12h6XhzGAX2HAncEEycr4bgws
	87xHnsESTFy89i/5bjL6rQ2aSgKIe0s=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VPD9pQ+j;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CC0804072F;
	Thu, 10 Dec 2026 20:31:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DFA51F0092B;
	Thu, 10 Dec 2026 20:31:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934690;
	bh=Q8f0UmimG4BcCAWRa/PQS3BfNrZu0wF6NzNFcaugw/o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=VPD9pQ+j1a0/ch1f8iHcKz4iLKU7TjPuz1zImuuLReJrf2+TfCSn+lb3u/ECFnLh4
	 sEkyks0fm+vMEUFHLn2CZLuCiYFVCRp0xfkA6biSVfe9hNoBTox5tLioqoInCwVtGh
	 f1CXtAEp4i4Z++7iaG9DuIMM1h048vLWXhci4wdS+K/8IFiVPwbw9PxklcA496zUir
	 rdKm3Ti1GY0UrGCCrQPcmNCL5Ns7YR94byNnHzt1Kn/bk37vVtY2N5mthirQI3NsQV
	 w69GSRwMBHjGhyEzkvL3Zjr7rU8v5R7NdxAWArc5yzWDFwGAPdlJHCkrAj27/qAWEp
	 vzr8qPN+f5BJg==
Message-ID: <65ffc03a-a6ba-4fe7-8c16-ec502b9afbe5@kernel.org>
Date: Thu, 10 Dec 2026 21:31:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] mm/memremap: call set_page_refcounted() after
 preparing the new page
To: sashiko-reviews@lists.linux.dev, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>,
 Jan Kara <jack@suse.cz>, Kiryl Shutsemau <kas@kernel.org>,
 John Hubbard <jhubbard@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-4-9608eebc4f7d@kernel.org>
 <sashiko-outbox-262001@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <sashiko-outbox-262001@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: d5zm69q1f3n17pfymm1o64j1jh3hauiw
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 80082100019
X-Rspamd-Server: rspam07
X-HE-Tag: 1796934692-152821
X-HE-Meta: U2FsdGVkX1/9K5VH+hfIVnQHAQ1mkEuQwaLz90IEMBdBMa2yhXar5N/q+9Y0ptuM5YEFLVIWj3HpFQCBWzEfbSfPpuKt7piQ33WJZoqEjjexuyp4essbHEUtBAx0H30Nm8/cVdXSXY8IjvbsABo8GhmmbEzOFmXEvt1iMRF/xuGKWHGkanGM7B7kkkN8U4S1mNOmQuX5hld/mO4KziRG3KpiWN3txqKf07ffcxXqop7GnNB406mscBBAiu2TY1izaME0fS7P+Z2y8hF0w2zU8fysiXprXeVqNibmmPOI2mXJZTcKbRtVXyOWRQ879PbdOM3DFIqvERmXlJ9oUTFixvb8KK4sWpxAXbnxoXlzWniJUYnIP7bHu40cphLxyPFkFhAQVoqpJ3bMslkkKY9ZAqLzgIHvKGmlxVPiCWOPvU4d59PBjrAYrtUwMPlMOcSmheuXAVDErolxx+JAH7VFr9ODvOb61T1KAUvM/PtyJHVngCOWD7diTb5tExUiLvZSg0IQONM+KDrTTFMy2iUd3aZjaHiyyzQ6jecb6IFHJ9opSJaG3PGGSJWEFQ4rqYtuqqrZD03HHFeuObhH1hwyw7HBe8/uVKD6o4aJuNcEtrFjmf4tHzIKvqcFGbXlf8fI5jXdiZ/NdnobnXqUO2NLBot3b0EAcynaTSOpPlugnkQHCtE77aAyXNltYSdB4+esPi7eXQFDb08jQx4ETd123Jv3KgYsqRP9KxQ5aGB0cKBtU09CuqX2AgRzW3TQhd+eQAlnY8NEAwe8fQxJk4dYZU9awoPP1FqxdGPNoY7wqabNGG0qmwBc3d/A7blTta8H6GXXyshPCHtQclJl3JlhAVXyvprboVGAMjhRfCxP2q8ZQuY8+hN5MbWebRe4BC/F0WUopjHFjVkeAMWf3Dd8xfLKPb/VXX7bx8UUUumO6xwr62GIwYeVZEdLdTyIBy54L2/7vY1XDxJgKM/BUt6
 AHWQAhxZ
 RayoQpNd/yMm/yYvRYCOeW75lFk1a08LXXjYJZWqW7yZ31ANmrffQsqQoAIOqJTLg/pSYEKb0yMzQ8n26LwYMsLuUQQ130Jy+kepFumKujJngpQKztxS8oKOrB50eR/1ARgMGWvMF65tXYWBr8sVQSCOMmOAbnuExuX/5qOuLE1NmzCGhiTJm8h1FoJlK9lbBM+PAaJDJKrfGzaVMfq3+24y+T2XxS4mkNhcNrajx26eF3bnzQrodifgTQS8s/xLDNmfKWYaWTdbVOnVVUKY9dcGDjOC+pJE0qdRTCaNlKKSF+lJpPFmwzwuFNeIJMRV+eYP4fXNZDxL8VkDRrb6/q3Rr47dleBabgVL0DYcAiLPf8uewGSMWifaYLDozugxqZQZd1CIsJOmqew1czrpWFlHjTxX3IyghAjD2WtRec5E5n8BfunfatW4xi3bawYALDcn/31NCRv3BcBhGDkprXT/QVaBGqfDEge7jGiY8lN/mFw3G2kuGwfVcZEOi24mMMHsRRpQj2Gz+Sg/qKTtX56VuBCIG5YM5Xtq4R/7LKyXIujZ0Pn06Icp1ZA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 21:21, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/memremap: missing Fixes trailer for zone_device_page_init()
>   race
> --
> 
> commit 0fe9df9c77058272dcc59ab1ebbe2655fbce9e20
> Author: David Hildenbrand (Arm) <david@kernel.org>
> 
>> mm/memremap: call set_page_refcounted() after preparing the new page
>>
>> Let's just be consistent and prepare the pages before exposing them
>> to speculative refcount users like GUP-fast. Nothing should be
>> broken right now, so this is not a fix.
>>
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> [Severity: Low]
> Does this actually fix a GUP-fast FOLL_PIN race on large
> MEMORY_DEVICE_COHERENT folios, rather than being a non-fix cleanup?
> 
> Unlike device-private folios, large MEMORY_DEVICE_COHERENT folios are
> mapped by present PMDs (e.g. via migrate_vma_insert_huge_pmd_page())
> and can be reallocated at HPAGE_PMD_ORDER via zone_device_page_init()
> (as in lib/test_hmm.c:dmirror_devmem_alloc_page()).

IIRC, no in-tree driver can trigger this.

-- 
Cheers,

David

