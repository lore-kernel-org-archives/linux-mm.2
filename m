Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C744606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=e51Hj+oE
Received: by kanga.kvack.org (Postfix)
	id 923EE6B05E8; Tue,  1 Dec 2026 12:07:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8FB736B05EC; Tue,  1 Dec 2026 12:07:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C3A16B0651; Tue,  1 Dec 2026 12:07:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4E0E36B05E8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:07:46 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id DCDD540F66
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:07:45 +0000 (UTC)
X-FDA: 85496046090.06.A5E2ED3
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf26.hostedemail.com (Postfix) with ESMTP id EFF0A140007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:07:43 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=e51Hj+oE;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf26.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796144864;
	b=sageGOZle4ufXe629NmRNagSupun5bUP+3dQS+GQYAjzZ565T5Q3sXddqROjXoBn0NEeUI
	fyGDCxK6Qg3lzQz19NFCcyiI/15kxHRLMZjImisZQuE3nFBZIZNhnmKFKJmPFM/Wavjx78
	n8OsN2BulY/HSCb3mmdX3ggBSKSqvmI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796144864;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kbvcLQIwqX8NraqrJfTTSf/IOGnWzkBhy2HtBnE/MR4=;
	b=QBof6Dx62W3gpu9542sDal31KqIC/mkaCjfGsqfgVk8UqQKALPtvs8sHiTRKEqeB+kfvGA
	4MpUwzXdf68J374BxuYbhTPgA+wl7C/Udb7m+CeNnnkd3+OAjPK7m2QtgOt9c7JfXJ9lk2
	jOzEqMOgKAzwcNUx+gT52Vl35iT8jL8=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=e51Hj+oE;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf26.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4C28C176B;
	Tue,  1 Dec 2026 09:07:40 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C255A3F7D8;
	Tue,  1 Dec 2026 09:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144863; bh=IYGqOn3OiEMxFvpBXeKQLmIAqTqOahLLaWmn0aBqsi4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=e51Hj+oEkel7rLIKrHlbADouCqNDuPM7kwHp0WcO4DuNCElsOXvVyqx4zrfO/PJdD
	 tPyfV0lr7XfZqZyUkVXN285D3wN5nEEQckr26iFCyz0L3xYr9QG8KBFOO7ykNa6D33
	 2+C/GtbpF7kZXGyPWwH/nJ4gRg5YhqF0CfXPHIgQ=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:05 +0000
Subject: [PATCH v4 03/20] ARM: mm: make 2-level pgd_t a scalar
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dummy_ptxp3-v4-3-9dec1da6a49a@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2160; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=TDyymnvxBqGCZZmuf68K/ZNQJu4ir0J6P79PImY+MI8=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv67QI8huX55uTaG9i75oKloBJrJXhB4REyIo
 tmuABaTzn2JAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+uwAKCRBt1cPRWsUx
 M+QJDACtKx7LiYujV+NTUA4yGGe+DOFmmxJHQJPLNhGTqwpqp+vzXdzgv1MSXrI12ERVDLNy7iG
 UA5P06HUuFyIwZv0ZGw1rFvsJBpGemP2+vfe4mEHhB4rksoc7knUxn6YOG7IwYglSOlsYQCwOSV
 91qbpwYIj8sAQF/bstddkLOZ82AskMTjhM9GlONadvuU+QbSuxT5pv5sLGhR4JeZt9TvuHocI2+
 IEmVEAUA+/hwHENMVSrx2ZxCe/qR6Iy+1+NsNVUNpENUNfS1gXXyGSW6ASe21Sb3t0My5NeyxFa
 swidFleRd7S+YV+9kTvbj3fOYnorneX6rYylbFUZxhJzRHk7piDwrH5J+GTDZl2neX4SnMktPq3
 Uh58xHRfXDdcqcsOnQ3Vzo7tZRgFt2RO5qN5gxNBz4QwdcJIhVb04YzuL2j8BW4vjx77YtW0Usp
 8IIU9BzjsWMYjoX5L5XCKVYRXwd6L6KucER6XOQ8OA6WXReZzVKXFR6gNaBigNl27zF/w=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspam-User:
