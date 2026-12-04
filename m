Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02E9E606A69C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 15:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZ+f+vfC
Received: by kanga.kvack.org (Postfix)
	id 13D986B05C5; Fri,  4 Dec 2026 10:29:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 115236B05C6; Fri,  4 Dec 2026 10:29:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F1DA16B05C7; Fri,  4 Dec 2026 10:29:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C01A86B05C5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:29:36 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3EAEB160470
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:29:36 +0000 (UTC)
X-FDA: 85506685152.28.0F2460C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 27EF120004
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:29:33 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YZ+f+vfC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of devnull+ayubjon.amazon.de@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ayubjon.amazon.de@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796398174;
	b=cvkXe++HWNSGW2xmVuMvT4/Ri3rRuIgkaUMehPTGkbC2WUunaU/7pNMNu1D21Yb7Y3TPjx
	NfECiJWHlDU82I8e9ajfUuSB3s8dF7jSWAVqdgg0U9aZcA/bqEvOShbezDfVl9pbdB7HI4
	7JHA6NUfN/jiqMvi4CpYOnsn+qF0hyU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796398174;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yCUcCb1wv4chHk613D9fChENQq8QctHeM2EM2qOP/hg=;
	b=Y/ZlRO8q3ATso/QgF2CiF01XY7WzWy1gIYJA35uRT9AzdXXa+fUm8d6xr8rwCNOweMd2Qg
	zzSCHZZQ4d3tiLS0p+IH9hK0shNpwb32dadNFPu8Qi9ezSjbyNFZuweU83QQdWqIa+tjWI
	xIWfwFSs0PsBPp2kQ6D80jVlkisUNrY=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YZ+f+vfC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of devnull+ayubjon.amazon.de@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ayubjon.amazon.de@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9FEF16302E;
	Fri,  4 Dec 2026 15:29:33 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796398173;
	b=xhqHHNt3DPYUYJsW21UVaIz4+sk4TJ0yLn1xko5drhfGxN6tRQnQThNXOVYRTMZ1trGO
	 VRP3rIJKFWDxCqFoQeiYpSI+fiM9LYHJBSJ1PXVOiTwqldPR8Wy/OnA1DnLaF2jzJD/Za
	 tax95aM+r34p9YelUvOLpfhKXcA2wv64oc+u5vftmcrJWT3DPEHEGldhJrV4UXsbnELr2
	 5HEkwOFnmyE25YMPCXfvBeo3wLlubdrFnqnxZNsa0OPGSlMMW1R5ejUWmcBDicEUyYYyP
	 NxRthM452jv1jQ3141ULWs1umZ9pHc8yH4fpt4xusqkQuGI0NGtBAhgrdKtB7vqZguQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796398173;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yCUcCb1wv4chHk613D9fChENQq8QctHeM2EM2qOP/hg=;
	b=zZ+XciKzEVefSkhlsMO9ybJ79f8FMTmvVBnw02PGrJKk7YEFU0a5L2Nd7PptNo3r/rJY
	 1VF8ubbQnndGKzj993YFiDm20hwZR8x3pLMdUZqI0+/Sb2v0KrAB9XHSQI3MGomN0Y61l
	 xAsa+cAV4Nhg/SuF9WiOTsOLRHbxbQv55ENuxixBy8Kb6kwXx/wqUVlKpwvdGZ70b12qT
	 C7b9apP3PeI8YYjgI9q/qoAVS+MqljGI46MlW+axIsYGnEDORo6XIHqS7owP7MzJEoTjw
	 vAAmJsJUZeqE2+3To94c2Gw0oY7T1chaH8f32E4nHIfGYQZwl0C1GrhTyqCHPBb1f/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 046A61F0092C;
	Fri,  4 Dec 2026 15:29:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398173;
	bh=yCUcCb1wv4chHk613D9fChENQq8QctHeM2EM2qOP/hg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YZ+f+vfC0XJ6Us1ZJVggvEuJ4SGZxAuLGRlyZRlUVxvagIarRA0ADbrfdt07/X+3k
	 tj3np8YUE0QLcOjFweto0vdt6LeYRsSf32ude8MCBcvi0TdPRukZ6kIqsXTt6Iezoq
	 Es0dTY2Rv6FktEEqmOrl0I7i8ISrOaUwB7nnCiXQNynANrTBcqwRfTdbp3rt3mOM/X
	 l+dGEvsosMfZN4rm/C1LnktG2tuQ22Oh15ZjMMPHnsy70l2BhbGx6dBY2FdiZj6kX/
	 Ia6+iazGHBO6LuUFFc082lH9qSRHGY/nNVuJFbXLe4/xVDu3Pca/w10Q80syyC//9x
	 P5jikX5My5e7w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 883614DB9E;
	Fri,  4 Dec 2026 15:29:29 +0000 (UTC)
