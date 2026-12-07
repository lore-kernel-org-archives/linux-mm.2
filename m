Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7A06606A324
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 02:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZsbjUKay
Received: by kanga.kvack.org (Postfix)
	id C7EFD6B05B2; Sun,  6 Dec 2026 21:59:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C54846B05B5; Sun,  6 Dec 2026 21:59:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B92046B05B9; Sun,  6 Dec 2026 21:59:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 972026B05B2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:59:52 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 36137A089B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:59:52 +0000 (UTC)
X-FDA: 85515682224.05.02EB75F
Received: from mta0.migadu.com (out-53.mta0.migadu.com [91.218.175.53])
	by imf31.hostedemail.com (Postfix) with ESMTP id 4C51D20008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:59:50 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ZsbjUKay;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.53 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796612390;
	b=CtOT5vYhw/+sW9NBKQQAiuLk3Qcsr1Ckd900eU2w7jRHirLUJqK6Wyjdh6Sc3ia+VtKCvt
	WR1Ex/FI86ZZN0FXomEN/W87ZANLhAsKcQXOcV7PcxipRAY7PmYtfyYMSpBcqOPijIyySX
	iWefy4Mxv3/nv1DMePhbs30Vlhh1iaw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796612390;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8uTyne5cD0APF49OrAbpD0iaTb/xbft7Up7Hb6sRxlA=;
	b=6oeYzysyjLct+IgSqJyxtxeY6Sgv7gyFb/wdUCtzxV5gltUTQx/nqQg+SZDqtLXwNL0CIO
	nHm1/gypKUN3buvmC078rWwnxbNOCj2pGHufrU5XnWYIBSYnOivKqMs3HFT6yOy/FD8rSV
	+lmxNXwDbehN6ED8Fpq3G5x1gepm7Yc=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ZsbjUKay;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.53 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=cx4d8cglzYqrNJkQ28XEyDWKSxLW3YWCBeda5dckeOY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796612388; v=1; x=1797217188;
 b=ZsbjUKay9fEUejrp2DiOGtqqlAPOT7m+dB5r13/XlaT2ASp/pGH/S7BUgKTkB1/ATLnavI7H
 pj0XHiRCd5+thhvNomSTSIeC5LqE1W33ba+zswuaxby5gOGOt3W7agqsehNxmmgmrtHVcpB8BoJ
 TcqUuc8bfq5Ct3d8M+EQLG0o=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id 3b274e4dd79d956d;
	Mon, 07 Dec 2026 02:59:48 +0000
X-Mizu-Trace-ID: 3b274e4dd79d956d
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 10:59:38 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: "Uladzislau Rezki (Sony)" <urezki@gmail.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
	LKML <linux-kernel@vger.kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: Re: [PATCH v2] mm/vmalloc: Bail out if in softirq context
