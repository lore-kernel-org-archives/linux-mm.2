Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D351606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 09:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lkzflwcw
Received: by kanga.kvack.org (Postfix)
	id 704596B00EF; Mon, 14 Dec 2026 04:52:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6DC8A6B05B1; Mon, 14 Dec 2026 04:52:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5F20D6B05B2; Mon, 14 Dec 2026 04:52:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 40E616B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 04:52:02 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D58D51A0365
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:52:01 +0000 (UTC)
X-FDA: 85542122442.13.88C6F38
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 2ACA61C0014
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:52:00 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lkzflwcw;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797241920;
	b=niwVmDmvDqRzJsXUsuhTKsjxwOO/gIMaBAL4pFA8/BjpSaq2RxS/qJijpDv0ged56Yh0DP
	xNV4+GnLsgSrUGmPQvNXUtL4JOoOccsKI1NjhKIRO5RFi1A4azwNVu27n8ADX2QYAPdt0d
	PE1u44D5xxg/b8uv86/nkjxWtHOwMtQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797241920;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DNzMiHoiz4LuNsEc3Q/YShLsHB8r3bGCbS5mAUOr4Vg=;
	b=6fOK1b4fLhH9epF3ioUDlBc5hbarhZfOR8h9poI3wFcj/0U0s57YJ10rrkH1+nMfqtoZ7Y
	mAxYGH3jCT05uWRXxNHo3oPKVK37+gf7ltcqtry894WU2t5GRFwCX9dLPIcvEizIUuqcXJ
	zjUGc7ua3i5xTbKWYLmp98ErAqtadZ8=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lkzflwcw;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 43ED240967;
	Mon, 14 Dec 2026 09:51:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B151D1F00936;
	Mon, 14 Dec 2026 09:51:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797241919;
	bh=DNzMiHoiz4LuNsEc3Q/YShLsHB8r3bGCbS5mAUOr4Vg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lkzflwcwEmvOPK+saO1CSScceVqdU3F5o13FfBjfNbY261x93csKjIwwb8mYjXCOJ
	 +QxMQIggavAMOsQSpTb6bD1cP1sbvQo2kMEsMsJriL9O+fvN9A3Xto3yYR/i16l01v
	 pbANtIPmTB49KT38EenhARhkjCGY2SPkxyInRIUCMfhqdX29V+B0rgum3MIrenbgpe
	 j8oE12abcyqesN5N++DGk23Z3NjG1heTVjUGW7YKz8+OAsp1CKDSlLjLtexBJ50wDB
	 R+P9Qgb1LKOcFe9jSR2MS2T8Sb/IE8JDdPv5sVa8L4t4R60+jBF+oXPHEwet3ItfWu
	 ZBcLEBKjaNd/g==
Message-ID: <sashiko-outbox-268225@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.12.y] mm/mmap: fix VMA iterator range after a failed
 retry merge in __mmap_region()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jonathan Bastari Thamrin" <thamrinjonathan@gmail.com>
