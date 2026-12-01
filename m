Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35740606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=jKbylz3T
Received: by kanga.kvack.org (Postfix)
	id 5C91D6B05E2; Tue,  1 Dec 2026 12:07:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A18F6B0607; Tue,  1 Dec 2026 12:07:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 490526B061D; Tue,  1 Dec 2026 12:07:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2BD336B05E2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:07:53 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 96884A0F85
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:07:52 +0000 (UTC)
X-FDA: 85496046384.17.6172920
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf27.hostedemail.com (Postfix) with ESMTP id BE83F40011
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:07:50 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=jKbylz3T;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf27.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796144871;
	b=q5z+f1Jlh4NRNLSIuW8LSnF+lX0eY+r9hAACC5gnUdnUEX9+rsHgi1qGlo4gBzxKGpBzbK
	sl9WsdBWGdes3i8TcUQTqxoZb3I56XBEPE12C6xhhwW6j24uxqSWtEZKPTAXf6jmMN1OlW
	WRCkZWsjICtjoznQx/K/X7ylOWRv3no=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796144871;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GYIhG4qXbhiNNTUHCEPlQlNzjD2IIOu2VXVhd75pLJU=;
	b=6z+5FRLmsl9NQnhczoOJbe8pogb12XbygUx/g+XJZ5QZQRBX8jENfZFsBHHyFieBCstDuq
	GpufTxqEQDxSYbICY+btnaXQ3KUNvXZM/1x+l+uH44ug4KyXeE4SFLjBsFtv/VrwFnnbSH
	DUi2fsDkFUjjSlNihT2eVch7ucSqqpU=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=jKbylz3T;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf27.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E290A1A2D;
	Tue,  1 Dec 2026 09:07:46 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 667A03F7D8;
	Tue,  1 Dec 2026 09:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144869; bh=0g6eQ/StGyI2KDkDWO6IlvIfnP8UrVS8sx1teq53cmw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=jKbylz3T0QKem3jHDRvts5aX4KS9PN/05UoBbn768pSXVMloAHG1II6elz9yLD8IS
	 3d04Jm8/7gXb5a0hZ+8pUkAG2rCmvwm3wjPOCHJ0TahSJ/AmudYaTO9pkOQiLKZzM/
	 Ze0Sl36LOcwuAYJxGM+OSl23X5+BBUAtFVxerXsA=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:06 +0000
Subject: [PATCH v4 04/20] ARM: mm: remove custom pgdp_get()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dummy_ptxp3-v4-4-9dec1da6a49a@arm.com>
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
In-Reply-To: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
To: Russell King <linux@armlinux.org.uk>, 
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>, 
 Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Tianrui Zhao <zhaotianrui@loongson.cn>, 
 Bibo Mao <maobibo@loongson.cn>, Anup Patel <anup@brainfault.org>, 
 Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Dave Hansen <dave.hansen@linux.intel.com>, 
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Jonas Bonn <jonas@southpole.se>, 
 Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>, 
 Stafford Horne <shorne@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 loongarch@lists.linux.dev, linux-mips@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org, 
 kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
 linux-openrisc@vger.kernel.org, Muhammad Usama Anjum <usama.anjum@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=934; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=sMJM1JPs1rT7voiWe3yxYnbDaRCrKkVFCHxzTGaUF3w=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv68WOxhv8XnKiv/WuGP0WZKEdWcgTSrTcyeP
 qG8LQR4VTyJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+vAAKCRBt1cPRWsUx
 M5zJDACqNlLVlzti2LWX+MIqkPZlQDpl4TOHUg8ZcfeHiyVipLrvjdyADb2wc5dtumy6Xc6bwEn
 DIWh3oj6+N0ZyH88g7vOCEKD46aNkPyHRbOlNMufvkEJDP7jt47HCZrOoAuWDIRObgraCI3D42G
 lQAdAmGxIU+oytLGson1D1M/Jm07pp4dGDPKD07OyhB88OFbl/LUyTTYsS7O3z7cDE2V+kfIfgr
 cWskJSUnYFXwguF6lRXo6ao1tS9DS7tRwKla8OAnOL3voTRC+KtjR5LypdNCkRUj2Ocu6W9V0s8
 iND1d0jXyB1+t7W5iiMEB7ghE/veBqPgeRJ+/6wiZ1eimHrTXqXP8CaP+1iVPbOW26ydEBfAf+F
 71lyZrPyWqitprdKoTp6HsLRtyaByU2Sy6gwdhy3WSemar9nJPWcmqCF1k3gALpYCxGLi4Co0QM
 xOqYXCMVEw/COzr5W4uiAYZwDHoMdygLN43wLjB7JaX71ByaeuWC1iRUAHMrWNwX67XLY=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Stat-Signature: xc6819mkhqf8b11us9pk9bpf6ksuzw7b
