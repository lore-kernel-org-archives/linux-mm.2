Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A8B4606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aF8tMrTy
Received: by kanga.kvack.org (Postfix)
	id 467B06B0652; Wed,  9 Dec 2026 21:51:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 417DC6B0655; Wed,  9 Dec 2026 21:51:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 30B096B0656; Wed,  9 Dec 2026 21:51:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 0B31E6B0652
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:51:22 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7BE9B1205D7
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:51:21 +0000 (UTC)
X-FDA: 85526547162.30.E7FC1DA
Received: from mta1.migadu.com (out-135.mta1.migadu.com [95.215.58.135])
	by imf23.hostedemail.com (Postfix) with ESMTP id 16E4E14000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:51:17 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=aF8tMrTy;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.135 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796871078;
	b=TQZEALxwxFQGBlSJWRBzHttiurBs9VnR8NgV5YI1A6QKSRWgoDA5euAAjsysDOs/s3euLa
	54zgnljXq8VrZ85rOZXoPkdkB6nHuuQ7CgQmFMzyHmpuLXgsXhcZyh5pMhCkE2BxJL/02f
	UNvfRoWt1sZNxkCtp79TIFZeucDAGuw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796871078;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uu0yQ/tmpGhDqRez7ylaoTAmQGSr/RqjD0b5zwB3RIQ=;
	b=zwXiUvvNW8+weiyguFHAr01+nITT2oniJX7F+OGSTT+f79myYXeQhCMXrJfcMPXvC9Ka3G
	3dm6pHzyLc+JzTOESWkWAl54LXJuvo27DmfNnWqeUUBW1cApmeTPGdONAzCzU3mRxoARox
	7T5Bt73Mx+TBfG7uazAv/lfD0/NjU9E=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=aF8tMrTy;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.135 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=8dYCVXenlKa5eNVBJIOrJnHqOUpfAG/Ecg6JpFkLVWI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796871070; v=1; x=1797475870;
 b=aF8tMrTymz/vP9k1M8O4Rqn8oNHUEbvKP6bjoHdFFNamDr0/UsGgVHEwiTcrNQpwn7q1eJUm
 g5hfE9ji084TSJCq/9HBcJL86LfWq5DyTZ3GVKEN2lUChDavON6DFM16R8JoITP4UTgL69uWh4M
 VdI0pMkxuttbYPvIDjOcfYDI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 19aaa75cf286f164;
	Thu, 10 Dec 2026 02:51:10 +0000
