Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1469E606A33B
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 07:28:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=gUUirWX6
Received: by kanga.kvack.org (Postfix)
	id 239F16B05B0; Mon, 30 Nov 2026 02:28:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E9F26B05B1; Mon, 30 Nov 2026 02:28:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 100EA6B05B2; Mon, 30 Nov 2026 02:28:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id DF65D6B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 02:28:17 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 57555A098C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:28:17 +0000 (UTC)
X-FDA: 85490957034.20.58BE787
Received: from out30-119.freemail.mail.aliyun.com (out30-119.freemail.mail.aliyun.com [115.124.30.119])
	by imf02.hostedemail.com (Postfix) with ESMTP id 164F28000A
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:28:13 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=gUUirWX6;
	spf=pass (imf02.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.119 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796023695;
	b=jmOLMlbUfJXi0Ke74orns2RJFrMrIWrqlzlEWyDuhXtR7HeMKW2XRpCd854ePZDYl4/Q4D
	d5FkBXQhOnWUsPYOwg5ZHcQ03IUZMp6/P1F1wIYFLVD3Gx/MWLROqTzn/hho5sX2YlOk6r
	Fq+5hoZOKFvoBgVghZX7sPSSzJERLXs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796023695;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XZkP+HmvPG7aOlSBATRE9LFQsRR27lb1fEN2GJrVoaM=;
	b=da8NXP/fPP7A6Yc2sDhHxbMNIaptGYhsa7jG0QH30ZYPTBPpTHLRG1+BsYNfL/YWihy70Y
	BKKGPQTonoBIn9+kNsiGUKwwj8uTWbS5TL3vSrb6LWUatThlYINQYic5xkH5MhPEOKVlKj
	XS4yHkYBWOyMIpUdpHt22WMe6XuhGLM=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=gUUirWX6;
	spf=pass (imf02.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.119 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796023689; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=XZkP+HmvPG7aOlSBATRE9LFQsRR27lb1fEN2GJrVoaM=;
	b=gUUirWX6HoVclL1yTKDtLdY4EghJPNkbNFpfXn/sT/654BJTOWQN6HT6BtlljmUEsNBFCxu5QctLXMOnMh/zJJ5A00ezjSVHz1JaYZ2YmlxSAs53DuZBUtElhHba8JtsrCqXDHo/o6/LTLQOMSD427O00bee1rSFJu5npaEQR04=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam011083073210;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=26;SR=0;TI=SMTPD_---0XFh3uEd_1796023687;
Received: from 30.74.144.138(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XFh3uEd_1796023687 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 30 Nov 2026 15:28:08 +0800
Message-ID: <d4d0c90f-4abb-45c0-ae7d-26febaab2835@linux.alibaba.com>
Date: Mon, 30 Nov 2026 15:28:06 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] mm/memory: don't allocate in finish_fault() with
 the folio locked
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Zach O'Keefe
 <zokeefe@google.com>, Hugh Dickins <hughd@google.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Dev Jain <dev.jain@arm.com>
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
 <20261127091344.113688-4-azpijr@gmail.com>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261127091344.113688-4-azpijr@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 164F28000A
X-Stat-Signature: m7ge9trice5egjfrw44nxu5hje3rccsd
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796023693-296957
X-HE-Meta: U2FsdGVkX1/wqHc1ovhwtjYTpdxnarnLgp8sToYg8yb0r1XnADIv+W3TPrnzbBaaA7hf7qts7i3zAIaj38pmjCHSyMMikkOrCKL0SCJNXzkLuSfEO/NuCA+zEGDfbCc97wcw0q+9yMDqvnOdGoCNPaMtlu3lNbpgyA/wTBxJ5MneEWODarAsfWALxwtPUqDHwzhqzSHGOGG9O+Llju0Rwzhm+z2pJog1wZFe0BP2KIKJPJ+cOo4pmJbHqeMewiLsbPEgyOew9BFHDpDkZeaTSZY2cwDvLfOTbWsGX2wPLj3lTtQO3FhuGIibRsra0kusQren8ux2TjEX6STqpFpysNuzr0okh4dkkeLHRxb8zsJmGlr3DXtDn/lB2F+A4u5DltVLrdFt75m5efM+P7bbThSz5MmxJ4tmHChPc5w6dy1/FvoFKFKm+eHkfoO9S89wTXX9EOyewBdN/jVUQZHEG4TXj1PvBqSetcqV9bTcatcxmujEZ/HKepXYStaHPUr8WmvWW2eQVqhoSMcIgQuli5tDQq3+B4STQ5H7c+N6R8OqoHRkUcLuFPCHQDqKoIbFiuM3TZMOvvWTOHNyYxEG2K371oJZRuURi7hKTJz+8umlcUBAFk6/g54SKc9QUZynlxDouiKdXOUAgE7Z9DMRnIIEhmFg6clrpipLEEvMe8KjKLdGvnj7ZVuVKryZNF7YB4fpI9R9ME9PTjmvtRNSgA577bnbg6zuwDj96W4lMCkQQDUPoidBSAlAg4ARODkw2MlGlnxJESCUeanGp2lpZ+GW4t/Hm6thRUYRHtqOsAZN0uTUyrlvcvQPCHfMkPlhE1pYktndnTMQL8etF3F3TdLq3h5HwXQYT8w1QmAfJI0NwFJWazd6tSRMwJuBZk6jo74ovnmGwpw/MWp5iWuMxVpU3ahRQa7JAOUi5wYmZN8bIw9V9qox5KJ+UOaGd22HBRSSSNwaWhjVszuP0p2
 Yt/TtuV8
 18Fa3RQAGcxrtb4jfUR8hwRI05FTy+dXJ3HpHv9842ZE38lsct3q5yTxg7HteSmUkdQWCEWJqnJV+KIB7szteGC1oTh4E56LfsgXOnBUZPFtrOEWbaFRRmJZSJ4tcRhbSrbFii9rUuWkdTBCkz9LRAT1pE41KpZ1/GAvkzLN5W3hzYnK4wZLJVTiG7ky3mphzKiEKLEzfVP1rHxNpgGEIEM5jXVMK8CjblygxM71OAX/jkltlwqyw9ekIzzJIuBiIDKozy8IT+Aky+TMZKY7GMDuyYTURApqJ6Pg09cTZ+7PfCWFzYwNXpAs0aYy51D/kG8AcSB2MTASP2AlPYzUZ/Ku2A73u9hnWjmNwHoWfmqrO6l0ENEpFklQAHPJbGkSUn5s5QA5qR2js2S1YXZ7Ck5Fxzuo3ZBkv2CTrOyO0kGudBsD2z3HGZJVgdM1NhHdOtL46Anpz99Jz5UX5j+sN/0ThZHFdv/URZ4Fr1IWyDA7Z+UW4MnjMFHj67o0SHMse5tBkxChlnZpCr5V8nqcA07WDQ7tZlwDUzME0IU4U2yU3FIE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/27/26 5:12 PM, Jose A. Perez de Azpillaga wrote:
> __do_fault() preallocates a page table only when the PMD is empty, so
> that finish_fault() does not have to allocate one with the folio locked.
> 
> Since retract_page_tables() no longer takes the mmap and VMA locks, the
> page table can be removed while the fault waits in ->fault().
> finish_fault() then finds an empty PMD without a preallocated table, and
> calls pte_alloc() with the folio locked.
> 
> Allocating with __GFP_FS while holding a folio lock can deadlock in
> reclaim, for example the memcg reclaim deadlock on cgroup v1 described
> in commit 63f3655f9501 ("mm, memcg: fix reclaim deadlock with
> writeback").
> 
> If the folio can't be mapped with a PMD, return VM_FAULT_NOPAGE instead,
> as we already do when pte_offset_map_lock() fails. The retried fault
> preallocates the page table before locking the folio.
> 
> Fixes: 1d65b771bc08 ("mm/khugepaged: retract_page_tables() without mmap or vma lock")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

