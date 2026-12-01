Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0BF22606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 01:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RDmRzLkh
Received: by kanga.kvack.org (Postfix)
	id 1F9BC6B05B2; Mon, 30 Nov 2026 20:52:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 183AA6B05B3; Mon, 30 Nov 2026 20:52:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 04ADC6B05B4; Mon, 30 Nov 2026 20:52:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CA0216B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:52:51 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 56F7C80CD0
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:52:51 +0000 (UTC)
X-FDA: 85493740542.27.E8EEFC8
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	by imf24.hostedemail.com (Postfix) with ESMTP id 815C0180005
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:52:49 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RDmRzLkh;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796089969;
	b=KHCZIGkCsKLLBf2bMfhjUy7QImZrdpOtZ+irXYtoCLI+uIsp96LD+JnXqS7otyyCwQ0cvt
	FbptSOvwujPgfM/0Nsk9uF+nR1qi2wnaPG8yf3+/k8JFH1TTVg/MEBB//UE1Xh630oY2Wm
	HpG58rKStNspwRVSM52eAqB9cpdBLPw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796089969;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5ioGfBK54xBAj7Vv4y+RvkMO+OM2JYQg34I2E7sMDLQ=;
	b=ptmKbGrHhS+9yjcMf84q38CoYe2pqom0zxlSm8cJaUuR5aWUf47k2XS6rhTJ6qpU8Y9qyX
	TC1sdahFvbcQx9vne94jJq0npCDXbqpsJhddOnkxkQjWAUIKw8IrJ8Yg3WNadaglWi8Kdw
	Nic9DJJuKNDD7d99yBVQ08iq943lV8Q=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RDmRzLkh;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so92728055e9.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089968; x=1796694768; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ioGfBK54xBAj7Vv4y+RvkMO+OM2JYQg34I2E7sMDLQ=;
        b=RDmRzLkhwjSaISyV1GKx/RigKlaosG6KPk+x8X+EdsbeXOHXiWzRaqifpfVDhXLe+E
         /l22O0MRoVrzWQrp+M1PgZfim1M1w1e6mv4IeXX34/+ZXkudUdaiPqUtHHU6+HSGlWoc
         AaDztUs/XziQBFa3pBsd6Rjjt3LShVF8jcrI6OSyj5B3fNpVVw+KITgbRWurdvmWFAWH
         s3kHlssTT/nyi/hgUxwXgn7Ns9Ix28PJlfJtywvHB3SCnSPOpSyx0Smtua8M+anHMmHw
         7hUmuoP/wQ7nCGBwQl45BLdrFmJvnAs+FcjuUlIshJ2fmQrYK7id4u33zLp5WcAl6qfA
         u3pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089968; x=1796694768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ioGfBK54xBAj7Vv4y+RvkMO+OM2JYQg34I2E7sMDLQ=;
        b=yqEMLjOhAYvIcpTR2IXZbm38JsFPiSD17euBxtrKqlYH8mXal0S30ZuJq66607x4d5
         CB35KB6P12dPxzou8S39ulk3WM/O0xk0QlcDWurAZZ5TG0tCgIyOmnb4v5OmVJMOjP7J
         KVyh/svkEzpVYgqHxJuCGJ243hsRxXeY4IJp1QTS7j8ZwSKGszLM8AGaHpMoIb2US773
         ZivQWUFaVUV/5fp2R1tOlEp52fjmXysNkrhwt0Rb9L5meNK3vxZ8WGDnBcz5WFpeH5OH
         ptpAvLkwNFb9+9ssBjLuFFsu7fFjDjSegHleoCNLaWY8x82za/9cTnAyfZ74lhxTWRag
         jBQw==