Message-ID: <axYhGg6Op8nFoO9q@fedora>
References: <20261201173727.90526-1-urezki@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201173727.90526-1-urezki@gmail.com>
X-Rspamd-Queue-Id: 4C51D20008
X-Stat-Signature: dfqq66gs6hw47p68h4qz4ygxp54h35s6
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796612390-471783
X-HE-Meta: U2FsdGVkX1+lpKymzOpYOFCKvSrEacNNgGBNeKtS5ErdXgeDcx9ZKZOQSyRrl9U63pEocXxX3ke6G1B+ZgCLG/gC+JkExfrVl8c4RnTOGeKw+VnW+RmDVJ+6SCOpBBXJNzkaYiovPaXjXMZOshq6zw744XDv+pU58kHP8uFsCQ0tLRsFaIm4D/Q9rvA67VaZIS5bGu2aPu+SZgpRN+pvEapIkqr6vWleZMD2LevC2RzcosTl1/Au85fXshmmsrHFuD3JhwfmPC4T7C88p4YBD0NoDN/5UCCAyU8r26CXFQ0fNDtUx3n3bcWB/UwTlgN2KDomhf9c1UIZnJKnZ2hhJjvLixoaxrNkCiSnXRfPdRHSfVTF5Og+ewWitkRDpCegv8l6VCcAe1tp7oa5N2dthHhNkwhUwx1+6x/wuXvUpUuufxRTrcr8T+T1lotn5SKrDlAQk4j177cnGeZvEpcSns/qGncrJiDdayUr2KqYOUbcK26MEPMK3UEZaI/sVZCNE7s/qkVb5yvlOGhtQzzsE/wdPGn4lQyU6+3MvTF377tqN1opzKDyRXFLySdqrEpXmMq8rjueKEMZfnSL41qepoGFEqpMsy1kfkU0Sc7REEtMIEwH/H0rl1kRomZQ4oUNzmLkFEeXiUgg26TjmqE9YHKNDq9UlhRlHiyDHpfTatTVsUhbLrjCOfPFL+lk+TEgQ3yLUemu5Pp0D4wsCtmu4mcmhRBOMJkowAbdfK33+MQm5eBm8yr0zFC9WzXPFW1ZilBYRDa97Th5yV1mANmU1OlMAXXhjsmZol9MZBNARYlZCF925oW0NCZWbNyoO8dRGWyWbLwNUVVpDtV6BagRbAEqXvnCG4XjhzHZjoww4e9hU7KOYVQuanGGz0Gx5nfKb9tEFGFssEqJJi5Qd+WSiRZX/IQCxoU8YE9cguwfoA10j2PBFYoS3FASSGQIxkpFTAQYi4KQt+bW7YgII+C
 IOzYSMs7
 rswRypUwVd6Uc5B4libISRkh669PVezhb6D6flsPHU1Wt0I6xjC13RpeCUCID/nDhkbeQLPvrXqOx88Q+fTMA4hG3KkgS6/YtLTed6q/dnzxYBLogtqVRNAR4cSxq08VVNBm/84L19tTTHof1LIe4aM19xCEN0wlvGjp6MqlnsHyRC9Pn8tWKdfuy2t76IPBPtY1U0Gyw2u1RUXZKlSWPkwZcYyxwjbfYy3XcgA/koTk5LHLlWZSYCbH693y7XfCfKTiBP+bJj1HmfIdqIi1jvuYjvb7A7jpqFBpmUAm8911Vy85Fh/BKPxHlAH5IRZT3kANdC7WSzLsTtgZKgPkHeetbk5WUjWYy5ORNOxNbgHzuiBussZ2H7zyfZ81KpaqB1fc5YvBRYjS+PY9OjxZmHmW6CvoCeurUEU18L4u6m1C0GJpNfEDWBp4MdLZlcGG6RJeIw59kats5aTWg1yRf5YzlhejEVZrKaob/D9sJaDmv4GHglJPpNwYwkhXI6dh/qLUH5zeyZwpWoCJg7Su5dQU10A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/01/26 at 06:37pm, Uladzislau Rezki (Sony) wrote:
> vmalloc() is not allowed to be invoked from the NMI,
> hard-irq and softirq contexts because doing so may
> deadlock on internal locks.
> 
> Commit 04aa71da5f35 ("mm/vmalloc: do not trigger BUG()
> on BH disabled context") replaced the deprecated in_interrupt()
> macro with explicit in_nmi() and in_hardirq() checks, but
> unintentionally dropped the softirq context check.
> 
> Example:
> 
> <snip>
> vzalloc() in a task
>  spin_lock(&vn->busy.lock)
>   <------ Hard irq
>    irq_exit()
>     process softirq on the same CPU
>      vmalloc()
>       spin_lock(&vn->busy.lock)
>        spins forever
> <snip>
> 
> Restore the original context restriction including BH-disabled
> task context.
> 
> Use WARN_ON_ONCE() and return NULL instead of BUG_ON(), so
> invalid callers are reported without triggering a BUG.
> 
> Cc: David Hildenbrand (Arm) <david@kernel.org>
> Fixes: 04aa71da5f35 ("mm/vmalloc: do not trigger BUG() on BH disabled context")
> Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
> ---
>  mm/vmalloc.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)

Reviewed-by: Baoquan He <baoquan.he@linux.dev>

> 
> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index a4c22c569b1d..fe5bdb4fde52 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -3258,7 +3258,12 @@ struct vm_struct *__get_vm_area_node(unsigned long size,
>  	struct vm_struct *area;
>  	unsigned long requested_size = size;
>  
> -	BUG_ON(in_nmi() || in_hardirq());
> +	/*
> +	 * Reject interrupt contexts, including BH-disabled task context.
> +	 */
> +	if (WARN_ON_ONCE(in_nmi() || in_hardirq() || softirq_count()))
> +		return NULL;
> +
>  	size = ALIGN(size, 1ul << shift);
>  	if (unlikely(!size))
>  		return NULL;
> -- 
> 2.47.3
> 

