Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 190B5606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Zd9Szs71
Received: by kanga.kvack.org (Postfix)
	id 731A66B05BD; Thu,  3 Dec 2026 10:25:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E16F6B05C1; Thu,  3 Dec 2026 10:25:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 61E196B05C3; Thu,  3 Dec 2026 10:25:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2734F6B05BD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:25:30 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B8C051C3897
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:25:24 +0000 (UTC)
X-FDA: 85503045768.24.1BB953F
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf09.hostedemail.com (Postfix) with ESMTP id F3A3C140003
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:25:22 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Zd9Szs71;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf09.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796311523;
	b=UedfQI3jQZ7OkXZAkOrGl1bJ/ahWZ7E7LvSvOffF++0Jo23eETwohZto1okmXDRKKEDLUM
	hVERr505bmsvuoAUwa95/jbUawg8pnTPk8QtQIPtxeDLhOF7x3IbnZbfjHxDSbsaCkFEO6
	PDgX3n4pHNkZAlL4XbfTSfzgspe3LDY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796311523;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=holSBhHB0ZZHwz744WUHtm82GpQsOo1agYEJi9qfASo=;
	b=IByahdZXVAsGqE1CaCrOINY7DDShC/mUJofNISHZzmIxoklBpcKkM0Cqx5f6qYdWCo9Of0
	tLonHsDOF/0XgTisySeP4nBMkNtf0yCSmHjBWi7em3wyUuaI9RQtOpmCYdXc/cu/sWhT9R
	ieHO/ivdiyMsrvaH2+2XyzHkSdR/u2o=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Zd9Szs71;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf09.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5B026152B;
	Thu,  3 Dec 2026 07:25:19 -0800 (PST)
Received: from gaia.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0F9F93F7D8;
	Thu,  3 Dec 2026 07:25:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796311522; bh=12zcIbpyzq2m4081eNeTaEDX2J/QGSEzsOvc1ptUHwY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Zd9Szs71tHUw0Z9Um3GGZ4EvXGuTxcoV1Sb24wQ09X/78sYZwmDx5YgrVz9FRPrVY
	 RMj9quGPloFCiaFnBzEn28drEXryV5h6y/c1KVZAgWZ07nu9ci5cdl5F94CnkuWZVG
	 D6F6ac14bLNSXApbBZTfcoxpqP4WUIPvuxyQp2+c=
From: Catalin Marinas <catalin.marinas@arm.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Weilin Tong <tongweilin@linux.alibaba.com>,
	Breno Leitao <leitao@debian.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] mm: kmemleak: do not hex dump objects once free tracking has stopped
