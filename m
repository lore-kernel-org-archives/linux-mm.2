Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7606D606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 19:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QC1mymZ9
Received: by kanga.kvack.org (Postfix)
	id 4EBBB6B00EF; Wed, 23 Dec 2026 14:34:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 49B4E6B05B0; Wed, 23 Dec 2026 14:34:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 363336B05B2; Wed, 23 Dec 2026 14:34:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 07CFE6B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:34:06 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 7069040362
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:34:06 +0000 (UTC)
X-FDA: 85576248492.20.B10BE65
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 2F4F620015
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:34:04 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QC1mymZ9;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of devnull+arijit.desai.crusoe.ai@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+arijit.desai.crusoe.ai@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798054444;
	b=uQpD2aGH2I0Uap4mJwaMv2D9GYvq2JSXhgpvX9PprIpCCSBDb97JOhisWlUuS5mxKCIN4d
	FKtosPF5+QPQQD1TzQXBfp1NU13BXd+7K83UzR5rJgbBEM/Djgujia919Lkfhhvigu7BN/
	KtGaJZc+kQ/rmZ1e4GhmpbhHck9THok=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798054444;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=RwcziJa9/sfqf7nb62Q2px3EM9bPUSl94XpjgWeYwbs=;
	b=ew1DqyhMRWoYQuuOQ+DU9KmkljNirkS9QlCGoqhHjdglmY3XcbGmasgKWZAXTVMWpLfG4z
	i8VXFmqRB4jRpDKJMt5shvoJgydBjW8TjlHUbitry8Kp2EIudwfttpGaJPIma4f4Y+MDZW
	z20xv3L/cWfx4QQqVhgPMVyXe4ht1x4=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QC1mymZ9;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of devnull+arijit.desai.crusoe.ai@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+arijit.desai.crusoe.ai@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 30C9441994;
	Wed, 23 Dec 2026 19:34:03 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798054443;
	b=CbUYv7Zv6UkT5hKzfdaIXfriQJk5/fgktKRkoZEHz0+mNc2dCBUR/nOfXSt1qfJlnKwd
	 7f9EFnvRMZHI44cKqS9DMR/vCgx45b06JA2pi8KqwTis7g4tuwoZWSYD1Nigsy0S7L2hv
	 iK+t4IUUPZteO3kMXn9d7DAmtH2iatHYQDI2Pmf0c0sIlrwuN8+IbgJx5Q8EYZX1GjGTS
	 3vKZ5lhuTHNYkE11r4D9v20xpYveJJGzkicSJ0/qlfrVc8XjasXjNFOH/kQjixC7PNUjp
	 BLVGuQtA2VViE2pESBb+N9gH4gxx/wR6g3V1WQRBJOGDjOBzhdwQOHXUPHpPps4Gk1A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798054443;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RwcziJa9/sfqf7nb62Q2px3EM9bPUSl94XpjgWeYwbs=;
	b=Rzrp/PayKlGoTABCp3XAYL6RGAFj1ST9YjbExkIHzhd4vCPlrKg+OKN/eK2omODddKUa
	 Z6wF5Sy2YbVItlgTVrz9vcE9Nz1rICCJf6pE78saFGFwYs/Xnaq3kzTgbEilSVbs1c9bP
	 jVLtScK24hsJ7lyK6QiR4yslASX0ZNIS7QghrdlMTmyhOR4h3ryXtVMj6WXxW1ifxtoOX
	 2R/T0lRrLXhcGyzEvNoREkK+x1xsyTdH3Yx13EQb8CHs6klXrWE5V5LHdyeOHW42DfsvB
	 FuhW/A8Ae3p0/x5+1NxGP+MFk4filGcRWkoYGhK/64lGze+Wkd/vbUnd46D6655ZRoQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8ED1E1F000D9;
	Wed, 23 Dec 2026 19:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798054443;
	bh=RwcziJa9/sfqf7nb62Q2px3EM9bPUSl94XpjgWeYwbs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=QC1mymZ9Bz13ZjR/+6ge4PZtzSIZOs5Dc+efT2kBA44f1TBAkIzcSiUcAIcK+b1fe
	 JNt7/o8XrAt+kiQf59f4VeWt2tyBvObGsGQlcGYVIwZa6Vv8LpncGLjRKUzrYA+/Ka
	 L/7j4ZgU99gryrHd5LHgYSrU3JgrEhyy2kMPABIR245cqgRzfHrKnKrISU+/bLt4tz
	 H0dWTleAFpPj1xO2XbsBD1vLLVGnEP9kL+uLd08AGSkM1BIk/mBDw+dnW0RD/s4bvg
	 SjmBLtaMu8HNIioYqVoeOPrnYR7y6xYJfwxj38CKSYW0LTqDEiWWcKdNxKJYhD/dZj
	 lEsw2tvY6+R3A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1BAAB5710B;
	Wed, 23 Dec 2026 19:34:02 +0000 (UTC)
