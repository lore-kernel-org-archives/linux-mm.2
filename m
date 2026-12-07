Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E027F606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 10:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5YZRvJF
Received: by kanga.kvack.org (Postfix)
	id 98DF86B05BA; Mon,  7 Dec 2026 05:48:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 93E6B6B05BB; Mon,  7 Dec 2026 05:48:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 853A66B05BC; Mon,  7 Dec 2026 05:48:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6BED26B05BA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:48:20 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1016B8094D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:48:20 +0000 (UTC)
X-FDA: 85516862760.16.3164C3C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 586611C0004
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:48:18 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m5YZRvJF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796640498;
	b=s5Kt2vRwgVRM31pYNwrk0AApVJQVfxsso14lJGT8AOBA2dh/SVj1GajILip9R+Bxu2esFT
	nUUVD7LC+ODbhFzI5wtbEVOQdOoqsUE9DTxRkOwrIdFq878fGtBvIY2XzGqI65gkBt2Hvq
	4TZsu95/JHCW8KZXKD2u6AT4JScPQHI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796640498;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=clxiQOmhcR2pSa3x7EznWScrN41+WHU3AeNN9yttRz4=;
	b=0egMMjTdeFwQ5zj4SZYsVsKPIgrrRsYyZgMYPBlppLQMVV3CiMaBJEspmueh5VXL3d7Llc
	iqIyq8SfZfzwp11yAt08+bJIT2TfxqFbQuH9/CTNSkRUmAZQA0cFkQAEsGVcZKn+nhd423
	MD6Az9rZyZspq8TWLM3teF8bnDy06R8=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m5YZRvJF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7CC6343E89;
	Mon,  7 Dec 2026 10:48:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 912B51F00936;
	Mon,  7 Dec 2026 10:48:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796640497;
	bh=clxiQOmhcR2pSa3x7EznWScrN41+WHU3AeNN9yttRz4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=m5YZRvJFKGj/Ex6q5SN9P9c3cYVjFY76hT6pyVBwslzi5oH8fG+fpLEqnMDhSqkBy
	 hcSoFzBI1eeDOKrEf5TVwBLDIxN8CNdrlYRUhLI4lSG+kQmseFFthX/3uSFhYVaZ0G
	 n1KrL0cEB/QdWrrdOqGcrNEr/QGzOpaWx49WUWFeqshceQCeF9AdQMUY8itghVZ/DV
	 DTAjjROsDHgFsXE3/OgvZzIMtAb5KXPtI0RMb1qbhehL0WCJWdOTJxD+R1LGQCLQXD
	 vEJ2oZYy8ge4Bd7LveP1/fZY3fJiRzCf2fl4peF7LzLbBHf44XU3REb6Uq3UCPzYYm
	 nIiqFIY50L8VQ==
Message-ID: <09080fee-24c3-4c76-a912-48cc6496b608@kernel.org>
Date: Mon, 7 Dec 2026 11:48:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: drop oom label in do_anonymous_page
To: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>,
 David Hildenbrand <david@kernel.org>, "Liam R. Howlett"
 <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, kernel-dev@igalia.com
