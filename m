Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6E4B606A68A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 12:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tx17+zVm
Received: by kanga.kvack.org (Postfix)
	id 680056B05C9; Tue,  1 Dec 2026 07:06:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 630D26B05CA; Tue,  1 Dec 2026 07:06:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4F98D6B05CB; Tue,  1 Dec 2026 07:06:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 282176B05C9
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:06:35 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B542CA0EA2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:06:34 +0000 (UTC)
X-FDA: 85495287108.20.DE76250
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id D0DAAC0005
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:06:32 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Tx17+zVm;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796126793;
	b=ULYrqOu7j++8axUSGTybFdi7ol+MKKwn5n6BqB/ORdO/FMDOpI+wspewewHsUvAipT1Myk
	2a2vmJGv14RFCCFdJPqJ56+H2MHBpRBwjuew9BJLdJTFx4mzTp2gwrYbkIueCpdxlb2fu7
	7ZvrF7EeI0nLP3My8NBUblbzvP79qNs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796126793;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=w7EZqfvOIybuJHoQzE+wUhag/yOuKlU8FaNhmE/dxuU=;
	b=x5uQ5ta0REqczEwgRNeLCa7tQ9iWaKPyZ/HVrw3oAoe7YlyRgqi7ZKxrqZuG+BhA/UhW5z
	hptpKL1taMm9jwJsPHsziBVhs6ZhWueH9zs0MBZ0M+JOrRV8voSa+BuOhC2mSH+fjupJDu
	BuATa9mFvDOwqFkNHjPjDaPK81LlHZc=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Tx17+zVm;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ECD6345368;
	Tue,  1 Dec 2026 12:06:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 255F71F00899;
	Tue,  1 Dec 2026 12:06:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126791;
	bh=w7EZqfvOIybuJHoQzE+wUhag/yOuKlU8FaNhmE/dxuU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Tx17+zVmT12VmZQzAz2qYGJerX2Q/IsjWzKxZ+dkfHt/LHh/Pq7a7CnZ+dfz6NS9f
	 KEDjxuLEixLMpMmhRXiFiJTizt+1HePQxDu5bby5qnfk+4ngbck94Zgd1k1ABtnn/Z
	 qAYG3EGoksqEplwB3K93WS7Cx70qdpoimTWCb+gZdIBVyUY7ULAL+gqRSnkVlsS5jA
	 ArVzdC2H422h1fX53LQI8Umh78erbwYGzLReJUE0WDhERFLIRy44ZNo4Jm0tM7TIwJ
	 KpnV3IhDmbinPrIZSA0V40oZcPGeKSoGtePS9/WJ7qqXYUOA+ZOklnKof9q8jbhiwk
	 7UKHMmd51Y2kQ==
Message-ID: <ba298ae0-6c91-492a-a230-6d1e127df419@kernel.org>
Date: Tue, 1 Dec 2026 13:06:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 16/20] mm/pgtable: optimize pmdp_get() and friends for
 folded pagetable levels
