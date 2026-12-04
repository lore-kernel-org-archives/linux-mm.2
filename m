Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE02E606A33A
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 15:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxhugjnO
Received: by kanga.kvack.org (Postfix)
	id EF8426B05C8; Fri,  4 Dec 2026 10:29:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ECF436B05C9; Fri,  4 Dec 2026 10:29:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE62A6B05CA; Fri,  4 Dec 2026 10:29:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5DB0A6B05C8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:29:40 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id EB2451C3C3C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:29:34 +0000 (UTC)
X-FDA: 85506685068.04.4AC113E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id C811CC0011
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:29:32 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IxhugjnO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of devnull+ayubjon.amazon.de@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ayubjon.amazon.de@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796398172;
	b=AuuEv6qJqxSWpd/Q70lYpqXy1qBbcpJAYcYZV3tc04TTQGcrqqBtjUHFibIYOPY3r32Bwc
	fzY/J0h6lraFhsWOdbppGhroKZgxwpFYr+iW7WAD6IC7MOmThkDJW0+a2GpdM55UTt2oFU
	QNBn3gR1rknENcBIwdOmUICjFqyFYyo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796398172;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hoFlmrsjRPfUj5Cn2epRTjGZYJ/qjQQKTCaTXHmnac0=;
	b=ivMjnBcqvd66iOVhkcZR0/ugRbpdXpGqm1NRLxRjI7VekZWBuJB3GULUvHQgP3CxAds8p3
	93n5KSirLhbBhtsrDOmU12f+skKJ9m0mMM0+gtEAK6nfVBflfU+hSSWugkxbGjY1EQcILI
	xIK4z2P144f80cESE8B6qG5zCDmCUC8=
ARC-Authentication-Results: i=2;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IxhugjnO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of devnull+ayubjon.amazon.de@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ayubjon.amazon.de@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6813762C9A;
	Fri,  4 Dec 2026 15:29:32 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796398172;
	b=M8hBs1ljQLMCGg6KFAVw3WHwEDmM+Ue2G3LEFANV7vxN2k7dcLOd0TG5Fg5Xj/G+HFhE
	 VjYjwjPINMY8Vd5sWv9KBcfjgiAEhCbG9Q9vxtUB4gayNwO82fVRdXGWyJCpqsi7dfmfA
	 Ai1HAcA34d7prgoBtZsgiiBFKgbPgZ9X3F1zfCVc2j51s/+fkmEH3O15RioODbPsbYNB6
	 JDkrOJnyBfAvTqLy034o0qfoHqzBHl5gMa8RmmTiu8x0eoGYFj+YbGzW4BAxZS3bN/F7A
	 hR4Bu+3MKhOufwoxxWV5ACGkOHziCObDLvL5BjbBALNNPuvONvgGbz5mV3GcU5zBL5Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796398172;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hoFlmrsjRPfUj5Cn2epRTjGZYJ/qjQQKTCaTXHmnac0=;
	b=Co/6Av0wXBysLLspCkPh7yPRgorAd21vh371kWR6xjyvLWX4Dk45+zDGYtlIKHZBWkj9
	 H7MJlSaj6EYXQm64+uW4sWbC4aeakdydSB4KrAnWmjON4ne2NiX4aDWSf2zqGihRTkpAo
	 DVbJkItz7QUQw6nea50vxLZX/cb1+FpPKlKhs6MAadyagagxqYHnJ2yoJS4Vtqjn90Mzi
	 Lks4CZp6mYdhqYqGGwynjMWstPNGzZaNUH0gsLSjPQOQpo+p4XLD93Oy7hQQNReTi7Hgk
	 vWCJ7Xkd+fv3B+kRoc/YMw+WkVYSDOreBnplytM3hydP1lGhNst+E5i+qLJGUf4/QYQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4D5881F00A05;
	Fri,  4 Dec 2026 15:29:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398172;
	bh=hoFlmrsjRPfUj5Cn2epRTjGZYJ/qjQQKTCaTXHmnac0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IxhugjnOiDOU9O7HIuk0k1B7Sk03XYIu5SrrfEXMFdSBqKru/P8nOh80UlmX8/cq0
	 HxmNnLDduVubcDoGQmiRK+6mF9hDsorALwyrYmjp5LPGVYw2TNPpTzhNx3s8nuKvzx
	 duZcj/+3kaz4EQLrpbitFAoyGZb+SX9LbSpu2ywEtOptapYhH3xSg3JSttE4B/tyyR
	 R4J44fb0xPQhYHPIp2Tr24pcH6Xg+gRzpDGqljpPE/eOlld+4Xg1RdWgCQ5BIK42Pc
	 6BCkIegwZeOdi3Ygll/XgNVStTfaXddW28S4oI+xuQ/UbzIXjhcAIXxk09aSa8HX2L
	 o+Rv3ZAzh6W2Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0B67F4DBA9;
	Fri,  4 Dec 2026 15:29:30 +0000 (UTC)
From: Ayubjon Qosimov via B4 Relay <devnull+ayubjon.amazon.de@kernel.org>
Date: Fri, 04 Dec 2026 15:29:33 +0000
Subject: [PATCH 5/5] LoongArch: Use reserve_memblock_reserved_resources()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-b4-iomem-ev5-v1-5-ccf26a176cf6@amazon.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796398168; l=1578;
 i=ayubjon@amazon.de; s=20261204; h=from:subject:message-id;
 bh=YcQFsL/rC/aWy4VcyYmEK3672r/kppKcX2XYFpogiHU=;
 b=PLGgoQZPnxpIZhf53VsVBCDcxXYHfU34QYXG2FrziDTzesYfhJZFm8U/YtJV4mxGhvB6YRC20
 PRxE1nHKxuICVoQYqpWHjweAx5Q1IHiBVvd35+SLtxNY+RFmVf2U8xi
