Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D6997606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 10:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0l0GmhKb;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6h6KGHfm
Received: by kanga.kvack.org (Postfix)
	id 814F76B05B7; Mon,  7 Dec 2026 05:01:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C5B26B05B8; Mon,  7 Dec 2026 05:01:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6B4716B05BA; Mon,  7 Dec 2026 05:01:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 42C1F6B05B7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:01:13 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id BA09380944
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:01:12 +0000 (UTC)
X-FDA: 85516743984.05.A760FFE
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	by imf24.hostedemail.com (Postfix) with ESMTP id 31A95180005
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:01:10 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linutronix.de header.s=2020 header.b=0l0GmhKb;
	dkim=pass header.d=linutronix.de header.s=2020e header.b=6h6KGHfm;
	dmarc=pass (policy=none) header.from=linutronix.de;
	spf=pass (imf24.hostedemail.com: domain of namcao@linutronix.de designates 193.142.43.55 as permitted sender) smtp.mailfrom=namcao@linutronix.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796637671;
	b=YjaMA9p9MCYd67jbPhn4vAgK+MFoQIZSwfavcAP9eMY+IJ9/y8xitBmFquaKZ/lUiVfW2c
	q3WhW6XrE7TAlSSrE80fojuiPFpaaQtuZKHy/YB6HkLt2z1heApKLCTeCzeOAHLmsU+zob
	WfDs9/VuvAUwvKhMgN9e6oafoXK8M2A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796637671;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=TACbaRMTMES0xsx0ijgXKwKF0ZmaJy1l+LLPXq7BlEM=;
	b=BMfc/YslXhrMjdLxiCvhi9EDqhiI04eCfHJc26sidA4/6V1NX2+IIkRb0hiGM63OL/Gj9A
	6NMsdedDWpM9s7A8EEYVHno1qsilYPkyXr6pXuABonW65Zl7/yelSw/cx8EH+xPe5asK8B
	UTIxee6YrHU8bGn6AxxGoxj07R6P96s=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linutronix.de header.s=2020 header.b=0l0GmhKb;
	dkim=pass header.d=linutronix.de header.s=2020e header.b=6h6KGHfm;
	dmarc=pass (policy=none) header.from=linutronix.de;
	spf=pass (imf24.hostedemail.com: domain of namcao@linutronix.de designates 193.142.43.55 as permitted sender) smtp.mailfrom=namcao@linutronix.de
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796637668;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=TACbaRMTMES0xsx0ijgXKwKF0ZmaJy1l+LLPXq7BlEM=;
	b=0l0GmhKbzBMbvGMBl+eROkLjElcQj7raerPMl4sx+yaO5hE1Tv7KDUxitfFnX824KMdHH5
	eAtHLxtzlxs3coHfloLw7stiC4lhlLyBoC6rjUw06Gk8ZYOU+sztktbxpTTpMNXv+TM4et
	mbi8yo/T8EImjDTwzCxQyHvhs9SOvVURwxFTioyalWnzamIlXjHsl+hyekP9TuGwjxerDI
	r0Ci/YiWQ9vAtNBPzkuFlRx0ywpsu1IhnqvKAQ025KupRMu3xrxItRaNia0gnAS5Tgwap8
	GhrY65EkMrC5v7ptyKpia9b2PlDUNJryEJCcohr6WXk1UD0FeitoEw0Z/AIo2A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796637668;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=TACbaRMTMES0xsx0ijgXKwKF0ZmaJy1l+LLPXq7BlEM=;
	b=6h6KGHfmcPgQv4ZdSAxEXE6L7LDOVmZwh8DAGJtLQh0c1YBUktxQFOPxmh2OseryiT5AkX
	MqoE4TFNFPUKPwCw==
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Balbir Singh <balbirs@nvidia.com>,
	Justinien Bouron <jbouron@amazon.com>,
	Nam Cao <namcao@linutronix.de>