To: Yeoreum Yun <yeoreum.yun@arm.com>, Russell King <linux@armlinux.org.uk>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>,
 Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Tianrui Zhao <zhaotianrui@loongson.cn>, Bibo Mao <maobibo@loongson.cn>,
 Anup Patel <anup@brainfault.org>, Atish Patra <atish.patra@linux.dev>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Dave Hansen <dave.hansen@linux.intel.com>, Andy Lutomirski
 <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Jonas Bonn <jonas@southpole.se>,
 Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
 Stafford Horne <shorne@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 loongarch@lists.linux.dev, linux-mips@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org,
 kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org,
 linux-openrisc@vger.kernel.org
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
 <20261130-dummy_ptxp3-v3-16-456081a8ed0e@arm.com>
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
In-Reply-To: <20261130-dummy_ptxp3-v3-16-456081a8ed0e@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D0DAAC0005
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: ziygkz7ng1yo1wxfhb14zidu161gu5pz
X-HE-Tag: 1796126792-397387
X-HE-Meta: U2FsdGVkX196JJpy4XTSgRqkaQSwJhf5LrKNI2R95DnbWZ2nI9JuKeMYCVYjXZKEPJTXE2103FOTlslHlzdpC4OxWiKh2PZRE5DiEPV//yvZVD+bmUugZWBI5h+TNTAhrmD6EB9frAtG+36Vi5rtscahkE5OHZZmjIeAQwKLSU/8d9rs9jLWJZUtGgWMtjL/A4+qSLSSVCH4D8z1gtnay/XUnG/tdnIwl6Ud8GJ192RTJgFFNHEo5K2IIM9BznkGwHsxVElyxB/3PHdr19cxoqfLHsYXLJ8ZO/MRoc8P+bIZ8c1I/edVGseftpNQ5Zr8Stn/zkfp7XVG1pCM1d7J3WmMWMZxtmW3PXEsl81fnDWkbqccFOhibHPMmYu+KZbJS0B9gMY0ruazbcJeheFYYnyDuqzvPwXjgJWq7VgjWh5qGp29QKuaUNjR0tBQZs7564YU+0+Bj9EkHQ29ywBJHmYKtA47cfSHW6/W0HQ2dNiKDbjc+yDZBYJ5ij7bXY1zg+9jw78XjACqmqymBCIpUgNZ7R8EMOC+ScafbfoZYCOGiqU0GsCQCv2Elj2czYy+BdWJ3iGZGumzBC2qG4MJsK2wnl6EVyrcifxE544xKzNI7GoZSpfiUU7dEuRu3iqOYOnRRRpbZekzEBF12kLoJZ4eL5Ielg3B5CFqCo2WRl0jB44r8fbqL86yDv8ruS//9ohl3i+2yyKtWSus5WCNFU4/JfAJJeVGlvdkzkC0c8lmLTluRqZTIJPCqLKnxSIv9ZIp20liAHJr+fvWjjUZYmFDMbQKPkBTXBg0rxQRr/1AFPQKu+Ry7NhnhKMNhGY1GX/OmNYctMQstuCO8YsLI+LebDZFM2t9ZXYHxnM1fl4UvjZU3t+RZufYg7w2r9J6gGkwRU46LTHeBt8r5HsfwE2qHSsh5jnZ4YFdedea3yJwc4rPirH2eNIkt+tQ4kTgwS9qh5Mw1JKwrYBNsfP
 yFMWto2j
 T6APkc8cpbRyilE7+7Jfz707jC/+i7rUKurP79Ug0dq5lQ6P4juX1rnXpdlRdfzlwQ3fJn7ZZv03x0A36BTvyrxUVirmL5B7JgQSTD1adYvx90SZSk+UMFfLbBVomo4eUuW2dWEaGnI8hwb4BmhhD6OtjJ2SH+arpHTIlLeWZCTSfeeY1XNc8DcuEZumY4bWvJRBNEQEqpOX3mmLaVUY5JSG0fZchoCJcI1yIRopzPn6HrqwsO2f7KlyfaRgrsdMbHKvgTYLvv4yu3k4oOyJimIUKuwu5qny5ysUTMxqLNzP4iH2awTb2XdkMae7B09T5YWKTRdlIxvBVcvPx4BBKXwg++4Y0Zz4T1YvDIP9KQgc5Zn+XZ4LDK3rz1AXnoKIp7KCv0lIHH+L58VcIVTvsL/r8VMGx69rhEeWVWVQEckCoMUmwxGLlg2rmE0USf9ndfm3Xanh9HT3zAZmUtNarUlBCHWOquHblem5Q8hDDkjSisW1UvccV45gkf5nhMVdtp3wxqZLA/HH9fn81RNcgSXOldfrXArpfz2NCTMXUo5Wfhr7lcXJg519OPzsrOG88LVpe+JJgK99rJN3h7jPQVoQB0Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 18:18, Yeoreum Yun wrote:
> From: "David Hildenbrand (Arm)" <david@kernel.org>
> 
> Using pmdp_get() and friends in common code on a kernel config with
> folded page tables is suboptimal: they default to a READ_ONCE(), forcing
> the compiler to actually read that value even though it will not actually
> be used afterwards.
> 
> This was recently reported by Christophe Leroy [1] and block conversion
> of more common code to pmdp_get() and friends.
> 
> (using pgdp_get() as one example)
> 
> Most of the code ignores the result from pgdp_get() on configs with
> folded page tables entirely, as it's hardcoded:
> 
>         pgd_present()==1 && pgd_leaf()==false
> 
> Common code will just treat it as a "this is a page table" and call
> p4d_offset() or p4d_offset_lockless() for the next lower level, where
> the obtained pgdp_get() result is ignored entirely.
> 
> So, return a dummy value and avoid any memory reads.
> 
> There is a catch, though:
> 
> 1) If code calls pgd_val() and somehow relies on the data, it would now
>    see dummy values. The code really must be aware of folded page table
>    levels. Fortunately, code usually ignores pgd_val() completely for
>    page tables (with ptdump being one exception when calculating
>    effective permissions). it's checked + fixed the x86 ptdump mechanism.
> 
> 2) If code passes the pgd_t to a function that would work on the result,
>    it would now see dummy values. The only concern is really passing
>    the pgd_t on the stack as a pointer to p4d_offset(). Most code that
>    would do that, should actually use p4d_offset_lockless(), which
>    handles this properly. it's checked + fixed problematic instances.
> 
> 3) Calling set_pgd() / pgd_page() / pgd_page_vaddr() with a pgd_t obtained through
>    pgdp_get(). There was once such case in riscv code with set_pgd(), which
>    is fixed.
> 
> As an example, this is the generated code for perf_get_page_size() with
> PGTABLE_LEVELS=3 on arm64:
> 
> Before:
> 00000000000052a0 <perf_get_page_size>:
>     ...
>     52dc: d53b4234      mrs     x20, DAIF
>     52e0: d50343df      msr     DAIFSet, #0x3
>     ...
>     52fc: d35e9a69      ubfx    x9, x19, #30, #9        /* pud_offset_lockless() */
>     5300: f9403508      ldr     x8, [x8, #0x68]
>     5304: f869790a      ldr     x10, [x8, x9, lsl #3]   /* pudp_get() */
>     5308: f90007ea      str     x10, [sp, #0x8]
>     530c: f8697908      ldr     x8, [x8, x9, lsl #3]    /* pudp_get() */
>     ...
>     5360: 90000009      adrp    x9, 0x5000 <perf_prepare_sample+0x548>
>     5364: 92746908      and     x8, x8, #0x7ffffff000
>     5368: d3557675      ubfx    x21, x19, #21, #9       /* pmd_offset_lockless() */
>     ...
>     5394: f8757ac8      ldr     x8, [x22, x21, lsl #3]  /* pmdp_get() */
> 
> After:
> 0000000000052a0 <perf_get_page_size>:
>     ...
>     52dc: d53b4234      mrs     x20, DAIF
>     52e0: d50343df      msr     DAIFSet, #0x3
>     ...                                                 /* no pud_offset_lockless() and pudp_get() */
>     5318: 90000009      adrp    x9, 0x5000 <perf_prepare_sample+0x548>
>     531c: 92746908      and     x8, x8, #0x7ffffff000
>     5320: d3557675      ubfx    x21, x19, #21, #9       /* pmd_offset_lockless() */
>     ...
>     5334: f8757ac8      ldr     x8, [x22, x21, lsl #3]  /* pmdp_get() */
> 
> [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
> 
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  include/asm-generic/pgtable-nop4d.h | 8 ++++++++
>  include/asm-generic/pgtable-nopmd.h | 8 ++++++++
>  include/asm-generic/pgtable-nopud.h | 8 ++++++++
>  3 files changed, 24 insertions(+)
> 
> diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
> index 019c3f074b771..acd62ee233536 100644
> --- a/include/asm-generic/pgtable-nop4d.h
> +++ b/include/asm-generic/pgtable-nop4d.h
> @@ -34,6 +34,14 @@ static inline bool pgd_leaf(pgd_t pgd)		{ return false; }
>   */
>  #define set_pgd(pgdptr, pgdval)	set_p4d((p4d_t *)(pgdptr), (p4d_t) { pgdval })
>  
> +static inline pgd_t pgdp_get(pgd_t *pgdp)

I think we should pass const pointers now for all 3 variants.

-- 
Cheers,

David

