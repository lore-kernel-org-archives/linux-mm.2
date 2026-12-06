Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C6A3606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 22:02:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I6x9r9hd
Received: by kanga.kvack.org (Postfix)
	id 596FF6B05B1; Sun,  6 Dec 2026 17:02:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4F9586B05B2; Sun,  6 Dec 2026 17:02:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C39F6B05B3; Sun,  6 Dec 2026 17:02:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B31586B05B1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 17:02:17 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id AAC93408A0
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:02:16 +0000 (UTC)
X-FDA: 85514932272.15.09F30C0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 74A4580018
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:02:14 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I6x9r9hd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of devnull+dickson.wu.certik.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+dickson.wu.certik.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796594534;
	b=7Axu72u0M2nyDHCGoJaQBO7007NApaNBEFaWtBNcG3dOmirz1GXNpgOK2G7I6C73KYybGI
	Ya0XhuXbylQq77YMVjf1gIosV4imGwKjqiItYx4uEcSVElddwOOoRq0+t2YNlAsjPeT6TN
	ufKRQUn1F+2n0FI2NJUNZmjVJK1POmk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796594534;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=53P85Hr3tzt5xST2T9KzYiSAfKRl2r/VI05Fgz1vahA=;
	b=EHEEWaibAg+GRAQ28lVDKRRBGgws6G5GPhgtkImKC/6+t3rS2ObmR5u7UcVAGug1ShXThB
	oezbD/TaLw/zAd3fgu4ZqVgap5LqbS7pEBy9EDiR10XytZeZ84SDxVaE7kjpJ7M5P/cYAn
	D3ziI9Up5EiHZFVs21GhAU7bg0yUNOw=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I6x9r9hd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of devnull+dickson.wu.certik.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+dickson.wu.certik.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 717DB601EE;
	Sun,  6 Dec 2026 22:02:13 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796594533;
	b=oXV6AKrfeoup/CxcdmECXhy7t7bLWTLTEb2wmFwsPvRWfYPDWQbGAEWhyM/IEZf5sLej
	 8ULl0xJg3bsGKtC+ivYE0d8Nw37opCceBT8sRMHYJ0OXGl2w+VUDo6kCaFM/xluT4p/5y
	 nQ44lpMoGeDbOOoyhUg9vgRNAcS8eu2QQ3PyDCB89r2xYOAEdNmQjz3ruZ6FLDUIvtScr
	 PzHsZqYxcOLkAfVvdThIWFjPqfkfBDWcpuX8s9P8ZPOvAnQA7B5WB/6pU2+qBHTJgwrsn
	 G26EvbjxibYsiGX99pChXhFXUUBpvZRetHKV9MnA+jZZNkCeoGZEannF6C6+S0lu5IQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796594533;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To;
	bh=53P85Hr3tzt5xST2T9KzYiSAfKRl2r/VI05Fgz1vahA=;
	b=L0mBM3sxlMoJ6pWtWsSLF5y5Kbn5hts2cUv3novca+KvmcB3GqNVJidwq/zpc0GZVXwn
	 XpxyEgSdZ6Azcx427KE+Y70R9SH1jbKc2iWNTc8N9ZFI3KFun8jSgtPCSX4x9UC0o6qN+
	 cSDWVGpYrT6uKLUn3HWJh0dyJjFp4kadIU2BP5CPE8a1qYt2FFHyODyHBIGeSPP5leH21
	 i6Gh8oLhROExmZK+FWoZf8APp6K5lDZouO81IeKNqd2otuiMg5pfpvM+b+bs5ycI+rMh5
	 x4900uiB7UIS3D6qvFy2HHp0J3ZLcS534jXAkGQ2aa34hl2Cwr+xYfgpiTo/6C39aYQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9A57E1F0093B;
	Sun,  6 Dec 2026 22:02:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796594533;
	bh=53P85Hr3tzt5xST2T9KzYiSAfKRl2r/VI05Fgz1vahA=;
	h=From:Date:Subject:In-Reply-To:References:To:Cc:Reply-To;
	b=I6x9r9hdMKvbZTc8ceU3owrA6QmAP9d9cJNTOw6FeigjXZwqfQu4KPP72jp3L9Y4z
	 sQ7FoDVRLRqdnXVGdMxIjlUK7Mc8LLZMfDYMzSFqFvvGms9hWLg/7oKcs/bQtv+tOx
	 v6cQ5cbbybKJie0n8fQ+wPiaphcGXxFRfpY+iq6Hu+1EFyIffR6ALiA9VDZmJlB8tA
	 VXkSxocCjkSZvt7d4Nf+KKb+yVdPrenx0m7RHs14X8Lxq7KZ/svGnyOweTahWNKs+F
	 R16m5l1tCjpnu+k2HUIk/EAhqVnu/m14UjaaxJk4yuxdo9HoZJr1FVXO6mhhiTqTRa
	 wi0kA5KX0AEbw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 27D6450979;
	Sun,  6 Dec 2026 22:02:12 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sun, 06 Dec 2026 22:00:18 +0000
