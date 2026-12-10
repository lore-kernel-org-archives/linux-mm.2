Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8E839606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 13:13:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UAreqVt7
Received: by kanga.kvack.org (Postfix)
	id 74C946B0831; Thu, 10 Dec 2026 08:13:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6FC9B6B0833; Thu, 10 Dec 2026 08:13:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 612B06B0834; Thu, 10 Dec 2026 08:13:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 382B56B0831
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:13:01 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C9CDF806FA
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:13:00 +0000 (UTC)
X-FDA: 85528113720.03.353054A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id EECE02000A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:12:58 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UAreqVt7;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796908379;
	b=JD5vZeNwSly3jpBuJMSRzkBnOXmAQmDR45eu5x72K8/2kjLD3qFfbjhoatVOdQbiNFQ/YX
	1IOcl0FUbql32HPGpkXUIcccVnpAXBnjrLYOoOo1BqLvPJGd6Lage2ss6diUD9OSkfpxy/
	ByU1ttwXQhVp63/8vGknF2UqZ/8X+RE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796908379;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vAyoG3Ol6ed2qbgXmK966IionIk3POrOKqCIeubp8zA=;
	b=oTzGSr0q2U0jKVJ8mBu8vodaUzI7nT4xpavRnMX2eCGCOm+d3gW3nPk4MHZbbK98WUzctH
	9jEJLHQxD8c1ZcSR2NGRthaEmGiQh9bfMvtKsnlYFb/3UgkRryu9l8FchAp5NKkWSCrXUS
	OeZm3PLsLY/6ccYbyT65U6FEH7mOvkU=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UAreqVt7;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2CB3A45844;
	Thu, 10 Dec 2026 13:12:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0D281F0092B;
	Thu, 10 Dec 2026 13:12:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908378;
	bh=vAyoG3Ol6ed2qbgXmK966IionIk3POrOKqCIeubp8zA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=UAreqVt7WkYVZ/1okMzm0lyHiV+5lDfteUy/LUlzE4kUovaDxDvFI9QmgYZZOZ4HW
	 6FLwo8VuWBxaEqYW17NUTmyO0o+/o/3mcQu+yBdRuYO5BIoUWg4D5KJNs6FLyWsKoz
	 slKrY87qMP7QYBFdHf8qGMVglmyU1HDsny8+YK9UFHduEcVwOLNM0H2dDzQ8fqUKAx
	 +KiESDQYKUvSdUzr1vApJkbw5MTUADmamaYws0WZXLD1iOXFK2eWlc8PG+w3tx+k0f
	 30/9Tb2VtIQs5lmCEMW6ixgj4InS2MPENn7IxRnn3VXj2H/JnlyrC+FIDmzQY359Vt
	 KbNaoi6dR+Jpg==
