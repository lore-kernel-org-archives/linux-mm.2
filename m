Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F261606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 05:59:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WR6PSmBG
Received: by kanga.kvack.org (Postfix)
	id 228856B00EF; Sun, 27 Dec 2026 00:59:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 200C36B05B0; Sun, 27 Dec 2026 00:59:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0EEE76B05B2; Sun, 27 Dec 2026 00:59:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D39016B00EF
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 00:59:44 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 3D66C1A03B2
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 05:59:44 +0000 (UTC)
X-FDA: 85588711488.07.6846EC5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 1A4EC1C000B
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 05:59:41 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WR6PSmBG;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of devnull+desmitry.gmail.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+desmitry.gmail.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798351182;
	b=Lm+TcMj1qziKeHbFxKS78TXXFvIgkmeh1pMmzQSNUrWyUIkMkp6DjzC/+igFoYCEN8wSIf
	veVZsuMi7GK3z//Jn3W7XjEejk36noz1Gornaj1kkpqGIgRJnQPaL8w86XCUcCgvwOWgdZ
	4b7VqAnBJjIjRPnObGQXFv+vmWLtMKU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798351182;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=L6Mw7jMe5YZ1m17tYvuZ8/UfNlVXbBcw+F5qdoPpp/w=;
	b=c+MaTayXbaEJF+iYfvIkal3FMLXsRV213aSqIRVrLvLaO5Gm6X7HPjYss8WEwBbB1HVT+K
	8H6TXundkoNWy/Zf5hTgT6AAROGt4W5kUW5Pe4NpSKEuHvQsi5e06DuEH2N0t4prvzbvXk
	GOziEvyGJMp5t2gSg0NHW0s3eeSgjss=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WR6PSmBG;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of devnull+desmitry.gmail.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+desmitry.gmail.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BCB3360245;
	Sun, 27 Dec 2026 05:59:40 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798351180;
	b=S9NSPLI1Vw9rlpvVrwMuVjX0fiQd/0rmz93ephqee3Hsq3s0rBBZ56WFIvG/67XJKzB6
	 72/Pf3TI4WRCiQuanvarhMB80ML0tATZXNm+jWq7ZkWFvgu3vldI8Zw1fEkhl2vyI4HPr
	 lE+02aoYeVhlbGUu33A4fw7YafTuc9k9Xfy7ZKWsKrR7ux/ny5p2010GATSGN7LKOUTNz
	 cj2KwgunfG1B8eYVPi71ESdnD3GDBQ7c4vg4ONhSgK6twZ9LsSJq7o8FN3MMhIQ6HOdYL
	 UISB78at59lVUvalqNoWAMg92dDORb7brf6k96FZ1oe+4NTu9Kie9mbFa5+2CZ5Ca1Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798351180;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=L6Mw7jMe5YZ1m17tYvuZ8/UfNlVXbBcw+F5qdoPpp/w=;
	b=xXsvkbru8AiMlpaIMHFtN55UmzZB7UP1U5ysyLut8yR6O7RTpkDlIVB+Nyjb9VlZZ5Y8
	 VGx4Oj2Q9VwmxnzCPD2ZyBig+XAC3BzDpEiTADkw1jRot4sRXGn8XhVALINJP8XfUdYti
	 1neVg0eBcQx3C8tg5HODDOQamZV7M6nE3KpQ1nYUY3X5rp0KSqqXtB/DVzfyH6qWfCxlW
	 /txOf2gz1jzZ4KRD/57k/emp+bD4Gf+FqX6P4ZQewCr9W0IbqRShJk40fySgz01+/ODzX
	 4bAlGg8GRmEwC/h4Z9Sbau4aubjuRfHQjIlextHKcPys2mnRY8bLM7yR47mvLOjjrVQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C95BB1F000D9;
	Sun, 27 Dec 2026 05:59:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798351180;
	bh=L6Mw7jMe5YZ1m17tYvuZ8/UfNlVXbBcw+F5qdoPpp/w=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=WR6PSmBGT07MffwXAfiUmj+M9F5Aln6BwEIcnp+EfM87t7IaNSCGp4MlfqBPI+1zD
	 bPD8Gq6d1Vpo0Encnow9SIiGnGpEOWIQ1LcWZ/Rh+Cy7ZIlJElCqC0hkTmYzcWlpGu
	 VUzGa6vwRaqgh0CUq2obTPwMtnjMcl//2G6hWV8HGAYx8nInxqTWoqCya2q+S4GcOQ
	 kCkN0gD/pi5GD04SHXl+ilYl3XbZlMH4dlpR2p9vLJUKwzVVRarcZn+8dEeKoZcPI1
	 VlgKu5CxdgfknFZW9hrqv1DNrUTu/bZLIkSKl+WqpGxmE2mHNXVoTE/7kZdM7pHRzZ
	 54/uxjVu9jYew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2815D57FC5;
	Sun, 27 Dec 2026 05:59:39 +0000 (UTC)
