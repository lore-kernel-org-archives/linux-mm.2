Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D89B606D8E7
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foNEx64E
Received: by kanga.kvack.org (Postfix)
	id 9D7856B05E0; Fri, 18 Dec 2026 14:19:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 961C16B05E1; Fri, 18 Dec 2026 14:19:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 73FB06B05E2; Fri, 18 Dec 2026 14:19:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3F2E16B05E0
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:19:50 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E06AE1C4348
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:45 +0000 (UTC)
X-FDA: 85558068330.15.DE475C3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id C9F261A000B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:43 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=foNEx64E;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf19.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797621583;
	b=nPFHgevjgCV/s+EA08uV94qpsuZD94RKcRQUkaDJvUB85P6/Jt4zk+HOY+zY6TPdfKsK8Q
	JlS1sx7VEDgA5pQj6Ss6QsVNUZ8TAd/l9TjOqe7soDfPCtxvDpDIMZVixgap848budY92r
	C5vfC6glz7vD+6/k9Sve3deUOzf+MvU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621583;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0xXQinaj4LaNRX4n65a1KZq/hdPN+2a+P41YmBuQWTM=;
	b=0p+98fjmJWkSoV/ocjfELUmDJV2z/nqSachL3F2qqcQart3XzFfgy3PZUG+26Q65B0tNex
	10AAcO13uWI3O1+M9P8UgA0myLReXBHAOMyznM5eHGkMZFIiIWoMVSCAyJsJjshVEgFA82
	/0xL51aPrrdCpnvAuHJspXMemPnEbjo=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=foNEx64E;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf19.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6D01962E5D;
	Fri, 18 Dec 2026 19:19:43 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797621583;
	b=0fDc+yJuWN8Vm9mWMSMAl3KO/+OrA7gRJdAkZueUAIiDqR9PzTj0oww1rACyap+oXqRI
	 6Wgd8h+10TTjM/msIpc59HzP/YhMSXLasBQ82PyGUo7fiVvLTwqmFCY5eeSQSM37j/66N
	 u7PghNvNpN5HW3ay5p47Eo/DoUGfubtO7V2oR9T4r/Ckx9vONrAal+fd/3zq0uOJxktCe
	 NKyE5tbk7Hgcbn1bvdpv4wPUgj48cswVEQopkR7trbPM9uCw1nTlcsZlhulS+nVqUCq15
	 7rnb2StaEBJxAqv10U7bZ0/X7GZo9kxUKcObObYQcQzzcITdjFKRlLlSHSz5oF8bPbQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797621583;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0xXQinaj4LaNRX4n65a1KZq/hdPN+2a+P41YmBuQWTM=;
	b=u638iMFyuWREZqhatC/qci20ApTRxKKxrGsv2rGJ82dugV2onRUrYFEpz1mI10PgNcP2
	 6u9qm+6R6fgDI6ZPl025OKTTBJsnuXhH6I1Vpcw2+1OM2ytmrZMhR9+vVTttuTZZvrMJz
	 Lr4XeCrhxtP5f35xBPsT4xUYO2PJv9FITkQPRRLkOoAdt0PCYYIAwni5Rhef/U1vG/jw2
	 UtalwZ+qzMgIatd4+zwDG4/PbphDfOUfM1Uiu/b9AXc0Xp117HmqglzjtuKGsNGHk0qmS
	 z4m1cF3+Pe1o2DlEsApcGfhCQq7adGgc2mtYjGhZv2XWQBQYfSmODlLc55Be713d6Dg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 598631F000DC;
	Fri, 18 Dec 2026 19:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621583;
	bh=0xXQinaj4LaNRX4n65a1KZq/hdPN+2a+P41YmBuQWTM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=foNEx64Ea2RE1eGSRZbXH+oEkJMzJLLeCqKFlYUBnEPTw0kJa3BOBLwpWv5TCnHW0
	 tDR6TJpSON6P1up9KxYiLwRYdgJdoezMQQNk9ILBVDu0xcHJpPwrT3UxWQIT1QJNdf
	 eam9g6Ecehe9gmscKwvQXvZYLowF0u8PCzhGks1knm3xlzmW6qQrSKRWWzKbQ5uMvq
	 Z4dqayLQjiKhzN59ihayHMK0kgQIraRuI6BRh/53r1/a9oYlO3OlB5QRghJ2b3lWtw
	 0h0kJK2Y8EmnQJLF3JGyF4wbNKYebMtb2/DvC3h7PFggUlXCh0lYhss3kr3PFQP/dc
	 XP+hABpp7KuWQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DD66D5549A;
	Fri, 18 Dec 2026 19:19:40 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Fri, 18 Dec 2026 11:19:30 -0800
