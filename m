Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 915C0606A323
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=xeOdaJMk
Received: by kanga.kvack.org (Postfix)
	id B5DF06B078C; Thu, 10 Dec 2026 06:23:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B0F516B078D; Thu, 10 Dec 2026 06:23:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A25DB6B078E; Thu, 10 Dec 2026 06:23:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 423D56B078C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:23:59 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D23514069A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:23:58 +0000 (UTC)
X-FDA: 85527838956.15.9EBA48B
Received: from out203-205-221-205.mail.qq.com (out203-205-221-205.mail.qq.com [203.205.221.205])
	by imf30.hostedemail.com (Postfix) with ESMTP id 8A95480002
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:23:54 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=qq.com header.s=s201512 header.b=xeOdaJMk;
	spf=pass (imf30.hostedemail.com: domain of 1045704958@qq.com designates 203.205.221.205 as permitted sender) smtp.mailfrom=1045704958@qq.com;
	dmarc=pass (policy=quarantine) header.from=qq.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796901835;
	b=wMAU8JifgDLoEraCo1w9QZopJ3ql4Hvs6GI9VmRclaNQEgAKN6iKBkJgb2POEshkTbAr5k
	+yVEW3V2muVp6+ZDzdp+jC0FR6BfdkWpG+IAo1z5/QwaeOfHLsBfzhAT7WP/LYh+3zMD7B
	87zQDy23NxVH06oMs8+DTb7GFO4xKbM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796901835;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=pVAJXmaPmtJ8TetSM1KNp1Q4nfSQ3Lv4UKjg3u/3Owo=;
	b=c5i1ClVZLN7zcpg8Ghw56AOS/RT69pOX6em1elmJADgp6mW7pTCtnkQq4yivMjyG6JHS01
	9MNwKBQU3nYI4IKTHWg21DZjhhUqTN9yJ1Uw5PXEVNzHAJ65sl/4jfu0YNvixAsrkt2Zae
	I2iQHWvePdters9aQ91u4HdC7UFYSpI=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=qq.com header.s=s201512 header.b=xeOdaJMk;
	spf=pass (imf30.hostedemail.com: domain of 1045704958@qq.com designates 203.205.221.205 as permitted sender) smtp.mailfrom=1045704958@qq.com;
	dmarc=pass (policy=quarantine) header.from=qq.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796901830; bh=pVAJXmaPmtJ8TetSM1KNp1Q4nfSQ3Lv4UKjg3u/3Owo=;
	h=From:To:Cc:Subject:Date;
	b=xeOdaJMkpMDAkEcKjZWhN2VYqfqXPjny9u0oitUkU6D81LTPHdPVLWYcb14tM+xzz
	 NaPM0haYeNb8PKa+utma6KnQWnW+OE/C4kj5hAmCuz2YxNCyK+1iYaJS1dr+Hv4ISI
	 jkH279LbLI6sAWr2x8FfpwGM3YsXf90q6TxrdDvc=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 5EA8B8A9; Thu, 10 Dec 2026 19:23:42 +0800