From: Ayubjon Qosimov via B4 Relay <devnull+ayubjon.amazon.de@kernel.org>
Date: Fri, 04 Dec 2026 15:29:30 +0000
Subject: [PATCH 2/5] resource, kunit: add test cases for
 reserve_memblock_reserved_resources()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-b4-iomem-ev5-v1-2-ccf26a176cf6@amazon.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796398168; l=12566;
 i=ayubjon@amazon.de; s=20261204; h=from:subject:message-id;
 bh=Rej3vNK/DvLfLY27iSWEQQ8jMqdsEwP3MHIOfCJnuV8=;
 b=Nj7ffMk+BjZ05pIuutxQLbbeniUWBp/UHhiXHYwayr040u3RZ0WBoDpfIKC5e4wO3WiQelL9K
 9OCzP+IGX9fCEJLldZVUBvlO0FrTnjJXgT5V2KCmg+q5NxNINgOzG5e
X-Developer-Key: i=ayubjon@amazon.de; a=ed25519;
 pk=KnzbUPrer2U+2wk5baVXtcZeIH2YKoyiwWDGMJt0X8Q=
X-Endpoint-Received: by B4 Relay for ayubjon@amazon.de/20261204 with
 auth_id=1744
X-Original-From: Ayubjon Qosimov <ayubjon@amazon.de>
Reply-To: ayubjon@amazon.de
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 27EF120004
X-Stat-Signature: rggz7bh6sh3eyx1jkt6zzi6e4fdg3sq6
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796398173-961534
X-HE-Meta: U2FsdGVkX18HTzn+3KWzuK++awy3ryDCoWx0kjKw2HhuV7MhpQDfL6Dwwp96uio9s2hrGm/gLHgLqHmzlzAKKJt03xhje43uyvnlW9Aqj7xpn7FkTA1yJJjc9BDh21sTmdWiEKpaKJsoLEp/C4nnUWz6hVky+rS0cMpmKD+edWZe26Yz96BEr+YH3tYHZaIMvArL9/camelql0cC0Umd+0iYVNj4S9jBVVwmMyPGZ/HJuefEd6ZENn7oA9c43guqa1AwB8POk7J7UDGurFK7C4+PuZpkF39Fj5SOuDGWu8qEYY+HUb1CaBg+fIr/1enIiE7CAgdlfZu55udJ79boqmQjckQvgA45M6NKfzgaBkBl2HEP1xLdA9ZCEI2LS1UHljJtpoNPS8gU7/lQ6Tgk8f0o1dWlDFviIU+26esqgr7V4g+qdL0ml/iQGk3GQbD5RuDS3HvAHpHyuNTR+8iudL7/666TNe9VZvQUe4nzsY/YYUCcOQ+4FOOGV+0u69kZNJvpjZxLvEcnDrG9Dx0yeSgTH9XubXttlwAG/SYpKPvUeyz++Wq8hzxYYFoZhX52aVfzoFAevV4TdBQMTBBY3PEzDpnoy5xjBk//60SzFWUwrn6np984j6Q0NxcHQmacI/EFlXZRRxRlL8ltGPqbX0X8usNANiv6WP8ZZAE7tqEzxQ3Bz2ZzVogycnheyQp4UhZCQul5r2eju9Oa+L0sO9UxHmE94YxL8Wh5b83QseKSa2wpcbA+DJaXT5epiQqUbhcnrXYKCJrzMuQXNS3lu72JwmNo3IMfVn77YawkFYk2ndXtc7e/9DhagAnUygzhqd7pSZLcsAx7USk9zDoA2cn1d05wnvnvj/TS4szGeoOOlDFoX4ZZoi5S0iBQfx6NOlchCGFvsg2+ZwOUgqgjgHuPstqW5gQ0J3d97znlH8xfl/IOw+TQYVIKSm2NfUje7ZoFRdnLHerUBjRxobT
 eYKVC3w7
 JWK1P/eh8ovy2vr9uGysTzMwOmTpOhO8s77+ydDZJGZCC6G3ukZLmVMLfpfByoaPErxofzd2AP0SYsg4bs78M56bc8braU9KdXdCROlmYmyb+uJ/wkshe4YqAxHWvQ/B21pf2rxYuS1F7JcER8q4much7ym6X6mmTW7cslJSbGuuPP/iIJ883iy6xKFJJi2BKA2lMmWPvEbS7wqagO5+ItFU0W0EByMb+n/TNtbwbiYPPFrNWAv+oXLyjuczyX3u7pqs/M/cuoHhxOTWq1a7KHYLQmi95F4yZTtp/ynBiX/r70qITkqYZsztLOkCadbAe+fRJ2PR2g5ylF9/AqJ+gjuRXPM5728M8by0tkdUjpS9oLtkSTskIe3JeLAMj2ivst7Hji2TPVbWYpEA8MGYTpjuclwV4jul1/3IWPpmDN9uDkbGCVJGkHYhu/o8FT1F75Mz46hb8bhJBDzHmM0pykJVo3G7p0mxOmmhors+u0qyUs6UNnmFKkXBUF+TZ8yysVsgdp5XMBFJ+2T+U4mV0eyr3zcKFlDpENAa5GnlgXLs0ExgzU2A8H8fw1+jewPWZcZ8j7DLbsW5WgVA30urKlZcaFVjiTJNLpC0XH4UYxHxL2rG/jJOkXQluWI5hwuuNIf22sT6bp50hqRDJ1owHX92a3afN1HUzpMrJ/sqiQLoxerx2xipA1QQS2vmKGWRJDGtsA6aDLau7JtHeb8MyPcJZ+w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ayubjon Qosimov <ayubjon@amazon.de>

