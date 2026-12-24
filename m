Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B5C2606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 19:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=ed+CEikN
Received: by kanga.kvack.org (Postfix)
	id AA20E6B00EF; Thu, 24 Dec 2026 14:48:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A790D6B05B0; Thu, 24 Dec 2026 14:48:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9681B6B05B2; Thu, 24 Dec 2026 14:48:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 594116B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 14:48:36 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 231F2A8962
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 19:48:34 +0000 (UTC)
X-FDA: 85579913748.11.ABAB5CC
Received: from sender5-pp-g120.zoho.com (sender5-pp-g120.zoho.com [165.173.182.120])
	by imf31.hostedemail.com (Postfix) with ESMTP id 1CF0520006
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 19:48:31 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=bmak.me header.s=zmail header.b=ed+CEikN;
	spf=pass (imf31.hostedemail.com: domain of brian@bmak.me designates 165.173.182.120 as permitted sender) smtp.mailfrom=brian@bmak.me;
	dmarc=pass (policy=reject) header.from=bmak.me;
	arc=pass ("zohomail.com:s=zohoarc:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798141712;
	b=sRJIP5W59MtdBqporqnz1L99a+5SwYN3zoacHmPvNHWcIATS99aacEpljknzZmaca/vvqw
	KRM0jP4V2FkihXHwXr/ZK0RTP56zS5KB23kUsL011H2fvzBKm2ka4yztqukd9W3RoQiNGk
	3hjwiuS99yRPaNVyZboAMHEMHkwpe0M=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798141712;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hPaYjIQSPfAqeKN0awkp4h4xV6zHQl+0IWdQejhS60A=;
	b=xmJMu8u6Bh4Dpoj9kUDr/NrwISjOgw86DipFzNWHLPylLGWbZtbEq4FTPwuyAZADuHB17p
	vUdBZYAD/74Cc0uxLWCipEMB8zaWWDKwi5vK5LqN8xCfMVNAPIe6c7wbyhR8dge77lpD/r
	PJzONLB112IAez1/xBIDZdl6QUVW+/Y=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=bmak.me header.s=zmail header.b=ed+CEikN;
	spf=pass (imf31.hostedemail.com: domain of brian@bmak.me designates 165.173.182.120 as permitted sender) smtp.mailfrom=brian@bmak.me;
	dmarc=pass (policy=reject) header.from=bmak.me;
	arc=pass ("zohomail.com:s=zohoarc:i=1")
ARC-Seal: i=1; a=rsa-sha256; t=1798141694; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=YpMkUUibNr13HtjjB6rTFcY+vue/Qxc1eVka5cXFr75zUBv3RlTwD+qNBAu+6DTyJjeKlrfhYxdOGndiCazBorfXo/7XqBTPHkUVhPQwF/0mR/Hn1z2RonJ0R7TJix5mr+Vj2de0J3JfdrX6PWBwvgMlQNodhZ+NCeaiV8XyrXI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798141694; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=hPaYjIQSPfAqeKN0awkp4h4xV6zHQl+0IWdQejhS60A=; 
	b=jtv2feCbeKQyLglGe0zSFXZwNLUzvjMGkr+Ndg63O1rKtDJ9QNdpd04ecgTtXzdZBSxQteco2gcJpIfXLVeCt6iXr77X0e4PLGAbs0yRqwcQghw9kat6j5ZyErxlGfa+ROSRRlfHaagwe6zKPLPSNXjvvXeppyWThjeH69dk7tg=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=ed+CEikNygZ5/1Lhq/yZia3X1d55Xs43lL0vujKzhjlHW6T/x1jdWpSiQVLEyqY0zd+kDXUeuQQ4PfeODjlVCaFt1N3Eafpl+2B3wBWZRHUoO9IL1Ef+qhslzqH3iyfQdcI0SLnnqD9r9OEkjEJYD24a8HK2NEB2FY2Y+ylEp/A=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=hPaYjIQSPfAqeKN0awkp4h4xV6zHQl+0IWdQejhS60A=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798141692644692.9053774229825;
	Thu, 24 Dec 2026 11:48:12 -0800 (PST)
Date: Thu, 24 Dec 2026 11:48:10 -0800
From: Brian Mak <brian@bmak.me>
To: Jingyi Sun <1045704958@qq.com>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	David Hildenbrand <david@kernel.org>, Pavee Zheng <pavee.zheng@gmail.com>, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH RESEND] riscv: mm: make pud_leaf() only care about the
 leaf bits