Message-ID: <76c8e83b-6d1e-4f6c-950e-e19fb727ae57@kernel.org>
Date: Thu, 10 Dec 2026 14:12:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] mm: avoid write faults on dirty shmem after unprotect
To: =?UTF-8?Q?Carlos_L=C3=B3pez?= <clopez@suse.de>, ljs@kernel.org,
 akpm@linux-foundation.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Cc: "Liam R. Howlett" <liam@infradead.org>,
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Peter Feiner <pfeiner@google.com>
References: <20261210115008.623294-3-clopez@suse.de>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261210115008.623294-3-clopez@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 8jmhr84nezkry9cer5bsimdyu9b87uo5
X-Rspam-User:
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: EECE02000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1796908378-130000
X-HE-Meta: U2FsdGVkX1+BGQ5r57ifkNWlSOlZnhn38qCSfWtuluGL5e03Hyayn5oI0MIFeri+G3eOcbMhnXs9FkVvNwowYe8yDBrgklPWmSpFnF9533umeIpGM/n62OXGz9u+PhnxKLqhKhA6tLNyYQR8mKNc07xMY37PsOqQEMfKSdv9DUIYBkz86VqPw89OuDmpb36isRIe4vCBqm8+Bnaa0ud9PUD95c2dI/eQeje8gFSIhtFx36lLXzbgG3MwKf413W597aoq32hz5f+OOSr3b32Pt5ir+mobEzKO/ej81hdxKvLu6e1Z3AdpF0283UJjaj4VuoQNBv146nWBz07Paogyxw/UzoR8b63uFOa0S/3bX9/ep5laCB8Va8b0o4msDj+KAxoQmJYmO9+ElAHxYGYwJNuh2TNfqMVnUUygcnAU2tlwbyfqndwGvKxr97TaBUM+a7onJB+xlNsAyywaIOZF7pGCk3zUvnNDhOH2PZisz8eVSEKen6uiFldbXNjw6uap4bTB6gugFghGSrxaRSYiNj6K33dMOETV7kmEZmXMHNr/XJwT0Vc6AC/ueH8ZRlVvvdgdcbNdoYLugu3WJDIJNX8FCJZ9M7JXbOGZU9ZtIFIpvoZrvEEAoNxWXDQPGN4WKzuCblZ9/QM+YnzHwMq36FcBSxbo5SUf3QpZg6jhntjQB5vTs6LCbCZ8OyC8jIqMJAIU5K/u9WCVpUfJ+E8t7m33IXzSzkQ6RGnyVOdIozkwOOuAIkNxENmRH99OUlcwIrCDYRiiyGqShden9eGDiiPhbe86VPUAN/fldFUpEevJBdwrUh84HHtnqW2hiZxeGMcqcKfw3PSL27JfMrRvvKmCjIaKujNfaCQp/2/bsbdiJUEJz55vJMAcqeI4Rdy7EuxpKVSM7V1B50aP6KXWqcb6B50K2LAD0O1yZrl4lu4iNKV/lzl4OnoL1MaqqtO22O4aD9HN/r32BVoJahf
 SjW8rJKx
 WpyjopGNyuVhK4pKZGaE9FzjFgs3ufheMSd1drZIC/1dyOn8NLS77FiWhYJQkTNwIo2gP6x30oPHOxUNSTR6bVO2XqfFxx2GTO87S3+BLdQwWcBDMJkZPCLwWQ8GWrzob6tiRyRljoueJWPgm/U+mUI4pKm7WVuO7F6WLfcj09QXEsXDOa9XUl+PoaPHi3WJbTEkfXXRRKF3MbX+pfWRctywqEK0Z1AjLkKTCX5VFLU1oOq97YHcKdJS4tbXVa6HKxMlizss2m9hLFzVIFuFptQNC4pPPr1E3+LHmWJSzjL+37VDARiBx5SmtmtC/fAwuCayaVvki9aP5fIJlNzUJ9bF2vyhOO6tq7mfH9lfcmlzqfjbWvLN6u2vgYc/Nu1jLqH78bYZygnm91IQL5B5A0RUkCyjSc3ZfhkpnBFBfvHbyiRAh8316Lp2tqSggSSYWPBxtM9sOJGtrUwHAQC8cVQQ9LMlNvQS6TmQw8c/vPRfAti4tvUrr3gDp52AJ0WxawXBtz2/YfiosOWl3p+J/M6/yFo0Jm+yU7xiVqldg97DR0QD6+4cJ+sMVasfHQPVg9Gd1ki9r2WEkY/I=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 12:50, Carlos López wrote:
> When UFFDIO_WRITEPROTECT unprotects a dirty shmem range, its pages
> should become writable right away, as intended by commit 931298e103c2
> ("mm/userfaultfd: rely on vma->vm_page_prot in uffd_wp_range()").
> Instead they stay read-only, and the next write to each of them faults.
> The same happens when mprotect() restores PROT_WRITE after a soft-dirty
> reset via clear_refs, and on NUMA hinting faults.
> 
> This is because vma_wants_manual_pte_write_upgrade() returns false for
> these mappings, so MM_CP_TRY_CHANGE_WRITABLE is never set. It calls
> vma_wants_writenotify(), which compares vma->vm_page_prot with the
> protection derived from the VMA flags, and the two never match once
> writenotify has cleared the write bit.
> 
> The comparison was meant to catch protection bits from a driver's
> ->mmap() that pgprot_modify() would drop. Since the fixes commit below,
> vma_set_page_prot() applies pgprot_modify() before the check, so the
> comparison only fails in the case above. Remove it.
> 
> Unprotecting 1 GiB of dirty shmem with UFFDIO_WRITEPROTECT and then
> writing it, in a VM (median of 5 boots, 10 runs each):
> 
>                  unprotect   write    faults
>   before           3.7 ms   157.4 ms  262144
>   after            6.1 ms     5.5 ms       0
> 
> Fixes: 64e455079e1b ("mm: softdirty: enable write notifications on VMAs after VM_SOFTDIRTY cleared")
> Link: https://lore.kernel.org/r/20261112142039.907090-3-clopez@suse.de
> Signed-off-by: Carlos López <clopez@suse.de>
> ---
> v4:
> - Split out of the KVM series (David) [1].
> - Remove comparison instead of passing the recomputed protection
>   (Lorenzo).
> - Describe the userspace cases and add before/after numbers (David).
> 
> Benchmark: dirty a 1 GiB memfd, write-protect with UFFDIO_WRITEPROTECT,
> time the unprotect, then time rewriting it and count faults. Patched
> and unpatched kernels are booted alternately with pinned vCPUs. The
> same test with soft-dirty and mprotect() gives similar numbers. Private
> anonymous memory, as a control, is unchanged. Unprotect is slower
> because change_protection() now makes all dirty PTEs writable.
> 
> [1] https://lore.kernel.org/r/91f70794-470e-4d37-bd84-023e832f36ea@kernel.org
> 
>  mm/mmap.c                       | 2 +-
>  mm/vma.c                        | 8 +-------
>  mm/vma.h                        | 4 ++--
>  tools/testing/vma/include/dup.h | 4 ++--
>  4 files changed, 6 insertions(+), 12 deletions(-)
> 
> diff --git a/mm/mmap.c b/mm/mmap.c
> index 7618e72766a5..7d2b8086f82a 100644
> --- a/mm/mmap.c
> +++ b/mm/mmap.c
> @@ -84,7 +84,7 @@ void vma_set_page_prot(struct vm_area_struct *vma)
>  	pgprot_t vm_page_prot;
>  
>  	vm_page_prot = vma_pgprot_modify(vma->vm_page_prot, vma_flags);
> -	if (vma_wants_writenotify(vma, vm_page_prot)) {
> +	if (vma_wants_writenotify(vma)) {
>  		vma_flags_clear(&vma_flags, VMA_SHARED_BIT);
>  		vm_page_prot = vma_pgprot_modify(vm_page_prot, vma_flags);
>  	}
> diff --git a/mm/vma.c b/mm/vma.c
> index c82e9306b11a..f2f4254b1a98 100644
> --- a/mm/vma.c
> +++ b/mm/vma.c
> @@ -2280,7 +2280,7 @@ bool vma_needs_dirty_tracking(struct vm_area_struct *vma)
>   * to the private version (using protection_map[] without the
>   * VM_SHARED bit).
>   */
> -bool vma_wants_writenotify(struct vm_area_struct *vma, pgprot_t vm_page_prot)
> +bool vma_wants_writenotify(struct vm_area_struct *vma)
>  {
>  	/* If it was private or non-writable, the write bit is already clear */
>  	if (!vma_is_shared_writable(vma))
> @@ -2290,12 +2290,6 @@ bool vma_wants_writenotify(struct vm_area_struct *vma, pgprot_t vm_page_prot)
>  	if (vm_ops_needs_writenotify(vma->vm_ops))
>  		return true;
>  
> -	/* The open routine did something to the protections that pgprot_modify
> -	 * won't preserve? */
> -	if (pgprot_val(vm_page_prot) !=
> -	    pgprot_val(vma_pgprot_modify(vm_page_prot, vma->flags)))
> -		return false;
> -

Always sounds too good to be true :)

Do we have any history on why this was required in the past and why it is no
longer required?

-- 
Cheers,

David