References: <20261207-do_anonymous_page_oom_label-v1-1-de9bb3db3815@igalia.com>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Content-Language: en-US
In-Reply-To: <20261207-do_anonymous_page_oom_label-v1-1-de9bb3db3815@igalia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 586611C0004
X-Stat-Signature: fm3kqygbhhrahujkatt14inyemc5q4dn
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796640498-372027
X-HE-Meta: U2FsdGVkX1+zOOAyFhEAR3ra+ePh7g7xc/8WtAjaH+FHnM+Bb8QR57E2qhz38qJEo4+a4vdU0WCwro0wvrGRwRNiYA3LSrVMFo3jBALWtOkqE6u9q16iEPyz5HR/dfJbxbb/+MI6+gS2AwKheFTJyaeXC92AyhkKUpKx7x6R5YjVC1XgTG2RiY7Qjd0/QMO2KBCI92G5yml13CbrDH/RlEWuAK0ag+USiWaCVWHBTPr91GMNPJBLhY/1CGz9DBy23b+csvC9NXY+ck3j5G3VU2gzGuGt8z0TmNYt975awRwfkLTAnGh6CvkxqC/hgm3fyyU+Ib7pfN1Oe0Z9WrweezwHF6MGfhA8lsPxpKntp7qFpVmbtSPfYLQaaDMtx+wISpktdKO3SXkia8ZXadPD5vm4VdXWcwsKlU+swCduPNaz6BXYSnJ4QHglSPaZ9bzkJFAEHVE2GexL/V2xtBmLY2fbdXEwoVX/gAf9DnzdZkvHLHyCcO0oz+7Vdr2ZyBm1PHY4WICu1mfcG87By3QvbIeD03ytYDTmuI7H3Y2uhx3brxdyBWbjOwzmbJTiwD0iheyoXHWYWDyUi+ob1jzKFmvQZVf1FaHvxMIHBYQNpOToPF6ZxcuWjYl0qfK9nNQtJL7BtXEDhXsOz/4rqZla2bQIwt08mxT39U6RRLYc7cvdnjJGSRUnajMFlzGI9acTylSUATZKbuqVfL6fN5J50BXJkGMDd3gTQoGTUrMXBmdOUdLDcVNB9R/N3Ln6zQc1G7UlaN/79u8d6NyK5ha03YUXfA7Lj/hIAHlYLtgon8glwWjSQ609IdaEgm6BcMirz7cR8IcUu4vK5xfIgcQPTIktn1/3WTMRVXOmresHwbEPe52N+pKBRM/0U4qo/OqkJoVtGfD0/bBd5Zo0UgivieJHzoMsqYqDLceNoDgeOsXLB4zjIun562zGdwOJToBiQU+48k8sbaEw1FCbHtB
 BcKVSNR/
 ujLxCbomc88thVPqyBVdMdlk3rC/57CQJ2CERaRgFBGdw/fJfBDTFiqcaAf4aiBlV0G/laJXiCM+XF1ukUQkBUUsy0SvaVAnw9/SNTRX/VMv3VJXDDD5bVnX5Ax8EqD00V2SrwEjOXAHdWed/5bKeWlgzOXDQhTC2sSUhB/mb+zWgDs3LePMyQVJGcCumLSumJRXWz/7gzRQtFtmfn35C5We17zbjGh8rOM4VfjPtvBC3LT9C+q5GpLpWxYkAEq2RNz3e+qc5wA7ZD7VS8bSuhwPYmARz0qyqOLVQpUrsrMNKSlTuI46BtiELoUQIU2qxIif2P24/levcAsnbj7Kn4fvK4W5bthmaqNi+ZI0Y9L0Bv4aokfoZOjxrTMCKxPUnQFvQM933csJSMYXykq1rlM78+a9KrCMWR1c3NvqIBUuJQlczn1YCgJb8wAiaYbqLh8cBL9TDOwLKqdO4yBK3d9nB6q74y+LDc8K+T2O/8aB1KhjFNC5nO8FkWx8Mixw3t8ZNPYQDFOF0536sFHId/uVAgkF/SJWuX4glaIwzhwr3yXHlNLoX6dmKmoUhIgR/CFNoRcVrVkYISvMCNAylDieOsbeS3O9GBaN8ohQqzK0OPnU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 11:31 AM, Thadeu Lima de Souza Cascardo wrote:> Commit
085ff35e7636 ("mm: memory: move mem_cgroup_charge() into
> alloc_anon_folio()") dropped the preceding oom_free_page label, so there
> is nothing that continues into the oom label anymore.
> 
> Commit a373baed5a9d ("mm: delay the check for a NULL anon_vma") dropped
> the other user of the oom label.
> 
> So simply return VM_FAULT_OOM directly, instead of jumping to a label to
> do it.
> 
> No functional change intended, disassembled code is the same.
> 
> Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>

Reviewed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>

> ---
>  mm/memory.c | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)
> 
> diff --git a/mm/memory.c b/mm/memory.c
> index 124b816b066c..3aa89d9d1807 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -5616,7 +5616,7 @@ static vm_fault_t do_anonymous_page(struct vm_fault *vmf)
>  	if (IS_ERR(folio))
>  		return 0;
>  	if (!folio)
> -		goto oom;
> +		return VM_FAULT_OOM;
>  
>  	nr_pages = folio_nr_pages(folio);
>  	addr = ALIGN_DOWN(vmf->address, nr_pages * PAGE_SIZE);
> @@ -5658,8 +5658,6 @@ static vm_fault_t do_anonymous_page(struct vm_fault *vmf)
>  release:
>  	folio_put(folio);
>  	goto unlock;
> -oom:
> -	return VM_FAULT_OOM;
>  }
>  
>  /*
> 
> ---
> base-commit: 7591a647c7f31081a71c7092c2529b0dd36cd016
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-new
> change-id: 20261205-do_anonymous_page_oom_label-bf4a9b85a852
> 
> Best regards,
> --  
> Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
> 


