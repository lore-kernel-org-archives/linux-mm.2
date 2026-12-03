Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2EB32606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DxikqRvn
Received: by kanga.kvack.org (Postfix)
	id 515666B00EF; Thu,  3 Dec 2026 10:28:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4C6CB6B05B1; Thu,  3 Dec 2026 10:28:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3B5096B05B3; Thu,  3 Dec 2026 10:28:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 226C66B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:28:48 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B46CA40749
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:28:47 +0000 (UTC)
X-FDA: 85503054294.22.B8742B9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id F103340010
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:28:45 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DxikqRvn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796311726;
	b=YBuHqXlRhmI5JDbAaL4INLn3LCR7AUch2GBAK97mlloYkPdKxN/lA/XLIorAyLCJutDhEt
	sZba5eGQvbJ9NILmk6ra2wZBaeKiknGFnFUH5pAbL5kfqmC2vQ0RotxlO50LHYzDRhE05C
	7xQJ1lRnV+gkPmM8p4bx/bJ7xtU73/w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796311726;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=isuIuWRPhMrDzFwRHp8JVNcCpKMVHsVwbjqbv9cpeAc=;
	b=vwslCPTYClz5YpcT8rN4kGIsfDDCF162QUfa5O9Thuy+O/AMMTLpHOf88iKFYzQozPBvs6
	EqqrSrr39T4UhtdIAskiqbO7Ey7BKE7mkZwRb6AeCBVK+MDbql0WiLPPudZQOkezfFTGcU
	1XY5wHsh+sknAQzG+WlkS30UAK3/dDI=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DxikqRvn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 70123628AA;
	Thu,  3 Dec 2026 15:28:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3B141F000C1;
	Thu,  3 Dec 2026 15:28:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311725;
	bh=isuIuWRPhMrDzFwRHp8JVNcCpKMVHsVwbjqbv9cpeAc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DxikqRvnl7wv/BHufY0ij9p2bfqLfEILx2bP0fj2Z66BxmWNvnIXdJEQquQpMF4Sr
	 gC0qv7c7RxhGaG0hZi5gCCfORpHUfpGmxyIAn1fFQxuzPsPIdgEEUuKDBXFmdcAOHB
	 UY8A+CoiWyUBztzm2EGyXsQ7kAVjwrz0TaScX7JRyyDqYmmDn8upfjb/gBbDtvn5iJ
	 eFBNNawN+hXV1M8BSxGBW/5ZzoaN3wUtmoTS9ssYsw21Lttngl1J7U2nttIgcoIQtd
	 TkbFnQW1/vBhddnWAxd+pVWPdqN8sMPtHthvmv8UobHB1OrNXWjX2qsfcuKdOE1CZk
	 I4c0dcsMkuyIQ==
Message-ID: <9c6d8f6f-b9f9-41ab-af10-4cc0fca9e68f@kernel.org>
Date: Thu, 3 Dec 2026 16:28:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 1/3] selftests/mm: add a probe for FOLL_FORCE writes
 through /proc/self/mem
To: Nikolai Dokutovich <ndokutovich@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Xu Xin <xu.xin@linux.dev>,
 linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261201191644.44219-1-ndokutovich@gmail.com>
 <20261201191644.44219-2-ndokutovich@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261201191644.44219-2-ndokutovich@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Rspamd-Queue-Id: F103340010
