Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DEE8E606A687
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ToKm1uTk
Received: by kanga.kvack.org (Postfix)
	id 11BE86B05DD; Tue,  1 Dec 2026 09:37:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0CBD96B05DE; Tue,  1 Dec 2026 09:37:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EFCA76B05DF; Tue,  1 Dec 2026 09:37:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2B1CA6B05DD
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:37:17 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C4BA4C0F20
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:37:16 +0000 (UTC)
X-FDA: 85495666872.05.239C1D4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 2232A120012
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:37:15 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ToKm1uTk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796135835;
	b=EShS39OU11Nx90pOiHBT4EuiDJ9MLWoSC3dP//J8HNgZy2VHl8hpY6NH/q3Z5WyUZzdnbG
	c1j4upAaBfWfivY7PxMGLYr6b7h4qF2qVJb1JzQAkKHBX2EpTGocf6P+bWaeaa2nYjb+gb
	dV5kPGggoRHhhQaoQ5O3i/2m2mcbShI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796135835;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xSUwUWPvPPVfwZg5OSgix2f5IzyFpcJg0RZMlWK483c=;
	b=CebQvNf2wkVuBCekD/Nm/MUSBbErgZ3m/4tyJDsZrSzvja/Qhr2WUFJJ+QlGMfL/TSZwZr
	q2e016OJtM6QEJs7e/WtA4q4nDlKJku2CjVHjLLa9jMGpvSP544WyKy6XnOQi20GymfiGQ
	1MhT2KUrtUR3GrvZ0DcO4yFwYSUj7Zg=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ToKm1uTk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 988D5625A4;
	Tue,  1 Dec 2026 14:37:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F62B1F0092A;
	Tue,  1 Dec 2026 14:37:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796135834;
	bh=xSUwUWPvPPVfwZg5OSgix2f5IzyFpcJg0RZMlWK483c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ToKm1uTk6ubn6V0nuRqY82QlO79TecUJnvnQQgYDIeAnm6Ue6v/MXl2pcKb7nghBu
	 1FvfgZ6vG6JV2J/55ZdNkJ3qPLwgzeDbAiMC+kQpeuPkVLF3WNhLtSO8LVWTCOu+0f
	 hhJ3wXikKEquv/KxCvm4HMvQC9qBeta7D2tVqy0GRsh8GCJ43/I+ISchsoltOoOlFg
	 wo3rLGt2wBGeGU2JGBvlTu3ti+lyv+lguow8RqeUEygGi9PEj5JxNUJ2aX5N611OpK
	 16KRrlkO/yoSFdWyQJbzb4cGwC+rgUBkr4Tn+ZjHiUZfH2lyl/L+jDGzN8dMbDZh/r
	 LE+2R+YIMcJXA==
Date: Tue, 1 Dec 2026 14:37:08 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: linuxppc-dev@lists.ozlabs.org, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Venkat Rao Bagalkote <venkat88@linux.ibm.com>, 
	linux-kernel@vger.kernel.org, chleroy@kernel.org, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, kvm@vger.kernel.org
Subject: Re: [PATCH 2/2] KVM: PPC: BOOK3S HV: Use ksm_disable() for secure
 guests
Message-ID: <aw7bdETexi6sYIdb@gremlin>
References: <7510ddb55a34e8a669eb7c2624d652264701bfba.1794537345.git.ritesh.list@gmail.com>
 <0500fbfbb98776091c89584155368610095b4dd5.1794537345.git.ritesh.list@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0500fbfbb98776091c89584155368610095b4dd5.1794537345.git.ritesh.list@gmail.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 2232A120012
