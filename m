Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD424606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 16:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FclDcww2
Received: by kanga.kvack.org (Postfix)
	id E64D56B05B1; Sat, 12 Dec 2026 11:32:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DEF376B05B2; Sat, 12 Dec 2026 11:32:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CB6BF6B05B3; Sat, 12 Dec 2026 11:32:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A3C706B05B1
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:32:15 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id BD9ABA0D76
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:32:14 +0000 (UTC)
X-FDA: 85535873388.25.7F31B27
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id F05B1180015
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:32:12 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FclDcww2;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797093133;
	b=qMcXQ5qya5RPd30AEq2NHPQb/U29cm0PR6x4wcrUpWGM7iHo10N0jH5nWNQ9Ls2fkbUHVV
	RN1OO/QG4xIY4VegvidehB2RrUBqpDnHwrwWB7F0AZ+Jb0Tqy4mU0ho5yXbjv7Yxk13tWy
	kpXpoWWj5wY8D19+FwZps/SAJOpwAj4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797093133;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=l4qMhd39vgSuKLhytLmDO9jIXMTkxxRHui975KhBvpY=;
	b=v4NQaPxyk21SN7DUGNDQeH4fTqGnGbo+MalTZWL2/L1f9ppMN6bq7hYswtjDJi27XW7bOO
	oRdnk2bvSLhZskiOdSX9Xyc6cPHxWvnDZo3KMN3rydKPeZZlS4nUjKnL5/VXh/peU6lf/M
	bGTQvdpMvf7aOI39MXMjD2QZEm1QJCM=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FclDcww2;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1B14C44F2E;
	Sat, 12 Dec 2026 16:32:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A9D31F00936;
	Sat, 12 Dec 2026 16:32:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797093132;
	bh=l4qMhd39vgSuKLhytLmDO9jIXMTkxxRHui975KhBvpY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FclDcww2HvrNmJ5ZBvMh7Tl8uibNhYGUIJ6pzA/iR9vufGalUwG9a+Zdee1IJvZOs
	 /vyVOdjeCkCaa7WoS/YwnyEYy2RofG/+xvsX3Nu0nAGa8HKtToJc9BZVBxLLav9tK7
	 P26muHhf7sT29HB/7P55HZUmpADjaPq2fLFGc7T+nWPWRkzy/Ylu4ctG9MRG2LH6SO
	 CcRtIxqhe4P2ZUCPu0dMud/yxqA+zB2lN8xevOLx120JIuX1MDzhaCLTMQ0buej65l
	 p9W85T+vSE0CHKlnvlJtLHBY6D2AUBEnsDPVcrC2AMcHHvjAYJ6N8ZSN+dASq9S5bQ
	 VpoxncGjts+rA==
