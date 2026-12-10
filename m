Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB3AC606A685
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 14:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MA7FqUBE;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=CFCEZRu8
Received: by kanga.kvack.org (Postfix)
	id EB7536B0857; Thu, 10 Dec 2026 09:31:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E65C06B0858; Thu, 10 Dec 2026 09:31:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D53606B0859; Thu, 10 Dec 2026 09:31:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5AC7F6B0855
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:31:14 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B7634C076C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:31:13 +0000 (UTC)
X-FDA: 85528310826.11.F791BCA
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	by imf16.hostedemail.com (Postfix) with ESMTP id 099EC180016
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:31:11 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linutronix.de header.s=2020 header.b=MA7FqUBE;
	dkim=pass header.d=linutronix.de header.s=2020e header.b=CFCEZRu8;
	dmarc=pass (policy=none) header.from=linutronix.de;
	spf=pass (imf16.hostedemail.com: domain of namcao@linutronix.de designates 193.142.43.55 as permitted sender) smtp.mailfrom=namcao@linutronix.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796913072;
	b=TJg0xKK+P+lpbdXOYQYnX7Nu3qD8qm98PTPxCgxa8LrKrExBqcAwwK+YOWTxP638QltzWV
	JnTJZL27X645WbiKIgTaYo8mir5Bb8TYoRXu8cJNbGgT6r2iGbqFxvY+ClhKbuuIB+ajNA
	I5JYjWHCYptyx+FA1Sh3VpKOjK47NsQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796913072;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=CR6jDR0RMBejGF+Q7CucTRtdbfT/FmYFhKam6TTwqHU=;
	b=y9KTIRBgY7BIq9QLkRgC6/uUugRWS0UsHj0s0yUYIi8j4RbkzodTx2s/vswiYVIZ40pID0
	hqm2rZ78ZKmwYs3iXsvQfkwxHdRmaLLjjclP9zHYhUZes0wYOZuJOh3RoP9mpWmMMHNP8f
	Q0Ij6d6wjTgxs7N28vk7z1PPihmjNRw=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linutronix.de header.s=2020 header.b=MA7FqUBE;
	dkim=pass header.d=linutronix.de header.s=2020e header.b=CFCEZRu8;
	dmarc=pass (policy=none) header.from=linutronix.de;
	spf=pass (imf16.hostedemail.com: domain of namcao@linutronix.de designates 193.142.43.55 as permitted sender) smtp.mailfrom=namcao@linutronix.de
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796913069;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=CR6jDR0RMBejGF+Q7CucTRtdbfT/FmYFhKam6TTwqHU=;
	b=MA7FqUBEjNlzWsol4YQpc1EUuj1rtfY8n1vvh5rAAQtUAxbdUSDaiIB/QXnS89ralOhZCi
	POfjf/TnNWIwM7AqU/E56pvVEXvY4zMJ9l8ljCumuL+jVwZFkKuaNRYKbxAgjPl8lF8DwQ
	kOrENsbpWTMxeG85gjeYvCZlJhBgSG69GbbnR6vC1xa3kn0GB7285r8h9nbzHEFHv1IqXl
	2r5du8SS5vEhXQdkV62JCUwfZTFGlQCGp+LLNNsVPnLi9hKRRMmWLjo3A0c/jsgKddaNjv
	7ldiR1aI1dmHXGHAQy4yQh6DsrumgNYQM6T/TD9GGG0MTw+AqfdJUhjYHfJtVQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796913069;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=CR6jDR0RMBejGF+Q7CucTRtdbfT/FmYFhKam6TTwqHU=;
	b=CFCEZRu8AU72wOzKBiFunsme4KRZYz/owPRDj3j7aPeo8jtJZNqMTZix5m7R4/bL/FavVH
	z5MqnIJE/+BZp+CA==
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Justinien Bouron <jbouron@amazon.com>,
	Nam Cao <namcao@linutronix.de>
