Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C3B8606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 22:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBoVwgjk
Received: by kanga.kvack.org (Postfix)
	id 6670A6B05B0; Sat, 28 Nov 2026 17:15:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5F0CB6B05B1; Sat, 28 Nov 2026 17:15:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4B8286B05B2; Sat, 28 Nov 2026 17:15:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 14FD56B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 17:15:32 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 6839B40785
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:15:31 +0000 (UTC)
X-FDA: 85485935262.08.DE1E4DC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 710C9C0007
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:15:29 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nBoVwgjk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795904129;
	b=Qkr11kEE24EiMMkIwo+jnrKoVW8RayVnTsID76GM2d7j+BW1IJ9QnUXEuhN0yb5fjpOY6c
	Salu76shAf+oqJo9U4q7JYaF3Uf9mkWPzs2pGEK18VnNI1hsi3jVehMtgpyk6nuATx0N3M
	JFE5+Mc1GrKib/iZiW2EBo+dHUlybcI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795904129;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=lMbAnya0GKnhX0Sm1A8a/Fvkjw4LC5DoZ0NYB1EM2Dc=;
	b=HgHCzFeK88VVMc9v5GMuee2GYR3a4ZCJsHHRHMwvzTPh4gWE6b81yuv/ZPNTELs427oG10
	B51vusRN0mGqbGL2tuHASyqSo0EEwrGoLAIYFEdcXU5pnicPcvlbohxkW12s4NCNHKE8R7
	VOhHv6DD4c2Cxps19pM4wRoD4I7yDT8=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nBoVwgjk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BF52A407D9;
	Sat, 28 Nov 2026 22:15:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 827201F00893;
	Sat, 28 Nov 2026 22:15:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795904127;
	bh=lMbAnya0GKnhX0Sm1A8a/Fvkjw4LC5DoZ0NYB1EM2Dc=;
	h=From:Subject:Date:To:Cc;
	b=nBoVwgjksAZ+Gp1a2rvF2qJK4kaUS4YsFrDxQW2nwdY3Vfu27u7vB/I1/U5XIHtPX
	 ij48gyjji/0oYcMfHvwyinJRGzSz1MA9ICAuizJbjeMdNUSeZFGg2YfQLJOtE9O0L4
	 A8RBCz+SPOIaWcVQhkhE7r2UnYjYp3Xii/M/G8YCAV5bS1USaj6L9c8BLmCChH/5mE
	 BmrBIhmrDPHyit2dOojnJKiOJJUZumeLoHx+0jacgVJzWrk4Yr20xn4N4f4eV7phHg
	 CJ8wSpvMwYJMezKv1MB8gu29BV73iY9p3TfgFiMNxZgmNT1dL1uznkLMUiSZQp2DBw
	 V/evNCds4siqA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH 0/2] mm: don't leak PFNs of CoW PFNMAP mappings to user
 space
Date: Sat, 28 Nov 2026 23:15:09 +0100
Message-Id: <20261128-cow_pfnmap_pgoff-v1-0-ad3733299f24@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQrCMBAF0KuEv26gyaLUXEWktJOZOoJJSNQKp
 XcXdfk2b0fjqtwQzI7KL22aE4JxnQFd57Sy1Yhg4Hs/OOdHS3mbiqT7XKayZhHrowwnGp3EntA
 ZlMqi7195vvzdnsuN6fF9cBwfnJ5ixXQAAAA=
X-Change-ID: 20261128-cow_pfnmap_pgoff-2df69c81fd0c
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
 Andrii Nakryiko <andrii@kernel.org>, Nicolas Pitre <nico@fluxnic.net>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Jan Kara <jack@suse.cz>, 
 Stephen Smalley <stephen.smalley.work@gmail.com>, 
 Paul Moore <paul@paul-moore.com>
