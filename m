Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D368E606A69E
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SowGa+/t
Received: by kanga.kvack.org (Postfix)
	id DD8276B05B9; Mon,  7 Dec 2026 21:50:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D88FC6B05C1; Mon,  7 Dec 2026 21:50:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C78FF6B05C2; Mon,  7 Dec 2026 21:50:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9D0076B05B9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:50:06 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 2458D1C4616
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:50:06 +0000 (UTC)
X-FDA: 85519286412.11.7D1C718
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	by imf20.hostedemail.com (Postfix) with ESMTP id 557D81C0008
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:50:04 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="SowGa+/t";
	spf=pass (imf20.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.133 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796698204;
	b=pb5+pmcBgGqLiXE/ABQyc70q1XbF3WYIhaW0YSIPOWZsl3eIO/H1jdjaTAHTkQbOhRKCer
	IdBh+YpntzhXxZQXnn84n6SVw+3rRzYMPfaOknp2AGrMFbZeA7LZbHrjHxXreZpN5KjBm4
	7vjPwI0S44MpPQdk6hppx9V/QqnBTos=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796698204;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9RO6ulZccdCD4qI7hpPsuYaXnXTrKMewdjnu0JHqK4g=;
	b=PO/dECky9pWa/xdq1dNZzAR9da4zXItJIZyhFX6f7hb0EF+sBXtZ3x8dv+aGq6yyIqqWAh
	80HT//ffKL5Y3pvHKfbMF/0TtdIepLQ0ckiJpdsKJpeAqCaTFZNyEd1jflCN/MV6amBQkt
	qf0yivY3BEMK/k8tAbx1dYryuTbkLSY=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="SowGa+/t";
	spf=pass (imf20.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.133 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f5.google.com with SMTP id 98e67ed59e1d1-3b41c8d9767so1843363a91.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 18:50:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698203; x=1797303003; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9RO6ulZccdCD4qI7hpPsuYaXnXTrKMewdjnu0JHqK4g=;
        b=SowGa+/tWlUky7hs+1lWg2ao1trI2fj0lTdZal9brZoXinEsje0lwzopa9CKGNsWfC
         GGr8hJa3pGh6Kim1pABL8tSbwzdHmZff+Jl/o60Y3ZeiUxdbOAlFDkzVW7rCYiEVNStp
         KL8vfpGBOgjbUR+7nrOdlMwff8cX3eKqrZAYWnP2wEVvrF03FCjd+VbGsuhy0ETY94TE
         J/x5jpR663skDJTsP4P6HRDkPbSBqEdJ3RuG39MQvZ1zQeELE5Td9Fl4iITe26Op/f7P
         qnIOCRi3SlFpaSk3g3kfJP3xgJb8dxN04DT5JtVJg8XLrZSPq92xv+IH4BkObSOWsI70
         nN+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698203; x=1797303003;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9RO6ulZccdCD4qI7hpPsuYaXnXTrKMewdjnu0JHqK4g=;
        b=AdarDsfReh9lSF2vZpeoOpwU/FYdvtwnCwV//uB8H3pUPD/TPQ99dM9kQ09wPI+R9f
         1b26DLnn00/PnI7ny71ycCon/mRVsYYWWey1c2iaVACSus9vBQXHC7+F4VJ+WFyiFeLc
         sUAh+R1TVIGbStOZavZZFc7pHBCVXQicXDlc06vA5CCyZFfClmIRIwRFJ5JqTelTP3Ca
         J4K7o/+iCNTdPmKfYS7n5vKeqyI5lQqCA0nJ4LKE1UpHMOlSrENK6kTz0/rQoU6vfLgJ
         a0W8SZInGPpbf30VuWd93/kyXlVGyct/FKcOryt6ZOm4y7HzdXM6zUZFoTfvPmYn9ZD2
         XHlg==
X-Forwarded-Encrypted: i=1; AL+hErHkuQWoJbUjt37DFo4YThz+24TeaVcmi1QKDMsBvTV7l91KNuePArhj4hiWgS2W7EZtAtyLMc0Iig==@kvack.org
X-Gm-Message-State: AB4q+uE/Cojku9kraz1hEMwLnOTyRZRhiQX5mf4FVPQj8LJfgvd4OEL6
	KwcjnkeEGWN6jCyKVv0dZryV9+0TBJG2IJ/pvCINBMDL8BGzy75lv1lp
X-Gm-Gg: AZFdTZfPzobj0QKAAjRX6vSYXjMWBXykVDV4hH04Q7QWykDxnbAOyfCTtK5iNNdclMW
	hzNCZCdHTn2aYwebHiaLN728nsW68bxTCxCQ83fsnn3KV5nkPVxhRiWjDKENC29owTM9WzoyvXU
	fOK9KiGR2ER5jpVEOE/9CwV1yritkaVDABTcwGLn/OjnU09xLUccnC5sgA/9zb/YFUdVsfW2XV4
	IsVjbSL6/akralyHMapYCAcwFNSDUooKrQ7WDpgzLt9o5ibGHLXhadYdB4EfZNZgg/tFCkKqdCE
	v3XWjAX9wYfUWNG284SOa9F5sj7za3OQmOZ2RiqmfiNcMSpohpMLCTRqO1j1zWD5dV6eXrTt4Dz
	KOkyZWAlHrO50foIC8sZCNlZgZGqHiiZdX1ORDHX7DY9bqpPxYnIY9jTGVYZij0Rogu/TDZZU61
	5iz5zxRD/0EK3m3DewVc5O30j3v3DC08SdW64lSe9N+lRixeFKMJuPWwW7O4u04vNQuTNTq6TNC
	VjzLGFeYVRXLDe8F1yTtfYutLJKuCBMcsYbz13+JxaXpz0sTEZEXeyoGWi1lTZ540+w+N7Gjxyu
	Yw3KgEDeFkFdkVG1jcjxVIJSY5UsUQCVCwhziW4RyA==
X-Received: by 2002:a17:90b:56c6:b0:3ad:6090:a190 with SMTP id 98e67ed59e1d1-3b5e0694527mr11928192a91.41.1796698203227;
        Mon, 07 Dec 2026 18:50:03 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.49.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:02 -0800 (PST)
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
Subject: [PATCH v11 1/8] riscv: build crash_mem ranges from memblock instead of resource tree
Date: Tue,  8 Dec 2026 10:49:25 +0800
Message-ID: <20261208024932.2843062-2-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 557D81C0008
X-Rspam-User:
X-Stat-Signature: w84hs1kihx9xktf3z65x6hpnfuq91ahn
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796698204-968338
X-HE-Meta: U2FsdGVkX19puKmIpar/yQWnHEm3Ni+9xak6fDDJhdvuGQzlozZrBPtbiBrXD134+X/Uo9z77cwsa3EZNO1zI3E+mi4Khvl0tfbJBNBYFb46yLj3CdhzzoPSJQ+vESGs+UQTx1sAD5xzdclOsSNlpm33SgCCj/ZucgGZ8FR3QdghYAfefG/JZv38cakWncoOkdMHFf/lJF0dNONvilZ2jQeUsQoUu4a7HPCbfEs1BZyVzxDtahILussKN8AJHoWyS2C3v6hgiGZrf3+wnDc4tD1Tkcpc67QYgkEF8yzq86aOOQPO7xCYjzPn0m5l8bzYAwhOEDbV4q3vdWP1h+fEYtreEliHdjgdHPb4lufsAZ0ykacGiPa7TFw1FbSXU1mpY0oEuTZld3DsWO+cnRKgBQszE4IaneZfhEz32da9GDIq4zj7n0cxtK+1cbgJtS/1JZZeto7yZwqLNXFHBXZxJ91zzupSUO+u6qEDQls11ku+Fdvz7U3Knq3nuzk2HT8xUIw1Rk2kfg9X0qZUYAmKXjUUlsJ0PtrpQBpbb+yG0uO2PD6TJZ4yrOf9Wy2upnV6k+aunTl2ey/NVRq8/qVpRPOx98QcpKrKs2zEzu4qZ/+f8jVY4bvatcHxOO1HoXHD3mv1jbTBMQryBTRkpQTJ924ZFJeU2jnuiNZOxONbECYAu8Opm+WxoTfuUqpkklTWJBu9qKazwtXU7pPZj8gHmgPlLCLMtLciE1lF2yY/QVtFhLV/3nTmlUC6UUJYnQkc7rzegrznnu2+2uNvRoXfgeAu1kyuoFRtvENwvYxhrnO6kou1xP3YbhCfj0lBAJnyJqpbeZNfB9R/AeSvjp+wlI9N+8aAw6v9fkHpTHsShoxZMNr1l+ljv305xSs6O1iFVMerk8SebTLZrOuo50tkxUeUZ5s5rJ2gFJaiQ12l8QglO9ZJvtkVHgWyQn/cqw1b38n9Lnf/hHslzSnrQqZ
 S15ctS6A
 h8+0FW4zGXpeTtFYjtUmaR5Rp6cq696jY6sqJgaDB84RmmVXz656PDSqZZSoQreC97eHI3AtQroIMZ6da+l9Sw1bctmotPp7oQfH3ez0O98QZN9DsN5Y0GltJmh4KZSJ3tKxJhXMEtizZ43oeFVBa4VdxQRLjy3t+FHC8RieWTM9/fHaWJdxjZ0U3ZlkVOpeBG9a4BpKnx3G7QeIEBpZhrVNZYpCfBRnjZBb/qrKm5GjBiILBggJ7fRpJ587wKMHVrU4dye9oeH8vefnwjcHP2v7Wdt/FI/ZIlKKv6dGdv7TwU5iTezXZn896PL40vLbd/2b0UUiz1DW3YFEnpcpui/4rW4NgesG98pCcdYcNnZqxWEeI0hzEVx3dJYyn4L3HvPE7ZVt6rmwquEk4BxuX45mNHcDUs3Rm0fykpjfLMRYQJJvWliNkuM4/DHWSKLO1nXKKZbxbqS+qLSb/524bx5b02nnhQ/zVmCqB6PM02VSPizL44+M5t+KQfn1JYiikf2PB4wyC3anFnhbtRvMiL0UAgyAfstjv8cQwYVzxytvnBTn1Sk9iGyz1r/Z9+c4gQU1m7kq7i6RCVS2J8W+7xcHOWRXY0J6z6q2xJPQqOSbKE+JeICwkSGik2x8uMa3XNnuCqEinZvDCc65o/cWPyH5he1nHxq/MTBcNF9XYGArtJYik+/ehI+4JWIFfq6PIz7n7/4qCzGgYjTcpQ75lsHuwLbLOUyHGrtkuGTZrnF8+Trg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wandun Chen <chenwandun@lixiang.com>

Replace walk_system_ram_res() with for_each_mem_range(). A later patch
introduces MEMBLOCK_NODUMP in memblock, the reserved-memory regions
marked with MEMBLOCK_NODUMP can be excluded from the vmcore by walking
memblock.

for_each_mem_range() iterates memblock.memory, which is freed after
init unless ARCH_KEEP_MEMBLOCK is selected. riscv needs ARCH_KEEP_MEMBLOCK
to filter reserved memory from the vmcore, so extend its condition
(ACPI || KEXEC) with CRASH_DUMP. arm64 and loongarch already select
ARCH_KEEP_MEMBLOCK unconditionally.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 arch/riscv/Kconfig                     |  2 +-
 arch/riscv/kernel/machine_kexec_file.c | 31 ++++++++++----------------
 2 files changed, 13 insertions(+), 20 deletions(-)

diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index 5d1bab5ff331..bd4e18b48083 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -60,7 +60,7 @@ config RISCV
 	select ARCH_HAS_UBSAN
 	select ARCH_HAS_VDSO_ARCH_DATA
 	select ARCH_HAVE_NMI_SAFE_CMPXCHG
-	select ARCH_KEEP_MEMBLOCK if ACPI || KEXEC
+	select ARCH_KEEP_MEMBLOCK if ACPI || KEXEC || CRASH_DUMP
 	select ARCH_MHP_MEMMAP_ON_MEMORY_ENABLE	if 64BIT && MMU
 	select ARCH_OPTIONAL_KERNEL_RWX if ARCH_HAS_STRICT_KERNEL_RWX
 	select ARCH_OPTIONAL_KERNEL_RWX_DEFAULT
diff --git a/arch/riscv/kernel/machine_kexec_file.c b/arch/riscv/kernel/machine_kexec_file.c
index 26cd2a8bd0cd..dad7f02365d3 100644
--- a/arch/riscv/kernel/machine_kexec_file.c
+++ b/arch/riscv/kernel/machine_kexec_file.c
@@ -37,39 +37,32 @@ int arch_kimage_file_post_load_cleanup(struct kimage *image)
 }
 
 #ifdef CONFIG_CRASH_DUMP
-static int get_nr_ram_ranges_callback(struct resource *res, void *arg)
-{
-	unsigned int *nr_ranges = arg;
-
-	(*nr_ranges)++;
-	return 0;
-}
-
 unsigned int arch_get_system_nr_ranges(void)
 {
 	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* For exclusion of crashkernel region */
+	phys_addr_t start, end;
+	u64 i;
 
-	walk_system_ram_res(0, -1, &nr_ranges, get_nr_ram_ranges_callback);
+	for_each_mem_range(i, &start, &end)
+		nr_ranges++;
 
 	return nr_ranges;
 }
 
-static int prepare_elf64_ram_headers_callback(struct resource *res, void *arg)
+int arch_crash_populate_cmem(struct crash_mem *cmem)
 {
-	struct crash_mem *cmem = arg;
+	phys_addr_t start, end;
+	u64 i;
 
-	cmem->ranges[cmem->nr_ranges].start = res->start;
-	cmem->ranges[cmem->nr_ranges].end = res->end;
-	cmem->nr_ranges++;
+	for_each_mem_range(i, &start, &end) {
+		cmem->ranges[cmem->nr_ranges].start = start;
+		cmem->ranges[cmem->nr_ranges].end = end - 1;
+		cmem->nr_ranges++;
+	}
 
 	return 0;
 }
 
-int arch_crash_populate_cmem(struct crash_mem *cmem)
-{
-	return walk_system_ram_res(0, -1, cmem, prepare_elf64_ram_headers_callback);
-}
-
 static char *setup_kdump_cmdline(struct kimage *image, char *cmdline,
 				 unsigned long cmdline_len)
 {
-- 
2.43.0