X-Forwarded-Encrypted: i=1; AL+hErH8dcWQ6H7poZN5metJdyJ85ywDG7CEg7sP2UBUiFoJj33sgonpGJXm+XTHJUVyY8Ag378VUf2uSw==@kvack.org
X-Gm-Message-State: APuU4Z9h09TtSEx38SJhr4+Z/+o9O678n1bhrS3f6XXYxEd46WLdxILP
	QGwSRsh0yo4uAzhnuwu8aqF3mmhqTdVJFi2T2mpqvTg/rJKkwVAQ39bX
X-Gm-Gg: AZFdTZevjzFN6G0Y/7EhOMAMb9e4QcBceRAy1hpEOpkpPeUCnpaswhDlEuqHo4r04Qf
	DavsgVgTG/Z6xDcKOSMTgfjH6SOddOKJm4Qhz5ZNrrbsAtLi5yW2rSSEvvYSiALXCm8XqEPgbYe
	OAgsUWQDgCcQ8q5Fbrw3suGisSSRXpbvAj9bjymK7Jz/t/RPa0Ut3uDVTNQj+xkwtqG1vIX+x9X
	I6O91+y8J2IWw0HYtPDZRvbruM7msHW7b9eHVTucFCm2Ek1p+RwtLnvOS+D0n1scMIaY71pW37x
	LJ4YJv3brw0HTbZA4/G7tyFmMbbxo1KnD0S7bE4BzqNSSaxmI2X7ht/d+xAzhXY0U+fvtufxr+p
	RzJQy4bZh9OOSFhqnDzKJk2yjhjOglPHdiUwpGLU8eGjlFkS3m+DaHQD7wh2O7aZTBgGl1c0Yjt
	nSry6AKapBq2v1LpMWgB6y5K/OmipRG4s9h1Wb0MP2Ti8tYTqocqOCg4OrV6RoWyikFoPnc31lD
	to7DamKaHar5UOsWezA5eLPQxz0c8YhhJtXhhuVUZQ0zs+ql/tt4cAiDcVJNFtQDjPjLk7yIQjI
	QBr3WyC1yV7mYN3kL2+uaijbJhRZLbfZmg8e1g==
X-Received: by 2002:a05:600c:1911:b0:4ba:38a9:85e3 with SMTP id 5b1f17b1804b1-4bb8880eecbmr743857985e9.12.1796089968076;
        Mon, 30 Nov 2026 17:52:48 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.52.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:52:47 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Dennis Zhou <dennis@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Christoph Lameter <cl@gentwo.org>,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 02/43] vmlinux.lds: Align page-aligned sections to PAGE_SIZE_MAX
