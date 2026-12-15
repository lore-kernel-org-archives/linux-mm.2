Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 46B23606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 07:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=JUS/S3G0
Received: by kanga.kvack.org (Postfix)
	id 605846B00EF; Tue, 15 Dec 2026 02:05:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5B44B6B05B1; Tue, 15 Dec 2026 02:05:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4A2DD6B05B2; Tue, 15 Dec 2026 02:05:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2C29C6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:05:21 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 89613C096E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:05:20 +0000 (UTC)
X-FDA: 85545331200.07.5BA58C5
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf25.hostedemail.com (Postfix) with ESMTP id A58F2A000E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:05:18 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="JUS/S3G0";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf25.hostedemail.com: domain of anshuman.khandual@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=anshuman.khandual@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797318319;
	b=GC5viKNB0whO+wANRDIJf5mqFagj89DW5zpPVfqqa4ITw8oDA2f3R1SI6GZsoDMtMmALvJ
	J7U0YcNgcs/97pnxw/ypHu/Otuks+vd//vDZD+rx9w1zCI7MTt+CE2F3f8ken0Bfjj84OX
	AKIBxVK720gN0o/DZxuE62OWyqKQPHY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797318319;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UHQ7mbRwbvaFe8VBC+3Z/ZssQWS7tXz66Zyfz+v9WxE=;
	b=4NbYTfclq3kjptPo9h1PE+PhxffOqi0O6WVsNcF+lfaP1VU0OxZBNFXpT+80T9sXgjJifT
	k5shcID1SXK4gBEjAEfFRhcMeqG/GyfXQKFRbc8HRDv78BjCUYLvz1Cnky8Us0Bbf6zRo/
	jO8DSHf8EJLSlbQFJWNKNkJppaD6JCw=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="JUS/S3G0";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf25.hostedemail.com: domain of anshuman.khandual@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=anshuman.khandual@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 199B21477;
	Mon, 14 Dec 2026 23:05:15 -0800 (PST)
Received: from localhost (a085714.arm.com [10.164.19.28])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0D9033F632;
	Mon, 14 Dec 2026 23:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797318317; bh=7hXSKO2rfrD5puDAgg32ufcZSMP1smcMA7oAmo8q5Yo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=JUS/S3G0qgure8nyQP6gfxoT/eTcjHzOnD3YGoNZd8L7fVRT969KApAWbAq16KWG5
	 O7Nw4AqsgARtWN4AGZZwJ3OFlbZEm9qGOELOP595c+JKYOin9QJ4jxJvGJASAQta0Z
	 lcokEG/EdgOroswY74BAqWAyCxSWqFErkCkDfeZU=
Date: Tue, 15 Dec 2026 12:35:14 +0530
From: Anshuman Khandual <anshuman.khandual@arm.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Ryan Roberts <ryan.roberts@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Nick Piggin <npiggin@gmail.com>, 
	Peter Zijlstra <peterz@infradead.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Dev Jain <dev.jain@arm.com>, Linu Cherian <linu.cherian@arm.com>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH v1 02/14] mm/userfaultfd: flush pending reclaim batch
 before filling private shmem PTEs
Message-ID: <rd6x7nxo354u24ztw7sv3xorbtttfyqnwatowstssvy3xzkle7@7anatdssmv3p>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-3-ryan.roberts@arm.com>
 <ec77db77-4f99-4565-9008-4ea7e1ad8a38@kernel.org>
 <64cfe338-9699-4900-9e12-99840fed2f5d@arm.com>
 <b1933fef-20ff-45da-bd64-469b4d8e8220@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b1933fef-20ff-45da-bd64-469b4d8e8220@kernel.org>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: A58F2A000E
