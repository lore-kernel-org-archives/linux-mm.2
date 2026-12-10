Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 586A0606A327
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 14:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=zTiwez/I;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OTjBXMrn
Received: by kanga.kvack.org (Postfix)
	id 082C46B0855; Thu, 10 Dec 2026 09:31:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 00D046B085B; Thu, 10 Dec 2026 09:31:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E64A66B085C; Thu, 10 Dec 2026 09:31:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B54C96B0855
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:31:16 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 3A84D1C4116
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:31:16 +0000 (UTC)
X-FDA: 85528310952.09.DBA47AE
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	by imf08.hostedemail.com (Postfix) with ESMTP id 81A33160012
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:31:14 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linutronix.de header.s=2020 header.b="zTiwez/I";
	dkim=pass header.d=linutronix.de header.s=2020e header.b=OTjBXMrn;
	spf=pass (imf08.hostedemail.com: domain of namcao@linutronix.de designates 193.142.43.55 as permitted sender) smtp.mailfrom=namcao@linutronix.de;
	dmarc=pass (policy=none) header.from=linutronix.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796913074;
	b=MZ2co9CNVmZvp8asbWTUPFL4ZLiYOWM51bKyN3ccY8bcRSuq+M4i75KyfPtoUDROus4a8y
	8BOLMPU2ubh0xd+DHZj7msYNYfDPFI90ixVtoBHuUllW5tgu3QaEfjb4AMQ6EXQa0/h/Zo
	xRGWiYR31lRCrls46cd0iI3RH8U61OQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796913074;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iVZVV5i7/rzPLfeRrUEOJEGifhm5XtF8Rrx6Otht7NM=;
	b=fzfu6ID9WmWX5xQLodGdAuaRBogTYs8LCauHzdCp19WQd+OAq73TSugLZgMvQkFhoxFkaP
	IZWEGrq2ljqgACejKZO/ZByWxWn/kOLzVkv9S9eUpjOHMo7pqHY7BG9T6f81ezE0pEgvW6
	wNVh0YfH5AgjB5rv/FtqSdGDj2g3kEc=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linutronix.de header.s=2020 header.b="zTiwez/I";
	dkim=pass header.d=linutronix.de header.s=2020e header.b=OTjBXMrn;
	spf=pass (imf08.hostedemail.com: domain of namcao@linutronix.de designates 193.142.43.55 as permitted sender) smtp.mailfrom=namcao@linutronix.de;
	dmarc=pass (policy=none) header.from=linutronix.de
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796913073;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iVZVV5i7/rzPLfeRrUEOJEGifhm5XtF8Rrx6Otht7NM=;
	b=zTiwez/ILiLPKFg7XyoMp8IwQUH9Nf+XN8N8DYITJtEGlu5p5qqA4oV1Eq5O6moel7wx/H
	i4yUuEOK1uoYh1rW2erK/Yn88wdem+oAZdmddAkYIee/Fd3y+ckKPhC3PkSM6QU8zkVFdP
	sKEh9n1yTgMpi5SCOLA9JN/B2aPff9kVLY3alXdxmnqlTU/j+iAIijlRLYkySuEI7k0sp6
	mJKhFX5Kixbq9+IL59JGgBORzAAo+gLzwlY71rE/MAaHKFFVcsZ07CWvQeucGbEvBkDaGF
	uq18bxQxcRGWBEHEjYRo+UlDqQTbIykdBBDdm5Lr5ofnzPRzrIcazUYv8c5VcQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796913073;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iVZVV5i7/rzPLfeRrUEOJEGifhm5XtF8Rrx6Otht7NM=;
	b=OTjBXMrnSb4F8RVfhMuge5kVKGBYz+k0pCRtz8hIeMqxfKr6xjyR8EdaRy23b5T2FlpNSo
	AEclq5tsU9ypjYAQ==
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
	Nam Cao <namcao@linutronix.de>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2 2/4] ARM: Pass unmasked fault address to handle_mm_fault()
