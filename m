Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBD76606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 05:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=jwh1y8Xw
Received: by kanga.kvack.org (Postfix)
	id D96466B00EF; Mon, 14 Dec 2026 00:27:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D452A6B05B5; Mon, 14 Dec 2026 00:27:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C5AB76B05B6; Mon, 14 Dec 2026 00:27:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 61D676B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 00:27:16 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id F16121C42F8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:27:15 +0000 (UTC)
X-FDA: 85541455230.03.0DA3885
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 716F41C000E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:27:14 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=jwh1y8Xw;
	dmarc=none;
	spf=pass (imf18.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797226034;
	b=P5iTBx26uMUaooHyjMdxCp4LHwE3FryMosZv2NTR5alyzu0v1PyjKF6Q8bFMAJBWEUMyUm
	KpE+7fVdtdR7jRDuFXlgQapsPweEWYUAAE9TJun3kKwmGttQOOYvUn8HxrEzrwzRBOnC31
	JCVrmkDgZrWnoJ5hhLPMTk/03C87kwc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797226034;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=0ob7/Tqo+hhDrXBybuIimwT4oeq9FVsT5E3k0ybUXVs=;
	b=fM5ZkX6xrzxO8EzYSwmIca50XiFffbHiodjYj4Go3bTqJVx75xhXRW5ssMgKVb67+E+xX/
	ruciNeIQRPSI7/S/hURlwZW8nE049epAa/BOgsfNDLg1wxerlFCwNQBhE+krlx9XI8mLAu
	nIYmNNprIOj2YReAmgfIka89tPbwDlw=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=jwh1y8Xw;
	dmarc=none;
	spf=pass (imf18.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C31C2611B5;
	Mon, 14 Dec 2026 05:27:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6779E1F01563;
	Mon, 14 Dec 2026 05:27:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797226033;
	bh=0ob7/Tqo+hhDrXBybuIimwT4oeq9FVsT5E3k0ybUXVs=;
	h=Date:To:Cc:From:Subject;
	b=jwh1y8Xwn5J79/pe0Hhszn5YhmooooTI0A+VVsMZlQAcf41UjRn3T76T7YVdcwXFc
	 KuoUXjv9cd5WcXos7AJrkKOhljvtxtp/dMCwAJ1R+0ZzNn8qLtloCq98HzqGzNW6/c
	 Yk8vejiwvxKZEH68OXu+x1I8r+M4AHn8HDqZYUL4=
Date: Sun, 13 Dec 2026 21:27:12 -0800
To: "Matthew Wilcox (Oracle)" <willy@infradead.org>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
 Nickolai Zeldovich <nickolai@csail.mit.edu>
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <2f5247883a8b4a458c64ada390dfe32f.1@linux-foundation.org>
Subject: [PATCH] lib/test_xarray: fix lockdep splat in check_xa_root_offset()
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 716F41C000E
X-Stat-Signature: w6qz8aki9btt1jeh3m6dutcaat4gqhsz
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797226034-456704
X-HE-Meta: U2FsdGVkX18viG5aMC9KV3q1nDcnAq+if8SFovdvAsfgr1NhrLUcYxZuKfTZYucfRiV6FXIAZGxnkSPaHQHNoCZZhwd96j6QQhF29trBNgcmYXTBUGvrYWthlIqSnT793epfWKWc1QvKB8la+Svxv5IqF/z84bYepdh0j2BXPvAnkCseSKORGCb8PtJBKssRNw97iWW++xM1ZwbFmEs8tJo+gfSduotxrabBHIQHPkxfnL1EGHps8Q0JhREa/DaFMsJX8ZiZXLmUniKIa/LhB26t10px+Wc44BL+dDOl4JH2ms6tPd0pUuNmadHb6m0n3U5PEemS7tkZlElW6k3X8btRgTNEwBS8ylB04Huz9ivfnEVbVvCy416ku2RkVTe/FTwOvW3vKdGZDn3+WSHJJeVG0vrgUdOzW7eAqUiSJE0kk6uw+X7z3Qr8CmAZ7dnit1nBx+OY39jpYwCE8ObYZj1ziAFfOo+q85sodgkseaseg/JYyebKXg4x9Ra/5aewaYQvqOq+qB7J0U4e8SDrfXpISNvqqmuGnAFKlsITq6BoWpJJNRxHIGLhUsAOcnrPcCCMK0TH62rFFJfYzmVJzmoc/JkJoCcD6rOyRQDIZF5jo3im2WgHBrghmSY5jL5UyRsGrtRT4jNoeg5I0DPRpbZGONAIDtLYtI3k9/yH6E4zPWAOpFZdjEbW1YIwF3I7I0C0+brqlNazkETUG4wlaVXH2P531pO5065eF8D9pBPYJagFZdqMxO7gyd2D1fj7TqsiSc44xOrXxTE5mxIdHdFPoQ7bBI2hgjYp/utS/jO7PqjqLGdz9Lk7WTGhSmjx3ZlKU4Ihd35gfnNWgPJRme/x/2Y984c5jedUXDzihrm3jx2w3t1YR9SxQdpPUNYs75iALLCxFQ6aZq25/S4netlxttzoeSJZzt4sRhYt/S0AWgMU0MI154wJeTu9Pr8WV2h58Op2OCf+9nJ8G2N
 MXbY7Kwm
 0tJrf1281FgYFFwLn9D5iCzJBLyppK+8lusrNfJ6ZS7x75jUR/BbXFtJQC98WeEfJWMllKtiEKGk1nongE4IY6F+lfnFbk9pqnC3+wojMpJgsFpbeLy1NyUd+WHCpRht6XutaFHeQmTeZu2B+/vErP+G9wEcydhZVZRoUKNpLUTlcpFyMkUAUA1TMyrv4ZG0mg1XaFrIGCF7ox2Fnwv70SgHwfbuYM9U+VjN0DzCVQVz1Nzi+EaoCgMpqAHOcQghu5f0PkSCwFOKpYVHoYTc9gIzasV2tEK2rgk+MWM7TEJjXhUDvzqS2xSbrsitJVg7ABMI/nvE21bfXYWUNMe8oMsOM2e9EtcZPvyVIxvy7g0aRmrduK7ehXrq2lVXOXN873FP1g/JtzCVH+sZsMLIEuPLWZf+zLojfBN821ap4m3sZTl9io2n9Hc5YsyZiFwuDLqmQCfKv+n/57MeIm8Pj6EiHjhJoJpDgyPfsdesSoPdnojD8b4TcRX/0tDnfZYFMf7gLwNEAPiLT79cbev/JPaRICpqCBhs7njgR0RS0pgJQAYZztSi9TOnrQLRS/yATvqE287AHCgm5hQPlDaE1mlzNGg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Loading test_xarray.ko on a CONFIG_PROVE_LOCKING=y kernel gives

  INFO: trying to register non-static key.
  The code is fine but needs lockdep annotation, or maybe
  you didn't initialize this object before use?
  turning off the locking correctness validator.

at the first xa_store() in check_xa_root_offset(), and lockdep stays off
until the next boot.

check_xa_root_offset() puts its temporary XArray on the stack and
initializes it with DEFINE_XARRAY().  That is a static initializer, so
lockdep has a key for xa_lock only if the XArray is in static storage.
Make it static, like the other XArrays in this file.

Fixes: 684bfc92be9b ("lib/test_xarray: check the offset of new root nodes")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Nickolai Zeldovich <nickolai@csail.mit.edu>
---
Tested on x86_64 with CONFIG_PROVE_LOCKING=y and CONFIG_KASAN=y: loading
test_xarray.ko without this patch gives the lockdep splat below; with it
there is no lockdep output, and the module passes "XArray: 158825714 of
158825714 tests passed" on two loads in a row.

The whole dump, x86_64, CONFIG_PROVE_LOCKING=y, insmod test_xarray.ko:

[  464.663696] INFO: trying to register non-static key.
[  464.664648] The code is fine but needs lockdep annotation, or maybe
[  464.665772] you didn't initialize this object before use?
[  464.666749] turning off the locking correctness validator.
[  464.667744] CPU: 1 UID: 0 PID: 602 Comm: insmod Not tainted 7.4.0-rc6-g1fda7e888059-dirty #1 PREEMPT(full)
[  464.669474] Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[  464.671132] Call Trace:
[  464.671595]  <TASK>
[  464.672001]  dump_stack_lvl+0x66/0xa0
[  464.672695]  register_lock_class+0x6b6/0x7a0
[  464.673481]  __lock_acquire+0xa0/0x1b20
[  464.674189]  ? lock_release+0x143/0x2b0
[  464.674901]  lock_acquire+0x1a5/0x330
[  464.675577]  ? xa_store+0x1b/0x50
[  464.676197]  _raw_spin_lock+0x33/0x40
[  464.676880]  ? xa_store+0x1b/0x50
[  464.677496]  xa_store+0x1b/0x50
[  464.678085]  ? __pfx_init_module+0x10/0x10 [test_xarray]
[  464.679057]  check_xa_root_offset.constprop.0+0x9d/0x5c0 [test_xarray]
[  464.680235]  ? __pfx_check_xa_root_offset.constprop.0+0x10/0x10 [test_xarray]
[  464.681525]  ? __pfx_check_xa_shrink.constprop.0+0x10/0x10 [test_xarray]
[  464.682739]  ? _raw_spin_unlock+0x2d/0x50
[  464.683469]  ? __pfx_init_module+0x10/0x10 [test_xarray]
[  464.684431]  ? __pfx_init_module+0x10/0x10 [test_xarray]
[  464.685394]  xarray_checks+0x22/0x100 [test_xarray]
[  464.686284]  do_one_initcall+0xce/0x450
[  464.686992]  ? __pfx_do_one_initcall+0x10/0x10
[  464.687807]  ? __kmalloc_cache_noprof+0x2b5/0x610
[  464.688665]  ? do_init_module+0x98/0x860
[  464.689380]  ? kasan_unpoison+0x27/0x60
[  464.690088]  do_init_module+0x281/0x860
[  464.690795]  ? __pfx_do_init_module+0x10/0x10
[  464.691588]  ? load_module+0x5b9f/0x73d0
[  464.692307]  ? kfree+0x27f/0x5c0
[  464.692911]  load_module+0x58b7/0x73d0
[  464.693599]  ? __pfx_load_module+0x10/0x10
[  464.694354]  ? security_file_permission+0x2e/0x40
[  464.695214]  ? kernel_read_file+0x3ff/0x8f0
[  464.695991]  init_module_from_file+0x15b/0x180
[  464.696872]  ? __pfx_init_module_from_file+0x10/0x10
[  464.697776]  ? __lock_acquire+0xfb7/0x1b20
[  464.698521]  ? idempotent_init_module+0x5e9/0x770
[  464.699379]  ? lock_release+0x143/0x2b0
[  464.700083]  ? lockdep_init_map_type+0x5c/0x250
[  464.700911]  ? do_raw_spin_unlock+0x58/0x220
[  464.701665]  idempotent_init_module+0x22d/0x770
[  464.702386]  ? cred_has_capability.isra.0+0x138/0x240
[  464.703192]  ? __pfx_idempotent_init_module+0x10/0x10
[  464.704004]  ? __pfx_cred_has_capability.isra.0+0x10/0x10
[  464.704864]  __x64_sys_finit_module+0xbf/0x120
[  464.705572]  ? do_syscall_64+0xa0/0x650
[  464.706193]  do_syscall_64+0x10b/0x650
[  464.706803]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[  464.707605] RIP: 0033:0x7f00b7f1a439
[  464.708191] Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 8b 0d a7 69 0d 00 f7 d8 64 89 01 48
[  464.711072] RSP: 002b:00007ffc991b2248 EFLAGS: 00000246 ORIG_RAX: 0000000000000139
[  464.712255] RAX: ffffffffffffffda RBX: 000055564b008490 RCX: 00007f00b7f1a439
[  464.713378] RDX: 0000000000000000 RSI: 000055563fd9b32b RDI: 0000000000000003
[  464.714496] RBP: 0000000000000000 R08: 0000000000000000 R09: 00007f00b7ff85c0
[  464.715619] R10: 0000000000000000 R11: 0000000000000246 R12: 000055563fd9b32b
[  464.716746] R13: 0000000000000000 R14: 000055564b007400 R15: 0000000000000003
[  464.717867]  </TASK>
[  481.866453] XArray: 158825714 of 158825714 tests passed

 lib/test_xarray.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/lib/test_xarray.c~lib-test_xarray-fix-lockdep-splat-in-check_xa_root_offset
+++ a/lib/test_xarray.c
@@ -372,7 +372,7 @@ static noinline void check_xa_shrink(str
 
 static noinline void check_xa_root_offset(struct xarray *xa)
 {
-	DEFINE_XARRAY(tmp);
+	static DEFINE_XARRAY(tmp);
 	struct xa_node *node;
 
 	/* Free two nodes with non-zero offsets so the slab can reuse them */
_

