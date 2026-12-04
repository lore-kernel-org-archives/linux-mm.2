Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7F715606A334
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Y1Esh+bs
Received: by kanga.kvack.org (Postfix)
	id A79236B05B2; Fri,  4 Dec 2026 04:49:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A29966B05B4; Fri,  4 Dec 2026 04:49:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 966C96B05B5; Fri,  4 Dec 2026 04:49:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3784F6B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:49:34 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C01861C36E9
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:49:33 +0000 (UTC)
X-FDA: 85505828226.20.564C82C
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	by imf25.hostedemail.com (Postfix) with ESMTP id 6DF60A0009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:49:29 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=Y1Esh+bs;
	spf=pass (imf25.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.132 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796377772;
	b=1CMaJlCihmEhVpdMBWH1+9FyH7FrngLjty2CeS+49/WXHu3COU7Zm4vcmCOPhLWezI6Xbm
	FbR01ncHw/VSdyhqdWWOkDp89zIbhnUCsZWiX01GWtDR+zE0gc7Z5qtzBugshrKTSEJAjw
	/9cHDm6Wg5hP8Wbkb8JBVRo3ONZ2s0Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796377772;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=J3vUHhVRJsSdbndIQiCvV93SXI3h57sB9uQggB/V6uQ=;
	b=2il0qhM06tQVefFhOK0314xl+76Y/3F32lMIXoCrtEs6YR1lXruK6iJIiiaqU4TcIoXMex
	Yrh1jG5NrnBgi80LubSheh3uzkV2V6jfMulwKIDlGK7B7txtmTnCNvuE3uGYjb3dJFFiT9
	hLbNQAMOOELuH0TaWYXbqmFOHyDmOx8=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=Y1Esh+bs;
	spf=pass (imf25.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.132 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796377766; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=J3vUHhVRJsSdbndIQiCvV93SXI3h57sB9uQggB/V6uQ=;
	b=Y1Esh+bsZpczACDleeEH/k2B3zSOA4SYihEEsP+RvBp7a3/ZbJpoYzERsDtexd4zXIHRi76WWULOyu5jO8PLroO0HA9dCm4dHvbenNDcSNEh8uY/vfPKbyAWFTc+WleG61d6tfPFOU4a7CG3Pn4sPB0UV7gx61bwQl2lixBtwUQ=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R661e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=20;SR=0;TI=SMTPD_---0XGGtIWl_1796377764;
Received: from 30.74.144.139(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGGtIWl_1796377764 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 04 Dec 2026 17:49:26 +0800
Message-ID: <3e173239-73e2-49e9-b0b7-49e40635cc67@linux.alibaba.com>
Date: Fri, 4 Dec 2026 17:49:24 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 8/9] mm/rmap: re-enable discarding lazyfree THPs at PMD
 level
To: Zi Yan <ziy@nvidia.com>, David Hildenbrand <david@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
 <20261203-anon_vma_uaf_fix-v2-8-3d4c746e8839@nvidia.com>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-8-3d4c746e8839@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: bo3y546pmppcswajw93rcuo1ujf8147m
X-Rspam-User:
X-Rspamd-Queue-Id: 6DF60A0009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796377769-683946
X-HE-Meta: U2FsdGVkX19BWkI3APOtUoZzRWwvTAm3Rg95K7l1fL29nKEl1aW0Mz1UdtVPHDstUC8oaR5TiIbflpMgB6GCeXWc98LtTUwjsGFIY2SSZe4OhJslDeyhhIS25SHqM3MG2Z660cBx7lNQwbhvvjiqbOyTGaERvsobvpBbG0EJlj9CLaAqPhclnLW80HRB7pYRaBXHERKGqKOt6x3lYDP6VsUnBRRwlMHOky/+qoBliHUjO4jFGaIr1E+5H67knQ/LDg4cTbDXlNS9ensHmjLTA0sHzGJ9OtjMdvRMSDF4XstdMc0WFYcyLUIDz5sKfKq0ei5Bgg6Myf5cqsLWQvvHjQuxqeTeilY/WSzn8Q48J3wzPix++8R3MjrCJj5hvQ9bL0t9nZomnGD4Rup26KH1lZPYWUQngFVCaNoVjCVznCGwz1I7PrA/WCsHFOaEenrYYugw66nFmQdIzSB1Go3P5xNyTSVX6aVVlZ1dFfPBq7LRgPHPOTsv9pbdybeUE98f6jiWAL3dhsvxvNJW8GhaGnSt3KRW97vX0X0kJadjLq7/fiK0vTtLkJwCP2RnFaA7fpzQmuSkTLm1XTaERsJ1REsLzc7iRo2/CtlL3XmryfDAlrimsLQBGVoQmmJyAwbySyeFT5Dcq0wopaIufNUE2LVnFNQXCh3a02b/VbYM3IIoV5r7vevq+vlTwV/nX8pwJjewIVPObHmc5WMhA2EGg9fxc3vuPIWwoX4NGsiDyFxZ9axYiiAhmpJZOTD2I04waYfmZplwkRbXmQGYUMfw9IizwXlVBTCoIFZm4HvTT+zq37PXt0R5Gz9EQSHXQ4JdnLXcO6Od0jq5MHqetnvagVNF5jrNgJifOt9MpH8RE5iiFJOBh4A9QFawAZ54TjBWVHrTbjKyrYKoLCMNs2K5pGHUd3uSAP2c1AMzh/oKryE4pA854KojqXmX7zPJo4u1/notF7EQ3M3kp9Asplt
 5R0n8lvv
 aJSsY1grMNsTB/hdY8JzQC22m6WywfoldngoRg9J3WAHR9PYnGBVLxVAY6hLeokUuMtky6wWcaDjdqhw2FjfTyxLhxwD5LjUyNSsdh0Basn0Ju+V2spf5PZQEHhdB1NBq9CZltsoBVFXHGvqNKcEp6FWBplhfgsz3HDzwZSIESy+MErahWjgHLKfyeEuDpsFt/bxEnoHZcrLJkPVqqIhk54U0Iy7kkFe7vkftCy9IXQXLtDrm+2eQmWxf7AMEWANBBTMnwuVu1dMU8Pyh9Mhfn+ZJg1gD7a6/XIPRRrZgewGT1My5qF5CeWUZ+f0h7bQlk56d2WzKYZnj5SOLz/+SGgt/5Jsx2zm5yOCVRbamSPY/zGHwgNPXGvPmtOJSBxKKrQ/FIpDROZDnLYXTniOQ5j6h6PojkBc1eX/43dItExmKd7nzN2XbljlyLOiDGUTDE+gKWO3jQwq9DUzaCTbBmzcWBY7Su4zy51hdPv3PObF/6N9kWgWXNmT1fsxN1m4fReLEtJGBjJoovdTVjGFiiR3szaV+kylQEzMNEeoK8NEbuZDp7JrEJ+cFD6Rzx1+nk4uy41uiNR0n1oP8l9/24ILygDtPG/U5WoUMN+94OPblVw/uxu/qbKP790ipMY5sKVVBFMwaQCfAHuc+wNDTtMzmZ64mtnlyL1EwmJMHVQhQzvR3EI1jC20hJX5j/8+b8sC/6w+PFYnL+Z852R9USDe+s+m6vVi4Kbt0GGzZb0OT7kdw7VFPJfp6Y7VHp+JYbU4KyFmPIN8Is15NoIqpPLJUmplEGhDt9em00yDi0oVULwunQIkFjCpbgsTNRwCxIs+eIZ9GfrFn0kiz01h9nh2ZVA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/26 12:17 PM, Zi Yan wrote:
> The patch "mm/rmap: don't discard lazyfree THPs at PMD level" disabled
> the PMD-level discard, because it cleared the PMD before checking whether
> the folio could be discarded, and munmap() or mremap() could skip that
> transiently none PMD.
> 
> __discard_anon_folio_pmd_locked() now keeps the PMD invalidated, not
> cleared, until the discard is committed, GUP-fast no longer follows an
> invalidated PMD on any architecture, powerpc page table check no longer
> counts an invalidated PMD as mapped, and sparc64 keeps thp_pte_count
> balanced when an invalidated PMD is set again or cleared. Discard lazyfree
> THPs at PMD level again.
> 
> Also call update_hiwater_rss() before unmap_huge_pmd_locked(), as the
> PTE path does before lowering RSS. The PMD path has skipped it since the
> PMD-level discard was added in commit 735ecdfaf4e8 ("mm/vmscan: avoid
> split lazyfree THP during shrink_folio_list()"), so a discard could lower
> RSS without recording the high watermark first, and VmHWM could be
> under-reported.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/patchset/20261015-anon_vma_uaf_fix-v1-0-7b977303b42b%40nvidia.com?part=7
> Signed-off-by: Zi Yan <ziy@nvidia.com>
> To: Andrew Morton <akpm@linux-foundation.org>
> To: David Hildenbrand <david@kernel.org>
> To: Lorenzo Stoakes <ljs@kernel.org>
> Cc: Rik van Riel <riel@surriel.com>
> Cc: "Liam R. Howlett" <liam@infradead.org>
> Cc: Vlastimil Babka <vbabka@kernel.org>
> Cc: Harry Yoo <harry@kernel.org>
> Cc: Jann Horn <jannh@google.com>
> Cc: Lance Yang <lance.yang@linux.dev>
> Cc: Kyle Zeng <kylebot@openai.com>
> Cc: linux-mm@kvack.org
> Cc: linux-kernel@vger.kernel.org
> ---

Make sense to me.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