Subject: [PATCH 6.6.y] mm/slab: sample slab_state once in
 kmem_cache_destroy()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-slab-66c-v1-1-2eb068a9f5c6@certik.com>
X-B4-Tracking: v=1; b=H4sIAPHaFWsC/zWMQQrCMBAAv1L27NY2lqB+pXjIJhsbKYlkqyilf
 zdRPM4wzArCObDAuVkh8zNISLFAv2vATiZeGYMrDKpTuledRpkNodYWyfoT+8PR0TBAye+ZfXh
 9VyPoVrdvuPy0POjGdqmbGpIRRsom2qkq4eiWlGasfv/fw7Z9ACJ3R/ucAAAA
X-Change-ID: 20261206-slab-66c-bcf9ef38db44
In-Reply-To: <2026110450-golf-tricolor-c37d@gregkh>
References: <2026110450-golf-tricolor-c37d@gregkh>
To: stable@vger.kernel.org
Cc: Imre Kaloz <kaloz@kernel.org>, Harry Yoo <harry@kernel.org>, 
 azpijr@gmail.com, Vlastimil Babka <vbabka@kernel.org>, linux-mm@kvack.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796594417; l=5023;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=kH9U0y1boyOqKUcesIWjONPpukxJ+oj2ERYDa79MryA=;
 b=qDiofRLQ3pxideHps2HL9/iJKOYfU3j9Y2j79TH2FKY6cUbvp4/Ak5k9TTc9qBop6/vOso8ke
 YV0w9zvnaRfCmaFY3CLPbBS3GD3NWIqP8kOcOnLSprDAfI0AJ5MWGvH
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 3wj19zniyr7jc8n3xdew9gxu5dwxmujq
X-Rspamd-Queue-Id: 74A4580018
X-HE-Tag: 1796594534-816167
X-HE-Meta: U2FsdGVkX19m4OkWKWmJJ0agBfMgU4utdvNOfL2ft83r8aH6adNsMomABwgYL88GR5HHyEbs7hJXVVe3pXYKYJLC50oxvGYi0i4wm8W5yCl5YFdJKhrSkaTZ2ZbeOIwB1SjMBRrfEgJBkl9g05cD6LGnduq09hfoV9OIXxEleQJGROY27pBG0a7/5dzJWb2VIHnQi2LsoyMNM9WcaMnGHUDghMIneP3GRNoXvgV6FPvF1sSNJlTkgZNqmsndPf4Fh8BQapUuoKWnRxufhX6YyxvFMzjmypJyte9wYpQpiDt/vZlU6vB/HwZL2dAtU4yQjMncl5uCObGUEbvwzTJlmI268axPXnE8B7Bl0+KcHXba4dq8mmuKR4Z6K0yuIlYEzXnjzM2SxhGL7wUBCtgkroElMedW++F/qRJpfvg6nIv2YxH9C2NVe7ENHJ249KesrVPZdijnpFwA+wMdKSvgreRTcrQlXpA7xdJn/orhLFEVHawf2emAnGN2x16s8oMjCN7u1LfVDvEVm+WOcUZcdWbzYiaidEqrmOMq9elIawGneGVUTl371sIo8weURUJrSXaag70W9B1CSwd6zpVh0DNtUI+UhJWUfU7t72yh5o/YzMtSY/XDZRh76Hq372O3+k6ojGclMcDCOgkL503bsAas88g4F3t5KcnusbmZg17LuIZ1L/YWkul3MCMvlofD+fc2+9WBK0uUfd+MgpZiSRs8soUezhtTqIJ3QM/tiHph/LoxZXBFcL9C1P1VPpJ7J4uTGmD2N638TQHQCr8clUqcFEUfKltgU/trkTNLHJ89OD7u3tTPIlA+t6IYV28PjJtSHvwtF4HZXTT77Bid0zmPgkJ6LiLKCpKEOCBO0pbR9gex1M/0ru7qsDeF1Tg7jB3m6h40ZvQ83hqQjvVFMBvlcqOwdjazq9GW6YzjEVMobFhlaMhkb0M512HtyV4LvxDegMcsqiC9CaZdJKH
 /EdcgbIL
 vc8Kb1D9lGH59uynTwcAydeptGZUnAdsjXNuzamKlhssg6lHWt0+A12R0v29IB0Zaf0jZ2PflP07NenbHmhYft49vjuEUtXEo+hMxBkipWvBi9/xHPeFd1wSIjg38nDYBkeCaRuVIvKUhjpe8QaL/HaeWPi3ne+hEk8hQKmW8ASfqZjXxPoGDqLo79HfG1zaQmgE0vVt2kNrElahXprASspAdYgpIuRx9Epou1+5peFwPB7S4s1/SCoNFUwIaiu7s2kbPBPqmcKL+C/7RNQTGUEZ7VOZv2JRdjm0H9Yb0WJfYf4/UuusBn+84bWvLZVKZFpPV40AmzW5LXrtyHCW5YjZt8EBW0ClDav/sa0KWhAPncjqbYqRnjsW8kQUQCrM7RYEbyciS8bliG0gylLS2COLs2sNoVomYEUJtb5Q6g/f5sSYoRQe2WRl0gnypVJpjz+Tz7jDinA1bGANWcj6oxKKKoJ/GS0Ayca8sJ90w0GfZVAvkIKYJJTmrWpxT3X0CqJTZr8pozTjKhGIIBC5cJgJGKDcmF/ltNjvBr8lvp+iBizpYYKxSZgzEsufn2qbVr3x0iMl/4g8w4j0W8gPwnkWRxoglx8SWxKudsP6abWkPfe0gDXGvbWefZGXDHev2OIMz6kLGoSiHsg331oZGeV1uwTCOynyoHBJxobCJ3WGJNOaown+ORprwJoAqt2FUQZNADgtiMz2BY0N5clXX0rHNeSYbq2KXjjqNHuJ1P5frvf4HZdm/S4GJaTM6mHsss1g5KvwIHeoeYar4Aj6RECYxHHhFP1os6n6fTHHjBHAzUHebCXCZBRWjzxz9HLrmP+SLljkp/zTPe7e9Ru437c5oUorZ7eIOCe+NoOyMK6so3sQ4hxpGpVb9+GFEpn0Yhnkh6GSZciwtdRcvvMkIKQfpG35yz5mi92WH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Imre Kaloz <kaloz@kernel.org>