Date: Tue,  1 Dec 2026 01:51:34 +0000
Message-ID: <20261201015240.1017259-3-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: smj5cfh6j39cwt6xj98jqqdg6chjnr7w
X-Rspam-User:
X-Rspamd-Queue-Id: 815C0180005
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796089969-337926
X-HE-Meta: U2FsdGVkX1/KZds0FjvhcpykujiiZNOuMcPTEX3CW23/fTrGlZll7tHWv6bSgf22zTpjY8sTBRnzwJQp5cq8XLzxv9vf1EitPnUYBPHoc2fcmeiNB5e2OjxKABHTQod1eEYbdiA3N72FcLC4qvykrY2V41RVeF+T3a1hgaoXGJfA6k/tzQN1VGRnSHaVDiMStjDEsyKnQGH2y9ldz0pyzxcvh3ouMFTqrAje9AvkElt5pr1WAKZQORzTV8oxJmY83QyjWYKmIm9LTZJG9CIAaQNDYQS0T0fZAlST5xLJJo2p4Qc2dN/FcH18sQrRnPYrpGnKn3pgjQoOXQ41CH0zUNPjLSv0N7CycwYoipi//3gN/KPvEd4DylYzNRQsvAx+Bh2BGv1RhBMLXcAo3UTPMS/TVB+9nUIeR3VQGP+EBWnIMKRXr/+YAlurnZ5QOXenVDWNcXrmvVl4zF8+DIInhQlZVSoseHuRe6yOjRFLptUkBzGaeKRbhbqJE91D7jfbBkVqo/kEJYa7eKuEPj85+WZJhTJ44mDwxJeQTbbmNPSUkEtu9VbhI3ztPD9kJvkcsa3a8jFA8H9/Gl2ma9eHQkQM1U93mLGuP7+HMwUOKx4nhFTZ7YdLHodYKYTTp3dYBV62IjFGSClxBv1PceNgZpMpsDe8wjDIgpoDfdhXjVEX57tgfA6e7ilAIGhhJWiQgK7Y6Dtr2ZqbPD2+B1bhUjtb5IAIZAoQAKWX1YkZWRGyT+d3teNNc0TNran32K/lPYtkVi4/xJV/Q2uiFM1B0yEEqRmxroMdpb46z36+1SVrlHJgNRtxCui1cZQAwa4Ac83mowdKFf64wr6kw9wKqpS+vWAkzWxZFH2MoFKcCDh/6EzZ6ETvY/ZKiimv5X7kt4/r2V7A3dbC/dwcAvy7DlfSxyZusAP4ZEPDndeQn0wg+UiAG69u2td2lyAT40dgGa/sTzj4qngZKHDhkk9
 X3zGwU0j
 Mv25JEGj+DF2WDvwR59UWdqZ2QTF6kLeU8NHigmjRQDZTHpWXpU3Ixxwy7/s1mgwFNtZp/OkagVWrs4UG/MWz+HRdfS72/c/CTOcRAfkf2EKaw4bUdfmi2g3LSaSBNEXHrWUdS+4YYviLGqam3uYVSG0UnWr+APRGMJoZnJ385Bc4B3DkY1EBXnFkN1HK7vPkl0YRD2citbf3aKvHQWcz24J2ura9eJhJ/gM8SybreCfOlQUuXpgx7sJ/bnFUyORjxSD7TkAtIqji+VFa+dMnETIks+MY1L60zvsFwB/lBm9h/jd03fDbjRsSDbAdmAt2kuQI8kdqdH9uEpke/J//PsX5GNujsNPseQWUCo0O8Pd1qlSDua1t9XuTYo5wPyak4Q3leLRxYs1lT8HRTGW4ybNHW7we3ObnVxgFtU/cl95/0vB/lxlUvU98YUgYhdNp5ISMiv/aDevGBD2YEDyUYIeGrFovK7c7xIttDAjgLQeFdu3So50keZ1VNasq0gcPEG7dyoK3NMMQJmYuq4L3wD9CczRWBulwr/q7aNHtCUNxOe9HUxEsD5ruXhIr0+YLxGOS/3HPv4bio9yky9BIUlURLmb/i3RDV6NgO1r1SpH5dGL7yo2/RgRb32HmAhuuWPTES/nqrJgmT+AS4FC/e24Q5KDjZcL8px8po6LzHvV0zxc3dsd9oXxyPHctOgHUZxM0rGiElXpbB+sG9uRUpLiEh87RKpWVaKWZZcqXhwJbEK6Li3RjY7VW/dzk9sImsxTReYdmLyBpRgu4E/g7XdDxlw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ryan Roberts <ryan.roberts@arm.com>

Data that must be page aligned is laid out at build time, so it cannot
be aligned to a PAGE_SIZE that is only known at boot.

Use PAGE_SIZE_MAX for the alignment in vmlinux.lds.h (init text, rodata,
nosave, BTF, bss, percpu and the other page-aligned sections), in
__page_aligned_data and __page_aligned_bss, and in
DECLARE/DEFINE_PER_CPU_PAGE_ALIGNED(). This keeps the data aligned for
whichever page size is selected at boot.

PAGE_SIZE_MAX equals PAGE_SIZE when the page size is fixed, so there is
no change for compile-time page sizes.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit bb504904abc5ead0ce74f9e9c7d868f4f13c3815)
---
 include/asm-generic/vmlinux.lds.h | 38 +++++++++++++++----------------
 include/linux/linkage.h           |  4 ++--
 include/linux/percpu-defs.h       |  4 ++--
 3 files changed, 23 insertions(+), 23 deletions(-)

