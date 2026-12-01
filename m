Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93A9E606A332
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=q1utAoGv
Received: by kanga.kvack.org (Postfix)
	id 7C5E26B05F4; Tue,  1 Dec 2026 12:08:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 79E236B065D; Tue,  1 Dec 2026 12:08:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 68CC96B065E; Tue,  1 Dec 2026 12:08:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3FDEE6B05F4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:08:40 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7A401120F82
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:08:39 +0000 (UTC)
X-FDA: 85496048358.23.EB0EACA
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf21.hostedemail.com (Postfix) with ESMTP id 724971C001A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:08:37 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=q1utAoGv;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf21.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796144917;
	b=PsI1ese89KBbDpd4ej1PVl1MuiXaSVGcNSGBzwqQgMSUr+cOtBRW6EQ1cL31HB50AWUaQj
	ICr8H7g1uZ4d2BsJynZ1qFqmTTdHhibrg5fkeKcDjOXlhGwQBOrAGXHaW3cdwUfW4Deqig
	RDw6zPWlYiIw1KdYe0LNTl3AoBY33mU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796144917;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RriUHNTNili33xDh1zpUckZbW/igmvwMO/XCBnclFlc=;
	b=DHUnyDFY9F6WaG9AUS32x4Iy7x4gnAzyimhwG5z/3dOukt8F+CuQIlyEY4wWxwEwuiS69q
	I4j0bwzYZg2HENwAAaietVWgzwNhMHsHNZoeLbbyBHzd11CUqFCGx8shOqCuwi/VB+n4jF
	+GqjQ0ven+RNjvIE0tF+X7eJAj0xpXg=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=q1utAoGv;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf21.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B81471BCA;
	Tue,  1 Dec 2026 09:08:33 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 1F3E03F7D8;
	Tue,  1 Dec 2026 09:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144916; bh=Hq34e5h3Z40xi4KtnU/jbsIC3frVxnJ2jp996dH0+6M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=q1utAoGvb0zKL1m/DkhwW2OVa7X6qsrORzMIW+Xx54i4DLovYrZXcDMhPsy+J3NxI
	 Bm/ug7Jj7IJbhcnxAKKTfZUeO3vKQzWNLNIsJX2X432880AgrzjkccFm1D6OX88LFP
	 nfQrj/919gsJa/CbRz5DXtsL8yhRvuqcMUrTTXr8=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:13 +0000
Subject: [PATCH v4 11/20] mm/pgtable: redefine PGTABLE_LEVEL enum with
 ascending order from PGD
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dummy_ptxp3-v4-11-9dec1da6a49a@arm.com>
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
 linux-openrisc@vger.kernel.org, Muhammad Usama Anjum <usama.anjum@arm.com>, 
 Yeoreum Yun <yeoreum.yun@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1412; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=Hq34e5h3Z40xi4KtnU/jbsIC3frVxnJ2jp996dH0+6M=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv6/630xNxMw4UHioXmFRUztLuQDwH2RtLZQo
 FKdVwssMw2JAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+vwAKCRBt1cPRWsUx
 MzI1C/0S6LEwPadstrB1tIQtFHbegqfDQRE1FsmUy+p9/WuzAHjk1fdPuMSraUVQicvm7S5bxN4
 fmCgBJmgxGr9FnMaVC5WE2nCaaWrWQ/LsIY7LHAWWFn8FY6Ja/q6aPN5PAQvLRqwtW7w1CSSA3D
 AZd9LV5qeC8WuH3ySo3OvqGfALRkfWE8u3IBiIQUbJNnVwuVJXFWBSqdSQVI5ah/szndm5UZgxr
 zvbFdCT28dJ0ua2Eaz0X9xmEXjIQanAIEO5uZDdYcHNulYB0wUYCs+XF1YFSy9rGwL3NbBXCcoo
 WOqU0o7ZxeW94Y+ceymn+W9FjywsfP0xyvNv3AsVx3ADkhofVLPxTZbmSlS6txYNOjhlCRw4mch
 oDc61ib45nRuLiphCohOPJJtoAsLYfJzSm/aguKCxNgcT1yZ8VckSkp2ZmuCZEjCb/ShLIdokAV
 qThbuL81R5SS4GmNMSorQzL+CGCNvw9rfiSEmOFiR9DOJ7xTqTBlbudefqnAYj6bdUEUM=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspamd-Queue-Id: 724971C001A