X-Rspam-User:
X-Rspamd-Queue-Id: BE83F40011
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796144870-804418
X-HE-Meta: U2FsdGVkX1++1j5+Mg+KdnjL/L5hcBiETpw4z2RtqcHQuIKBoU5KsFChUykceEjHSEw5rq0dfGZG7rgb8mFcEfiMYrj3qnyoSqxgm7mFMJsqIfbkJZc/zZN426/7/BEP4CpatTOPNz9BMkFaQ1frAlpUEkBSGBhKlwD2FvT5QkU6H4DR1Y9pUKtxeIbnzLdFenN5VcmIUl+S66/qxM2I71i9aKHI3LfOMNuBHZCdc8sIrlv/bpAbNXkNKuldKOJyT8a+1YzQslXRNtnyz1FIWdc6hlPwqmA0VpUAi/KGcptFEMd7FhpDYl3itjx9KI95Y7sGJG2uQlVSYWtucYRpsko3mbSMJIeU0ww9GRd8xLYDLSpo00a75JoHum1PeTnfB6jmxILRgkWDgdAcFnTsP45S15ULVMJZLrbc+jAa/luZU0G1rpuBoaylflF7wwjaceOsyGIOH4G0FltSYOT4awa9IQuee0NqK1b7+tLydnFTS7a6k1TabJ+sxsfwShpvp2rimsiItphYpNFFCG6NA0fVLf4wg46Y7amjqz666NAO9Q99Nn4fbPlvT6xmJU7knlbLJM8OQX0mey5J6dtMOtI2L+Mk8Idi7eJ8VFeuq3r1adhxh3OcKglF2peQ+H9ELn4T44CVyF9sMAF/X/pzv/Dp67hJO9736B0IR8IjLm6kRVCLMXXPAPbHKoyTWH/NYdocr3jqYS4o780I4Q3Wt1js2ggcTCYeAFmBkl0EfwqedIbjeJfW015o45i51TcMBX5KimFhh1j4PUCjsm5Uot4uucElwvHz2kFmSxwhUyrb7/+T1t87I6eNaZOusR0409Z9cuL/ejsFlTHmuTxJn8FDhl1U30jbrC2Dxc2JxLY0mtV3W53SF/26Cz1d5XdX8geT233XIrzNCrkX9gS8AGTAw/VGFMr1VZoF7/TCILD2aj6q6wnHjiZ9Gjeo+lVpYJtbJTSZjgstuF/h3vo
 phXtidKw
 OdODJbNFd9w/z7HBZG51k3FNA7OYunv48F2WFhfeGa8SzzYQLsGzj+3y2D7IC69GXNiY/J0lHngPRSqZv+hXcRtdTGPWg125fcIYiLs8PwmlNbjKBCRg4lRlrLWzTAl6BDTam61ak6Qc2YD2Oc679eYY5NOm3N81jRQadCoOgQHKDWce7oHBbOEpJPXg13UWVP6c6el4tgMiZTauWA67mRIoOEmV6OanHmALWKdU1cQXNcmpB4y2eQwsIl+8TeTcmRLlS/1tk9TicoefYTPpqw5voOx2ovxW/SFNs6F5Tq7KmeM/BApTYj/NMtGzwsqDIefJ232OabJ4AQL6b86eSYoqCJoNKD1HsqfzVsqjd8owndYAFsBfxDShtj9xNyEvLcmEgUd9a3ijIjNc9gg8WO+uUlqJQJ/jW9KrBBoAi5g38D0fGHPLBZyMbzWrxAemm3SjTxrpuu9gW5Wg7GCnzEstAZm/dx7faYMpjLuA7P+e3oi5l/WtxrY/2SU27nnBPr1906TZdxffu2ZqL9Ci9GuUCUVwQEvltLFkYBboVUxribSI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

Now that pgd_t is no longer an array, rely on the common
code pgdp_get(), which is a static inline function that returns pgd_t.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 arch/arm/include/asm/pgtable.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/arm/include/asm/pgtable.h b/arch/arm/include/asm/pgtable.h
index 8dd17d20faa33..ff3868acea945 100644
--- a/arch/arm/include/asm/pgtable.h
+++ b/arch/arm/include/asm/pgtable.h
@@ -134,8 +134,6 @@ extern pgprot_t phys_mem_access_prot(struct file *file, unsigned long pfn,
 
 extern pgd_t swapper_pg_dir[PTRS_PER_PGD];
 
-#define pgdp_get(pgpd)		READ_ONCE(*pgdp)
-
 #define pud_page(pud)		pmd_page(__pmd(pud_val(pud)))
 #define pud_write(pud)		pmd_write(__pmd(pud_val(pud)))
 

-- 
2.43.0


