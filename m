Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D23CD606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hrI8uxSV
Received: by kanga.kvack.org (Postfix)
	id 15C296B05F0; Tue,  1 Dec 2026 12:07:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 133526B0629; Tue,  1 Dec 2026 12:07:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 049A86B0644; Tue,  1 Dec 2026 12:07:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CD3A26B05F0
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:07:39 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4FCC0120F93
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:07:39 +0000 (UTC)
X-FDA: 85496045838.15.0DBEC1C
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf14.hostedemail.com (Postfix) with ESMTP id 5F77C100011
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:07:37 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=hrI8uxSV;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf14.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796144857;
	b=pMv+ZPvVcCJGVsjTghva8HMYEnl8/3b13fvqHxulMMZCH8rnNK8s4rM4VOUxfSoCoVxweb
	hhHYem1n9vdRt4Yi3RF3qrmgO7hqZo4XEtGFOfuEgk9yFAmL6VuhiHLtzOH3P88nxisXg5
	X+PM949gT6CCFfG4rEp+Harq1Ox0U4Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796144857;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YVjICWaPTbdZcCP1RVjiM8tS8qUEqHkDgeo8/9ZjbYE=;
	b=Oo6S5HlGMNRC6GD3X48Xybo5BueFpnCw1dYxc0YI1F439Fwkmy1BJOJXUtfRjDRGZ/uhQP
	LmtAsZK13zy5st8EmwkO9C83YzWGEfxTbq7/EHUazhVKBjwDrCdf4YAnau4IDJEn+47mXW
	EVOl3Eq7i6fxNS1VMfmucopuOxJd8/Q=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=hrI8uxSV;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf14.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A773E339;
	Tue,  1 Dec 2026 09:07:33 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2A7E53F7D8;
	Tue,  1 Dec 2026 09:07:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144856; bh=30sEdWEuXr/m5Tcg9PrTsykxnwOkMwsGhrnP0b7pPWU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=hrI8uxSVfad6W+Q/sqgbFNvM7N33y7HaEBnDSuLuFobUil68EbZr6Gel2+T6fPjpj
	 3sZLNUvsgQ1+Xk4RMkoBWAg6CMymV3AHFwQ+k1yPLP9xNllTnm7lQqvT2d4+vxU56f
	 mpyyZ9fi1REtX21aAvOHUIkcHBU+FoR0yChyKBHQ=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:04 +0000
Subject: [PATCH v4 02/20] ARM: mm: make nommu pgd_t a scalar
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dummy_ptxp3-v4-2-9dec1da6a49a@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1232; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=sgeRHLQR54d+XN0vWgpHxU5D0a/iE3Ad4JPjWWBz8Zk=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv67VSzBvfyBnza0yutGXQH52osl8BD4pcGDu
 T8dFULZ5HWJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+uwAKCRBt1cPRWsUx
 M4r9DAC7I/gnF17LHlIcXsdQbMOD22DN9P4IMd9t6zepa55hHrPjTrLdx13yNgQXztrQR/M56ql
 9idq6kL1H39fvP3EY/Q39rc1AlZEkH1Nut8zJobhfBrwLTK04HeJoXIJq3HHRo0AWG1Mh45KmcZ
 hf7u3u0J/+wvKxBBjSmzQQ42uEAj/tgvewMKIebg2zAf4gqaYb0Bzc8ufInjlFVTj7bTdWHzSjt
 eYYh9RSzlGRfVm7n289mv59vKmPkc5FIxWDhc1qPA9Z3W8r86RzQ5ggHsL+vuWhSAyVj17GcFx0
 a5bkzgoBR9JJ7a+N8Whd2tKdv3jOwg+njV2jiiI0ovRyIRkiOZHDwuj2fmLZ2laQF+m5qwdgWP+
 7neAVfqT3SCcvHfp8OJ3/mhnXbyGSpcq5SKveySmxxKxZYwC5rm8cyE29iXCswnttslJBTbaGP4
 Lti8vjnHJqdz2h7RHa3PtnnZv/RnbbtDA6+m3hkOApOpsW55iH3qFYntPCPMbO+lYaKws=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspam-User:
