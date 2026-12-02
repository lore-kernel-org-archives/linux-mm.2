Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D303606A33C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 18:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TXrFuZx2
Received: by kanga.kvack.org (Postfix)
	id C3E516B05C7; Wed,  2 Dec 2026 13:59:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C16236B05DD; Wed,  2 Dec 2026 13:59:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B2C5A6B063A; Wed,  2 Dec 2026 13:59:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 88A576B05C7
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:59:25 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6DEDE1A045A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:59:23 +0000 (UTC)
X-FDA: 85499956206.30.D161FEE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id A2C2C40009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:59:21 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TXrFuZx2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796237961;
	b=dIY4t7DhwmUADmp6YJZuD7SeZpHGzT80WOiRWtTM+7yS1McgPoI5v/TzEhXc2oFrHeswd0
	QrgPIy1iOXKCQMiXAo9CnCNLvPlkkB7R3xgUE4vXMnPSkvR8UQwBzktw54sf2WjBQ9Wuog
	lXQ6o1LQphAA5QHxp1gxlnSNxExaqCU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796237961;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DxALtUCvD8vV5k9WVyDlJIWDfZUaYkMTrmkyE1Nzjk8=;
	b=gZNMBqRXuk5PXU93F3M/lNdrF4E7KT8IjPtvvaT8ju54U+YrL2mWWM0EWWl3hWfwhKd0av
	oWS1QDn+8K4VLgHP5et1pyW1rKL+rmFyMIIyLKYDCLLGWFHlYByQ3smIPU+URSpfRZmsYv
	g21IFdxLgs/8yOwOiw/gV4HWPNOBeAA=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TXrFuZx2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9B3A540C1A;
	Wed,  2 Dec 2026 18:59:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EADB1F0089B;
	Wed,  2 Dec 2026 18:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796237960;
	bh=DxALtUCvD8vV5k9WVyDlJIWDfZUaYkMTrmkyE1Nzjk8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=TXrFuZx2oeNLrtMSFZUeYjQkPuVZwUzUrvSCqeHB/tacuYmWu4Ek01ZuihtdFyM3X
	 Oy1ldpCgFQKSY3H1IwPnu/TrGkG42jqGa7jA/ACpjsmTDC80BdNiSWRoy9GWzH2uWL
	 I4/+PBMSbTRJ9JjjmlYXqWdcrId5l/f5uAa7GhtZeOzHNT+Owv4XkvXrlyWrVUubNB
	 rpRy/2lsDBJwTA8tg3X3/owoCX1KSKgk+GYNfPDMtuHOjJv89X3g81TPuhxvcLH7Q7
	 2Q6dMAT9cbwwUSH5/aez4d9bylqjzZ/yXMkCtumVEP4ayx9Ha9hDRkbT97u4L5YHIZ
	 yJONT+dUPKXAA==
Message-ID: <91f70794-470e-4d37-bd84-023e832f36ea@kernel.org>
Date: Wed, 2 Dec 2026 19:59:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/9] mm: fix eager write-bit restore for write-notified
 shared mappings
To: =?UTF-8?Q?Carlos_L=C3=B3pez?= <clopez@suse.de>, kvm@vger.kernel.org,
 linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org,
 linux-riscv@lists.infradead.org, seanjc@google.com, pbonzini@redhat.com,
 akpm@linux-foundation.org, peterx@redhat.com, ljs@kernel.org,
 imbrenda@linux.ibm.com, borntraeger@linux.ibm.com, frankja@linux.ibm.com,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>,
 Peter Feiner <pfeiner@google.com>
References: <20261112142039.907090-2-clopez@suse.de>
 <20261112142039.907090-3-clopez@suse.de>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261112142039.907090-3-clopez@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: A2C2C40009