diff --git a/include/asm-generic/vmlinux.lds.h b/include/asm-generic/vmlinux.lds.h
index 3eb732942d69..2a86599cb620 100644
--- a/include/asm-generic/vmlinux.lds.h
+++ b/include/asm-generic/vmlinux.lds.h
@@ -13,7 +13,7 @@
  *	. = START;
  *	__init_begin = .;
  *	HEAD_TEXT_SECTION
- *	INIT_TEXT_SECTION(PAGE_SIZE)
+ *	INIT_TEXT_SECTION(PAGE_SIZE_MAX)
  *	INIT_DATA_SECTION(...)
  *	PERCPU_SECTION(CACHELINE_SIZE)
  *	__init_end = .;
@@ -23,7 +23,7 @@
  *	_etext = .;
  *
  *      _sdata = .;
- *	RO_DATA(PAGE_SIZE)
+ *	RO_DATA(PAGE_SIZE_MAX)
  *	RW_DATA(...)
  *	_edata = .;
  *
@@ -397,10 +397,10 @@
  * Data section helpers
  */
 #define NOSAVE_DATA							\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	__nosave_begin = .;						\
 	*(.data..nosave)						\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	__nosave_end = .;
 
 #define CACHE_HOT_DATA(align)						\
@@ -603,7 +603,7 @@
 		*(.text.unknown .text.unknown.*)			\
 		TEXT_SPLIT						\
 		TEXT_UNLIKELY						\
-		. = ALIGN(PAGE_SIZE);					\
+		. = ALIGN(PAGE_SIZE_MAX);				\
 		TEXT_HOT						\
 		*(TEXT_MAIN .text.fixup)				\
 		NOINSTR_TEXT						\
@@ -677,7 +677,7 @@
  */
 #ifdef CONFIG_DEBUG_INFO_BTF_INLINE
 #define BTF_INLINE							\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	.BTF.inline : AT(ADDR(.BTF.inline) - LOAD_OFFSET) {		\
 		BOUNDED_SECTION_BY(.BTF.inline, _BTF_inline)		\
 	}
@@ -693,7 +693,7 @@
 #define BTF_LINK_SIZE	(64 - 4 + 32 + 4)
 #endif
 #define BTF_INLINE_LINK						\
-	. = ALIGN(PAGE_SIZE);					\
+	. = ALIGN(PAGE_SIZE_MAX);				\
 	.BTF.inline.link : AT(ADDR(.BTF.inline.link) - LOAD_OFFSET) { \
 		__start_BTF_inline_link = .;				\
 		BYTE(0)						\
@@ -706,13 +706,13 @@
 
 #ifdef CONFIG_DEBUG_INFO_BTF
 #define BTF								\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	.BTF : AT(ADDR(.BTF) - LOAD_OFFSET) {				\
 		BOUNDED_SECTION_BY(.BTF, _BTF)				\
 	}								\
 	BTF_INLINE							\
 	BTF_INLINE_LINK						\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	.BTF_ids : AT(ADDR(.BTF_ids) - LOAD_OFFSET) {			\
 		*(.BTF_ids)						\
 	}
