Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0AE83606A329
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g/Rj7Dz/
Received: by kanga.kvack.org (Postfix)
	id C54686B078E; Thu, 10 Dec 2026 06:29:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C05476B078F; Thu, 10 Dec 2026 06:29:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AF5356B0790; Thu, 10 Dec 2026 06:29:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3D0F66B078E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:29:20 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 981061206AB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:29:19 +0000 (UTC)
X-FDA: 85527852438.11.1CDAB0A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id B884940003
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:29:17 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="g/Rj7Dz/";
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796902158;
	b=n0ln1Nys/n67F/5nnRta/beOQnrit9OOjYqaL0l/BtAoo589Ng4C6B854ynXzFGcudLAkD
	47PfJiFrWnYwInu88RvFlW+1rt3kUPaWW19u+1Rj632KsxTHa+E4L67SFN2OHch6sHVnJ9
	PewkG5fWMh4XKdDntRsk4+NkqbMBriU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796902158;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q5k1cZiLeXTJUcPmUa/RmpRnAlV5OaqmcRJgKRlcW4U=;
	b=6iSm6TMAXoWlnL05BxLyzW3/jZm2YV3pS1A4MqauYYhxBcd8UCmHsafvsbxJ4Q+U34XteP
	jk6pPGimp0jp+/IYjpxAbVPxaadnpQRsedBUGGlNaVptSam1MZcakJ6uoEr/+w4rU9ZXHg
	a2P/iGVRqE1636QCtrGjUiqbQASeUb0=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="g/Rj7Dz/";
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8540342D67;
	Thu, 10 Dec 2026 11:29:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F4371F0092B;
	Thu, 10 Dec 2026 11:29:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902156;
	bh=q5k1cZiLeXTJUcPmUa/RmpRnAlV5OaqmcRJgKRlcW4U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=g/Rj7Dz/ulQGgs0Q3I2aCSci6niosy1AkT6llUsAH8ZUyBWowZdq9iSDZCrm2xaNe
	 dJQNyG1dFfrTTbo29nibV7Bpgi/NIR4ZwhrUvnnhzDE3wbykX+ZS5ZrMoztPmQSNXR
	 4BcZLrfZef2rB1lGLRzccRToNacu+opl3xgMmpz17b4BkOCfqczqBGjmUsquiGKhRW
	 haOMjfvuU2yMOK4OFpRgOkQrT0wePfJe2H8xcooGomFbWdSp1wRViCnlMSGirfXYpH
	 PeDanglUplKZxn+Kyg86bz5RC0TFMfbtyUOX7Bi1iIOqI3G1jJrACzvvdlaa6/G1l9
	 GCRhAToKD0wfg==
Message-ID: <1c4a3331-05f7-4540-8017-d9e57f58c2d4@kernel.org>
Date: Thu, 10 Dec 2026 12:29:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND] riscv: mm: make pud_leaf() only care about the
 leaf bits
To: Jingyi Sun <1045704958@qq.com>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <tencent_7367D11A5AF64E6FDC8F74BD2A6884C6E009@qq.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <tencent_7367D11A5AF64E6FDC8F74BD2A6884C6E009@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 7ydi8g64tpjz3bby53ucr3ix1kqx4zsm
X-Rspam-User:
X-Rspamd-Queue-Id: B884940003
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796902157-399000
X-HE-Meta: U2FsdGVkX1/HIJnhHMJIW5i4h6cgDY05EtX3yURLb8DOSDNdqhzuNE7ocl1zmTnRSY8qCgcGjp+Uz/1MPUR9MK56F9n049MA80LqlDiJ8zoLCLmkmtFaGnsxBDP95ilekwngeiRWSw1OyLngOqL0P6a8PkW39PPRQ9mAcFP5ylUauuBg1tqRruxIAvkOe4r+YQ7tFHB3erlKpbM4fNw/5PfOiUn2BY55JfwqC73OHshbzOMXTPsbFFDYZJO8VvCabp7E7f5EKKyjbhEp2OnbjhaAszlBabhAUHamxW5BYlXUbd5uMbjMc5s3U7jbkaHMcw5nLrk50YL2R8B9FTsUOpAsbzyXtFC+Ja+r4xqGZSpn6WbZXq6eFX0b/uSxrvEFJk2806auTydQhVAQUF3x5btsUECWLWEXH3r+QbqSEjtk3ZPPKfFvybP7ift8jz2SPI1eIN89HUbuFNShv5EQgtu888rxKe6pT50MkzNTt59Onns2PkfDvEJJKocxY6FmJ0hn4Qj1HhbsO6gsZ7vEzGqQMr3PvvCt/Ba0OCqikyNRBN9U8vl7fWAFhsPk+VF6fa+m/08hc+qKEckOPLa9rzS2Bw9ioQ9nc/FnT6n0ikbcOXDKXFyTg1siGW6/njJDrwUSHG4Hf7hT6qiE0kW+eCEpISgIr1z+2d7Fa/etdwU7XZUeFmow6lCEkY+gZl6OUFoSvzDUDr8D0hKGybmpxZBbHhy+K3g474lO2P6XzgrTYW4x+A0jmA7WdiGmJ5vPTx7t1wx1IQJMIKpixXYZD5wjl9bT9kV5rE0qhVqtMqgrMLa8zyiLQZ24I7JEohxURsNBB9wxJ29QKLf2m9kiivuvczKaw+QYE0ZdpNDZHS6mMaEP5QOv1NyNKS/m5iFjq8r38j8NmNyGu2b1PbIhZYSlS8WuXtcgpdpTIgRhFlLp/dU3PmFizlfzzp6dLHaftq2jN3IfkOh2uATsDtB
 lKjPxe74
 LFz6QetGBw+yrLNIM4/Ly06Lv8jucE6Dn0iTEHHer4XfabifwEzSt3hRafB8/CqyBRtZWBlRnHDJ3BTgAOwdCMPKOv0Z4lX3jzuqJGAt9dy+UOGLDU7XHxMN9GjQKJPadJlefobU1HIHR9+puZq/mHXlsoGAKKCleUFs+IAAVgUJSyfm8Mq8tnuLMwxnMaaIQI6/dCEiGSHLJIDonZLDNuuYRPP6FJbHB5g1DE18I77CiGiCiSV/dkIQvq96EYzVEpKSXH7hPg7zzT0Aixz68JfE6uZB7MkUxO/vZVEjat0o5JV0FDlqP8OJIG8Tg1kaxVrpFPf88SEbVDBhUi5y4yoPwZoRO/WryC8VEGU1f9D4sW8RZHkh4aH1MdRHCZkRmEsDliRUxtMLUjhoDzZkg1xWJ4057gQY8iJkGfoSx4JG/qZr5corGdb2/ny1r7XVcdBS9417nctxN0Kw12XTAtmk6mBN/SXcTqjuidZ9yA0J+oS1ZRoZ70H1ecOh8XanTnfFeRFhjB/+FspRjnnA0iv/h2XC4pUFv2h5aJY+j9ePv+zVeODbEWRwkaxrmK5IQBynN5aNsVPuxrds=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 12:23, Jingyi Sun wrote:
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
> ---
> Resending after two weeks with no feedback; no changes from the original
> posting, and pud_leaf() in arch/riscv/include/asm/pgtable-64.h is still
> unchanged on v7.4-rc6 / riscv fixes / linux-next.

I'm afraid risc-v maintainers are not responsive these days.

-- 
Cheers,

David

