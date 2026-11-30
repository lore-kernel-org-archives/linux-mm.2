Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50C4A606A329
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 10:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O0MSdSX8
Received: by kanga.kvack.org (Postfix)
	id 7D2066B05B1; Mon, 30 Nov 2026 05:50:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 782596B05B3; Mon, 30 Nov 2026 05:50:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 622966B05B9; Mon, 30 Nov 2026 05:50:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3CACF6B05B1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 05:50:04 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C82321609C7
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:50:03 +0000 (UTC)
X-FDA: 85491465486.25.713EF14
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id F3BA91C0009
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:50:01 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=O0MSdSX8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796035802;
	b=8O7XF/1KFpxvdRWj5PgvhwPhq+of7XDyvcW4zAH8pot6HZdBSeI/7BxWue6jp5NR3ixqRT
	EAFc5xaLCipOj1lISnr47jPg7YU61Jaif9VPzGLuu6WAj/km3jJRFh4oS550RGZ2B69PRD
	53zcpQ7dlG0i9+uPMbsFAoQv9NaDQJQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796035802;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fGfMxlJ9v7yurlHH/b93RRS8h6Eu87KMzvmXqr6fPuo=;
	b=sQ4wYNXdyTHBsou1Vy6OSURbWWkOCNhbrduNCgYLNCRm1VCSXcU5Lu/R2wcuu7O0J4kb3k
	F3B6qxnX12wOfzmcsk61oW1A9sSMkFED4311NWDJGBCDSjacno3HQRKIRPaCCPJEWG8adM
	XJkSDvV7yDMViw3SgC3bzXMh2xitDfg=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=O0MSdSX8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3595B43BA0;
	Mon, 30 Nov 2026 10:50:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 078451F00898;
	Mon, 30 Nov 2026 10:49:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796035801;
	bh=fGfMxlJ9v7yurlHH/b93RRS8h6Eu87KMzvmXqr6fPuo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=O0MSdSX8RJbSsCYF4hE1Sw82veTeHBUcxn6fdgM+7pEAJEQOvWaGo20nMppMGt/KF
	 is1upUk6bd0ou+oBP1cfvHigRu6gRM5AmJQe91eAGr5ekmDJ2UEt/riwUua6umvd2M
	 I9jFjQxlya/O4T5L14r4DFrNLK4EqiizXks/8SiUfw9bfVCrv5KLtp+5Fstn/QA8Mc
	 kN8WcNVZdltdqeQ4nK+okbVYS/yd7/pvBmvdQ97+VUJnaeLl55D92HSq3MJKqHBYjY
	 +rqF5wAHexYx2DsVRRS4BKxxSlk2Q6oHnY6uxd8Qk7RDRhRspUpv1mUXhU7+5R8g43
	 fcfkeiAzjkf9g==
Message-ID: <57509747-f762-4ca9-84ee-1ec96b43243a@kernel.org>
Date: Mon, 30 Nov 2026 11:49:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] mm/memory: allocate the deposit page table with
 NOFS in do_set_pmd()
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, Zi Yan <ziy@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Zach O'Keefe
 <zokeefe@google.com>, Hugh Dickins <hughd@google.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Dev Jain <dev.jain@arm.com>
Cc: "Liam R. Howlett" <liam@infradead.org>, Nico Pache
 <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, Matthew Wilcox <willy@infradead.org>,
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>,
 Rik van Riel <riel@surriel.com>, Song Liu <songliubraving@fb.com>,
 linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
References: <20261127091344.113688-1-azpijr@gmail.com>
 <20261127091344.113688-2-azpijr@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261127091344.113688-2-azpijr@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: F3BA91C0009
