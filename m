Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 447B1606A687
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 17:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJzPZb0+
Received: by kanga.kvack.org (Postfix)
	id 513206B05B2; Wed,  9 Dec 2026 12:39:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4C90D6B05B3; Wed,  9 Dec 2026 12:39:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3B26F6B05B4; Wed,  9 Dec 2026 12:39:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0F75A6B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:39:53 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B7417803BC
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:39:51 +0000 (UTC)
X-FDA: 85525157382.04.D021E66
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	by imf11.hostedemail.com (Postfix) with ESMTP id C5CE840013
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:39:49 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GJzPZb0+;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of urezki@gmail.com designates 209.85.208.54 as permitted sender) smtp.mailfrom=urezki@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796837989;
	b=1C5FsjWq0jx+WIk4bEaFhL5zUJhkizugrb6xJ6NdGKOMmYT6m1LoQnIB9hEbkpan5KTsx0
	7YttF1IL1+NOTAq5Z/jnDGs27GDLDsD5JAswohtq+usH7nGdZb0uyQ0AeHgO8XIB7yBEMQ
	JgN7WSkety8+/JUQiVaBOd3zHFldRfg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796837989;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ae0uwivZ15WaiCeF9CiWACjDbP9j75qX3+rG2/rsoLc=;
	b=cqWrzfhFY9cWZTEIOguqxGLTcmKsVkqYNlN2mdkk75jIKT8g+b1GFCr7vY4DTSUfhcbch4
	nMYGVeAvaws+FjKvKprlvG/d04ROES19VEaZA8YjrNYsUIq/uKKyoIxgS7QxNDXEFw7Ie4
	waEgSIxOcpJs2d8xIZWgr/dC1uc+ry4=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GJzPZb0+;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of urezki@gmail.com designates 209.85.208.54 as permitted sender) smtp.mailfrom=urezki@gmail.com
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so1230208a12.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 09:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796837988; x=1797442788; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ae0uwivZ15WaiCeF9CiWACjDbP9j75qX3+rG2/rsoLc=;
        b=GJzPZb0+fFT3JTFqEKBY6NFYCl85n+o67xWWLpv+cWpuvkIeRNnVEmY9YbTi/Bupuf
         KsZtkTzHQsUIp2Ivog7ZCckYks/M27Mjv6mVBargpxZ6+s/5Sy+6HMdj25IGP9PqybOo
         WTfUqrsaJbaNl8KMhRFl3UzXKbOxal59EazcREs9KehleppXx8/yStEC2Ta4YpFpa7RT
         jk+BI7W9ttfoMgtRyt37TtqpYHVGdXQw56bFLYzmyxlCbHren5y8fos1IQq6+FAGPKeH
         IDgfwo7tKrke+JwzHUEUfOS8hEUSxT9rRhbKwqSu5fDvJQbambS4wK2V/zpJKQTAoZvZ
         SBlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837988; x=1797442788;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ae0uwivZ15WaiCeF9CiWACjDbP9j75qX3+rG2/rsoLc=;
        b=S7lkngX1mE1N7H10QAA3IAXJc46qkiLh94lJzB1t8aVzubhGspFhZD/CzjZ7Kb6qMF
         Z0l9DDDPWGakHQIcY20Uit4GDcdAvtSDTczCIGNMOyw0VhkRHCcxHVHMnuEZc7yNrvjQ
         kWmZkvdGuxIfTCkJX/OUpfTTsWi1UM3Y8mX0QfL0iU/RzKLkg7eM9wy1BwmaAqTfiXyL
         VsmUg28AOzJ84fyK771qp+jTD9beOBEFKskwN2vKBhiwCI8UySj6B4U5MLmwxHXIe6FS
         jc9uoSdu1sBkQ+vtg94+XBaPzGb0Nseq6uL9uXZ7WUojPaYDcGHpQ7cKmNhpvNk6X7t/
         JImg==