Date: Thu,  3 Dec 2026 15:25:13 +0000
Message-ID: <20261203152515.2270778-3-catalin.marinas@arm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203152515.2270778-1-catalin.marinas@arm.com>
References: <20261203152515.2270778-1-catalin.marinas@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspamd-Queue-Id: F3A3C140003
X-Stat-Signature: t9t5ux1uwub4ybi9a5pxgc7n1edhxdmw
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796311522-266021
X-HE-Meta: U2FsdGVkX1/FdITXzeuVV0N6k3RFJlXhVa+g4G5RRwI8QjNQNy2/vNxg5YzvUkX/Mx7TXajBeSejJa4tJEZK5zjiCl4pNxHQDl3JGJ+zKU8o8D5OeY0HkuX4ZEDLJ7+bFQiLSLWwbb5B/k28k82uPxj/7z95TawmbvEWUtaMkFosn8Xk93b75qiBgqE9RlZ9zdNRze8ZmTice+/A5SgatGw2FHk5zWFL0wwW5pCLENDbNDyCcDdhC+0wKyO6fejAUWwS+baLUY+1Jc88qbDzOG7VrB7y4Eiu0qXIkhQ6GKGml1CcJrNk1Q6cQFZf8zdtxUbxuVa5oqzUgEzgjfpDyLd0+8o0WBLBsBjT7grFqOSlZeE+2CT31NVEFvbLpCZPGigXjN6Yy14o6EDitq/kCF2u/yMAhALmZ4IBQuObRHH2gO6nU8bDMMyy9atoG+0SpLhVLN5ew/bwkuuZ54Y+UU6D8zNKkYb7c5Xr0eP07lZrdA0CMrlEBDDzAWwtgf0+CFjanqVi/v6uFgZBo7LWCEkPqGnfklpRVD/0lsJcNuAqx2stSIXyS8ftwxnM3EknT/hbsAcxZq6s+TL7UgUEosBagMw2aKyAGKZ5/63AOrmcHndRasK4TRlKykq+YmWQlFHuSVAmHdda0GqwAT5bukhS78igVh3D1/c4rvHF1lUIUEWM3bzttURL7LcWw3y+96EooFBYHLa15THLzTFVRSrdMWrIzrBcRQD5x68qgwCQOcOOnturALYgFNaAr9vrBW9hHN3mWQTSYmVO6cpFIK5Es7EHRjyjeIgfuZxO8aaKLI/Sxxy2UWJ9mmED4usxLabEexz3nhh9FV2DAoP1dfd1DykqOdx4lk7czlddh8z2y6IPea/RYRYg44II8Vaeq5cGM6nz1CYTE9O2IZfWSC3ZuOTlNuEpRHW20NOf8CAAmrKyllovPUX5PHA2NlZr6r5pg+/0vIJX4Z1epP8
 HLLR+eSF
 5c1yGj/SG8tv3xOi4aL6WDSqd7+WHkW2ZYP8E8lMVZ/yUJW4kb6iJ2UUqb1A6QaemoX34fYRmhMRcT7JBVoS8Y1oSxcJcEauAMwFdzSB0x3CltQ8XHGcS5Eskgj2MaSqubtngorYcfzsLuchIN0LnKcU2KlXyBm76A6t5Dyc4+ayncw+75DY2+iiDFibdc3AAIur3jD5ozImH63gQLXyAc1WIGGr2UnkDOMz1yYpP59Qp8ycTfKKfXz3E7ahZSftgdOkeAU3sun2CCCuNrVv7R3d+JW6hgSZqKMxPc0IW64dyC1yZDZfD9eAXpHIZjx5W/1z/Hv/fwqYnLDLYfKZNMvDfFygFPN4Nc1r6/wkAjv0uq1jHjKN41td4GWWZ9b9zDB5628iIG9C0jJXMYXt9/w3t2VFsfABoxikFthnjI8aZWI7QumDjqa7uEGilel+AwN3kROr8/Oj3OBlIjSsv29wKyDz561xQn8vJDLJ4ifAB55c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If kmemleak is disabled after reporting leaks, the metadata is kept so
that the report can still be read, but kmemleak_free_enabled is cleared.
kmemleak_free() then no longer clears OBJECT_ALLOCATED, which the report
checks under object->lock before hex dumping an object. Reading the
report can therefore hex dump memory that has been freed, or unmapped in
the case of vmalloc and percpu areas.

Skip the hex dump once kmemleak_free_enabled is cleared. The callers
hold scan_mutex, under which kmemleak_do_cleanup() clears the flag.

Fixes: 74341703edca ("kmemleak: Report previously found leaks even after an error")
Cc: <stable@vger.kernel.org>
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
---
 mm/kmemleak.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index 9c2d01fd4113..0fd3ea174367 100644
--- a/mm/kmemleak.c
+++ b/mm/kmemleak.c
@@ -311,6 +311,13 @@ static void hex_dump_object(struct seq_file *seq,
 	if (WARN_ON_ONCE(object->flags & OBJECT_PHYS))
 		return;
 
+	/*
+	 * Frees are no longer tracked, so the object may have been freed or
+	 * unmapped. The callers hold scan_mutex, under which the flag is cleared.
+	 */
+	if (!kmemleak_free_enabled)
+		return;
+
 	if (object->flags & OBJECT_PERCPU)
 		ptr = (const u8 *)this_cpu_ptr((void __percpu *)object->pointer);
 