Subject: [PATCH 3/5] selftests/mm: replace FALLTHROUGH comments with
 fallthrough pseudo-keyword
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-mm-selftest-cleanup-v1-3-cbd99a2afcaa@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797621579; l=3074;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=C24Jh+uE+ke40z1xev26sK/eRz1sDBIt6RBOo9nXeGw=;
 b=GaWsjDYjUa219UthvN0rtOfxEJe1RDX7yad2qHAEk/Z9aGqnsoYLfW2YW515dr7n9nGfcksfr
 47VONwS5TVFBD+6P2julGhrlC/3YZcqO1cqDjawvj9ud4ITr1l2PnFH
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
X-Rspam-User:
X-Rspamd-Queue-Id: C9F261A000B
X-Rspamd-Server: rspam03
X-Stat-Signature: ytjtowkiyr7y6xxbazubt3risiy4f5c5
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621583-398536
X-HE-Meta: U2FsdGVkX19XDOT6iWIOkaPXjV8Z2WnGUmzNqmat3p212RD1cPtmZBhq3wvEaeTwbUTlv+qqrAS9r5TGM0q5YdTMxxZkhPLBK/V7SVBXOaXSRDnyuds/gIjByS1s81VBWxdA+U+WKr1wW6uvE9QVmZIdDzq36o0uzH1E0FvyfEHem/FKrm6VmlFiNUsZeIC36kxyv8ub5Rf4Kz3RYptsnSrIZ67mv69CBP5rs//TgZ8Xs8qTSFS5YtrGQzOKR74l9EBpHcIFzJAL8tp9Pnu3RPAKLqxRhOXZ85rsXR94ZOWDxZTv3TS/deqIXr421a+Y0948g993c91yLS7TETZ430Kdb6iQdqUOatjDciHrqbk9LI/MrYVcd1VNkF7i0B/qDP5kxR3q59Klc5fZ7tNKnulYXffarjPUsVaA/pTxpQ3Un0KHv9HOVy0E8Igaho4zgJ18SerKDDffH7RhomgTXp3aGxgMO9ylUPOzxWteesqAPO64vtz58yCAp3Rixi/N8GWgODBTay0RjdPaor1npaCkFRC8x1b32WeTJgRCBdX6GSDCZfDrwdv3kiQQlubTToT2Q07ZYfFh3R0ZGSyewdhAhAP9nRo8bWQ0RCcK5vt10E0Ww1ryXQznON9Abf77/jEUrhZ3qycJK/FV2gmb270ypxiHr4cicaNGL0auVjygqRrF8L9X+Lpxwt4i3qogWSAzXbExFIsGc0WwktIMB4XB9FYGj1YGaFltcK7AjTO9cS7eoqINBQyNb29o3YW6ENAuEpCw1YCypM0NbC4B3kZXoNYufonk/MC61qkY+6rxh59g/SA0qJdQpEcradHWknUgN+2vgjNCkiObLvm/f1NftfXspH1lZYzNOWEpHyfreDy2IvCgXPwX9w5kiXbrFawcKaEroVEt1Hl5vU5SHZ+kdGVNasbl1QBkIG33HpI9xiwcjIrvIUpFsO6bSDbK8n0UWrOTr1LeosKPRzE
 0BX8lhQn
 NFR0Bfc+FFVvYJDenA6E7dldcsvVAzy7TYZOxWp55efziX76u5ri3gD36Yny+LYbQTNMUeqZruc8xps2hdCbFLnCUdCUJFb/GLBnG0NJx1uHPcG0jTGX6xWfScyu+iza3KVyFElUgjl7BrWVCygglqTy/ekfTTvNPaelVzHTkV3hLrKhWRbb3L/DjkR41EFtM3i5q9F+ePFzWSS7eMUTK0oLxSx6rHYjZewerufQMx7yQRxZ6L5OIKZrjnKB37vTaQtJgqGlwl2jaiqXUSbw3MX+yZ9/FtaKzasXkhXrTgHKAu1YVm2FQ/JXtzxu6eLETWOk0RumKZCUmX1WrGURc2jjyC4FnKBlm+EiL5Bf3/00Mx6ph1SYcYwt/7jwYGOoUH8kcbcqWojG3QmYoIDw5RPEdot6RvWNzFWgt9fbAX/V3C8YRrSiUq+G6g9HqEFi0Su2wBZcg39EIR1z2pOTC83hUBPb5NOh3cowlPm382Rb7wT8RHaxstaFy9eWTgMFdJD6oyiEbQcIBq3wCdsXOmex2apMULs63amqlMLSGQXqZgBi8Ipg6vzcg1yBHo/fz4A3PBYVrsD8Q689/nsUJPUjoIQNzB1B1wT8ViUSh1qZLleBFl/EGB7AE+/MkeHXkqjQUURhPx9Om0eKOT74L0mSlyfaJpgmRUTEPf6SkNFIUcv9FMwGwqOWm90kWRFTRIj+q4tdgrjfiktktXdu4hRI+RbzrKfGiL1zMyMdeg2BxR8PmGtsif3nBOuSh4j2oWZqrnhKhWGDulVE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lisa Wang <wyihan@google.com>