X-Stat-Signature: etp6xudsjqtxf43dokf4c5cakh9kg6by
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796135835-703514
X-HE-Meta: U2FsdGVkX19KJwQZdt2PL6mTV9bIeegIfAp3h19xlWSzlaoq+tLdVosY1+s3NECySHws/B2BPphxQWJBxDxT3gpGxuPDrXIynSRePh0bSEOERyRILquyJGCbgez+XyMEhW4n1cpxGWkGUcHT/fMyH/Uyf5fNrDoHko1rhLhuqGTimFU1JdMNwLDWhRn4kTD1jYEcO2Dr0VxcDG3z/jhbJeBcjTa2oWTgyZaQjP+K+sVSGveQZFUFyBNDkVDw4FdW9aIqk6qbyA4OT6G9iiMg8/BNtTvEAuuA3rqRXKh36XDQCqqBeDhFV+uZNscxVoPRPSdFRJ9sRhBEoDvvgFyH6oINSGWFzhd2GFDWUEb0uJPVHoqj0TkqO8GHGMIEZxS5ZEZUnZJDwHbEzBq6VQS9Dq+yVfrzkH/eWvT8xslY+D1CRbi1tby2nNI33OTOK0tGZ3svt3qacaW6fy7U5AgRNiN82IlM0NJEm9G1ByHjCoRxTxWgkxNcOto3lFpMTlq+vRdgqdAjmRucRMg071WgE/y/6fHQljhkKwRpY7k3pxKX8XXFmT2XCi9Zme3xq0Y1daL8NJGkp13+tP7Nwfu62Yl+VIlFwoh4PAxmAb7ggxc6aUiyO7z/PWqVWa1gy6JgsBT+pqyM+Rq8HqqhnDvUJIm9txouBk3UBTHgPCYTe8Qs9SH4N/G/rSrYbDrVvoGV3h98xqZDrA6bqJd1fW5WyLFYAITw0U8Zu6tTVSeHfsEFfCZDWiPTRSNs0DxM1Q8DdH+mbMnUcgFuaHgVhkA5nGiuKhvgQ2rUzCb4WGfkduX67kubNrs++8/CpB0iNGk1EqOsceRtYH+twX8Fbf6aouTo/bnRNh8xjP0VISLnM3lw6c0ZoQV03de/pIgjUOJ6xEVaML3QjFNcfOhzcA43guhpRmpgid85V21eS/vkA/b+s5f/TI/x61oZfp2OXJTKGeicvGco2r2k3YHqhcp
 O0dNJ8h/
 s9vyhxwRG7W0pjIX7ghuja7yArli2BIUBmxrLOWXSEpdquc+qo2HmNEH44FeHO8UDBz7G4/WGQEzxPcl9Swx09ZXzjRVgmm56jk4X4W/QQKAKGOpn3v1NGBRxn21A4TAI930enIUBZ2vse64uWBuziCd8OGZf0NJyL6/DeceWahKFQ7VyCtknkFeaRSYfQoMQcfvlud/wA6a/DxxOAhC/m5waDhtePXNlQ8c4d2nFWTvUKl1Ei/WkAtFUlU+1dZdvuRzY2DzzjASc9SQMxNQpn4w6ESpBiN9wLaimm/xOpFRfjZMsf/Qf/zmJ3BSJp/sqG9DSQutMVFe4vxBm7wSKmJnYXvq93LIPql8EL+QbeKUVDt1vIpA75JMgWDcr8W3Cadj/J+31BR+DDa+CViCsJZB6hXsfj2wPDzZVcLt9j2ue0MyfkZ0wxf6qbFTO44S43wLFvWZY3Ncajudpb/sraWzvP0HJqa6Qlw18+1GUEyffT9rvkPsz4ZXnlLsldjGHnJsd4XEPmBriKfSkHM5lESuaxCi4XFH6do/tv+WMGwysstUZeXqNWSG64Ub95pAiV81H1tGv6G14lZsq00yZcqwpPahfpHHK+bFdjNS2c88B11gC1zu2lRejJbz+VlGvs/VEW5Js9FC569k=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 13, 2026 at 08:21:14AM +0530, Ritesh Harjani (IBM) wrote:
> Pages of a secure guest are moved to device private memory with
> migrate_vma_*(), which can't be done for a KSM page. So, when a guest
> wants to switch to secure mode, kvmppc_memslot_page_merge(), walks the
> VMAs backing each memslot and calls for ksm_madvise(MADV_UNMERGEABLE) on
> them. It does the reverse if the H_SVM_INIT_START fails or when the
> memslot is getting deleted.
>
> Instead of using ksm_madvise(), one can use ksm_disable() on the mm.
> IIUC, ksm_disable() was introduced for this purpose itself in commit
>   2c281f54f556e ("mm/ksm: move disabling KSM from s390/gmap code to KSM code").
>
> Also, it seems there are other existing issues in current code.
> For e.g. The current code can turn KSM on for the memory the VMM never
> marked mergeable. This can happen say for a guest whose H_SVM_INIT_START
> fails and therefore the cleanup routine ends up setting VM_MERGEABLE on
> it's memory.
>
> Note: This was spotted and reported in one of the series which was
> converting legacy vm_flags_t to vma_flags_t, showing concern around why
> powerpc has to call into an mm internal functions. Besides, this is the
> only remaining user of ksm_madvise(), outside of mm.
>
> Let's fix the existing issues and also address the reported concern.
>
> Reported-by: David Hildenbrand (Arm) <david@kernel.org>
> Closes: https://lore.kernel.org/linuxppc-dev/1c0b1368-a381-4b25-bba9-7a4f8e92b764@kernel.org/
> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

Thanks, PPC guys should take a look but I love us un-exporting ksm_madvise()
lovely :) So:

Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org> # mm bit

