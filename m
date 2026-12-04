Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AFD2E606A330
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 15:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Letjtm3b
Received: by kanga.kvack.org (Postfix)
	id 66CFB6B05C3; Fri,  4 Dec 2026 10:29:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 645026B05C4; Fri,  4 Dec 2026 10:29:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 55A426B05C5; Fri,  4 Dec 2026 10:29:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2F9FC6B05C3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:29:35 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C5FE0140446
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:29:34 +0000 (UTC)
X-FDA: 85506685068.16.488412F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 9D2E0180010
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:29:32 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Letjtm3b;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of devnull+ayubjon.amazon.de@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ayubjon.amazon.de@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796398172;
	b=n0iqmY7z1mhmAAdVFMfR3T4DhMLVcGyD1pwnQtws+mHqJICOkCuUXeg61cslUgg1gKCKFX
	KthAqUs9tYPQJ3SII4eJzRor71Xs6HaH9l4bxiCE1m0nE4/yJj5k5JZOICJw9+8frYA5dL
	+XPVMVS3VYdoma3BtkvRroQSmfmbCTg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796398172;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KGNp3NIX0lWvnZk/n/3WDzB17xyESDKNVn1CIWRz3z8=;
	b=S1Z0R06QDCxnixIeWMDhoAJhXM9dqMyuoDhpWE+awPEYlayikca0Ghvl1sfMe1l44wXRK0
	cy2eD8JRB96t47iQgSRzqfWrayzlicxVVFCzMDz1TESjkVVUwKGYn9U9z0MKc38pB+4+rf
	q/YiJ/wpR3JZytzfMu7YLLuXvhWqLHI=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Letjtm3b;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of devnull+ayubjon.amazon.de@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ayubjon.amazon.de@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3B9E16292F;
	Fri,  4 Dec 2026 15:29:32 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796398172;
	b=2uMg9OdOCI+h0FeLcf1yDsbtKK0huTuFJk/QK3xxThJnVCpMFNj4wk+JfpA+Z/4fgThe
	 YziW0PsJRp/BGZa74jVHghI58VRRqsOgt6FtfRXUDT6v/JnzGp5i5MFjj4sxvYGTJ0MyT
	 ZST3MnJSo9ndYe3nKevxMBsm4kMm1farTSGRHQPSD+GFwEhb/YAv6D02Gz6yU9uk+dP/q
	 b4sOqFs35nf9sMpVLtE33E7N71d6T22vG55NCawBbizaStb0uLXpT5FpChfAse2rRZdfe
	 yfvK/vIFwljmm8FqVzPvwljKL7MLV8+P4caRtgljMizeuWsj0gOfWdvAsyyfgYnkODw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796398172;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KGNp3NIX0lWvnZk/n/3WDzB17xyESDKNVn1CIWRz3z8=;
	b=cdBKtPl5/odjMKeffgqZ7vssi+bvPhA2dJZTGsdKDSaqhGVmz+Me8Nu8WX7Y6mP1MFf/
	 DY6MIThHT0xFvhGspLOZ3q7UezJ2yaBLlsAmqdyK4BK5jHDin4oRI96/D/K97F2BOAC6k
	 eig/0tPZnKu/g/uusvPaZPJ0iBkag9sEHO17bbdEciMl5BbQ+2eAqwlXu1KrRU3aNBg+6
	 GwnNcOmw87HJHKbFqsBsJvHm58RVfuO2B3SKdGrXuF2NU+SStHVswumMFmv/FMplaAPdo
	 Nc4rL3runjTnfAXfAn8FTVgIk6v5ZAaNsY3+amFAPGXNBl3qHVYnQTJF+HYzvA4UwXA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 565AA1F0093B;
	Fri,  4 Dec 2026 15:29:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398172;
	bh=KGNp3NIX0lWvnZk/n/3WDzB17xyESDKNVn1CIWRz3z8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Letjtm3boLGjBCE+LBual65W15a/I0aqN4fT6X3Rw9hglsnB/3iNkH/b33qAhrX+W
	 cjR7nvJ9JAvRuXTmvIDWdf2HBJLu6nCedeP7RL1Q2zgw9HLVf5qMZRMr4Vhj549lra
	 j8uDMwG6u4h0M+FEmYcvlU+vGvfXC2GMmqjWFjRSth+btVxvmLle4yiFlTuxmEzrQI
	 4CgLhd39r4kfBLo7vDa4KoVbYryd4ganMknxvrzvt1cENPKkGA51zNhDqfTKD1ivHT
	 Nixr7IlwjXRIXS0BKgSePp/6fZtlY276QT2ocDG9OITNv9hIybakozP1m1r218yNVr
	 GVJgGn27Zfe+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D6EE84DBA6;
	Fri,  4 Dec 2026 15:29:29 +0000 (UTC)