Cc: "Lorenzo Stoakes" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Pedro Falcato" <pfalcato@suse.de>, "Jann Horn" <jannh@google.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Sasha Levin" <sashal@kernel.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, linux-mm@kvack.org
In-Reply-To: <20261213-m1-mmap-retry-v1-1-9ed164569106@gmail.com>
References: <20261213-m1-mmap-retry-v1-1-9ed164569106@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 09:51:58 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 2ACA61C0014
X-Stat-Signature: ojnu975ei8mdd3hzpsbf8ity7ecotbqs
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797241920-54629
X-HE-Meta: U2FsdGVkX19cDTyfcvZL8VaxVUSAg7/KY1PQD0Ui9L2abLmW+VEc0JiqNkbzLwIbz09K7AmhjLYGN/+2afOj70Lzkux1kyXDV3gMVbWLuh0O2vm0hqX51+VOQtWy3r2DlAvhi8h2SEpAzTAE/HW75/9fInvvlgrhsrR/CaMf/kbszkZtNltAjfe+afUEfgzs0P0liSuYou02CdYC+BXrNk4ESI8CNHZuEJjmqVmztPfVdK6EAIeK0jwrMibzx6VR01CdNAOXVwvGoVkv6+uCYBnRVLRgQUhd/QtsTUAP5PoYfWvaAi+zxuziMyVzqdofTNYDaubEla7cPgTYZZXYOxUN3EtFVCz9YJfcWjiGMi0c6DBscQk2VMko62dBGKlOVH49jmeNV9iT57dYZdn2VWrwphmv2U6FjvDTrd+GF8bo3QwUrN28nWf02w79h/820W3fnFqOScc0xLJYDEiMCanlujygiU6A0JNT9Kcasz417V3MFAC6kYbF3RM1uXNLD+S84g1VCN8WD/RtMBC+gGLmyaXl9rlWimS61dobPGxwL83fbdXqmGux4jkn7zHOApOz2anpsqeneqDBfWx6Ub/STpbbWjqk4jToOc2mGhXV9ITnmBpi3pTF27v1AfPRnYVSt28c10fS/VyuARpjC1suCCUC/tW1GuCyQt6doLb00P9n+MXGaVFQfY+aMc4B9wYg+oG4MG93F51yCFPcAnfbZSLBy4A87PRGUvY4c8wkdkt3t2VvYVhV02vcyWY5Nd2064tB04zPow2kbkG4eEyKzBm01xtjwFfu0shHxLWwLGWfPy7liVMWlEFsdpnHE/4FQ7gC30Jlq/dHboPvouuxr45XzTZJK/4FaP+JZSjYR7a+ULGuPQv7kqX7468+FpG16i6PXLmvAr6acTD2q29n9X6rXpDO5DZm4KJFmG9Mj2igO3Ff9zrzFtjlm7XAF/VfkVNK3F0VWozfEiW
 l2ZIK6nW
 ARmZmKLJCIuCWqGH38GSRI5I7RqgzJmfFsmAdjoHWx/svZWhUM9kh3mov2HYvfk1KpIfY3VYpRrSpNS/avoV8AK9wt2JqGcP/CS6k9Q2njikClm8RzJ9XzXlkoKDlhHn5K3wcRjwvi5mOm3jo8i6fcquPR33yHpAwnceX0R+G0ylWwUeLuJefUWn7Xrm8DsgKf1M6Jy6Of9Tzp/9jKvXeacqPIvgsk6mYrJyBpV7EZMFvWeSRHT7GGYrjiGXnwXC0aNmG7dirVHhSvrFbYAXjLbapTiYUNSjPteZZwzRXJsIw6NwHTvk9kTyZAiwRwX6psJXWbTepV11x7CqlR4Bn0UcBFqtb30NpWyNJjhY9X5FFCQB+NPH5m5PTxlb7uLblDPGmyeofM+W+OJN0nKmayXhJfOdZOipkhqe7PkF4Fu+5alFYTClrFDE8TrImOZ65kaf9GbVUWDnAnhf6OHWmrurSp7pCVatqLCW5S/VTG9jT9fMeBzADlAQHqBMd8kl2ASaYvATwTKHs0PlMe1DrAkxMP0civnNllUXiorQPmiz3o7u/Yw2NwKF2h/KAjEVsZ+Jf9r0qQcFazjCsvYKIqWJUFvJL+xETAP2z91FI5NzSinyEChFdfVdFbpY63g14lS64hpyZ1xKtPQnotRZRaOuKI/z1CpVDwKcDByajI3Y65+ARlI0MbsEmw17JmACWB0JMIUXEzP7UqnMc6EJSLUGw/XmGt9lJKfq0sfmZpdFEst6J0BQy5JTb4Ot0wLtw6hgASXPAg5BV1NDe53ngB2D8HJeO+jIZhBKqFCibY8QQMmbXVcA9QmdGsrhUzg1VSAot
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: missing vma_iter_reset() before vma_iter_config() in
  __mmap_region()
--

commit 573b0b6b677ce8f7e13236d1869b03013a216477
Author: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>

mm/mmap: fix VMA iterator range after a failed retry merge in __mmap_region=
()

This commit sets the VMA iterator range back to [addr, end) with
vma_iter_config() before the __GFP_NOFAIL mas_preallocate() fallback
after a failed retry merge in __mmap_region().

> diff --git a/mm/mmap.c b/mm/mmap.c
> index e2c51c6ed83d2..a62c130ffdb04 100644
> --- a/mm/mmap.c
> +++ b/mm/mmap.c
> @@ -1515,6 +1515,12 @@ static unsigned long __mmap_region(struct file *fi=
le, unsigned long addr,
>  			 * ensure the allocation for the store succeeds.
>  			 */
>  			if (vmg_nomem(&vmg)) {
> +				/*
> +				 * The failed merge can leave the iterator on
> +				 * another range, so point it back at the new
> +				 * VMA's range before preallocating.
> +				 */
> +				vma_iter_config(&vmi, addr, end);
>  				mas_preallocate(&vmi.mas, vma,
>  						GFP_KERNEL|__GFP_NOFAIL);
>  			}

[Severity: Medium]
Can vma_iter_config(&vmi, addr, end) trigger MAS_WARN_ON() in
__mas_set_range() when vmi.mas is still active past addr?

vma_iter_config() calls __mas_set_range() without resetting vmi.mas, which
warns when mas is active with mas->index > start or mas->last < start.
MAS_WARN_ON() expands to WARN_ON() without CONFIG_DEBUG_MAPLE_TREE, so
this causes a kernel warning splat (or a panic under panic_on_warn=3D1).

This can happen on a spanning MAP_FIXED mapping starting at a NULL gap in
the leftmost leaf of a height >=3D 2 maple tree.  The earlier
vma_iter_prealloc() returns early from mas_wr_walk() on mas_is_span_wr(),
leaving vmi.mas active on the root internal node at offset 0 (min =3D=3D 0).

After mmap_file() changes vma->vm_flags, the retry vma_merge_new_range()
calls vma_prev(&vmi), which underflows in mas_prev_slot() with mas->index
still at addr.  If vma_expand() then fails with -ENOMEM in dup_anon_vma(),
commit_merge() never runs to reset vmi.mas.

vma_merge_new_range() then restores the iterator via
vma_iter_next_range().  In mas_next_setup(), mas_walk() lands on the NULL
gap at addr, so mas_next_range() advances via mas_next_slot() to the next
VMA slot with mas_is_active() true and mas->index > addr.

Calling vma_iter_reset(&vmi) before vma_iter_config(&vmi, addr, end), or
using mas_set_range(&vmi.mas, addr, end - 1), avoids the warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-m1-mmap-re=
try-v1-1-9ed164569106@gmail.com?part=3D1

