Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 71349606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 16:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bmowv0hA
Received: by kanga.kvack.org (Postfix)
	id 3EBAC6B00EF; Thu, 24 Dec 2026 11:21:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 39D196B05B0; Thu, 24 Dec 2026 11:21:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 28B7A6B05B2; Thu, 24 Dec 2026 11:21:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id F00B86B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 11:21:13 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 4D403160775
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 16:21:13 +0000 (UTC)
X-FDA: 85579391226.29.E89F768
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id AB3F71A000E
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 16:21:11 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Bmowv0hA;
	spf=pass (imf19.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798129271;
	b=6B7rtBx6d/NH03DsJUFCFrmPrSwxZSkA0yl4tS6iXdpYuoP4YWyx4ke9xHjEho3s0JfGlX
	1HlNzcgFEO2KH2AsjaJpU5uWsfy6VNqKRr/FnJJ6vFXkP2GaLM81UMt94Z6ANL+OYyqKnO
	kQQ/mnuHrPcjP8SVf22T/DABUuZJ+4M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798129271;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tlkk91zlIxyLaNssXC0qaVdJYExl1uUhFiuwquJ1Hw8=;
	b=dksSuZfAtNsMbkMz68MaAFsSddvcn2we0spyMRSP7PNGl1Q0s23eWfqSXbNakl/c8MjAOQ
	4DQT/pjUuMUiqdjBJbPvHGCn+s6ISvtGtSw462nlBhCZx2Tmkgie1TMUMdhVaJ/Vv4F7KL
	voiZ1o7V2M2ZFnfM8SIsxnj4QG911a4=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Bmowv0hA;
	spf=pass (imf19.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 93F5840596;
	Thu, 24 Dec 2026 16:21:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 932221F000D9;
	Thu, 24 Dec 2026 16:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798129270;
	bh=tlkk91zlIxyLaNssXC0qaVdJYExl1uUhFiuwquJ1Hw8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Bmowv0hADYnGNGvp6og5ZRh9oSk5iTZAOcH1xiDUBhq+SiIYmYFz25t23mGsZ+GSn
	 VZztY1eunL/zI+FnAbPHLcz7XZ/DXFnKh/qYPh2oLcgsTsDjOKcEo9he3/I5AKT/wQ
	 KihHYF/dnRoBAAgDAu0NDrFNRBb8o6+yq5dllubcRN+PwtpolR1KiceGAt2Mk/pN9z
	 JPChmcRG3JBMbXN+5FahuhtqiZycDV5MIPXjxxedgwwgVpUVcpbvXipHyP37EIhBb9
	 bIuxgM+Qy3NvHhA35hm+7AiJj2TAqabFpNRIRfCg84DYaKw2a54waVp9dE4fTeYEic
	 O+FKDDLfdh4PA==
Date: Thu, 24 Dec 2026 16:21:04 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Gregory Price <gourry@gourry.net>, linux-mm@kvack.org, 
	Manas <manas@hacktron.ai>, stable@vger.kernel.org
Subject: Re: [PATCH v2] mm/mmap: reset page offsets of MADV_WIPEONFORK VMAs
 on fork
Message-ID: <ay1GX2pDJuPSkHf3@gremlin>
References: <20261218-fix-dup-mmap-pgoff-v2-1-1f9e0e4284a8@kernel.org>
 <2e80f701-3377-4d9d-8303-d38950f29d79@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2e80f701-3377-4d9d-8303-d38950f29d79@kernel.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: AB3F71A000E
X-Rspam-User:
X-Stat-Signature: 49ehco5xss83h5yrx319fwora33fpxox
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798129271-243961
X-HE-Meta: U2FsdGVkX1+vANOHz8qnQ9WVqQ0l4PM2fWvWcvIZapVJ3SpnO13xBn71ET/Nez+njikHNwNyx1Jg77rg/IIk7uYcVLjd7RLOoBd8r/L8/vigbFw+pjp9R6AT9DtwFS3pBfQEPErOMC5mENq74CshrH1CWxE/JvQC5QZhbEWOdVUG/xqFfqxuAqMMBS71JdO2dWJ3LkoSqbfoF6YT1jxB2iNEB0pHrRjMFBZZl8NUGbufNiQWGCgAimDghpaguC4irrZmk7aHCdnnCxhEu4W6G18q2NMbF3yeE09+8mfRxKK6Uss4qtPy/CIieMh3EKUjsyzDcCxdUArV/sGMAz1tIa/DWBBpp2ZMJqVqJo249sbI/BRS1RelePIpdVXSCtC57O6a7493K7URLuVtmQmkxKMAFy0S/wdd7HZbIMSf25+LDVl5YCqbVFYXCpV3RNplDDT/0/Smhj66WHQman15VwrDWF4nG68aOl6jv5yps210ryAzBdq9Kk/Hwu30/ALqp4orSnvu/MoZ6l2+Yc+W935RqH8ppWeCpqURh+Akz/fP9kXQgsegkoP8OWgRaKJSMD0doqNnuuzM6sXrIGBMAU9JmInVB/owQfbDA4Rc1YcVVDd8sR8ApJgW8XkyuA0/TEihDRBv3aYZ9x2BLZCKkpTiKQASI5sCZ5cPZ+T7j0mAEBXrLmxGymONL71SE40D6/1941HI6UOGmDdwg5UCQZm0M8Q3G+AXqXjppYOuvqtLxfKEljhA8yg8aK8kYezMqh9XLXEwQ8Tfi373DSdrvzsU/RIKdL/Avn/CTgmewaBEfG1uUbGgN99hbaRM1y5stRebCpdcA6OJptP3iOTa21uoE3+MdOS5Tpya7B2ITRNAQrMkl6UwCrlVTd09A9miYocyMZJ71VRL1jw15ukwXtxTPTZqbUEBMM/Ie/HtNjiAl5IAIEV0DH33ljTFSJ6RlPbpp+MJ/5H4Jjjm9YM
 MsmWrgsc
 p3Qbxjrhe1o85zpE7fRvtRgwj3DXP671vbvHKZAKxrRkYRbqBi1AZYM/OjumEOudmrXFFApcjrQklasE0VRS4lNxdDIOfyTSIqVSk+RBtxs2rFXtLvWEAWECr0Lt4sQChEV7wiEwGUmAUwbNSShqlh3qw/+/t8F72ZhdJu8aki0cZvlMCAmVRljVtf1gvs173pVkFQy1GcpXFdrq2n8D0W6DUhxARYoqlO1epLt2XM9pGPwREfifzQ+NvzBCQG9hvRuG55m1QWAlveklAOSPE2H3xx7cdQ7Ijz1yrvEX2OpxGAqyqe7pkaYgrmDVbj5dHhQZrwpoc3VGzyns2hj+49EJU8KORYJdmfgfBDKALevU3VqklMAxWj9x7oBxUUYXIuZLoHDVi3CUHPKZwR7LGjXGA2zFL3tu9D60RNmCKClKZbJj688rHpbmaGzHjt/AcLqAnq6KbKx50XIxZJ9kRoNmeQ87plIB5hiB+fCCKWeSW1f7WFduapNKqCcHZOE+pAGUHsBQGGbcsTzc8VzBZhqAZ4tYEBVJr5t3bcECAjgCjyzL3a8zlcfRmcCmha6jHl0/gOzcRXq821qftUbkAW8sJCwY2eAPc2oA6kaqEsutpZUU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 11:31:58PM +0100, David Hildenbrand (Arm) wrote:
> On 12/18/26 12:25, Lorenzo Stoakes (ARM) wrote:
> > On fork, dup_mmap() clears the anon rmap of a MADV_WIPEONFORK VMA in the
> > child, leaving it unfaulted, but retains the parent's page offsets.
> >
> > If the parent VMA was faulted in and then mremap()'d, this violates the
> > invariant that an unfaulted anonymous VMA has page offset equal to
> > vma->vm_start >> PAGE_SHIFT, triggering the assert in assert_sane_pgoff()
> > should the child VMA subsequently be split.
> >
> > Reset the page offsets when clearing the anon rmap.
> >
> > Since this operation is repeated in a number of places, introduce
> > vma_reset_anon_pgoff() to abstract it.
> >
> > Note that in each case, if the VMA is file-backed, the page offset must
> > remain the same. Only pure anonymous VMAs have their page offset reset. The
> > anonymous page offset, however, is updated each time.
> >
> > MAP_PRIVATE file-backed mappings also retain their page offset, as this
> > indexes the file whilst the anonymous page offset indexes into CoW'd pages.
> >
> > Despite my best efforts there are still 'special' VMAs - that is VDSO,
> > VVAR, etc. - these have no file, but are not anonymous, and thus correctly
> > retain their page offset.
> >
> > Add a check asserting that no VMA undergoing reset has an anonymous reverse
> > mapping - as resetting a VMA which has folios pointing to it would be
> > incorrect.
> >
> > Since MAP_PRIVATE-/dev/zero is now fully anonymous there is no need for a
> > separate vma->vm_file check.
> >
> > Fixes: 613562c29fa6 ("mm/vma: introduce and use vma_set_pgoff()")
> > Reported-by: Manas <manas@hacktron.ai>
> > Cc: stable@vger.kernel.org  # 7.3.x needs !vma->vm_file check in vma_reset_anon_pgoff()
> > Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> > Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
>
> Jup, looks good, thanks.

Thanks, will queue in VMA tree! And test out the process a bit...

--
Cheers, Lorenzo

