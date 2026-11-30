Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04F5B606A327
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=c93BQQ9r
Received: by kanga.kvack.org (Postfix)
	id 262E66B05BD; Mon, 30 Nov 2026 12:20:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 23A396B05BE; Mon, 30 Nov 2026 12:20:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 150746B05BF; Mon, 30 Nov 2026 12:20:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A24176B05BD
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:20:01 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2455C120BA1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:19:56 +0000 (UTC)
X-FDA: 85492447992.18.ED4F4D6
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf15.hostedemail.com (Postfix) with ESMTP id F3E0DA0012
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:19:53 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=c93BQQ9r;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf15.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796059194;
	b=P2iVATKP96bLfGonFuTfc/hwt92RyhCilMNRFPhcCOX50PIMJD7jK/kTGKJPnKKOSQ5K+o
	ottZWoInRh0qfPo0xbF3mvGpPmPTn+J3FqMZ3tBOweDSDMBtpTnAgynJAfF7I+C0kSYtaF
	f66mKDlM1guxy7Nqzvn6A33I6CKmjkI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796059194;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iPgeco6QWHwjQByiNB9RkhOOleyP2xs/e2xCzbuUZiE=;
	b=qD8WlpdqvbUHChp55WUPRb6h8H8c2Qlga8WNj7PdGhhaJZcmb2jyeRuJ3wNMDQVqOhNHNN
	g1OWuHsG3e/CQcy1ovIG02Zred1OPwwky94H/ltl4S2xOlJ7ikb37CWvLBICcWWBd8EqS1
	prhT5QnA0LZrp6Bc3wJGtpPYn1o+WP0=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=c93BQQ9r;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf15.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 43694169C;
	Mon, 30 Nov 2026 09:19:50 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9E3273F86F;
	Mon, 30 Nov 2026 09:19:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059192; bh=MWIk55sq3Xl5IhFPSCZgQqnLya5ldzX0H6ZlzYM7l/s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=c93BQQ9rbtZAuukZJrG7leV0qJcE19PJFjFOY92hXcodXjA53AYouTi07sRCkqzSG
	 ZM0e9p4uEGNuhNiAznaB7Qrs7KfG98QraWiNCUmznVQ398T+nunk/BEdkJt9LEm/7m
	 yXErpNXWaYBSxCZlRF/rhU+WB7Lh3b2GMiAKDNts=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Mon, 30 Nov 2026 17:18:36 +0000
Subject: [PATCH v3 03/20] ARM: mm: make 2-level pgd_t a scalar
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-dummy_ptxp3-v3-3-456081a8ed0e@arm.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
In-Reply-To: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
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
 linux-openrisc@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2019; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=4Z0osGAP3S0civxPu6dKKFX1qsd70Ol0fauRungSauY=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa/2lrez2YZCxkheW49zuv/5DLoEWYmbzt+qK
 tyaZaRCEBCJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v9gAKCRBt1cPRWsUx
 M26kDACd5mSqumndHKoFWpuHlCvCkSqS6+O9fo+qDX5uMPCJJOv1qJpkLkkLcClwVRs/KmvVAf6
 Wbt1uu6ErfLU2UmvYmL1dr1EPFFMydQwEafyQAyM8vnPs3lW+iEILWXQ/fhWTHKNT4AzBmjhEfc
 JLX8kW6AVPo2OYaMoPvbWzmWjKYFYki6obqtUmJtTYnCEnuge0x9QmmYhhZboiaLJaJjO4XaQXv
 CwerIwd+EvAlwqdLbpx1+WQTwCG/kj5DhlogREW99JM4G3UIhvHsH50RoKgaZwWacrfvWWfocNA
 XBJV7le1wSIVuu6wHsubOOnz3g8PxYr5GGPAqlzed1bB4Phy47XbhqkIQFQjw7sTtxgNJBZH0u4
 zFr5wtlmnrceesLBhm6ly3WS6r5xcfdfhVD9mNvzsZgyj4OHTNj+CpUkGtRTJWPcfSjHNQ2G58o
 ZbzXli8eZWpibvjVy04KIyRyxexugRqPHJIsex5/84tjojCwIjv7A1fyutQZYMJP4YV5s=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: F3E0DA0012
