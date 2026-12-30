Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7FB7606A695
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 08:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L2pex4tR
Received: by kanga.kvack.org (Postfix)
	id D3FB76B05B4; Wed, 30 Dec 2026 03:02:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D178F6B05B5; Wed, 30 Dec 2026 03:02:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C54A86B05B6; Wed, 30 Dec 2026 03:02:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A54F76B05B4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:02:52 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 27428A0AF4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:02:52 +0000 (UTC)
X-FDA: 85599908184.04.D7B8F9D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 6E4E840006
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:02:50 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=L2pex4tR;
	spf=pass (imf17.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798617770;
	b=nVngy3LN4Ri3LfwmfOvVB064hSPbmDyWnQo09wIYTAgELcjwhk8y/4Hjh0qshmV12vUrpy
	V7cYByqm4DfxnNzBWJb/X1ozFHl5GnQkJzyEoRV6uDN4oTP6dFqW9TaN05nGUZKhkab8hV
	Wcm85kJjBwJ7Vk2gfIY2U+/83gjwHNs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798617770;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=W/Q6c/B0Yle7Ip5MMDk+0Xhv0ZEd+c2iHcuGRaowptU=;
	b=oNv9TmANOZxuaczwTnadLoWUhwevXWdUE8FZaKV839W/g+NPRqOnRi54wpkV4jk7cfpWP8
	Qxd1w7UA9je9rqPGKBp6voNl4gt4ZSImbmMmHXGk4eYcWJyj3bA9JZvk/nf1x0riPS4swe
	gLH2hx25dklTVE+TeipsJUOZdYApfdI=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=L2pex4tR;
	spf=pass (imf17.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 58AED41799;
	Wed, 30 Dec 2026 08:02:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EC3E1F000DA;
	Wed, 30 Dec 2026 08:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798617769;
	bh=W/Q6c/B0Yle7Ip5MMDk+0Xhv0ZEd+c2iHcuGRaowptU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=L2pex4tRRZlzFFhFfFMQ27IuqmD92FpX0pry7QFy9MaZfJ2dAoy737IYPNdHW7EIu
	 4IWEvAoc0jwQVQeCSpkAqzCRM7DTNt0wWdTVIwOPx/dHCBQImCbO8P8xJbbMHXNsH8
	 e7/ID/6IM+UHQ5CcprtLPB5Y1LMIcbIVA/e65wYEhBvsWCUbpqzoGTYNwq11H4338h
	 P2OQxZo2OROSFUj3St2FgJezP9LaQ0zwHyrb48mJX8qp30ua23IA4KSIUc6KWFEtWN
	 8EdCv5g//jbcLhqeXxxokGmwYogAZ0eHQbuXreVvskNJp6wGjKLrw6GLpitik9lVu6
	 3Few2+D3nt9mQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 1/7] kho: free restored vmalloc pages on failure
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, arnd@arndb.de, bp@alien8.de, 
 dave.hansen@linux.intel.com, david@kernel.org, mingo@redhat.com, 
 pratyush@kernel.org, rppt@kernel.org, tglx@kernel.org, x86@kernel.org, 
 baoquan.he@linux.dev, catalin.marinas@arm.com, graf@amazon.com, 
 hpa@zytor.com, liam@infradead.org, linux-arch@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 liveupdate@lists.linux.dev, mhocko@suse.com, msalter@redhat.com, 
 nivedita@alum.mit.edu, vbabka@kernel.org
In-Reply-To: <20261224202839.438231-2-tatashin@kernel.org>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-2-tatashin@kernel.org>
Date: Wed, 30 Dec 2026 10:02:40 +0200
Message-Id: <179861776034.2345675.9804063641727108753.b4-review@b4>
X-Mailer: b4 0.16.1-dev
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6E4E840006
X-Rspam-User:
X-Stat-Signature: x7a8mrnfyukrawcnmgf1wyfph3mrosb8
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798617770-636106
X-HE-Meta: U2FsdGVkX1+hTtp5RJdPTOP8/JoQtsRFzHx76aORQ9PFIh22LpVwmnjB97CvVANHqgkCXzxcTJw7Sj/K0WgC+zDZklrf48+lxkO1U94krR1Pzgl3DtMaJhYvLw70rnwHQoyFqXjWd2FndtonFB1IT0mQW6U52wOsm1rasayq2J+r9mNsi4qpsH/+dvEuCF6vFXgO6R7o2zirr25/CoC1FxFLdncs2myX9nCMhT5Kx7accM1lnTn3mJB125cxEabGqixVa9M2GveFHoeaFEBJ57YK9gRPcP7JVWWP1pPfiuuk8piacrryakRnGEp0qoUJLi8uDyxnUml/hS/vqUBR3EtIRdE3LxBvhoN12tX5fhxZEBZTsEPMjCLO8uEvxi/JdGQ5JJxjX7rIGNDPpIHWsf5wMQIPlYFB7ELL9Z6pXeM9Ak+YTJwvrrVQPPLqhvKOmZfM7PXvyHLZ+DM2+T+WsVdl3KH6+0rea8hjdvbNBEEjOjj5OwfEr1dx/1tJ/LqsbQspqJZyZlmrcxeh7OQwdQVUJNCOPA3MS0qKNH+ipMrBfE6el1FZBDIlooe/mXp0FWX5bD0zRrHLYQzoFcUUZ09jxPLI3X8+Q6gCVeSxBvA0xTGBqPKJD13C1OwliAVQGvjHE/jTq9ENoEXqDZaSsUI2D5y4mseUwEOcmXnnGiax/AT39IW+4tOUmq7oHZ4lvR18r5l82qwUXVEwsFc6ZsUtFSKvhc6YbUlibUe2TyoSb1asNwujttU3y/BkpvCqMkSuR3PfzTU6g7XZDwyTDva//QgxhVvSTgjZwLjqPK0dFwTuRTVXWfa52yqPsXmuciNOIMcTsAu8hiDBY+73xuJ2XmUMx2Wk0GmnVhH7Qu9Ufl5EoCSik/QyxE3LtJaMGtGgvfXSO3tsZdujV3r+sjq312HPm1YScm1e5SsESTfddEigXnzROqFBbMSkvMOmAq+gkow+xHu4+M6fUw7
 zMtTKdqt
 i6VQ1ENGKG+fXK27zx7PdYqZ7zd3GfYR+EbjLAZM3yypXqcIuAnT2f2DQorCu9//r0CzERXcwzYQjdpxtFFGVW6vnX72qzZc4MIFR8KapvrM6ei4n6/e2YZRR0MWko/CMBET4K9h0IhG8dKmVpy5Igzu6FBa1A57rkydmNfGNlaqKWSZDStEs/J+ahzwx1Q06ChZLLsW78SPLaZFOKhIuHKtE3LRxquiGxe2iVHljG/wCf8riqkzVcn2x2oGju9DjYqWB7u2HGqs5mUYzcdw8x+DsMpUca5nFzMYJ9rJDHjwxrFRmY8geXqO4H1X9QsZclsRixflwr2c0ejb1Xqy+PIJicqyOYSXdprpmMGaQCEOspEJ6q8V0DH8Ej5MkTiqADyam0Ji6wAj5hBRu/Mi1Rn6djvgaGZ3K3NtF03PTIGZnLBx06shkIwBGdyR3VkWU4N4duRFqkUp6C+8kGGyDGs0NGtG0lmdI4d/dxmigrwi2MmT0SyOA85zRzyDSTPPgjuuh
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

> kho_restore_vmalloc() can permanently leak the physical pages backing
> an entire vmalloc allocation even when the handover metadata is valid.

How metadata validity is relevant here? ;-) 

