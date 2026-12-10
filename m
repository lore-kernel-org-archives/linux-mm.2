Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC516606A331
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e2iQsZ35
Received: by kanga.kvack.org (Postfix)
	id 0AEF26B07F1; Thu, 10 Dec 2026 07:17:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 088796B07F3; Thu, 10 Dec 2026 07:17:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EDEDB6B07F4; Thu, 10 Dec 2026 07:17:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C41626B07F1
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:17:36 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5B4B91A0413
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:17:36 +0000 (UTC)
X-FDA: 85527974112.26.17DEF0C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 99CD14000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:17:34 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=e2iQsZ35;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796905054;
	b=AmVin78NWGqdtJ8VXN1PbL2dI8WKSYfkNjBn0U+ViKEi+RBj+KfUbLbuJZyvSaYOyhNKZh
	Sv/p4Sxbv0JvOjUiPevfkhg0vviwQO1gpmdQh+Lik3uZq2QzIopq7iWdaqfEnLB1/zQpS8
	0fTXxw5S+iqLqiiXypomK6YbRU2SGGI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796905054;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=URai/ZVidSu2UhX0dP0QIDjWVBJTuV0kSHdzyV6hfww=;
	b=TRSwdcqByhur1JCJpbY6QmLVsiqKVhennt5CIAj1d0CqIPivlslLnl7+C86KFGJ7PUDPMk
	IJEcenTp6wvNroj3Vyo6hdpldNFtcbSlU468DTIQ6YMPODBFh7Yr90n3c0nlZYZPwyYQ1T
	L2bj4/OelCMKul50abyYtij/jrTPgCc=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=e2iQsZ35;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 290596252D;
	Thu, 10 Dec 2026 12:17:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 853BC1F00A12;
	Thu, 10 Dec 2026 12:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905053;
	bh=URai/ZVidSu2UhX0dP0QIDjWVBJTuV0kSHdzyV6hfww=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=e2iQsZ35Zi9JPOs2Jqtd6aZ3n4RxkFFNMGAzv6VI9gIX27qNlTdWaW9y8wmw9hV96
	 W3op4/JoPqoTqsElYb4HtI/+DFrP0PcmXQ9mG0O3AYVY7yT7B9dkxuJqxnjnHpJiM7
	 E9k4c3efi8pCfJx7O4rm9vtRVxzN6qPs3PvAdbLSj20Vyk2mCms8sIn/iDR18vr399
	 Lke6vAL0qDtRaHtHqZnOVX/p9oW4ri0oQQ66E39ngzhwHya/81xI/Lez2IWZnR5iLr
	 2HN7rWkyDVVehnVK9MGuD2qM+Dw/JJgZqq6kfF6zr+QUWoxaKMvYHsOal5EuponVmZ
	 fX/xLUEYIOPvg==
Message-ID: <062af184-624c-4fa8-959f-1202fadcd5da@kernel.org>
Date: Thu, 10 Dec 2026 13:17:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/7] mm/hugetlb_vmemmap: rename vmemmap page list helpers
To: Muchun Song <songmuchun@bytedance.com>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Oscar Salvador <osalvador@suse.de>
Cc: Muchun Song <muchun.song@linux.dev>, Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org
References: <20261209113010.86993-1-songmuchun@bytedance.com>
 <20261209113010.86993-3-songmuchun@bytedance.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261209113010.86993-3-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: cpkebsx7jos974fwmzthqg4j1qc5h1eu