commit 088bfdc0d7947d623f4899b9011c866e4445074d upstream.

kmem_cache_release() tests slab_state >= FULL after kmem_cache_destroy()
has dropped slab_mutex and unlinked the cache, and for a
SLAB_TYPESAFE_BY_RCU cache after rcu_barrier(). If slab_late_init() runs
before that test it sets slab_state to FULL but skips the unlinked cache,
which never got a sysfs entry, so sysfs_slab_release() calls kobject_put()
on a kobject that was never initialized:

  WARNING: lib/kobject.c:734 at kobject_put+0x64/0x2c0, CPU#1: kworker/u8:3/55
  kobject: '(null)' ((____ptrval____)): is not initialized, yet kobject_put() is being called.
  refcount_t: underflow; use-after-free.
  kobject_put+0x64/0x2c0
  sysfs_slab_release+0xc/0x20
  kmem_cache_destroy+0x104/0x1e0
  bioset_exit+0x13c/0x1e0
  disk_release+0x54/0x140
  put_disk+0x18/0x40
  floppy_async_init+0xbec/0xd10

slab_state >= FULL asks whether the cache has a kobject, which cache
creation skips while slab_state <= UP. UP is the state just below FULL,
so a false sample cannot skip a kobject_put() that was owed.

Seen on sparc64 at boot, where the asynchronous floppy init tears down
its bio slab while the late initcalls are running.

