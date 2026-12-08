Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E177606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UN+DKr7Y
Received: by kanga.kvack.org (Postfix)
	id 771AD6B05C9; Mon,  7 Dec 2026 21:51:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 749766B05CA; Mon,  7 Dec 2026 21:51:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 639456B05CB; Mon,  7 Dec 2026 21:51:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2B4FA6B05C9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:51:25 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B75C080B3A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:51:23 +0000 (UTC)
X-FDA: 85519289646.04.3236E0E
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	by imf01.hostedemail.com (Postfix) with ESMTP id E765C40003
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:51:21 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UN+DKr7Y;
	spf=pass (imf01.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.139 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796698282;
	b=cqcHe8PPXCXRKsnYnXWkDqjwnBILWdzvSUicIoCsUvcorxkRYYWiI0VFXviOBWBANBO5Q5
	IGTbhOyJN+uqt5qzT4dQDBO6nQtTvwV6jL6kP/lgkY4GDm9UqI+u5eo+AqFQ+xxu1EiG6y
	ar90r4augktkRnqtEuJ9vhmLin7v0nE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796698282;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=G26wF26zCoqBM5gUaCNlhgr8DimLGxhaHHCpf9JDX+I=;
	b=7swOSiswnd8S3iCOudiQ4KXHp6I7U14mJBYTXS8P/F2hdUBYyTQEDgl7/yXFUK2xGFSJ1X
	6PSasxkXW/RgUEvpjHfpgfhB7IVYmuc5ERe5v8fYxRovErRY4mek8noPGzGTXSwuQbQvB3
	csxFxpO6qyp2sQUF8+UfqpbMGJiKVTc=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UN+DKr7Y;
	spf=pass (imf01.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.139 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f11.google.com with SMTP id 98e67ed59e1d1-3b468d0dbf2so647619a91.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 18:51:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698281; x=1797303081; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G26wF26zCoqBM5gUaCNlhgr8DimLGxhaHHCpf9JDX+I=;
        b=UN+DKr7YfiBvNdNErBCZuXOOCwHT628Lqr5e8S1Grgmi+itgFbcPuwCTbQcYRadlYa
         jYEofa4N52F7uOrayJjo4FAKSJo8P5dKN3DAlOLIpLhVzJ6xMxnq5hbbRPgSaIOfN12N
         6tRZa+tkQigxOA1fZOgOQgwiaa0so7QuAe8O1CheOLBLx6qLKS+YF7jDvygldvK6iFUT
         2+6QWqc9Z2VYLujBhtzYX2RFZNujJAgQuSbyiEamlIkkG3JwODdMsxTLBWFpb+80d/ys
         maxBpXK3hgN/Tk3HnGRIblXWVN7io8FWPw1f3cxsOQc+PnV5okcFcurRKD8vdW7bvfoB
         2tgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698281; x=1797303081;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G26wF26zCoqBM5gUaCNlhgr8DimLGxhaHHCpf9JDX+I=;
        b=Et8p/qtRwOpf1zcmKzHItShbjBaj6YYcgSBldnK0qwixNDOS9NekDQDPpbXwAiqhBX
         7DXa/unodBmPISplgFdlJT4ChEh7ipNlpP5JcZPM2kU86AToW6mhowfY5mldSXL5xV/Z
         nF/IRxfuaP3l3c0ZwFoQUwoo5StOXqwMwB4SQg28Cv8HSqWHnPMHfrw7TIDhCiNCIonE
         g6w8G1oIxkrXkwgwLjW9ybqiGThxtcfMoeKhLP9EDR25LE66k8uR2sgyT5GKotTKJVbg
         FFiD4yHGkXyXOnr3ZLkeKFDzJ5EUiDLFBKKwZEFd7Ay5nEhf8c8SSFUiCB/1dXR+of5V
         dWqA==
X-Forwarded-Encrypted: i=1; AL+hErGLLgi2rNQm3ujqU3BGbMIQMI28pdzeg5mwyXzWVA49zdOPyVaHbVTp1eyrYRbeNllcwOguImFXGQ==@kvack.org
X-Gm-Message-State: AB4q+uGvvTrVwMGK3CxQr+xxN1PXCnD0CDbFK3fuM6rnVabM1IclqRMQ
	bDqiq+oEec5urQ87ZsieHljGiH4FUgZnYhHxefSHbFCJpx47naaq+Hrt
X-Gm-Gg: AZFdTZc4nO4j5D2xgN9rHNzHPTLrSUFZrxF3IngUWCh561y7ZBz65MhmnR+T6Z5tKt+
	ToHrxyViGYyo7X2BhOUg5c7idvLO7LPAgHiDcjMODawqkCGCl1YpTJblTqdYtpfvYCzxHLO91M+
	QKu7br2+vy2ZJsDbuByOHox/U4q/SBt3g7tMSZ5edqFFmtkunvFOnPRiqEQr1pEbKvo+Bf18nUy
	whPxy2m+VImaXvSdwFQ2e0/BidOr18sdiJceKAy7wak8Wl6e5cbyn6+KDJ1WoIL2GvCdjb/D+On
	8LSBlomAt3NjG8S5E4j6mugF7QfWsY+UuupflfSZeTfMaddc6UCVhsWrfmg/h2uPnYimTfhHsfG
	rERpETpSpKFIc47OvQx4urg2qyc6/YxcSoplZWYVZwkrP8Ulpoor+xbeZOE2R3PUthMzfvgvuc8
	eRlh5GBy6uJ3T7o1WsGVy8CGuBhzo9fKdWRCqBXNDejxuJtfyQj/gAajAqv2ZJ321VCCpRyqmM9
	Uvup0+lRT2MW4O+G8Ns5pld49OtQDbt8O1HauS0/qBCMODzZFtXlvnvOj6fLL4J4Q4vID/HMarU
	MmVg2O/i48ho1/GNo6i/kYo4QTy4NefefO+7+UL3HA==
X-Received: by 2002:a17:90b:578e:b0:3a0:516d:9f88 with SMTP id 98e67ed59e1d1-3b5e064cb37mr10708366a91.26.1796698280785;
        Mon, 07 Dec 2026 18:51:20 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.51.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:51:20 -0800 (PST)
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
Subject: [PATCH v11 7/8] of: reserved_mem: mark /reserved-memory entries with MEMBLOCK_NODUMP
Date: Tue,  8 Dec 2026 10:49:31 +0800
Message-ID: <20261208024932.2843062-8-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: E765C40003
X-Stat-Signature: 7ib3faxt4mb7zywb7gz4g5kg86h9aw4f
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796698281-906727
X-HE-Meta: U2FsdGVkX1//kCHg7gGJWeHkTx71jtkKo4toJNjD1VSTy0X8w7oVms01K/eGAOiVEDqAiOg4bJeZF/xb8s1RU28PbTC9PraKepKeKt9dUlYWEdwntDw78hbLIbXJrE7OUrJR8/N8b90WeyxfXcJ5Onwn2BFCTy4b9o7g0qDjDeVeeXirNvdFYZqcHe3j9sjdPb66MWVciBtTchgju0znCCQNuoc6EoSG/+bTOR1Swq9O+fz7gWcKY+d/jVWhtxLSjdGdykMj1yg0bivWptbUzjo4tGkmjaPgF3C73e3k4lFr4ipkHr5m6I7q+oKd6/adVAJn42AdwLQDssA6On0IliM1TOy1MmpTwLvkzw5pOcaMcleCPjr5Xcyvxt4FG63gn8DCT3dyBmigTJU3ne1Ty0FUSrsjM0QZKiPkNez5jjYpxGoSssO06jbmZFP7ILEzN53HaawgnIsWTV06SEZBlDSz3acBZ3kUAer3wgxbLa9GaCzKVV5LbQ6GE3sMnCl1SMjznpaGwo4r89T0AUZqHfGsTaVNQg1JIDBZfd6z5H/MNUMzsurBfLvWCV4X4C0XNIOmAjF6nLfEtq2ynRays+kAeoxwLPjAaZ7cg7vYq410YfhVNO5JHcD+2hvpoQAeCyGekyI5u/VmQt1yJfW2e2ixdTPXlRvtxScLThcMIM5WW9OXe/DsuT0FS142+ovy/LPyDuu0tIKlX5hHRlyn6SElerC3wT21LaRlAgxurvcfdhluOMfhTZt9ZTvucGzXerutIXv2WjkVsEZF9BenfGEiy7kjwJtVs+TT4ghva5w9pAf2ermSliKjY03lQutlDBFghnp0RCBOW3pwrWwNtZYVK3tbhQ5uYrpjkfRF2+lQxBzqEprwoJL/1K7Jq4N2xpWFC2GwkUwQCzHkbX0cIrUecUMnt76KVa9CR9rRhhKO+Mg1Ug2HNlXj5ASYZlZGepLhSWDgjWPEHpUAq32
 XnHkWp47
 4m8eSJN1fA6natzswXXK9WSiaxXIG6jdyRrAr+p38aqm5tTGsp/i3aILVLbxNYOpdBjWK6GS+7Ut9SQPotDWWCCtdQBUnsnrZ16jPdI3KQwrKPqCemtH5u+pddoazbiQsop69lIDPw0YS9LR84rfGDPvn6CcFuRv0kx1UHvtHG1JwTFVR4AHXgRon6qga46RYwBZouMqCwZyirXJ3FXOPjbXG4bRh8rsUbpjYjwii6WUCi7CGU2YiIFuMRY+l82qa9ZuIJVtcHhpFlJv+iNvkKgusbk/balmYQfaszQxrHOO20xSqGDszEKrLdJ+nN75AYd8cOs4IBE7r4L0bXSa2REWxqm7EtDnLdZyrD7Jjnh5LUeRPa6sGfDdNbCDb5NkXChwxOXxT470teVsY7vi/jwGnFX+62C3YpmflYjUR4hNCVfaAD+8oAlUz7mUuwQUxUBFLSWFiqIDuEA76Y4T1HL1eR0IuxlMZxAMnVyBkjswxg1AdfRPPm26oT7XleGYprGU+ihn5yM3gIQw2Kr2AU22SycZ3VSJYUlYCZ+gUbj+F6FuUlWIO5nMgmf1cBwqw1M1xupcdAfGdTD3R6iU7u8km1dATke927+Lke4DTtPvLHPYHFADsH0Z+an981IaRiulgjeLlTlnd+nwFRZatGXhC4G2W0Yv1jafJWSwoEQ47i8gAq+WJSe9YAgsFGWBfoAHAO0EaGbRaPMBvCpTGvRguWsMGGJV+J9b4vB1EPOhkWDjJ4sZdI+orpoOZ5PxTENTS2VSRbvxgjV55ygyStjJT8147+1n5NXr5g42oN4LF8w8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wandun Chen <chenwandun@lixiang.com>

Mark non-dumpable reserved-memory regions with MEMBLOCK_NODUMP so
kdump can omit them from the vmcore.

The marking is guarded by CONFIG_CRASH_DUMP and either CONFIG_KEXEC_FILE
or CONFIG_CRASH_HOTPLUG, so kernels that do not build or update crash
ELF headers do not pay the cost of splitting memblock.memory entries
at NODUMP boundaries.

Mark the regions from an early initcall, after iomem resource
registration, KASAN initialization, and arm64 pKVM setup have
completed. This addresses the boot-time issues reported in [1].

The main reason to use early_initcall() instead of any other initcalls
is that some drivers' initcalls (e.g. virtio_mem's) can trigger updates
to memblock.memory that may race with fdt_mark_reserve_mem_nodump(),
which does not take a lock. Therefore, run fdt_mark_reserve_mem_nodump()
as early as possible in the initcall sequence.

Link: https://sashiko.dev/#/message/sashiko-outbox-238578%40kernel.org [1]
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
---
 drivers/of/of_reserved_mem.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/of/of_reserved_mem.c b/drivers/of/of_reserved_mem.c
index a5cd8c2fffc3..4c1ae270814e 100644
--- a/drivers/of/of_reserved_mem.c
+++ b/drivers/of/of_reserved_mem.c
@@ -610,6 +610,35 @@ static void __init fdt_init_reserved_mem_node(unsigned long node, const char *un
 	reserved_mem_count++;
 }
 
+static int __init fdt_mark_reserve_mem_nodump(void)
+{
+	struct reserved_mem *rmem;
+	int i;
+
+	if (!IS_ENABLED(CONFIG_CRASH_DUMP))
+		return 0;
+
+	if (!IS_ENABLED(CONFIG_KEXEC_FILE) && !IS_ENABLED(CONFIG_CRASH_HOTPLUG))
+		return 0;
+
+	if (reserved_mem_reserve_failed)
+		return 0;
+
+	for (i = 0; i < reserved_mem_count; i++) {
+		rmem = &reserved_mem[i];
+		if (!rmem->size || rmem->dumpable)
+			continue;
+
+		if (PFN_UP(rmem->base) >= PFN_DOWN(rmem->base + rmem->size))
+			continue;
+
+		memblock_mark_nodump(rmem->base, rmem->size);
+	}
+
+	return 0;
+}
+early_initcall(fdt_mark_reserve_mem_nodump);
+
 struct rmem_assigned_device {
 	struct device *dev;
 	struct reserved_mem *rmem;
-- 
2.43.0