Message-ID: <117514fe-739b-41a8-8a51-8a6725bd6169@kernel.org>
Date: Sat, 12 Dec 2026 17:32:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] mm: Skip zeroing user folios under init_on_free=1
To: =?UTF-8?Q?Pierre-Cl=C3=A9ment_Tosi?= <ptosi@google.com>,
 Zi Yan <ziy@nvidia.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Alexander Potapenko <glider@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Barry Song <baohua@kernel.org>,
 Geert Uytterhoeven <geert+renesas@glider.be>, Hugh Dickins
 <hughd@google.com>, Kees Cook <kees@kernel.org>,
 Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Matthew Wilcox <willy@infradead.org>, "Michael S. Tsirkin" <mst@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>,
 Samridh <samridh@modal.com>, Usama Arif <usama.arif@linux.dev>,
 Vlastimil Babka <vbabka@kernel.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261211-mm-dedupe-init-on-free-v1-0-5cbb12ae5325@google.com>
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
In-Reply-To: <20261211-mm-dedupe-init-on-free-v1-0-5cbb12ae5325@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: y3e54fb56xtga5mambg5e339jnkrjd4y
X-Rspam-User:
X-Rspamd-Queue-Id: F05B1180015
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797093132-955896
X-HE-Meta: U2FsdGVkX197+XIl4Q1PsG9yKt/wGEHWaELI8DHk73kRSFUvHijUPtVmJgEa7YIWitXF0uAD4kO+EYMC7WhM8sb0CUXYRdU3Htp5Lj+1gwDLfybx/SgJU8qJ77jVIHkGlSMI0LU2/grvngGSZUMuTkp2pzeZuQhz1T6vzei4WaLPTGBGcVHIN6qfRl1+XMwslVfesnKqZLeeGbqWw7paKlPzO1A2chpaXdvmctAbAyJ0mAxYo/B7baNDgk/hnxnmZsqe0i0rdxYrIkfmbc932p+BGHMaQQ5hylkmKTCYNXEJL3h3YLbJ82OA9xH7jKXfTPmGc/nkNty2xXEj43nShK3iKzxAEpM14PdKr5ykHt8sXhhyJmriQp1EqtqoR51uvKmlgasNtxszLvNLPl63ILrPIXm6b0yxFwlelv6KRqFWRT/gxerUDH1rjiR/W5tfHQQkA/NZqlmol9y1WTgVaXG0Haei0Xr7KF84riil+Y0h9ttHbPa29y3rqlYz8gACZ6qdPJFggqf6h0Xf3Jb15F8IUIiAEybr5v6eUeEVMYDe4vs0f1XTy4HAeM4HiGvTJqeQcSzYy4H9duqc+C8We+mlQ/OQPGCsRTk7HRJQxKpvQCEAzs+dBGYHKLIwdFQfQ/Dr/10PWwcu5MXPitg4qeYXVt0OlUl2atD/SSMJ7T3UVCTvwrfwKpte4OOUpE9zcHmPPQsT5GjEDuwk3VhfAxsg3SoReAvoWxQrLWZjisc9MNc67oBKQjeXE9oj51nPVbnnwrhiRH+b6gOoZJ8rlY33Z3/o/vWwndSZwig8gHzUgLu0OJm0UmiERR2H/09vn1qco+a9cNOsx2ix1O2aB2tsQQfaS2reRuFYbhJWNUd46vH8eUCT1wLHLgdPa/+QBvs3IFeKb0nF8PKS97SEUSkQA3/VPkelu0y6HucslxC2bfGuVMN5z8v3+1rfe0hfgxxsAT2SiLGDURsvsVI
 Ss8EikEC
 qj2s2bRGr1jgzNqZqbrm0sAL86a/vkndOx/stJ0FEeDvgMwmM6kK+krK1ngDKfAkKugiZnvHHzpDN8IlkaPKI+aOzwdPTqKZZ9pOYnE+Is0ojyeh/5gOD+s9TXgQsoHqrInuGpgPmKSEIjVOIkT9xtHtyaNpBy9SioyfleW/r4Xu40gv2dovRhst8ITGG/bBhjf2zUkOhSP4KrcRbQRDH4Ig0DRgSXH5/M2x8W4/WIZ3p68f+6m/vCkrKbTnYT1OfVyRsZz4DF2mKvVlrB2RGkxicwZu48XmoB/Xo8FfuoMJowuBO6S3iAX7tYkOe8Ap7rcNZINw95frdUzdkezTUrAV+qaPMKz/eRUrseo8W8ylC9HelIEtM00DB0aZfpSJGUM1ShsJFsIB3DYGwgpB1En83I5GqFcUaOFQ2GfeqeSVY49apO7oq9Z+0bbAB83GTN6prURgiKymbQIzF9J6MmYokGOsaIjWEDKuCmgtiteWSyy9Y3w/31WU5detjXkB33/tyE4y0mj9VKKLr/yYZu70ChBGoopgCIgiFfmk0s47wxX+K70vNNqBkkY6WMQxRqyFUh+J2MHD2CDWSehvTZWaNdtK2pGFbig1KU6guYA/WVB0QFgs7sTmITrRKc/2OB9anUBSeUMhuC0lFrcy9qEpfUMM+pP1/2zNJwl4xTW5Y2vI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 20:38, Pierre-Clément Tosi wrote:
> (Based on mm-core/for-next @ commit 5c05274b2f45)
> 
> This series removes the unnecessary zeroing of multi-page allocations
> (and on some architectures order-0 ones) under init_on_free=1.
> 
> As a motivation, running on Google Pixels with Tensor G3 through G6,
> booted with init_on_alloc=0 init_on_free=1, and following

Why would you do that and why should we care about optimizing this?

-- 
Cheers,

David

