Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 238A5606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 11:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RGAvbFob
Received: by kanga.kvack.org (Postfix)
	id CBA576B00EF; Fri, 25 Dec 2026 06:00:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C69EE6B05B0; Fri, 25 Dec 2026 06:00:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B959F6B05B2; Fri, 25 Dec 2026 06:00:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 97CA86B00EF
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 06:00:37 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1BD2880D50
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 11:00:37 +0000 (UTC)
X-FDA: 85582212114.27.1CE1F1D
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	by imf03.hostedemail.com (Postfix) with ESMTP id CF2BB20017
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 11:00:33 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=RGAvbFob;
	spf=pass (imf03.hostedemail.com: domain of evers_chen@163.com designates 220.197.31.2 as permitted sender) smtp.mailfrom=evers_chen@163.com;
	dmarc=pass (policy=none) header.from=163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798196435;
	b=AoxJ+NEtWzmMplIio9kU3G882DDXt1+Fp/xzvhsFaltiP0wGPB6kVNbJKKNZkEFdaHjEqB
	2IBerG9XYe1wS4pbZbhLfvxM7qmMtAzravmHH+XeTXRpVHaL4rJ9VZG12u7ZOznxR4KQV2
	AVW1IJUd8oZKWSs+/sdG7yUpHK5Bv7U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798196435;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=J2HOU+hnwDb96koRBlpeWVRfe8bxGpKSXN1xVxcHNgE=;
	b=ZEp2aQVoguoOXiQErKjPs5tmlR0nkLbaXEGEL+mR3QbUswcg220dNs4hxwv2A51S9gg/JT
	LiWfviElUn1L+uWY0T/HvS5fJ+1MoyaIUV+tLPBcvfb6ivDj7bRIvm+YXLOr8sgeuFayOU
	Uf7XChOiByUTmeuYUbJOsCMYRP4UZp0=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=RGAvbFob;
	spf=pass (imf03.hostedemail.com: domain of evers_chen@163.com designates 220.197.31.2 as permitted sender) smtp.mailfrom=evers_chen@163.com;
	dmarc=pass (policy=none) header.from=163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=J2
	HOU+hnwDb96koRBlpeWVRfe8bxGpKSXN1xVxcHNgE=; b=RGAvbFobTmYXqD2ayw
	EEug12EUOj2iBSS3CF+c8/eYYmzJYLqA6+ZksdCYfpB+rcfdZIxSwhKFJw7cwqhu
	qtWbAXfBDUC7nWjY9u52awCxgVyjG+vgwhDmOGU9Hbrj/xMJR6VdQASZpsj5wqCn
	C+FUGwjHQNket6hbsda00BEVw=
