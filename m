Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04DAF606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 14:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X0WmicIR
Received: by kanga.kvack.org (Postfix)
	id 261EE6B05CE; Thu, 17 Dec 2026 09:21:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2398D6B05CF; Thu, 17 Dec 2026 09:21:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 128736B05D0; Thu, 17 Dec 2026 09:21:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id DCD976B05CE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:21:35 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 6F373A02EE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:21:35 +0000 (UTC)
X-FDA: 85553688150.08.02D4A05
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 9F76E1C0016
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:21:33 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X0WmicIR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797517293;
	b=D1uBkQD6D0GD30lCYxWmai/mm6+vXnAzAfGcR+vdHoKxkShnDR+0T1ceUzcnW91HO0XhKl
	XfB2ljoq6BCleBgdL5ve2TnS8uPBTx6ydvML0oBR95BTYjow/XxMa4rpEriMApu4Yj2vM6
	l/Lrnq4GHrKNHPDa07AlncVPbnJu8yk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797517293;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GLjmriTBFWXZF43H2WkQ0uRfTTkTqlfyUHkhi3T0juA=;
	b=gr0czUYbPZLUK5GuMbb95GaSASgMAE4NImHM81mJ7XImomwtGNf2tt39UxqfevzJ6fZwm7
	Yap8u6vhCuLn8bud4aGZ4UAXA7Cb7LEnVRwNuu1zBRSJtS/9cU5CPuUUGOcjXdnbsobcYr
	e+vKxRNnz6dZf8VAmDDc9NQV4fKCLqs=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X0WmicIR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 17CBA60F0F;
	Thu, 17 Dec 2026 14:21:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22C001F01564;
	Thu, 17 Dec 2026 14:21:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517292;
	bh=GLjmriTBFWXZF43H2WkQ0uRfTTkTqlfyUHkhi3T0juA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=X0WmicIRqUZSoEY7S3IzSQIgduuaL6ZwyLXZj75ZDCV82NC0US/8zMexmXIGNESoZ
	 Y8W1ThGxEh5dmSy/7sPxCAaIePgMok+bu61UK0GfasHJo7BPUTSVvBy1RN131uC2wz
	 JBuTRqY3h0pnhTu8YqJiUKVDt2RVX9Qsds0IEbPzrbpBl0/8xFUChI9yO6gkc/8DsB
	 Lf07M1PMOCNClUS/A4rc+iVKvabS6SBcwJNlZmYT9imBfmi5IJqE5LLw+QiRHo/jRx
	 6Exv4L/UXbzf6hiNrNU5ncvszvmFnYxeYSXMvg1GUfd768coix9M4vshV6S1QWd2li
	 zJ4hzXSChiyJA==