> It restores all the pages before reserving the virtual address range
> with __get_vm_area_node() and populating the page tables with
> vmap_pages_range(). Either step can fail under memory pressure.

If we have memory pressure at restore time we are fscked anyway, so I
doubt the importance of backporting this.

> Restoring a run clears its kho marker and sets each page's reference

A run where? ;-)

> count to one. The error path frees the array of page pointers but
> never drops those references. The caller gets NULL and has no mapping
> to pass to vfree(). Retrying the restore cannot recover the pages
> because the kho marker is gone.
> 
> Call free_pages_bulk() before freeing the array. Release only the idx
> pages recorded so far, since a later chunk can fail before the array
> is full.
> 
> Fixes: a667300bd53f ("kho: add support for preserving vmalloc allocations")
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> ---
>  kernel/liveupdate/kho_core.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 055e0fa3e6048..f185cf24f7d98 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c
> @@ -15,6 +15,7 @@
>  #include <linux/crash_dump.h>
>  #include <linux/kmemleak.h>
>  #include <linux/count_zeros.h>
> +#include <linux/gfp.h>
>  #include <linux/kasan.h>
>  #include <linux/kexec.h>
>  #include <linux/kexec_handover.h>
> @@ -1575,6 +1576,7 @@ void *kho_restore_vmalloc(const struct kho_vmalloc *preservation)
>  err_free_vm_area:
>  	free_vm_area(area);
>  err_free_pages_array:
> +	free_pages_bulk(pages, idx);

Does it work if we jump to err_free_pages_array from the middle of the
loop that restores pages?
Even if it does, it feels fragile to me as we rely on free_pages_bulk()
being able to actually free KHO pages.

-- 
Sincerely yours,
Mike.