Subject: [PATCH 0/2] Clean up pagefault perf sw event & tracepoints
Date: Mon,  7 Dec 2026 11:00:58 +0100
Message-ID: <cover.1796634200.git.namcao@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 31A95180005
X-Stat-Signature: gh7nbt4kxccn3hhr3rha1o6yea6u1g9a
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796637670-351769
X-HE-Meta: U2FsdGVkX18kOfVhEgdARYvVYUrEVzaCHM2q2mszF/CBvyZrl53PyOTT8gZB7XJ3SAo7fy/187E/Fb8z8pmGjQRWZI7PIMEjk/MQDDFsI5mA8PBP1psqsxe864bDsV9LGwfF54+d+bfHD5vUmcZESXjEZx9u4x4YTGqn2YScX1UfQlcJfYcTFPAPVpAWFAg3bgLM9EuIH2NpFr5hDumT77bCBhar/G6B1FIJzDh/iKf1LFRzH15uMbzm9Q7kdyaGuapRPlhqNkgIOPLZQJ09+I6rYQZYiWggO91ijaBmUqKHaHgwWgtqsOEnbl5dOKa3dlABU+gDaeJxxnWGEOIrWFtgO6iy8h++KZ51/WrrwTwmyUA6vHeWC4unKLSePKyGj8JYedDYBDcXEwqFK+Sk/Gy7zHHeukjr69AtjrAs/KDf0NuzOHDTEDGWF2ACkrN3KQOZu8JBeYEtY72ZBx0eUYenoUTECgDufNCwJCbiLHQMXy6E/n8lNh1U8rrPKe1oK//bsKZuwfdkyGSIN1zBwuZhtsGYB8b1y3W7JPfFREe/YfTxiEbS64B1piahhfjcf61Nsi4c22uK2zr+Xu/8fLc1NdJoVGIxfyGDLbjJOxLS1cOnXSF9RsgGEk4ZukmKIKLfpcM98SgKTFJIBbLhEBrVGh6nCtndm9nCs8MNfLlsbz8ryQqnPCIglxh1oS7nJ6/jVhmT8HhiXNsKU2lGME1bOADhzWU1yGOjeU3akUZgdlMaGeOmPayDBAqXpJtMiAvYVdGJBZPDR05GA2AGdmUpfG21AXSVcqeNnXN3kGriIYKANmWen2Zo7sCjLakeY6huHtB4I2bD4hUtBY6IjUKcTL/KpBOLi1u9Nt9TOJ5MftDIGqoiCrAaoTRpSNPel2IaWxdSxYOd0kv2KbP9jpCsN/NO3kZqQXmNyqdbpd5GW0PrtjpyV1Gm9Zcz/U/2ZPz2Nmk4dS9E1Vj7qbn
 q7c6cdu7
 QfAneW4X7dhjcHhwUl2/siV0AuUGm1ReXkR4exjRTkB9aHSV03QaSOszgbygF55Bf8eOoo3aLmFvBmgNLWTKmq9nX7PdZwp/po3hOYgBsHo/B2yNMxqwi7s+fP0Ndoo8r59qZnZzZq0OHXNmdqGOoGForkWmbbxGBVI1xKZafrhyQ/0A+g2Iq476P/BZkek8YjnoltlqqcdpFyUYR8zh2TfzIvXnnPM1W6ZEI+1hZCOq5pvgrI0Qp6rodxkeBBp35TB2gqoGmgWdaDlbfbuvGm6zHcLNw3yoxwRCFiwMKnbdHIhX4t08qHAYUCt/OgXboQkhcn/rFGREhTYPo/LYD0hzkypNhYOFu/MI4hSoP8RAwxC/uPRsC7ZXnt4E4eeJj3XuRfcYFNUJr3rtjbQ3WjuCRI2t3T1UwAuGL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This series is motivated by multiple rejected attempts in the past to
add the page fault tracepoints for arm64, on the ground that each
architectures should not have to call multiple different tracers (perf
sw event, tracepoint) consistently with each other:

https://lore.kernel.org/lkml/554038c996662282df8a9d0482ef06f8d44fccc5.17459=
99587.git.namcao@linutronix.de/
https://lore.kernel.org/lkml/20260520045524.75670-1-jbouron@amazon.com/
https://lore.kernel.org/lkml/20251013035532.1793181-1-balbirs@nvidia.com/

A common helper was suggested which would call all the tracers. That
common helper already exists: mm_account_fault().

This series move the perf pagefault sw event and pagefault tracepoint
into that. This simplifies things, and also make the tracepoint
available for arm64 and other architectures.

Nam Cao (2):
  mm: Generalize PERF_COUNT_SW_PAGE_FAULTS
  mm: Generalize page fault trace points

 arch/alpha/mm/fault.c      |  2 --
 arch/arc/mm/fault.c        |  2 --
 arch/arm/mm/fault.c        |  3 ---
 arch/arm64/mm/fault.c      |  3 ---
 arch/csky/mm/fault.c       |  3 ---
 arch/hexagon/mm/vm_fault.c |  2 --
 arch/loongarch/mm/fault.c  |  3 ---
 arch/m68k/mm/fault.c       |  2 --
 arch/microblaze/mm/fault.c |  3 ---
 arch/mips/mm/fault.c       |  2 -
 arch/nios2/mm/fault.c      |  3 ---
 arch/openrisc/mm/fault.c   |  3 ---
 arch/parisc/mm/fault.c     |  2 --
 arch/powerpc/mm/fault.c    |  3 ---
 arch/riscv/mm/fault.c      | 11 -----------
 arch/s390/mm/fault.c       |  2 --
 arch/sh/mm/fault.c         |  3 ---
 arch/sparc/mm/fault_32.c   |  3 ---
 arch/sparc/mm/fault_64.c   |  3 ---
 arch/x86/mm/fault.c        | 18 ------------------
 arch/xtensa/mm/fault.c     |  3 ---
 mm/memory.c                | 14 ++++++++++++--
 22 files changed, 12 insertions(+), 81 deletions(-)

--=20
2.47.3