From: Ayubjon Qosimov via B4 Relay <devnull+ayubjon.amazon.de@kernel.org>
Date: Fri, 04 Dec 2026 15:29:32 +0000
Subject: [PATCH 4/5] riscv: use reserve_memblock_reserved_resources()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-b4-iomem-ev5-v1-4-ccf26a176cf6@amazon.de>
References: <20261204-b4-iomem-ev5-v1-0-ccf26a176cf6@amazon.de>
In-Reply-To: <20261204-b4-iomem-ev5-v1-0-ccf26a176cf6@amazon.de>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>, linux-mm@kvack.org, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, linux-arm-kernel@lists.infradead.org, 
 Paul Walmsley <pjw@kernel.org>, linux-riscv@lists.infradead.org, 
 Huacai Chen <chenhuacai@kernel.org>, loongarch@lists.linux.dev, 
 nh-open-source@amazon.com, linux-kernel@vger.kernel.org, 
 Ayubjon Qosimov <ayubjon@amazon.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796398168; l=1709;
 i=ayubjon@amazon.de; s=20261204; h=from:subject:message-id;
 bh=55aukWoODBQBeCpZx4vQTHN+qmB/SUlt7ISL7aP+6wU=;
 b=/K6gMTVW5mHm/KFQswJKK28eQnRKgw/e39lNZpHGRpuN/6+Zn7LrPt0sm1BeMy6BCOBjQm6Gx
 QJuDmwuRIDlAfVQ7FKU8ebBeiHAIGOMSA7vQQN8R17jKkbjqAznTkw6
X-Developer-Key: i=ayubjon@amazon.de; a=ed25519;
 pk=KnzbUPrer2U+2wk5baVXtcZeIH2YKoyiwWDGMJt0X8Q=
X-Endpoint-Received: by B4 Relay for ayubjon@amazon.de/20261204 with
 auth_id=1744