From: Arijit Desai via B4 Relay <devnull+arijit.desai.crusoe.ai@kernel.org>
Date: Wed, 23 Dec 2026 19:33:57 +0000
Subject: [PATCH] mm/damon/paddr: keep the workingset classification on
 pageout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-damon-paddr-ws-v1-1-fd46b02824e1@crusoe.ai>
X-B4-Tracking: v=1; b=H4sIACQiLGsC/yXMQQqDQAxA0atI1g1oRKW9SulinGQ0hY4ysbUg3
 r1jXb7F/xuYJBWDW7FBko+aTjGjuhTgRxcHQeVsoJLaiqhGdq8p4uyYE66GjQvB9x2R8BVyNCc
 J+v0P74/T9u6f4pfjAvv+Az0m4hRyAAAA
X-Change-ID: 20261223-damon-paddr-ws-5affcb722ed9
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Aveline Noir <jm5905938@gmail.com>, Kairui Song <kasong@tencent.com>, 
 damon@lists.linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Arijit Desai <arijit.desai@crusoe.ai>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798054441; l=2192;
 i=arijit.desai@crusoe.ai; s=20261130; h=from:subject:message-id;
 bh=y/mI84G2u1DxHVhMgqhDeNtO9Lw3eZdlyV5RAc47KR4=;
 b=0rxQIxU3nLzh+45fVR8g64h10W9okgpYSEpx920TJhx2UWI8/4+zeWapNq53ITJckHDEozfNa
 pYHqR/1ImXfDLwDQxob307FNugAWrb86f5JC8jIqT56rlnUmCEoPljZ
X-Developer-Key: i=arijit.desai@crusoe.ai; a=ed25519;
 pk=fhZ7RksdC2CoJKc9JE6T3wo7VKQBq4PybPWqWa0K248=
X-Endpoint-Received: by B4 Relay for arijit.desai@crusoe.ai/20261130 with
 auth_id=1704
X-Original-From: Arijit Desai <arijit.desai@crusoe.ai>
Reply-To: arijit.desai@crusoe.ai
Content-Transfer-Encoding: 7bit
X-Stat-Signature: giefstdr1irj11xtfgedxfnrxmefhwxb
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 2F4F620015
X-Rspamd-Server: rspam07
X-HE-Tag: 1798054444-495229
X-HE-Meta: U2FsdGVkX180Y5siHNvIHHHQ9RvaOv6DTpOt5vsW/hCHSKKmpDK9oEGQgBMd3sE3eXJ3xWiBDaOEdj7g59/RL6jPQHEP+YcHj38Z1GSvZc3ix3fHFic4qbZBhOmPeG4UCirYWtRHUI80FOaGXieqBROvkhjN+HGzKADv53xH8Xvkrms8Ejd47I2GgOjL5DoMyG24tz3S/NFgsWpxDwH9oMgbXLDAO40CKX+NIhGrAH6OL0EfetETI/EJs+tfGmJGx/xDFxMX0vtSPwgchDnLK2z6aTOcTJvKb3wmY5q5yg0+Gca9u+ly4yd60LktQEHroEpDkURe4CJoNAwdalIFj/1m2BDzePcytbudlNhQvMLa60LMcPEFU/5ZYb3zBwLy+WY/Q+lp/QRA/O/Mutil3fu530vaVBBhQq7/aai+FbkmjfE0ZOLe8yGYuvvgwPbfd67kwTQSFKR8nDAYnv2KjRVcqIYXOyOWZBZygYqgdqUUL6PSQyw+n+ZosWVNx5GHGgPkH4NJE1+zvzK5/CKJ+v99DaEXErf2P5UjMtFeLXSTwo2zX8bXW90QtZR+W2ffYTtl2SKVt+JEx3ECRJhlA79o3hF+5gLUcNkGJlIGcPAsimw9IcDfbd3pRix8DhVdk9725tzEQJMrRyEh5JRZSxLb/8mNfdtocGrJpv5EOzIa+uZ/iB9PQENf5gZXy1KQAVDF7KLXDBsXXMhcnhKeNLmw35bZQDnO8UpZ5JkvBh65HrVaSLTc43BBk2zfXDE3iZbeFaiA/LSeN483xYN33eHrCZwLBoj/2gBS8/F2L+A7qSFZD94f7LW06oXeCjIS2b/z5kuv/l0gvneBA4HCS8O/d1qenWFI4Y+dmVp4wMuv6U7DbeZ2R1qs7NeuXC7uD0ZL3cBQKe2BHer9hlCsIA9DLi9/TGWs1ya2RU5Xr2TgTbgmQ/7VIdxrwmvGZDg74YGxNuGBX1NbSKLHlXq
 0crUmyIx
 hQCQv4lv3EbBbtQcHprio5kJIvi9xExnVVgtIbgArn+eWW35ZS1bAFdoAfDfhaLQtx4/WNtpKHnb8hYphhaW13QdvdzBFULgl0al4bMDG+QBIJF83hF7yj0tzDv6z6jy9ICBKyqtt+NuznR8jtyY6vuNBvZWyx2+VbO4pYErHplhqCnZ1avgK+0so3nmN2NScHjPOnojsf3BemSzBl7ViF+SyCBdI7k7RGTU+l4kIq8p4iCTT1137NYMBcNLJ95/gevpAwW5acVKbD+WPEEKojH0wA8qG5L0tm1TGzqWyZRD2adVxtThQaD6rZYMocGD5yrMPNuI36P0v+rubIWGGfjxGY353K+ml3UhPAd+O1O4DvnorUYGkVL9SP0lE/EwmcN2RfT0czFI+rwfWOHwMk1SzRaqTIqhMRAXsZqIhMYwzpuCuC9xeQi4FkJ8vNTftU9m3MQZbU0CKcZpQ3wGEX4yutVUZdkGcmb7VHxIgSIjwlXw8CYDMgUueVtbL0rt6jl+STrtV6deggysAMjwrz10XWJ5BB+4HFtXDMDamt1uEhKLV19m3NJ95wifuG8jEXiM8ZTx5PNnV9pZGGq2/8vj1uEEjM36B0XrY5+KaA67Ax9PNtaV7gJ88Twd0V+1f/fWaFi+agU03j6hmRDmFPwtduCN9+ymSw7lhVne5PSEgOdB1iVGL45Ay7UeOxOVfLIU9WdiM1Pa8OEoKL1hAbAypDBeFwNvWRMzcW6883xXqC3E7Bw5NQppBwbISb5hrNf5uET+1DZumr18Ks6Pivvwvdg613glZaENx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arijit Desai <arijit.desai@crusoe.ai>