Message-ID: <ay10-UVMJblwp4hf@bmak.me>
References: <tencent_7367D11A5AF64E6FDC8F74BD2A6884C6E009@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tencent_7367D11A5AF64E6FDC8F74BD2A6884C6E009@qq.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/298.138.61
X-ZohoMailClient: External
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1CF0520006
X-Rspam-User:
X-Stat-Signature: uazi34daj5hdh831xmnxsr6r8tu5ahu7
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798141711-730211
X-HE-Meta: U2FsdGVkX1/q35WS6Ub57KN+huGeGXoerJlTLhgcdc4qeBEq1kPwN9lV9BRjIPbWpsMqjwTPDZA90G1LWipEGJMGY0YXGD4YtrUntr2efNtt6p8vc9cwrwVcNILL2XGOXisaj5+ajKqpnUVGNHXr8lglnUVy1jQiG2MpkC9AR2FJ/b+8Md6UJIOkFPDu4sX7daOqsPh58/UVfP55hDy2DAMCP5CIHWPQYY1tUktyjtMmNPPM/j2wDcmgYvIW5xFSWRXPxx2ilem68DqyLwcGo3LEexslFxwJkK9XkPFQtsyuP8JNpOQJvy0f6B4fuO604d1vETsKN8CiCK/cqKBUPjd8gfIRdE5VzT6khvARb9DTBFsjMNuV0HNA888OnE+EbXAU+mvCZErIGTHKlMWxWQak8XYMpKyqBaaUnwP6NKiNeLmYxpA2Z3aC3Q+/Bz4k0rAb6QaPskxDtGDcrM/zQm9A+S7ifGup7L5DzIOyVywJWYct5MhTMroXkpLbGSdvSJ9FQFQl+WsFHweGg3iFIyJjdt8xHEJ61076y8qbQkf+trR47DgvpwoDJNIa8I8/R3N6MxfksJp36KcKNxQefJ9TK4OOhnCAWv1YrUuHRabg3a6tYCMyZ6DWFge9tWo2Gmg3Dz4HbiUXyyBz7VJWVr1YR1ON5Qj5PEoSYGiPOKnQXoihrdOEnT94D09lNN6+GbfYU35XuCazqgg37Vvxatd0RGViiaVvcC9e9EKD3+8HK3HidFi8307d1v3iFZCqZKUXBwBsuri5eeW7c4ZPR086bzsBkDiRX91s2GhoZt0jBNEOVw5ZP7OYXcuYJmakd8awLXy0Nj2yCJwZDNxLrC9iB/PvnAU9Bp6Vbww2KCMRvCW1Dvfy+FH5W35/9x4FWRYtImP1pIlU+MUF9YCchEBW2h4s9OZts+wIZLfU9xwpdK11FNyCy7EplOUlRwbID84ND4FjBT2h/KGE27r
 mPjMX3js
 eD2L6Of/d/PlQYXGbaLVXZAzhD5Vnpuzm7wvO1yAOwlNcyDaYRd2puL1L8E9oZr72oEbTcLJC4qbyJVQslYJlyLiJ1S20Tr4Q35syV5HQMkz54i60US6WPvkbOQu1uvDaiF+XzNVsuW76DOQpEvTK4BY+xxX2Lwl8H4BQjrAslldQlkDsBsHlf7/2p/EptGX2fia7CAtcU0gQqAerk3Gq8xfcdCsVnPugJOlJoql6fJFg/iIr6K7C0vldKN3vr8B2fmenLWOeIj+E6yP76bw/MUK9Z7oaWjo+sbVALbJJeIAwLjZiHaQ0reOiI+w/aU/0q/0JmA7CMl/iF9nNDpB9se3XUNMFuxMGvX/IeBVUzds1HJ0LzMVkIhr8IcClTpZMFpKCedOjrFmdyypxaWxY/BkW/q+nKbXijFGNmq0JvXur2j1nESF/xQeW6UUtVTZxj5924MB0y1gvjw+MtI7/yFZYc2gNI9zZ2G39+iV/kTS1owYNwLPp2bkfoUcoP3c/xJvsynSzVvqzspF9T8C9h0tqtRwa+3XszJ027qCjACd/TvkbTA9N0PyRRqCT2zpEBF4IxyDg1KYNDxrC7ZtInE/smqXfwZpALRA0pDvIupQ7x0DDvVouXLj1Z0uRBTWmCwUvyNLCW+QG8NJDA3CJEnA1m1YdmghHEFwQqJbPPkx6J88XPrPbdAORrqgHrqcdTcUMKQlY6H7WKOqVnZQdp55H1UoW/dhefSohIh5c6IWVzLNx5hysETF+Jq2H/TTu+bPWsRhN91+2PS6H36yz1IzbMvP160QOGcC1TxsctBZjbvdJyLgVQ7DuTumwL5yjN7js52LMalQRlbuMBqrNZy2S6P2PrhrCJnfvN3hJbpk+/DiMnLY5kf/zQmgnIfp+PW0/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 07:23:39PM +0800, Jingyi Sun wrote:
> Since commit c3cc2a4a3a23 ("riscv: Add support for PUD THP"), riscv can
> map huge PUDs, e.g. 1G pfnmaps of VFIO BARs. mprotect(PROT_NONE) on such
> a mapping goes through change_huge_pud(), which writes back
> pud_modify(pud, PAGE_NONE). PAGE_NONE does not have _PAGE_PRESENT, and
> pud_leaf() requires pud_present(), so afterwards pud_leaf() and
> pud_trans_huge() return false for an entry that still maps 1G.
> 
> Core mm then treats the leaf entry as a pointer to a PMD table:
> 
> - munmap(): zap_pud_range() skips zap_huge_pud(), and
>   pud_none_or_clear_bad() reports "bad pud 00000001000001e2." and clears
>   the entry.
> 
> - mprotect() back to PROT_READ|PROT_WRITE: change_pud_range() calls
>   change_pmd_range(), which uses the physical address of the 1G mapping
>   as a PMD table. For a BAR that address is not in the linear map, so
>   the kernel takes a paging fault at 0xff60000380000000 (the linear map
>   alias of the BAR) and oopses:
> 
>     epc : change_protection+0x498/0xf74
>      ra : change_protection+0x2e4/0xf74
>     [<ffffffff80263f4e>] change_protection+0x498/0xf74
>     [<ffffffff80264c18>] mprotect_fixup+0x1ee/0x32c
>     [<ffffffff80264f96>] __riscv_sys_mprotect+0x240/0x344
> 
> pmd_present() already treats _PAGE_PROT_NONE as present, so PMD-sized
> mappings are fine. x86 had the same problem with PUDs and fixed it in
> commit 144bb0aee33a ("mm/x86: make pud_leaf() only care about PSE bit"):
> PROT_NONE entries must still be reported as leaves. Do the same for
> riscv and only check _PAGE_LEAF in pud_leaf(). pud_present() is left
> alone, so pud_access_permitted() and GUP-fast still reject PROT_NONE
> PUDs.
> 
> Reproduced in QEMU (riscv64 virt, Sv57) on v7.3-rc2 and on mainline as
> of 2026-11-19 (v7.4-rc3+), with an ivshmem-plain device (2G BAR) bound
> to vfio-pci in no-IOMMU mode. The reproducer mmaps the first 1G of BAR2
> at a 1G-aligned address and touches it; vfio-pci dynamic debug shows
> vfio_pci_mmap_huge_fault() with order 18 returning VM_FAULT_NOPAGE.
> Then:
> 
> - mprotect(PROT_NONE) + munmap(): "bad pud" in 3/3 runs, 0/3 with this
>   patch;
> - mprotect(PROT_NONE) + mprotect(PROT_READ|PROT_WRITE) + access: oops in
>   3/3 runs, 0/3 with this patch (the data is read back and written
>   normally);
> - mprotect(PROT_READ) + munmap(): no "bad pud" (control).
> 
> x86_64 with the same reproducer shows neither problem.
> 
> The issue was found with a research static analyzer for
> cross-architecture inconsistencies and confirmed with the QEMU
> reproducer described above.
> 
> Fixes: c3cc2a4a3a23 ("riscv: Add support for PUD THP")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>

Seems Pavee Zheng has a series that would also fix this a bit more
broadly:

https://lore.kernel.org/all/20261221-patch-fix-mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com/

Thanks,
Brian