X-QQ-mid: xmsmtpt1796901822t01mbo5s2
Message-ID: <tencent_7367D11A5AF64E6FDC8F74BD2A6884C6E009@qq.com>
X-QQ-XMAILINFO: MTEKjEyAppcs0YlQx5QiftC/B0Zizc8qfQbO0t3h6uSG82AbKGnH4Z68WW3M5t
	 /Z8n1qYsoxjSkCRxeKsbZ7r+dxAPZUb+xywL3esXjMljWRS920r+6RlvZQDjYJy83gvmWMeHw4cC
	 xRTO1Pt+uOFVDWAEgT5TVQZSVYuXFPuZND5kWqDM7nBD00HO+u9Z22BuzsgLg1Pgc5mBHDD8xyun
	 eIzlNduLSo48v+7/IBxbHNyUjEOXmBkf1qxvplnC1VQWkQp8WsC8DQFu3IzWpJy9QhqOMqwcRYTd
	 e66VECuVFvZd7GRzag7KAJG8QqvU2ulfF2I7sO/nr1lW58Jtx/n5ZJxMC37wjKsq99Ce6RqXdI4M
	 GZ3wMBYM5FES4uVaLknTfw2RZaT4yG/8jI7998kEKdhYMp/VQ42NaCg7WEUznh2IyWADHTRsIO9B
	 wVtaDBJdRX5GaCwOkNi7GAfpsXexE7UVIPvCcVbnMLpLaOTni/zIagwvhHdJE9RgxBUJHdVpH4Lh
	 8U+x2VD1EClfce9sD7ONykhtDDPp0dxyuh6aHQ7eE90cDU6x0EfUC18/+mDaGCv/yl5RbCXgyuKd
	 f5Nsg+9hRyNBhr1u5pXNUc7Er+d1y4HiHdGdJj2N9lybpez2ksy/8iP9SDYnv/inCDdx2nj8MZ9q
	 mbsFQOe1UpTItl9jyW0Ij9VYGCPQaq25jMmOMNE2USqXorph8J9pfWUelRUXk5A0VDC4hANOrGg+
	 BWv8dwbrBw+5nq+uUA4WqqeVtd7QcygUZ/Gh4OXQVNJGhzqJy5hzT9s6HKy8I9d3R2tOL/FtdD8l
	 QgmYs+RNjVvxFRgTExgi9DMk1/G8peMFYTQs32qTtJE3dxl3zWTnEOdRJ/TikdB/+wEw4xX/drvh
	 YYOMVdd91rr6FmztuQT+IO3JeKctb97MYnQbXaroAwq924ACHCyeAdIB/pFIGyjCAYHsD8lzwL7a
	 fahrbGd011vAIi7QWn8GTQzD3rI6DkFqOHDRtoXWLJwqjDvPy2nf7KpgcNbPkC8+N/ij1/aL3Wo1
	 nqUk7PAu3bn1vau0fRKfcCB/E4X2mpm7Dycdm3qIHeqwbgGuYBs56Fro27jVDcMuSWGP9sWMOIMu
	 LeaDwAzkbvnzU9UxhT6g//v3lqh3vYgRFl/GIA
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Jingyi Sun <1045704958@qq.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>,
	David Hildenbrand <david@kernel.org>,
	linux-riscv@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH RESEND] riscv: mm: make pud_leaf() only care about the leaf bits