X-Stat-Signature: gqiirxge1cftsgm19pdg1x17x5tciuiq
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796144917-911580
X-HE-Meta: U2FsdGVkX1/VEIrn8Rtla00NTPPNfVwQPoSFlrWbr7a//bimVd34tjJUxFxzhV3xoziBVitxDBmfdt0XMIlsZG1UROXDDxoii3J0Vq6jMnFLN+YY2BRroWtwoKWejbXar4azLz7SlOmqLozZRxhde0r67/xCnMgcrN77nWktqiQDsHsJWBMyCdaxb93VmQ308jyk1KvpdTWbda6443ZWMrRh/nINovUojw1nVt1xorz+DFy1xDMcwNtGzsfXiDwU3HX4aaJj0gg41sjSpS2yJph9aaYwiNqhe240/R9KRurk26/qWlw7cCAHsumujC1ykeYiBch28VfaB3BdDVuFWoQvir5UEa8e9pO4S3sKqX87r0d0Bxry/qC+nKulREoyOwtQZ6ybMWOX2n5R3150C8uHRcX4igvubaFepTHFkJUk39Rr4/dmn9xevPg1DI2gc9GACTHsJW51ciBkX+zw5nDQjAWut6b8cy9OdH1O8kEv0dyh0j2q/JVAVdRJejSdLZ1IjjUxk4yQQzZYYLNeoGg2vrQxLIvKpbHfGenJvMdruaUmNg4PlZ1qQzQsNl5MJCenPih//aPbUxfSjddipaksiViRsceYQqjrFlWYY1SV8nDluPfVXvn2T5wWU5plaIFBoldQqgO5lfFlkJV0W4AI1fVptHhYVfV0rgKXCZfRWPo+MlabqGfWIoe2fHt8AE6pefJqkJ2EMQ/DgV25zvwZK4QC8MurxV9wZf/FKdvlbYGjKsPIt45b6GUaijU1SKNvP4tciRmBavX0q1gxfi5otk258HgGs0aBWgrZI3Gllr2nb9brYI2DoDRPbIUvq2Gh5bj5NXM0gDnIHeid7+dOme2XiHqE/2QgS/pYQMNbvgEJO7oaOKO3AemmiL2R37G7XnJPKYc2dZXKo4CyR39oNWtRrtfaiqGmY+75JIFHm1gOmTdpBkWRuKPpxGi0CdCKcS1fr84cOAZn7wN
 mOhXynEO
 laFlh/+c2XTOQMwS6XbQ4U66nepyWg1h3PzfnUcKKLgWt0+Koch+f/vy3DpEozokctLGRYCY4vLx7u2l13FkdFuty/qIDgGAjO4KVIQ+0oxKXI5AGICCK3Ig4KM04ZLghrsWBN6i99h/7MCeDfw3n12v8fUhguzmXPE+29YgugTz9SgPYFdsjPnHBeEXawmadU8F8/cnXeoiOrmN6L76CvemDN0OEkFgr/AIJTZmE0nzYQb+fDhSSU0WSafz4ejkj31ZwoT3P2MHHl2xsw+9aoWJHNDc2rDa1JysPWd1CUt1zFzHRbp+hVVTC0K8myVDlXFNnM1w2fX48/McDyAqOLcBRoKqVu+AuA3rZAz8xpXaS/B/c7wvQcdQPrhs70ROmsrhf9kixwc3B4QV6d+WyJguKRCF34ZvSGVZRE3sk4fOoT+h46XgwPQZz17xAUhFQtgxIBLJ74RyClwSujc0/gtfwjkpK/QoP1/0n7i6xllqOmzqL6fe6CqYHIE/ISRgbePYCiud5Z/lYQ8Q34y/fEpjt7JI7tv1Lqx+ufZ/3oxohbJg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PGTABLE_LEVEL enum values appear to be ordered in the opposite direction
from their intended usage.

Intuitively, higher page table levels should have smaller enum values,
but PTE is currently assigned 0.

For consistency and cleanup, reverse the enum value ordering.

No current user relies on these numbers to be ascending from
PTE->PGD, so they can be changed to be ascending from PGD->PTE, in the
direction of the page table walk.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
---
 include/linux/pgtable.h | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index 66d369870a740..abe14728d280f 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -2312,11 +2312,11 @@ static inline bool arch_has_pfn_modify_check(void)
 typedef unsigned int pgtbl_mod_mask;
 
 enum pgtable_level {
-	PGTABLE_LEVEL_PTE = 0,
-	PGTABLE_LEVEL_PMD,
-	PGTABLE_LEVEL_PUD,
+	PGTABLE_LEVEL_PGD = 0,
 	PGTABLE_LEVEL_P4D,
-	PGTABLE_LEVEL_PGD,
+	PGTABLE_LEVEL_PUD,
+	PGTABLE_LEVEL_PMD,
+	PGTABLE_LEVEL_PTE,
 };
 
 static inline const char *pgtable_level_to_str(enum pgtable_level level)

-- 
2.43.0