Sample slab_state once, under slab_mutex which slab_late_init() holds
when it sets FULL, and use the result for both the unlink and the
release.

The history of this problem dates back to v3.2:

  Commit 69cb8e6b7c29 ("slub: free slabs without holding locks") in
  v3.2 moved sysfs_slab_remove() outside slub_lock and introduced
  a race condition between kmem_cache_destroy() and slab_sysfs_init().

  Commit 945cf2b6199be ("mm/sl[aou]b: Extract a common function for
  kmem_cache_destroy") in v3.7 accidentally closed the race while
  extracting a common implementation for kmem_cache_destroy().

  Commit 5413dfba88d6 ("slub: drop mutex before deleting sysfs entry")
  in v3.8 re-opened the race by dropping slab_mutex around
  sysfs_slab_remove() in __kmem_cache_shutdown(), to avoid a lockdep
  splat between slab_mutex and the sysfs lock.

  Commit 657dc2f97220 ("slab: remove synchronous rcu_barrier() call in
  memcg cache release path") in v4.11 shifted from synchronous
  rcu_barrier() to asynchronous RCU work for SLAB_TYPESAFE_BY_RCU caches.
  That commit, again, accidentally closed the race by moving
  sysfs_slab_release() to shutdown_cache(), but only for
  !SLAB_TYPESAFE_BY_RCU caches because destruction of
  SLAB_TYPESAFE_BY_RCU caches is done in an RCU work.

  Commit 0495e337b703 ("mm/slab_common: Deleting kobject in
  kmem_cache_destroy() without holding slab_mutex/cpu_hotplug_lock") in
  v6.0 re-introduced the race for !SLAB_TYPESAFE_BY_RCU caches.

Fixes: 69cb8e6b7c29 ("slub: free slabs without holding locks")
Fixes: 5413dfba88d6 ("slub: drop mutex before deleting sysfs entry")
Fixes: 0495e337b703 ("mm/slab_common: Deleting kobject in kmem_cache_destroy() without holding slab_mutex/cpu_hotplug_lock")
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
Link: https://patch.msgid.link/20261014150844.8536-1-kaloz@kernel.org
Reviewed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
[ adapted to 6.6.y: guard sysfs teardown with kobject state bits ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.6.y still frees SLAB_TYPESAFE_BY_RCU caches from an async worker,
so a slab_state sample taken in kmem_cache_destroy() cannot follow the
cache to its release. Instead, the two sysfs helpers check the
per-cache kobject state, which does not change once the cache is off
slab_caches. Caches destroyed before FULL keep the 6.6 behaviour.

Tested on v6.6.164:
- x86_64 allmodconfig W=1 build of mm/slab_common.o and mm/slub.o,
  base vs patched, no new warnings
- booted base and patched kernels under QEMU/KVM: /sys/kernel/slab
  present and all six slub_test KUnit cases pass on both. The
  boot-time race with slab_late_init() was not exercised at runtime.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 mm/slub.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index 4ada836b8e972..b900ce7b689c8 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -6239,13 +6239,13 @@ static int sysfs_slab_add(struct kmem_cache *s)
 
 void sysfs_slab_unlink(struct kmem_cache *s)
 {
-	if (slab_state >= FULL)
+	if (s->kobj.state_in_sysfs)
 		kobject_del(&s->kobj);
 }
 
 void sysfs_slab_release(struct kmem_cache *s)
 {
-	if (slab_state >= FULL)
+	if (s->kobj.state_initialized)
 		kobject_put(&s->kobj);
 }
 

---
base-commit: 5988c32aec6c8c13172e7cbec889a6f68e1baf6c
change-id: 20261206-slab-66c-bcf9ef38db44

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>