Date: Thu, 10 Dec 2026 19:23:39 +0800
X-OQ-MSGID: <20261210112340.402-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 8A95480002
X-Rspam-User:
X-Stat-Signature: 71cyqd4ff1o17jspn6y97acwgekzsuiq
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796901834-256038
X-HE-Meta: U2FsdGVkX19lWnwYp6H0/mrQNzcoLt0IX9CGHxxG9b2NBl+pjXFqoZYK5VswMhO+vWZDzxkGTvOpIKE93TpV8BFAb/dqdsydiWjbSWDGXRPG9TUf9uwu4DQW5gj7VyiWLNxpBiKhlYfGNeyWHdA0XGY6WH0r9TqeZylSHvP/Tvyp54cdv01qOBqJK85sqcFtbGytiUvNyu5QxZcalEVugB7Avbw4a0ibuR2gIQ3wTlpcokaAWXfbZ412kGTV7SvviyC+qBgAYp8VCKYgl66B/AJwSuKwpdaLmOM+nvuz2TAFxvUluEaprGuEBd/QNWWcxbLmmrcyz/u66977p9m8WYuRiL0w1d40CAUA/+D0L0Vnwds9Ldc5A3qK753RTPeAFDHBe+dH9DfC9opST8ukN8f352F/5pw2jS1tmKjDDrAhU1U9ik8jEaEF37vEKn3IaFivvpxKFRoTYCWE6mjpNWiPgwn7Hictkf/YskpqzU4DDDkZLduKKbnReTcQQZSRhyvhpjIcGCU6W0OOMJkQeaeaRSKgUV0LiLkpJwMfJAp4SIRPoSuRpDpFGAaC/4LXbbpDE/3ynI1b4qzBXRDGk04JjitlcGknHfm1kobq2EM7Tianqv4stOQ8HCvDqP3oty4IwDrUTDl68B4FUuUDVV3nFOx/8RYTjlosgNPa2SuMLSCAAxFRHHwpfK7sRV/IedT48C8h30IMXLnJD6l/fMRuiO/bvbR4YLcW0lssmIAD6b4xu2jNG4t7uf5VJ1Yuzjgl5WeC7gWHkONqOgnYqjegG3TN2Q2ZJG7jKgsdD+EBJ/LS7T9I0TjJjUDp4MSoKNp05srJAPWoDrwjYiB6jeaYblmboMs9+mlbchlsqrLBZPjvk1NR9oKfxqcNZEr+Fteoaj8lGGnERYZBqZ417WSjL1N99lwEACLmxzvbLBzCfFCMWmbvY2KygentICVpvfYxuET9v1V1wygIe7x
 gVunO3Qk
 +d8CEofyUcfKwtIhUZ3SQClUGt+ba/iI68+en41iMzpqDA5GUTXeC27U0gh/ZO+BfxW+daCeKR4xmlJ7H0VD1roV6i9+k729k/oj4mIbJYldjw+G/GhoCr0lz5MzujO9QlsUzLuTn5mY+b8i5hpbtUze1poBoLSo4Plw5cD/+W3Y2a/LnVYj7EnicrEE+5saGN6NZ8Blqxl1wINiftsreryn4IW87vabMZuzu42Rk263wPY/yMHBcDUaDar6iAJfzhyoHqD8Ihub9h8PxS+Mdu6rodek5eV8Z7/9b6Dnh5NfoYyLt+RT8HdJYkftNlx9yXpm6rmvJhJsxhyLLxENop3BSHUzZnnmwye7vVxB4tl4fgtTFLwS9I33//qElwJuydkT0JkSyZE6YEB9MltOIJtd+FPTwOFaxW4F0gwxRD2kHIUiN2HBdz8TI5OtYYqpZohoEH1mqXGZLcP+eAIzcKgtJnuVYRTVm+s4PQk1kipWROho=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit c3cc2a4a3a23 ("riscv: Add support for PUD THP"), riscv can
map huge PUDs, e.g. 1G pfnmaps of VFIO BARs. mprotect(PROT_NONE) on such
a mapping goes through change_huge_pud(), which writes back
pud_modify(pud, PAGE_NONE). PAGE_NONE does not have _PAGE_PRESENT, and
pud_leaf() requires pud_present(), so afterwards pud_leaf() and
pud_trans_huge() return false for an entry that still maps 1G.

Core mm then treats the leaf entry as a pointer to a PMD table:

- munmap(): zap_pud_range() skips zap_huge_pud(), and
  pud_none_or_clear_bad() reports "bad pud 00000001000001e2." and clears
  the entry.

- mprotect() back to PROT_READ|PROT_WRITE: change_pud_range() calls
  change_pmd_range(), which uses the physical address of the 1G mapping
  as a PMD table. For a BAR that address is not in the linear map, so
  the kernel takes a paging fault at 0xff60000380000000 (the linear map
  alias of the BAR) and oopses:

    epc : change_protection+0x498/0xf74
     ra : change_protection+0x2e4/0xf74
    [<ffffffff80263f4e>] change_protection+0x498/0xf74
    [<ffffffff80264c18>] mprotect_fixup+0x1ee/0x32c
    [<ffffffff80264f96>] __riscv_sys_mprotect+0x240/0x344

