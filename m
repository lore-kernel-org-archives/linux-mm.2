Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 34BC4606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 14:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=FotnC249
Received: by kanga.kvack.org (Postfix)
	id 3AF176B05B2; Wed, 16 Dec 2026 09:50:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 360F36B05B3; Wed, 16 Dec 2026 09:50:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 228A66B05B4; Wed, 16 Dec 2026 09:50:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E47756B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:50:29 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 70DBC1C415C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 14:50:29 +0000 (UTC)
X-FDA: 85550132178.06.B887513
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf11.hostedemail.com (Postfix) with ESMTP id 75FF640010
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 14:50:27 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=FotnC249;
	spf=pass (imf11.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797432628;
	b=dCMhofiRhmSWdgFwlOVmt47G8pqBkMFr7LvnH3SVQUDHyLzqEP75ar57NsMZrzFZqLeOCJ
	tSYb4bCtw/v7RTIU3JmIk4NU3WcCzkBk38zrXcuzUb0k7NLztU4Zt2RFOX6HlhbcokupsP
	vEezdpNcmqIF3PM9FELIwVy/PwEpXPw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797432628;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Cedh1BFswGTbnqD7pg3kzX+ibzoXWBbPtv4zoaoRiRQ=;
	b=KOloIOQDy8m4A9gkggeq6fNQNXMrnDNrk2fopXRccD53iYbZy2LC+OBO0W2rpLYeipfyvV
	85yN4wgENmb521xsnMvfi/FTsM/N/wcpwnw147/MJ12TllLcrwAtNBGPQm9Wg18jQHBWgR
	7t2aW+rJiuBgxMMwcGE6bVKuXJhZclw=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=FotnC249;
	spf=pass (imf11.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id AE9D6143D;
	Wed, 16 Dec 2026 06:50:23 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DCD9B3F628;
	Wed, 16 Dec 2026 06:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797432626; bh=g+v+suWDQ3hTkVEctfxxaVx/DozCgoF0CeNhfwPpKJ4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=FotnC249o31iSTmIZFBPuGN5XwvI5VOHCHXhoicNnYosRHf+Dq69VsX+Y3WdT3iwL
	 6J/zWqTCq7mM3tBg0XkV9+4jOtKjxnjzstBdtsi6R1/38czllB16zLNvg8rPGEPfqK
	 lbpZXHbo314IZdjxxszS/kVjj1rORBcVKUADbVm8=
Date: Wed, 16 Dec 2026 14:50:21 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Muhammad Usama Anjum <usama.anjum@arm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Ryan Roberts <ryan.roberts@arm.com>, Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Zi Yan <ziy@nvidia.com>, Alexander Gordeev <agordeev@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Samuel Holland <samuel.holland@sifive.com>,
	Peter Xu <peterx@redhat.com>, linux-mm@kvack.org,
	linux-arch@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/9] mm: distinguish HW PTE pointers from SW PTE value
 pointers
Message-ID: <ayKlLfTTNqEuKocJ@arm.com>
References: <20260922-pte0-v3-0-5670b8cb9059@arm.com>
 <avtAQCkvRr1xkxMF@arm.com>
 <959a843d-f579-4aa7-8299-c6e9c5d03812@arm.com>
 <awB57BlYzicAJzqr@arm.com>
 <a979ee95-5cbb-44f9-b6c2-b86a0a350abb@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a979ee95-5cbb-44f9-b6c2-b86a0a350abb@arm.com>
X-Stat-Signature: 7nk9jwifsiesw8kiozw7hxpztqp6fqo5
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 75FF640010
X-Rspamd-Server: rspam01
X-HE-Tag: 1797432627-540439
X-HE-Meta: U2FsdGVkX18qtx9xkzI7FcWwlNP0Kjc/Je4X96c/6HIATWiHVzuk3YxixDohvAoYrC235szHO5UNjY9WUW11Pc2/5GENyjwf7afrI7ToosAGXdO114QzuciVQgLubHU6s2R11S0CvCLnceA9Q7RKmpkaZGd7CNgzUi72JZ3ZZwar9JKu+UxhtIIQO8/Q4dtwmhSucfyvoPOyKxAJXC17xW3WQhgaezussKeDzGxiEpo62p2c84AQSFsqwFE/kdckEUYtyOKJg/NogN16BoOGZ8jXTwhjYHW4vKG+Blq2MGXTjsJKrR8QfhpBTDqRqyQIMy5568a4XRO7t2Oe7loHkdlXqlA6/cEnnUmQmwJJnUgsNrsSB0VXXHq4kHcFUOo4V5TYj50peVkhdhBAUg79Cxmj6aohubhbrs494DAybqDxoYaWmtUQr5OpQ62CBdXuA6ilJjibSXVaNg8OoEStXkVLeW7v6EzUA7IH+fyFTZIEgBTTt2za6kCwyLbNzvxUt+8/LXdmIUqp1Zhvlb0LNqYLQyxdvcSImD3QM4I6leUMdyfshJkQSN4Z+9n6K8DiAd/gfBSi9lA22Q2b47dweR5YL69Q8L1xDo0aFk8V/PE/18yyYWyzz37SNWO874WISO4EfVFygzDMfzDVwStZEtcXsKOFtwxtEDpP7UsQt4gKartAtLMiZB0BtNx6AcyTWsa3aQQ4ZNjEjSVEWpTgAZYCxd1Fe0BtC/e7vvywVWrq70GMKcTpbmGQUunyJdHCV7DIV+o313UKSDXs/UjMCnItCpUrVPCBqnDigQG7I03Lg1dIFqgb+Ncurqp+jzR5seuTKI24qHnu1oUQNMn2ymw6xUtaJkj3AemNKf6bXhamoxWQbYPWBkw0CBrN+S7AKnW7bRiv86HCH5HvD+Zr3Nzrrlc+CcCvk8pSbA+k53FIfZJScf9SU9/EqCmuNVRrxJqdansWWiAA39MzN+Y
 OMqU6ZVi
 hXXTixGXteBRWDHd4pYfhYgC6IEs898DXZnljzE7qmPVfNcLnwG+SH9WS1KYjL3ntSrFikHcBOQFSrJbwW/y0SDMdfR4DGdkeSh1v+vYHOtVIzTVdUcDL6MAzhI/zIe86acU8XwgVdnsrfuiwJGmIvs0uHuaaDXS2ObwoDDJNlaGvRujMoZecl5eC0dmBx4muxQL2oK6fu576MRpFTnGazoucA65769cBTgRSTVxI2pxVD4viQbVMbGTQYfXqsS1KJyazemr3ZemrhYbOwWclbSykTFHk9w80f2ySGEMZqXISbMuWLG4GmAllokAqe8+ybAVgRg77sVAC21LFDKVKawgqTaH+FFq/nxRP6tH64sb8QhM2tZ1uyFFYeG7fcvCAhhCWhntOdcW0HEZhDrrYz8b8JLhrqlU5Y2wOtHCNGGhwaQgBbG64FNaw8E/3tZaLSI/MkcgIxqeHmcvI4Es6v9u94TjFXGpoJcmpMbMshhVFUHXw6fWlYRIwVjMde2LsMrmy0j1yjdMmQG6vXy8d+F1fetohaUlOlYnY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 02:43:44PM +0000, Muhammad Usama Anjum wrote:
> On 20/11/2026 4:48 pm, Catalin Marinas wrote:
> > On Wed, Nov 18, 2026 at 09:41:41PM +0000, Muhammad Usama Anjum wrote:
> >> hw_pte_t * makes accidental violations compilation errors in every build.
> >> Deliberately declaring hw_pte_t on the stack remains possible, but is explicit
> >> and reviewable. (RFC of this series has info on why we aren't using opaque
> >> objects.)
> > 
> > I'm not sure what the conclusion was on opaque hw_pte_t. IIRC Lorenzo
> > also proposed a non-opaque type that Ryan agreed to some time ago. IIUC,
> > if we take that route, we'd need to go again through all type changes in
> > this series. On arm64, some of the functions proposed like hw_pte_val(),
> > __pte_from_hw() would need converting again.
> 
> I'm forgetting about the exact history. I'd started from the following
> opaque type: 
> 
> // ptep_t: new opaque type that can't be dereferenced.
> struct __ptep_t;
> typedef struct __ptep_t *ptep_t;
> 
> But people didn't like that this type would hide a pointer inside a
> non-pointer looking variable. Also some reviewers thought that it'll
> be too much to convert all usages of APIs and even the pte++ at the
> same time.
> 
> So me and reviewers (including David) had decided that we'll convert
> the types first to following (in this series):
> 
> typedef struct __hw_pte_t { pte_t __pte; } hw_pte_t;
> 
> Then we'll make it opaque. We have a better way to make it opaque now [2].

Thanks for the summary.

> [2] https://lore.kernel.org/all/2a84fa4f-655d-4c4d-b6ad-b2ee9d37d972@arm.com 
[...]
> [2] shows how we'll make the hw_pte_t opaque. It seems straight path after
> current series.

Even with this approach, one can declare a __hw_pte_storage_t on the
stack and cast its address to hw_pte_t * and it all compiles fine.

> > Once we are clear, maybe without a full
> > patchset, we can go ahead in steps but at the moment it's not clear to
> > me you won't post another conversion like this soon after.
> 
> So this seems to be the only disagreement right now. You want that opaque
> part should become part of the initial series? While we were thinking
> that we'll convert all levels first and then turn them opaque in another series.

No, I don't need it in the initial series. I'd like to see a bit of a
plan laid out: which helpers replace ptep++, ptep + nr and ptep[i], and
what happens to hw_pte_val() and __pte_from_hw() (and their pmd
equivalents). If the arm64 changes in this series stay mostly the same
after the switch, I'm fine with going ahead in steps. Some of these
helpers could even be introduced independently and do some additional
VM_WARN_ON() checks for overflows (we had bugs in the past).

I'd still like the on-stack pmd_populate() uses fixed first. It's a
small series and independent of the type conversion.

> > Anyway, that's not my code, so if the mm folk are happy, please go ahead
> > with the generic series. I may wait enabling it on arm64 until the
> > opaque pte type discussion is settled.
> 
> The arm64 is going to be the first user and then others would follow. Generic
> side maintainers are happy with the current step by step approach but they
> want the arch user first. We are in a deadlock right now.

I don't think we are. s390 seems to be going ahead with this and it
doesn't depend on the arm64 patches.

As I said before, I don't really care about FEAT_D128, I'm not sure
we'll ever merge it unless it becomes mandatory in Arm CPUs. Where I see
benefits of this series is contpte (enforcing the accessors so that the
A/D bits are gathered across the contiguous range) and a potential way
to prevent using on-stack pte_t/pmd_t copies as page table entries (or
make it a lot more verbose so that people stop abusing this).

Thanks.

-- 
Catalin