@@ -807,9 +807,9 @@
 	. = ALIGN(bss_align);						\
 	.bss : AT(ADDR(.bss) - LOAD_OFFSET) {				\
 		BSS_FIRST_SECTIONS					\
-		. = ALIGN(PAGE_SIZE);					\
+		. = ALIGN(PAGE_SIZE_MAX);				\
 		*(.bss..page_aligned)					\
-		. = ALIGN(PAGE_SIZE);					\
+		. = ALIGN(PAGE_SIZE_MAX);				\
 		*(.dynbss)						\
 		*(BSS_MAIN)						\
 		*(COMMON)						\
@@ -1046,9 +1046,9 @@
  */
 #ifdef CONFIG_AMD_MEM_ENCRYPT
 #define PERCPU_DECRYPTED_SECTION					\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	*(.data..percpu..decrypted)					\
-	. = ALIGN(PAGE_SIZE);
+	. = ALIGN(PAGE_SIZE_MAX);
 #else
 #define PERCPU_DECRYPTED_SECTION
 #endif
@@ -1132,7 +1132,7 @@
  */
 #define PERCPU_INPUT(cacheline)						\
 	__per_cpu_start = .;						\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	*(.data..percpu..page_aligned)					\
 	. = ALIGN(cacheline);						\
 	__per_cpu_hot_start = .;					\
@@ -1156,7 +1156,7 @@
  * sharing between subsections for different purposes.
  */
 #define PERCPU_SECTION(cacheline)					\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	.data..percpu	: AT(ADDR(.data..percpu) - LOAD_OFFSET) {	\
 		PERCPU_INPUT(cacheline)					\
 	}
@@ -1173,15 +1173,15 @@
  * All sections are combined in a single .data section.
  * The sections following CONSTRUCTORS are arranged so their
  * typical alignment matches.
- * A cacheline is typical/always less than a PAGE_SIZE so
+ * A cacheline is typical/always less than a PAGE_SIZE_MAX so
  * the sections that has this restriction (or similar)
- * is located before the ones requiring PAGE_SIZE alignment.
- * NOSAVE_DATA starts and ends with a PAGE_SIZE alignment which
+ * is located before the ones requiring PAGE_SIZE_MAX alignment.
+ * NOSAVE_DATA starts and ends with a PAGE_SIZE_MAX alignment which
  * matches the requirement of PAGE_ALIGNED_DATA.
  *
  * use 0 as page_align if page_aligned data is not used */
 #define RW_DATA(cacheline, pagealigned, inittask)			\
-	. = ALIGN(PAGE_SIZE);						\
+	. = ALIGN(PAGE_SIZE_MAX);					\
 	.data : AT(ADDR(.data) - LOAD_OFFSET) {				\
 		INIT_TASK_DATA(inittask)				\
 		NOSAVE_DATA						\
diff --git a/include/linux/linkage.h b/include/linux/linkage.h
index 53fe1f48fd28..3673440789c3 100644
--- a/include/linux/linkage.h
+++ b/include/linux/linkage.h
@@ -36,8 +36,8 @@
 		  __stringify(name))
 #endif
 
-#define __page_aligned_data	__section(".data..page_aligned") __aligned(PAGE_SIZE)
-#define __page_aligned_bss	__section(".bss..page_aligned") __aligned(PAGE_SIZE)
+#define __page_aligned_data	__section(".data..page_aligned") __aligned(PAGE_SIZE_MAX)
+#define __page_aligned_bss	__section(".bss..page_aligned") __aligned(PAGE_SIZE_MAX)
 
 #ifndef __bss_pgtbl
 #define __bss_pgtbl		__page_aligned_bss
diff --git a/include/linux/percpu-defs.h b/include/linux/percpu-defs.h
index dbe3267a0a13..9e15c10ca6a5 100644
--- a/include/linux/percpu-defs.h
+++ b/include/linux/percpu-defs.h
@@ -153,11 +153,11 @@
  */
 #define DECLARE_PER_CPU_PAGE_ALIGNED(type, name)			\
 	DECLARE_PER_CPU_SECTION(type, name, "..page_aligned")		\
-	__aligned(PAGE_SIZE)
+	__aligned(PAGE_SIZE_MAX)
 
 #define DEFINE_PER_CPU_PAGE_ALIGNED(type, name)				\
 	DEFINE_PER_CPU_SECTION(type, name, "..page_aligned")		\
-	__aligned(PAGE_SIZE)
+	__aligned(PAGE_SIZE_MAX)
 
 /*
  * Declaration/definition used for per-CPU variables that must be read mostly.

