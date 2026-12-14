Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16D53606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TWuRSc7J
Received: by kanga.kvack.org (Postfix)
	id BF13F6B05C0; Sun, 13 Dec 2026 21:56:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B53F36B05C2; Sun, 13 Dec 2026 21:56:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9F59D6B05C3; Sun, 13 Dec 2026 21:56:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 67E686B05C0
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:56:24 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8CF7AA01E6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:23 +0000 (UTC)
X-FDA: 85541075046.30.7F43FDB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 77D34180005
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:21 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TWuRSc7J;
	spf=pass (imf06.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797216981;
	b=mQXLy7iN45Tm1fz1iCY9FXgQ8pZjBYIEiWyUCA3Rvy/2cGAXo+eMwInpHsN9s/DTx9HUjv
	6lAOQblZJgnvqc4ZECqMfeJGHdUmywi2i6TTYlwZtE4Fb6/GAgwu7t0bDtErCBmqah392b
	dJ7zYwZzwPuHzsbkqFffz9fx54VrOkY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797216981;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5a/BKid8+DGys8uG34BfH4Lcdu0Lch9A8mkpdsTLXFg=;
	b=uvT60JGZkf0eWr5qu2ZonaQ/Do8rXNiDDQAWtmHdg2DiIFj85uejkLP7CQWaZBKoGAmAIC
	4kNyO072/YcSmEJjMHtvUGuQn44xTfKJiqfLhwmltikbDrQcA+zHYABnnjeKMHSjj+KC/l
	xvX1NtY2ZJIc+W2g1AI/9JUwyvEMUP4=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TWuRSc7J;
	spf=pass (imf06.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 05CB261948;
	Mon, 14 Dec 2026 02:56:21 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216980;
	b=1r/ZbdXBnL0HQqbwoIiHTZsU7DQ4l7H2J55icAoz1cj5WUq0UvzneYBdXK/K+45Hy3jd
	 CGguLb23RQBGWR2Cw4FLolUjqJBSpDXUizU84Ne4IBO0rab5nZcgktB351eppzf9Qt4ZU
	 oOPPuJvjS63WWvuR2KLdX4iaK/xaA96PVeIx2iz/77ECre4dUSL2CUkYV67O2nvqmKkbi
	 wKucD6o7IOOEkgQ+M2q7MgHPHE+2doIkanaJvPd+G5qEzWmBecqb+TZfiX8pxwkXb8f/Z
	 ea/0QubNE+Q0HjVxs4GG7PWinvyI4LS0i095TYCyzjvDvcM7aKpZrEl6ZuUtjTbzHTg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216980;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5a/BKid8+DGys8uG34BfH4Lcdu0Lch9A8mkpdsTLXFg=;
	b=Qcryf9Tik30nKaoYCqz1TuwM9gw4H4/9edoCtcMEmuCYqSVg5tkKbcBftBhjyumjg/so
	 ZlMcjTG+9kHI9VyZKQB/8W/8g4ygFetXQNra/5zRZoqt/jU2mucIerH4E039HoND+2bCx
	 3FaLtuQQ20PHiqXcdmR/lUsv592Q2I9deTtuIN8Dn6qqeQLyxbFdftoCVvPEfeNWaX9kD
	 1vlNCnnv9YSk9ydH7r1A8PK1APPkIvdoetxY5/TiAnmxnwpNA3ZorwLJUeVJyG9j40uuJ
	 o0Yr5S0Hrlh/PAmsSxtPGGvISkWkenxH6yacziBJWD/rKOerGEsTdvi1GmnCDtSpXmg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2D10E1F0157D;
	Mon, 14 Dec 2026 02:56:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216980;
	bh=5a/BKid8+DGys8uG34BfH4Lcdu0Lch9A8mkpdsTLXFg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TWuRSc7JAs3OBIlBR+0HQf2893u6KBcUobwXpEZoQXhedpol9553n4Or6bFDOZ8hq
	 ArF3iW0ayaadBak18KNkxneuuIcj5ZADLQ5c87bUb4duIyV5IusE2viTtQKMBuq59O
	 819/OSCt9D8tmrOyMTidHSLdpkL3/TMS0JsojhLfRgMs9lH1GhdQmb8MlPkQ9uJxk2
	 1rI3Ewwda1yjvADwI2C4uWMf9mnsWSLoBHTV6dl9PNAtvir1A2Eql9KM7fleiABoGM
	 jJMBEI7XYWISTGSXxNN3FPRVtLtbbJwPBl/wlt11hv24MPU+HhnP8M9QwB7Awjd+n2
	 mSFskmy8WY8ZQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 747C2538D2;
	Mon, 14 Dec 2026 02:56:15 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:22 -0800
Subject: [PATCH RFC 21/21] selftests/mm: add shared unreserved allocation
 rollback HugeTLB test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-hugetlb-accounting-v1-21-643564f4f9c6@google.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
In-Reply-To: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Aveline Noir <jm5905938@gmail.com>, 
 Chris Mason <mason@kernel.org>, David Carlier <devnexen@gmail.com>, 
 Gregory Price <gourry@gourry.net>, Hanxiang Xu <xuhx@hust.edu.cn>, 
 Hongfu Li <lihongfu@kylinos.cn>, Jianyue Wu <wujianyue000@gmail.com>, 
 Jinmeng Zhou <zhoujinmeng@bytedance.com>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 Josef Bacik <josef@toxicpanda.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Kaitao Cheng <kaitao.cheng@linux.dev>, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 Lance Yang <lance.yang@linux.dev>, Lisa Wang <wyihan@google.com>, 
 Usama Arif <usama.arif@linux.dev>, Wupeng Ma <mawupeng1@huawei.com>, 
 Zhao Li <enderaoelyther@gmail.com>, Ackerley Tng <ackerleytng@google.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=4681;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=qng4m21QVu1y8WQHADOkOQD6kRdjNr7zP/v0INc7m/w=;
 b=6FQxCDr8AT3A42o8Lt/OSWJyRnhaR2s/tyXd3k9MSt/inUHT+d27r2YPLD5KI650sHo9j021a
 YnBVrANJ0vzCXrncV35xcWSIYpRRvnEl4WEMOD6y3X9bF53pqv/hrzp
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 77D34180005
X-Rspam-User:
X-Stat-Signature: d7h66m6wmq8zh1txy3kjdh867ubdgo3r
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797216981-122462
X-HE-Meta: U2FsdGVkX191wel0ZGbXBkNBcWUPe3jzqRlsEqBiqbh2sTeVZcvzkyyNSnU2oK3zEZ3jqdrV4P5E0ZAtFI4oI0i8dQ9++yg2JMTqI7LJ7tHov+aAVCW/9dfNsWzvRXD7VDfleGfhTVeunlMGQioYvjIOY3Hj7ICEqaUvx9bn+KNG0advla7vtHOYp4HOHWRU+CruB3mOhlZhDad/ngckaChlydKLV5fAmlE5viRtN+dDYP4n0SvPWTmGINhnufUc6uNQU11VWqQOyXH2ZZBvd5UQ3Mo/CwUZISD40zF2ZZQIAx7llzfZfpeOL7zNvAybkAOGFES/eV4Jz9g4t0Hi36H0FzAGyH0FheL4Z+cyaaDYM7/OQ61OOS/Uko7QOpcTh9MqG9NWD33afyYuqRuRRNP2dHlSNGZyaAChdzLYCqR2tg6gqOd7nsG4kBrlYFKOnNHGR0z1ES/UedPNWeLW1wiQ2HiFW+BlYXTD8T+6OdI7IR4iXT+SglWEEZxnkxYj7uk0ULLQTw2l4sSo4+op0ZXad81SbR645+Xv1xy24r/oWXMtBdjZBzJUE9hFwksPvge7jvzDdn9eKxSZkre1Eyhzx+kvZh100XpaaS5+HXw2tKJC9vwVm4DjwM9qd9YsMMOWNd73aWc09QyAOQMuRvAc2sDwvU6K08dDiO32BVWODhp7/nmhZSeH7IZ7u65L0IiHvSTWBiYoUaKeJe4J5olGG4XpWMQ7WJkr2uFa40dC/zyuO+cFBzvGCuc0yF9guaKwZsZA4r2DN71XH/yYZ2JllZ8oVxYF1C3+dXJW2z2dM5aRzFmGpI39LXDYifHWkrPYvtJZ+sMOJ0ldf2F47W9yuy0I8oCllvCEHj3biY89WobW/IVyo81+gmRC30xRB9BAmS6hUV6tQ6ku+Y0xWRWhqcRv4U+qJz80/AYZ2fxyOY3jgAN7Hn6m8tlb00xyRjbeYaqyYaQuC5x/lGN
 CAIotXwE
 8fdqJ8pEj3zFGeVTIWDNrNF7F/AhiN4/WzhjhrdZxdbe9ZUfaH4x+ezvMR2Bo/5G/g8vzESdmHlRpFEaNi+0XOWNibMx+gq84XXjxcAo14nzhwTAIb/Lmx+SNuLyqim4z4+gck8sQD0Zri7UpxWxGNpI/MBH8s9/X98TZcZGoUD/YZxpdTLtwvje/QgWY2+AuWqbOaItLo3UIMVyoyXG3axI8RK1wAGNNZqMJ45SiblOhYKGjVCo/MlF9dfYT9byr3Xq9Ndzrt0DA/NQiPdINN/4gIBqjsAHrO6uPAw5TKXcatqMCQsz+3GKJcvf+awlsKtoDlwqcpNhcZdlM6K/8ePAiFh6lhy7hEIrUWmwzalnzfcZ0J0xgolWm2I3+gppsAwo6ZI5QStbhB50zQER/sTlpQ8vlXvC4VpKpZySY3CE73tRTOxaPKzHDpbyFKhkVT6g1VB/iGOuc89xl31F4JJQgLzNZEvG6bGdYYJr/qwLvLLQ2FI6ZWjHgNRcE1x4PdpA/Ui0SoCjXNPHQZnV/mFr6yDulnxkZ22xz2+zxWi5gM13TFpOD87bBqA3kbNh6hhKZ6bY/+xRM7VGY1imODtSURCX/YNbgVf4lDErmxkLsPGTOVot7XhBVGN8yUcD/MB8PBfAUT8FsKQrKAlHrFvb3b+fFs91S+w8Iv/QBZ4Bfq5LbWiyMaVl+33stbTPoC6ZInadEEJ3R2QbUW97ju/Cdeo1uhXkdWsbkbbQ7vpsMyX73TzecFtxjZ+02G24VQ9JJNsm2Cv700p79ZMoMJ29t/GrulvsvYWwRs7HrMBYeBQXlZGhIG5znfU1BM866c359WqpUVh4nQufeTzpU9YEKMhqFbMrqHsmg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ackerley Tng <ackerleytng@google.com>

When an unreserved shared mapping allocates a hugepage using a subpool
minimum reservation and then fails before instantiating the page, the
error path removes the reservation map entry while leaving the
restore-reserve flag set on the folio. Freeing the folio then
increments the global reservation count without returning the page to
the subpool, draining subpool minimum reserves and leaking subpool
usage and global reservations that survive unmount.

Add a deterministic test across all five subpool variants that maps an
unreserved shared file, registers it with userfaultfd, triggers failing
copy operations with an invalid source address to exercise allocation
rollback, and verifies that kernel counters match the reference model
before and after unmount.

Suggested-by: Gregory Price <gourry@gourry.net>
Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Ackerley Tng <ackerleytng@google.com>
Cc: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Link: https://lore.kernel.org/all/20261208-hugetlb_fixes_2-v3-4-c58829b0625c@kernel.org/
---
 .../testing/selftests/mm/hugetlb_accounting_test.c | 78 ++++++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index fb74cd88ed98c..c8d5648203238 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -6,16 +6,20 @@
  */
 #define _GNU_SOURCE
 #include <errno.h>
+#include <fcntl.h>
 #include <linux/compiler.h>
 #include <linux/magic.h>
+#include <linux/userfaultfd.h>
 #include <mm/hugepage_settings.h>
 #include <pthread.h>
 #include <stdbool.h>
 #include <stddef.h>
 #include <stdlib.h>
 #include <string.h>
+#include <sys/ioctl.h>
 #include <sys/mman.h>
 #include <sys/stat.h>
+#include <sys/syscall.h>
 #include <sys/vfs.h>
 #include <unistd.h>
 
@@ -1030,4 +1034,78 @@ TEST_F(accounting, private_unreserved_alloc_rollback)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Test failed unreserved allocation rollback on a MAP_SHARED|MAP_NORESERVE
+ * mapping. A failing UFFDIO_COPY (invalid src) allocates a folio from the
+ * subpool minimum reserve and rolls it back via restore_reserve_on_error();
+ * rollback must return the reservation to the subpool rather than leaking a
+ * global reservation or subpool usage.
+ */
+TEST_F(accounting, shared_unreserved_alloc_rollback)
+{
+	struct uffdio_register uffd_reg = { 0 };
+	struct uffdio_copy uffd_copy = { 0 };
+	struct uffdio_api uffd_api = { 0 };
+	char file_path[128];
+	long nr_rollbacks;
+	void *addr;
+	long uffd;
+	long i;
+	int fd;
+
+	uffd = syscall(__NR_userfaultfd, O_CLOEXEC | O_NONBLOCK);
+	if (uffd < 0)
+		SKIP(return, "userfaultfd not available");
+
+	uffd_api.api = UFFD_API;
+	ASSERT_EQ(ioctl(uffd, UFFDIO_API, &uffd_api), 0);
+
+	ASSERT_EQ(kernel_mount_subpool(&self->ksys, variant->min_hpages,
+				       variant->max_hpages), 0);
+	ASSERT_EQ(action_create_subpool(&self->sys, variant->min_hpages,
+					variant->max_hpages), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	snprintf(file_path, sizeof(file_path), "%s/shared_rollback",
+		 self->ksys.spool->mount_dir);
+	fd = open(file_path, O_CREAT | O_RDWR, 0600);
+	ASSERT_GE(fd, 0);
+	ASSERT_EQ(ftruncate(fd, (off_t)self->hpage_size), 0);
+
+	addr = mmap(NULL, self->hpage_size, PROT_READ | PROT_WRITE,
+		    MAP_SHARED | MAP_NORESERVE, fd, 0);
+	ASSERT_NE(addr, MAP_FAILED);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	uffd_reg.range.start = (unsigned long)addr;
+	uffd_reg.range.len = self->hpage_size;
+	uffd_reg.mode = UFFDIO_REGISTER_MODE_MISSING;
+	ASSERT_EQ(ioctl(uffd, UFFDIO_REGISTER, &uffd_reg), 0);
+
+	/*
+	 * Trigger enough failed allocations to drain the subpool minimum
+	 * floor if rollback fails to return subpool reserves.
+	 */
+	nr_rollbacks = variant->min_hpages > 0 ? variant->min_hpages : 1;
+	for (i = 0; i < nr_rollbacks; i++) {
+		uffd_copy.dst = (unsigned long)addr;
+		uffd_copy.src = 0;
+		uffd_copy.len = self->hpage_size;
+		uffd_copy.mode = 0;
+		ASSERT_EQ(ioctl(uffd, UFFDIO_COPY, &uffd_copy), -1);
+		ASSERT_EQ(errno, EFAULT);
+		ASSERT_KERNEL_MATCHES_MODEL();
+	}
+
+	ASSERT_EQ(close(uffd), 0);
+	ASSERT_EQ(munmap(addr, self->hpage_size), 0);
+	ASSERT_EQ(close(fd), 0);
+	ASSERT_EQ(unlink(file_path), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	ASSERT_EQ(kernel_umount_subpool(&self->ksys), 0);
+	ASSERT_EQ(action_remove_subpool(&self->sys), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+}
+
 TEST_HARNESS_MAIN

-- 
2.56.1.987.g2ec0ab4260-goog