X-Mizu-Trace-ID: 19aaa75cf286f164
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] mm/hugetlb: preserve HPAGE_RESV_UNMAPPED across VMA
 splits and mremap
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210001916.129189-1-wujianyue000@gmail.com>
Date: Thu, 10 Dec 2026 10:50:57 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>
Content-Transfer-Encoding: 7bit
Message-Id: <B9EFEBD7-9416-4570-9D67-2E526C9CB675@linux.dev>
References: <20261210001916.129189-1-wujianyue000@gmail.com>
To: Jianyue Wu <wujianyue000@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: kbx73h9kwc7zduh8f1u9emqcjuppdfwm
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 16E4E14000C
X-HE-Tag: 1796871077-331266
X-HE-Meta: U2FsdGVkX19tOpAT1o2xXKzBikUIvw44vGChKedV88tMwZdHrpVb8/fjmb/Q3+ZdU0CPJSJfOvZQm9EXz74HzjKex8imVZ+8Sqv5sxNxR9/xon0kVIjKLzBRx/qT8XpQud0EQI6TBhI+peWdxriA5YNj0AaRvdDaTqzD7SU3hCJ76CUfdwvuj+6xmRlkRwOi6Z7OLuQOgtihZs1UuDqFmbi1RKsLU/l7LusrPA/oiw5XGSHZjK9RWZ+2Ef4gkoOvPUxM2gUZ7XAQtxem5+7muRPi97GzwG9lkVqZ+/NzrXDEG5lpkNz0p46Gy091LHDY0un5gQpUbAwCZDoItoN2SXomHQd+4Icn2IBDCISbD02Li/P4rcqhF38zfEaRGhF3rJWG+/dTJFebAb/unl/JAd5pNV8DNu0fwgoe62X4bBnuV1S4P0xTiY70MEt2V7QbvH1pYgaNBikaXxr2tDygiHvz18OzILfmMPAL8SxCKh86ZCBkJyG2H8QxyoauXN1VWMdMqS3GVEcGEC5Kn4T90TdtmjpLS1fRAmMyycgpVwPiFhT3gFI4wDOtyUzN7kySsXi/nfBYiGrooneGPbP6oBJrWG692rooimXBh8Cgl6Q76UhJ9ksynLQ5OQkV0QryV/KjIwLa3nduVykySJFoF6Jfj6iWd1lsnFF7xm+M/hOpmk5EAcuG6dUsig55vPdupIhHvomquf3Rqz/SzXE4kS2a8dHDno5Oj2QAUmM4pJgnz8NkSwYhkYBihwDEUP2MJPfNci/pKM8k2ct6ytftTp8Pbv3ZJbtPoAFffIIoSgQrMLfbvQVK4yIVhKbSNIAZX/3XiAj5JbjlIPpi3BpmbijFgu/d7kQFkpgKuHwLcqb8u18ZnONvsHkaGb9nMoe3YMXjzWv4KvbxNCmV/axMvy9hbVY5HUxmkDuboEVaZ5FEle/7MhE8s5z3PJbrgILAT8ZfDsExN46WdR+lcdq
 YWlj9s4H
 uh3cALoZ7fS2cizDST3GlsVf/LL14rcAwPd4eDNZjbozn169/9Q1ScVPhbF3m2XQwXpXfgrxwL0i94838cqZ/p90hw3T3E4RFXtuGco1iFTqJ3kGChOvnGl0fkwajbuDnMqOSgq3oMEGKDTx+r4p7dTRPp4Nxa6Hl0LxfhHdIb11110ZvVNwjvvL+AIRcxREM9iREBag9ZkIKvZSuGFKK6U6qPSe/Un38d6rkDy3uokQww+cAqwJxO7xHCWYXrymfeykcysb6kLfSeb4ilyGhKqJQiHxFhEaYPrBnZbuoQIeFyj+oG3dQavFiSfb/Q73o+S5+0aTOgYrRY5SMdA+bF+FKGD+IvvABppOasOLPwvfegryNA1JO3qrgkL/DVeR8ZhkSclJ/FrM0hbCLOI1xg7o9EhCfwg8zwq5EwBs9r8KmHxJC+jzslZoRBpexxamQVR7DV3d+v/kq6v+GZbjuhe1pAdylnpbnmVYD1dUTv2e3/gqsEPp4caetHqtfcb13D0cu3HCNEavlyBSF0QG8Otji9435XSjbYV8O
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 10, 2026, at 08:19, Jianyue Wu <wujianyue000@gmail.com> wrote:
> 
>> We usually don't put this kind of info in the body text. It goes after the
>> three underscores at the bottom.
> 
> Thanks, Muchun. Andrew, could you drop the "Based on akpm/mm-unstable"
> line from the queued commit message? The original mail already has a
> base-commit trailer after the separator.

Merging into akpm/mm-unstable does not mean it is merged, it is just for
test. It can be dropped anytime. So you still can send a new version.

Thanks.

> 
>> The comment should explain why instead of what.
> 
> The diff below explains why both paths need the flag. It applies on
> top of Andrew's queued vma_test() changes.
> 
> Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
> ---
> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c
> @@ -4979,8 +4979,8 @@
> 	i_mmap_assert_write_locked(vma->vm_file->f_mapping);
> 
> 	/*
> -	 * The reservation owner can unmap folios after vm_area_dup().
> -	 * Copy the source VMA's flag while holding the file rmap lock.
> +	 * The reservation owner can unmap a folio after vm_area_dup(),
> +	 * leaving the new VMA without the flag that makes faults fail.
> 	 */
> 	if (!vma_test(vma, VMA_MAYSHARE_BIT) &&
> 	    is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED))
> @@ -5368,7 +5368,10 @@
> 	/* Prevent race with file truncation */
> 	hugetlb_vma_lock_write(vma);
> 	i_mmap_lock_write(mapping);
> -	/* Copy the source VMA's flag even if its PTEs are empty. */
> +	/*
> +	 * The reservation owner can unmap the source folio before the
> +	 * move. Preserve SIGBUS on later faults in the destination VMA.
> +	 */
> 	if (!vma_test(vma, VMA_MAYSHARE_BIT) &&
> 	    is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED))
> 		set_vma_resv_flags(new_vma, HPAGE_RESV_UNMAPPED);