Message-ID: <9afaa6b5-851f-4df9-960c-7499ec84f885@kernel.org>
Date: Thu, 17 Dec 2026 15:21:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2 0/4] mm/mglru: walk page tables under per-VMA locks
To: Chuanhua Han <hanchuanhua802@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: Chuanhua Han <hanchuanhua@xiaomi.com>,
 Suren Baghdasaryan <surenb@google.com>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Michal Hocko <mhocko@kernel.org>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Matthew Wilcox <willy@infradead.org>, Yu Zhao <yuzhao@google.com>,
 Kalesh Singh <kaleshsingh@google.com>, Hugh Dickins <hughd@google.com>,
 Ridong Chen <ridong.chen@linux.dev>, Zicheng Wang <wangzicheng@honor.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 xsFNBFXLn5EBEAC+zYvAFJxCBY9Tr1xZgcESmxVNI/0ffzE/ZQOiHJl6mGkmA1R7/uUpiCjJ
 dBrn+lhhOYjjNefFQou6478faXE6o2AhmebqT4KiQoUQFV4R7y1KMEKoSyy8hQaK1umALTdL
 QZLQMzNE74ap+GDK0wnacPQFpcG1AE9RMq3aeErY5tujekBS32jfC/7AnH7I0v1v1TbbK3Gp
 XNeiN4QroO+5qaSr0ID2sz5jtBLRb15RMre27E1ImpaIv2Jw8NJgW0k/D1RyKCwaTsgRdwuK
 Kx/Y91XuSBdz0uOyU/S8kM1+ag0wvsGlpBVxRR/xw/E8M7TEwuCZQArqqTCmkG6HGcXFT0V9
 PXFNNgV5jXMQRwU0O/ztJIQqsE5LsUomE//bLwzj9IVsaQpKDqW6TAPjcdBDPLHvriq7kGjt
 WhVhdl0qEYB8lkBEU7V2Yb+SYhmhpDrti9Fq1EsmhiHSkxJcGREoMK/63r9WLZYI3+4W2rAc
 UucZa4OT27U5ZISjNg3Ev0rxU5UH2/pT4wJCfxwocmqaRr6UYmrtZmND89X0KigoFD/XSeVv
 jwBRNjPAubK9/k5NoRrYqztM9W6sJqrH8+UWZ1Idd/DdmogJh0gNC0+N42Za9yBRURfIdKSb
 B3JfpUqcWwE7vUaYrHG1nw54pLUoPG6sAA7Mehl3nd4pZUALHwARAQABzS5EYXZpZCBIaWxk
 ZW5icmFuZCAoQ3VycmVudCkgPGRhdmlkQGtlcm5lbC5vcmc+wsGQBBMBCAA6AhsDBQkmWAik
 AgsJBBUKCQgCFgICHgUCF4AWIQQb2cqtc1xMOkYN/MpN3hD3AP+DWgUCaYJt/AIZAQAKCRBN
 3hD3AP+DWriiD/9BLGEKG+N8L2AXhikJg6YmXom9ytRwPqDgpHpVg2xdhopoWdMRXjzOrIKD
 g4LSnFaKneQD0hZhoArEeamG5tyo32xoRsPwkbpIzL0OKSZ8G6mVbFGpjmyDLQCAxteXCLXz
 ZI0VbsuJKelYnKcXWOIndOrNRvE5eoOfTt2XfBnAapxMYY2IsV+qaUXlO63GgfIOg8RBaj7x
 3NxkI3rV0SHhI4GU9K6jCvGghxeS1QX6L/XI9mfAYaIwGy5B68kF26piAVYv/QZDEVIpo3t7
 /fjSpxKT8plJH6rhhR0epy8dWRHk3qT5tk2P85twasdloWtkMZ7FsCJRKWscm1BLpsDn6EQ4
 jeMHECiY9kGKKi8dQpv3FRyo2QApZ49NNDbwcR0ZndK0XFo15iH708H5Qja/8TuXCwnPWAcJ
 DQoNIDFyaxe26Rx3ZwUkRALa3iPcVjE0//TrQ4KnFf+lMBSrS33xDDBfevW9+Dk6IISmDH1R
 HFq2jpkN+FX/PE8eVhV68B2DsAPZ5rUwyCKUXPTJ/irrCCmAAb5Jpv11S7hUSpqtM/6oVESC
 3z/7CzrVtRODzLtNgV4r5EI+wAv/3PgJLlMwgJM90Fb3CB2IgbxhjvmB1WNdvXACVydx55V7
 LPPKodSTF29rlnQAf9HLgCphuuSrrPn5VQDaYZl4N/7zc2wcWM7BTQRVy5+RARAA59fefSDR
 9nMGCb9LbMX+TFAoIQo/wgP5XPyzLYakO+94GrgfZjfhdaxPXMsl2+o8jhp/hlIzG56taNdt
 VZtPp3ih1AgbR8rHgXw1xwOpuAd5lE1qNd54ndHuADO9a9A0vPimIes78Hi1/yy+ZEEvRkHk
 /kDa6F3AtTc1m4rbbOk2fiKzzsE9YXweFjQvl9p+AMw6qd/iC4lUk9g0+FQXNdRs+o4o6Qvy
 iOQJfGQ4UcBuOy1IrkJrd8qq5jet1fcM2j4QvsW8CLDWZS1L7kZ5gT5EycMKxUWb8LuRjxzZ
 3QY1aQH2kkzn6acigU3HLtgFyV1gBNV44ehjgvJpRY2cC8VhanTx0dZ9mj1YKIky5N+C0f21
 zvntBqcxV0+3p8MrxRRcgEtDZNav+xAoT3G0W4SahAaUTWXpsZoOecwtxi74CyneQNPTDjNg
 azHmvpdBVEfj7k3p4dmJp5i0U66Onmf6mMFpArvBRSMOKU9DlAzMi4IvhiNWjKVaIE2Se9BY
 FdKVAJaZq85P2y20ZBd08ILnKcj7XKZkLU5FkoA0udEBvQ0f9QLNyyy3DZMCQWcwRuj1m73D
 sq8DEFBdZ5eEkj1dCyx+t/ga6x2rHyc8Sl86oK1tvAkwBNsfKou3v+jP/l14a7DGBvrmlYjO
 59o3t6inu6H7pt7OL6u6BQj7DoMAEQEAAcLBfAQYAQgAJgIbDBYhBBvZyq1zXEw6Rg38yk3e
 EPcA/4NaBQJonNqrBQkmWAihAAoJEE3eEPcA/4NaKtMQALAJ8PzprBEXbXcEXwDKQu+P/vts
 IfUb1UNMfMV76BicGa5NCZnJNQASDP/+bFg6O3gx5NbhHHPeaWz/VxlOmYHokHodOvtL0WCC
 8A5PEP8tOk6029Z+J+xUcMrJClNVFpzVvOpb1lCbhjwAV465Hy+NUSbbUiRxdzNQtLtgZzOV
 Zw7jxUCs4UUZLQTCuBpFgb15bBxYZ/BL9MbzxPxvfUQIPbnzQMcqtpUs21CMK2PdfCh5c4gS
 sDci6D5/ZIBw94UQWmGpM/O1ilGXde2ZzzGYl64glmccD8e87OnEgKnH3FbnJnT4iJchtSvx
 yJNi1+t0+qDti4m88+/9IuPqCKb6Stl+s2dnLtJNrjXBGJtsQG/sRpqsJz5x1/2nPJSRMsx9
 5YfqbdrJSOFXDzZ8/r82HgQEtUvlSXNaXCa95ez0UkOG7+bDm2b3s0XahBQeLVCH0mw3RAQg
 r7xDAYKIrAwfHHmMTnBQDPJwVqxJjVNr7yBic4yfzVWGCGNE4DnOW0vcIeoyhy9vnIa3w1uZ
 3iyY2Nsd7JxfKu1PRhCGwXzRw5TlfEsoRI7V9A8isUCoqE2Dzh3FvYHVeX4Us+bRL/oqareJ
 CIFqgYMyvHj7Q06kTKmauOe4Nf0l0qEkIuIzfoLJ3qr5UyXc2hLtWyT9Ir+lYlX9efqh7mOY
 qIws/H2t