> ---
>  arch/powerpc/include/asm/kvm_book3s_uvmem.h |  1 +
>  arch/powerpc/kvm/book3s_hv_builtin.c        | 26 ++++++++
>  arch/powerpc/kvm/book3s_hv_uvmem.c          | 69 ++++-----------------
>  mm/ksm.c                                    |  1 -
>  4 files changed, 40 insertions(+), 57 deletions(-)
>
> diff --git a/arch/powerpc/include/asm/kvm_book3s_uvmem.h b/arch/powerpc/include/asm/kvm_book3s_uvmem.h
> index 0a6319448cb6..c8cc11325639 100644
> --- a/arch/powerpc/include/asm/kvm_book3s_uvmem.h
> +++ b/arch/powerpc/include/asm/kvm_book3s_uvmem.h
> @@ -27,6 +27,7 @@ int kvmppc_uvmem_memslot_create(struct kvm *kvm,
>  		const struct kvm_memory_slot *new);
>  void kvmppc_uvmem_memslot_delete(struct kvm *kvm,
>  		const struct kvm_memory_slot *old);
> +int kvmppc_uvmem_disable_ksm(struct mm_struct *mm);
>  #else
>  static inline int kvmppc_uvmem_init(void)
>  {
> diff --git a/arch/powerpc/kvm/book3s_hv_builtin.c b/arch/powerpc/kvm/book3s_hv_builtin.c
> index fa0e3a22cac0..e39fc28a27a7 100644
> --- a/arch/powerpc/kvm/book3s_hv_builtin.c
> +++ b/arch/powerpc/kvm/book3s_hv_builtin.c
> @@ -14,11 +14,14 @@
>  #include <linux/sizes.h>
>  #include <linux/cma.h>
>  #include <linux/bitops.h>
> +#include <linux/ksm.h>
> +#include <linux/mmap_lock.h>
>
>  #include <asm/cputable.h>
>  #include <asm/interrupt.h>
>  #include <asm/kvm_ppc.h>
>  #include <asm/kvm_book3s.h>
> +#include <asm/kvm_book3s_uvmem.h>
>  #include <asm/machdep.h>
>  #include <asm/xics.h>
>  #include <asm/xive.h>
> @@ -627,3 +630,26 @@ void kvmppc_check_need_tlb_flush(struct kvm *kvm, int pcpu)
>  	}
>  }
>  EXPORT_SYMBOL_GPL(kvmppc_check_need_tlb_flush);
> +
> +#ifdef CONFIG_PPC_UV
> +/*
> + * Pages of a secure guest are moved to device private memory one by one with
> + * migrate_vma_*(). This cannot be done to a KSM page, so the VM is not allowed
> + * to have any and neither get new ones. This functions stops KSM for the
> + * whole mm.
> + *
> + * This lives here and not with the rest of the secure guest code, because
> + * that can be built as a module and ksm_disable() is not exported.
> + */
> +int kvmppc_uvmem_disable_ksm(struct mm_struct *mm)
> +{
> +	int ret;
> +
> +	mmap_write_lock(mm);
> +	ret = ksm_disable(mm);
> +	mmap_write_unlock(mm);
> +
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(kvmppc_uvmem_disable_ksm);
> +#endif
> diff --git a/arch/powerpc/kvm/book3s_hv_uvmem.c b/arch/powerpc/kvm/book3s_hv_uvmem.c
> index 190f64d992d8..fa50c103a9ee 100644
> --- a/arch/powerpc/kvm/book3s_hv_uvmem.c
> +++ b/arch/powerpc/kvm/book3s_hv_uvmem.c
> @@ -47,7 +47,7 @@
>   * Locking order
>   *
>   * 1. kvm->srcu - Protects KVM memslots
> - * 2. kvm->mm->mmap_lock - find_vma, migrate_vma_pages and helpers, ksm_madvise
> + * 2. kvm->mm->mmap_lock - find_vma, migrate_vma_pages and helpers, ksm_disable
>   * 3. kvm->arch.uvmem_lock - protects read/writes to uvmem slots thus acting
>   *			     as sync-points for page-in/out
>   */
> @@ -89,11 +89,9 @@
>  #include <linux/pagemap.h>
>  #include <linux/migrate.h>
>  #include <linux/kvm_host.h>
> -#include <linux/ksm.h>
>  #include <linux/of.h>
>  #include <linux/memremap.h>
>  #include <asm/ultravisor.h>
> -#include <asm/mman.h>
>  #include <asm/kvm_ppc.h>
>  #include <asm/kvm_book3s_uvmem.h>
>
> @@ -388,78 +386,30 @@ static bool kvmppc_next_nontransitioned_gfn(const struct kvm_memory_slot *memslo
>  	return ret;
>  }
>
> -static int kvmppc_memslot_page_merge(struct kvm *kvm,
> -		const struct kvm_memory_slot *memslot, bool merge)
> -{
> -	unsigned long gfn = memslot->base_gfn;
> -	unsigned long end, start = gfn_to_hva(kvm, gfn);
> -	vm_flags_t vm_flags;
> -	int ret = 0;
> -	struct vm_area_struct *vma;
> -	int merge_flag = (merge) ? MADV_MERGEABLE : MADV_UNMERGEABLE;
> -
> -	if (kvm_is_error_hva(start))
> -		return H_STATE;
> -
> -	end = start + (memslot->npages << PAGE_SHIFT);
> -
> -	mmap_write_lock(kvm->mm);
> -	do {
> -		vma = find_vma_intersection(kvm->mm, start, end);
> -		if (!vma) {
> -			ret = H_STATE;
> -			break;
> -		}
> -		vma_start_write(vma);
> -		/* Copy vm_flags to avoid partial modifications in ksm_madvise */
> -		vm_flags = vma->vm_flags;
> -		ret = ksm_madvise(vma, vma->vm_start, vma->vm_end,
> -			  merge_flag, &vm_flags);
> -		if (ret) {
> -			ret = H_STATE;
> -			break;
> -		}
> -		vm_flags_reset(vma, vm_flags);
> -		start = vma->vm_end;
> -	} while (end > vma->vm_end);
> -
> -	mmap_write_unlock(kvm->mm);
> -	return ret;
> -}
> -
>  static void __kvmppc_uvmem_memslot_delete(struct kvm *kvm,
>  		const struct kvm_memory_slot *memslot)
>  {
>  	uv_unregister_mem_slot(kvm->arch.lpid, memslot->id);
>  	kvmppc_uvmem_slot_free(kvm, memslot);
> -	kvmppc_memslot_page_merge(kvm, memslot, true);
>  }
>
>  static int __kvmppc_uvmem_memslot_create(struct kvm *kvm,
>  		const struct kvm_memory_slot *memslot)
>  {
> -	int ret = H_PARAMETER;
> -
> -	if (kvmppc_memslot_page_merge(kvm, memslot, false))
> -		return ret;
> +	int ret;
>
>  	if (kvmppc_uvmem_slot_init(kvm, memslot))
> -		goto out1;
> +		return H_PARAMETER;
>
>  	ret = uv_register_mem_slot(kvm->arch.lpid,
>  				   memslot->base_gfn << PAGE_SHIFT,
>  				   memslot->npages * PAGE_SIZE,
>  				   0, memslot->id);
>  	if (ret < 0) {
> -		ret = H_PARAMETER;
> -		goto out;
> +		kvmppc_uvmem_slot_free(kvm, memslot);
> +		return H_PARAMETER;
>  	}
>  	return 0;
> -out:
> -	kvmppc_uvmem_slot_free(kvm, memslot);
> -out1:
> -	kvmppc_memslot_page_merge(kvm, memslot, true);
> -	return ret;
>  }
>
>  unsigned long kvmppc_h_svm_init_start(struct kvm *kvm)
> @@ -482,6 +432,9 @@ unsigned long kvmppc_h_svm_init_start(struct kvm *kvm)
>  	if (!kvm->arch.svm_enabled)
>  		return H_AUTHORITY;
>
> +	if (kvmppc_uvmem_disable_ksm(kvm->mm))
> +		return H_STATE;
> +
>  	srcu_idx = srcu_read_lock(&kvm->srcu);
>
>  	/* register the memslot */
> @@ -1107,8 +1060,12 @@ int kvmppc_send_page_to_uv(struct kvm *kvm, unsigned long gfn)
>
>  int kvmppc_uvmem_memslot_create(struct kvm *kvm, const struct kvm_memory_slot *new)
>  {
> -	int ret = __kvmppc_uvmem_memslot_create(kvm, new);
> +	int ret;
> +
> +	if (kvmppc_uvmem_disable_ksm(kvm->mm))
> +		return H_STATE;
>
> +	ret = __kvmppc_uvmem_memslot_create(kvm, new);
>  	if (!ret)
>  		ret = kvmppc_uv_migrate_mem_slot(kvm, new);
>
> diff --git a/mm/ksm.c b/mm/ksm.c
> index d24b129932bf..9d3db831ac87 100644
> --- a/mm/ksm.c
> +++ b/mm/ksm.c
> @@ -3058,7 +3058,6 @@ int ksm_madvise(struct vm_area_struct *vma, unsigned long start,
>
>  	return 0;
>  }
> -EXPORT_SYMBOL_GPL(ksm_madvise);
>
>  int __ksm_enter(struct mm_struct *mm)
>  {
> --
> 2.39.5
>

--
Cheers, Lorenzo

