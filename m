Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BFC1F606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 11:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hs3qWcXw
Received: by kanga.kvack.org (Postfix)
	id E48436B06CB; Fri, 11 Dec 2026 06:24:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DD3326B06CD; Fri, 11 Dec 2026 06:24:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC1DA6B06CE; Fri, 11 Dec 2026 06:24:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A489F6B06CB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:24:16 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 32AD61209D2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:24:16 +0000 (UTC)
X-FDA: 85531468512.10.848B6BB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 82B6B40010
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:24:14 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hs3qWcXw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796988254;
	b=LTCEWV1mNwLkkNiPlTdq2c2xUKnfyOjsNoHwyedENhyKhwZHcePzQq77ifMteI3UejdK9V
	p4QCpyzCBC5kzrmqkYEXe66Pyfyi8cMvNM3gtAEzt/PvCHPLH4vMWy2OlxqR9CIMF135Ec
	+aAXajo3JP2hQr6wAVZqRUCSYj46mRU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796988254;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aRlD+SslbjTmgJLWplA8C8KqUJDqsjO79+G5np91q3c=;
	b=XNAhgy/9mv5LdFRHnCyvvBw3KQ8HwP/LxU5ihO72xULWlaQx4I22WhQadHUxfNr7E1wYou
	9TyBkd8hGPBL+9uMifBMy96kWLqBZrjiGJEDTrJPHNd5OBtdmXFo8NHLzJUVoqyBSJ45Ua
	XiESYEa3a3f5GF2J+NFdPnIfPEf+ZIo=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hs3qWcXw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B14DD601F7;
	Fri, 11 Dec 2026 11:24:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D4241F0092B;
	Fri, 11 Dec 2026 11:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796988253;
	bh=aRlD+SslbjTmgJLWplA8C8KqUJDqsjO79+G5np91q3c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hs3qWcXwS0F9akO0gjy9bVrY/Nn7cfQ+ih6j7KZklX77IwN2cryv6dqf2a8P/djzR
	 O23HdlGG8PLaTWl7t8TLxuDWoZS4zPhMl3BIIDUY6AYnLkeqVES24pJxXKk2I9ZubT
	 Agha5Gn0sy6n7gejbOR6EO5d6rqYySINWAoUbWpOzNReTKeK978TtIblt8uaUn/+E9
	 119UKMo22z38AMT8mvdoCsmW4CmJ/2IstUnyUHkUxxxLqegH4nsUixysbOJ7XHSxCt
	 u8CpQ+GyDagOH6a8F6smpJN5eLIII49PL/aI39JTK/87X+vVdYZMrEUTSr4OYyGMPL
	 qOa+iMCNcL4ZA==
