Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6071606A329
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 10:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KeGI0uRo
Received: by kanga.kvack.org (Postfix)
	id DC6E46B05B3; Mon, 30 Nov 2026 05:50:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D776F6B05B6; Mon, 30 Nov 2026 05:50:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C3FF96B05B9; Mon, 30 Nov 2026 05:50:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9A4896B05B3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 05:50:54 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2AC5B409D8
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:50:54 +0000 (UTC)
X-FDA: 85491467628.16.CF017A1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 5E6D5C0012
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:50:52 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KeGI0uRo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796035852;
	b=PmRqo2v1B7E7RMXtL61bY8NTj2TnPX26hXFCl0P4MOlyiNM712dETi8xn8CwwtDQTfnM+F
	oNgeei66DGJ9kZkwRXQt3xKedACVifQuFBpImljzK/6Z5XkEvNWIBjbC8+rCNLrSxvJJRV
	aY853ESZ7j24zB6EbyFl4tq3bClBxGQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796035852;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/N0H2p548fHI/wRJW5aTiYbx46cs9JEcpeK6uQgKZwA=;
	b=LBRyUTAjZQ03ZYbRpBSA8aY6HKScvjQN/xV89Y4IraY2Ya4cDrqSsKvOg0i/NWoNV8tyvh
	PjhxjJjUYDwBITpMbHHVzc5xh2WAbnnXufdllnpjqsFVBRoncPzRumdnVqtQXlvu7pJwZT
	osV+WsHL5l7GdaxEqHNCFlo3Ijku45Y=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KeGI0uRo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AA6F944591;
	Mon, 30 Nov 2026 10:50:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B097F1F000C1;
	Mon, 30 Nov 2026 10:50:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796035851;
	bh=/N0H2p548fHI/wRJW5aTiYbx46cs9JEcpeK6uQgKZwA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=KeGI0uRokrlF3k6l56IneHkJoRweU2QQD31jFYDt0I8W/tauN1j8cbAAX8qboiHMu
	 8UjNL/cNsUa2QO1Azjr0iz5tSb6IDigdjNI3HAt6qHXNCBHipv1krt0QhVw90L8+bT
	 80S2v7MXQFGjqZFs+7sgoRKfbV+vAUZpacwVDcbFGYZcHe1a70S9efvkPyDtBK4EKP
	 af1biZAQd6AoIEdjpPTiQ/b1Xw/659X0ZVW79iF7Gn23HNzjierfDl3Le7i27P7lei
	 0PJSs5g/VsT8vDjNaE9KJrD8Qb6Rpcy25zj2s152T8yeNja4SuED5UDaGo5ojgsqnx
	 4+XtdGx6mt4mQ==
Message-ID: <35d3068f-6888-4f18-aeff-601c259aad38@kernel.org>
Date: Mon, 30 Nov 2026 11:50:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] mm/khugepaged: allocate page tables with NOFS in
 set_huge_pmd()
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
 <20261127091344.113688-3-azpijr@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261127091344.113688-3-azpijr@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 5E6D5C0012
X-Stat-Signature: 66zrk19u3sw5pt8n1zx55bae83o5ax57
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1796035852-942771
X-HE-Meta: U2FsdGVkX1+JGlHZ5d8kx2ciK9UMFPjLsJ6nJCeXLSxwB3xWleqtsSOtCOZGss2KG5fLllLdI25f9YkHNG+F8McoliUK3NYCyLi7zWh5DiZzBxsJOjiFQ0BYvm6xCP71CbncklFtoGFgGAXOqVEwpLdP5sDdhGj6mdX1+JdMyOuMlva56K32PMYHkHd42VCdqk/5NQJs8ZnjQIfSZgYDJLW2UHxjyxO/61EE3s5VOgQUOHZjOmkBcqEPFoQKiK4kSGXk37NHmmoGMwmjZrBEAjiAtQxr6I+zcSlB0UZZHvK3BW7iMtplLd6nYgtq3Mu6sca/csVshxM/JoJSn6gP9FUVrLz0hbZvzDY6uhcxmGQWAErflf3PzX+CIacFxZht9kmKTo49YNXObZzY9l90aMzNQD9QcRpOFfc7x0qH6Yi77gUn49ItMezrOJlGpzOHQAHj9Cdns0D5+KJgXNPuAcHOtuMszmu1aMa8ahVHG/X3WQ24K/Ep+hcBKa1E+dA1AWdvAXbMwjlQkNOS6dtDN/DOp8hgD7KYAsf1SlHfANYUnuwdMaFGEwCKSEPqL2q1WoUIebC82XdMTK+0uY/a/hkuZO63PsPYJxb7yPEC05XgLsE8y6RALC0szo9nNNsOloi+znY08vtSumm+JlGUes13FCHDOtEJRcVwdXicAILyxWUx5xTutZOpXNK5pyxVXdXWDqQ3WiSh1PmNUObkbJx/FPEEj8OdSwIMEkYa8ttAvsHAx11LxqDbypvdJU9S+UA/ECTgFLTW642FQsqBKiJp3pXUFjpyG1Zr/2BxGRrVxnJnQWgH990e/i9en81uQ70dwhLFmCDnCMiTy2QdNsJdnu4OJ8m3N5V6nGOCFV2aRUjjyrN6QIpNnPcBK0nooize9XpftqRkTV/QKrxLMpuqu+a8qgXN8/lPccof7kPPweY9GkUlzYF1UH3CEitszfuDHIdWTXr0EbKC558
 AXWCURZ/
 RgoTiqTOdRoZel7g9GC1QTKYL0IbxTcH4M+CAAwjo/I1AdQa5/rtr91C/bkqb1N/v0fSZqGM5PFXNT5dsdX0C01VPvIYVZIXlnIXvPc0t6L8gRMlQ7HgxtdU/wCZhRgWy86XaniiSyPteK0yQdgC+HSqtCEcar82sxAn9xWm8SoftaoEqzss9Br3undyccYv2sXEHPTEIDEF/082UHKxucIRx0r+oFIsfcnVUHFoVkDG6xe8EQE5onVZrDm1uUx7mCUdjv9lxC9UFi96zhL/0vGJHLtE8bDfqivrZ1Hluc+Mz0OrLzLf9GF9REt9sYKSAoB6OxRdCJV8e8q60Ysf6ScrQcqqvpC3BO/N7QLLa7+z3mOOIxvTL8NrFrvTfZbSCY+I08IJ4CtoVMX9aXRQucp5iTO6QboZt8QKKI4CTL8/Tl+u6dIgFBHj9hGDpGHueJplv2Nn63OO660tlU6rrRPAaYkTUZUt0rOmNihnzv8oibebs+mZl0VrDT88ubdmaOaZUdYFJDFvPPgNq1MHD76p7Ghf7UEIurhTleVKeocxZhjoDgu1IlAyYre2g1K1dDfxSd5Hysv2a2WMONScjS2Q3lEaoUBI62nyp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 10:12, Jose A. Perez de Azpillaga wrote:
> try_collapse_pte_mapped_thp() calls set_huge_pmd() with the folio
> locked. When there is no PMD table, set_huge_pmd() allocates the
> missing p4d/pud/pmd tables there.
> 
> Allocating with __GFP_FS while holding a folio lock can deadlock in
> reclaim. For example, memcg reclaim on cgroup v1 waits for writeback
> that may be waiting for the folio lock we hold.
> 
> Allocate these page tables in a NOFS scope.
> 
> Fixes: f8a01513f574 ("mm/khugepaged: do not fail collapse_pte_mapped_thp() on SCAN_PMD_NULL")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> ---

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

