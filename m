Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D949B606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 21:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2oXqiM7
Received: by kanga.kvack.org (Postfix)
	id 622F26B05B0; Tue,  8 Dec 2026 16:22:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5FAA06B05B2; Tue,  8 Dec 2026 16:22:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 510D66B05B3; Tue,  8 Dec 2026 16:22:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1614B6B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:22:50 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 5A269140231
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:22:50 +0000 (UTC)
X-FDA: 85522090500.23.FD832EC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 8BFA04000A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:22:48 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D2oXqiM7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of song@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=song@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796764968;
	b=wN8tLfG1EZo3PPwnBF7UEKnYK5CE2x/ZC33+Q8c6NVS+fUNqzM/QII7mvLQMHKhrUNszih
	w7Jtv/dI7Y11x4NhhOWQwzeUsootSirlZiCgoxM8ee2n0OZuttOxE+pwqMEbs5fJ0VJx8+
	D7FnFXSNBv+ElZHnOYKyD7igjIff5Gk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796764968;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1rqIpYozsAV7EOnvP68WNilHXw0EvhyJ0C+u56kJqiI=;
	b=ukcFbjfThR1FF2hKXkyUu3ucS5EKeMtZOhaGx5owI9Akzb2oncBZcthCFS9FXLmXPCbBOW
	/xXonzZ53E04okf75/3U/4/uOpsEzlSZqcM/b7DvOrEcaTVouxyiFH7UdeUgaccwxPi8lY
	aONDh82w2gySYjX7IQ9NBU0Wmcn5nb8=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D2oXqiM7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of song@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=song@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0EB2F4020A;
	Tue,  8 Dec 2026 21:22:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A2441F00A04;
	Tue,  8 Dec 2026 21:22:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764966;
	bh=1rqIpYozsAV7EOnvP68WNilHXw0EvhyJ0C+u56kJqiI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D2oXqiM7MIdxIZUTjKPG8jyNXKBBNISKlWfXyPyaBMkPuJPc6Tu7RxVejBRhPFycv
	 4BqWLIiHxc6VIxICkx5Qser54dttCE2UvSqPOJp6twrhBhn3kO8Kliqt2ag6+FqrVK
	 oBGUjYWPUzHiPsh7TuwaZlI/Rf3FYLgyXUX+KC3I/n2GkgDHBZ+j76tapuqr6vdnh7
	 A+Wm/LdeHXf5GkoxM9/0gFgPMdN3sZNEKfWEgl1HGOAzjKgV0N2Yue6kix2CngKTIq
	 qeBMROF+5yQbC8EWfrwFFkIhE5DmpZ6RiXw0kCbfBTyHnccokGMhkff0qb+spY7ALk
	 fGSEf2eagJRSA==
From: Song Liu <song@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-arch@vger.kernel.org,
	live-patching@vger.kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mark.rutland@arm.com,
	peterz@infradead.org,
	ojeda@kernel.org,
	david.laight.linux@gmail.com,
	kernel-team@meta.com,
	Song Liu <song@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	Arnd Bergmann <arnd@arndb.de>
