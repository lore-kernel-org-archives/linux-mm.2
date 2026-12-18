Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4E1F7606B9FF
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DGCPZmtt
Received: by kanga.kvack.org (Postfix)
	id 14C2A6B05DB; Fri, 18 Dec 2026 14:19:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0D6136B05DD; Fri, 18 Dec 2026 14:19:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EE0526B05DE; Fri, 18 Dec 2026 14:19:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4F2E56B05DB
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:19:46 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A70261608D1
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:45 +0000 (UTC)
X-FDA: 85558068330.01.F592123
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 9231040005
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:43 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DGCPZmtt;
	spf=pass (imf27.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797621583;
	b=YgPGRQOEZyT7dMRl+Ewk+LBL7cZQpUDoGqWZtF6a3xn4tRsK/EZM2OYzjuhIGdbX1o0Jz0
	hB1CkNqnzNFW/idmJq0aJ5r0K5iIA6+jCuWTgyi4H47S5xdD5cBnom/I3VO15Ild4Lu1Uq
	RyAs8qQJBwbvjQufgCq+1dSIXmPHYpY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621583;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JcZacahRouDbo2oWaqWbTV79+oOWTK7DqG0KU3tqV6g=;
	b=aicn8wXghnWZbnwZZiLdOaWysGATxV5z7kPEqOjApeZkqk7JLIcEz6EtJ2bjxWT4/eaNet
	6ZXFZs+7usZPsE7YHmmz32BaFQ3ZtSCF/Ug0mJJ9XjFmCIeS3HD/BdinP82ETCZJX5abLT
	SbCe8oS2AypyHxMpYqDzVcev4lEVPRQ=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DGCPZmtt;
	spf=pass (imf27.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E4C30460A9;
	Fri, 18 Dec 2026 19:19:42 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797621582;
	b=lt30a53QZRhO1oYo9qSdru/Iz7cz0djHR4vc5p/JBd7PHAWrKqNa2MFvD6QujZJs5tV7
	 8QMtn1R+7RYznIrEeh55tpb42Z31nW6hRNdyczH/hXdqJ4Bm/vHPx1VC1f2X8EOxffjw4
	 Gbk1wmnsS5l455IMNBPX+Z0RVK48Yto+L8+HWfAN3EBbNfcxPp4iBgCUTeao9D0tVfd8W
	 bDa5jB++1pVeHmjgXnRoOognNF9QjZ9wU3qlC448bmYKLW3hUKHG42VR/w+2X2uSmEsPk
	 /b9xKraNEWv8UClk3inB1n7xsKNrNyedQygnve8t19NfPxYgUODtXaYYrQ8bUiGXFTg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797621582;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JcZacahRouDbo2oWaqWbTV79+oOWTK7DqG0KU3tqV6g=;
	b=uRyco466QEhPhZLHe/kJ2+oPLIhCQrksApYi7Pl1ucE/tViR1kuthV7X9EmWO7sepbQn
	 vRNnMbdpZAm1bo1/bY6TZr8FUmWVbiPvtC865E67wfeS6iE+pv4Z8w6SciRfk6zLKPvtF
	 7sTIDifwdLJXsaItYIR2rHBHDEzvlSfnD0tRhSm1HRp08UX65PCsUMpBwOiBovUBXVZiY
	 hpxawEJg01EJKlIc5DhREd2jERFOuVQAShSM8NQSCOs38XxgER7pZbe8jFaSLI8TVcppg
	 L7w9LAltd2pPTaBAPKqsvcyuA37MLfidbQRSzZuQDREEwswcavj56ccS59fheHdSScQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 011AE1F000E8;
	Fri, 18 Dec 2026 19:19:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621582;
	bh=JcZacahRouDbo2oWaqWbTV79+oOWTK7DqG0KU3tqV6g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DGCPZmtto0yVsUwFsgUSXfMfimATx2o30wyfXtOV0xByM/HNMNgQO99TPcRZBSBxP
	 /a/lP0sr9WhWhXjVUklkPYzJX/JvDKRiA971R4jo5pM0ZjZmG6Kd4I/przEJr1bfJd
	 IVyy62KOb+hb4j7+sM2GXo7EX7VNyuftADHY9sNH+qxMX//UjKA95nc4bok5CR3dXh
	 uGcvEBtUnPJlyJJc1wIPFaINS/qKuKxjemZjcX5hmwTLp3uA2pAdMtedn3729028qW
	 Y5ci06E+2ertAqSG0lfA/VC3B57M1dPpfCxKJ26LwAdQeckfGDYPeIsJI5ehwprOZ1
	 MyjIFnxfEtoXw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 59748554A2;
	Fri, 18 Dec 2026 19:19:41 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Fri, 18 Dec 2026 11:19:32 -0800
Subject: [PATCH 5/5] selftests/mm: use compiler attribute macros from
 linux/compiler.h
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-mm-selftest-cleanup-v1-5-cbd99a2afcaa@google.com>
References: <20261218-mm-selftest-cleanup-v1-0-cbd99a2afcaa@google.com>
In-Reply-To: <20261218-mm-selftest-cleanup-v1-0-cbd99a2afcaa@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
 Miaohe Lin <linmiaohe@huawei.com>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Lisa Wang <wyihan@google.com>, 
 Ackerley Tng <ackerleytng@google.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797621579; l=1794;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=zZE6A33CLGDj73dPd1CWZsPZme2lMEJh82J0tYZWaO8=;
 b=8s70BPn/VaY9uCG2M38BCg2OZ78w8wAGxMWrc5Jpkv8T9z/GqrGxjlYXeWYe4SRocgvxpnNWH
 UTQXGXXI8DiDlb7VWu7Os0zXuP47ghb1lfJWmkB6pVL6CQZUPHS1gtA
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 9231040005
X-Stat-Signature: re67exjpybx84qgps9wnknec3e1sf9rq
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621583-131244
X-HE-Meta: U2FsdGVkX19USp8ektictPu+XDBeYl1x8x7Ey29bgx9M6Hq09YLSszSweyctUXLUqrkyOU5LhVdSN2UmcC7LTaAFkt9HOgm9N4Rrpr51p8ZdvttLRUOUK6A//bimHMWqkEyNVBziTOnPytA5E3VfFQX3igbRVpWTQSbGv76z87zuI9hci/JhlAjULepufTZlX/Z75Q/QhBv58d/F4Zk1N7IT6YzHyAoT1b52Pi1YIX3Zx9SAHL4Gmn3Ed7XbqMGDQOM/Jo/ZISDEaMbLv1Zsc4E+obbNhRI+g7IWbC3BPuVulFatLNfmThuxKqEvVUuKiYeYpmmph9HHYzAx7a1UgnibyG/Uq9qcvoJV74zdkBZxoJ0ElM9OF9lCKSOYrld3tsTiwxJO2my5WpZeUOrS66uUCVM1RKILGkkBekidjEqKndIDd4eVNg1kzuwhrrOtIUTeoDsUvKY1463tWV/32KP95U5ALIbKB3LoV84Le9hXUCJY8kyHmQouAsk7L/LQe2rB0trsxtXAqJVXtV4ARyMQ14oC4bgEbPTjPCLYA4cglVffuSxZDCslYEchYkigCIbGgCqy41YvoJnOOEPTayiCu1AcxuxfyRRhZoEfxOgbuwbJbDZtyBQ1buS3ZduPxvrW/7itS4nt8558Iw34KqlH3cJBwYPe5q6XCyR+NMlUSL6hRmcELDmb9vrmkOd4nFD3HuSo6nBG/fdjWqB45I1J7ugpC8b0qnplVlJ7PQAG1EPfH1RYnESP7hYrtKSAOk2Xtj5GZwAvm9tqdPqwZPugkBuVSvoUblggX3TsKXCQbJOJMRN7SLrSyi8bb+Tqd58LF0FXPSwVi1ugic9OnqWGndazJm0weZirzP0s5zYXjelIhJEct+TEciNzhA3zHUcQHqqzurEfGbqbSBB6coTnciamMZ6R7gmlpBhRv2Lp9XWxuMEkc8ALHvOoNhIuRzqZ6/c19waFFSGVqrS
 yb9+Ns4Z
 4RdbSAa2cgCnAfjNjmSus+w9NupAqvVf/mnzwkIYkGoO1kEyx2VKP/SXUPnaxMzIHj07ukNOA5mqRWwT23qcwDbELw4nX8etAsAKcGGKq4HhTk+FYxbxQDeV6mAqhN5AHjwkHP13gLKdVAXnsTflVRR283LcQ4ACsaxR3+VBpFYOwI6B20XudTk1sJB3E/Gb8adf7uE7m5kRFvTjRMsHl6Ac/L+y0Kq37+ffpBcot4xkUtrnStJAGp6j5s7mrDV7W376cZi3kokj0BvxC47Ry1lwIijXxmZfIUvKqllDYSWLGfbGiAD09x/z/xsCtD0YNcEH9xmLhK3LTlQkJhlxEvVzvQfhYoY+ViqHQT7SZVo1noiVdcgVb47nmHItv9lj5IjG+U3hlDYgE5yJFT3QURZhiA7RGF4t5wPTQi3RRW0U2v080OZnfEEwoAdsiNsR9f6qFt1NonnmPkYEjtsa1ylq3nswvcO4Lpj04xoSFiq06QloVeIcCkE2fGnlM+SAlJP/h4mxytLKWwkcJyTTO0003W/EEp9uuLhBUHtNCL/m4uEQ93/SRumsMzfr0jFBagE8srYXr7speS+ry+SkWNNwhy/kLlV/JnBq+qLzbIQqlxhzLKASft4j6w6hgwDOGlzDuTIfICM34nloy+nlSiq2W1jYCGI1pbyKsJIyGAH6yzdmbvOidAdUiN0zKk6QVHLcERx42PhqkEO+2xjnR8v6Olepny/0dNg1wlhR5DZYVn6d4PZNP8AuuqdkuR5NJuM3PkjLlQxOzkKhDBjGVUszN/1jjgdKzLD+y6hIH5jSk2TjQNHWVkPpX+rmXVx1enAcT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ackerley Tng <ackerleytng@google.com>

Replace raw GCC attribute annotations for unused parameters and alignment
with the standard kernel-style attribute macros provided by the shared
tools compiler header.

No functional change intended.

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 tools/testing/selftests/mm/pagemap_ioctl.c   | 3 ++-
 tools/testing/selftests/mm/protection_keys.c | 4 ++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/mm/pagemap_ioctl.c b/tools/testing/selftests/mm/pagemap_ioctl.c
index 03898b4f6cdab..ae07d91c570ef 100644
--- a/tools/testing/selftests/mm/pagemap_ioctl.c
+++ b/tools/testing/selftests/mm/pagemap_ioctl.c
@@ -7,6 +7,7 @@
 #include <sys/mman.h>
 #include <errno.h>
 #include <malloc.h>
+#include <linux/compiler.h>
 #include <linux/types.h>
 #include <linux/mman.h>
 #include <linux/memfd.h>
@@ -1641,7 +1642,7 @@ static void zeropfn_tests(void)
 	munmap(mmap_mem, mem_size);
 }
 
-int main(int __attribute__((unused)) argc, char *argv[])
+int main(int __maybe_unused argc, char *argv[])
 {
 	int shmid, fd, ret;
 	size_t mem_size, buf_size, i;
diff --git a/tools/testing/selftests/mm/protection_keys.c b/tools/testing/selftests/mm/protection_keys.c
index 42675ab6f4ea0..b7e18afedc445 100644
--- a/tools/testing/selftests/mm/protection_keys.c
+++ b/tools/testing/selftests/mm/protection_keys.c
@@ -70,9 +70,9 @@ noinline int read_ptr(int *ptr)
  */
 #if defined(__powerpc64__) || defined(__aarch64__)
 /* This way, both 4K and 64K alignment are maintained */
-__attribute__((__aligned__(65536)))
+__aligned(65536)
 #else
-__attribute__((__aligned__(PAGE_SIZE)))
+__aligned(PAGE_SIZE)
 #endif
 static void lots_o_noops_around_write(int *write_to_me)
 {

-- 
2.98.0.rc2.307.g244b56dba8-goog



