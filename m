Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1ADF1606A329
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFzmR7f5
Received: by kanga.kvack.org (Postfix)
	id 3671E6B05C4; Sun, 13 Dec 2026 21:56:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 316166B05C6; Sun, 13 Dec 2026 21:56:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1947C6B05C5; Sun, 13 Dec 2026 21:56:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8CE0C6B05C3
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:56:25 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E99B3160111
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:24 +0000 (UTC)
X-FDA: 85541075088.08.47BF2C5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id AB0224000A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:22 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TFzmR7f5;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf12.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797216982;
	b=qXT6BdecNAXsmS+wkGM433NVq40aKzO5wF2UyoEYSI0e80rj3RcQsBGyzcfR9EUtbXxYTK
	/zLd9jvCTs6eG2IKN//h0hRgZ2oUqCA7h4LuaIHGXH11sOXqDKnDD9FNWZvKU7+YhazxWb
	awbtag+CSn+6wgBVJCnvBXrYICGN4Fs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797216982;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tqZmiGIXyJ9HoSHA9gq3UrouLds6pFq5Lh2coeYPzmg=;
	b=Xwrv2/M8nuF5DujjZJQORHRSlG+VxfxMMVl8lL6gcRLHc6JquUneILuQUFXoClJBi6MiFf
	HXKVzvO3oPa/4Mvq7VZrg/3QQrWkawzCjJmbkJkX8mc3eucf+ge6p2aRIZwRF5kbtngYT0
	5uFm4A8Wc6qPBVvyNyxV+KErXo57Iow=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TFzmR7f5;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf12.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 00A8843935;
	Mon, 14 Dec 2026 02:56:22 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216981;
	b=zK7SPMPYE5FOHj9qtsfT4qcdAo21KWOGJ+DhJMIY3CRKNQxfwEjesW9VTmbQ8fW09oi7
	 GEk9Q74xWSqg6vrx2wtwiplIKiMMlDKLzCvtmEVkDrpLr77qo7+UwJkrZLfh2sO3xOOhT
	 kzwF0gw65dq4QwtwHpTtF239BW7OuYLwpqCRDyYiM1TYf2nf2EIMnNmg1Y7TxAlSEd2DF
	 58qsXhC+rWj4GXSmDR0YlCRlIXpGigvizujrSUOySQEMDprCKF/2EFhq7a6tB4xR4SYmK
	 fkubodrcPqNr+2ERc9GJMXCDFghEovszLvb6GRvAGV8wABzJ0iNcLlECjTR2M84asqA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216981;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tqZmiGIXyJ9HoSHA9gq3UrouLds6pFq5Lh2coeYPzmg=;
	b=3cLdCtW3UOhzCzNQwlaWm3W4CNAeXPZV3rrMALLVTXP81B9oa4rI+C8oDNCRTuM96GwO
	 wNW0b2g+LHUormzMnT3hje8NpgNXohExD7y8Lie98vExuO5bJ0K8OLJYXyQvcrc4Q2Dpf
	 lSRscLlaImCfLDZ+A/1uY7wO8my56a8kwt/oM7B/XmayXi5U2bCjthLfzHzD3qCPnRYTz
	 BKrPcDhS6YKz/vVkIBnrM06wc2gAwz6aG2OsxfRgm04RKMN8czvprYbqZpv9Hr3kxssmm
	 7UXwVLgEnB1QS6uNsvbyPd9aBnZtwZLnsJCIvzwVsZ6iJA7ulLtictE5+xnETHfbwmw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C8FD81F0180B;
	Mon, 14 Dec 2026 02:56:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216981;
	bh=tqZmiGIXyJ9HoSHA9gq3UrouLds6pFq5Lh2coeYPzmg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TFzmR7f5wLBDDiMO3JndGB0H5XS2PW7R0uRX80PWNYR+aYYVoYFcPplOA5d7gfSov
	 R9egTBfKRBC5l+LwHFdhoPP1x3vy3CrXURfKOxkAwdYeLtudsyUBZL2w/IEEvog29I
	 LeWUmrGMPKzlCnSdlZ4IHPUHXWNtEaVxYQek70kCEJ9U9dqN2qeCqqOApJoISsAFS/
	 6aXEW0bbfR1vWCt2+dWOiRzhI9u8yiRFB0VpwB/ea5V/qU3Uw/JVofCQ2KRzG865kY
	 1AFbhW4qUfVmLlr/aui3H+mf9xG9jwGntrq28z0YpZISVgifKm+KnWMVCDgdCF04sR
	 wJABvEvUtZxIQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D0C19538C6;
	Mon, 14 Dec 2026 02:56:14 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:19 -0800