X-Forwarded-Encrypted: i=1; AL+hErESUUz/RruUpOM7dgjju4+c0Q+lg0fi9Nns7LLi2zEFtu9UDGZxJKSxQZMLXi22PSO+OweMqycdYw==@kvack.org
X-Gm-Message-State: AB4q+uHwV4RvZlI5vXhWUice0fpVAlJn/CaDX0dYgDYyz+0cdc5K3IwT
	prqZt80j1XopJQyCXxheoSDf373fXXPXaCJbuw4zotvtWNm5whrfMVKF
X-Gm-Gg: AZFdTZfmLuB3oSG6kVFyTveBWQ3o/ArIIRJGL3M0+rHyMCjPDZRhNc0nzPMQkmpg0So
	Z9I4rR+N32O4IVDLIInDMsWaTdN+ngZFaeVRGzkB+gcO/xhVm9xSkRoEVlkshGZw8V7gvvdeNWU
	FULa09KQ1PrNrgGvDMbmKJBl6RS+AtjOwVsQzotzvE+hsh8XoQL0V9mVMAdrQ6qBzPSRNJ52QGc
	rzN+XS9tUufZCycOa7ENH24efAA0CF3whcLAH0efKJ3tF8j3FFrXi3vh0QxabzYIPQbs7eYu804
	JOihxQ1bwNTS9DF3OTfrt54j+pb1UdnuErFTgvnoa9iscWNqQwYgy+uRL/j1czDwCckmbbbudHQ
	bUexnx9elp7pIR9i1h/mM+XhbycIfwZQCGcNFkfoQ585by8F5vNQbq8kwMN3RplpBAjllLW7llr
	yCoCfyu57dZp6jB4t6VtZ5HpYg3upa0pDk86pOT5BIduy4eQEaA/0BE9DOe4JNlnHRxDJTw/u4l
	OjyOL/9NApAZ+eBLcrhnE0Mtd+JnH6Ft2JjL+WSi+GJb5ZLAR7u2Fm55QSrQHJPGfPo
X-Received: by 2002:a05:6402:1ec5:b0:6ba:9b13:1726 with SMTP id 4fb4d7f45d1cf-6be65f9e612mr1978284a12.16.1796837988083;
        Wed, 09 Dec 2026 09:39:48 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66660a10sm894701a12.26.2026.12.09.09.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:39:47 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Wed, 9 Dec 2026 18:39:45 +0100
To: Hao Ge <hao.ge@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>,
	Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>,
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>,
	Christoph Lameter <cl@gentwo.org>, linuxppc-dev@lists.ozlabs.org,
	kasan-dev@googlegroups.com, linux-mm@kvack.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v6 07/10] mm/vmalloc: undo what a failed
 vmap_page_range() installed