In-Reply-To: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 4cu54ny1zo9a9srxqxj1kozpw5ouekzr
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9F76E1C0016
X-HE-Tag: 1797517293-402415
X-HE-Meta: U2FsdGVkX19CgPQHpLej0VALxEa8Lhfip3xKRFaHSDbJC59EoYdRvS/ynU1Kx7dwht9kpWGqxfAYFR4OU8Tw+U4k8seVKgbQYvXXuzdrCQHGJLSmIzK/50QI4RlxsNuqgAlbeLfl5SnNxLbzt1aYUBhncuknvQKX/f1w3+1U0SAd5RgfKfyFfvjqfK6sqSU5o5y3oRP3xDwOEq2n51ls5W/th6e8mOqC8pDEaqMgyuapYfv0cr0RzHwEx/da6ZBFZ0GuKHWtjIaPI1n6wtijY9CQst/+jbbofXgIPKdXDy4T6i63ZnkWOpsUU643NJqKiM4tUhdrSrNulbs6TyD2hQ21ULExDoMBkurOeDbnHi0YhtTYrDXUqJz8+eXQgn5ZUkW+OqmjRTqkWAqqb5D+oah4E3A/WbCHESPFWQrQ2/JCo3tQ5YyITH7GNtOquMmf2kAO3YCAyv1vFcVgaN+RoHTv5MoWxvPQPt2oAjEUxRqLwBAgpiVrvq0qufnk+/7a1yBmfQxZeROCUZPClGydyR/Y9YgUyJ3lrP1Uha/9Zek9S0pYi7EngS/VyL3sld50QBYJdio1BHCLUhnf7bNHbJHjceX6SwMr3VE4E/TErMh7CsZC1iEInPCyz6u3XBPEOVX32pcH3e80+IPiC2eVU+k01LiJ+NTpo5CPKOIFb8Cdc1Gm08DjDiJoiooMunDIbUlsCgLmfWxyD9mpu82AoW4hLWzwfkZfNxHSorKBV0sVM1S461FYsu9M0a87AhJu66PVI7MUN8RhsaEbTG6PDQWYTKFvzAzFB9Nx0gBXKn2wFs+OGvumloO5vNApPpDV+/AZ9c6ZeD4ofUqKwHrDiI8E9Fi9Var7amB5tj/BEc1cjNG4tTgsnz2IDKaf4Y8hsZhUS37vU7dsoDBojoEhbd2T6SP03ZaxotGWfpu1NJUDXgFqqq6UxYBbimUEmTltW3x6DUKlUU7criT53wd
 Dz8VmafH
 F9wEypqnYXAI2juBU4RkYyPZGsbVBirdSp/EZgZA7cuwQh/Mq82Tc3yS05a3CWoAzFKv2HwtD4XpjfIl3oTUQJVOs1DSwVwkxD0934A0rN5QzY15KbMUPmaQt7TyXGcqa55P3dPlzHugYQMs9latk1vPDeCNflZrLCdn0oOr/JLdAtueUF/6LEKmA5S9JZn6FkS4oEMiK0jC48YL8eGqZjBGDZQ1RsciivVCh7kTzGETaEBaQFNloCLvQdQqtjB7nLIjjhcl6Gm2SP/SFZGXw0uIIbpSbvgYXqw5kiIFosmPPr0+/Y7zlX4kst8zLMwBdQf3/y7ZnZ9XBA9AOInNYMGLuL/DubnLWiHdFHdGxxKDrm3NKmSgYofEmfLizZrrQkWd7rZ5P7baT9Di9pDJ8aj8KYASNb5nwMN2Tq0hshI5ffds8Imr2Mu/WUXCHfZgXbUq6zAuAHoNu8Pwh9riGc2gZ7UIY8YOS+6/lQ6Q6IRseKhI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Series layout> =============
> 
>  1.   Preparation, no functional change: should_skip_vma() takes the
>       VMA and the walk, so that the new walk can call it directly.
> 
>  2.   Walk each mm under per-VMA locks instead of mmap_lock.
> 
>  3.   Keep the PTE lock across a handoff at the PTE level, instead of
>       dropping and retaking it for each VMA in the table.
> 

There is a lot of hand-crafted VMA lookup+walking code in there that makes me a
bit uneasy.

Does it really make sense that vmscan.c implements all that itself?

I mean walk_trylock_next_vma, walk_mm_per_vma and get_next_vma_rcu.

From a quick glimpse this is open-coding too much in vmscan.c

VMA (lock) maintainers, please have a look if/how it should be done cleanly.


Last but not least, it was raised in the past that we don't want to make MGLRU
ever more special. What's the plan here?

-- 
Cheers,

David