X-Stat-Signature: 567dm7knke9auzbg6rjmhdpnpji3srty
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797318318-526969
X-HE-Meta: U2FsdGVkX19OITG+iTFSVqG76s2SuUhzNBkA06SL9UNeKbREglz4MnQksw+jfN0uFpn+Kr710rRAZzdTySrb0sApBEXKhHXYVwhUvvWxzUCC/bzotU5IcF/9oDnXDYaNt5XxonJLklJ7+oi9gBkDWBgN+ceUmQIFzcZKlwCxPnUtzxKkPvgmvHuZAd99bwbtTmYsbcQhRp6p5DDOE+BNHEg39u6HiC2dlVxW3qyhh8WTkFE8fsCSeA0n2J+Y8ciN/+IvhxUZ+tDkRuBfg4jh18ROpbzKLLdKciIeGGxnVv4LCTENcPUnDuHOb0FudlWXxOoZzNTNKe74GbxPN9ZUgSB/N199RrFoqvmTZ9SBreE09a02jvjtVmqBjB5PVMbZwMXoliWjOivU+RlQc6aCL0bcvuTcire/NGdZNE1VhSp8R1W3j6VieEUjScTTdxfJXKkLIaOxYw/9AMWqd1Z/S7PFUzY/1vjJWW0GXO48ftEEapLvGI+SBtUIKrhBJSk5bN+ctKKhsNEgd0Ge8aYKXed8EEsnictekwl9hEFnSjfryNZ+Yb6mLqiYs4s5gDRQ/ucGWEmphT0qfJeWc3MvLFu4zp82CAMoSfHGzXa6Vq99AJTYn7nOHFy6npSEhdxAZc0+ostI6hXbl0Y7W0odH/txQQwcoIxPE94zRLnpRglAo2xOEjjaH482tJtBu9CF7LmAS7qplEJuhYK4O32xlynNM1kcGzGNIi737GjtjfQdd8th97wV4n2yf85D5/RvQxhQqx82i9FPQS0BPE9j9uCNDIyXAFroz/aHZf6ysUVLerluH3f+Thc838qohPH0l4uhHwqNA6N/we+SaflrRqMAucZUT2CKUlfwgRB2wM+sP8DYpJxn2yAYD4SckhNB+AjMpVD5oZBevVJqZGNamNNSSk2SvpRYNpfZBcC53bBJBDkPPhN7ZSIROsThdMwSfBTkwu9nOH5wA9XQrzH
 CCnURcTY
 SVpCTBSINb29eVdasFDo84vJPN/RJqn56zFZL5VgOBDRl1PLFXkyxR6wbNI1eWM+DEvnprUOiosVopF2gScWSEFWLa7lFUV4jq2yTg0yK+ExawuErcpjo29HnONv4LAbdkEt1eOjlZ2cIxkEe3F1sFhnj8c/pmpbpcQnZX6qIE5ChnYcebNnnvdk2n9pHdnbGfUpRGkkKXbAQ0whe5AI01XASZ5LzNufN1QT2JP8flwAImLkdhSKUNcQ7Kd1sjpax8eGQUoTxWfAcgOm7e807FgszOBhBdhI5D8StW+QUPuQK3JI5TErCGCcS1RZPRzUVh0njsQi1FadR8pL1x9zAySJgt5f87zULKOPP0rk4Qlg/DcwxJZuSzghr7kceztd5NZ0iapvJ0klnQJbD9NFXSEN7fCkbAB4kIU6L7m5y3csro2QisCq3eMf6kNFXdl8tJo2l2fYjpqZEJwa0RxZmfg5t4KHduyaZZYq+XLJtfO2chJLAbLt8FlXH1OznBOg7ZpS4ls+dFf9zI+qfEdQQmIujUw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 08:51:42PM +0100, David Hildenbrand (Arm) wrote:
> On 12/14/26 18:25, Ryan Roberts wrote:
> > On 14/12/2026 16:50, David Hildenbrand (Arm) wrote:
> >> On 12/14/26 17:41, Ryan Roberts wrote:
> >>> Reclaim can clear a read-only PTE mapping that maps a shmem folio and
> >>> release the PTL while the TLB flush is still pending. For a MAP_PRIVATE
> >>> mapping, UFFDIO_COPY can fill that empty PTE with an anonymous page
> >>> containing data supplied by userspace. UFFDIO_ZEROPAGE can install the
> >>> zero page. Neither operation needs the old shmem folio's lock, so either
> >>> can complete before reclaim flushes the old translation.
> >>>
> >>> On x86 and arm64, a thread can therefore read the old shmem data even
> >>> after the ioctl has returned and another thread sees the new contents.
> >>> On arm64, installing the replacement PTE before the old translation has
> >>> been invalidated can also violate break-before-make requirements.
> >>>
> >>> CPU 0 (reclaim)          CPU 1 (UFFD handler)     CPU 2 (reader)
> >>> =======================  =======================  ======================
> >>>                                                   Cache VA -> A (RO).
> >>> Clear the PTE for A.
> >>> Batch the TLB flush.
> >>> Drop the PTL.
> >>>                          UFFDIO_COPY takes PTL.
> >>>                          Find the PTE empty.
> >>>                          Install VA -> B.
> >>>                          Drop PTL and return.
> >>>                                                   Load VA through the
> >>>                                                   cached mapping to A.
> >>
> >> I think I argued somewhere already why we don't really care about it, and why i
> >> skipped this (and more similar things, like during UFFDIO_MOVE). In short:
> >> that's not how UFFD is used. UFFD users either zap or never fault in in the
> >> first place.
> >>
> >> Otherwise your UFFDIO_COPY / MOVE / ZEROPAGE will just fail unpredictably.
> >>
> >> So I don't think we have to worry about this in the context of this series.
> > 
> > Hmm, I think you're saying that if user space does dumb stuff with the API, and
> > end up losing coherence, when we don't care? Dev has a reproducer that shows the
> > user definitely can do this.
> > 
> > I guess on x86 the user is only hurting themself, but on arm64, this also
> 
> Ah, yes, that's what I meant. "nobody cares" but in fact "arm64 cares for
> different reasons" :)
> 
> > violates BBM requirement, so left unfixed, a rogue user could theoretically
> > force amalgamation in the TLB, which would be a security escape.
> > 
> > I can look into fixing it only for arm64 if that's preferred?
> 
> I guess we can fix this here for all. I was just confused for a second why we
> should care ...

Agreed, actually it makes sense to fix this in generic MM.

> 
> Would it really hurt if we just unconditionally flush_tlb_batched_pending() and
> get rid of mfill_sync_tlb?

But would not it increase the cost overhead on certain paths ?

> 
> -- 
> Cheers,
> 
> David

