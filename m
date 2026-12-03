Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0EA7D606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 12:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H2Ovq8jx
Received: by kanga.kvack.org (Postfix)
	id C130C6B05B2; Thu,  3 Dec 2026 07:33:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BE9C76B05B4; Thu,  3 Dec 2026 07:33:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AFFB56B05C4; Thu,  3 Dec 2026 07:33:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8F84B6B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:33:44 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 272BFA8237
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:33:44 +0000 (UTC)
X-FDA: 85502613168.28.9F5583B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 5F3BA1A0009
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:33:42 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H2Ovq8jx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796301222;
	b=on7s9ynrD9NO2ULQodyw6tyN8xDLd0xPQJf+hOmSe/RVN/yhVPMHelxKpiVuwPUJTC1MNM
	xQnllMT3k732T+pce0eeoSrr5PYV+XhJtg4yr/Y6ejqIBWkKcR8hkFx436cRwjFzUGd172
	/VV5PuCJu2YVVyciOaobhaTzkqzkYFI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796301222;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=6rXaJdNc2Gn1PIpi/28z2sUpycJUQ8TV7uArlqLAWjk=;
	b=DEhzmNka5qf/3E/3co12cqcq0j9niH780J82+gZ6xe//EUB9GJTVMIJkQFPlN37RiXTxnx
	L8cSAnq0UCB3xMSAHCu3iplFayuQGsaYhOHgLTsBBejaSmsvc5sKvlwtu/LBM6FYhfgCVd
	QnwZGR7fDtJVL/NJ8c9TuKc2ej6hbtE=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H2Ovq8jx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9B6E144F51;
	Thu,  3 Dec 2026 12:33:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B5D01F000C1;
	Thu,  3 Dec 2026 12:33:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796301221;
	bh=6rXaJdNc2Gn1PIpi/28z2sUpycJUQ8TV7uArlqLAWjk=;
	h=From:Subject:Date:To:Cc;
	b=H2Ovq8jx5S6bc2X2v+9BHnqzDhPF6dfgzSvfavnWtCb6s2VnKvBeI4MzePFGNIIQd
	 e7kvCFf94z5kVW3BK2VyLgz4KxkhAv251HmzeE5DGShiM+ylcs6XTBwNkPvHVGjRqK
	 IUfrvXs59jjYpmOMlxW75R69ihmHCoD0YBRxXKjYC3Tz5xE3zjMTq4lTwWZtNeyk9T
	 msdVC7bWS+LhkUrCyk6WCpyM/hDc2rWe4iq/KrlzRvaAMpU+0YalatmqEkcsVjnISg
	 EN0tc2i4xGArv6bOnj4C216uBRxVxWajgamzfEInBHpJfK9O7Vhp1p3qRJE5OHzNVw
	 s8k1umpKz9mig==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH v2 0/2] mm: don't leak PFNs of CoW PFNMAP mappings to user
 space