Cc: Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
 linux-mm@kvack.org, selinux@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2132; i=david@kernel.org;
 h=from:subject:message-id; bh=sZW1omnoKF7vHXNlE8OaGNe3otxgj95d0SwpMdc/6lM=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5gwrrE846fbq+5ZjHZL7tjTsnzvzuuW/21XjFQ39KU
 g+JOtjs6ihlYRDjYJAVU2QJCr5v8PLlutpqNz5mmDmsTCBDGLg4BWAiVcmMDAtYbVNWbWvcYM23
 21u2NKbvD8cHj4mmR6aW/zjJULJROIyR4aP8tzO6GbFT2e4aVHRt1rqReGzV9Tc7Z2c2Nmy3Dv3
 xkw0A
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Queue-Id: 710C9C0007
X-Stat-Signature: a9eea3wpjtz5pbnmpduah93wkmbsraqd
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1795904129-13324
X-HE-Meta: U2FsdGVkX19jIuLz7jXWyjEk6x+Oxu+IpyHUOUOjYnGSJ4Ns/goOLC9QqrXbOx6BnNLZYdv4FFTGemINfHC1+l61Om0py2xH81a3ULgUzB6nRyrU3jQdz6CNiIYZ9LCYtl/gx61gCsWnXZ9lVw/p5jzPpgdrqA/v1Ck1Tnv5KlCCrDvhE/L2fJ1rCpf2BwKJlmmCce1knk5O8jGA0HmTPmTji/Dm2g9X+ibMT58AvmK8lx6npEY1RLSE59nnNwWoYbZQAG4+WWU9znPeBy7//4J2Lwrs5ZifqrkIHYK1bs/Tzp0CGTQsMu58K0PY3DHA0bS4cRxbEIu1U/PleQbjoQIN+eYUBreS3FJ2L4rOByo/lVVCHw7j8GLGoxmdTKNfDEZUxv865SGBJw5QHi85aF3wOqwcs9lfsB881hvXtGsvNDaSKtyp1OqAbTvlfbhxZaRSwE4MsJKG2GcWBuM1IrLRGeYOZEtJj0tR1pd+rOB/7aIxZdh3ou8+wUfrCBVVR0cglUBwcpb85uuBulK/O7KwV9Z293VKfPiRNjnwH5Pp7SwWi6ueG9xm5e34gfcN+kn879B5q3h8nzlofKfMhE0yay9BFbWpIji19n0C2SqLw5TbRlZ1EhoQvl5bvT/AceZ9coiJIjh+2EQ6An0cDdxwxjsOE/6rIi48Z0icizIbnFplzCM2NHo+jVjNfdGCcDCyqQQeQIko+biLaM36Cr4r//F4KQ5kjtIsrFl398aexlwfa2a20fNjekKBA2kFRmHweEqWcqfxKOOgjPmaKa4V9+BYcUlLE+9VX01qoNYgopWU8RI1D+wRLvkRCkdXi0ZIGUI3OwaLpQJdOR6YqMgRyPqN9z47VOtnGykGRs9YTlieW01gPTP+/p067Gn3ei3/vi9I3aPeGkAe48NJdlDAVTNc0AMw/19CnamL06/+7vsJVkwSCqpqBg4L5ZTPTik31SgFLs+h0OZEAfY
 CqT9RhTK
 TXnNnR7nXtED1VxLv9P9dhjm1QbtXME92cC9Ly0TnVsB3xIPJvrqz8bVfZdVwtTGvQGKnLhjkvcZXT9CeDvkc7HV5IpkGjzd22eVZ+/G7ZJH9HU4+hNIMS77z9Jw76He5nWH6xs4j/Y8Tf6NPBQy02oQPEZABtB5Kv4yvgC7BZiGWCbpGWp7yjIhCo+x9jO+orr7TY5hnkvxUDp5qiQPpz5I6hes0L57l/Nzr1edgvE9wGX2W2ILGf0SpOmtM4SswgaBJV10+Fv89QnmfqVrSE7MRqEGUX5Tmvq2dpO+3QuZ3P/rTuRp9IZ76AntIu1qvslRzXB0PagpC5qzCesjb5UNLNIqjc+ikqpQSn+vGC+7rhu+wuSWXAMT4AhsTlGCNI7Y9yYFpIfnyqrk2fxUR6HV8Xqo1PPU7o5tI84h3bqD1CgoXyc+f4VW77Jt5cjf9nC027VtxB2ELhNDIbvjMlosISa/rmjqd+YajFDUxozD5/OdmWLOJ1NHH8RKdz/ZlIc5jBdzvinRUjLQ7vWtrwGj+RC6i/sApAwQEQ602FxsRqEE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

remap_pfn_range() stores the first PFN of CoW mappings in vm_pgoff, which
is exposed to user space as the file offset, for example through
/proc/pid/maps. Ever since commit 8be71e1ba093 ("selinux: mark status and
policy inodes as immutable, drop status mmap write checks"), this exposes
the PFN of the selinux status page to any process. Let's store it in the
anon page offset instead.

In patch #1, we teach uprobes to skip any mappings not managed by core
mm. So far, uprobes only skipped CoW PFNMAP mappings by accident,
because the lookup by file offset did not find them. This also fixes
existing issues with VM_MIXEDMAP mappings, such as cramfs XIP files.

In patch #2, we then stop storing the PFN of CoW PFNMAP mappings in
vm_pgoff and instead store it in the anon page offset that Lorenzo
introduced recently. In contrast to vm_pgoff, the anon page offset is
never exposed to user space.

As a side effect, such mappings are now found in the i_mmap tree by
their file offset, and cramfs direct mappings no longer report the
physical address in /proc/pid/maps.

In ran targeted tests (PFN leak, CoW behavior, fork, mremap) on x86-64 and
32bit arm (without LPAE -> no pte_special() support) and selftests on
x86-64.

To avoid conflicts with Lorenzo's vm_flag conversions in uprobe, this
should ideally go through Andrew's tree.

---
David Hildenbrand (Arm) (2):
      uprobes: skip mappings not managed by core mm
      mm/memory: store the PFN of CoW PFNMAP mappings in the anon page offset

 fs/cramfs/inode.c               |  7 +-----
 include/linux/mm.h              | 10 +++++---
 kernel/events/uprobes.c         | 30 ++++++++++++++--------
 mm/memory.c                     | 55 ++++++++++++++++++++---------------------
 mm/vma.c                        |  6 ++---
 mm/vma.h                        |  3 +--
 tools/testing/vma/include/dup.h |  3 ++-
 7 files changed, 61 insertions(+), 53 deletions(-)
---
base-commit: c5941b1abeffba401f7f9cbc8c4f0c5da75dcba5
change-id: 20261128-cow_pfnmap_pgoff-2df69c81fd0c

Best regards,
--  
David Hildenbrand (Arm) <david@kernel.org>