X-Original-From: Ayubjon Qosimov <ayubjon@amazon.de>
Reply-To: ayubjon@amazon.de
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: eyecy4t39x81kxadeqh4kzzspbmxtr8k
X-Rspamd-Queue-Id: 9D2E0180010
X-HE-Tag: 1796398172-335622
X-HE-Meta: U2FsdGVkX18vE2kT1RtL1OhdL5PqtBkWaK6LlM1mHNatJp2bf0c1VUX+eng/wXCUzVce/Yx7xhNT+cT1PvWhvjlojfVkrDtkyGGu/W8kXeN52ZSDf1J7naYLydxU2shdbR+deEtAHaYRi5XU76SXjpFe8sxj9z5le371nSRMM4bXCWmZ5Rb64Hob42gUIaxJzCQy6MgZj5ti4NWpuOLsVUffDELBYKFEgnwN57nPsYV7qAYFYLHGu/4srVR+mXPWC/fyKaLtX0GebEXwkKga+QeQKmKtP7HhrLpf/f49fBzp45zEuWcbl653KqJQMNvqDi1cdB4PTCT3yP0SUHtVJkZPdJw801ytgfyDPvhSPndMlDEH6ZCs5r3BRPry57FPIUZ7kcdPWlQYNDl2Pjmlb+VtjbPhpcMlOmusI6Mx+B58dHYMrvmRFVerHaEAGxfB7oBiWknE7nPtboIhzX8LP0gcRfmUqbfE11BT7bx56xKHQcXodbEict6N/o7Gf5iuThgeGiUCHIJBCWHe38mXRU9bogL6Py8BEKxY+8lnnmrynQIjekQ6lFiq49bQzH/84UT1k2dzDx+9Wb07ceW/Uwgp4deJ3mt7E/FpdWpmL1Q+h7O25JBbH/nKpXQS2HgjfRMUN/6NegjGBfI0yZSHk5q9QWUqveXJDddu1S6RzckLH+YVnNo0CQS+ZRSRCgO747kWLrm+c1sixfwWVd+om5CC8/9UC6+kvg1xuHWG3MkV3TwRBirlPUr8MXjv7fZ9cFnJlgcAYyLGbtxE5u8qTlZOms0zAoADLmEFx5sj8yYr4ySFUCe2G0ElLs9rLveQDTvuaycUXGsNmjDvsdNOuoM9SmgmhfqpXaWssu51eBTpZUg6rxTCyDy1iHmkISY4NXPf1C5GE0yQ5sdwM4JoKswH4/wA0MwHNEKG9rTVae+ktsQNQtZ2Gzxuk/Ajl3WKCzY9P2z7AP9/AgGmM08
 /Fd0VKbm
 LONCjAAlbI4m1pHWhR4txXKmsOgFE3vSHGzcAk5CyMxTMHiHt2wsUxv0VQjOQWATCtrGvrd4OrOGxunqgzDVCeW7W40VDTlxBqoiy/k6VJtVgmo/yUmpySaLGysj91aK2r3xC2RH3H1QnQHkssjT2fGUUUxoW0ZMVCFS2qQoco0EI80WEuy2Uh1NWDTuXNoDR9GlpKabyPhllhzgmtBu9Npw6cGyxl665pduZix5pV9pQMeNI1BeRmVB5GdP9zKVlBhhP+PMbrgda0J0y4+yvxuurIdQQTVr6VEbnVRmlGMQTJ5Fi2ToI8uCuWBgLPR4CGQaZsca46QLKduHY4Lg0X8n4rUCfCPQOOrHo48+mh+cqq4+u5T3uoOnINghoW82ueahkpR61T/JmIwGdjF7M2+SQA8vpe0ZrSGjo+CMu3JEJDEcO0oAgFtiTeVVBbzMPTII1S4X+Z0lVBrBmkSYc6x6kF11kfMg+bCLS4wgrbKQrAJdLZq6mMKQhhaGkhmHSX6gBmpc1SWiiPg1hEZW1jIJWyVPGD3SKTo8E1UX773X4Fz+L6xP0/GtI/immNYo+l0go4ZO5JyE/Q1ezprPaotPuBhJz4dR9Z/syCN+bGhfSq+SSdLErRgAMivSDETr2gY8ij+OuzHgegCLlLSAnf2jiDgk3aJrBTbMURvMblkkVEqotrzPHf6k5AXbPHUllTCvEthPedRpQ9fOASttP8tiZow==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ayubjon Qosimov <ayubjon@amazon.de>

reserve_memblock_reserved_regions() is a copy of what
reserve_memblock_reserved_resources() now does, with "Reserved" as the
name of the children. Use the helper instead. riscv does not support
Kexec HandOver, so this only removes a duplicate loop: /proc/iomem is
unchanged.

riscv selects ARCH_KEEP_MEMBLOCK only with ACPI or KEXEC. Without it,
this initcall already ran after memblock_discard(); that does not change
here.

Signed-off-by: Ayubjon Qosimov <ayubjon@amazon.de>
---
 arch/riscv/kernel/setup.c | 24 ++----------------------
 1 file changed, 2 insertions(+), 22 deletions(-)

diff --git a/arch/riscv/kernel/setup.c b/arch/riscv/kernel/setup.c
index d79f99b86033..10e585759864 100644
--- a/arch/riscv/kernel/setup.c
+++ b/arch/riscv/kernel/setup.c
@@ -226,28 +226,8 @@ static void __init init_resources(void)
 
 static int __init reserve_memblock_reserved_regions(void)
 {
-	u64 i, j;
-
-	for (i = 0; i < num_standard_resources; i++) {
-		struct resource *mem = &standard_resources[i];
-		phys_addr_t r_start, r_end, mem_size = resource_size(mem);
-
-		if (!memblock_is_region_reserved(mem->start, mem_size))
-			continue;
-
-		for_each_reserved_mem_range(j, &r_start, &r_end) {
-			resource_size_t start, end;
-
-			start = max(PFN_PHYS(PFN_DOWN(r_start)), mem->start);
-			end = min(PFN_PHYS(PFN_UP(r_end)) - 1, mem->end);
-
-			if (start > mem->end || end < mem->start)
-				continue;
-
-			reserve_region_with_split(mem, start, end, "Reserved");
-		}
-	}
-
+	reserve_memblock_reserved_resources(standard_resources,
+					    num_standard_resources, "Reserved");
 	return 0;
 }
 arch_initcall(reserve_memblock_reserved_regions);

-- 
2.47.3