X-Rspamd-Queue-Id: EFF0A140007
X-Stat-Signature: 61zr78t7wfqjzzpzhxpnmazcncsqrnfg
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796144863-415707
X-HE-Meta: U2FsdGVkX18mNYAAcqAN1pcB5j8Vv73Pw8yXY6jLx/9jTKNFMx7TDZu4rQTIV7RtxcdZnf0Q7V5ZLwCTDI/yUOFVXf8usfbMzz9m6zjZ0ypAs+NV7o/8xAEZ6NC+cHiiUWyctLCW1lWHetfAAq0xpwyKjNxZ6O+bGBU2Ix7EdUvjWvze96bNjJSLnysL8/yoeEdaoLJQ09U8hXWGiagwlD+K/OiRP6J2tousbsjtHrnGLT5PJZOjQYADG2roM4t0u8yZqaznKmjFyoCdmDM3PdJA2tMIvF4+/1m+6esX9lRLNJWkW+tUvSpUB+9IfZ3j+SMGNFj5J1bmXejjbkVt4ls9vEYPseb3vu50hshtFrKtGUoTsDIO2+f4ZRyOffdTjVHUUbgG4nZcRN2f2lWHpdSkp/spdrUnp758ngaZA+04LQV7wrSRrSuN/i8JxC37W/Lk2HuwJcX15yWAA2QrDY9ehUEmsS9dPfeTLqpyzZwasITeBAS3R/SQ+JAK3a2h6MSDhWSVKIMEdL+y6mrCLSz9kPv9BfnyoWp3yLIXZLqk0yYey+0Syk3zx+pybhsDj1G/0B3AZLJemYjP+d052wsMftsSzH9SyjqfEaegv87es3iAy51ZWKt2CQT56EyOl4lQl/NkgP9vgryob2Wf13VeD0kVB2FgGViEkLE+OF20g+hNQxREc3dp4KZL2Jw97bUnEjPYrYRszl34MlJeWizFnz203NahjLBjLZchYFqiwCb+WSzPaOLMw6HkUQMfMywdSL+cA0p3GTRBWza0nw2Bca7uI+ltDs9BHvgjy1SloIIe0g4DqQCvrp1ylzPfxxm2flqyOUUzo1nojaPUAyr+kJUm7kO5slOJT7Tn/icyS5GXkLv5I59iYziaatl0vG/jGj4phyjBMaED2jnDa83MClaPyZeZ+m7o5ZeuGUnxZOIIsQPu+CVBMUMeh7B1hOBFwF1oXsM80hmSgGs
 t0O9PhH+
 ocfNjrTtSN2D6rADHlHBtMmIWneItGBjtHqRL+J/28BqdIL+Q0SbV58ATCifxd4ZN/ayuBqakDLXY1DKlkQlptahsONEwskpVzdkB9abH2gGQbg+O4OyZ/66AzOM9/QdJls0QjD3SynShVliZBVuBdmhJhjJdirVXMSI0WNI2QJFOK/uwXbNI+O2izMxVzLpK1LTlEbMk4TrkJLUHbOuGfb3Z6UiMUO4rP/hU6/R3U1IoqnObn2DJqerqmk7prQWGpKjqeQ1iAUKs84SSZxjCvxvrrZRIyOVnDEDXEZ4O96i4b1AuKVY9pPPawwWzjm5fOx/oUqKpqsEE3+iWTFUSYGsp2sKHcw5vf7obcQUFIB4H0mzVwVfgduAXVikKJq1FTAt/yyYl2s/PKe/HZcvpj1oEu45w5bWw2qT+2aNQ9zbUXMcqOKpTdCSYr/azTaT3MzuH7etAxaSqZBcHjbhwbeMyHvwHIdPSafHhFFxdTBLRym9TeqbJeINPZDolKm8dCz1rroKCo/m5vWTczkQRZjTAYEG/xHiatbQkRuMURsBFc/o=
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

So, just use a u64, and extract the right 32bit value in pgd_val().

Leave the STRICT_MM_TYPECHECKS case alone for now.

As an alternative, the STRICT_MM_TYPECHECKS approach could be used here
as well, but using a u64 looks conceptually cleaner, even though
pgd_val() gets a bit more involved.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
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