The hint that reserve_memblock_reserved_resources() uses must leave the
resource tree exactly as reserve_region_with_split() builds it; it only
changes where each walk starts.

Build the same tree under two identical roots, once with
reserve_region_with_split() and once through
__reserve_region_with_split() with a hint, for ascending ranges, ranges
that overlap pre-existing children, ranges that overlap the hint (as page
rounding produces) and unsorted ranges, and check after each range that
the hint is a child of the root starting no higher than the range. A
second case checks that a range a child already covers moves the hint
onto that child. A third runs the helper's walk on a memblock table of
its own, against the loop the architectures used: memory resources out
of order, a range spanning two of them, a resource no range reaches,
overlapping resources, a pre-existing child, and inverted and wrapping
entries that must be skipped.

For this, __reserve_region_with_split() and the walk,
__reserve_memblock_resources(), are made visible to KUnit through
kernel/resource_internal.h. The functions are __init, so the cases run
in an init-section suite, and only when the test is built in.

Signed-off-by: Ayubjon Qosimov <ayubjon@amazon.de>
---
 kernel/resource.c          |  12 ++-
 kernel/resource_internal.h |  18 ++++
 kernel/resource_kunit.c    | 254 +++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 279 insertions(+), 5 deletions(-)

diff --git a/kernel/resource.c b/kernel/resource.c
index 2b274f30fbde..247c4b56563d 100644
--- a/kernel/resource.c
+++ b/kernel/resource.c
@@ -31,6 +31,9 @@
 #include <linux/string.h>
 #include <linux/vmalloc.h>
 #include <asm/io.h>