X-Stat-Signature: j3qzcsosp6wsnbgofxpitrozahx8uomp
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1796035801-850388
X-HE-Meta: U2FsdGVkX182RoJ/X2rzwkIuPKlwXFTzYqWzWIjNko7ieQKsTd/xzF0n8R6VeYn+Iv7cXtXmhjrUAVwPhfPOR0UKtqA47V0nTR5ok1V5MjMbL9t8Ww/KZNbYGq2OW3A0Cs/QtAusR0pNprZZ+na2xIN8X8L4qrOB4GIqaGsOOPSydgoX/KwEIbmxV/ONckZ5I33S0LC8/DfahBIkIe2CXUDjr9Mj2UWBuXdAzJZA7AojMW+slaXcqsiikffWsY5Allx5/5TYSLTP8/u3ef6UOlvVBSM/zlIDblGNPdlibPrxdzJ9tPD2J3gGue09SsuJQlv6mBLBY1DYSvFzSqBq+qob517XS4RWi/sW2HkA913qmYVNj/J3lP52Qow83NMhoH1YxMlBxCJdOwDp6Bol1+35LTMJ9CkpMxP4T01hY+72oxGAsw03MGXymsIP1VRgueyPkhA2kZRR53GSfjrCazPp78jpv5yEFXtqauBHQDzN0zcpME9UzmBeSknJyHesjvNl7xqrJUFjzkUVX3zY/d8TNQJiwCTh1eqCtHKm7WDWpDz/9DiKTvrmSNtAf0UPji8m4Ru7bpZJiZXZ7+8SfoAVBilPgfa2tVZyQFkQhXZZYgiquMlPMR8K2N56f25H1rmTfwFjgrL+e5Qpkm9vqT8QAooMalEc65uhlc27aUW6R9UAlrrtTXByGwU2rRq1ztibfpG1hEO/zwdxCbhKlOqa44Ni5Nl/XQ6lYItxXlJ5k3BA7ln4qYpPrO7VlxuQtKM7JvjM5KmZjP2TJyiiN2RgT66o1fsK84VooM2jWDTtbgpaYkBzyxm77cL9wAjZxjfK/2BryB8KH8QSLuIDeOz4kXcm9DkqvsBMpvIKndynnEydA9v/s600iPJVEogDhCY8cBRyhhGxmEpi3/uVb6KYBA3ru1ckgBD/YdNJ4LkKh7tZRPurHV4eqsLUZNCK/TszIOhdrDNwfwrpjE/
 XD1LzTMi
 u4LQ7mpklj6/9mHSWSRkWPcKifzt1nhVFWdbQ0VQdw4C+iyf0KvIYwkqo3+27rE4j2xM0GDw0wsTcMe8IzSkOW3J7g+vTFU437pO3egZV5ismNemp+pETawMBZL2u2XBsN7VxbPsTY+amYQ7Lzf44ZqB42MdsPvE5bPxeEGkduSGyoneMxeThaVHgzqLOXsaYyJaOezK3e0/THVksGUyhVx5hq8RCMvYz+VTFNS50h+Sn4JW79sNlW8T2Ctf8m7GPUT7UrsDKV2jzy66RaoIQZy2BDPH+fUNJc1DH7d4MAOTPNyLumUPRofMs05FlLEewmk/aJKn+AUlYMwEOytpqzwN1ozkgeM6HC26Agsl69Zc+IfbUniTPQ5my+7E9CtGggXUtAmzaqmInW7novvQqYog9yls08BSdb2wMw9+WqjbxhavccNjlf8/GXZm3l9jBJoADXh7XE+PsnHV6Y7aPFyGC1aCvQ6X585utY5mmXORnzI+WHV0C2NxbyF4ApgQL/HuHCxjZSxP485qm8efd8sUys5M5RuQEh0CyPkdhwu1o/crouiFX1gzJNEj8vDBpz88FvZvXQT2POqU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 10:12, Jose A. Perez de Azpillaga wrote:
> On ppc64 with the hash MMU, do_set_pmd() allocates the page table to
> deposit when the caller did not preallocate one. Both callers that let
> it allocate hold the folio lock: set_huge_pmd() in khugepaged never
> preallocates, and finish_fault() has no preallocated table when the
> page table was removed after __do_fault() checked the PMD.
> 
> Allocating with __GFP_FS while holding a folio lock can deadlock in
> reclaim, for example the memcg reclaim deadlock on cgroup v1 described
> in commit 63f3655f9501 ("mm, memcg: fix reclaim deadlock with
> writeback").
> 
> pte_alloc_one() takes no gfp flags, so allocate the table in a NOFS
> scope.
> 
> Fixes: 34488399fa08 ("mm/madvise: add file and shmem support to MADV_COLLAPSE")
> Fixes: 1d65b771bc08 ("mm/khugepaged: retract_page_tables() without mmap or vma lock")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> ---


Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>


-- 
Cheers,

David