Subject: [PATCH v4 23/31] kallsyms: Make the kernel text address checks __always_inline
Date: Tue,  8 Dec 2026 13:20:15 -0800
Message-ID: <20261208212023.2149318-24-song@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261208212023.2149318-1-song@kernel.org>
References: <20261208212023.2149318-1-song@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: e6fbrcqpyxhsq83oefd7oo3ipr5qjuu5
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8BFA04000A
X-HE-Tag: 1796764968-381024
X-HE-Meta: U2FsdGVkX1/mjDyy2ZqDzL+xeaAGlPO5xEIuuwB8sXfM45IBqF3TUnccRFCN9F4ihAaN/8Na90eBbi8M3DB/sQC5ROsBcSHOu3QNq96hCUCa/O+hjyDFag8VnuC0uH9JgQvjzH2YI1D5yHNYKTvnA8DMkw59BT3aaUBMawHfuMfLSbgU/IuH/JUAdptKbRILrM8iy+TsvfLVoWY/WuC58OP0vgM0g7UDvSRoLnLag0u2wd7K3Kt9OLuE/Bk/gM8I+T2rsAg/ZarxsVzU6TI4USr+Y6VFlvo66S2rAJb73wAVVhKoVqjf6aDW880iIuu9vZODgqSOv7tKIPs6Nns8H85pwyZVOkNLCj54ND6IFalZiSz4G84DvdwScjWp2LVnHT0dUPHIln9WMhX1bJZlxgCFB6HmYOUWrqf98eh/ilA1Jt7oBhWsChwELLe6MBxXD4aLvfccBlyKkuv2hDmLPEuWI7RoqPAi2S4L+TZvUPP0NK7PL/zH+tF4a1iq5DY4zBUfKKwlJDVHULcS7nSI7w32T2YUxKkwNYtFtEQ73TnrRaMPvdUtQFyJHi4DkiuP2C4BE2qSgwnl7cYhuJoroIBd+BfI4j6G6jEfJEWJRqSbAlYnkqdUbfxtYMx5JVyL8gQ0utkNNo6tDJNfiRmSLh6hmd/HnwEnRtGyYHjqVjETUXrwewj2o2Ivv9+51En1QyLF9s94zPpUaxiA4ML1000wWXuOEogDh1PHv0W3WBIs/cOOsJ0sCikxODG+ir/ViJTnCpvAzs0vwR8a9ukFJM+G4W0d6XIe/40xsDr5pLl7KsIzECd/t8lh/aw+tNoAn5cqRS441mpMWI11Efq+yQ4EsDSntP27gUPjysA2p/vqO6LJ9VvYhcsHwyMU5YVoE0jwxMj0kH5zEZJ2AoEggFHG/Yaxp0+vuMDjJj/nH7CEKLpMn8NVNHIEaqeEnmu1HIvuIHGyE45Z8T44x7m
 HlMDAiTg
 3BExu5xD0lo0pwseRvWqhimLhHn3xvbrkXYXzjgYc1Ca+4DXPsF8wNB1yJZuz7CB0JvFEX/344mlBWADm63QOAH0tpjAI8lrrn2xhWR6+jqRhNW1npE3qYEmfPCosBfJK/1RS5l8Tvcz/EIe0THDFjItE2GO+WUBDDphOxbxNn5SQZe/nMzavzPfXgDZgXScnjlF5eH4MkjVUuA6+/2/YiOlNPgKMe56LtslC3+HsOoL/5yS3NzhB+Bu7WVWEUENE9jDuRzuNiRgVVlLWO8b0QbCY19pjig1Rqi2CoddUjzr/unHUzOBn09s10xo2oQj5NjLB52PboBhxFKs/GDikTi0iBcFM9VKOUTjW5jTvByvVgAwRl4wIYd8g7vTiZRPMnXsxgLXrkoD16POaCv4s2yL2eroIO14C/5RaWatEU2wnkI4rzjXJ4nv7IXm7Eoq6HKBr3446CjOGuMql6Yuffxf2W6Wg+Cna6Jayb3ilsBA7PjHlW4cSKLZw//H9M9Jh0hk/K1ICggXksGbMVuyh/5UIcJutIZrLa7en5Hbxi87vwAcSnTF+e43sOeKPysxy+uOtH1TF7/YrnQpt4RRZhWyXfsEKTBXT9s3b+Vh9UlTRrwpgPIKK1t5z6mF/0MV+BNrDVTx4OZw1yQw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit c0d80ddab899 ("kernel/extable.c: mark core_kernel_text notrace")
made core_kernel_text() notrace, because the MIPS function graph tracer
calls it and tracing it recursed without bound. core_kernel_text()
calls is_kernel_text() and is_kernel_inittext(). is_kernel_text()
calls __is_kernel_text() and, on architectures that do not define
__HAVE_ARCH_GATE_AREA, such as MIPS, the in_gate_area_no_mm() stub.
These are plain inline functions, so an out-of-line copy of any of them
is untraced only because inline implies notrace.

Make them __always_inline, which implies notrace. No functional change.

Cc: David Hildenbrand <david@kernel.org>
Cc: linux-mm@kvack.org
Cc: Arnd Bergmann <arnd@arndb.de>
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/asm-generic/sections.h | 4 ++--
 include/linux/kallsyms.h       | 2 +-
 include/linux/mm.h             | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/include/asm-generic/sections.h b/include/asm-generic/sections.h
index 0755bc39b0d8..a40baf2122d5 100644
--- a/include/asm-generic/sections.h
+++ b/include/asm-generic/sections.h
@@ -193,7 +193,7 @@ static inline bool is_kernel_ro_after_init(unsigned long addr)
  *
  * Returns: true if the address is located in .init.text, false otherwise.
  */
-static inline bool is_kernel_inittext(unsigned long addr)
+static __always_inline bool is_kernel_inittext(unsigned long addr)
 {
 	return addr >= (unsigned long)_sinittext &&
 	       addr < (unsigned long)_einittext;
@@ -208,7 +208,7 @@ static inline bool is_kernel_inittext(unsigned long addr)
  * Returns: true if the address is located in .text, false otherwise.
  * Note: an internal helper, only check the range of _stext to _etext.
  */
-static inline bool __is_kernel_text(unsigned long addr)
+static __always_inline bool __is_kernel_text(unsigned long addr)
 {
 	return addr >= (unsigned long)_stext &&
 	       addr < (unsigned long)_etext;
diff --git a/include/linux/kallsyms.h b/include/linux/kallsyms.h
index d5dd54c53ace..2bf4c10adf56 100644
--- a/include/linux/kallsyms.h
+++ b/include/linux/kallsyms.h
@@ -24,7 +24,7 @@
 struct cred;
 struct module;
 
-static inline int is_kernel_text(unsigned long addr)
+static __always_inline int is_kernel_text(unsigned long addr)
 {
 	if (__is_kernel_text(addr))
 		return 1;
diff --git a/include/linux/mm.h b/include/linux/mm.h
index 040cff64381b..722d5a8565b5 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -5378,7 +5378,7 @@ static inline struct vm_area_struct *get_gate_vma(struct mm_struct *mm)
 {
 	return NULL;
 }
-static inline int in_gate_area_no_mm(unsigned long addr) { return 0; }
+static __always_inline int in_gate_area_no_mm(unsigned long addr) { return 0; }
 static inline int in_gate_area(struct mm_struct *mm, unsigned long addr)
 {
 	return 0;
-- 
2.53.1-Meta


