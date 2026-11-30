Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 84753606A330
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 10:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OivR3G0f
Received: by kanga.kvack.org (Postfix)
	id 9DF796B05B1; Mon, 30 Nov 2026 05:40:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B70F6B05B3; Mon, 30 Nov 2026 05:40:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 87E1D6B05B4; Mon, 30 Nov 2026 05:40:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 0EEEF6B05B1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 05:40:40 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 45845C0A22
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:40:39 +0000 (UTC)
X-FDA: 85491441798.27.8D91D77
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 511F7C0007
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:40:37 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OivR3G0f;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796035237;
	b=rfqMQYx4ejqxEnXQWUyFS8ZFbi2XAKTDZpeJWwxhal/bdLj7ZmtcBowrf4gzyK2qSBaS/Y
	PCKTd+hkCiEBpxxOJO4g0P2bSlF+pB0A+cJ23MCMLDkK+ipc1sGeXx8uadWTtadnQ64A5j
	a0Ux9hKuknnYs83HHWAU+JJXTBxBJ6M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796035237;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7VMDcWWkadFTdAjJNk9V/dzAnWuuMVOxqNyOHVR1jDc=;
	b=Qtg3lMJD9dSDMoQ5wBnR7j/nXAiwRuUNN33zTU0/GL39UxWwqTJK4J0Sy2SnCnMCj+RGQG
	I7WgWcm5SexvNEViMUIoja8cTLFWN4KpK0H7ayU6LpQxVOoTk2FEwBSwFKqAUBarNCCzkm
	UzrPT//matDLJiOeuXBZdSo/xkoGt/w=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OivR3G0f;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CC5D461F0C;
	Mon, 30 Nov 2026 10:40:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F8C21F00897;
	Mon, 30 Nov 2026 10:40:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796035236;
	bh=7VMDcWWkadFTdAjJNk9V/dzAnWuuMVOxqNyOHVR1jDc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=OivR3G0f/msPPi3e0Ho8siXaxNPCiAiOweIRi2ypxyK8E4gGrALWC7XSZh5RQjheT
	 dz6K6Q225w2fo+RmCPCRUp88EllKiTlG5nkGUKD8fruNOzvDCSk32VfWrKxer6ekyr
	 H9NzdicIMFyjcAKS5YfN3W+Vka5wjcJGDpYEOWt82uQtA6zORzGc4s6S2yLd6u8/yg
	 RMzMMCKPi+YUaRbvgnHuYBbXXiMh/GuDd5BJ2bObE93zhMz2XRLYZHswwxj9brscRz
	 R8bCWFSkmh2ZLocUIXcdmmBiwXAHiDsavMxVQMjLADCTr7u+/qkY30mtGjUDUChURI
	 MOONlgBz0geTg==
Message-ID: <f61256de-7b63-4de4-bfb7-19308753d4a4@kernel.org>
Date: Mon, 30 Nov 2026 11:40:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v2 07/21] mm/pgtable: define
 (pgd|p4d|pud)_offset_lockless() for folded page tables
To: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: Russell King <linux@armlinux.org.uk>, Huacai Chen
 <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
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
 Stafford Horne <shorne@gmail.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, loongarch@lists.linux.dev,
 linux-mips@vger.kernel.org, linux-arch@vger.kernel.org, linux-mm@kvack.org,
 kvm@vger.kernel.org, kvm-riscv@lists.infradead.org,
 linux-riscv@lists.infradead.org, linux-openrisc@vger.kernel.org