X-Rspam-User:
X-Stat-Signature: mspuggdpa391jrsakm43i91suor1a5n3
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796237961-615631
X-HE-Meta: U2FsdGVkX18OdMureVPm2eaejZKm09aXpl10Qxy4xwUCKa30f5FO/OmjNNLmZG9QEhC6jUkuA6oqJDqhhzAVBKnegzPFHQOOZES/hEICKLjpkpVhOAftEoMA96yw9SaFhdYZQGnzOFKL+Hx9BGPCBM4CQnGTqUzLGFX7SZmNrXgU7hbbLcczLWJfGgF9FrMLVPKto0SMqDHdMkvVgXmjDirnFG2ASgLzchX37jvGk0hmlHjj8/MkULsUqPrJ+CwhGxhmlqIxUKqhiRumF/OHqDcJz+/H7L2dV4cH/awdy8vwHntnWqLcJ30Cg080RNaT4ujbF10AzIBvFFnGydQMMLAdbv7nBzZKsvZXadrG6/h1yixGdbaNmyCmB2rFMP5FosHjLYeHXuSLTpnuaUoHPJUIMKWZSyr+O9VFhViU213tMHM+hxE2UDmfCOoYkKlGuUlGfNKpZuC+8pqRVOFOjUEyONEQT+XQVbAo4esVJuocq6XAvF40OMlHQJz8iwrieUah3SappUbJSwGi/2WerFCE25L/giddy5VW6TYvHrWs/3gNtAm51UnBfdk0CJuQoCD5/4lUNoIjJjLmr+RUMHbavYfGMwQlCaFOYgwh26VaFi9flJt0K7p0Hzor+Qa37GLzyWnAoxvU2Df5dgIZyhXwytJud5RdBMdMvPUKPFXVtNNl74HKvd/VT3F0G1Ls/oCElZ6H0mhiuCdAPSZBI/0NXGqj9i6RQblCl//jg9iTcLYVZJmjpI/rFnG/Lt/aftU6UOze6E8cU0I4y4q0Tdprk2k8DRec1zf8chm4MRoWxkak62KAW2EnR1V/5eNSJ8i8A72TZGYXAITMkKsdTeGCmbTBxGo+eYFGao0y+XRnD6rdyLmxSVvYI/N9Sz5zj8WmZvh24Xsnq9r3PeKIoiqs2hvaZaxXlZm5qyHQ1OyLezAI24zuTflepe2OhJBr+X4uXdWzFSuVEaSnqUY
 vzf+ZorE
 06+xcOFg4aiGd1awcGasYdHoo3MSWBfjGxrVThYlH8+QN22MJXI2m6IQXCV6jPN0mzuOyPE7XzSUY+Xl6xJtJPg9pTElnyulK5aP+vVqrDfpXgIG/ppTnNKzyTIsJAD9TjLzbwB7OTq97+ZirJ/bt1i34w45O3BtuZau/j9qAw6HEpBHc+ObhsVi2A3jHy70+LLMHT9KXTPpizbkqVaM/TkrkiiLTKX5V4mt89k6/rl4hlGpcxG7/ay3GOSo9n3XCjXlbM5G4OXjpIgbzWsuKmdWTYXOEYikKt0hK56SwLqbvVOKmYAHMPu6XoH4ZO97DkL30ZdRfqa2oJKjwEjn8bt6CiXPrd/GQMkb3cZzlhrfLGc1+HlSVu4GTYZ1xu2yJNpRNOr2AHHtJbuafCNRTg2xTHoPgFVr2/bynN4px6RaRaB5um5BAiwVnY+uYs+uRf4C5nSxTJBYaZiYhU9ZI+B3z/g2HntG+JXp6EEAEt6RNXWWt2AxVnOx8Ct8Bq3DwwR74
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/12/26 15:20, Carlos López wrote:
> change_protection() applies vma->vm_page_prot, which lacks the write bit
> for CoW and write-notified mappings. Callers set
> MM_CP_TRY_CHANGE_WRITABLE when vma_wants_manual_pte_write_upgrade()
> returns true, so that entries that can be written without a fault, such
> as dirty PTEs in a shared mapping, are made writable right away.
> 
> For shared mappings, that function passes vma->vm_page_prot to
> vma_wants_writenotify(). Once writenotify is enabled, this protection
> lacks the write bit, while the vma_pgprot_modify() result it is compared
> against adds it back. The two never match, so vma_wants_writenotify()
> returns false before checking for soft-dirty, uffd-wp and writeback.
> 
> As a result, write-notified shmem mappings never get
> MM_CP_TRY_CHANGE_WRITABLE. For example, commit 931298e103c2
> ("mm/userfaultfd: rely on vma->vm_page_prot in uffd_wp_range()") made
> uffd-wp unprotect set the flag so that dirty shmem PTEs become writable
> again, but this never takes effect. Unprotecting N dirty shmem pages
> still leads to N faults that only set the write bit.
> 
> This dates back to the commit in the Fixes tag, which moved the
> equivalent check in mprotect_fixup() before vma_set_page_prot().
> 
> Fix this by passing the protection recomputed from the VMA flags, as
> vma_set_page_prot() does.
> 
> Note: this only affects performance, as the next write fault restores
> the write bit anyway.
> 
> Fixes: 64e455079e1b ("mm: softdirty: enable write notifications on VMAs after VM_SOFTDIRTY cleared")
> Signed-off-by: Carlos López <clopez@suse.de>
> ---
>  mm/vma.h | 23 ++++++++++++++---------
>  1 file changed, 14 insertions(+), 9 deletions(-)
> 
> diff --git a/mm/vma.h b/mm/vma.h
> index 3fc3b47a954b..e83700e248e4 100644
> --- a/mm/vma.h
> +++ b/mm/vma.h
> @@ -589,6 +589,14 @@ int split_vma(struct vma_iterator *vmi, struct vm_area_struct *vma,
>  	      unsigned long addr, int new_below);
>  #endif
>  
> +#ifdef CONFIG_MMU
> +static inline pgprot_t vma_pgprot_modify(pgprot_t oldprot, vma_flags_t vma_flags)
> +{
> +	const pgprot_t prot = vma_flags_to_page_prot(vma_flags);
> +
> +	return pgprot_modify(oldprot, prot);
> +}
> +
>  static inline bool vma_wants_manual_pte_write_upgrade(struct vm_area_struct *vma)
>  {
>  	/*
> @@ -596,19 +604,16 @@ static inline bool vma_wants_manual_pte_write_upgrade(struct vm_area_struct *vma
>  	 * if we can't do that automatically for all PTEs in a mapping. For
>  	 * private mappings, that's always the case when we have write
>  	 * permissions as we properly have to handle COW.
> +	 *
> +	 * vma->vm_page_prot lacks the write bit if writenotify is already
> +	 * enabled, so pass it with the bits restored, as vma_set_page_prot()
> +	 * does.
>  	 */
>  	if (vma->vm_flags & VM_SHARED)
> -		return vma_wants_writenotify(vma, vma->vm_page_prot);
> +		return vma_wants_writenotify(vma,
> +		       vma_pgprot_modify(vma->vm_page_prot, vma->flags));

If your indentation requires to play tricks, likely you want a helper function
or a helper variable :)

>  	return !!(vma->vm_flags & VM_WRITE);
>  }
> -
> -#ifdef CONFIG_MMU
> -static inline pgprot_t vma_pgprot_modify(pgprot_t oldprot, vma_flags_t vma_flags)
> -{
> -	const pgprot_t prot = vma_flags_to_page_prot(vma_flags);
> -
> -	return pgprot_modify(oldprot, prot);
> -}
>  #endif
>  
>  static inline struct vm_area_struct *vma_prev_limit(struct vma_iterator *vmi,

I stumbled over that myself and I think what you have here makes sense.

Can you adjust the patch description so one can actually understand what's
happening and and call out the cases that are now working?

"write-notified shmem mappings" is not particularly helpful; give an example of
what user space can do to trigger this scenario.

It would be great to have some basic performance numbers to show before vs. after.

Then, please send this one out separately, it makes sense without all the other
stuff.

Thanks!

-- 
Cheers,

David

