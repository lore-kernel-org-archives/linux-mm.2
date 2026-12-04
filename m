Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7572B606A6A4
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 21:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aqH/8cBj
Received: by kanga.kvack.org (Postfix)
	id 4E98B6B00EF; Fri,  4 Dec 2026 16:57:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 473A66B05B1; Fri,  4 Dec 2026 16:57:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 33B1D6B05B2; Fri,  4 Dec 2026 16:57:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 047376B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:57:23 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7C5871C3CB1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:57:23 +0000 (UTC)
X-FDA: 85507662366.25.2070CE5
Received: from mta0.migadu.com (out-105.mta0.migadu.com [91.218.175.105])
	by imf26.hostedemail.com (Postfix) with ESMTP id 799B414000C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:57:21 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="aqH/8cBj";
	spf=pass (imf26.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.105 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796421442;
	b=X063RlbaGMZ6uDC2etJZkqD89/JGsstIbXyJJ93GAtFLMUrB1DLuaQ3sy8OhzSaKYqdSOI
	yzzOrrHEJKLMSHIDAVOZTl5E09YsyPtJ6XvlOy4GVtV0WNZ7RJNEtjG1aJlDZc+QVN9Zp8
	G4XiG36X86zd7+faOEs/NWYEMuTaePE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796421442;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Ay+dLfgGF4W3hHWYnn+yHfmIFmTjsVlLoHOYgEX1JFU=;
	b=mWDEDRoqD2IHTkjtBrDL3hzFsd3TTlGpiriYLE3af984nYhWjcGjYdn1ZiB4v7jTBf/Zda
	msYfNfntDz8KlCYzK6Gxw4poTcBw0K4nR6Y7YU9dzKqxWsZbBS8d/YdWcIJv9dyOaciaWe
	uCmoPUpKAG6B/YM2IpqOateFbAFi8Gc=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="aqH/8cBj";
	spf=pass (imf26.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.105 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=GZNj3+0yIa9E7ajKLw78AIRoc6KUPyY0AGHPqoEKKIw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796421440; v=1; x=1797026240;
 b=aqH/8cBjU5lKI8+zsksFo9AmIoprY45On3V3tDwp4IhPDc44GsRP2JFEwclvzPdYbWH/qfF7
 WQOuWgSwreoeJ+DYhqa5HLxhP581c/7ISd/B1ND4BMgIq3vSrhljvNdBiMZiYVVE2XRmrIKo079
 cIiu+qLCAxu3u+7X0nOpCtjU=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 20a3dc93b3141443;
	Fri, 04 Dec 2026 21:57:19 +0000
X-Mizu-Trace-ID: 20a3dc93b3141443
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Meta kernel team <kernel-team@meta.com>,
	bpf@vger.kernel.org
Subject: [PATCH 0/2] memcg: fix memcg stat updates made in NMI
Date: Fri,  4 Dec 2026 13:57:07 -0800
Message-ID: <20261204215709.4129739-1-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: et3nyy85tpzcg4i7w438qp6gagtx6nhg
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 799B414000C
X-Rspamd-Server: rspam01
X-HE-Tag: 1796421441-507258
X-HE-Meta: U2FsdGVkX18KhY2PpKrr6zDNaGcg3ZnEXg1+7XHY3ve8eA9DZxdW1MLNRRuQxukHe/3vr7Jhlww1T8xWNhlkVmuWlMrvQEta75RAbtrQGcnwPNo+UK84mrfZpqbQYYX2YtPZHNik8jUohukHfw7W0yDaL4nsQTMzkVvTk9BCblfokNCrbHOnw+tRv4iuV2lLeIkiHSDtebbhbVFIj8fDXKaws04QzuxuKldOVMIBfqDUm8qUZzgOP/zjz1E8Q8hUF8RnKHEZVetQdrowOnQw6IXw81UmSYNLxjoqE5alL6pAjUpQIDi9SJibSkJvIlvg3b6cqG19I01JZyJVP5rvJrr9h2QleMWFkpAv0AeeFRoRCQgCxpQroahLPivIanAykP8NTqAfq+1xU38m3hXXirLMgTKWwQZ/yVLsTmS6N/QAoWCCEuPNFCnNJ8vu1Rl83xZ3piGKdm572aiMwKdhzBGXDIo8KUUjtzcUE3MbvjyNNWuW4rXvz3d8Yu8iIDVzQ9NL4FbMb9dJ4HPSF98MYLvW0cj0l05L+hv2ND4TOCrbJQr1BU9/cC3VqhTgaAeIpJxPzzLtyorSQEEcIjSZ10RVTdrOkr6Yl3brBMEEZUnVAbt1KZRVuu4xapSm4I/y3QQ0fmGjll663y8mxKyGnQgxUavM8pypmICH+4CnR3XKsqVpW6SmPiBJtL6poHktAjNNQt+V3e2/+iIRVG8mXDJxhmTvyiMtrv5E3LPXdl9OVtg6z4uYy/mZ/Hb6ZMsHbNHQ5UmaA8b06u8RgEKfs1NmrqYzDPPzhVHcPOb70EZwHXdEz+vEwOkYOLULx3MMqGNKk1d9gfa5YZ6HoLTctnDhPLTloJ7+rHjnshqkTpjWPMhqyJ47Hz6wYdfLDvevBWgaYTQQKTC2qSjv0WYB6keA4diMEXzyG9x7O9rGauZlWEwc3k8JRpXWa0gxGeubcW32pcu8zfE2o+iL9Ph
 i2ePxZyW
 LPdpYOGuQiOV9uvhYMNKRdVsXzPHPs5YKmEVsWtG+5CmgtaDghGd2fht27d1k9+vjIpB429zQWdeDjQB5hyJV80o4ppVPgNzXMuqDrcqt3GfFjA5DrXVo82TS/fmUfy3IjJ7//XCOKnEjPHhH7ns6vSYsEXDJUo2vL0eLLboGojt1SjIUiEAkG/kCT1JQ1nGjC47daOiIBdrKrJvEMEh9ptT2g/XTXpqnuCCIJq5NBtSL3iVrJywGFee7q8VBwLgF0wg4XzedvzBg0tesbCQP1a5w5YbFXCv1F6fKdTAFLBq5hGoXDRMwHN8VnKrqsU26zFqXy554pDyBYxR2PIAWMlqxo2klaa/mRapgga/ildd0h3KqKGMVx4tSuQmkgOAgzgZHvNEEI0gBzT9D6wNLhWYBJ+fjh16JIZbBsx9ZPQzUV9BaqO8uO5BsTz0hYs9lGGx9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two fixes for memcg stat updates made in NMI. Both affect only the
architectures where this_cpu operations are not NMI safe but atomics
are (CONFIG_MEMCG_NMI_SAFETY_REQUIRES_ATOMIC: powerpc, sparc64, and arm
and sh where cmpxchg is NMI safe). There, stat updates made in NMI go to
atomics, and flush_nmi_stats() folds them in when the css is flushed.

Patch 1 fixes the order in account_kmem_nmi_safe() and
account_slab_nmi_safe(). They mark the css for flushing before they add
the delta, so a flush on another CPU can run in between and miss the
delta. The delta then waits for the next update of that memcg, or never
reaches the ancestors if the memcg is freed first.

Patch 2 sends the MEMCG_KMEM update in memcg_uncharge_kmem() through
account_kmem_nmi_safe(). memcg_uncharge_kmem() runs in NMI when
kmalloc_nolock() or kfree_nolock() evicts an object stock slot, and it
still calls mod_memcg_state(), whose per-CPU read-modify-writes are not
NMI safe there. Hitting it also needs slub_debug and a page size below
64K.

A separate series makes percpu_ref gets, puts and releases NMI safe.
The two series don't depend on each other.

Testing:

- Built for x86-64 (W=1 on mm/memcontrol.o at each patch), and for
  ppc64le with 4K pages and ppc32 with LLVM, where
  CONFIG_MEMCG_NMI_SAFETY_REQUIRES_ATOMIC=y.

- On x86-64 with ARCH_HAS_NMI_SAFE_THIS_CPU_OPS turned off, so that the
  atomic NMI paths are used, a test runs kmalloc_nolock() and
  kfree_nolock() in NMI, through a self NMI IPI, across 8 memcgs.
  memcg_uncharge_kmem() ran in NMI 7 or 8 times per run, and afterwards
  MEMCG_KMEM matched the page counter in every memcg. The race that
  patch 1 fixes needs a flush to land between two instructions, and the
  test does not reproduce it.

- The cgroup selftests test_core, test_kmem and test_memcontrol in a VM
  give the same results with and without the series. The test cases
  that fail in that VM also fail on the base kernel.

Shakeel Butt (2):
  memcg: add NMI stat deltas before marking the css updated
  memcg: make memcg_uncharge_kmem() NMI safe

 mm/memcontrol.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)


base-commit: d0d65ff2e433e741c23715e8359c4a248d432179
-- 
2.53.1-Meta