Received: from 5219-2604 (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgCnryi5TC5raxtINA--.16868S2;
	Fri, 25 Dec 2026 19:00:19 +0800 (CST)
From: Xionggui Chen <evers_chen@163.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Xionggui Chen <evers_chen@163.com>
Subject: [PATCH] mm/vmalloc: Clear stale vm_struct pointers to avoid kmemleak false negatives
Date: Fri, 25 Dec 2026 19:00:06 +0800
Message-ID: <20261225110006.10648-1-evers_chen@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PSgvCgCnryi5TC5raxtINA--.16868S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF4rGr4xuFWkJw18uw18uFg_yoW8uw4UpF
	WrKwn8KwsxJF1UKrsxZ3y8t3s29w1kKayUJws3Z3yFvwn8KFW7ta93tr45Zr9Ykrs5G3Wa
	qr1Ygan3ua15GaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0p_sjjrUUUUU=
X-CM-SenderInfo: xhyh22pbfkv0i6rwjhhfrp/xtbC6wOps2suTMPjuwAA3g
X-Rspam-User:
X-Rspamd-Queue-Id: CF2BB20017
X-Rspamd-Server: rspam03
X-Stat-Signature: yr4eqf4e1brjfhwrw5pjgbzgpufphoyu
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798196433-134028
X-HE-Meta: U2FsdGVkX1842yxorrKX2oah40qP/UN0TNR5j/KOECVV9JEdIqsKQCRQvjD4kIeMnusdLWi8TtFPUTUMvZTPX2+yk0AoCIkIbNc3gdkLGrUooRQ2vGls+65nzZioxzShNekJ4+2REFdWng7DJdraQAp4rtP7DAAKiZB83OyyYd39U+y0oDhZ8WiOKcLLkPFuv6bkLReUytXqLt+Tb0EQ9Q8wmMdsOlMetWd+j42lTxXiGWVYGVVU0kkPHj3BCZz3KNoWcMCJig7q2a2kxXm4LOi2N0xHnKWCZ4MvSXVhzIVjWbU0o6nhgSpmzZQGWj4xFjP5dw45DESl9aoOgsQYiSEiQZjmIhW7NKQjh22JWrcJaUjhGPoIWRTHMO0LJ9ElGdE9IPJibI/ZV06XfJXoq4g3kby+RRJbFqVILBL18INfHX2HHGUlwIEs0i8BC/qepbl8h2tFvKoGCqYaJpeansj13UXQRCNGyyLZFAKkFzzdeZK79gog1mtzbeo9y35Mh7o89W3tK0cbqm6A5y3tNM0rodOsI8FOC5Oq50TfkgnGhTtioLtNfpj+1ts1cTc9Ck4VB1mYNkk2GMn3a2ra3q+EWojzrs2Q6V4xTjmCK7+/0p5eXOskI1GS9M0P/ht1BKOG/fmeHqYaZhPJvEBpkJlloy1jNwZygm+Q8aQv2MagxbUtjTZjS2GCHg/SQQdsJN/9ZgljRmglGJyp9GmJIVSvAjM3tpIw2luwby6QV1wEiFQUYFQuo3DUBqvuYv6O6BWNAzNpLcgwLHyMfDjz+0NPW3TAj7+ov6cARLnLQHfdiJs23Sel9Xrb0+3XRJEdHNWXx5wCbv65fS04pw5zxhryOs1z4Vn3enwapnIo2z5QMgSL3gzCEGb+OOpz9zaYja2cY9hjzPZM+snfEJVZc4UkHmhjbYVl/Ry83Vz8RXwoD9k4B9AQcpKB0Olh8O6Nl+WL4aKyrXQ4BO9pE8e
 AuN5bv+V
 gsR94YswFrK+iogoYK/PZidDPmJ+X7j5k1rnojW8mPBwwLHgXAyXaPlF8tmu9cEUKN7DyJsQ9bTLItklFKCy+Z22//sIwe9sj9xRy3ivvarMw4DePsuk3LW1PxwsvfRm9HfLp3tFmVy+w/mFDQ+NtBxk7CI+L2jk8z6+eCvxYZDOWrfyZlsyuC0H8KkD8PVo3zeX0+OMzpgTJ4QdEOgF8SrNK0zhrcq4dCpM5mY+kfZeNJtB8CE5IFaUFDrc3DhD5YTsxemWD0iqiRUyXuWWdVIlW4XL8fhZZLjivRTx/VXKovs67KaAY/1qr1kZMAwWXIAwsqKvUHCyddzlxEBly3Q1YiAGnNgzvPLl0ty2RhTzcHkYQ507ea5j7ENzLA9czmeMBiHxwP9899g6bE7NO72P/lia5I+8TuX3KwGY/urFmg6VB90cNg3vrnIVNPdWta3/o0orHa+d8rfw6g88tGtA3a7vMp5bd99/CNyFcVrkkN0eNkIH4vfzXDkoHsmHD/8eai8WhO8K9ezx3pZhK4S0L6eBT9QdroSBvkx9tvw4s0Xp49dg+1WoCug==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xionggui Chen <chenxionggui@lanxincomputing.com>

After remove_vm_area() unlinks a vmap_area from the busy tree, the
descriptor can remain on the lazy list after the caller frees the
associated vm_struct.

Kmemleak scans the vmap_area from rb_node to the end, including the
vm pointer. If another vm_struct is allocated at the same address,
the stale pointer can give the new descriptor an extra reference.

Kmemleak passes surplus references to the corresponding vmalloc
allocation via excess_ref. Together with vm_struct->addr, this can
satisfy the minimum reference count of two and hide a leak.

The pointer clearing was previously performed by remove_vm_area(),
but was dropped when the lookup and removal paths were split.

Restore the clearing after saving the vm_struct pointer locally
and before handing the detached vmap_area to the lazy free path.

Tested on a 32-CPU RISC-V system with CONFIG_TEST_VMALLOC=m.
The baseline and patched kernels both completed 20 test parameter
sets with 1758 passes, no failures and one expected allocation
failure each. Both kernels included the same SLUB change.

No deterministic reproducer for the false negative was obtained.
The standalone patch was verified against Linux 7.4-rc1, but
the upstream-only patched kernel was not separately built or booted.

Fixes: edd898181e2f ("mm: vmalloc: avoid calling __find_vmap_area() twice in __vunmap()")
Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
---
Tool assistance: OpenAI Codex and ChatGPT assisted with source
review, test automation, validation and changelog drafting.

 mm/vmalloc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index f7aa4686fe5b..c978b6dace12 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -3380,6 +3380,7 @@ struct vm_struct *remove_vm_area(const void *addr)
 	if (!va || !va->vm)
 		return NULL;
 	vm = va->vm;
+	va->vm = NULL;
 
 	debug_check_no_locks_freed(vm->addr, get_vm_area_size(vm));
 	debug_check_no_obj_freed(vm->addr, get_vm_area_size(vm));

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4