pmd_present() already treats _PAGE_PROT_NONE as present, so PMD-sized
mappings are fine. x86 had the same problem with PUDs and fixed it in
commit 144bb0aee33a ("mm/x86: make pud_leaf() only care about PSE bit"):
PROT_NONE entries must still be reported as leaves. Do the same for
riscv and only check _PAGE_LEAF in pud_leaf(). pud_present() is left
alone, so pud_access_permitted() and GUP-fast still reject PROT_NONE
PUDs.

Reproduced in QEMU (riscv64 virt, Sv57) on v7.3-rc2 and on mainline as
of 2026-11-19 (v7.4-rc3+), with an ivshmem-plain device (2G BAR) bound
to vfio-pci in no-IOMMU mode. The reproducer mmaps the first 1G of BAR2
at a 1G-aligned address and touches it; vfio-pci dynamic debug shows
vfio_pci_mmap_huge_fault() with order 18 returning VM_FAULT_NOPAGE.
Then:

- mprotect(PROT_NONE) + munmap(): "bad pud" in 3/3 runs, 0/3 with this
  patch;
- mprotect(PROT_NONE) + mprotect(PROT_READ|PROT_WRITE) + access: oops in
  3/3 runs, 0/3 with this patch (the data is read back and written
  normally);
- mprotect(PROT_READ) + munmap(): no "bad pud" (control).

x86_64 with the same reproducer shows neither problem.

The issue was found with a research static analyzer for
cross-architecture inconsistencies and confirmed with the QEMU
reproducer described above.

Fixes: c3cc2a4a3a23 ("riscv: Add support for PUD THP")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
Resending after two weeks with no feedback; no changes from the original
posting, and pud_leaf() in arch/riscv/include/asm/pgtable-64.h is still
unchanged on v7.4-rc6 / riscv fixes / linux-next.

Original posting:
https://lore.kernel.org/linux-riscv/tencent_9D774595101D7C0F5A46CBCE69817B8A6E06@qq.com/

Notes:

- The tested mainline kernels (2026-11-19) had DEBUG_VM,
  DEBUG_VM_PGTABLE and PAGE_TABLE_CHECK(_ENFORCED) enabled. With this
  patch the debug_vm_pgtable self-test and page_table_check stay quiet.

- With this patch, the PROT_NONE -> PROT_READ|PROT_WRITE case reaches
  change_huge_pud() -> pudp_invalidate() on a PROT_NONE PUD, and
  VM_WARN_ON_ONCE(!pud_present(*pudp)) fires once:

    WARNING: arch/riscv/mm/pgtable.c:160 at pudp_invalidate+0x42/0x64

  x86_64 (same mainline, DEBUG_VM) shows the same warning with the same
  reproducer:

    WARNING: arch/x86/mm/pgtable.c:527 at pudp_invalidate+0xb6/0x100

  so this looks like a separate issue: pmdp_invalidate() has the same
  check, but pmd_present() is true for PROT_NONE on both architectures,
  while pud_present() is not. I left it alone here; I am not sure
  whether the check or pud_present() should change.

- The reproducer (a static /init for QEMU) is available on request.

 arch/riscv/include/asm/pgtable-64.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/include/asm/pgtable-64.h b/arch/riscv/include/asm/pgtable-64.h
index eb7708e35cf9..1f45ebce8a75 100644
--- a/arch/riscv/include/asm/pgtable-64.h
+++ b/arch/riscv/include/asm/pgtable-64.h
@@ -226,7 +226,7 @@ static inline int pud_bad(pud_t pud)
 #define pud_leaf	pud_leaf
 static inline bool pud_leaf(pud_t pud)
 {
-	return pud_present(pud) && (pud_val(pud) & _PAGE_LEAF);
+	return pud_val(pud) & _PAGE_LEAF;
 }
 
 static inline int pud_user(pud_t pud)

base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
-- 
2.43.0


