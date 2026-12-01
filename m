Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3012606A688
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:08:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=W4wHvB26
Received: by kanga.kvack.org (Postfix)
	id E7C1E6B0659; Tue,  1 Dec 2026 12:08:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E55C56B065A; Tue,  1 Dec 2026 12:08:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CCD7A6B065B; Tue,  1 Dec 2026 12:08:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A7EEA6B0659
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:08:19 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2D7AF120F92
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:08:19 +0000 (UTC)
X-FDA: 85496047518.30.79C2188
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf23.hostedemail.com (Postfix) with ESMTP id 31ABF14000E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:08:17 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=W4wHvB26;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf23.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796144897;
	b=fbl1PpqNKod6YRxF4s5LXPHOK+dQ+zBcQE9dtVI7pgGFM2ulghWD6iWsnErzH/BXXKtGXo
	Kzdf6VQFQZbgnjPgv6p2b/QZVRWJ0+WdGidN4X20Rt4N/sdOc8PZnGt1jbV1tltusCGBux
	5my5VyPbq8eO4BXWyZgqEAKZW2it1Ss=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796144897;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tOfjUKwpu/cO7FMg46mBhCeN32XUYuxhNKvMbO3+RYA=;
	b=D+SFk0dewlatpAsrrb99iVO/KGAvv7jeYm3J4FShbD2SQ0M5vgNa7ODawjDeQ0q73eECKV
	wTNbGTwGfsmO5FOFiE63FFfS2SBhyY2T8KaWY/J9WPIvenlHdAlGkgCcVNywzEruw6ZzDB
	ssz5rplI5mTtLLy7TMP8Hz6q9i3/8Hk=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=W4wHvB26;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf23.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 828731BB0;
	Tue,  1 Dec 2026 09:08:13 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DD95F3F7D8;
	Tue,  1 Dec 2026 09:08:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144896; bh=s0qw3clmLdX0dGI78PHq/VQQT45qT+sDy3tU9Ss6yx0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=W4wHvB26tmFBWN5vx6m/KDJbk7HLLJcgt85HEFEHDnOJXGbg2RR1h1LHl7SPXfZeO
	 j/B6tYLsF1rEnBsacDbrxJHBAggtcwtwtesDmY3Ghy7jMQvuyoGENGZ9iJA+hGAeZy
	 TY4VkmKXUI8gil2sf4mP3Gax7YTXLbPgbcUO8VB8=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:10 +0000
Subject: [PATCH v4 08/20] LoongArch: KVM: Don't pass stack copies of pXd to
 pXd_offset()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dummy_ptxp3-v4-8-9dec1da6a49a@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2183; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=s0qw3clmLdX0dGI78PHq/VQQT45qT+sDy3tU9Ss6yx0=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv69vxjzGMXrdGrc47K3JRHLTSESs3YdIuShd
 likG0ossI6JAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+vQAKCRBt1cPRWsUx
 M8t1C/49kvbYoYjN5xZo3nSDzzWldSjSYrDpMkJvKJcGy2Wn6Wvj9FeGkGSUcQAaJQpMQIicJKW
 9SdVws18F0H+J4pmjsUXfn0xECQKyq8GuUpVNi+r4rDZLhNAt7CnHJV5IRZsSY1gvOgdV3U8qEf
 6L06FlM3Ve0lXp33FtgeUHdb14i3ebslTQ92uOQPzx5HrOJ+mchdaaA0MzKDaFM5lUbtAwC/MEo
 2P2DWpnXOimvOioD6e4pls6Wa+EkiZ9twNhTvMBHSZAHkAhHs0OMcUSeUSEz5LGtZu0ZVjZfpzS
 w7K1GIcHjHk2mvNQiHkNXr/YaRDnrFWb4AHjCRgiKcY3iaEGg/d5JUgPYkigqxosrfYCCPYYa8r
 Z/1cw2zL/unxriy8J1Y7k6qtXG60skplksf0L/Xjpy8Dlr3o5ztWq/4tvh03bfrgg5YwSJKJMW1
 7/mmF0GgCnxFrJjXLfIai7zBoSmT8tQCw4imHPHraceB0+qUqbb/jNP+4hKK/ylcYSYmk=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Stat-Signature: weog74qjbr1b44jh7cxii7dsqx8mwkw3
