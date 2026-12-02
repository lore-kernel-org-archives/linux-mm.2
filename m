Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2D561606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 22:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YCmEjYSs
Received: by kanga.kvack.org (Postfix)
	id 2F77A6B05B2; Wed,  2 Dec 2026 17:13:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2CF836B05B3; Wed,  2 Dec 2026 17:13:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1E5516B05B5; Wed,  2 Dec 2026 17:13:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id EAD726B05B2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:13:31 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 6A089C0529
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:13:31 +0000 (UTC)
X-FDA: 85500445422.11.4229463
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf30.hostedemail.com (Postfix) with ESMTP id 69F8C80002
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:13:29 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=YCmEjYSs;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf30.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796249609;
	b=BWD2EDOfbV/CCYvkfFcQtlGYdXhc9mHA1YTBqwEAmTW0Uzv4kdkXQl7wVDdFP8I2h2pCAn
	r8o1qcAbp+jcSK5qREilPjJlt+vKKEbZZQx+VE9Rbc4+lYk0pGg4jIIAlxMeB2nGIlXmbu
	xaIIgrMxJtrk7RtEnJ+nD5BqXzF/jrw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796249609;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bX6f3BeIeJkA8vVszeyUT4Fs2G778vyvSUv88mEPC8M=;
	b=J9SWpMWGOo9VFjUywwozc5T2ST5bRNrzfhsar2D4K5Tp6T8Bh2tE65FCuKGVYh5HE15UIh
	wyejjS7SvqrTMgMDDjRucp+dbx3e9oWBV4XAyQybgysHhPsOBWKd5ppjfTJ9xx9186RPXR
	u4t9C7be99hbZauvuzmF7lbifPpPe1w=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=YCmEjYSs;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf30.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5C5C81570;
	Wed,  2 Dec 2026 14:13:25 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E31953F86F;
	Wed,  2 Dec 2026 14:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796249608; bh=uOYwpiypXlFoekf+bg1aJ7x7BNnBGsbjAsoc+93a9Bk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=YCmEjYSsk2FLsDkDsdEMo9+8NVm+YvR/eD5IxrPg9XKcM9Jcj3EysxuS74D+Cxx4g
	 13N+29j9A7yW4Ls4NWMqKd0tN+bFHEmErofilz+P2oeB2961/7Vf2dmpNp9Ev9+ZVT
	 X8V7DheptmGqarWKPOkf8tEL22sjeARpIuvyy8co=
Date: Wed, 2 Dec 2026 22:13:19 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	sashiko-reviews@lists.linux.dev,
	Russell King <linux@armlinux.org.uk>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
	Tianrui Zhao <zhaotianrui@loongson.cn>,
	Bibo Mao <maobibo@loongson.cn>, Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jonas Bonn <jonas@southpole.se>,
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
	Stafford Horne <shorne@gmail.com>, linux-mm@kvack.org,
	kvm@vger.kernel.org, Sohil Mehta <sohil.mehta@intel.com>
Subject: Re: [PATCH v4 12/20] x86/mm: Introduce helper for checking direct
 map 1G page support
Message-ID: <axCX__5GSm1nGo5t@e129823.arm.com>
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
 <20261201-dummy_ptxp3-v4-12-9dec1da6a49a@arm.com>
 <sashiko-outbox-243896@kernel.org>
 <a47b228b-f908-4dc6-b658-c1c7864d5e3e@kernel.org>
 <aw9DMRzXjaJmTGQQ@e129823.arm.com>
 <36d2dc8f-0bba-40e3-9d69-d0d3feb9e77e@intel.com>
 <axB5fhoV2W9lZmZy@e129823.arm.com>
 <23c24c39-0fc9-4d56-a762-29fe3421552f@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <23c24c39-0fc9-4d56-a762-29fe3421552f@intel.com>