Date: Thu, 03 Dec 2026 13:33:23 +0100
Message-Id: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33Nyw6CMBCF4VdpZm0NHQwCK9/DEILtDNRL27SIG
 sK7G3Dv8iR/vjNDomgpQS1miDTZZL2DWuBOgB4615O0BmoBmGGhFJZS+1cb2D260IbeM0s0XFS
 6VGwyDTsBIRLb90aem99Oz8uV9Lg6azHYNPr42T4ntXZ/+EnJTHYmP+Y5VhXj4XSj6Oi+97GHZ
 lmWL5MY1YTDAAAA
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2548; i=david@kernel.org;
 h=from:subject:message-id; bh=bWvceL/4/HtrwUrIBUZ4+CLySuGksXaySzNT/ryAMHM=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFE6ct3WbFs7jVbGLYwg+9kbLLlJ5bG8yeyS33dc40F
 7VtPTZzOkpZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZhIryUjQ5utmNn2O/+k1a+f
 ObUnwKvzr1HBh0NsGcHGjzsOnxM+/5vhv4fuxEuWU95nLHFKD/wRf5LxyO0mvoZJS5gfMFUoyu5
 05QAA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Queue-Id: 5F3BA1A0009
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: znhb3cge7p34kdjnotmnaydkq4j9yc1s
X-HE-Tag: 1796301222-509315
X-HE-Meta: U2FsdGVkX1+hCS39yJRxZqYieEGirbyjKv/I+R/8ht4RFdc5+rCBhdpHvHSRPCchZlRP0D4T7DUXZO4QtcaFyYMvqZua9LB0ZKZWzCSefjS7VP0oVHlczaLwFy0E+Xhv879WoDUW8k35qhiM/bqHoweBjTWUV/sou5qixhARe6qHc+zrqWJlDR/1g14Rbmec1xHO25OHzbnx3vW4YIcpZSyE2LarINhFYimNXJLKZNWGvFi9QrXNcM3aDjo+I0CJCCDtsun1oQjyIBE8m7CeTsElivrePbg53uwB9tUA6ejeQSpAqQWuYnWrqkN9FQDO8ifhD1HMT491BkBtDBx30tI3Q6apCuu+hXlp10uY6wfxVBk/WScC/sQtDhYXyf2xSRuW9m90saG/JFn4C+okzeW3E75RxTNlhx3Cej5CSvkz5KX5QaRIVIliQ6Hg5Gpf1Rr262zhLkW5QG1uuSt8olf1GQoilYQZHmwYLjDFvKhSuEFvYmnCy/Hksn2pEfQJCynOewW/y1e4WEADlad1Ft9DUVwmJexCllFeFopILYK3dgarL48n/HCPYsiXQzbfZYxJlR12gMJIkTk07FEUESDDFVDRFXyil5oOBMnIcyLjncFP3DM4Gys2qZNBNyDPIUaG2anlCyTaF1v2hmZRYTm+t/d79Gj5oXrSzI34wYfenAPRY18aKA26kVp781pI9+vWVy2uXer5bRXKYLfc7xCYUo5GyjkkZfUkViOWz+BnR8LfaG9cQBZVV8jo3zmoUHYQI3gkA56e8u1xBi8vuC/2w2Rs10zl3VzTBnLpr3nAOcgcsusMXix6qQ/SpoVaukxeeoQ+CJZFdTOHBlxaUWWutRHoQ2EkWNWFmGopS2AlJE7pTk1bHCYhhxgXt5cBdGeLBrJ8MFR32O5UvEScIQ9wLZ/e+wsbE/uut6hd7fWxF7OTMKexshkZW4qvrLL6P/yKQZB297VJljprxKr
 +17ANzwb
 Q9WgerQGylLbqWEvF+u0eNAeYp3TpI4QagPI5YxSYdJskxmHEp9m6BcvpcPbtFkVt1Lq3jF6NEern1EWt4GfccQM2eDyyQywCM1LWtH0j64yIJRXDzH0ObMybwo7RkSHCaxfnHgKfFUdBVLcEWWFeAJVB6xuYYYW5Fe6Nn8MTDo2hRjUs9TASJqAnt2cHSdTqlWL0lpav6CKoG2BzsJ+FviWAAT9TRpVyAJmIKBSDcbkLgV14etX55b8ZpP2pvmTPbrlMZ9pmKmYpKEWYcGmT8U730T0KxNnxPF7TkqBv0UYBKT8dlMM587ebEqdnIK2fojBX3eajMQXiwQcRQOY/eFEoVTSdbOErF3k/nXS0RnDklr8xUDcaFoJk+BWATC3eLAGyIPHaM5iYnggLBHonNHzpRzw5jxmTL8EKyMPV/uKQXyB1+p+zrbApXHWJXc29kU3mkVp5X5uyhwojH8F+7P7WLQuSSdfI1MRrNikYeGtV3hnhB37D9aruGitZsdXK67EOTJIe7faTmaOojQjvpESCo9PcmXnF1esG6Ito5JkGsLeqQ/Q4CtZkkK35G1xJ2JnTaLRu7pP3YYf9RhpxqMGpPcLb39mu3iCz9XYFotshleS+xcNeDb8gljT1xunNv4OI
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

I ran targeted tests (PFN leak, CoW behavior, fork, mremap) on x86-64 and
32bit arm (without LPAE -> no pte_special() support) and selftests on
x86-64.

I'll route this through my tree, likely after the next merge window.

---
Changes in v2:
- Collected tag (thanks!).
- "mm/memory: store the PFN of CoW PFNMAP mappings in the anon page offset"
  - Use vma_is_mm_managed() instead of vma_can_merge() in copy_vma().
  - Add vma_set_cow_pfnmap_pfn() and vma_cow_pfnmap_pfn().
  - Drop "unmergeable VMAs" comment from the vma_start_anon_pgoff() doc.
  - Adjust comments and the patch description.
- Link to v1: https://patch.msgid.link/20261128-cow_pfnmap_pgoff-v1-0-ad3733299f24@kernel.org

---
David Hildenbrand (Arm) (2):
      uprobes: skip mappings not managed by core mm
      mm/memory: store the PFN of CoW PFNMAP mappings in the anon page offset

 fs/cramfs/inode.c               |  7 +---
 include/linux/mm.h              |  9 +++--
 kernel/events/uprobes.c         | 30 ++++++++++-----
 mm/memory.c                     | 81 +++++++++++++++++++++++++----------------
 mm/vma.c                        |  6 +--
 mm/vma.h                        |  3 +-
 tools/testing/vma/include/dup.h |  3 +-
 7 files changed, 83 insertions(+), 56 deletions(-)
---
base-commit: c5941b1abeffba401f7f9cbc8c4f0c5da75dcba5
change-id: 20261128-cow_pfnmap_pgoff-2df69c81fd0c

Best regards,
--  
David Hildenbrand (Arm) <david@kernel.org>