X-Rspam-User:
X-Stat-Signature: cehzjcfwtnefddnoaaezjyxzaeazun9m
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796059193-26701
X-HE-Meta: U2FsdGVkX188NoCrMr58WWNM8/X4PAq8WXSXO4p2QYjYcKHbCdKBjGIK2ta8dKDrKz2SLdhirtxMDbEkb2IKKz5Io5CdI09N2lmyxmq4REfqv/3y/H7VSE9lNXc3s2md0B/ENxR94nHjMFlpFFV0uj8TniOo6LB326GJqmsTUqmFtgVVOzAWHzpwhiV9ivm5guI2WrE210hOTTrc7+GKHhkTTjKuGrJeTf5How9F6sB4l4UQIqJGwdXWxsgnP7+9hoCpI+X1wQihk3vZih6Ln6Sfhb7viWwOumXgiEo3YkhpsuVMxrg/DvepYHe24obw538KtmV/E07bu8IJ+3764yvWgvCOsvdE3NnMRZVkqVEWbSs2FtzMPN3Q073knhFCb+Fo+5UvTR7MQP7fodk+Iep4OGeDjjFsMOMlZklexBFMvLYrtHlkU/aIj06BTv3+Gp5x+FOsLX7r12j4h2ZAQbuNO/eWzYHvyP3m8nqTZK2sLi4I6Zh3omjll/WkU9wsAZZiCvLNfRUjn1ABiWfwIaF8mfz7nN9WCKkU6/EMDDtcSChQALcgCQ4ZKtiWbZnnD8gT/ay74MICpSIT9QfhZGMp4Qn/vJJ/OOVcz/LM6IJJjMJTtxUkcznHkJCdlWOksA8rvnj4Aj/8HgM19kRxsRAejLBOgiCIYQd2rPj/axXDqA9CIEOc7OJlkziLzwFU90TqCRuFPLSCjJb479m9M0NWWSO6FHaEKsxIBJbND3uT/Ec4lbjxYYAXVKEZfoMn54cLJYRcxnzJuHKdSJkhg8KTMc0lzAJWr/9fAIJnTer3dL1IhbBpCFQZFEi8aeIIKSyd/XDK9uBVqDiNoTSj2SaeiE1l5CaUvneKhxOHUxE1uZOtpSR5z6uVdJS+LKHg4QrVGglXip0y5V2JmN+fSy+C30MI3VZXJssJJXnM8cr9vEn9xH9tqyU4jkg7RgerOWzI8431Pw5NfzTudEe
 EpCiZ/tX
 UxHlrQWbcvRdVy+PVlTnU81yS3OtacSvTeIRB6oD5FYwBz47bJIhWflTR0Ae6aIwz4apSA4bpvMhADsIBrv/pdu1l1AWNtrPDO6nGXYa06/Y9nLmuJ6YTn+xezwOjPNSEQRPHsHoVdHyeK6CNE+hsNnkoLhmhsUwOfEA/gqx/2rqanf0XTU8p6O8NMSUrPGmfr4nmeP3DB1/g3ghTEFXAAnAuqPIjfkjXMeEHciuLXCSgbJ3P4E77TNYlYyb4R7N6vj0ypM/4jytHRmm4QgqSPdNPwBbELbJ9+ITBYK3etRsHkfq3hXhESr7lxQSYW4E/eUDRkzxZzA6arKn58zji1O2Jr5YWMpSGK+pG73TgeOxzDS/iPCo9JaqhpAVGqlQ4BpD7qYGGLcXlwDfzN8uTVs1EDFJoOM6GE/HX/NA/UgEzPsw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

As pgd_t is returned from a function like pgdp_get(), pgd_t shouldn't
be an array.

So, just use an u64, and extract the right 32bit value in pgd_val().

Leave the STRICT_MM_TYPECHECKS case alone for now.

As an alternative, the STRICT_MM_TYPECHECKS approach could be used here
as well, but using an u64 looks conceptually cleaner, even though
pgd_val() gets a bit more involved.

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 arch/arm/include/asm/pgtable-2level-types.h | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/arch/arm/include/asm/pgtable-2level-types.h b/arch/arm/include/asm/pgtable-2level-types.h
index 650e793f41429..805044ea315b7 100644
--- a/arch/arm/include/asm/pgtable-2level-types.h
+++ b/arch/arm/include/asm/pgtable-2level-types.h
@@ -25,7 +25,7 @@ typedef struct { pteval_t pgprot; } pgprot_t;
 
 #define pte_val(x)      ((x).pte)
 #define pmd_val(x)      ((x).pmd)
-#define pgd_val(x)	((x).pgd[0])
+#define pgd_val(x)      ((x).pgd[0])
 #define pgprot_val(x)   ((x).pgprot)
 
 #define __pte(x)        ((pte_t) { (x) } )
@@ -36,14 +36,28 @@ typedef struct { pteval_t pgprot; } pgprot_t;
 /*
  * .. while these make it easier on the compiler
  */
+typedef u64 pgdval_t;
+
 typedef pteval_t pte_t;
 typedef pmdval_t pmd_t;
-typedef pmdval_t pgd_t[2];
+typedef pgdval_t pgd_t;
 typedef pteval_t pgprot_t;
 
 #define pte_val(x)      (x)
 #define pmd_val(x)      (x)
-#define pgd_val(x)	((x)[0])
+
+static inline pmdval_t pgd_val(pgd_t pgd)
+{
+	/*
+	 * A PGD entry actually corresponds to two PMD entries in the PMD table.
+	 * Both PMD entries point to PTE tables residing in the same physical page,
+	 * but at different offsets. See include/asm/pgtable-2level.h for details.
+	 *
+	 * Historically, pgd_val() has returned the lower of the two PMD entries.
+	 */
+	return (*(pmdval_t (*)[2])&pgd)[0];
+}
+
 #define pgprot_val(x)   (x)
 
 #define __pte(x)        (x)

-- 
2.43.0