Message-ID: <axmSYSASzxsGQLou@milan>
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-8-hao.ge@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203092728.157806-8-hao.ge@linux.dev>
X-Stat-Signature: 3eypps65wkyc37thew713xzpy3whi3kz
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: C5CE840013
X-Rspamd-Server: rspam07
X-HE-Tag: 1796837989-235483
X-HE-Meta: U2FsdGVkX184xzQdCk6FzxKx1Cr+sfMo2jlib1z3vRzOXV97pdFW2sdXlLNk4VeqN7vm4/00E+3Etb0C5s/x6NZYIOZb4RYqE5E4wIGSkS6Rw/GKu3nszXqMCOnj44SkFhogcVLQo/X6xtSezyJBLr2OsyEHKr9Lo9/Wyh+cYUW/eZtFHD7yAMrhLf+oweMOEHo7lv83GiArbLbUfUtF3KA9NIM3YKW2VaQG2kUFJ4rWfPOYSsCc0Ci7FWmzTePsUk4f8Pc65udZFI5fWSd+b9q6VCReuPK4NVBRXxpS6hcqooYfYKhRaJnoZpaqQn6vp9dnb8fATEWysEPRBgGTn/du/WYQRyqjYFCPFECa+Bhkbr7Bv/8iZgg6UzOTkOVQySEroWHbxCXoJ1SNHAp+kb2uTsiPWgq2V1FH1kyFIDcUwdSvPHJH/xBJf2M23x48jrAnuFD7e4rQW1j3t/trzLQ5GDAWVJVj8Hr/x3iN0h/kp0rOeBtHe4VIM2SkiHRkyKV4mpND+uOixbnzYRHrU0LmBOaB4fyZcxADUHVU+VQkFKlOLAowgHPf5Yj84HKbQaeR39pl20cyEb37eAY5GcZFvyosAMUrO5j37Kr5MRm6fYfwmD8r/2O7q0tmkpctgB4Xi/eZfH05TYRKeaIW5Wok8QBcY1EOZfX7yAd1d3e8g/9naY2eFF2Q+uT6u1fV4rq16PQSrinRiQIJzM/YXE9riywPhcduyAbLCV0q4mjM5PjtQ/PbgYgDsnIwOLiLTVo+yKOdTYOVGiQcl46b4evMYEbQbx2GORz3UTxAB6O+VJba5AuU6mfqWACZd6JpFTsAJBPFANUCNHO+krNop+16wT6IGpSKA73KYqORNeLkQaO5xjGiU2NurxBMYpkJi5Jnf1Aga6cVNMZLl4jkBgvMAuFWyKT4w1Fu8pE/0AhRmMCpsn2N+3AUZxpxAQd9h0TSEO4u3apjeMm3BxI
 8hIefie6
 d3TdaYmof83YfHgeBSsPB0TqyQm3s8z8v7Ud+BDxwNwsrK/LCO+VipCs3tC+Y/O4bOyQbfL2sH1GOyf9GXknKY1OZ8RyXxPiwBAjzQ5mee8OA4Or4VtRhnsk2mmsCTqV3JDBM+W7UI67ciYhtubVSFnzGXQCuNvnnT7URXUpbTO/g9rbfLPLK2piQ7bhKlPdW60EqSKsvB9BDa1KS1S43Q8HfQRVaz7drAHTCDDCKgc4pVRL2uZXvs6wz3fmikfMiIxzkQg2M23s7qwnu/fbu6gJRLZp2sF5iUmic3j/xEGCnBP4DUfroyapHUAVLJO6Xr2yzYlxm5qp0AU8XG7E1vRIH5GCUODhj0WLmj3PFAZxWk8NTwbnzk65HPHqwPLrV2c30M826goOlVPzKc17RV9kRYoJOBnRF74ersuKWjBfw1mkDNhXDetsvycTsJP9ynJDIC2htXVlhihqDFZ8iOa3HkPr17SssOGGUmD7XT5GsC6JafW1upT+L+QqVj5OxCPgdANOgQzc6UPDlpeNHQ2cJdVFjGHXw+9BjdsqUTVRoaaQhxWzlk9EZsVa0O23lW1uTubVs+LclIBfWhPf+RbB6LHp6SNW7WxYLPPxsUPFgsI3ZFf4GBDN8ejaOuoK6MGt2hmxtVmqBt7q8ScpNjHJCW9TqYZvXCaV+VWxndJOWxHsKuWeK+NNSMDJqobZO4U2IYqyk3YkmnwaUUjhNyUwzRDnnzO8CzqnQaDhNpn76cge1J67YbqeCJFe4dRgjutum3QE4IAQcVLgyHXCMDtvtvcJwlYimXGDlTSMAsTyxAOfLtt9OmqBY3Snih8dD6rtTerAUMgG9+pAkH4LxQ/xk0w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 05:27:25PM +0800, Hao Ge wrote:
> vmap_page_range() maps a physical range for ioremap and arch setup
> code. The walk may fail halfway, or the KMSAN metadata may fail
> after the walk, and the PTEs installed so far stay behind. The
> callers do not agree on who cleans it up. The ioremap
> implementations free the vm_area, which unmaps the whole range,
> and powerpc calls vunmap_range() itself. The arch setup code that
> maps a fixed PCI_IOBASE range either ignores the return value or
> has no vm_area to free, and leaves the PTEs in place.
> 
> vmap_range_noflush() now takes a mapped_end argument that tracks
> how far the walk got, and the error path undoes [addr, mapped_end),
> never past the failure point. The PTEs above it were not installed
> by this call and may be in use by somebody else, clearing them is
> not up to the undo. If the walk completed and only the KMSAN
> metadata failed, the whole range was installed by this call, and
> all of it is undone.
> 
> The flush_cache_vmap() also moves after the error check. Flushing
> a half-installed mapping is pointless, and on UML it is worse,
> flush_cache_vmap() there is flush_tlb_kernel_range(), which syncs
> the PTEs into the host OS and would leave host mappings behind
> for a range that was just freed again.
> 
> The undo paths use the new vunmap_range_nokmsan() helper, which
> flushes the cache, clears the PTEs and flushes the TLB, and leaves
> the KMSAN metadata to the caller.
> 
> All callers are sleepable, the teardown passes can_resched = true.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-178439@kernel.org/
> Signed-off-by: Hao Ge <hao.ge@linux.dev>
> ---
>  mm/vmalloc.c | 72 ++++++++++++++++++++++++++++++++++++++++++++--------
>  mm/vmalloc.h |  3 +++
>  2 files changed, 64 insertions(+), 11 deletions(-)
> 
> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index dcf3ddc0c6c0..0f2b50ad1a7d 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -188,7 +188,8 @@ static int vmap_try_huge_pmd(pmd_t *pmd, unsigned long addr, unsigned long end,
>  
>  static int vmap_pmd_range(pud_t *pud, unsigned long addr, unsigned long end,
>  			phys_addr_t phys_addr, pgprot_t prot,
> -			unsigned int max_page_shift, pgtbl_mod_mask *mask)
> +			unsigned int max_page_shift, pgtbl_mod_mask *mask,
> +			unsigned long *mapped_end)
>  {
>  	pmd_t *pmd;
>  	unsigned long next;
> @@ -203,12 +204,15 @@ static int vmap_pmd_range(pud_t *pud, unsigned long addr, unsigned long end,
>  		if (vmap_try_huge_pmd(pmd, addr, next, phys_addr, prot,
>  					max_page_shift)) {
>  			*mask |= PGTBL_PMD_MODIFIED;
> +			*mapped_end = next;
>  			continue;
>  		}
>  
> -		err = vmap_pte_range(pmd, addr, next, phys_addr, prot, max_page_shift, mask);
> +		err = vmap_pte_range(pmd, addr, next, phys_addr, prot,
> +				     max_page_shift, mask);
>  		if (err)
>  			break;
> +		*mapped_end = next;
>  	} while (pmd++, phys_addr += (next - addr), addr = next, addr != end);
>  	return err;
>  }
> @@ -245,7 +249,8 @@ static int vmap_try_huge_pud(pud_t *pud, unsigned long addr, unsigned long end,
>  
>  static int vmap_pud_range(p4d_t *p4d, unsigned long addr, unsigned long end,
>  			phys_addr_t phys_addr, pgprot_t prot,
> -			unsigned int max_page_shift, pgtbl_mod_mask *mask)
> +			unsigned int max_page_shift, pgtbl_mod_mask *mask,
> +			unsigned long *mapped_end)
>  {
>  	pud_t *pud;
>  	unsigned long next;
> @@ -260,10 +265,12 @@ static int vmap_pud_range(p4d_t *p4d, unsigned long addr, unsigned long end,
>  		if (vmap_try_huge_pud(pud, addr, next, phys_addr, prot,
>  					max_page_shift)) {
>  			*mask |= PGTBL_PUD_MODIFIED;
> +			*mapped_end = next;
>  			continue;
>  		}
>  
> -		err = vmap_pmd_range(pud, addr, next, phys_addr, prot, max_page_shift, mask);
> +		err = vmap_pmd_range(pud, addr, next, phys_addr, prot,
> +				     max_page_shift, mask, mapped_end);
>  		if (err)
>  			break;
>  	} while (pud++, phys_addr += (next - addr), addr = next, addr != end);
> @@ -302,7 +309,8 @@ static int vmap_try_huge_p4d(p4d_t *p4d, unsigned long addr, unsigned long end,
>  
>  static int vmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
>  			phys_addr_t phys_addr, pgprot_t prot,
> -			unsigned int max_page_shift, pgtbl_mod_mask *mask)
> +			unsigned int max_page_shift, pgtbl_mod_mask *mask,
> +			unsigned long *mapped_end)
>  {
>  	p4d_t *p4d;
>  	unsigned long next;
> @@ -317,10 +325,12 @@ static int vmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
>  		if (vmap_try_huge_p4d(p4d, addr, next, phys_addr, prot,
>  					max_page_shift)) {
>  			*mask |= PGTBL_P4D_MODIFIED;
> +			*mapped_end = next;
>  			continue;
>  		}
>  
> -		err = vmap_pud_range(p4d, addr, next, phys_addr, prot, max_page_shift, mask);
> +		err = vmap_pud_range(p4d, addr, next, phys_addr, prot,
> +				     max_page_shift, mask, mapped_end);
>  		if (err)
>  			break;
>  	} while (p4d++, phys_addr += (next - addr), addr = next, addr != end);
> @@ -329,7 +339,7 @@ static int vmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
>  
>  static int vmap_range_noflush(unsigned long addr, unsigned long end,
>  			phys_addr_t phys_addr, pgprot_t prot,
> -			unsigned int max_page_shift)
> +			unsigned int max_page_shift, unsigned long *mapped_end)
>  {
>  	pgd_t *pgd;
>  	unsigned long start;
> @@ -346,11 +356,12 @@ static int vmap_range_noflush(unsigned long addr, unsigned long end,
>  	BUG_ON(addr >= end);
>  
>  	start = addr;
> +	*mapped_end = addr;
>  	pgd = pgd_offset_k(addr);
>  	do {
>  		next = pgd_addr_end(addr, end);
>  		err = vmap_p4d_range(pgd, addr, next, phys_addr, prot,
> -					max_page_shift, &mask);
> +					max_page_shift, &mask, mapped_end);
>  		if (err)
>  			break;
>  	} while (pgd++, phys_addr += (next - addr), addr = next, addr != end);
> @@ -364,6 +375,7 @@ static int vmap_range_noflush(unsigned long addr, unsigned long end,
>  int vmap_page_range(unsigned long addr, unsigned long end,
>  		    phys_addr_t phys_addr, pgprot_t prot)
>  {
> +	unsigned long mapped_end = addr;
>  	int err;
>  
>  	if (WARN_ON_ONCE(!PAGE_ALIGNED(addr)))
> @@ -372,11 +384,26 @@ int vmap_page_range(unsigned long addr, unsigned long end,
>  		return -EINVAL;
>  
>  	err = vmap_range_noflush(addr, end, phys_addr, pgprot_nx(prot),
> -				 ioremap_max_page_shift);
> -	flush_cache_vmap(addr, end);
> -	if (!err)
> +				 ioremap_max_page_shift, &mapped_end);
> +	if (err) {
> +		/* Undo the part the walk installed before it failed. */
> +		if (mapped_end > addr)
> +			vunmap_range_nokmsan(addr, mapped_end, true);
>
Why do we use vunmap_range_nokmsan() here? Shall we just remove PTEs
without flushing? Since the mapping failed and should not have been
used.

Just __vunmap_range_noflush()? Why do we need to flush the caches and TLB?

--
Uladzislau Rezki