X-Stat-Signature: qibuwobbuxc5oyin1mkp749tcqtj8m9n
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796311725-516692
X-HE-Meta: U2FsdGVkX1+8mU57Cbq99fEVTibr2BseSWJJPRq0DIHAtK+MR+mBPuHLtP6jFTOyLEqFSpZ69watdnhNPy3B4G7G4MRewLDfKqdjwQStVMHk0aO41x34mpNMStXw6hjX/3qxjITmlAgKlq7Ar9DLLLreOEI/zjUZ6+pYFsCVti3R5q0m2nCu4gdfFstVOmflXkrXwZsxZNS4bOI9bpImGUDZjuoqeHx/HKhXSIbbJ+q3pIFBodm/zWkY0DfAlu+ibjaXGpC7lz1ypVbVeNEiIHLca8kgc8z1ugrv60qE/5sLhG+ooWp13/6BJGBsO1InAVuo18rW6UVemDT9Pb757f2RfOH+T15JEDec/Ldq7loJNOlHhka9vFHtC+KkbqmL/pvEN8LyIHYccraZeNUZUIG3mXAElVWnuFAxYjTTxluZFoXNO2VthOm6xQ3RYGZFagjWP9HQPQHuhoNaiWATsQx5lI8KJTFboAQ5tPD9kadyO5vCan5yowKPKLCr1CzfN0qm2csaS07kF5a60zAONknRslMSfuhVnKmJervoBy5cfA0SmCArJ65OdY9hwqCF+MkVtxRP/B4i4piYHj4LsOxQysixZQf71RLsvrpVCcrBa/KuqPFZ7Uv0cuYJCGoIpR/jYR8NqfHVYycGkpxAJKVbrlNjb6K8a8vKpMFPvOAsWd/xObXWd/WJLzt6WaovkBIiWH3xE/VOrhBqQ+zy0+DZRgiP9feKCizlXuF7tR6HyRlyk6dHlNuUNbHdqQ2Nb3l09/KNcy9VVSl1JnS1qVFrHkMbHa4bdQ5chh0UKSYFo3CHB3oTkRfBdRnSkWAyFI6/4LSZ3JeI8kaft8LIvssxIGQMP47hsTc4V7X9WYmt44Qt2Ich8oJnN/ZHMZx0GLyAsWg32J/bte0i6EFU6JwA/I0weWbQkr5IVQ7oXdDt/cSAQ7zg08qqHgtRL0gu9vPcKj/dqgJ8k3W+8ZG
 vNM+oD3q
 YdYxz2HS/bilDOKNrdy14x/C59YSlTF34/xlkRCWYfSN7voZGP2eJNfDKixcsb/x879OuuYcDftTNhD9gQhFYVeJ7XYCqOtOFJ59wroL4pjGixRe96hxq7fOKdpit/w5bqQKRyJ1y2oa6cnI4+SrfMHSWoB6HWmwzK5Tyskg9F3tTJ4Mg7k8LsOzqK78FZ0dUyUKeeN73CTDgcQfbDTF43BShAuE1eZS2HHCn2PghC8YvJS9pfJiwaSvBriZgxCt9Xcm6YNL5XynvPoZqC5TlQeLR2SjV7NcRhqSJWen/PyLgZwwhfWfFW8pQkWkfdV0V0BBuyzCOrV62ptoU9WkFQQYWuFR3pF6mWPOySUP3rvTQBNoSFHxIF1qPzDhsxH8j0a1mY0HGEM0qoHuna82guAmDAOFQCrNG+8AV2zRrh2crqNGZT2hIuugi64jNitlQCVaBvweD/wbH/M8+2tpMQLwfjA5sSX7UEzTcmO1dEe2dzDbC6O/wykBJftaWj1RSMxuGmwRh8twu7i0yNOtVypITY4b6rrQ8oWS0fZBNu9GbqauNjSh+ZKO2OtLMeB2hQCfs
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 20:16, Nikolai Dokutovich wrote:
> mkdirty and the ksm PROT_NONE test write through /proc/self/mem into a
> mapping that is not writable.  With CONFIG_PROC_MEM_FORCE_PTRACE such a
> write is only allowed for a caller that traces the target, so both tests
> fail instead of skipping on a distribution kernel.
> 
> Add a helper that performs that write on a scratch mapping and caches the
> result.
> 
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

>  bool detect_huge_zeropage(void);
>  
> +/*
> + * Whether a write through /proc/self/mem into a mapping that is not writable
> + * is permitted.  Probed once and cached; the permission depends on the kernel
> + * configuration and on whether the caller traces the target, not on the
> + * mapping.

I'll likely reduce that down to "Whether a write through /proc/self/mem into a
mapping that is not writable is currently permitted." when applying.

> + */
> +bool proc_mem_force_write_allowed(void);
> +
>  /*
>   * Plan 9 FS has bugs (at least on QEMU) where certain operations fail with
>   * ENOENT on unlinked files. See


-- 
Cheers,

David