X-Rspamd-Queue-Id: 31ABF14000E
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796144897-873919
X-HE-Meta: U2FsdGVkX1+CZ7isCW4zKleyQIcSz474LOursoUYXWdU6s9/WfgIdwqGzvrS3ut9z+mVpnk5HO+5yYOztZLIZAAoPQ/c4RPo7BCHT18rLlawq6eOaMSR7qjquhdJWbYX5KNe+cP1me+BAesfTZlHCYuTL1iGiHZhPs9mJ6+IzLw9J/J97/H8OTZVvHYWiaxnVenqPVNffixAs+2blfiRGAf4Ybp5f/CHNbdhrO9Jpe8tOjA6Gxl3EfUKefCfOaZK2Jt+wR9p0uCFr89o5VelcFsO6VQIbkbTayxTig0I2XIGEprzLisjxROSJtJn3mu60E/q1YOWtvF3z9TEdiCl3xV1h6v1KJ+lRnVx66AlG+sXOqUKup/eXBJFFk9or/ETI8r0BkCj3W2OvDcmoupSq7lxGAMV+bTtF8Zt3RSupi1LSE9scpSeJeqTIlVo19rz1DluPqaWv9A/bAtDBO3J0Qm10dREBhAevG7MDkmtuI3CQIqGjQXnTXEQCw5FSW6nTEPEp0bzWTV/wz45LVgI1GRDh1DEexIawOi8MiPg/kgcvHQoE4nHJXlqkaM4KzPPKeui4V3MNjo8jooV6lh8bBwgSebJWwhlXiybMeHiLcNOjrGSqXATZZXYmvSsNVKDAiuQqOGJMkA+tb/5EJCJvctsE/1CBxNQrb6iEVE2ogL6OmCxK5ZzlIdcoP1D0W2UEfCqOnzUu2PAHBXqPav55Ntn4AAFfg45AK7nuJrzFZPLd3euDIf3qRILxuzOe+mPCs7BVOE+E/MXuEUl4mpzPdOJ5Fd13r5GKDpuThuMOuHoJT30iGJg2nbIMMCcBphNm3COqsdJ24yOPi701SJcqRS6HVv8q3sqaM8F+PuHwHciAUpQhuqDs1OLr6OnZ0mglQW93F/64cyK22JAZZ2Fu1P/bRgpXSEJCwS9NjofGr3/H0riI1m2qIzqMPyHFOjouvyDBEtvwHnxhQULp+h
 DmzZKxrY
 TmLtvAGV7WuTjK2jjqurQVgQJGloAqFKo91zAubiEuP+GQhhvhM1TdoHtcNtbwmNz2vjrjFs4dZXNEusaD9IXf+Jhx1xeF3DrnEdZGwq64QMwDXIKbT15Y+7GM4hR+feaeBerbS9MfBFlzN5beLxnkF4q9BJbSvZfpcvpxnxnKwZyxW/CazrAZN7c2DSbe9qdNIj8zXmBZZZoQfD0r+6QiwOUbqOUZhpUARCAcCTBcpfhEE1Ug+3zs8NDCjfCquH7677fbj+ucyMK5FfOpCBoT8EYRxRGyjYn700nZ8BG2LkuZUOqAaSc8fqKjcTQ9NIETpw649bu7PwxLBZDVRswfsddBZMCen1dMqrNsAJfNf+a2zv0tKZ3JiWIKfeoCfTgsiHyhuWcBuk8Fh6KscJjGsIZZuw4zfYPlk7hOLCAGJwX6nF6WiVkRljpYZCAkFtlgn20mhNvuBaxohVIRazszqojXOscPjtmj0WyW+JKQRjWNFdQFEp6vcKUeDV6QctyOuMP+kjttofb72Ui7JqO9W5TG76jOEh/qHsg6E4LsRx5f1M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The behaviour of pXdp_get() will change with generic compile-time folded
page tables. To prepare for that, rework host_pfn_mapping_level() to avoid
passing the address of a stack copy of a pXd to pXd_offset(), so that
the folded entries' value is ignored.

Replace these uses of stack-based pXd values with pXd_offset_lockless().
There should be no functional change.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
---
 arch/loongarch/kvm/mmu.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/arch/loongarch/kvm/mmu.c b/arch/loongarch/kvm/mmu.c
index 64fddd9f0ada1..ab0a06b73e8d3 100644
--- a/arch/loongarch/kvm/mmu.c
+++ b/arch/loongarch/kvm/mmu.c
@@ -679,10 +679,10 @@ static int host_pfn_mapping_level(struct kvm *kvm, gfn_t gfn,
 	int level = 0;
 	unsigned long hva;
 	unsigned long flags;
-	pgd_t pgd;
-	p4d_t p4d;
-	pud_t pud;
-	pmd_t pmd;
+	pgd_t *pgdp, pgd;
+	p4d_t *p4dp, p4d;
+	pud_t *pudp, pud;
+	pmd_t *pmdp, pmd;
 
 	/*
 	 * Note, using the already-retrieved memslot and __gfn_to_hva_memslot()
@@ -708,19 +708,23 @@ static int host_pfn_mapping_level(struct kvm *kvm, gfn_t gfn,
 	 * value) and then p*d_offset() walks into the target huge page instead
 	 * of the old page table (sees the new value).
 	 */
-	pgd = pgdp_get(pgd_offset(kvm->mm, hva));
+	pgdp = pgd_offset(kvm->mm, hva);
+	pgd = pgdp_get(pgdp);
 	if (pgd_none(pgd))
 		goto out;
 
-	p4d = p4dp_get(p4d_offset(&pgd, hva));
+	p4dp = p4d_offset_lockless(pgdp, pgd, hva);
+	p4d = p4dp_get(p4dp);
 	if (p4d_none(p4d) || !p4d_present(p4d))
 		goto out;
 
-	pud = pudp_get(pud_offset(&p4d, hva));
+	pudp = pud_offset_lockless(p4dp, p4d, hva);
+	pud = pudp_get(pudp);
 	if (pud_none(pud) || !pud_present(pud))
 		goto out;
 
-	pmd = pmdp_get(pmd_offset(&pud, hva));
+	pmdp = pmd_offset_lockless(pudp, pud, hva);
+	pmd = pmdp_get(pmdp);
 	if (pmd_none(pmd) || !pmd_present(pmd))
 		goto out;
 

-- 
2.43.0


