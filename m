Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 075C7606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 10:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N31PZKCd
Received: by kanga.kvack.org (Postfix)
	id 20A486B05BA; Mon, 30 Nov 2026 05:52:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1BA756B05BB; Mon, 30 Nov 2026 05:52:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0AA166B05BC; Mon, 30 Nov 2026 05:52:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DEC226B05BA
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 05:52:02 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 854501A092A
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:52:02 +0000 (UTC)
X-FDA: 85491470484.20.A7A4116
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id ADFD540008
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:52:00 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N31PZKCd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796035920;
	b=3E/Km/8IMHziOoeZyzMIGTSHTIrMzR/7NZQ4NxpYaAp1H08VCqgVcBpTs5R2y2SEUmx9bo
	5kB/b0Mgm2B5iILIFJVmmjaxvLPL5p/NR+JTkkZiKAaBfQ2eYhLL9CYCjNsN3EU7RA6Z9q
	SQ/32PRugAKh/PPP02ETfkuyyI16UY8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796035920;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zsYJNvjy/fDR/9Q7+cJbYIH3bs5op2WwPps50fNlUB8=;
	b=mBK78ZJv9GhDp+viZ9j/P+6JvBmQpTyfvbZH0wJojStARkkanragmJ8pjohoLfn4Dk6Tdk
	JfVpbI1wJGs1OJF2RZNtqBbaE3n4KctKFMNXRNqSYhdWsuTpiWw7nYDDZf9TIJ00PY0Rvh
	VUkt+lQNi+qVjxYAxsLPjuYLsRNtkkk=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N31PZKCd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D72154342F;
	Mon, 30 Nov 2026 10:51:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3608D1F00896;
	Mon, 30 Nov 2026 10:51:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796035919;
	bh=zsYJNvjy/fDR/9Q7+cJbYIH3bs5op2WwPps50fNlUB8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=N31PZKCdbI0r6NoVyo4rx6jQdl9/kx0u9akiD772AXJSRzrBnKLnLbUCZVLITzagQ
	 y1RzBVB4H5WgH3/bTUa7YjqBZBCzqAM08iFXqI9hZtBHDy53GaV/sKBKT8uUj+Ew23
	 YbL7fQLLSBzOdCtfcqimYcf9KifhQk5N/xxQPAIMzeFOsvXAZN8sAB2967OB1qQXVE
	 QFkllK+OtINzc70ew7MV98PzuQVsGr6rD1qDRnW2sq3RkGjLgVm7Cj1Jqa1exBR0I+
	 bHU+d5PNUkJQOhL5yOY43aYWVAEoZBgT6BAQjgMU6JsEh7eaI6LvKS/7sIcBmu3JUV
	 9/8bp0c1r6Vzg==
Message-ID: <a3a17a9f-713d-4e0d-bbd6-211358ef1a0c@kernel.org>
Date: Mon, 30 Nov 2026 11:51:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] mm: don't allocate page tables with the folio
 locked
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
 linux-fsdevel@vger.kernel.org
References: <20261127091344.113688-1-azpijr@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261127091344.113688-1-azpijr@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: ADFD540008
X-Stat-Signature: nufyzmoe1bow5roxfd3fonwafq9qsrz3
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1796035920-398202
X-HE-Meta: U2FsdGVkX18pxTjqKun4f5Jx9QuAQjYL4SzluppIrt4xoW70cHZkfv5UvGbC5cpofnZFySHLkESDpTe8V5smvlg11l3lMJjbQkX83Z0t1t/OpeQss8Ty+IivnQuyjOtyuM6i2W4ann6vD+U5Q0/+bKYF66nY6JkPcpwRejrFBIlbwXCpNNteHsUlBrV7L/BJ0bZXDq96KfHWFnqb6jvd0T995Aa6Stl12OuD7dbNxzjV/bAYyaAO/GGueQ2+SWt3kXmZNR42J70ax63mbQVc8//DKCsNru62Pwgq2CM9nOa5ZgVEOKyRmJYE7bsznSbFE9vwBSY3w5444xd/lXk89yE9iy0ak3OtltXb82BvZmzf7DyITiilCE0rU3/6jTMcX78VX2V9RCEpybD2EOc7Wt2pEBEK+heEqkvdUr33uZM7B42lC6TLM50i8ntQZqTvtVv2xn40AHZKdDGXS35pqm//Nbcu+tNGFOl9sAf8Qaf2GK/K+nrVTw9bYii6IrlfuLxokdMq0yD7uH660eBaZF4gSxE04OGTBOA7utaRwBI9pESFpw2IiqYgyLtMn80pzxfSh/o9TVPfwy1ek2aetFLYfrXJyqQNCU+cwcgiNHECvUKiprUIweyRNDHbNOypCu9FP4KaziyS8LF5Bgd2UbGlyuEHRRzSLoIizHJgHVtKtKcRiPfMqMDHVPpqJ+ojlhBylBd+C39ODD/tXiAUzSgGfxZgX41HP1GmuxtPZHcWbDM1wCW2ge61bK14nJ+EMfMBVBAMZk82zKf4vK57rlbwyhLBZog46Z+zmdX+DtTBvmAK3uM2R5JUqDBwIeSkG9cp387T40XH9NTYxdgh9o1y3MFuMM7qfupTVI9/K94G4gs1/7+cSOUhMcEa3V2vo79Dl53FV/h1ZsEfraAZpEdtucB80jZBjBO9mMv7uKPXvpVHMl+75knJoUxrwrQqipGUdUKDEyt3k1xG9py
 7cnFiwRC
 +MVLusl7K0nxjZp4zhjkkOM+ZYk9WcQJ1h2pjWcJPBLoyXYzsNc6/z0vOFiPOJiQ8EmmEc4DrdAuDK8tidI5NmNuT9MAnjIu8xA9eQ3SfESHuZLYga7SURGGz3gJGHjBmvFjIkDLUBQ7iUtKnCgV+ywS6bQ6tzwEghpKcqMBZq4aXA9BEUiW3m7oIA8Sr2mdDrUNYAhykYhQzNuU4Om4NVzLN+b87q/j3LG7LehwfzAvwtQMHfut7b8F5RPpNlkefwS5WVhoWfqVdQfC63DD3fgYvy+nJ8FoWDAZ8ybzK7ZB/N77vjOs8M4jgdUZDvwAw15aU+wtLRsW9BgLhzJZaheaE2j6qCZmG6XgICG7hInCJ3WTCpRu509V1M37Mhz9VggVetqq2P1IZqB6bvgbG0lrMIKuXRS+8EXDVB+xZxTj1EvqkahC5tzhlW9neBFs9/K8noqv5aOx7gxrc24E2cvOk1x/vQiRsHFpC8EJrJLsERQ9jKVoowb/kXiK6CZlxx2os
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 10:12, Jose A. Perez de Azpillaga wrote:
> David asked for the remaining places that allocate with __GFP_FS while
> holding a folio lock [1]. The fault path and khugepaged still allocate
> page tables that way.
> 
> Patch 1 allocates the deposit table in do_set_pmd() in a NOFS scope.
> Patch 2 does the same for the tables set_huge_pmd() allocates.
> Patch 3 makes finish_fault() retry the fault instead of allocating when
> the page table went away after __do_fault() checked the PMD.
> 
> Tested on x86_64 and on ppc64le with the hash MMU in QEMU.
> 
> [1] https://lore.kernel.org/66e5f9e3-17d4-4635-8919-c67ed562f9f0@kernel.org

Thanks, I'll wait a bit more and then apply it.

-- 
Cheers,

David

