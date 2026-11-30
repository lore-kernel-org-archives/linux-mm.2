Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 57382606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BNRHqoGJ
Received: by kanga.kvack.org (Postfix)
	id 151CD6B05BF; Mon, 30 Nov 2026 12:20:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 129946B05C0; Mon, 30 Nov 2026 12:20:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 03F4B6B05C1; Mon, 30 Nov 2026 12:20:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D3C2F6B05BF
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:20:14 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D3351A8931
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:20:12 +0000 (UTC)
X-FDA: 85492448664.02.0857A0C
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf08.hostedemail.com (Postfix) with ESMTP id 0B85B160008
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:20:10 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=BNRHqoGJ;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf08.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796059211;
	b=kjRIWnTrqRCZglfb3Tm+S0DSRDnWsvXPZhfkMkKMrp22QGxLNHtt6NTSLFTQhjckjdJfPM
	5cARn3qXFsAq1ykLzZanihg5ettKfbZHj42p0LFirJKilNttcuFt2O/sIxndZtvjT4hBTu
	EmGrrFmQc01aoGaO3v5Ej9tPSFHU3GA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796059211;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OIY1t0oPGMjY8wdeN25SmhCvTiQ+irrDhx4HcT07Fl8=;
	b=amWvcMsnMk6aaW+BSoxUGpLuVbrKggdoy0I1hzudxxYndeVIpXpdWfQocx3WU29IeiEPVI
	KmJ168dAejzmKNOwAICXeRXY4rxOIMd7HhhG3vLq3zzYQjpaL2Zl+sOzX+aFtQIGsqJKUN
	cHUyV8bihV7BYcyxqRFLaZP2lSEZtTc=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=BNRHqoGJ;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf08.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 48C341655;
	Mon, 30 Nov 2026 09:20:07 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DDA623F86F;
	Mon, 30 Nov 2026 09:20:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059209; bh=kV7fmntEBngzWjlRtt0fXgbabk4vgoYlOIhmmgX++kY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=BNRHqoGJ8eeCogRSmkhXrM4BVpZaAK9ieH9kq/YWSsdzo2uu5d5QPn1N/NHWEoGm4
	 pbk4pOmUdDeirvwrYfejgn1R9siheZYYi1vS73bLBDBOj8QmoweAuin+0WTvI5hiI1
	 sRrQns+7FpIN59UGMd82fQuyGm3k2mJFn9CEwEkM=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Mon, 30 Nov 2026 17:18:38 +0000
Subject: [PATCH v3 05/20] LoongArch: mm: define pud_leaf() only when PUD
 exists
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-dummy_ptxp3-v3-5-456081a8ed0e@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=993; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=u7CkBygp3t9kTReuMDaCmZH0s2byLy+RqHAVuQrH24I=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa/3cmZC7Dgk+09w1+LspIYSW8om9eXprgaIa
 UdngVxUfN+JAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v9wAKCRBt1cPRWsUx
 M/TvC/4pgHqQy8d660U0D1Ijvvo8RZvcP/+4cCzHYHn/fWKXXFS8Kkq3I8ShsZic9mn5xTVrTHJ
 GHrd47XaQyINaju4/xa+Z0plBpAdZrM2XSbqreRfzRQo/KZ1b13xk4TENc6PWQG5doUvu/8nCcb
 AWbr+5O1+G56rr+76QowXl1MDnHYJe8RpRxd6OtZUg0OaWnkvhbwr7tXlqvKdElD3FrcgJgRYpB
 6m/J9c9Myodg7fhwb2XKE6aVHje9G8ZR26vFgMbv7dzCsKByKagBIx71h4Dht1OXh3Kp2R+M+pi
 ZWPsQc9aJu2L8+R3JKlRo5b58EvUqSPzEOefrnPddp5wlf34+utQI5yizOJrWW2BYWwRwoVIuvS
 i97ul4kx5VLXLR+Ym1qdNaitrpE2AM4gCns9Ro+Plpk3gTTlpD/LgoUkOsYfdW6gcx2rJeiideW
 oZTGImDziMiR66kzG1KFvor0Bgl5p4+VqG40MwQCR9/ym1Ww7noS0aw1+6yUYh4cYM2DE=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 0B85B160008