Date: Thu, 10 Dec 2026 15:31:00 +0100
Message-ID: <4ce48b881d7730ba98140085dbd6cbae4b8ed5df.1796911662.git.namcao@linutronix.de>
In-Reply-To: <cover.1796911662.git.namcao@linutronix.de>
References: <cover.1796911662.git.namcao@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 81A33160012
X-Stat-Signature: ux1oxo6wxf6pf3ygb717dgo4j3nm84ra
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796913074-319078
X-HE-Meta: U2FsdGVkX1/rCja7Rs9j01OMvRHWpENr2q4MpVEXlOR9J3mMXDJd1VJpqsnNfpWpv43YpDdjI0i8MliMqF1DaSWjqxpzIyALE7oZXdhat1liN//EBju5FXKpDo39k9w8E/o6T6tAbPhWKh3NMGR4Gn2VwxKgL8cgKNSoZYfKYo9gW1D0h6AoT+O8nR1HJzKBwGdZt6MGiqXFsyihQZoyKu8HityBs6+ms6CX+cNkNBwpChmU2aMxAzA89PxwL1LWMO8Qc0bNmsPB3dESYx5bkJpeWsrqLMZjsYMB9buP7SQ5t4WnHJiRBY6qLQR4Ut8bRMfnz2yERqmoY77eeu3iPOAHcx5wBDtqjKSvNY/QNOamgWb03nFLhGetScjW/QWtLOBFrgJlVnB9ZXtznfgQi/eEK7cgwJB1R+nRBbXIXQ9GSnvzIuYc91bcVYi94xJ0RGGkl5rd1FaDs97LJlchHuLkyZHOXFFfY3YshCtza28Tbb1TK6mtMzAF+Wt07biTtAiksIxvgxUN39js82OlnTyxd5/ephful938ovB7UxjBQu4CF4UtV+JkHYjwHQcemU9vpV3k1xogygPwoZ+cxq+C0rKv9q4HFTFJYxCb1SuV6b2RUnIRZcvJBVqLZ6R3/kBLl5crs8BdjQwaKUoNqDYfmWzWGJIgg/pzZzIB6wluuRQZ8iDy/t8XWGx5VqFRCxJa4WokAZNVS+TyOUgaLNgZk4wjnEYhiH3k4ADN6P96eR2x3h5z8JaE0koyhdYzNhihtGPDwmwsnpOMeDgqmxhWVvdXkBirxmGAaLi3MjyfbBySsS9vZ01eBatS/G7Eekw/b8ia2iGXbvsi5pzxIoddnI2Qc2HHIc7TU10bUaxerHNygymIYothn0X3EL3w5G2cuVWxhfGZR7YS2WzV5GvPH81GFAkK7qQDEVDKP/alepxcEXPzHO/i4ommgt+rnNX+j4zh89A9/xKKELS
 zj2BEjIz
 HNZmpmIZnuR4RfUwxVA3+vanY+NSBppPOk/93IA5v4DuYzO55FSq0RNjN2aFhm2DiYzt9BV1YmkSoXR47+DP1Y3OOBTHAtPcgWKNGwqBbkCuHxqNLmovJuXp5b1fj99CpqIcDZYPV+16Zc6pb+d7GAzDay0CfjARNQeIr9H9/bSr33k5k9zZJYlg9/o5J/0Bcx4aAd4Nfat9318NMT3vbRIC/JcuPjyhbsIfBWiy5LNX2uSIoriyrSjenUgmi4wykSllCUq7PC7rlBFjDHdXR0thlTVyNLCOqdgZb7z6UYrdhAaxTYRyfMBg6Gq48LTcNi7Oc7eE49RY1qziBLOmzCpScNn+jhUx8K8eJvB8n9bpCxpDuIf501LuPHNVKmrH+TqRC2fxUWpYBX+4dOWY2H0QN3iB2LLYjlKSp49xLahLGo98zQ24zIikv+3UgrXnQDJMJJLZ0E+oYge+U5dQa2JlDh8nTpN1kBczUlZl3GJGq8JljzGJyDyqpeCJkWKkQ5T2ivSYV6DRwezUl9SjqDn8G8aD+w6TQPm0A1gKDoIFP2K1t1TWrp4OrtfmhTaW1wu4c
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

It is not necessary to pass the masked address to handle_mm_fault(). None
of the other architectures do that.

More importantly, this causes imprecise addresses to be passed to
mm_account_fault(), causing PERF_COUNT_SW_PAGE_FAULTS_[MAJ|MIN] to report
the wrong addresses.

Pass the unmasked address to handle_mm_fault().

Signed-off-by: Nam Cao <namcao@linutronix.de>
---
Cc: Russell King <linux@armlinux.org.uk>
Cc: linux-arm-kernel@lists.infradead.org
---
v2: new patch
---
 arch/arm/mm/fault.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/mm/fault.c b/arch/arm/mm/fault.c
index 19575a1afa31..e5ded01033d5 100644
--- a/arch/arm/mm/fault.c
+++ b/arch/arm/mm/fault.c
@@ -446,7 +446,7 @@ do_page_fault(unsigned long addr, unsigned int fsr, str=
uct pt_regs *regs)
 		goto bad_area;
 	}
=20
-	fault =3D handle_mm_fault(vma, addr & PAGE_MASK, flags, regs);
+	fault =3D handle_mm_fault(vma, addr, flags, regs);
=20
 	/* If we need to retry but a fatal signal is pending, handle the
 	 * signal first. We do not need to release the mmap_lock because
--=20
2.47.3