X-Developer-Key: i=ayubjon@amazon.de; a=ed25519;
 pk=KnzbUPrer2U+2wk5baVXtcZeIH2YKoyiwWDGMJt0X8Q=
X-Endpoint-Received: by B4 Relay for ayubjon@amazon.de/20261204 with
 auth_id=1744
X-Original-From: Ayubjon Qosimov <ayubjon@amazon.de>
Reply-To: ayubjon@amazon.de
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ppme61cphti9hxhg5yt6etw84yy189bh
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: C811CC0011
X-HE-Tag: 1796398172-946809
X-HE-Meta: U2FsdGVkX18452n6DjH/Vy6Z7boqHTFfRhP3c8SYZ0evkJL5ni4t3pa2ctQRIyRZLTMcOBTSHj+V66LMG728Kdhw6fGNGwuyt86h5HmwtAXUu8DShpopm5mPIV5VmxFJj6n76Fd3abA3rQeRkcsRyQ+OAbnYqMHzo5y/Xpo73GEtgg17QZfvx38jvb038XLqaSHI4LqVNKG4pbgPX9oMXpmnzrRcaSL/VI3/Cdil81zh2eQMYq2YV+MnzRrw3cIBBlnQotNPRtmeHyE0ghBhZF8EIJAqXdv4RpOnJXaK7neY6B+G8T/251Sj5EZ/W1EQgmZAz0S04bswQFLOIER+KprfvmULjT9X8+WYFvJct1iWsyG3kAaeytweoRzdhUtYvO25omkOWQyZUTb8aucIPn/xeanPGLh0Jmc8xmBJmfdg2slGw/I/5zHnJ/7jvoYghgONXnxod98uOPpi91UCoWMHJaDeMG04v6NzEHdDzwJGp88ZweyDArhbvqb4woSZiZsdnuZf2ytA3qJv1diqcdZbRFJiUIcqvNDTJJwIr4mzSSEjA11hihWkQ4A9At3JI7Yksavp7Q2uy0GSHBHjrfnW8IPcShGKjRboMX7uVZdpGedBRClvjHJZq00WzuVLsUF1V4ZB0sOHpdcFGrraEKPHPYmnhakaq5+eMmAGD2ewBEelcnPIkZtuR3DW/jnWJecb1nmPMByljwaApI75HE7luLipVLsiF1JcFNMA0+7ccdxSxBpzI6Evwiw6KoAQCGTKPL5Igmb0XSvHX1Q30PmmK/YC+Lti2w64TbnPvrq7qZpXJ3CDnh7Cd2PlUB/D0YeFqR9MlLczDm0punUOpkDLjPKogEaVrdlYt9o1VqxJiVsL3ZA31eVLW1c8jL5UWWyfRq4O/eDI0eZPEn+fb27fc64IsKkdN2SOq71bPByB7MP3nz4y2hOpwSFWY1G+1Vcqw9sJbHC7mgwO6Ym
 ebqRBokU
 lUeDvet5qZA3VSrzk38a7NR5FwZMOgozgtmwkhRAtyBMf8Rs/Bwlc4vpw87+scI+4a6HVgzuh/Vz58bBuMfFbtdD/LIc6d5xaezFoSyK5RvSAAJhcUqVxjRdvX3kMHlXL5efs7fMjmSo7GbVhMk+NXySTFODgcwE4EkMY29bkCdIpgUhD7I3stmufz8uxQmAN4RZZZI4geUtieKKk4yFMLhfbAYjIVRX1jfMcdx4p8G8fkWX0vH5CZI21Hc+SURMs54GFS5dUO98CDf9ndOKK0uc6NLwKY4tq6LjftjcJgz3y79yzbwLqXvSIsURP5iXPIibp830zGa4CwGSrXpRKHefEqH7Vnh5sR/4bwFWI2P2asJhMxd9XSM0RKdQgFy8PRY+iKUWnb925/drz8iirossQuKRC3NAaP69BCFzMCssHZ4oQZUd6AWVDgA+AbWSyUaebJYM5tIi3Ha8c/tpCvrq6vhM7k5KRwpoL+SUjSUfMQVWoXToYrfz7ADlnGMGRIYf060lU/H/3zU/Pd0EzNrrnf1nol4jBqEj1h8GYlZMBGa6Ga4MIAMR0Xt7tZtaoO+4k0TODhS1Ztn05V/EHI5fwk3rqaa6w0KdRGoA8wTqrINr92tH80sJ/MBlOe/Wi5QvX5XQyeGGOjuFZLi+Tc2fT1O5zpFq+HkUWGnf+lvb3XLDecl1rlBlcT4mT/bPIxSb6fhBjxP3vHTPK7f0h4XJQ5w==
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
name of the children. Use the helper instead. LoongArch does not support
Kexec HandOver, so this only removes a duplicate loop: /proc/iomem is
unchanged.

Signed-off-by: Ayubjon Qosimov <ayubjon@amazon.de>
---
 arch/loongarch/kernel/setup.c | 24 ++----------------------
 1 file changed, 2 insertions(+), 22 deletions(-)

diff --git a/arch/loongarch/kernel/setup.c b/arch/loongarch/kernel/setup.c
index 6fa4a22a58fd..6e80384dfb0b 100644
--- a/arch/loongarch/kernel/setup.c
+++ b/arch/loongarch/kernel/setup.c
@@ -542,28 +542,8 @@ arch_initcall(arch_reserve_pio_range);
 
 static int __init reserve_memblock_reserved_regions(void)
 {
-	u64 i, j;
-
-	for (i = 0; i < num_standard_resources; ++i) {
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