X-Stat-Signature: rbtmjsypn88ix7gi36ofimajstyt1mrg
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796059210-160379
X-HE-Meta: U2FsdGVkX1832Cx1AuV6qUglwupr5mvAP/qRBKSr2/3PsMhjSRLZFfJWhPSqT5Ljx31XBML2C3xrAmEjAwlP4BYEt/EkRyv8W2A8xcRQtId7GkhpGU7NMD6is9Xo2ZrYIuIkv2nrGKvQOCdfanuQRYG87uhMK/07Jq6t56gL+NHv736GSvK3WLGtNvGmCX6jb+VxvqrPfksuYEXt+R2pBzvUIhtMcd7jhfAs6o/4URAQRWlKKiLzZq7A8I1EZiUDA+2TV1iLCIIwCWr8DOyGgTMWacoDdXJ1GSmC11fVPwfNACZHUeOY0Umt8ZPKCui6pMmH5MQCL1po8eSy0EEMHItkjcWIfBPAFKsrU0h19oqABHuihzEgR3r+SHSEVqw06uPp+nlQsinWuBcXZf0nWeT5bCfE8rD632tmm5whP5jL+iwSfoLPAVNfSBCdAzvB/6Dq+Tjy3YZtOnqBq4TT0+J++757lrKBSmoA3hPn3NPetth4Xxpwg0+zBeCknMJCl6dIJQyV2zNB1oXg4bF+EOTgR2wqsjtazsmzyTYn09NzIk2zvs4O0ecI2aVDp8/KVXWQ/5VZrE1sEHf6c23PZd2zX7ZEkO7UetJFfjMoRdJkouaLeacFrBkffzylQrAQS0iTSyzLBiQGB7Wt7pz/v1lQLik8voUn0OGBKZMBCKG/limeDyHd+hhVsQIduVScsocU4bn3k94re5vI+4Q+Uhq4BgIeYBSKWpGMFVkaMRCOvxO7YWF4kneiCCr8KD4sPk4o3mqezYW6v7QHfGaHh/DtDitq3m7LHzIgW+dSkXslmnjnmTNiKSICscaMfCB6y3nqak4nqUmPBybOP3EQrJScuZIV8pbuMk3P/I1+yRwzX8xZ4lBPfQyzUB29DQN0i0RqIm7ofxcYPLe1sYZSQLeztj+xm2ghKbAVTV3OiViVVT01IkENVaMqsZLdW/kuO6q3ZpTf1a9RKPAzhKA
 eaP31kax
 R12BmKp/0pyj3xD57cZ806bXXacszMxSpYChr6q3zsV+1Rfgrm0Iqu6/qG6SuujvqUR+YUTfeackT0yvQuH8Kwf0Xx58txhIQXmDeNGvVOjaqldCQW5d9l2CNVRCGMXS6AaSf7haC0FmBFjjxmmyxycXNk4FOrrsb2PGhmOe1+9LplhyE3zlvZUvsNYijGZhRpXKbw0LDA0LiAjivy/b1eU9Rb7FwMm7V0zNtKxgKqE3XXI1Gs090WD/nqs9/fyYiqNQcHiB3U+mme//o6AtQD+n8Bj6ASu7Cfp0wXAek2HmI/i/X1uHePTUrHDnMAz7pcFfrx8pzqNfuuCwy334Jkyv8ANnWiFyLfYmfIYzqF/g2ummGGhwbQxpZzEdZGdGxf4CydluCvluvOvIUj2e8qZGr+hUNf4cGLKG9DWicjr6mkm0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

In include/asm-generic/pgtable-nopmd.h, pud_leaf() is hardcoded
to return false as inline function, but it misses the "define pud_leaf
pud_leaf" part.

To prepare for fixing that, define pud_leaf() only when
__PAGETABLE_PMD_FOLDED isn't defined.

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 arch/loongarch/include/asm/pgtable.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/loongarch/include/asm/pgtable.h b/arch/loongarch/include/asm/pgtable.h
index f876031351319..9a62b87c246de 100644
--- a/arch/loongarch/include/asm/pgtable.h
+++ b/arch/loongarch/include/asm/pgtable.h
@@ -631,7 +631,9 @@ static inline long pmd_protnone(pmd_t pmd)
 #endif /* CONFIG_ARCH_HAS_PTE_PROTNONE */
 
 #define pmd_leaf(pmd)		((pmd_val(pmd) & _PAGE_HUGE) != 0)
+#ifndef __PAGETABLE_PMD_FOLDED
 #define pud_leaf(pud)		((pud_val(pud) & _PAGE_HUGE) != 0)
+#endif
 
 /*
  * We provide our own get_unmapped area to cope with the virtual aliasing

-- 
2.43.0