Subject: [PATCH RFC 18/21] selftests/mm: add unallocate-to-reserve HugeTLB
 test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-hugetlb-accounting-v1-18-643564f4f9c6@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=11105;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=CkatTWVeaWLQkojLxazLVzSg6zU1TvRkaXvcO6+8Rb8=;
 b=4GEjTYNMW8yLeTss9wB78yEhpBpsmdpKYlb4ZaZeUL2cO4nzx6vDR/udJGj53+eycqWbjIqTP
 P7UbCzk8P//BQkP+tpn4ibvTRDR7Vu/mL2JFq+E/+znifxhrW6eP3t+
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: bi65t37g7iiim8uhrc9syhfahb1dc7wf
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: AB0224000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1797216982-735703
X-HE-Meta: U2FsdGVkX1+ZE5tMrI/KH2Ls3wgCj+Hsqd/K7GYKUwMKANMY+doUq66Px1JBqJ2EYi3tQsdrtBb5vJ3hSeNtBS9gCG79NnXojfdOoTBdcDtrpfM8ZkqkKZe/11BX7DOu2AD8xQkf3JJavjQTVsV21kkLj243YfJ1Ny8bAWzffv9aZFGIWjUIxCLGbxIkRU2fN+VIyIUEJl6zwekOPR2un8wSgMgGhvqWA+vcbEUHhp/CEEPX2VoExTDDz6u/abgHXDgFlgrWz9DCcOoh62E2oMf7T97Ud4wnWTheLkqtqIYEbDnDY7Zph75WYsRwm24o5zqe0x1BaquM2XiJGZ6wDlGxwvoEkpnQae2WVaGyuccnrL4L9HvyrrnxDwxxTG0wqYhVArjIqyXIuAVALgzGHBzKKKnIjp7NMBDluQkX/YcCMnSFeQ7rbJ8mOkRXx98OUPOEGgmAOpo96cN4dWb9KEe6dgCYRaszktUXQ1iPeYYXa8W3Gvwowi7NoQ4voDbuvU6epGG78YDGM0FUm+g+AVklzsX2QBFtpSAtw1eAdvbWg8nc0jbt4KxQ32l8AkiiHDgpqMzKxc28JdiGH9OOXfprN6BfxWWyQnJRmB5VusaF1RSsVLmiKFpA9KdjIYNpIDgRTgQ6u98Xf5fEbkSGf6cpI24kve62LkLfv7Al+kRxt4USB/5/47ZZQeripvR7hnQPupqbSJ2Y9H7jIJfoM+kxUAM9qeKRxG10dPNKT9nJR4jEcZOj/xOndHZ0zDCWIyV+5UPXx8hyMNjP/rafKsoKlLeqnzUobqyMRNZxmCFFOW89krnaPTbVB8lU3dFMWt6b32OtMsCHzNs/JbJ6PRSqRAgsdr+R3UgGAG2eggoWkotcLfNVTI58xd5RppbVJfHPPGIahSMRfsk3pbL09WIVnkZ4KR4C3OuqnccGSfpkOReTHi4JvuTNau3o+JI08WjRPgEtkE4Lc9J3sVo
 qhk0aCT7
 2c+d8wJvNMK7cVWy12gWNrZYf0ySKnXIs6WehAFnTOBYCumfQ+iWyy3vzCEEynmqPOOn/FtEwDYSvEtY+9NbSLw1qWy/0d76WNtrTP3lgDohYMg10uJMBIfuASgcEQlJqf/88q46hNDKl//77lV2D2kfR8p+Hf2M82Mtn7D32kTbghQzYmap/6KiPqXvwc+fvZOqE8RmQIu5l7elm++fyiADXCNrQG385hdzYPiiDd8malNfIdAk5jDZkj4trZTnRK23NDEmvbCblgVakEqtnawCg0GUDmViMaqMuxfhwY821Jn2fZeqS3fv4WOf69slF3PLlDCG2WdMwRffAXipBWpM7BrfpZSeSg09RST38iKmhl25TjOyhFc2ltEVsgZF+ccYJxJ2UabtzGQPJi9vGFsHkIKWEGfsFQJ7Nv0Rf3UTBQCaUGn9TFMA/Qgo/GmCVgkpReSwmsM08CiMZYg7EuMJ2kPHLhWdXouMPMCz3dcVzcPSjvSKz+zRrvP2C/iFTnm9sALnkXWI99LX4AaQ6KYkmtRGR6aoIy02L/lQSC0deTjnnayPnHtCLwZWECiog1kjtZ8dzW13xP91oG8qe9euztEENC2xxVnwe9WtXCHtgQ9EnGO5yYHUryhfuPcWPvDHZmF0dqnu6/Fect45+soXK7V/YKl+PJwycUcQBm5yINFoY3nXVzeMyWuOw+DprMvvz9WjKrUaSdsQsWRZ1saperJ9EVRMsdFO6tNpdI8lHzcdcmPa/Up+gKLTHpLDEEBBnAz7pJTYDqbc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ackerley Tng <ackerleytng@google.com>