References: <20261102-dummy_ptxp3-v2-0-78840b2ec73c@arm.com>
 <20261102-dummy_ptxp3-v2-7-78840b2ec73c@arm.com>
 <02ddd9ae-a391-4dea-8cee-a66118bbb0a8@kernel.org>
 <aw1AzFgKKoBU6X2u@e129823.arm.com>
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
In-Reply-To: <aw1AzFgKKoBU6X2u@e129823.arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Stat-Signature: i7tazfurt3fyqo6xz1drncpwhkpsq4j6
X-Rspamd-Queue-Id: 511F7C0007
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796035237-775841
X-HE-Meta: U2FsdGVkX1/uVGkei0rDSlYujPSOnS04f5Y7IZ/vPBxLVikG5db+FJCREolgjkKoNo2T9wS+I3W+vUDcesfcOA3i4H7CUIGfmYdw663Hnx0lawoiwuD75mQBQ+ZQMDaAhJjMz0z6Av02cns9TnryKDoDsay3c+xFecpyTCzFv5ZUzbZKPTgSNoMJ7IRhzXN6vTPmFTN94jslDwiDrN5PrHvNAbk8EfMfia/UTwXj5SvTmIkcBZQS9AMVGJ4mR2IacHOSsUynDAH9Z0B6OC93sO3d53B8qr3DV1hXyjlQq3SCKxGnhgAJhr2IaPBFCkZIbLu03eMOCvHABakNOyEtG8tCMcxv41q0CJUkIzoqw8XDsXL2EFMk5DEJa/Ww0t/2kZcz4Qsy/kfLwXfYXGNMDZXsb0GKC9hf0i99D7Wny7Fw+D77ExgzaFvW7GcJo8ik00RyHSjb3Mp3MRo/WMTinauKwFuRd552DyJX3/eIGoIbVvxe/sNy6PwexLtqxiYoX9neI1ReokVHU3bE+ksJAYmdVg7FYc/bO2XQiAIC/m9tngyohFMemI/ygdOP/jpsa3vecLdvc3g2HKjwZ8vlbtHoJ6XhD8KxTtgDbJ+4PAO0EFJydnaimtnN9Wa5P4qY9QtvWSLzjRJi+7pfX+wqO+pe7/P6FpbT91X466vW5mHNFle7tocYguJKbYMODUzRU1YZZ1MPHcKBOfTZ8mZ11DUxuxtKMXBDHxCVsIZtUkpyBvtfgC8j9BX0CXJXsWLO3qtP777+YQdyPID/by8Mps9cHh7h9D+o8RCxbKIfHqvS4tpO3i73f6ew7TB1ydvXprhhOa96A0iGUF6hbuLb4xuz3IgMKU8yFtTvXyd7T03aMsh253Lb3JW85EJFuQawGozLc9h90M5ISv06SDLjpuzb/fUPtnDQT4ziN29pJgr+DElof3PWXpPR+QXekif0i0tWwd05ofyrGRxA1hS
 1ztNkoXK
 t2pfw7W+sWpHkZevfNQjB47diz/K+7aMNd3SbU3/WGMSsMskJAz4IxgHlvwhbdYVhp5Lqm6ACjCacEnAHZowExtxP/gCK/PB/OrlLXU/LE2maa2R+Nl8foOU/JL4r/C2imlGcSbsQvDGKLbdw05PwelnMAHxKUzQgzFBxn4rn4+og6pTiuFOOa+c9QN+IXdpPK7OIvpQyCIUdXezE+UdfoJY9wg0v8MnTcwTC3+MSHOkk8LBWleij4mDgX4A+qOw96PmaJVg+JzoQXGiElyGQY3jl/QqgzJgLXM2DDShOOJhgrhOukSTuGAXTSMbeLulEIk1foJgt2wjqbhvBxUEZ/l4LeHGOYfe2OP/+PDikb1b04DjHiOLvUxjdu0vlnCLgaF2/KAWofEBpKAfJIIkY3cbcEavOE9T81QBqEx0Gixem3/47syJmrvyyyvFGmvvK0xxwJPT7ZEkJZylxIsJQTagO4q3JE41YS3YLc+AF/RzftpRMYAw+TLmuRcVFjfgi7rmD5OwAx/CasklRFhGew9VAirqt6s1tT9Wn9C5wgo77mU0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 10:24, Yeoreum Yun wrote:
> Hi David,
> 
>> On 11/2/26 12:21, Yeoreum Yun wrote:
>>> From: "David Hildenbrand (Arm)" <david@kernel.org>
>>>
>>> The default helpers fallback to pud_offset(), passing a pointer to the
>>> stack value.
>>>
>>> Let's provide variants that do exactly what (pgd|p4d|pud)_offset() do,
>>> but ignore the passed pgd_t/p4d_t/pud_t, consequently not working on a
>>> pointer to the stack value like the default handlers would.
>>>
>>> With this patch, Drop the arm64 custom variant that did that. As it documents:
>>>
>>> 	Note: reusing the original pointer means that it may be
>>> 	dereferenced the same (live) page-table entry multiple times.
>>> 	This is safe because it is still only loaded once in the
>>> 	context of each level and the CPU guarantees same-address
>>> 	read-after-read ordering.
>>>
>>> Do not document this, as the double read will be removed in the next patch.
>>>
>>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>>> ---
>>>  arch/arm64/include/asm/pgtable.h    | 23 -----------------------
>>>  include/asm-generic/pgtable-nop4d.h |  7 +++++++
>>>  include/asm-generic/pgtable-nopmd.h |  7 +++++++
>>>  include/asm-generic/pgtable-nopud.h |  7 +++++++
>>>  4 files changed, 21 insertions(+), 23 deletions(-)
>>>
>>> diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
>>> index 763c5a411d64e..b391f325670f8 100644
>>> --- a/arch/arm64/include/asm/pgtable.h
>>> +++ b/arch/arm64/include/asm/pgtable.h
>>> @@ -1141,29 +1141,6 @@ static inline bool pgtable_l5_enabled(void) { return false; }
>>>  #define p4d_clear_fixmap()
>>>  
>>>  #define p4d_offset_kimg(dir,addr)	((p4d_t *)dir)
>>> -
>>> -static inline
>>> -p4d_t *p4d_offset_lockless_folded(pgd_t *pgdp, pgd_t pgd, unsigned long addr)
>>> -{
>>> -	/*
>>> -	 * With runtime folding of the pud, pud_offset_lockless() passes
>>> -	 * the 'pgd_t *' we return here to p4d_to_folded_pud(), which
>>> -	 * will offset the pointer assuming that it points into
>>> -	 * a page-table page. However, the fast GUP path passes us a
>>> -	 * pgd_t allocated on the stack and so we must use the original
>>> -	 * pointer in 'pgdp' to construct the p4d pointer instead of
>>> -	 * using the generic p4d_offset_lockless() implementation.
>>> -	 *
>>> -	 * Note: reusing the original pointer means that we may
>>> -	 * dereference the same (live) page-table entry multiple times.
>>> -	 * This is safe because it is still only loaded once in the
>>> -	 * context of each level and the CPU guarantees same-address
>>> -	 * read-after-read ordering.
>>> -	 */
>>> -	return p4d_offset(pgdp, addr);
>>> -}
>>> -#define p4d_offset_lockless p4d_offset_lockless_folded
>>> -
>>>  #endif  /* CONFIG_PGTABLE_LEVELS > 4 */
>>>  
>>>  #define pgd_set_fixmap(addr)	((pgd_t *)set_fixmap_offset(FIX_PGD, addr))
>>> diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
>>> index c6a5a43899b50..019c3f074b771 100644
>>> --- a/include/asm-generic/pgtable-nop4d.h
>>> +++ b/include/asm-generic/pgtable-nop4d.h
>>> @@ -39,6 +39,13 @@ static inline p4d_t *p4d_offset(pgd_t *pgd, unsigned long address)
>>>  	return (p4d_t *)pgd;
>>>  }
>>>  
>>> +static inline p4d_t *p4d_offset_lockless(pgd_t *pgdp, pgd_t pgd,
>>> +		unsigned long address)
>>> +{
>>> +	return (p4d_t *)pgdp;
>>> +}
>>> +#define p4d_offset_lockless p4d_offset_lockless
>>> +
>>>  #define p4d_val(x)				(pgd_val((x).pgd))
>>>  #define __p4d(x)				((p4d_t) { __pgd(x) })
>>>  
>>> diff --git a/include/asm-generic/pgtable-nopmd.h b/include/asm-generic/pgtable-nopmd.h
>>> index 4e5aaf253b6a5..1dd5b165234be 100644
>>> --- a/include/asm-generic/pgtable-nopmd.h
>>> +++ b/include/asm-generic/pgtable-nopmd.h
>>> @@ -49,6 +49,13 @@ static inline pmd_t * pmd_offset(pud_t * pud, unsigned long address)
>>>  }
>>>  #define pmd_offset pmd_offset
>>>  
>>> +static inline pmd_t *pmd_offset_lockless(pud_t *pudp, pud_t pud,
>>> +		unsigned long address)
>>> +{
>>> +	return (pmd_t *)pudp;
>>> +}
>>> +#define pmd_offset_lockless pmd_offset_lockless
>>> +
>>>  #define pmd_val(x)				(pud_val((x).pud))
>>>  #define __pmd(x)				((pmd_t) { __pud(x) } )
>>>  
>>> diff --git a/include/asm-generic/pgtable-nopud.h b/include/asm-generic/pgtable-nopud.h
>>> index 6c9bca78047c4..5a2b0a81ae197 100644
>>> --- a/include/asm-generic/pgtable-nopud.h
>>> +++ b/include/asm-generic/pgtable-nopud.h
>>> @@ -47,6 +47,13 @@ static inline pud_t *pud_offset(p4d_t *p4d, unsigned long address)
>>>  }
>>>  #define pud_offset pud_offset
>>>  
>>> +static inline pud_t *pud_offset_lockless(p4d_t *p4dp, p4d_t p4d,
>>> +		unsigned long address)
>>> +{
>>> +	return (pud_t *)p4dp;
>>> +}
>>> +#define pud_offset_lockless pud_offset_lockless
>>> +
>>>  #define pud_val(x)				(p4d_val((x).p4d))
>>>  #define __pud(x)				((pud_t) { __p4d(x) })
>>>  
>>>
>>
>> This commit seems to fix a real issue as reported by sashiko.
>>
>> @Levi, can you identify the correct Fixes: tag?
>>
>>
>> "On arm64 with CONFIG_PGTABLE_LEVELS=3 (CONFIG_ARM64_4K_PAGES=y and
>> CONFIG_ARM64_VA_BITS_39=y), gup_fast_pud_range() passes a stack pointer as
>> pudp to gup_fast_pud_leaf(), turning the post-pinning PUD revalidation
>> check into a no-op.
>> arch/arm64/include/asm/pgtable.h defines pud_offset_lockless() only when
>> CONFIG_PGTABLE_LEVELS > 3 and lacks a folded override matching
>> p4d_offset_lockless_folded().  When CONFIG_PGTABLE_LEVELS is 3,
>> pud_offset_lockless(p4dp, p4d, addr) falls back to the generic
>> pud_offset(&(p4d), addr), which under <asm-generic/pgtable-nopud.h>
>> evaluates to (pud_t *)&p4d: the address of the local p4d variable on the
>> stack of gup_fast_pud_range() rather than the live page table entry.
>> CPU0                                  CPU1
>> gup_fast_pud_range()
>>   pudp = pud_offset_lockless(p4dp, p4d, addr)
>>     /* pudp = (pud_t *)&p4d */
>>   pud = pudp_get(pudp)
>>   gup_fast_pud_leaf(pud, pudp, ...)
>>                                       munmap() / mprotect()
>>                                         /* zaps or write-protects
>>                                            live PUD entry */
>>     folio = try_grab_folio_fast(...)
>>     pud_val(orig) != pud_val(pudp_get(pudp))
>>       /* reads stack p4d; always false */
>> When lockless fast GUP on a 1GB PUD leaf mapping (such as a 1GB HugeTLB or
>> DAX PUD page) races with munmap(), mprotect(), COW fork() or
>> __split_huge_pud(), gup_fast_pud_leaf() re-reads the unchanged stack copy
>> instead of the live entry and fails to detect that the PUD changed before
>> try_grab_folio_fast() acquired the pin.  Callers can then retain pins on
>> or write to an unmapped or write-protected 1GB folio, causing memory or
>> data corruption."
> 
> Thanks. I'll add with
> 
>   Fixes: d3f7b1bb2049 ("mm/gup: fix gup_fast with dynamic page table folding")
> 
> where applied pXd_offset_lockless() with stack value in the generic implemenation.

Is this something we want to CC stable and merge early?

-- 
Cheers,

David