Message-ID: <sashiko-outbox-263259@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND] riscv: mm: make pud_leaf() only care about the
 leaf bits
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jingyi Sun" <1045704958@qq.com>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>
Cc: "Alexandre Ghiti" <alex@ghiti.fr>, "David Hildenbrand" <david@kernel.org>, linux-mm@kvack.org
In-Reply-To: <tencent_7367D11A5AF64E6FDC8F74BD2A6884C6E009@qq.com>
References: <tencent_7367D11A5AF64E6FDC8F74BD2A6884C6E009@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 11:24:12 +0000
X-Stat-Signature: rb78f1pz6iuw88fohdy9ikxugtk8f1hc
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 82B6B40010
X-HE-Tag: 1796988254-16905
X-HE-Meta: U2FsdGVkX1/gi1O/2cDLlfPFYs8yR4HhwDcC3yJFhtU8jjmDLqZmqNvYV9kil1FlZCOugt/Osarw80y2h/O6A2MEY5Cv3EIkhOZXJ7BiyKFiTJUgZmxG93lrXvRA4P2eCY+DBMCGCRC3Mi5c/7qKoN//LLIMTr3EZqTqxjR/kD5iyiTEtK590JygWFRfJLAZBxmK+oha6piK5K86X/o1JF6UI3f/iOWhDDggViSTSRjsUQj8t6UKHi9AXZGGsujrujzpx/IMcpkTLRBuCwOlR9AbyX7Tx5Hp+UobBSEjzyYDGIXX7Gd1JHAuMrZHnz4qK32IIU59v3sFLVOOoeo06dXKnaHnmlWLBdkQZrKRxdlksnn2CoNmxy0b1T4JIVXsTyTq27+XmJ9/xKTpcgsNZH6230nIKg6QdCm/ELqOUUITH1aQIJ9lbvyEWdz1ZyCNxITb2INaa98Wo+d86/4PG+63/+ztaPEb1PHcRbXcUmCUvF3gLIR/4WsxwbIcA+ww6PwNZ6EFSOJMmMZCvNOjj2mHejkeAvOolXRT3rwHgFGNHkyTr7DGvHG7bG9xz09rDomZoMZM2fYmBBrSvBIjU2Ynmjp2GqdZ2d4x0pKgFeq455rJsDv0PB75yiE8GtJ+thOrjhNEHJ7J1Uj3PIPo6+bmxRYkMdVdEWdzktQqO4CZAEJfNOGdISosB5Xzg1M+vik+uRJYi3XkxIVqmuYnMu/09kDnT3tb1le8y8loIldhcUrJ/zbtqtCu41+sUlCoGzJW/JM0CxdJjAgdtMM1s3NCGkAFIH60PYUbZ15cyDUJo4ECrbRp6Ycz45lc7QJX2sZ8T1pVCWG6Jp4ieyJYpnyd82N+4xGgbYzCJs91wevdOvWo7/zTQu40QMVxdFdVq7CBHNjNPqs1zQqj2RwuCoZyBKF/dacychGotBg0opuLUD/nvifPUgecQyVpVrUONHYo5gXs43vbH0U0p0n
 vXKCzcEl
 Gq798Nx1apRNRfFY4pfKuJNuL7PEpV2yycO8VmphRNuHo3ZQOL/OfUhkTT5eWVcssSWidzaMtkhoNYR2p+IPVWO+qqpfXYfaLxKQkD7/gc1reA35IN6b8+1zOVk3bn7OXyiy5uUpO2FyT78rfWcUeOs0py/t9pVE0FjPWJ+9CMCMz0y+R/eUagjsvNGpHCHHLzHYG35n3K29vABIcMM7WfgomH8xwiqUEtDSFwZAuPhZmNN3F7Vrxk8sto8TK2Ktazp4JkZ0rBhVPpTFgCYgzNIoV8bv5IaCYjv8WqrwXIzyK2vxLJWORZy3utKVye8KGiO9AQb+iW1Z1z91QLKSNA6ZxlgDxvxSlqScfHFuWtohWZT8VG5ZkyVLaBbjMy5MbYV5LFZriuShKMHYZbyfH0mhPzMHXlWqGlH+ZizsPghCqgr7VmzjMUMcjuULNEwhtkWy2DzUVvCusF9HDVf2VVniQY6cBLZVK093kP9kpZhfNjRYFWebk5skR1E5BhLW3cTrCSrhbk1+jokdUEn6w5Cclg207JQUrGLGOoB3F2qJsGJxipukToJoNq3djYld3jngfAUjb1Uv89wNsZeEL4G0WIhBm9UtI1lbd+/BRWODPW4ibOl8dnjOekXnaeNvKrPRcrVTMLkcuGlqh8dIr2LPi5WmRf4Vc7z3Y7I2jjyGOLdHeZJbcHw6jL2BuxqQaOvF+CaIXWF9zwEzWtcLCy02EYBW1Ckget+y/kA3VTWYG8wN0M+UnIaofppWbeJE/qggQlwttw8+ZjtK0+RH4Oj4Kpifo6jnNZHKFMo1/LqjbzJT5JBfqlJkAbRvPxbk4y7vX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] riscv: mm: infinite retry loop in __get_user_pages() on
  PROT_NONE 1G DAX PUD
- [Medium] riscv: mm: VM_WARN_ON_ONCE(!pud_present()) fires in
  pudp_invalidate() and zap_huge_pud()
