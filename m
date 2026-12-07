Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8F22606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 06:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=OlxzU6Uo
Received: by kanga.kvack.org (Postfix)
	id C9C076B05B4; Mon,  7 Dec 2026 01:07:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C72FA6B05B8; Mon,  7 Dec 2026 01:07:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B88E66B05B9; Mon,  7 Dec 2026 01:07:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 823806B05B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:07:38 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 267D11C434E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:07:38 +0000 (UTC)
X-FDA: 85516155396.09.57CED25
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	by imf18.hostedemail.com (Postfix) with ESMTP id 20A711C0009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:07:34 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=OlxzU6Uo;
	spf=pass (imf18.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.178 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796623656;
	b=kIRBJFIcOy4qfUjxT//I3G60TF5xJKROXZeuKtcM+3sr5g0SjMDydXo0NklvdndfMIG+vK
	gAtTGT9+H9IXX6D8v6ef5MV5oKMzuRhSoUubmaFKyBhexXm6gPY2Ckt0XpQxjKUng7f7hf
	KGgecBreocnc72rZnupzLmoiD18Vr1I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796623656;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wyKh0l+fUCLH0ghv2QfCk3t/hGEBlyhtx1PVMcpUDfc=;
	b=dIv3Y21p7x4N3I4FinKJcU1iZUNGdz/LW7+awYlIewUaknz1qvUyg9YZOfFNk3RQgSmcce
	bGi6WntAXCPVQXRkpwB8URlJyflKUr9dIZyDL+LHEvvRrcehBByvgx9beorKqHJ/trnd27
	eEAhdkRj20yWTOC5xyBbKu3eLGjfOk0=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=OlxzU6Uo;
	spf=pass (imf18.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.178 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386c71feeeaso3817526eec.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 22:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796623653; x=1797228453; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wyKh0l+fUCLH0ghv2QfCk3t/hGEBlyhtx1PVMcpUDfc=;
        b=OlxzU6UoAZlCVFDihzASgJVXs+ULA9IIEWBN4UwwQGS3/AxTVFNKEXQADb8I35NjwO
         hr/SevS+MPIJrimX6pydo/gnV5RDaq2/4mXI/tMahHHzw0Rom5hQjF9BPiEgGp+Dmgbe
         hCCHaqpUS/VhApxaKwFZLGKpOikbExEdPYEJWMQTBGsARXyJEXcfBJXTE4Zx+fpEHy0l
         cIYHDxsDHhvT1hA3TzgZLrWJB7HGo7uyr4e2RoViYPiB/9t/9F2z2HircKQD5lI45KT1
         AzZHiLdFCXzaQQL/VQ/BoJsEa+pDjeB5h56d8pkZly9n9CQpK/UwpP3M+eV6JbMzbVTt
         GJcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623653; x=1797228453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wyKh0l+fUCLH0ghv2QfCk3t/hGEBlyhtx1PVMcpUDfc=;
        b=rSAZdmyTFFFANrh3lZL9PGJSqxqA6qD37DaJpMZ23OuGVSwm3jLiD+B8eU9hU0oBXI
         eAL3rsfXkbFaE6HaGjsXHzSKHdPOWnoox6Ykm37myy8d1VRf6YnOf9H6aXmSrLwHpvwc
         NOb7q3RBJq5v1TvTj4SZg64LMU3mnKavAqRVM4RHJLT41H27eplqehJs9ra1g6mfb0CS
         G7CbrLPedi4hoNYV8sPwvU2Ftq5lI7mL1LTCunHysEnFdevYBydklpiTr7xXIrdeUAOe
         E0t9Iww7Mee1mGHJMxJxy0+gM6dU23Nej219khbrky1O60YLLG0mtKzRqvHtbKJYjTcZ
         lomA==
X-Forwarded-Encrypted: i=1; AL+hErE7XWoO8GaCNd18YpCJVjf5c5TbemejPML91Z/rbCHR9Nnu9Q4CwwESZNyjIIRc2runvBIcgdl8jA==@kvack.org
X-Gm-Message-State: AB4q+uFIkqC+CFBos1tLr6EtFPBLPDl/qOqYVvq1hIkXB60W8ENYulWn
	f1gW3aKtc9Ika+tUIkCVxHl2QCX2KAoFHwqEhZDwZiehrW0nabwwf250Zr8in+V2/LM=
X-Gm-Gg: AZFdTZdT3bJbWCDRT74SEiZ74fU7kJioEWAM1BU9LZU1RDv6tnEUzjM4GZaHQIyMV89
	frET6jyKmSp0IlrjdElIlNcQEklgsf4qAmRF0DwCC3vuUBMaOr24kifDAYBj+HgtNAqNG2MRnAc
	BUGNJKMcOoo3rqV6rogMPkQUM9hGViYoqTvTG9gXWcpMa0DoFeIve/uQ0t7q/j90ithVMErHg2d
	MuyZKYXb+qt3/DxvWGk3Pk6K3gQ7VuUKhJfS8curQKXiMSxi6XtU4MJsGou7R/hFtOvfhTAfSGf
	YbnGWJhbl/GTB/ff682/jw3yS3u1ZQKDkn4todu7/2rvSMhHf5dQB7c4stwdpSGsDHX1R2xCgvc
	X+wS9M0gafzM49a3E/EZHa5O7g7ASIc/4O8if+ODUfxWO/t8i0dMao52JN5Bldz1TRnXl9Bg5/Y
	p+hPf93oO6asL0lXSC42rQsfx7pYYOFtQxDSEXpGP4rzk3n13MtA2Z35fO9VTlqDf+0lcT5J6Az
	vui0zpBCcmjr+N9trhTc/mBjtE3c+QcbYW2kiKBukvY52Zvc0QKvpvc6S7+E1u+xQE8e9AHqzAq
	LaUIE03WP3iCXM2fKW79X7nGclNUbrXPHYwLgI5J1yNCS2AyyvS3rucKyDyZaDdjEBQVzgEFZOj
	UFPVk61n7qQs=
X-Received: by 2002:a05:693c:41dc:20b0:387:7161:6326 with SMTP id 5a478bee46e88-3877161673fmr4837748eec.18.1796623652734;
        Sun, 06 Dec 2026 22:07:32 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm42439039eec.14.2026.12.06.22.07.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 22:07:32 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v3 1/3] mm: move MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h
Date: Mon,  7 Dec 2026 14:07:11 +0800
Message-ID: <20261207060713.11094-2-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207060713.11094-1-songmuchun@bytedance.com>
References: <20261207060713.11094-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 20A711C0009
X-Rspamd-Server: rspam03
X-Stat-Signature: oa7fnjysjo7chgpi7rk17nswt4f1357f
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796623654-493257
X-HE-Meta: U2FsdGVkX19NBFwmqYTuClZKDfbksiMtrpdUbTXllODNE6Uga36hZXdpS/uymNolJVNqZ53JIrOVN2rNK/ZBaH1wX02y6vLzK+JzYjQU6QHKjrx8/rNO8DHctbZeWpjVDkCZDH07M8Mhq0ffkvuYngoqmE0yZHDsu7O9N7BhkBE6kQi75ELVuFxFavtA2rxhmBf0dGkWt/ixJZIGTuTl54EluJVLYHyJJQ9QTlcJbT+FkX5JWt7+gh2QMzafb3oRzz6urYxUZZoRaL5gKFECZ2qXB3ijGcOusvOb3uGtig8khqsHr25cRwh2KGwPzT3SBK8rlQYX9c6jYOg7WwgMW/NyNHATEfVhYTRkbkcI8hZUfb4EucAwlmVxDuZe/9j7BYCAmjcUFN0cXixmV3J6B5tVIaDlAdI6GzQQmMWb5StuX9DBT2e4u+Tt4IpxUwYoDc3Drk2+SzIhsySGBAw5h9kGuSfpozwAcfTuPDcKmhSnYLtvuCMGAHANM3+YewrteGk085yL2K2Yd/unHLhtVBlUt+aOiaKTZb67rsnLDl5f2npFT/60Bsaehpt0ptbCebXC6UdYIjYOpk95Cjzy8JKi5Ub1A7/2jLkqTxYnm//xHo5bPU2swhzh6+FX8Up5mJ8kX7BwtEAjsvUvQ2Cm8gxYNnZNmCwlZU9sQ3Tmk6gjXxm3qdGk2m0h/zapVAD5YVMaBplrsk02b9f+ZupkKqI2JmWibLGiTCqptOJwpblGeYVupar/ErILu523Aeal2E7bX+mrWD1oRSPbe5ay8DhtwEooRhwtma2DRrKY/YIkcirT1jfu1jOkcwQY+CYbreuw8rUEk5LMfkbdxITMJOn5FuH1sYIIOWv5aCa0oTBF7M5MKWT3u8GKB/R4YQkdqYSKWNmeXx3ltBAo9jbQbKUSBFRm8GT6EmPn38qFCKxaHNpVg7iX1pDjEg5OTc+0JyiUhXG9vEojtb4lvCx
 n3C215b4
 rq5ZszcPjy9X+WtojPVaGJz+k6FVhdH3HpvoaHIsgVB3O1pLSLz8sAo/xiAhiCyl7h3YxpvTvU/jL5Q274hk/AbQ9IKoMcgmQemQ+A2MdT0d5coLz0/RXNn7x8/74on7q9woY7pxrOyrc569/JqJsCBLLhv9FNwRHxIEcv1IIryY73TfmXQJe8hGUwhgq0hC1K9JJSlyGeBIuvRABFn4/9ntqHbvaaeeOmtqCzdpG8NqR21Nu8skGO92flOAm4gvMYgWUGfk9ldisbVjC/ayHijO30RhWtjFPPmYz4nrrBZgSussaJuoSfkU3cJaABZSZRqPxnsUa/cvBlxP+XsfpTb6/TpU/G+p2bqmhvZTEmai71Y/RoVxgvp+ul31PYqu65Nge52lvP6tK9C5mFZGofgLGi7q/36UVMcpGlJhTm2FuHH9XN6USiuIUr4A4ANsLF0H9XFRA7YG597V8FtliF9K6N+RZ13RSUjKnL89Bh33ZWcq34jrj8nmwq8BQ1ClaWbtEgI1koJWJZLq+/zpG9HX3OTO4L/BsgFJCigUBE7FgirCFV+5eCt5fUzalmBa+X4Njqas1GEjazpM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mask-encoded compound_info requires every folio's struct page array to be
naturally aligned to the folio size.  Move MAX_FOLIO_VMEMMAP_ALIGN next to
MAX_FOLIO_NR_PAGES in mmzone.h and gate it on compound_info_has_mask() to
express this requirement directly.

LoongArch and RISC-V include vmemmap-optimization.h only for this macro.
Drop those now-unneeded includes.  This allows vmemmap-optimization.h to
include linux/mm.h in the next patch without creating a circular include on
LoongArch.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
v3:
- Drop the unused RISC-V vmemmap-optimization.h include and update the
  description (suggested by sashiko-bot)

v2:
- New patch
---
 arch/loongarch/include/asm/pgtable.h | 1 -
 arch/riscv/mm/init.c                 | 1 -
 include/linux/mmzone.h               | 2 ++
 include/linux/vmemmap-optimization.h | 9 ---------
 4 files changed, 2 insertions(+), 11 deletions(-)

diff --git a/arch/loongarch/include/asm/pgtable.h b/arch/loongarch/include/asm/pgtable.h
index f87603135131..cf29a4c8ac59 100644
--- a/arch/loongarch/include/asm/pgtable.h
+++ b/arch/loongarch/include/asm/pgtable.h
@@ -72,7 +72,6 @@
 
 #include <linux/mm_types.h>
 #include <linux/mmzone.h>
-#include <linux/vmemmap-optimization.h>
 #include <asm/fixmap.h>
 #include <asm/sparsemem.h>
 
diff --git a/arch/riscv/mm/init.c b/arch/riscv/mm/init.c
index ba63d7cd5240..467ddb6601e0 100644
--- a/arch/riscv/mm/init.c
+++ b/arch/riscv/mm/init.c
@@ -27,7 +27,6 @@
 #include <linux/hugetlb.h>
 #include <linux/kfence.h>
 #include <linux/execmem.h>
-#include <linux/vmemmap-optimization.h>
 
 #include <asm/alternative.h>
 #include <asm/fixmap.h>
diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index d65c75f46562..3ce98bb398da 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -95,6 +95,8 @@
 #endif
 
 #define MAX_FOLIO_NR_PAGES	(1UL << MAX_FOLIO_ORDER)
+#define MAX_FOLIO_VMEMMAP_ALIGN	\
+	(compound_info_has_mask() ? MAX_FOLIO_NR_PAGES * sizeof(struct page) : 0)
 
 enum migratetype {
 	MIGRATE_UNMOVABLE,
diff --git a/include/linux/vmemmap-optimization.h b/include/linux/vmemmap-optimization.h
index 0ae8a96a0874..b77a3161419e 100644
--- a/include/linux/vmemmap-optimization.h
+++ b/include/linux/vmemmap-optimization.h
@@ -14,15 +14,6 @@
 #include <linux/mmdebug.h>
 #include <linux/mmzone.h>
 
-/*
- * HugeTLB Vmemmap Optimization (HVO) requires struct pages of the head page to
- * be naturally aligned with regard to the folio size.
- *
- * HVO which is only active if the size of struct page is a power of 2.
- */
-#define MAX_FOLIO_VMEMMAP_ALIGN					\
-	(vmemmap_optimization_supported() ? MAX_FOLIO_NR_PAGES * sizeof(struct page) : 0)
-
 /* The number of retained vmemmap pages with HVO enabled. */
 #define VMEMMAP_OPTIMIZATION_PAGES		1
 #define VMEMMAP_OPTIMIZATION_SIZE		(VMEMMAP_OPTIMIZATION_PAGES * PAGE_SIZE)
-- 
2.54.0


