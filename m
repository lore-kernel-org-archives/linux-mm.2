Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2E89D606A333
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 11:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nzKrlJds
Received: by kanga.kvack.org (Postfix)
	id C105F6B00EF; Tue,  1 Dec 2026 06:22:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BE7E76B05B1; Tue,  1 Dec 2026 06:22:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AFFB26B05B2; Tue,  1 Dec 2026 06:22:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 891396B00EF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:22:04 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2590540E2B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:22:04 +0000 (UTC)
X-FDA: 85495174968.08.B59AA8B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 634341C000C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:22:02 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nzKrlJds;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796124122;
	b=3B+bKlE33m11M5FT8K7DKIXhczBcoffSpC+Aghe6F9wCXN+ps3xH6IsfA48EIn9oz45PAv
	YQWRzSu+WpTvslViKsEDAzgNxaoDqwRn332OjL1DM04VfC5DlAwpXiwJDtx+2SkZc6wLQg
	Y5FiJsg9TRFqHgQN/aZZ6njb8Ma8TjA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796124122;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=peZWHnL2UZcfK/F8/Cel9fkQeD7rJYEspaFILsI8HxM=;
	b=4lDQpGzDziazK3y6l5fvYnu72S4ylng6axWdsycm+TW+6nkwYmJnuxl43QlC/MUlqTIfGR
	j7xOTw/nYt6q/uTv+nEUkjh5y2yZsFjcBXrezGcSPdEz2svdT9fAWeqk23h6dsJG9nzclV
	mXA4gdL4i+jz/uvoPF1ecBCVCVlwZRA=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nzKrlJds;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CE55961D8C;
	Tue,  1 Dec 2026 11:22:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17AF01F0089F;
	Tue,  1 Dec 2026 11:21:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796124121;
	bh=peZWHnL2UZcfK/F8/Cel9fkQeD7rJYEspaFILsI8HxM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=nzKrlJds18G/x/TKqnTP88fK5DzQNA5bqNvtp5423/6RJAIPUyJBOAGF4kfYasEmF
	 EKu4h/rJZDnHOqIqvinThkrS+ZnIotjeAcTN2qogOu7DK1kl583fEs+oPURX05Y1rb
	 n8sXXOqqgBHAO0I14yxe1nBR7clFojvRqLggoN1ksHxmIZqBJwQFjkmViS4+0vyOUQ
	 Dck2mw88cdmsv31KMD3RRAX32C+1boHfN51+Tj6+4uHoYh0RWdFSIuUs4hHqpINPhK
	 8PoZ1UC/IZkZfMGqGHyfKQwQa0AZd49wYZd9PYHoCKlfpQrDJ8NeafNDFJz5WvdNJf
	 b6otzy2M5AWig==