X-Rspamd-Queue-Id: 99CD14000F
X-HE-Tag: 1796905054-657275
X-HE-Meta: U2FsdGVkX18JDXjT4hQ8szdQ3QrK/I1vVTZiQ5QyfbAGp9FWLbuv2IIv6yB20O36qVJaCKAjKFZMTdBTZkNYBDcBUQG5Wu7QvWNrcS2TzWWuZwlcOiD9BJBnUrMS3DM0Sy71hwhtJYHhvwzJn4jZMOi68ddk2YnezxHhIDptXP10nyHkG3b+XTxvQxk8Lp44WyKCt4nlelXsMJljabfFZLwVJ1B3oehQPsNCQUYbTlUAJNT7hYGV8lSfzDqVLYWgTQBxzyjnpnSSvrrMO9kLvD1cN+Rjf/h02A6awAm7VDplQKJZN83JF2wdNO/As6oUgBYvxz5ybDaIq35Fljc1L9fllbAI7gTxNkHu4Vhd0bekmORkwEQifjcnXF+oRnlatkY2zPXkaJ+h/SPCzsqXn43h7C0uSS2lUD88DD7bfohq3HAaYFmkmtuovCA72ZNcOz2s4YSH9lc+wY82wc5kpJ2dEUVAdZUmWixNRTi+p5HBkQOv1DQSJdKTX7sr0Mlg47cUcJRXPO4U+1jl9v/BLWwVEzfpMB6Q/zSp16+qWJuglASZQW3LclCEqt4UpiwhOmO/9QEvsWqNnQQ3bsw3d2TUZCr6YEDJ3pDWUzAYz9VhGzJxhqZwJRLkgsAxHBlHHjxGdJ0nJshZQL80Xxj0ypZ+sXKhxFx+UwUsKRaqNnIwrWDjl6umTjX4H41dt9h7ly7FyC98R/Jw2wGfZMmNtcIPbOls9sxiZl4Qf4oeH/S3aC9gMIXOyd+t0Mo6SMC+pLRoQbjJOccNe4wnrgqtl8FSn/dgZ9h2HAcNHv4WhekbbbLNsGB1GKmujEkXTeZYZFvUGSdKsI2knRTfuRq7I8k1nh4U5yvG3R4v1kORCDZmpgIZzVjwgH73NYMBIAud4PsiSe4i1/97+/DAIUKJtzuBUuI4jynJ5PgELII+kqLoailfllPF6oVBOibXaxgf1ZO7c/XqYqLt85MwfLZ
 D6SS73fl
 iJX2ngRBrmpqJgrFBJm1Ro1DvRB0EWqG1a3INMaKLY2k+2YgxpdAcs7d5pxGPeCpO1avzMlgYHZT5k6kQKJ0gVCVZ6DK78OPHT35X+eFz2clVInU2ysG63Kpmy1S0YbxpnYLe1Bomm4qtqOVZUX2tnFPHVsw0UQYYIjipeyKtdNp67OX62OfIsswD4hwGN5MZd1UdhpyO3MSIh2x6747UOak1tT3Vyon3zhe/5Xux0JHW568fdNzY06W28qNq/11idKw8Dl2kIDVYq6FU1FqNjQex6Jz0kUuroOt9CYHrKiQKK5YvIeNhyGRCPSEY17Vz1MxeFmsLwrVN8vtA1AKH4A5XUliXIs+XZXAnoPcmVCRSj8BL6JyhS5hYPi5KDZ2WC76sA6vGsbBuuRYjvmYRrErowMTvcTA/rnyn9fkVsMbHoimbO5xCwjHxLrhgnmIiG63wWM7DuTWA37+M/Ps7dMM1Oc6KMDcqVGyMARc7zJ7/MDp7Xyb0b44H/ta2J7wVUi7etJeumDdDN0qQ7NP0Sk2Ngyau01pdrJwKLkT1qJY3OAbPO8B+nu63FEv5pZ2BfQFM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 12:30, Muchun Song wrote:
> Most helpers in hugetlb_vmemmap.c use the vmemmap_*() prefix, but
> the page-list helpers still use alloc_vmemmap_page_list() and
> free_vmemmap_page_list(). Rename them to vmemmap_alloc_page_list() and
> vmemmap_free_page_list() to align them with the existing helper naming
> style.
> 
> No functional change.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> ---

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

