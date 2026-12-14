Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7BC2C606A329
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aboRRUjG
Received: by kanga.kvack.org (Postfix)
	id A740D6B05B5; Mon, 14 Dec 2026 05:19:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A4B8A6B05B8; Mon, 14 Dec 2026 05:19:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 960696B05BB; Mon, 14 Dec 2026 05:19:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 75E566B05B5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:19:25 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id DA5E7A8A2F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:19:24 +0000 (UTC)
X-FDA: 85542191448.25.A12BC3E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 50F3C1C000E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:19:23 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aboRRUjG;
	spf=pass (imf18.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797243563;
	b=2OVtfDSamwk43BcGLSwFIalcddRVoRTHcq5IbtgBckxRcYVumKBKWcJQ6/AQtD8eZ6uJrK
	D3s+Jv0yQ4sumzF9/VL3cPvos/DdWpVHEMyLkV+PNl0hBsJqdr7WnfAKLsTWUEmDDvqSOu
	5sc/lScR0hH5YUFV1q75iypu5+HfPD8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797243563;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mZ97qRascjTon+Cg/w0GhXlKRB7/n26FFzXUQUFpVmw=;
	b=n8XU7zuQoF6cv6OLIKukFG4Sy1n6smTTphHtQiyLN2OZlVu52sdG+s8RGTbdtW18xtyN4C
	AMvZ85d7LZtc8zUt+bIoJc0fZQBdYITW8Lxa3Ft9p2oMLHVXl2In262bABb/WcY9aWwuoT
	NmaTPDgVuN/0eMO/1+QnMjYCKcbbs/0=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aboRRUjG;
	spf=pass (imf18.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A485E61CFA;
	Mon, 14 Dec 2026 10:19:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAF231F01563;
	Mon, 14 Dec 2026 10:19:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243562;
	bh=mZ97qRascjTon+Cg/w0GhXlKRB7/n26FFzXUQUFpVmw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aboRRUjGK4/Sh8Ex0o8VQKQMLApk8lntyGhR4id7/nP60P/xJZXFD3u8kPo7vCxQ4
	 t5VqimZp9OjNGq4ixlCLIsKxwiJ10X9ddECCRXJ6+z/P9h3n1x+GQuGxRaBJdzbVIW
	 4HGiaN1Lcu+Vl7TlO31KQqDpO8rSbT29Gh35LP5NagE8fI4HNuGsuzKZBZU4fkhZfD
	 DI1RCHjQ0o9MCZQS5cL9SBHZOKXnULSU9d6X4M6IcewkAPpKWjka8PnuM0nZg6fjn6
	 JsDiFfNNf1ZKdn7IB2R5ewXGeCQTMFMeBwc5wd+4l3gXuwu/zvJAG9AXKsaTiXcjvb
	 1P3EMxT65fNmQ==
Date: Mon, 14 Dec 2026 10:19:17 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: thamrinjonathan@gmail.com
Cc: stable@vger.kernel.org, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Sasha Levin <sashal@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-mm@kvack.org
Subject: Re: [PATCH 6.12.y] mm/mmap: fix VMA iterator range after a failed
 retry merge in __mmap_region()
Message-ID: <ax_ABGlLnMbfTdoq@gremlin>
References: <20261213-m1-mmap-retry-v1-1-9ed164569106@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213-m1-mmap-retry-v1-1-9ed164569106@gmail.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 50F3C1C000E
X-Stat-Signature: idpg81umqjfz1mdkrcqs33rqnapkopjo
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797243563-7123
X-HE-Meta: U2FsdGVkX1/PuxCPsCSh4Hn2bmj27iZ5JEat0xUlz1jOd++bTucoatG6btngEp2Ad67oQ8tcL5wou0itQ8b9XNU7rM98UiMTSYWakwx0yKBDVjR7uyqON5YswAMawIgkt549Zt8vKhe7/Hiy+XH/IggQYdyzuLgUWgFWpYq5xUP9p6IIIYpbyRF9cFqwcEBGyip3Qxkqj0XElBjgpG9pA2FDJQZ2YuBSQsCC0mlgNwV5ooJgp1ifNHk2CEcSlczJcNxtUAzD8uNmviHMRyFZyWBtVa+/aye0tC16qBbPemr2Y0Qz/+EsVBmNFOVHaQi7wOSrsmDPciqa1QVLWIUdl4nWkThyr1h7gqrEM/KZTPFk7sOSr1B5rNMvl3YfMwOntj01NydtDELjU7WwswuVCFP19XxKaKwOsAuPZSGFX+A4CCtOGanFdC6iBCKwB7/WG504+mrLT+QkeRibezupTS712RUP5R/0/Zox+Q4S03CEAHC+yU1UGwT4QF73iqWh6Jus8MXyf3WThUikoqeEuakhBGZLgsHXmHuZhAvCuS91rsmUzNT5Xx1UvxZ9ADIbw1CIAKEJuQVzEU35THUpKvZf8AMeuNbxOedypCDptFGJfSmWSt04/F1/F7mUA6b4z8jMS+slV1sXgSEN0d7fxVWXJ+Le1a6mkoAqhGZ+9dZ995n+IqmRS6o+vUgd8vS5Abdyv/Z3U17jXahHy9k4VK0EuFdzLtdPdM1U0Lmhi5zCNxdcsg5UMj2lY7PqA9g1SQqH49/Fp7DDGsRhmZKIqjhPFcnKTed53mZvD/tl0Ifix/0H6TCHtXvKity36V5o6IZPuwpQrv1EWgj1Ar00Eyyll8q7X/bzPmUFe8HF/V8Tb743pfsZfwuLS8M24q9rHO8uxz/jrJY6Vc74WCCZtBU1YuvMWECuJSz72FgzyHL+xjxCRA8lcTKJJ0L8Pj7kTdo3dEkjxcBIEMZmEaE
 j5zYVUJu
 qgsV09rNOX9rTHikWeoygRx9QWl5A9D33qWH8D0GnLXnc7D3IC7L3mrcMU4FNn8K9V0ibDc9XFOFPTZIrZ5Fz0u0rVYS9tidRwA0W2A/G+7zJgaVuE6929WfGNdSGaw3BM6f9mAMaG0MfshJV9NrQMYbjWk38Izs8r1P8ElZVO6iIOzEIf/SvHbsqh/u7ZIA1sOCIn+zlQxqrRyaPdgQ3PXTWOCCjWvSyqEoB9djahOauFLYVwrjvLD4ccmrgWV2IeoCZ3l9UKm71rEwKUgcM6fJGb7OcQK3s8t9PsrJGLc8eRtkbFPpTpwJZXLCbMtff0KMOJPb0FecfgG0hvCd0CoH2cVSb3XsbfWhk13gm+BGE+MuN62LZp0FIm47KdLWX7S7sK63eFKzvl5R+2MZaZthEbfmd2uY/w8bIjOxQGO/5klLi74rWDgzssjzcolarMqt61xULGU7bZbOXsLMbL37hWvlh50NsjVAPeRxfxK4VfHEo5xyKqhlWRA5OS39FQHidsXOyGeR1/011cOGWiKRiKmInIM+VFYQGkfgx6vCIccDwQxzD2V4Rr8ksPvAvt+td
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 04:51:27PM +0700, Jonathan Bastari Thamrin via B4 Relay wrote:
> From: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
>
> When ->mmap() changes the VMA flags, __mmap_region() retries the merge.
> If that merge fails with -ENOMEM, it falls back to a __GFP_NOFAIL
> mas_preallocate() so that the following vma_iter_store() cannot fail.
> That preallocation relies on the iterator still describing [addr, end),
> since commit 3cb721578ad9 ("mm/mmap: fix __mmap_region() error handling
> in rare merge failure case") dropped the explicit vma_iter_config()
> there.
>
> Since commit 97f295d2d436 ("mm/vma: update VMA iterator state on error
> in new VMA merge") in 6.12.119, a failed merge that moved back to the
> previous VMA restores the iterator with vma_iter_next_range(). This
> leaves the iterator on the range after the previous VMA. That is the
> gap, which can extend past end, or, for a MAP_FIXED mapping over
> existing VMAs, the first old VMA, which is still in the tree at this
> point. Before that commit, the iterator was left on the previous VMA,
> which is not [addr, end) either.
>
> The NOFAIL preallocation is then done for the wrong range, and
> vma_iter_store() writes the new VMA with a store type computed for that
> range. In the MAP_FIXED case, old VMAs that should have been overwritten
> stay in the tree after vms_complete_munmap_vmas() frees them. This leads
> to a use-after-free of a vm_area_struct (for example in acct_collect()
> at exit) and to bad page map reports.
>
> Set the iterator back to the new VMA's range before the NOFAIL
> preallocation. This also covers a failed merge that did not move back,
> where commit_merge() left the iterator on the merged range.
>
> This needs an allocation failure in the retry merge, so it is hard to
> hit outside fault injection, which is how syzkaller found it. On
> 6.12.121 with KASAN, the reproducer crashes the unpatched kernel and
> runs clean with this patch while the injected failure still hits the
> retry merge. The mm selftests map_fixed_noreplace, mremap_test,
> mremap_dontunmap, mlock2-tests and madv_populate give the same results
> before and after.
>
> This is a stable-only fix. The retry merge in __mmap_region() was
> reworked upstream after v6.12 and mainline no longer has it there;
> __mmap_new_vma() sets the iterator range right before preallocating. So
> there is no upstream commit to backport.
>
> Fixes: 3cb721578ad9 ("mm/mmap: fix __mmap_region() error handling in rare merge failure case")
> Fixes: 97f295d2d436 ("mm/vma: update VMA iterator state on error in new VMA merge")
> Cc: stable@vger.kernel.org # 6.12.y
> Signed-off-by: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>

Ahh damn yeah, it's the merge retry we got rid of in mainline.

LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
> Stable-only fix for a 6.12.y regression; mainline does not have this
> code path.
> ---
>  mm/mmap.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/mm/mmap.c b/mm/mmap.c
> index e2c51c6ed8..a62c130ffd 100644
> --- a/mm/mmap.c
> +++ b/mm/mmap.c
> @@ -1515,6 +1515,12 @@ static unsigned long __mmap_region(struct file *file, unsigned long addr,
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
>
> ---
> base-commit: 9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4
> change-id: 20261213-m1-mmap-retry-ed089899ce7e
>
> Best regards,
> --
> Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
>
>

--
Cheers, Lorenzo