X-Rspamd-Queue-Id: 5F77C100011
X-Stat-Signature: ositcoi9gaonacgc4asd8nms6hmyif4g
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796144857-162029
X-HE-Meta: U2FsdGVkX19Rlt0kp4L+tuWoTXEJLk23AnEvfHGwzQq9S2g9FyL2lrYr8uz3lOXMTI/10pf9V0S87fqH8N02TPtSeZxM28Si5NCU4t4/o+2rAbBq816rA2tgW5W7VqWzAcormNAwSFN8Jl4SrryE3WCXghkJUmzAWAVBhiiewN5/TdkLP/Ro2DPSe55YlTgLtaeJAlE1x9ufyE9sbH4BawfQOdurK7qZVuscA7gCIg7fY9r3HJ2Ao/z4PcajKkvP8sCS1NK2l10U3G2fI5unGqC3YON++sMIlxDzNB8xb7GiyAKPvIica3DMrowvpvfSEv0+CsJp/ebERvjUuBTIcwJsNPjzMGTbp7+k2PRKLtyS0uGkQV4pb0CWknq7OMpzm6AUNwmPkPav/dAyb2RHUk2RAGUVCAaY63ROikhncA8NUUgNdHaf+3eBoMWRBXUjaTkXMJah+z1Sre+UN7WkUgp21mkT5EAeyWO7c/rwiJ9FlIaIH/Il+7wYfOM1izjbPgrSgo5OpPTk79qOwYq20dc3V1E2r3br96+0WbY8EXeZkPBB5oi7ogkZq4WefXz4ogDE+bKRVwUXrsNqPj2Q+BrwmM2E35+KJCJu/8YT6s+LwTCOxhH7A/1MJn5zUVRI6eoroRVbAwhSrhOxxpZd8K9Zo4kfB3xhjlP03/iftMBYAgLzNHlj2JJDmJ5MKY47uWZBjzH1rD7UD503Ax7etPDbvQb3QQ2h1NXoVKI2o9evkLeltT5ABQc7lmXhKjT+i3htsIa72nd3Wd/q2kD5u5fKQTxW9mKkBoiDMuCNdi+8TKfzVWJ4pjweG+kK3PX84gidgN1QnnxMTFyLQZwtZwtyZCcU55F9gjYWxHtFoY4OK+cEezCf689r8Pe+zMnQ3IaM3xwYWhKKZcpO5uNLFYODZ7CKuF9gD0KWgksehT1p/KjMrryvqucihXf2w4wWKpH9JeGYUDb5qxpqJbR
 LMMOp03c
 40KFY0FpjBUugOb77tCI1LdQnQfm4GvBVZt5+E/+xH30xPMc4S4nvNQglcOHrYi8vWq6+3Uc8YcSp1YAJevX+r/dJk8k9eW3GlryDPCJMzg28HW2TpOhUw6JgLZ6nv/Xa0cISmfrF4yEW0JilCcjymqyLn0zlhNRvPzJ5H5ATbgfCbutAnLyVc/Vso4PjcCFo3XMs4h2upfnoc/HrORoGV3zy56HhXjeXlQXzwbarzyRUvd2SqGSNAni5d4l/Ac0CzI2nFCPQ8JI8XROY58VIyZnLUnOzbyrBJv0neEHDIiIY9zmUlOY8/Bu9r1chLW2mF8hSZr5LdlXc6gaj9/SZmvhsD/1kSD/H/gkooMsrb6IHUJjTMOWIjB428qNG7WzZlfhF5UqDZYJvTsSxnaFEDpwVeyHdrxKmGXVbwfTyPk/r6ZViItHq44vtCpSbycRy1uar0dEMmY1Tn8ezOJvJawb2x32Kda1OcN0gJ6CqdNpIjYVaxPPK9ThAtv5QMX5nAWP+FS/++O5C9vMqC2jjM9bIJ4/KTReaZuF1E35GLIjGTVY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

As pgd_t is returned from a function like pgdp_get(), pgd_t shouldn't be
an array.

There is no need to match the actual arm page tables, because with nommu
there are no page tables. It's all just in place to make the compiler
happy. Making it a scalar will make the compiler happy.

So let's just use an unsigned long.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 arch/arm/include/asm/page-nommu.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/include/asm/page-nommu.h b/arch/arm/include/asm/page-nommu.h
index e74415c959bea..88659b38e2364 100644
--- a/arch/arm/include/asm/page-nommu.h
+++ b/arch/arm/include/asm/page-nommu.h
@@ -18,12 +18,12 @@
  */
 typedef unsigned long pte_t;
 typedef unsigned long pmd_t;
-typedef unsigned long pgd_t[2];
+typedef unsigned long pgd_t;
 typedef unsigned long pgprot_t;
 
 #define pte_val(x)      (x)
 #define pmd_val(x)      (x)
-#define pgd_val(x)	((x)[0])
+#define pgd_val(x)      (x)
 #define pgprot_val(x)   (x)
 
 #define __pte(x)        (x)

-- 
2.43.0