Under MGLRU, damon_pa_pageout() clears the workingset classification of
a folio before paging it out, so memory PSI does not count its next
swap-in.  Keep it, as MADV_PAGEOUT does: clear the young bit, then cap
the refs at LRU_REFS_WORKINGSET.  The classic LRU is unchanged.

Tested with a 256 MiB anon slice made workingset, paged out by DAMOS
paddr, then read back.  Before, no swap-in was counted in PSI.  After,
every swap-in was counted, as with MADV_PAGEOUT.

Fixes: 65e4e46b5c31 ("mm/damon: convert to LRU refs based operations for MGLRU")
Link: https://patch.msgid.link/20261209-mglru-fg-v9-12-9a20fce0c70d@tencent.com
Signed-off-by: Arijit Desai <arijit.desai@crusoe.ai>
---
Changes from RFC:
- Sent on its own, as SJ suggested.
- Open-coded in paddr.c instead of a shared helper, which fixes the
  CONFIG_LRU_GEN=n build.
- Added the Fixes tag.
- RFC: https://patch.msgid.link/20261219-psi6-2p-v1-0-4b87777e7d23@crusoe.ai
---
 mm/damon/paddr.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index 76eb45267283..1f89144b54be 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -296,10 +296,23 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 		else
 			*sz_filter_passed += folio_size(folio) / addr_unit;
 
-		/* The region is cold, better drop the hotness info. */
-		folio_clear_lru_refs(folio);
+		/*
+		 * The region is cold, better drop the hotness info, but keep
+		 * the workingset classification like MADV_PAGEOUT does.
+		 */
+		if (lru_gen_enabled())
+			folio_test_clear_young(folio);
+		else
+			folio_clear_lru_refs(folio);
 		if (!folio_isolate_lru(folio))
 			goto put_folio;
+		if (lru_gen_enabled()) {
+			unsigned int refs = folio_lru_refs(folio);
+
+			__folio_set_lru_refs(folio,
+					     refs >= LRU_REFS_WORKINGSET ?
+					     LRU_REFS_WORKINGSET : 0);
+		}
 		if (folio_test_unevictable(folio))
 			folio_putback_lru(folio);
 		else

---
base-commit: 0e0e2f5d12322892964a2717c1b63ab239d6ec71
change-id: 20261223-damon-paddr-ws-5affcb722ed9

Best regards,
--  
Arijit Desai <arijit.desai@crusoe.ai>