X-Stat-Signature: j8d5yedu73kteaxkrmegh6jqt34z4uuu
X-Rspamd-Queue-Id: 69F8C80002
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796249609-683987
X-HE-Meta: U2FsdGVkX1+43FQLIFZu2xUAFDTIVBOm42W1i/0rr0HnsrMB2WcC9nIiOqsZRJjwOfdsPRU4vSxpUtB7bwuu0ZEf355MBT5CS+jv9XtolBOFdGYOHn3P6af6UTxNtU27RGaFN9ZByIVTri0ZQaxZbR15BXhak1A3Q4KRaHbDQsHGB2eoVN9EbKl2491noUxnq/oxG8ZAyg5jQxJ0s9KjW4cnV4MFK8DuNtv4kApBkl7dDt0cHW8F06VRxbGdq4BPNbeUH9KDu9WdYivLK3rmE6IQqJ2GG4PFMEXNwB6mUR371CFhCRKTCnfUOCpwmOue2xH2jfMSbUSOdYnapHM6fPYwnwAmBO128PCJUjrhmGsHNrTmZLNVAuZkv0Nt9wsOUF1i9SEnxLat7/JLjZyqTld7fxT6mTQTO3xhOzqw2wG81wfLOfiphwIIAOJ/icoeRz6v5XWnqsSX7UsmHLqSJj597b0BhtviwqDKWQWFFySXveop1qeKrbCLoMRcTHZTJijbasFDAO0S/iaihvAwiFZ4Duj8cIpdeSCCUx7xANa3ydCQ20a3TxcTN/wqu67QoGxGAXwz80hc8jToBsoegyIYQVmeAuTgs17MW3of0puBGqZhTVavhv6ZpWRbosYwghy7UhTvtSb6OVKq3cA/GsfQpARP38IZDCeysXeCTaL46jfkNMWcLhVAWkgtHlCQMutJUMLAqJklPBK+bIOndHltGExOTQM0O/FwnUOV0juGyP5UTCzsMY1YQnDgi0rB/IigNiW/XWX5laI0aPaz/YVNzjpccKi1b95ee2RE/Ye9N0jPXJridsGzCXken5seInJGqAa3JuozmkvCIcsZU77yQLzCrwKSnktlNBU1MK/sovOv9SpBe/AZRlN7wv0WKS8YicJyxrXReFlEHyIKxBfiMTg3p3nSFkuQjMVcjh41IdZiSyof77dL7W7TLUaeXqTGXyHbcgJ+E70R5Ds
 zcItPaM7
 Opz+QIkmRDqIAM+5ZSiFZkL5g1Mp1HF4bnavwP1OikhfZogFff5tNJ6o4EoLjYabaWpwTqQE8KBYCdCTmICa9909DG+GzW5T1zH1K5vRNgScYjuyvJdNeK2+3lJxl+dXL5gK/S0daFMwx1Dl6wsLbgIupTIxBKxIL/wOs4Zsq0YXS4ALMf3Bx/+lj4kFAdzzaRVpb3N9Elp9azAc0SpL8IHbLhMFfQhRa/NirwXRwFzhI5iyyqKxLw/WJOfBg+kAxc7WQKPNl2yaPBUMULkSWBszQATO/bjjqqui5nScvYv+U4cQBHtg459bt4TPafK2Zs5c2wPGhMuiOQ0UxVjuHyC8kURao9kfcf0R1krOQ23bUEC6SWL/Y3qnxLThWYMtVAAKgFq1ZIuRFBvhRssyF6I14wXCRyjmMLNkW8cyOhsuhUmUdG+HdJDAUjw+potHkqBGzCE3lB/99mulHKpkUGOYlNA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 02:01:33PM -0800, Dave Hansen wrote:
> On 12/2/26 12:03, Yeoreum Yun wrote:
> > +               tail_end = min_t(unsigned long, end, start + PUD_SIZE);
> > +               nr_pages = min_t(unsigned long, PUD_SIZE >> PAGE_SHIFT,
> > +                               cpa->numpages - cur_pages);
> > +
> > +               tmp = populate_pmd(cpa, start, tail_end, nr_pages, pud, pgprot);
> 
> My LLM generated that too. It's a bit overly complicated for my taste
> and doesn't use pud_addr_end(). I'm also not sure about the double
> min_t()'s. Once the tail_end is calculated, can't the nr_pages just be
> derived from _that_?

whatever, just quick describes out from brain to explain _concept_ to
resolve.

> 
> Does anyone *need* a fix for this? Can't it just be ignored for the
> purposes of this set?
> 
> Aside: It's insane that this is only used by efi. <grumble> <grumble>

Well, The problem is as we use direct_gbpages_enabled(),
the nogbpages options can affect this situation where sashiko complains.

But if this is only used by efi, I don't think this makes practical
problem since efi runtime  doesn't seems to use more than 1GB memory...

-- 
Sincerely,
Yeoreum Yun