With the shared tools headers now in the include path, memory management
selftests can use the standard fallthrough pseudo-keyword instead of
relying on comment annotations for intentional switch-case fallthrough.
Using the compiler-attribute-backed pseudo-keyword matches kernel coding
conventions and avoids checkpatch warnings on fallthrough comments.

No functional change intended.

Signed-off-by: Lisa Wang <wyihan@google.com>
Signed-off-by: Ackerley Tng <ackerleytng@google.com>
Link: https://lore.kernel.org/all/8a99f753-0713-4194-8eb5-90da0724e647@kernel.org/
---
 tools/testing/selftests/mm/cow.c            | 3 ++-
 tools/testing/selftests/mm/gup_longterm.c   | 3 ++-
 tools/testing/selftests/mm/memory-failure.c | 3 ++-
 3 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/mm/cow.c b/tools/testing/selftests/mm/cow.c
index 3264a828575bd..ae2b6a49643c4 100644
--- a/tools/testing/selftests/mm/cow.c
+++ b/tools/testing/selftests/mm/cow.c
@@ -19,6 +19,7 @@
 #include <sys/mman.h>
 #include <sys/ioctl.h>
 #include <sys/wait.h>
+#include <linux/compiler.h>
 #include <linux/memfd.h>
 
 #include "local_config.h_gen"
@@ -1380,7 +1381,7 @@ static void do_test_anon_thp_collapse(char *mem, size_t size,
 			wait(&ret);
 			goto close_comm_pipes;
 		}
-		/* FALLTHROUGH */
+		fallthrough;
 	case ANON_THP_COLLAPSE_FULLY_SHARED:
 		/* Collapse before anyone modified the COW-shared page. */
 		ret = madvise(mem, size, MADV_COLLAPSE);
diff --git a/tools/testing/selftests/mm/gup_longterm.c b/tools/testing/selftests/mm/gup_longterm.c
index c9d8b44912638..ae5db7eccaeee 100644
--- a/tools/testing/selftests/mm/gup_longterm.c
+++ b/tools/testing/selftests/mm/gup_longterm.c
@@ -18,6 +18,7 @@
 #include <sys/mman.h>
 #include <sys/ioctl.h>
 #include <sys/vfs.h>
+#include <linux/compiler.h>
 #include <linux/magic.h>
 #include <linux/memfd.h>
 
@@ -161,7 +162,7 @@ static void do_test(int fd, size_t size, enum test_type type, bool shared)
 			result = KSFT_FAIL;
 			goto munmap;
 		}
-		/* FALLTHROUGH */
+		fallthrough;
 	case TEST_TYPE_RW:
 	case TEST_TYPE_RW_FAST: {
 		struct pin_longterm_test args;
diff --git a/tools/testing/selftests/mm/memory-failure.c b/tools/testing/selftests/mm/memory-failure.c
index 135a2e8069ba5..e24146086ac9e 100644
--- a/tools/testing/selftests/mm/memory-failure.c
+++ b/tools/testing/selftests/mm/memory-failure.c
@@ -8,6 +8,7 @@
 #include "../kselftest_harness.h"
 
 #include <sys/mman.h>
+#include <linux/compiler.h>
 #include <linux/mman.h>
 #include <linux/string.h>
 #include <unistd.h>
@@ -165,7 +166,7 @@ static void check(struct __test_metadata *_metadata, FIXTURE_DATA(memory_failure
 	case MADV_SOFT_DIRTY_SHMEM:
 		/* The page content should remain unchanged. */
 		ASSERT_TRUE(check_memory(vaddr, self->page_size));
-		/* FALLTHROUGH */
+		fallthrough;
 	case MADV_HARD_CLEAN_SHMEM:
 	case MADV_SOFT_CLEAN_SHMEM:
 		/* It is not expected to receive a SIGBUS signal. */

-- 
2.98.0.rc2.307.g244b56dba8-goog



