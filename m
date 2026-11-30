Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0CC1606A327
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 11:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OS/AXmAy
Received: by kanga.kvack.org (Postfix)
	id CB4936B05B2; Mon, 30 Nov 2026 06:07:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C8C1B6B05B9; Mon, 30 Nov 2026 06:07:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BA1DE6B05BB; Mon, 30 Nov 2026 06:07:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8832C6B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 06:07:38 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2123C1609D2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:07:38 +0000 (UTC)
X-FDA: 85491509796.28.CF37D50
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 5193A20004
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:07:36 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="OS/AXmAy";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796036856;
	b=OpxXrpOfWLBzM4MEgm4BidXBG6y3dg2w0DOzltlET+g5iuuF+EqL5wjTvBhZ/QPVX4nkBf
	+5R0pOy+YtzH/NMUHRJV83w2sKt5z7kgRrLrGL+zWGGvVF3qhwXtLO0zvJguxiwWnQWJUb
	bolCSUFf97DsD8HFWRA0OvyFrfsfGqs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796036856;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jL/mKf53evmhcWysgGGL90KoohLBapVaUwREM44gFDk=;
	b=0PGnGWY1Ot8J5oD+bPhj29/S58hlrJBRQxwz8BJ8oKk8+aEpdBeXU6A9ZZDFxxstrxjxqW
	/AXCZQ/O3V2udxnNaBAQxsqSVFRqrSltq5AiauyfZHPEMmM6Ry9GNJ1gVdt7Cu7tDaXPET
	QyZNqJyjC15V6expMQIjPX8ig1JocD0=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="OS/AXmAy";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 56839407F2;
	Mon, 30 Nov 2026 11:07:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B056C1F00924;
	Mon, 30 Nov 2026 11:07:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036855;
	bh=jL/mKf53evmhcWysgGGL90KoohLBapVaUwREM44gFDk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=OS/AXmAyoi6x8xiYqnA5GoDy/rolWa+/KYKab+xQz3mOnBnmtudtZANIXTQGrWSvg
	 t3RXa/CQO/CBRVwTGiHrahvssjpXigFmzMhw2wWLnkbHlX8nUFJU2VL76Am806NxbF
	 gXcJGBBkI+0vorLPDV5zGvgq4XAifErU+drZrMNdOIL6Orka5auEV8UMxoj7iQJ+Q9
	 +C2WxbDWiF70ENHyhtKh3SQWFvjn+qAeJigenAKg+0yj+P/EfTv8Jli1TtwcQuNcJR
	 jzN2B/vkYuWT6z6fLvnmb4QfwYgHdEqaw2XvkwcND5fTQDkpkm48Ye92QkX9cPIAyz
	 CcbRW0F7kuXtQ==
Message-ID: <5941e418-db7a-4dc8-b154-a7b33a2a0fc6@kernel.org>
Date: Mon, 30 Nov 2026 12:07:17 +0100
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
 <f61256de-7b63-4de4-bfb7-19308753d4a4@kernel.org>
 <aw1Vnpe8pS_KqwxJ@e129823.arm.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <aw1Vnpe8pS_KqwxJ@e129823.arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 3hn5bb7nd55gr4otgg7eca3pjmumba6j
