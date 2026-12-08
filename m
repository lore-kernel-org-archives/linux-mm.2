Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7765606A333
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=czzJFJ6T
Received: by kanga.kvack.org (Postfix)
	id EC5D86B05C6; Mon,  7 Dec 2026 21:51:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E9BF66B05C7; Mon,  7 Dec 2026 21:51:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D64276B05C8; Mon,  7 Dec 2026 21:51:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B1D116B05C6
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:51:00 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A0CEC40BAE
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:50:59 +0000 (UTC)
X-FDA: 85519288638.07.2CC7D2B
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	by imf23.hostedemail.com (Postfix) with ESMTP id B6FA3140002
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:50:57 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=czzJFJ6T;
	spf=pass (imf23.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.136 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796698257;
	b=CAVuOQY2ziaKsdSI1bdTroLq4+M2aCTbHGsu9s1sIXv7VV7khpDkY+aM1OtRkZunUQy+ab
	1Wf2+LNuq9GQc/SexQZkHIUF7aYUIgxgRn76GafQ8WzgO+lVUET07qMxcJjjmSqbQA4UDm
	eWYgOVFYbNy2nHpc7m8yUCHt6VMi9jg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796698257;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PVjCV5oykzsIMcgSWFAsGQFYmzyPz2B20ED1sYdHTJ8=;
	b=FbgO9Q9Ek11HMi/heJw6HJwYmuNw0BDFkliwoex1NwtaV3v+BIa1Vw3NPQzA34S6YEbsrp
	gRzsRazVL9O68RjEPH540h195EhuXRKTntcuCgMttj8boLsHZRy2b8CL/5kvf/4YoLt+Gs
	5Q7GuSSioctUWQY8IqvGdFK8X5CFvvo=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=czzJFJ6T;
	spf=pass (imf23.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.136 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3b40283c001so1136414a91.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 18:50:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698256; x=1797303056; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PVjCV5oykzsIMcgSWFAsGQFYmzyPz2B20ED1sYdHTJ8=;
        b=czzJFJ6TeXL/eABAWuKRUdzCQcUEpqAgbXuBSNEx1LZ7o317ZsiS6ycFPjCvGYd3pp
         MpoZmbGioSO/pVKl4h3Wv1D4igLztND2hN2PXyZjV3ox5KyQdB4UoZEpoaS9N0M+uzib
         yjRQTrYlXSoE5pVHKGW6XU9hDL2gG582YGKWK85ExgrOl8P/1wqE0bOeAZgWFoLS21jo
         o2R8ir9oBHGwY+1jeSs3odwvXCynWGWE+ObtT6Su+SfqbETWQ9KjXPhEBdEVo3ebJ6z5
         1rwyHTeC6gb4/Resnl/UxdAr0ZbwTG0WDI1WzJSdvPCIdY0VSLM8Mb4jngIbnqBvBzg1
         6HFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698256; x=1797303056;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PVjCV5oykzsIMcgSWFAsGQFYmzyPz2B20ED1sYdHTJ8=;
        b=Mgstu/LEkZF8BDHw0yFXQAIJ6TSqtyHEfP7jjGr/DjqwKmgOjZ4J5ttJkjoAWH86Gd
         4EvmK7E+jo/mW430Fc2F1j1d1dK+lC/2vRILJidqF5Kc7onO669pWiENuGpoyQqsgjgn
         p/C0bA2LsmLl2HMpInjCZC2fwtp3xu1BKv049rKG8bJw7SDrHamzEF0CCu5XVySx+PXW
         AA49oJRDr/lLoK23ONOBcWIboX0iY067EaaXdURSP7vPJTTgcoiPs2uEVT7SmuHN42q/
         BmqggEr2lPLZGDIhUS5jL/Us4Y0e/WANm/doHGC89snI4Fs/VLsAhzW4eerygPCxs+Cp
         FTeg==
X-Forwarded-Encrypted: i=1; AL+hErHoQpjkzinySD1xsuMIEhIVvMen8AlGhtZdHluU8lKi+k/p9qVN4dINedP364b6pS66auV6DQwUhQ==@kvack.org
X-Gm-Message-State: AB4q+uF/NuFvIcO5rFmND0TFFQ0PkLeX8pF2kvjmF9VTpB08y7taoR4T
	IAEYxH9gCoV9LAO00tlS/j/c74qwWoi55KnYlROFcbvzaxnwRnlKDOjr
X-Gm-Gg: AZFdTZdrj1TUECheJ9tU7mBiY3lUg2DTuurshXIAuNXaMmZmNtdG7//gUyPXs5qwT19
	0sl0yEiB/wbDewr36Z2No663BGogGYg4YCgqKEQI8JqBZFjR/TXbzvpTb7LoKG/RVyeErdMpU58
	dgWTO264y16a6dFCeLaau2t1lCdpSAel8v4Z1WkPzQLB+ofoSaIYKkihqFP8JZELlosPf1zv3YI
	Zo2pVcBWm1lUV/Wj+M08FvJPxj+HYYEvCE9nog+m+EMzpxVPPpY6YV3/NuGzrgeq4Hqaf61ElbL
	kFAzjvc+K/w6Spgf6tHKaAh34y20cgfpCzpQNP67rSgCeqN7F2uO9lj0b373M4uL5qCE/dlLGDY
	zMRneZcPzxXPQnJjnsHaW8jCXRzWj/hBPblypuq/d239tnhovicOdtszb/7nYfcAP42FivqaAbu
	iyBZUnGLrPC1DUsSWR0vBqGGKGeQ6WgEIVmMNQRKAsGf8nw2FGO4Rqc8hhWuff4lG1wwrsCYoAU
	2h0d+z4zHdZpUKIbj78gqkRFu46CbA7k+NMo1ODnQ8XLVhkfglnb0fDEzH1SDn90CtQWNsVfV1W
	vHIXDVMZKzjwSI9C69dziWOnctcHAkkuwypPu8bmEYfSnaInyG6pQ6XNoJTCZ8BI
X-Received: by 2002:a17:90b:384e:b0:3ae:a531:4e73 with SMTP id 98e67ed59e1d1-3b5e054f0c4mr11985361a91.7.1796698255541;
        Mon, 07 Dec 2026 18:50:55 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:53 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	robh@kernel.org,
	baoquan.he@linux.dev,
	rppt@kernel.org,
	m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	chenhuacai@kernel.org,
	kernel@xen0n.name,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	saravanak@kernel.org,
	akpm@linux-foundation.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	ruirui.yang@linux.dev,
	robin.murphy@arm.com,
	ruanjinjie@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	iommu@lists.linux.dev
Subject: [PATCH v11 5/8] memblock: introduce MEMBLOCK_NODUMP flag
Date: Tue,  8 Dec 2026 10:49:29 +0800
Message-ID: <20261208024932.2843062-6-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: B6FA3140002
X-Rspam-User:
X-Stat-Signature: 3cqsta8zbqibaj78xec3utuofd3zkuee
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796698257-326430
X-HE-Meta: U2FsdGVkX19698imwHH00ddorxiIfve3OvaskdOrKGu7v6NjdoRWu4c1lkd9KkVJTvlwXlY4iC5WT4+Mzgyp9aLJaQWOqa7mCk4c0P+AkSTOWOaljGiC8bfAOdLzwnnNSs/pwCBYSpuY0OtoD3Dpzpozy9xa+OjyYPd45qy+BUL8QbwqwBrGPCmLOnBAm2JzrV7/hJCmtoO8QVoijP3FqifXtK1n27/5tTFFBxiraMOwHui1g4uw1TDJ54hGvxrv6uJy8RqRyVPZ9H54mifUxqlxOaClG00fpPd8iWzYEYg8hyhbDYVtMNGQkTHTdyKrV9xPM8XrJ/DH+MpkaukK0frSalzmlV507SiKWsRf84m/WttkyJp6Q7NIAuzavWLwV2L/eIEz8gb+mdOsc9Jc/pu8q+UCxl1bUM0mBdgRUspnpi0Sr07zJyOIXg5PXMRrBW5Mh/hIKEB3cjpxn6wv4EFljTuZTUH7Es2GafNe+6N19jEc2i0aR0eS41II342HawCBwxZDRooEXAEDFfPYFSnuV+lhsyFHf/VynkTSIzWaweBELeSPbitD4XPTdccdKtVt+mxqTZkn6EAS9b8Hy0Ju4BLT2IpmPw6e4JICwBd1TEWq0xJX/tnrbfrl3RIkigH3DNL2b/CsaM9HiFGPQbG8J1x2e1hS5Bc00JmJVhfQZhltG7C7efak+BsZKQ2Mvde6LSnIXAaBJxCcEsy3OUYBqGE0fjCEZmp2t9ZUAbRCBPK+sRrciR/36COS/8dAIpt/rdIHx/KpdSFrao1fukkPbQHaGfjbbL2BAQG+WQYm08V9EJdkBUcz97zOyAgip8sm9iWGP2Wb93gyl/vmAHID8/6vNvCo4fWQlTA1jWoIZvRJbN91E3Eur1UQb5yAaMtGkD7/bx9R2ENfxmZ0nvjQ2GUQ5f4djQAHtoTdSIP8fMSU+N9hlUVEQxkmZUX0xL3rOyYKSBCTIDNisSD
 7MVAo8KA
 ykKlZAZhX6+cOzVQDlc42Rxjzd2aP9g1aBiP5B9eFsb17ghsLpyV5xDGTvpCIIYkp7PsdUfdUrSgVVQT948OFgDaXbRGLRDiu5xfShz4JdxJPEs7rReL+G8PveY72Zt4q5tX25PtjFy66BRNsUg/X2gQiiloEiIDOlNoL/arT7cUqpCw7Ra/uEU1Ric942fZG+ZSau7QrrTmKXnOCnDxpuyHY6TaOfHNNgS/bS4c+asK50Hp5mj3S6l5o/fu5M6eauV+Lv2P3Ol5/KTjL9Dt7qwfjuVbph6mAc2xMqH+8U6j9AJqZOE1PwtmLsCGo6A3p679XWeAaYntbjyzWTASQKmuhvrHXJUp3N7eaG0oO3991tmxsLrGmsCU9NIO3eCeOEEdA+JXT74YEi4ClWawJbO3aB7w+M2RaRnfTXBoezVhXxm0WvflJskyv6u2rLiiRI1IRW7LEjnD02qcUNadZTa91XV2PRokis+cRI+UpwzrbE4RDxA+cLdz6Y4b89TWGb3Ki0xCXL1AEOOYbl5fMTzYZf/41kja6d0h33J7GAGGRkTjdgKT38HPagdrF7Bziql7+A4J/JCSZfH7oSAZx9Y1sIttqiPNpCjGNhdSuL1ZGZlzoigEyKKNGPqBpdjyQG3ht9mEvgVqT57s1zmeTmdM4JVWHwprPArEvSJQvzIw1k3qptJaaJm5If9QIJReV6xFkMGt7XlmLBbZlVF5UCATp9komjJqP9ygqjSDA6+9wLV9+s+20B1lzRJDrhVHnpwVuuXgb/F9gS+IuRqLv+FmpXohzXhzdspkI19V2pvHHPHFdS5R4e72XP9Cgxcqi6uXuVpTCbjTtonpYgSGy6kc4Lq1jvgH3Vf4bFXoxLA/ccyx9ik9vfr0yMLxr6l065v5LfhzDeiBlKgI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wandun Chen <chenwandun@lixiang.com>

Add MEMBLOCK_NODUMP to mark regions that should be excluded from
kdump vmcores.

The flag is meant for reserved memory that carries no data useful for
crash analysis. Reusable reserved regions such as CMA may hold useful
data, so these regions must not be marked MEMBLOCK_NODUMP. Subsequent
patches wire this up for /reserved-memory entries.

Suggested-by: Rob Herring <robh@kernel.org>
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 include/linux/memblock.h |  9 +++++++++
 mm/memblock.c            | 16 ++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/include/linux/memblock.h b/include/linux/memblock.h
index 40e6e0aa2f8d..67dbcfda6f49 100644
--- a/include/linux/memblock.h
+++ b/include/linux/memblock.h
@@ -52,6 +52,8 @@ extern unsigned long long max_possible_pfn;
  * know is good to use. It is the only memory that allocations may happen from
  * in this phase.
  * @MEMBLOCK_RSRV_HUGETLB: memory is reserved for hugetlb pages
+ * @MEMBLOCK_NODUMP: exclude from kdump vmcore. It carries no data useful
+ * for crash analysis (e.g. firmware carveouts).
  */
 enum memblock_flags {
 	MEMBLOCK_NONE		= 0x0,	/* No special request */
@@ -63,6 +65,7 @@ enum memblock_flags {
 	MEMBLOCK_RSRV_KERN	= 0x20,	/* memory reserved for kernel use */
 	MEMBLOCK_KHO_NOPRSRV	= 0x40,	/* memory with no KHO preservations */
 	MEMBLOCK_RSRV_HUGETLB	= 0x80, /* memory reserved for hugetlb pages */
+	MEMBLOCK_NODUMP		= 0x100,/* exclude from kdump vmcore */
 };
 
 /**
@@ -160,6 +163,7 @@ int memblock_reserved_mark_noinit(phys_addr_t base, phys_addr_t size);
 int memblock_reserved_mark_kern(phys_addr_t base, phys_addr_t size);
 int memblock_mark_kho_noprsrv(phys_addr_t base, phys_addr_t size);
 int memblock_clear_kho_noprsrv(phys_addr_t base, phys_addr_t size);
+int memblock_mark_nodump(phys_addr_t base, phys_addr_t size);
 
 void memblock_free(void *ptr, size_t size);
 
@@ -305,6 +309,11 @@ static inline bool memblock_is_kho_noprsrv(struct memblock_region *m)
 	return m->flags & MEMBLOCK_KHO_NOPRSRV;
 }
 
+static inline bool memblock_is_nodump(struct memblock_region *m)
+{
+	return m->flags & MEMBLOCK_NODUMP;
+}
+
 int memblock_search_pfn_nid(unsigned long pfn, unsigned long *start_pfn,
 			    unsigned long  *end_pfn);
 void __next_mem_pfn_range(int *idx, int nid, unsigned long *out_start_pfn,
diff --git a/mm/memblock.c b/mm/memblock.c
index 0f466fcfc719..e3ee7f60ec97 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -1221,6 +1221,21 @@ __init int memblock_clear_kho_noprsrv(phys_addr_t base, phys_addr_t size)
 				    MEMBLOCK_KHO_NOPRSRV);
 }
 
+/**
+ * memblock_mark_nodump - Mark a memory region with flag MEMBLOCK_NODUMP.
+ * @base: the base phys addr of the region
+ * @size: the size of the region
+ *
+ * Mark the region as not to be included in crash dumps.
+ *
+ * Return: 0 on success, -errno on failure.
+ */
+int __init_memblock memblock_mark_nodump(phys_addr_t base, phys_addr_t size)
+{
+	return memblock_setclr_flag(&memblock.memory, base, size, 1,
+				    MEMBLOCK_NODUMP);
+}
+
 static bool should_skip_region(struct memblock_type *type,
 			       struct memblock_region *m,
 			       int nid, int flags)
@@ -2864,6 +2879,7 @@ static const char * const flagname[] = {
 	[ilog2(MEMBLOCK_RSRV_KERN)] = "RSV_KERN",
 	[ilog2(MEMBLOCK_KHO_NOPRSRV)] = "KHO_NOPRSRV",
 	[ilog2(MEMBLOCK_RSRV_HUGETLB)] = "RSV_HUGETLB",
+	[ilog2(MEMBLOCK_NODUMP)] = "NODUMP",
 };
 
 static int memblock_debug_show(struct seq_file *m, void *private)
-- 
2.43.0


