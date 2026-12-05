Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 078C1606A33D
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:28:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=YI08scMN
Received: by kanga.kvack.org (Postfix)
	id 95D4B6B05C3; Fri,  4 Dec 2026 22:27:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 934E26B05C4; Fri,  4 Dec 2026 22:27:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 823A36B05C5; Fri,  4 Dec 2026 22:27:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EB7C36B05C3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:27:26 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1FB161C3BE8
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:26 +0000 (UTC)
X-FDA: 85508494092.17.ED66CD5
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	by imf29.hostedemail.com (Postfix) with ESMTP id 4DAF0120002
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:24 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=YI08scMN;
	spf=pass (imf29.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.46 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796441244;
	b=y+BBwybvdByVrJb3QzlbfUqdECKK+BZajqH5XbGEt5sZR+crgZqINjfaEc9RBQI9p8ihx2
	DX7TdWgG9QZ5oAEIkkFpeyYGpFjNH5tQWv3m/vm8RFFwZZ1+8q3qvt17Rkm1AN6RQ3Y/hb
	X+Vl4uYtOE7Y7DCzbMS7M/HpmIY5huU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796441244;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+GYtAOK0Ss8P9Tji3SCuf8r7baFbOccdABwMHvgTe4Q=;
	b=egCf/LrxnI1m8mGM24+IdEzAi96getiXyJdLDYdooEAWWrrTby2pO93TRuix0ae3Fh4zDL
	rJ50Sfi0Qrg0hztewop3fM8Ver7Zf+jboMQvz0Mk1AdUKs3kC1E4IngET4DENm0ptrjF9l
	haJz4cf7HXQfdUX0mUSBUeX2ow1oB8I=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=YI08scMN;
	spf=pass (imf29.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.46 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso793258a91.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 19:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796441243; x=1797046043; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+GYtAOK0Ss8P9Tji3SCuf8r7baFbOccdABwMHvgTe4Q=;
        b=YI08scMNa9AmoMWjabS4BK2vU+DjjV2fKCE5qEi717+WCYpumEU1cX0UczM12hXNfd
         7M9sL4o8i4q4q+G9jR5OoTZUTP1Vu9EI3LUNXNiA/AMh7Hm4EX+SMBMwflynyTS7rhY6
         ET4z3geRUG9m64wEY7Zh2Bst+eklS+dajFKA0DLLrpSZ91OAyAf3sGSIpamR8Hi+Cdn+
         ebUIVMHjAnq79FdUlAFteNXZNyB0jwYaaAKoqpRywWyVYKnURiR8arsZSb/UXymh9Ouy
         v4PJQsNPQJjfLP1PtVGRoGEH4y/ZDLPUVQInQ8AfVhLuNgl90sOP1YW197JD9VqX3WCN
         l7MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441243; x=1797046043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+GYtAOK0Ss8P9Tji3SCuf8r7baFbOccdABwMHvgTe4Q=;
        b=YraQmG6HocOwcOMB9Oe0fY2m2A5ZHXGXzwSirHvSFs0SwO1PF+3n5ITnUbJGUR/5Fc
         rM2goEiRmD9TiJtqAWbeudF/gZJ/hVv/3NbJsLRGHQnjNvV6+FgLMRE8URnr903NCWL8
         L0e7kHG3Ard6YtDb9lnHuyWMT82uOq4hgCoiFJtZ6r4DY1XXcIYWPR3VIDzEIBjKhoEf
         GSmHJwWIAJ5Qr82dp5CLE+vDTN1asV+qT9eUfxk2BGxs2P1M6NqnUxtyaalpXvYP5u+f
         VX+fJpCklHGPANhQ0IMcT3NVhJL7RcaGwhT7/kKUaNZDd9XEyvXqFTGWjYmQck/IWQKW
         qsgg==
X-Forwarded-Encrypted: i=1; AL+hErFhRdNf2ASA7VTQKAD1DEbXrio7kPwYIOOJ37Kgv/LPnU6KFLfLR1MD94Qtpyd+nlXCFKFVGLMcUA==@kvack.org
X-Gm-Message-State: AB4q+uGD9Vikc/V33X3jPeaPLyj8vKjr5arkGliWxuhsu6js3tnvel77
	IfOxPfWkPJeJH2uPPcM8ayYm2zGz0BWg+fVoiDYgqBrIpDcgjd5qkNj+HKkPydHcuFWvUT/9WB/
	2CU8e5r4=
X-Gm-Gg: AZFdTZfTwJVMptdqIU6gGi1+TxXEqI8i8jTXakbRbEWIv6PpQ9CFgY4Q8hc5MyXbes6
	ooK2mFUKLCPNSxGvDdZBD+UCWPIFApjnwqXEePXDDdHkWYJgYazDSlnmxs7cDh/i60HsBrFZUj1
	7kdtDrNp9M/esyszmDzLa9TdvvOTXa4Gn0FAxLf/irEreSTeHlipW1MdXxZAej5rmk7adu1gb4G
	tj8PJu7oPQCFC3jGlOBHeY4X49KAvOpapAsrsRETElPAsJYXBokuCo31sIt+k1X4plRvMBAA9tp
	lPBF1+NWT+P/1G4HeMAtBfHD2V6HG9XQFCdWqXcLkWrhg6sV9XBcMcKxYU0Y8ORUd9knDPReoR6
	x+7bn/fED3XP4buhcUJe4XM3J/6PumTbHkUSYdPqHDRGtusparJiL5YoqVFf90ikCbEnmx3/iZy
	Y/h4NqHAxvs/czra6Hx3NIxcDucNiLtpfBsB6XM12pkcm31M+JwlJJ7/dSnoaTqwQp0UcR+TrFc
	HBzWnxiQ4VhmO3cmn+BpSI4CjFW2RqlDOVMRj4HGuBAGAYV58MfNIeJkryJW9DEVzzKEpNEpQbK
	BsTukYHe1RW7dwlAYJZo1BjDNf6cYcTYrTCn2HrLUomPZC/pFUK0nCQ=
X-Received: by 2002:a17:90b:35c1:b0:3b5:a3:4425 with SMTP id 98e67ed59e1d1-3b5e067eb26mr3148323a91.42.1796441243097;
        Fri, 04 Dec 2026 19:27:23 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:6900:bdaf:c63b:725e:ac60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm12774893a91.3.2026.12.04.19.27.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 19:27:22 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org,
	Muchun Song <songmuchun@bytedance.com>,
	Chris Down <chris@chrisdown.name>,
	stable@vger.kernel.org
Subject: [PATCH v2 6/7] powerpc/mm: fix uninitialized ZONE_DEVICE struct pages with PMDs
Date: Sat,  5 Dec 2026 11:26:26 +0800
Message-ID: <20261205032627.4745-7-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205032627.4745-1-songmuchun@bytedance.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 4DAF0120002
X-Rspamd-Server: rspam03
X-Stat-Signature: r735ddzeqwrrmxha8qo17czkj1xsa8zg
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796441244-250
X-HE-Meta: U2FsdGVkX18NRJn009bh+jCCoogEjaHz9y/jCsaa6QE5bMEPe0z6KaYlwauJEslzVUZNaM/KB6dCE5TNxmDm847uXAsHoxq5C/hc631knC7guNjpwWy0ylBNRVpaTCtUWc11Ddzt5/zErUyoeCvNdUTTAwRaHItIyKolM7lYLTMS73Y3uwQ6mtj8pStk5L9gAl5ojbzj3kq4YDPyxhV288moGaqVws+O6ZuJJrPdX4uGZqJ2GlR4vnJEMeylW233XLJB30lQQsP3UjrRtzwWqrlTZs62PHvTAl8aGVMNAdreBmesH6Z/MUmL/GztIOy30r1PTrod6cKvijItknY161AM5yNm31n6FLCV+0BcGQCutDC7z5B5DS3j5WC10Pp8/iDt2dqCDyh3LDV9VQ2V9Fa2OKWe3agIhgI38HhUHyiVPeaHhbbioc4sz0snHOiM0ULXHvwWSkelnxRwD3mDsx3gFJrauOt86JLJ2WRvaBsABb5UTDWFVkbwY9jUcpVurXJhT4zsl6zWDjayXOrsDY+kQmyp6DXC8479Q9wiAsU557Gm+DcVEVDUaxTT3K2AWfLL4ltjTm2ywpne3p/L+oTwSXLS80C53W8Pk/j/ZmBmHIULsU+TAMlQEqHfHHsD42xzgdTIU/f2/J0u5erPMXhaPbJ+v4KxRQzErBHs2XBY33Sb26B2GL3U8cmEg8nRKnnO12WUPmv8RdPkR5rKXutXzDl+X7JyvX47PDpCcW2HHx4U2ucrtlFM3mlKfSCmerZMkOSxXVaESb9JXyrBZR5CNzuf/vxnFeY859F95Cx7U8gSPZAycuIfx4mvI7UkFczBsP/X+B7yitWKoAD8jADBSMPtsjfz6A6t/VPLuhhLt5kF/x5kwrsxsVwPQX1iLM4neO/E1j0VBgzyDNuRR2nNKUW/vGzY8/SUJiEaK/FVEqQapECoFhE0pfz4I+JEMbDrkGh+UX+rF72xUJ6
 30Le8RSD
 f+BiBhegZiFZYRkdlK7MqY4foJ+PKk/7XdnW1CZ1pGJcAaKfir1WV5SWZfGR1dZ4AKclsQ1+oKQ1+PY/DwhI7JwiYoV1dcqSLV/MCBJFZjjp8qAQtdjwAWEL+IxSgnFcbjx+bxCg/8ckUD/Kr4ZYGfZB25WleE74w5dEeZfNS6crSvmtKBNpZvPOtXcZgyWO2ApbHlJdAvPu9Z8v0uqy9juwUB1FyYiALkd0efV/yyycEWXGPktd4ZQ7h2U/Yg1rq2NaLXLKBp2yoM/MeqXmxrA1qOKURQLzbrGTAUII86azmeNsDYNS0+HOnwUOw2I8prliCYx1Ln/yzAQKH2QSzMk1GBEeN9kFRDsVuI9hoJclDl6kqB2a191yeXH7we7b1X9bukuc7tB1tppvIxgkwjwBLU6K2UxMqcnTbI9Ic8oVzYiP/lfbwqy15P/MrKaut0gMslz+NpullWfuk96H1ZvYTaqx4G8oLR95GiyRxokFKjnthQsXI4bkdlwYzsuiKpko6n9RhAhmg/alBxhb2US/M1ebPAmeyI1O2W40wZug1koonpeKyNbcRlozfJKsh/LmQtoRhPTisoT/4RAMbbY4QBRxvAKAXw6QzTF/PjRfaN1lto2kIFQMzmusYiPaeQdDJEnj2Mt6nCq87sTnAe6Da1xUStQELzWuOaHQyni8vUJM3k24cTjajKt+B2eHBfObXr1PW1Y5qbGz+8rDb2Kw2vRfwZOANs1vg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PowerPC radix vmemmap population can reuse an existing PMD mapping for
a device DAX range marked HVO-enabled. The reused mapping is ordinary:
its tail struct pages are not remapped to the shared tail page.

Leaving the section marked HVO-enabled makes memmap_init_zone_device()
treat the range as optimized and skip initializing real tail struct pages
that remain in use. This first triggers a zone mismatch warning, then
faults while initializing the pageblock flags:

  WARNING: mm/mm_init.c:600 at __init_single_page+0xd0/0xf4
  Call Trace:
    memmap_init_zone_device+0x164/0x430
    memremap_pages+0x43c/0x93c
    devm_memremap_pages+0x3c/0xa4
    dev_dax_probe+0x264/0x3d0
    dax_bus_probe+0x140/0x1c8

  BUG: Kernel NULL pointer dereference on read at 0x00001400
    __set_pfnblock_flags_mask.constprop.0+0x34/0x160
    memmap_init_zone_device+0x358/0x430

Without these diagnostics, the uninitialized metadata remains latent until
userspace accesses the device DAX range and triggers a later panic.

Mark the section non-HVO when reusing a PMD mapping so its state matches
the actual vmemmap layout and core ZONE_DEVICE code initializes all real
struct pages.

The Fixes target predates the section-based vmemmap optimization
infrastructure, so this patch cannot be applied directly to some older
kernels. Older kernels instead need to pass the vmemmap bounds to a
range-aware vmemmap_can_optimize() and reject optimization on PowerPC if
a PMD leaf overlaps the range. This reuses the existing mapping normally
and makes core ZONE_DEVICE code initialize all real tail entries.

Fixes: f2b79c0d7968 ("powerpc/book3s64/radix: add support for vmemmap optimization for radix")
Cc: <stable@vger.kernel.org> # see patch description, needs a different fix for <= 7.3
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reported-by: Pavithra <pavrampu@linux.ibm.com>
Closes: https://lore.kernel.org/r/97f85592bb78a273be8519e6897e7f9b9bd31469.1793070429.git.ritesh.list@gmail.com
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Tested-by: Pavithra Prakash <pavrampu@linux.ibm.com>
Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
---
v2:
- Collect Reviewed-by from Chris Down and Lance Yang
---
 arch/powerpc/mm/book3s64/radix_pgtable.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/mm/book3s64/radix_pgtable.c b/arch/powerpc/mm/book3s64/radix_pgtable.c
index f8217de00bff..6558fc74483f 100644
--- a/arch/powerpc/mm/book3s64/radix_pgtable.c
+++ b/arch/powerpc/mm/book3s64/radix_pgtable.c
@@ -1229,7 +1229,16 @@ static int __meminit vmemmap_populate_compound_pages(unsigned long start_pfn,
 			return -ENOMEM;
 
 		if (pmd_leaf(READ_ONCE(*pmd))) {
-			/* existing huge mapping. Skip the range */
+			unsigned long addr_pfn = page_to_pfn((struct page *)addr);
+			struct mem_section *ms = __pfn_to_section(addr_pfn);
+
+			/*
+			 * Existing PMD mappings can cover the edges of a valid
+			 * HVO populate range. They are ordinary vmemmap mappings,
+			 * so the current section must not be treated as HVO-backed
+			 * when its struct pages are initialized later.
+			 */
+			section_set_compound_order(ms, 0);
 			next = pmd_addr_end(addr, end);
 			continue;
 		}
-- 
2.54.0