Distinguish shared and private mappings in the reference model and
kernel helpers, and support unallocating private pages back into
mapping reservations.

Add a test across all five subpool variants verifying that
unallocating an unpinned private folio restores its reservation back
into the mapping, allows re-faulting from that restored reservation,
and releases the restored reservation cleanly on mapping teardown.

Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Ackerley Tng <ackerleytng@google.com>
Link: https://lore.kernel.org/all/20261116-fixes_hugetlb-v2-14-4dd9e94ea9ac@kernel.org/
---
 .../selftests/mm/hugetlb_accounting_kernel.c       | 71 ++++++++++++++++++----
 .../selftests/mm/hugetlb_accounting_kernel.h       |  4 ++
 .../selftests/mm/hugetlb_accounting_model.h        | 46 +++++++++++++-
 .../testing/selftests/mm/hugetlb_accounting_test.c | 50 ++++++++++++++-
 4 files changed, 156 insertions(+), 15 deletions(-)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_kernel.c b/tools/testing/selftests/mm/hugetlb_accounting_kernel.c
index ec57a9fae0733..4c31e35e8d4ad 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_kernel.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_kernel.c
@@ -198,26 +198,31 @@ int kernel_umount_subpool(struct kernel_system_state *ksys)
 	return 0;
 }
 