From: Dmitry Bakhmatov via B4 Relay <devnull+desmitry.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 10:59:38 +0500
Subject: [PATCH] module: load codetags before parsing parameters
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-module-codetag-params-v1-1-f1d036a153fc@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CQAxA0auQrm0CjULwKsZF6VQoEYZMwZgQ7
 u6oy7f4fwfXZOpwLXZI+jK3OGdUpwJk4LlXtJANVFJdETU4xbA9FSUGXbnHhRNPjmeuqb00FEQ
 6yO2S9GHv3/d2/9u3blRZvzM4jg+QuGPdeQAAAA==
X-Change-ID: 20261227-module-codetag-params-4a629572dccb
To: Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
 Aaron Tomlin <atomlin@atomlin.com>, Suren Baghdasaryan <surenb@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: Kent Overstreet <kent.overstreet@linux.dev>, Hao Ge <hao.ge@linux.dev>, 
 linux-mm@kvack.org, linux-modules@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Dmitry Bakhmatov <desmitry@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798351178; l=3333;
 i=desmitry@gmail.com; s=20261226; h=from:subject:message-id;
 bh=rDSfPgSC+bHgCI7SUM+RVvJ64oHj3VBXfuZLy7jy0Vc=;
 b=EFrQMsSlAeWKydFhF/C9MHI2xY8tjqYeExUC9Tf0MULva7K7Fyf2dZGGOFg6PSDbJt+hEU6Dk
 bClMWvfHJC2CUmz3ZmnxM1RoE0Fzxv1OZhHsRFeXZ1yRBnrFvDtDBI0
X-Developer-Key: i=desmitry@gmail.com; a=ed25519;
 pk=lJv59z4AIW1AfI0D9dlxK1pliw24aDiWFTmi63+OrQI=
X-Endpoint-Received: by B4 Relay for desmitry@gmail.com/20261226 with
 auth_id=2000
X-Original-From: Dmitry Bakhmatov <desmitry@gmail.com>
Reply-To: desmitry@gmail.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 1A4EC1C000B
X-Stat-Signature: s1gk8e6un8w9r87jhb74wsnf8ewfka1e
X-Rspam-User:
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798351181-883804
X-HE-Meta: U2FsdGVkX19U5F063ZPvTbYw26x/rvqRWHKRL4j39vgk7JCgy8O5I25eOFFSlCiHBVsBAqtGexqdOkjQxgILJmp81J6Hhzmmd24URoBnHx32Bx1cYxAZLHFy15Ibb3PJvKTjPOA5ripdPdIAGRX/jwO2FqZvSaA11/NfbfBdONBLEZ30VuJCKh2X5CjeqAxoCRwFh3Tkih1LRz8GWlNfcsgJlBuNdADAr/RI/T415tq6SChno0oI5Ci8kYY2W1OUyPWK/wlZkIMnSrB+PV4DYGbZ5oaLgzdpLoPAKQNYknPM3lCYIY9SzbMvseNjNeg6DJxvNqj1S/7u4zM795JfbsEDf902CZJhhNZYlIlJh9Dm5FGNrzJQL0qiLPUB936qMgS/BGzNg9/3mKlk4PZ3BjPihwPNWIYQymsxN7ux2L6aaVca2avbJM7sqt16bqm/3bPW7g9rbtzlwv0s1VLHzCWMcRFNO+8Y/T5geQp/rq5jqOV5701NH4TQ8gNfhvEBSuiunh3DrvwxiOs+f52ciGxWsJXzy/zRs3EdpvRDz0ce0KNxPrPFltL7KHOzP8SYFQ6iSe53fS0v7+gS0s2nZ+O2+rDd+jEWUMDR+/6ixOmcizlOh54EqrlUBa9/FsdgzZwBeCThWrTCN9UVdPsvhke5NPH6UZZFsUG609wjrsWzwjdrrV+aI7qPKVcQ4MOX83JAMGCm24S+zkH7bLhpHsFa8GNXrHsBKTePt0AEMOTgPoJEvMlNel53yFcd1H7NfjFnL3/yeWgLNK5P1m1T3s+XN/cOacEtTF0qnKUQwtk4anrpZcmGl+ZUl4i92wa3DnFvjfDMQpneDtlP8fLSVdjGbcLFbSiHNXAelYu0Dzg5VcjtAOtLbrH8DSGgSp2HJVnhC4BOgm3nW2e1crLxOobDRN49tfIHUPhpABQMqLLRayfgM2firTq5IIEtAtmsfprDEkaldwO/6whS73h
 t4G5WjTM
 f7YRdIsuZebUI3SvYkUPeowVyoUuOKB0HHgbDldxWlky4uJttV2s8cNoQ8kY3FmU0gLPCMq05/+2+dnMvNG0XseCgDNZ5YFif6aTqKxorvursEkgclyAS72KNop6NQdqLtxqv9wcjyRJgtFU4SqsxxgHGNybjuDwknIAC7K6PNInE489iOmKIknueiBHmiKHYqp4PgQn1GyqR8pVlii5txE4Y6mFSZUmE/ulL3dqevnxEkP3LgRqTYEy+vL9MP4yrRFlbgaMROjP5xN30gOkVx9vbEq3b+gFIi1BKdqFUcUXRiStXu6szdu4vsOV4LFMKLzzhPDYQgDmkZRsmtVcJwA0f5MrtitDQnQ4aTZdIAgtajWu7RPNXqEXCwuH5c7Rc+o+jgyIBjp+aEFOfb+v13z667b0Ka9Cw0OGXm++vBeliZB/1s6ebpIOPK3as0zcx4MMbHRDQvtne9YiJ3cKajexcmbh5BtOAPpFn3q6+Hsth6BoBaaEWw1dbrPoUN31bZb1dV5r5ofhzBuYFstLr4WTi/RSMXPfFJIiwsItwUonzlvAz86HtomKlhilCWExutWO5VnDKj0dgm3P4sZPowSFt5MtO96vON/xGNY6QmQL9qKdXDa0i2Vz7hemnmKwrS/hmhdo+teJfPiIikkqp4hcagQWd8BWnHnJx9czsbs+Q5/7NrB/3UTrZJpzaSUMOZyEaz0f3UtgyahSdBBoeNbi0wM4a6NdIfcfNKC9NpOeL3whsLNxxtZ3zhCrNg5ItiRYWqps/tybj8h2ONh/8Skd4JFL+IkkR9vPweKoKjNQkuS6I6u2XY81qjzVRbhyUU7wkCpLmEqXTBDOYRj25M+lJmXuTga0a132nhyfKeE5yfJ5R+j04eZzVM6E0iSp2d5ph2/4WG5IrnUJ4ZVzTLk56Hiu3FnLUANX3H+zw/9QQHWqBEmiYxW603Rv3unmfhQHlvlXdII2RuLY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dmitry Bakhmatov <desmitry@gmail.com>