Message-ID: <1a14468d-5764-419f-9ff6-cf75e5bd74a6@kernel.org>
Date: Tue, 1 Dec 2026 12:21:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 01/20] mm/pgtable: define
 (pgd|p4d|pud)_offset_lockless() for folded page tables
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
 linux-openrisc@vger.kernel.org, stable@vger.kernel.org
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
 <20261130-dummy_ptxp3-v3-1-456081a8ed0e@arm.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261130-dummy_ptxp3-v3-1-456081a8ed0e@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: mdsynk35uhgjcwz6qr7k1g63yxyzaaki
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 634341C000C
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796124122-377517
X-HE-Meta: U2FsdGVkX1+4PyqGdAgAJxE+rrXS+yH3ULguXo7ak5IxBuqJM81G+l6D9a4c5S1aPZ0GUnJfZi3LNbaOyfR7ndBFTywHq8KC1JokJ99n2B4jZ+etaSYXL7YYQgg+x0YnMVyDxIJ0ttE1dYS/dilETggunVSkcVoC2IcEDpzCCJFnDcD0B8ALeQogErL71gk/CbZa+A3kRdbFhgENBI7fLTrUgW2IdJkxi9IkDk1WTp+OUnm8OVKqynsYOTXNW7VaYerwmo7v/sQ02WCUniA4YGAdM3cupmo73X3Fz99JhDPrazvzEdMHOyiEr6SlE3DBVRRG6a/M3KouOupaYMVtbSLVC/Ssflwhl2q4NufUQahrl+14cRoXgKgbQN6utsHB/vV3XNRzLBQgelySCCoy3zQQpjNYwlDN5pX9isllj0MRJ8Lu/rKOkBFgj/m6WLNmrjUzQP0Hyaytsu/rJAEgZduKLPDu+0ccb3hNF3n/hcpJ7+srZ5SO/NuIlS4X/VY+UtWkChp6jZD6PZw7GZHUauXJg1PBer8v1LKzMYxxmMWVPNURJ7rOin87kUhwB8ynjQJ9blHaku2gsqwxLwkuxfKi70sEwjDdivZCd+yLwLoYyj8WNRZ/Wn7Mw7kNaMLOk7LIP/PjLcR50O0pMFhcd2fYkQ4sGt797J9mZ/ZQFl7jdeckDZklrfDJ1q2PWM+4kuh8n+GPbrYKY2qCRgCnNIhb/3yb5iyni1eRx/CC6dPHLTyOsFfwHmu9wZt36IDcwd3+ec23fvvEfTl7gFPbKPvrnpUrTBFU1VIWm0B0cwS3nPZCir7PnsJ92G31J6ZrF/inwzi3vR2S+E1qxON3ZDfPK9xZp9Cj0dskWJWhq52P28dYRsNo6Ff56weP4dIJXzc15YZLDG4TwLqBmRas28VKjBeTbCv2d0uxRRmvQinAD2YblbUA2x6WPItB+1XkfQqRJ+45rWEubfFSIuh
 CcVdo5n2
 1bPt1vktTyigfkakVKpD+KQGa4IGEj02CC/6AZq8/NYE6N740NXM+MAW22AaJZchK2zs68EA5LiyeUL9UESwX953qgvsTJXT5tERCJRvxuvdrjah15/lYBqFmSOH+LnX0MWHRf9Cdkk13ecJMZiA37GD9V5Pynt1ZM3/SXqNsznN6LbkTzrSZqZULd9EVk4TOD/fvkFYNtSYo0vOuM6JjHFzrkbzhLe57YbqT/9iuVVTx7/TRlUimugtkKtwbs5fRmb5AAGK8//lQsAhrCl9NvlXsUe/qIqueoccRJqJ3FBdLKm5yi9nexuBPWPdY/sGrvXpYqRixc+cNq5+YAyNbrNgs0lv4dbyvXmN0yZznIJ2WL27c4DZuhC+rHHppBbXjqW3TuDFQ0Wr3UyvSwjRWSWaon9Tnz/uP29uSYUr+iOOz2VI2hCRPaW8nhMhJ9Eo4X3T1dPVVj58tyDp6mQtfflD1hHbx+phZG/PJspm46Z6ZAVbFNHebVDZ2KA0N+ouLah+Blg24dJvCbPJiD1Vxbb8UjXFRsZBxeB6n+t+QWNNuWZ8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 18:18, Yeoreum Yun wrote:
> From: "David Hildenbrand (Arm)" <david@kernel.org>

We should adjust the title to


mm/pgtable: define (p4d|pud|pmd)_offset_lockless() for folded page tables

> 
> The default helpers fallback to pud_offset(), passing a pointer to the
> stack value.
> 
> Let's provide variants that do exactly what (pgd|p4d|pud)_offset() do,
> but ignore the passed pgd_t/p4d_t/pud_t, consequently not working on a
> pointer to the stack value like the default handlers would.
> 
> With this patch, Drop the arm64 custom variant that did that. As it documents:

s/Drop/drop/

> 
> 	Note: reusing the original pointer means that it may be
> 	dereferenced the same (live) page-table entry multiple times.
> 	This is safe because it is still only loaded once in the
> 	context of each level and the CPU guarantees same-address
> 	read-after-read ordering.

That's not the actual comment we had in there ;)


All things I can fix up.

-- 
Cheers,

David