+#include <kunit/visibility.h>
+
+#include "resource_internal.h"
 
 
 struct resource ioport_resource = {
@@ -1169,7 +1172,7 @@ int adjust_resource(struct resource *res, resource_size_t start,
 EXPORT_SYMBOL(adjust_resource);
 
 /* Called with resource_lock held; @hint is passed to __request_resource_hint(). */
-static void __init
+VISIBLE_IF_KUNIT void __init
 __reserve_region_with_split(struct resource *root, resource_size_t start,
 			    resource_size_t end, const char *name,
 			    struct resource **hint)
@@ -1261,10 +1264,9 @@ reserve_region_with_split(struct resource *root, resource_size_t start,
 }
 
 /* reserve_memblock_reserved_resources() on the ranges of @type. */
-static void __init __reserve_memblock_resources(struct memblock_type *type,
-						struct resource *res,
-						unsigned int nr,
-						const char *name)
+VISIBLE_IF_KUNIT void __init
+__reserve_memblock_resources(struct memblock_type *type, struct resource *res,
+			     unsigned int nr, const char *name)
 {
 	phys_addr_t r_start, r_end;
 	unsigned int k;
diff --git a/kernel/resource_internal.h b/kernel/resource_internal.h
new file mode 100644
index 000000000000..81a872b48385
--- /dev/null
+++ b/kernel/resource_internal.h
@@ -0,0 +1,18 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _KERNEL_RESOURCE_INTERNAL_H
+#define _KERNEL_RESOURCE_INTERNAL_H
+
+#include <linux/ioport.h>
+
+#if IS_ENABLED(CONFIG_KUNIT)
+/* Exposed for kernel/resource_kunit.c */
+void __reserve_region_with_split(struct resource *root, resource_size_t start,
+				 resource_size_t end, const char *name,
+				 struct resource **hint);
+struct memblock_type;
+void __reserve_memblock_resources(struct memblock_type *type,
+				  struct resource *res, unsigned int nr,
+				  const char *name);
+#endif
+
+#endif /* _KERNEL_RESOURCE_INTERNAL_H */
diff --git a/kernel/resource_kunit.c b/kernel/resource_kunit.c
index 9eeb2b1a85c0..75d7a92a23bb 100644
--- a/kernel/resource_kunit.c
+++ b/kernel/resource_kunit.c
@@ -9,6 +9,11 @@
 #include <linux/string.h>
 #include <linux/sizes.h>
 #include <linux/mm.h>
+#include <linux/slab.h>
+#include <linux/memblock.h>
+#include <linux/pfn.h>
+
+#include "resource_internal.h"
 
 #define R0_START	0x0000
 #define R0_END		0xffff
@@ -305,5 +310,254 @@ static struct kunit_suite resource_test_suite = {
 };
 kunit_test_suite(resource_test_suite);
 
+#if IS_BUILTIN(CONFIG_RESOURCE_KUNIT_TEST)
+/*
+ * The functions below are __init, so these cases run in an init-section suite
+ * and only when the test is built in.  Each case builds the same tree twice,
+ * once the way the architectures used to and once with the hint, and checks
+ * that the two match.
+ */
+struct hint_range {
+	resource_size_t start, end;
+};
+
+/* Frees every child below @root; they are all kmalloc'ed. */
+static void __init hint_free_tree(struct resource *root)
+{
+	struct resource *p = root->child, *next;
+
+	root->child = NULL;
+	for (; p; p = next) {
+		next = p->sibling;
+		hint_free_tree(p);
+		kfree(p);
+	}
+}
+
+struct hint_roots {
+	struct resource *res;
+	unsigned int nr;
+};
+
+/* Runs when the case ends, also after a failed assertion. */
+static void __init hint_cleanup(void *data)
+{
+	struct hint_roots *roots = data;
+	unsigned int k;
+
+	for (k = 0; k < roots->nr; k++)
+		hint_free_tree(&roots->res[k]);
+}
+
+static struct resource * __init hint_alloc_roots(struct kunit *test,
+						 const struct hint_range *mem,
+						 unsigned int nr)
+{
+	struct hint_roots *roots;
+	unsigned int k;
+
+	roots = kunit_kzalloc(test, sizeof(*roots), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, roots);
+	roots->res = kunit_kcalloc(test, nr, sizeof(*roots->res), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, roots->res);
+	roots->nr = nr;
+	for (k = 0; k < nr; k++) {
+		resource_size_t size = mem[k].end - mem[k].start + 1;
+
+		roots->res[k] = DEFINE_RES_MEM_NAMED(mem[k].start, size, "mem");
+	}
+	resource_test_add_action_or_abort(test, hint_cleanup, roots);
+	return roots->res;
+}
+
+/* Request a kmalloc'ed [start, end] named "pre" under @a and under @b. */
+static void __init hint_add_pre(struct kunit *test, struct resource *a,
+				struct resource *b, resource_size_t start,
+				resource_size_t end)
+{
+	struct resource *root[] = { a, b }, *r;
+	int i, ret;
+
+	for (i = 0; i < 2; i++) {
+		r = kzalloc_obj(*r);
+		KUNIT_ASSERT_NOT_NULL(test, r);
+		*r = DEFINE_RES_MEM_NAMED(start, end - start + 1, "pre");
+		ret = request_resource(root[i], r);
+		if (ret)
+			kfree(r);
+		KUNIT_ASSERT_EQ(test, 0, ret);
+	}
+}
+
+static void __init hint_expect_same(struct kunit *test, struct resource *a,
+				    struct resource *b)
+{
+	struct resource *pa, *pb;
+
+	for (pa = a->child, pb = b->child; pa && pb;
+	     pa = pa->sibling, pb = pb->sibling) {
+		KUNIT_EXPECT_EQ(test, pa->start, pb->start);
+		KUNIT_EXPECT_EQ(test, pa->end, pb->end);
+		KUNIT_EXPECT_STREQ(test, pa->name, pb->name);
+		KUNIT_EXPECT_PTR_EQ(test, pb->parent, b);
+		hint_expect_same(test, pa, pb);
+	}
+	KUNIT_EXPECT_NULL(test, pa);
+	KUNIT_EXPECT_NULL(test, pb);
+}
+
+struct hint_case {
+	const char *desc;
+	struct hint_range pre[2];
+	unsigned int npre;
+	struct hint_range r[5];
+	unsigned int n;
+	bool tail;
+};
+
+static const struct hint_case hint_cases[] = {
+	{ "ascending", {}, 0,
+	  { { 0x0000, 0x0fff }, { 0x2000, 0x2fff }, { 0x3000, 0x3fff },
+	    { 0x8000, 0x80ff }, { 0x9000, 0xffff } }, 5, true },
+	{ "pre-existing children", { { 0x1800, 0x27ff }, { 0x6000, 0x6fff } }, 2,
+	  { { 0x1000, 0x1fff }, { 0x2000, 0x3fff }, { 0x5000, 0x7fff },
+	    { 0x6100, 0x61ff }, { 0x8000, 0x8fff } }, 5, false },
+	{ "overlapping the hint", {}, 0,
+	  { { 0x1000, 0x1fff }, { 0x1000, 0x1fff }, { 0x1000, 0x2fff },
+	    { 0x2000, 0x3fff }, { 0x4000, 0x4fff } }, 5, false },
+	{ "unsorted", {}, 0,
+	  { { 0x9000, 0x9fff }, { 0x5000, 0x5fff }, { 0x7000, 0x7fff },
+	    { 0x1000, 0x1fff }, { 0x0000, 0x0fff } }, 5, false },
+};
+
+static void hint_case_desc(const struct hint_case *c, char *desc)
+{
+	strscpy(desc, c->desc, KUNIT_PARAM_DESC_SIZE);
+}
+
+KUNIT_ARRAY_PARAM(hint, hint_cases, hint_case_desc);
+
+static void __init resource_test_hint(struct kunit *test)
+{
+	static const struct hint_range root = { 0, SZ_64K - 1 };
+	const struct hint_case *c = test->param_value;
+	struct resource *a, *b, *hint = NULL;
+	unsigned int i;
+
+	a = hint_alloc_roots(test, &root, 1);
+	b = hint_alloc_roots(test, &root, 1);
+	for (i = 0; i < c->npre; i++)
+		hint_add_pre(test, a, b, c->pre[i].start, c->pre[i].end);
+
+	for (i = 0; i < c->n; i++) {
+		reserve_region_with_split(a, c->r[i].start, c->r[i].end, "r");
+		/* @b is not in the resource tree, so resource_lock is not needed. */
+		__reserve_region_with_split(b, c->r[i].start, c->r[i].end, "r",
+					    &hint);
+
+		/* The hint is a child of @b starting no higher than r[i].end. */
+		KUNIT_ASSERT_NOT_NULL(test, hint);
+		KUNIT_EXPECT_PTR_EQ(test, hint->parent, b);
+		KUNIT_EXPECT_LE(test, hint->start, c->r[i].end);
+		if (c->tail)
+			KUNIT_EXPECT_NULL(test, hint->sibling);
+	}
+	hint_expect_same(test, a, b);
+}
+
+static void __init resource_test_hint_absorbed(struct kunit *test)
+{
+	/* A range that a child covers moves the hint onto that child. */
+	static const struct hint_range root = { 0, SZ_64K - 1 };
+	struct resource *a, *b, *pre, *hint = NULL;
+
+	a = hint_alloc_roots(test, &root, 1);
+	b = hint_alloc_roots(test, &root, 1);
+	hint_add_pre(test, a, b, 0x6000, 0x6fff);
+	pre = b->child;
+
+	__reserve_region_with_split(b, 0x5000, 0x5fff, "r", &hint);
+	KUNIT_ASSERT_NOT_NULL(test, hint);
+	KUNIT_EXPECT_PTR_EQ(test, hint->sibling, pre);
+	__reserve_region_with_split(b, 0x6100, 0x61ff, "r", &hint);
+	KUNIT_EXPECT_PTR_EQ(test, hint, pre);
+	__reserve_region_with_split(b, 0x6200, 0x62ff, "r", &hint);
+	KUNIT_EXPECT_PTR_EQ(test, hint, pre);
+}
+
+static void __init resource_test_memblock_walk(struct kunit *test)
+{
+	/*
+	 * Memory resources out of order: a range spans two of them, no range
+	 * reaches one, one overlaps another, one has a child already, and an
+	 * inverted and a wrapping one must be skipped.
+	 */
+	static struct memblock_region regions[] __initdata = {
+		{ .base = 1 * PAGE_SIZE, .size = PAGE_SIZE },
+		{ .base = 3 * PAGE_SIZE, .size = 2 * PAGE_SIZE },
+		{ .base = 7 * PAGE_SIZE + PAGE_SIZE / 2, .size = PAGE_SIZE / 16 },
+		{ .base = 10 * PAGE_SIZE, .size = PAGE_SIZE / 16 },
+		{ .base = 12 * PAGE_SIZE, .size = 4 * PAGE_SIZE },
+	};
+	static struct memblock_type type __initdata = {
+		.regions = regions,
+		.cnt = ARRAY_SIZE(regions),
+		.max = ARRAY_SIZE(regions),
+		.name = "test",
+	};
+#define P(n) ((resource_size_t)(n) * PAGE_SIZE)
+	static const struct hint_range mem[] __initconst = {
+		{ P(14), P(17) - 1 }, { P(9), P(10) - 1 }, { P(4), P(8) - 1 },
+		{ P(11), P(14) - 1 }, { P(0), P(4) - 1 }, { P(2), P(6) - 1 },
+		{ P(32), P(32) - 1 }, { 0, ~(resource_size_t)0 },
+	};
+#undef P
+	const unsigned int nr = ARRAY_SIZE(mem);
+	phys_addr_t r_start, r_end;
+	struct resource *a, *b;
+	unsigned int k;
+	u64 i;
+
+	a = hint_alloc_roots(test, mem, nr);
+	b = hint_alloc_roots(test, mem, nr);
+	hint_add_pre(test, &a[2], &b[2], 4 * PAGE_SIZE + PAGE_SIZE / 4,
+		     4 * PAGE_SIZE + PAGE_SIZE / 2 - 1);
+
+	/* The loop the helper replaces, on the six valid resources. */
+	for (k = 0; k < nr - 2; k++) {
+		__for_each_mem_range(i, &type, NULL, NUMA_NO_NODE, MEMBLOCK_NONE,
+				     &r_start, &r_end, NULL) {
+			resource_size_t start, end;
+
+			start = max(PFN_PHYS(PFN_DOWN(r_start)), a[k].start);
+			end = min(PFN_PHYS(PFN_UP(r_end)) - 1, a[k].end);
+			if (start > a[k].end || end < a[k].start)
+				continue;
+			reserve_region_with_split(&a[k], start, end, "r");
+		}
+	}
+	__reserve_memblock_resources(&type, b, nr, "r");
+
+	for (k = 0; k < nr; k++)
+		hint_expect_same(test, &a[k], &b[k]);
+	KUNIT_EXPECT_NOT_NULL(test, b[0].child);
+	KUNIT_EXPECT_NULL(test, b[1].child);
+	KUNIT_EXPECT_NOT_NULL(test, b[3].child);
+}
+
+static struct kunit_case __refdata resource_init_test_cases[] = {
+	KUNIT_CASE_PARAM(resource_test_hint, hint_gen_params),
+	KUNIT_CASE(resource_test_hint_absorbed),
+	KUNIT_CASE(resource_test_memblock_walk),
+	{}
+};
+
+static struct kunit_suite resource_init_test_suite = {
+	.name = "resource_init",
+	.test_cases = resource_init_test_cases,
+};
+kunit_test_init_section_suite(resource_init_test_suite);
+#endif /* IS_BUILTIN(CONFIG_RESOURCE_KUNIT_TEST) */
+
 MODULE_DESCRIPTION("I/O Port & Memory Resource manager unit tests");
 MODULE_LICENSE("GPL");

-- 
2.47.3