The callback of a module parameter may allocate memory. With memory
allocation profiling enabled, the allocation is accounted to a tag of the
module, but load_module() calls parse_args() before codetag_load_module()
allocates the per-CPU counters of the tags. The kernel then writes through
a NULL per-CPU pointer:

  BUG: unable to handle page fault for address: ffff88809db24008
  RIP: 0010:__alloc_tagging_slab_alloc_hook+0xf7/0x130
  Call Trace:
   __kmalloc_noprof+0x17c/0x190
   quirks_param_set+0xd7/0x340 [nvme]
   parse_args+0x12c/0x260
   load_module+0x168a/0x1890

This one is nvme.quirks= with nvme built as a module. When it happens in
the initramfs, the machine doesn't find its root disk.

Load the codetags right before parse_args(). Unload them when one of the
steps that follow fails; that wasn't needed as long as
codetag_load_module() came last.

Fixes: 12ca42c23775 ("alloc_tag: allocate percpu counters for module tags dynamically")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dmitry Bakhmatov <desmitry@gmail.com>
---
Tested with 7.4.0 in QEMU, before and after: nvme.quirks=, and a small
module with a parameter that allocates. Loading, a bad second parameter,
a failing init function, loading again and unloading all work now.

A callback that frees its memory in .free is still reported as "has N
allocated at module unload", because free_module() unloads the codetags
before it calls module_destroy_params(). The same happens today when such a
parameter is written through sysfs, so I left that alone.

Found when a laptop didn't boot with nvme.quirks=. Investigated and written
with the help of Claude Code (Opus 5.6 Max).
---
 kernel/module/main.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/kernel/module/main.c b/kernel/module/main.c
index 3fda27a55a..367f4a75fd 100644
--- a/kernel/module/main.c
+++ b/kernel/module/main.c
@@ -3616,6 +3616,11 @@ static int load_module(struct load_info *info, const char __user *uargs,
 	if (err)
 		goto bug_cleanup;
 
+	/* Parsing args may allocate memory in the module, so do this first. */
+	err = codetag_load_module(mod);
+	if (err)
+		goto coming_cleanup;
+
 	mod->async_probe_requested = async_probe;
 
 	/* Module is ready to execute: parsing args may do that. */
@@ -3643,10 +3648,6 @@ static int load_module(struct load_info *info, const char __user *uargs,
 			goto sysfs_cleanup;
 	}
 
-	err = codetag_load_module(mod);
-	if (err)
-		goto livepatch_cleanup;
-
 	/* Get rid of temporary copy. */
 	free_copy(info, flags);
 
@@ -3655,14 +3656,12 @@ static int load_module(struct load_info *info, const char __user *uargs,
 
 	return do_init_module(mod);
 
- livepatch_cleanup:
-	if (is_livepatch_module(mod))
-		free_module_elf(mod);
  sysfs_cleanup:
 	mod_sysfs_teardown(mod);
  coming_cleanup:
 	mod->state = MODULE_STATE_GOING;
 	module_destroy_params(mod->kp, mod->num_kp);
+	codetag_unload_module(mod);
 	blocking_notifier_call_chain(&module_notify_list,
 				     MODULE_STATE_GOING, mod);
 	klp_module_going(mod);

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261227-module-codetag-params-4a629572dccb

Best regards,
--  
Dmitry Bakhmatov <desmitry@gmail.com>