-int kernel_create_resv_map(struct kernel_system_state *ksys)
+static int __kernel_create_resv_map(struct kernel_system_state *ksys,
+				    bool shared)
 {
 	struct kernel_resv_map *rm;
 
-	if (!ksys->spool || !ksys->spool->mounted || ksys->rm)
+	if (ksys->rm || (shared && (!ksys->spool || !ksys->spool->mounted)))
 		return -EINVAL;
 
 	rm = calloc(1, sizeof(*rm));
 	if (!rm)
 		return -ENOMEM;
 	init_pin_pipes(rm->pin_pipes);
+	rm->shared = shared;
+	rm->fd = -1;
+
+	if (ksys->spool && ksys->spool->mounted) {
+		snprintf(rm->file_path, sizeof(rm->file_path), "%s/testfile",
+			 ksys->spool->mount_dir);
+		rm->fd = open(rm->file_path, O_CREAT | O_RDWR, 0600);
+		if (rm->fd < 0) {
+			int err = -errno;
 
-	snprintf(rm->file_path, sizeof(rm->file_path), "%s/testfile",
-		 ksys->spool->mount_dir);
-	rm->fd = open(rm->file_path, O_CREAT | O_RDWR, 0600);
-	if (rm->fd < 0) {
-		int err = -errno;
-
-		free(rm);
-		return err;
+			free(rm);
+			return err;
+		}
 	}
 
 	rm->mapped_addr = MAP_FAILED;
@@ -225,6 +230,16 @@ int kernel_create_resv_map(struct kernel_system_state *ksys)
 	return 0;
 }
 
+int kernel_create_resv_map(struct kernel_system_state *ksys)
+{
+	return __kernel_create_resv_map(ksys, true);
+}
+
+int kernel_create_resv_map_private(struct kernel_system_state *ksys)
+{
+	return __kernel_create_resv_map(ksys, false);
+}
+
 int kernel_destroy_resv_map(struct kernel_system_state *ksys)
 {
 	struct kernel_resv_map *rm = ksys->rm;
@@ -276,15 +291,19 @@ int kernel_reserve_pages(struct kernel_system_state *ksys, long nr_pages)
 	struct kernel_resv_map *rm = ksys->rm;
 	size_t new_size;
 	void *addr;
+	int flags;
 
-	if (!ksys->h || !rm || rm->fd < 0 || nr_pages < 0)
+	if (!ksys->h || !rm || (rm->shared && rm->fd < 0) || nr_pages < 0)
 		return -EINVAL;
 	if (nr_pages == 0)
 		return 0;
 
+	flags = rm->shared ? MAP_SHARED : MAP_PRIVATE;
+	if (rm->fd < 0)
+		flags |= MAP_ANONYMOUS | MAP_HUGETLB;
+
 	new_size = rm->file_size + (size_t)nr_pages * ksys->h->hpage_size;
-	addr = mmap(NULL, new_size, PROT_READ | PROT_WRITE, MAP_SHARED,
-		    rm->fd, 0);
+	addr = mmap(NULL, new_size, PROT_READ | PROT_WRITE, flags, rm->fd, 0);
 	if (addr == MAP_FAILED)
 		return -errno;
 
@@ -492,3 +511,29 @@ int kernel_unpin_detached_pages(struct kernel_system_state *ksys, long nr_pages)
 
 	return 0;
 }
+
+int kernel_unallocate_to_reserve(struct kernel_system_state *ksys,
+				 long nr_pages)
+{
+	struct kernel_resv_map *rm = ksys->rm;
+	long unpinned;
+	long release;
+	size_t len;
+	size_t off;
+
+	if (!ksys->h || !rm || rm->shared || rm->mapped_addr == MAP_FAILED ||
+	    nr_pages < 0 || nr_pages > rm->allocated_pages)
+		return -EINVAL;
+	if (nr_pages == 0)
+		return 0;
+
+	off = (size_t)(rm->allocated_pages - nr_pages) * ksys->h->hpage_size;
+	len = (size_t)nr_pages * ksys->h->hpage_size;
+	if (madvise((char *)rm->mapped_addr + off, len, MADV_DONTNEED) < 0)
+		return -errno;
+
+	unpinned = rm->allocated_pages - rm->pinned_pages;
+	release = nr_pages < unpinned ? nr_pages : unpinned;
+	rm->allocated_pages -= release;
+	return 0;
+}
diff --git a/tools/testing/selftests/mm/hugetlb_accounting_kernel.h b/tools/testing/selftests/mm/hugetlb_accounting_kernel.h
index 111fbed82e5a7..31021d689d71b 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_kernel.h
+++ b/tools/testing/selftests/mm/hugetlb_accounting_kernel.h
@@ -22,6 +22,7 @@ struct kernel_resv_map {
 	size_t mapped_size;
 	size_t file_size;
 	void *mapped_addr;
+	bool shared;
 	int fd;
 };
 
@@ -51,6 +52,7 @@ int kernel_mount_subpool(struct kernel_system_state *ksys,
 int kernel_umount_subpool(struct kernel_system_state *ksys);
 
 int kernel_create_resv_map(struct kernel_system_state *ksys);
+int kernel_create_resv_map_private(struct kernel_system_state *ksys);
 int kernel_destroy_resv_map(struct kernel_system_state *ksys);
 
 int kernel_reserve_pages(struct kernel_system_state *ksys, long nr_pages);
@@ -64,5 +66,7 @@ int kernel_pin_pages(struct kernel_system_state *ksys, long nr_pages);
 int kernel_unpin_pages(struct kernel_system_state *ksys, long nr_pages);
 int kernel_unpin_detached_pages(struct kernel_system_state *ksys,
 				long nr_pages);
+int kernel_unallocate_to_reserve(struct kernel_system_state *ksys,
+				 long nr_pages);
 
 #endif /* _HUGETLB_ACCOUNTING_KERNEL_H */
diff --git a/tools/testing/selftests/mm/hugetlb_accounting_model.h b/tools/testing/selftests/mm/hugetlb_accounting_model.h
index 58bbdea76d014..f0ee9e00038da 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_model.h
+++ b/tools/testing/selftests/mm/hugetlb_accounting_model.h
@@ -54,6 +54,8 @@ struct model_resv_map {
 	long allocated;
 	/* Subset of allocated folios pinned via get_user_pages / vmsplice. */
 	long pinned;
+	/* True for MAP_SHARED / file mappings, false for MAP_PRIVATE. */
+	bool shared;
 };
 
 struct model_hstate {
@@ -295,7 +297,8 @@ static inline int action_remove_subpool(struct model_system_state *sys)
 }
 
 /* Mirrors opening a hugetlbfs file or creating a resv_map in VMA. */
-static inline int action_create_resv_map(struct model_system_state *sys)
+static inline int __action_create_resv_map(struct model_system_state *sys,
+					   bool shared)
 {
 	struct model_resv_map *rm;
 
@@ -306,10 +309,21 @@ static inline int action_create_resv_map(struct model_system_state *sys)
 	if (!rm)
 		return -ENOMEM;
 
+	rm->shared = shared;
 	sys->rm = rm;
 	return 0;
 }
 
+static inline int action_create_resv_map(struct model_system_state *sys)
+{
+	return __action_create_resv_map(sys, true);
+}
+
+static inline int action_create_resv_map_private(struct model_system_state *sys)
+{
+	return __action_create_resv_map(sys, false);
+}
+
 /*
  * Mirrors evict_inode() or hugetlb_vm_op_close(): frees allocated folios and
  * releases unconsumed reservations upward.
@@ -546,4 +560,34 @@ static inline int action_unpin_detached_pages(struct model_system_state *sys,
 	return 0;
 }
 
+/*
+ * Unallocates folios from a MAP_PRIVATE mapping back into @sys->rm (mirroring
+ * MADV_DONTNEED): unpinned folios are freed and restore their reservation back
+ * into @sys->rm; pinned folios are detached without restoring reservations.
+ */
+static inline int action_unallocate_to_reserve(struct model_system_state *sys,
+					       long nr_pages)
+{
+	struct model_resv_map *rm = sys->rm;
+	long unpinned;
+	long release;
+
+	if (!rm || rm->shared || nr_pages < 0 || nr_pages > rm->allocated)
+		return -EINVAL;
+	if (nr_pages == 0)
+		return 0;
+
+	unpinned = rm->allocated - rm->pinned;
+	release = min(nr_pages, unpinned);
+	if (release > 0) {
+		rm->allocated -= release;
+		sys->h->allocated -= release;
+		if (sys->spool)
+			sys->spool->allocated -= release;
+		rm->available += release;
+	}
+
+	return 0;
+}
+
 #endif /* _HUGETLB_ACCOUNTING_MODEL_H */
diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index 5e5cf51ac4d75..c32bdef856419 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -116,7 +116,7 @@ static void assert_kernel_matches_model(struct __test_metadata *_metadata,
 		}
 	}
 
-	if (ksys->rm && ksys->rm->fd >= 0 && sys->rm) {
+	if (ksys->rm && ksys->rm->fd >= 0 && sys->rm && sys->rm->shared) {
 		struct stat st;
 
 		ASSERT_EQ(fstat(ksys->rm->fd, &st), 0);
@@ -858,4 +858,52 @@ TEST_F(accounting, shared_pin_outlives_umount)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Test unallocating an unpinned private folio back into its mapping
+ * reservation, verifying that the restored reservation can be re-faulted
+ * and that mapping teardown releases a restored reservation cleanly.
+ */
+TEST_F(accounting, unallocate_to_reserve)
+{
+	ASSERT_EQ(kernel_mount_subpool(&self->ksys, variant->min_hpages,
+				       variant->max_hpages), 0);
+	ASSERT_EQ(action_create_subpool(&self->sys, variant->min_hpages,
+					variant->max_hpages), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	ASSERT_EQ(kernel_create_resv_map_private(&self->ksys), 0);
+	ASSERT_EQ(action_create_resv_map_private(&self->sys), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	ASSERT_EQ(kernel_reserve_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_reserve_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+	ASSERT_EQ(kernel_allocate_reserved_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_allocate_reserved_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Unpinned unallocate-to-reserve restores reservation to resv_map. */
+	ASSERT_EQ(kernel_unallocate_to_reserve(&self->ksys, 1), 0);
+	ASSERT_EQ(action_unallocate_to_reserve(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/*
+	 * Re-fault from the restored reservation and unallocate again so
+	 * teardown directly tests releasing a restored reservation.
+	 */
+	ASSERT_EQ(kernel_allocate_reserved_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_allocate_reserved_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+	ASSERT_EQ(kernel_unallocate_to_reserve(&self->ksys, 1), 0);
+	ASSERT_EQ(action_unallocate_to_reserve(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	ASSERT_EQ(kernel_destroy_resv_map(&self->ksys), 0);
+	ASSERT_EQ(action_destroy_resv_map(&self->sys), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+	ASSERT_EQ(kernel_umount_subpool(&self->ksys), 0);
+	ASSERT_EQ(action_remove_subpool(&self->sys), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+}
+
 TEST_HARNESS_MAIN

-- 
2.56.1.987.g2ec0ab4260-goog