X-Rspamd-Queue-Id: 5193A20004
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796036856-979867
X-HE-Meta: U2FsdGVkX1/NR0+DMQcxwKUOlqYhIJ5FaMXbBa8VA9KI83fj+kGaN3WHuSdKxsHNxODcEEawDVxpJ14T3NOIgyzi8X5MWoaWq5+06kypsqr/gByeKg8ARboDYyDsbCi+ePuJhQGNZbKjGoRHNvaUsHeTEowgIXqCG38c3HKjxEjGM+UCB8HrUbPYsiHBGkoxZsPYnpFSYyaeC2Tz8ADnj+XhCu1qn52T6RUx9JmE9cvlp0mSxjXa5kZrilRGJYItyBdahBgikYIgVUsUXjnIkFuvzt5dnsWJjtd+UdZkru1inqkrgFM9S1Nl9xWUHH1XhpGAYc5DCVmzfZOVhlWjDQpAE43p5Xg2cce8xTb3xnyBle7pJT4p43zFcoMu5R/pn6fQPUEG2THKCdmatl40ZOxqR/ae6JfofDK9HOR88NW+NeHl4KdmDtERJz1bZd3KuSntFPCUrMuN5CLjCLqeI432L9Bg6Yvl8lgfaPV15I5YLGGpS8ltwYn7kOinXF26uwNyd7/5n7Z115SLvHsC6JTJ+CXBmsVw8bmrVsMVGxblydlF7yBgKZI+e8kZa9w5tLi/tSlKBdTrfk1M0qrzg6ST9s3APSLd+Eyk/eZAcuwKZ+hAnEgx2IqWM5pSC4jsM1ywYGwFGy9mQMmNOTADqWupsiDXnZAHW14R9p/cRU0o/73Z0j9zXfsG3fh+L8QF0johAIMplrs0hLO6KGVLZfNQpGisYjpjdB2GAPB0giPemceWdovM/hjFTDTqX4PWaq2V/CUm7szMgjpO6EVPjh2nd5PEof6XiBpUR84tQvz4+AEYwhzDZ65jv3dlbD8bTI1NCQBuMedajKjpNNjMWrG3wLehJROa6WsQi0S8x1bj1AClbnaS6s3PcjHyJ1wVSdwM10DUFdWSDD04smLWEyQJ9ZTsRyCAGMRUAoIPldq+EXQ76N/40T/fSz/3BrVqtMGI/80Y2nXzJgmAs2h
 LFG1HRM7
 GJ9Uyww3nhwTtZhxX2++ccAF6LRq39j3GAtGO9Off8s6iNyPJ+uKgc3re79Gbp1MVxuKXcsEn7P8kHKOKvO5Jzwg8PG2UGsVGCRIOHshpd4diaiNethd38ELFmAUVZQAACqTccYF/QcSnIDipDTgQZ5rx4ZyCcJy/weN3P2ZqtAEME8B27glGnQsaSi3t/1AoQMiftFlb/BdD/vVtD9WzXtsvZGh3u3DnkZd7wNsvTTaW1wgPdy/NqIHhhjzmD9wddcRUkuBU1pr+JzSZPE1WT2Qn7GN55kWa6fBBWc+6Q3alAY5A+5GuQLLGsBVCFmLPPlrv86s+hwptCorYINcr+Rh+SLVaNzQAlFqoOd2KEXzTY7ae5ep8Y+WH+nb2uZflPz6/VVEj3HFHtUCgxxJKHs4j0qEtKK3RF9EkmrkfjkwO5+C25cfFhsTOjS/6bdnFpljVZf12DA2X9nyAetbWR6+7tvX4c59CxHx4HeuTQBZDErL4jxLEJ+tH+XmFUSqC6GyoekNzASUaQf85yYt+YDNXvdVU0pK+fvTY7gEhTpkgw5Ar122zOWWR4A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 11:53, Yeoreum Yun wrote:
> On Mon, Nov 30, 2026 at 11:40:18AM +0100, David Hildenbrand (Arm) wrote:
>> On 11/30/26 10:24, Yeoreum Yun wrote:
>>> Hi David,
>>>
>>>
>>> Thanks. I'll add with
>>>
>>>   Fixes: d3f7b1bb2049 ("mm/gup: fix gup_fast with dynamic page table folding")
>>>
>>> where applied pXd_offset_lockless() with stack value in the generic implemenation.
>>
>> Is this something we want to CC stable and merge early?
> 
> Agree. But I'm testing build on the latest mm-unstable again.

Please send against mm-core/for-next :)

> After above. I'd like to send the v3 series with below commit message
> for this patch:
> 
>   mm/pgtable: define (pgd|p4d|pud)_offset_lockless() for folded page tables
> 
>   The default helpers fallback to pud_offset(), passing a pointer to the
>   stack value.
> 
>   Let's provide variants that do exactly what (pgd|p4d|pud)_offset() do,
>   but ignore the passed pgd_t/p4d_t/pud_t, consequently not working on a
>   pointer to the stack value like the default handlers would.
> 
>   With this patch, Drop the arm64 custom variant that did that. As it documents:
> 
>           Note: reusing the original pointer means that it may be
>           dereferenced the same (live) page-table entry multiple times.
>           This is safe because it is still only loaded once in the
>           context of each level and the CPU guarantees same-address
>           read-after-read ordering.
> 
>   Do not document this, as the double read will be removed in the next patch.
> 
>   Also, this patch fixes the pXd leaf recheck in fast GUP to read the live
>   entry rather than a stack copy, ensuring that concurrent mapping changes
>   are detected when the pXd level is folded.
> 
>   Fixes: Fixes: d3f7b1bb2049 ("mm/gup: fix gup_fast with dynamic page table folding")
>   Cc: <stable@vger.kernel.org>
>   Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> Or, do you want to post this patch separately first?

Is it possible to move this fix to #1 in the series? then we can easily decide
what to do.

-- 
Cheers,

David