- [Low] riscv: mm: pud_user_accessible_page() accounts pud_mkinvalid()
  entries
--

commit b73ef953b9571f8150e183a3969a81282a62746d
Author: Jingyi Sun <1045704958@qq.com>

riscv: mm: make pud_leaf() only care about the leaf bits

This commit drops the pud_present() check from pud_leaf() so that
PAGE_NONE huge PUDs are still recognized as leaf entries.

> diff --git a/arch/riscv/include/asm/pgtable-64.h b/arch/riscv/include/asm=
/pgtable-64.h
> index eb7708e35cf92..1f45ebce8a750 100644
> --- a/arch/riscv/include/asm/pgtable-64.h
> +++ b/arch/riscv/include/asm/pgtable-64.h
> @@ -226,7 +226,7 @@ static inline int pud_bad(pud_t pud)
>  #define pud_leaf	pud_leaf
>  static inline bool pud_leaf(pud_t pud)
>  {
> -	return pud_present(pud) && (pud_val(pud) & _PAGE_LEAF);
> +	return pud_val(pud) & _PAGE_LEAF;
>  }
> =20
>  static inline int pud_user(pud_t pud)

[Severity: Medium]
Can leaving pud_present() false for PAGE_NONE PUDs while pud_leaf() and
pud_trans_huge() return true cause __get_user_pages() to livelock?

On a PROT_NONE 1 GiB devdax mapping, a FOLL_FORCE read such as reading
/proc/<pid>/mem enters __get_user_pages().  follow_pud_mask() sees
!pud_present(pud) and returns NULL via no_page_table(), so
__get_user_pages() calls faultin_page() -> __handle_mm_fault().

Because pud_trans_huge() now returns true, __handle_mm_fault() takes the
huge PUD read path, calls huge_pud_set_accessed() (leaving _PAGE_PRESENT
clear), and returns 0.  __get_user_pages() then retries indefinitely,
spinning on CPU while holding mmap_lock for reading until SIGKILL.

[Severity: Medium]
Does the same pud_present() vs pud_leaf() mismatch trigger
VM_WARN_ON_ONCE() splats under CONFIG_DEBUG_VM?

Transitioning a PROT_NONE 1 GiB PUD back to PROT_READ|PROT_WRITE now
reaches change_huge_pud() -> pudp_invalidate() in arch/riscv/mm/pgtable.c,
which trips VM_WARN_ON_ONCE(!pud_present(*pudp)).

Similarly, unmapping a PROT_NONE mm-managed 1 GiB PUD such as devdax now
reaches zap_huge_pud() in mm/huge_memory.c and trips
VM_WARN_ON_ONCE(vma_is_anonymous(vma) || !pud_present(orig_pud)), panicking
kernels booted with panic_on_warn=3D1.

[Severity: Low]
Will pud_user_accessible_page() in arch/riscv/include/asm/pgtable.h now
misclassify pud_mkinvalid() entries under CONFIG_PAGE_TABLE_CHECK?

pud_user_accessible_page() only checks pud_leaf(pud) && pud_user(pud),
and pud_mkinvalid() clears _PAGE_PRESENT | _PAGE_PROT_NONE while leaving
_PAGE_LEAF and _PAGE_USER set.  During change_huge_pud(),
pudp_invalidate() -> pudp_establish() passes the invalidated entry to
page_table_check_pud_set().

For a pfn_valid() 1 GiB mapping such as devdax, __page_table_check_puds_set=
()
now walks all 262,144 subpages with atomic updates under the PUD spinlock,
only for set_pud_at() to clear them right after; any caller replacing an
invalidated PUD without page_table_check_pud_clear() would leak map counts.

pmd_user_accessible_page() directly above it checks
(_PAGE_PRESENT | _PAGE_PROT_NONE) to exclude pmd_mkinvalid() entries.
Should pud_user_accessible_page() do the same?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_7367D11A5AF=
64E6FDC8F74BD2A6884C6E009@qq.com?part=3D1