Subject: [PATCH v2 0/4] Clean up pagefault perf sw event & tracepoints
Date: Thu, 10 Dec 2026 15:30:58 +0100
Message-ID: <cover.1796911662.git.namcao@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 099EC180016
X-Stat-Signature: 67hnru1mhu9x6uomtcm133cfyshof5np
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796913071-45043
X-HE-Meta: U2FsdGVkX19aUfJOIZ8YvyJAQyxhoadKJR2aQQ55DdM/H9eQltGDmP9jdn4N1Qn+0gs1XqDh8QxBN+p9XET+FOipmMJCxYsEz0BTgB6wYymF9BQQbUcrRHpFNG5AKZh/23HBs09QyoQB3YWHrEbGTUUlWNfEX6sU2jc0dOqxJvXeKQgWAJRkCcWB+zFeE+Pu9DYr9ZizJZmW/MaOp12mCBSSNsd5zRV+QK0ipMjuhmie0Iu6irO0t0olgz1RM/Gatm1KJGtOQHO0vpPRDcKvGTTLSBDIdUBlrZMb/wLpRvp00tn51Lk54PdwTR8aCikRSXjqE6SSdJd9uP33XItC/YIRy6ybKdbzaC9sXxHEeOE2uauJyI2VRQxD4ZVZaFTWcN1Jt/5v+ISRAqPFh6x0rSQ9K1elLjG1O48EsC7BrsHt7A87TG09RcdqOp9YK9oyEdiKsQc3Mc59nGzU6ZJr1Ob9nUGzGUAqnkjbePsM/oU9hJ87FXTgD5jjCDgVJJKBfrEpgg71CU00oBFCMjAOQlp1d6a+C/n+pAzrNzkiTkmyZuh81eEm2SHM5a+E65pEuHoxS76B98q3HfXHhaVjhWwER/CQYjXvKASUNVB2qfs2uKs7u9NFtMZGlKM081C7e0UgvwnC1fTtVQjVO9PFzhqmmf7Sh3FXbKE5gEIOYFVUBE8WUze4fIxkiMgpH58Be0wpKsjnqYLRunNvXcK6vdVGnRTESI2Vla/7bnUknh46PJ0rLHG9JxYijsPi+Z/h0nPiyNmxuEBVPS/lxh23lz4frUkJ3Ye8Z2a98vOZc5WEX5sDhFsBKS9ALtI6FBXLRbS1zyeghPQENcbWTPXQCOOR5vlse23w1D6iYz1It2p1W32Fe3ozQtDsIFU1L3CbkDC1VHgQQdmiCBvzaiHKxrwcQNMJK2unOCfYXpUqgeH1HE2MFWcnTqhW4m9e0RHpYC9W+MbpmOCWwge1sS5
 L/whIR4S
 vGm9Z9kiOY/nfCCBuYzV8yml/3R3v3ByZ1Y/ydu08rD+G9ZnssKHJKoV8ACnd1ogOavukEO3DK3AYRdUi9F/Wh2Jejjt9I2MfDFsmhb7Dk+TygS0AeTMVj5kF18WYK9mCAexUFL5DbNJ8HPr5CAy9NcHJWNz4eRs4LW6RB1cSEDnnkMXFJSWdQyVq7/Qz7b7qe0GNV/nMBXpBNRIDxOqGVagrLHT6HVmODo1IwiKT5H6o9wVHVo2vBUYfRMpu9Vf/Zw2I+JvFTcNNEljaVYwOSlHZF49BSVmYwdAq08yqUGm2Y0137gzZ9ak3WOlkqncYNPV2qfAkUNrB8IQzpWjTAw0xKdLXCzYgUDiAso6RSYeSaX2PaiBI3RTCdLapNNVmeMtxgqw0cqMkI3Fw1ffrLTZqiRSB9uzWfO642LRh+dyewbOD5JtMhyGZFSNaoWbi+dXdy7cIlK5WB87E1WmALnq2Gv7Z3P5YxdS+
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

Nam Cao (4):
  ARM: Add missing linux/string_choices.h include
  ARM: Pass unmasked fault address to handle_mm_fault()
  mm: Generalize PERF_COUNT_SW_PAGE_FAULTS
  mm: Generalize page fault trace points

 arch/alpha/mm/fault.c      |  2 --
 arch/arc/mm/fault.c        |  2 --
 arch/arm/mm/fault.c        |  6 ++----
 arch/arm64/mm/fault.c      |  3 ---
 arch/csky/mm/fault.c       |  3 ---
 arch/hexagon/mm/vm_fault.c |  2 --
 arch/loongarch/mm/fault.c  |  3 ---
 arch/m68k/mm/fault.c       |  2 --
 arch/microblaze/mm/fault.c |  3 ---
 arch/mips/mm/fault.c       |  2 --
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
 mm/memory.c                | 15 ++++++++++++---
 22 files changed, 14 insertions(+), 83 deletions(-)

--=20
2.47.3


