Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C41D606A329
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 17:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MrF9dAvO;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=meVY9xnO
Received: by kanga.kvack.org (Postfix)
	id 5D7A16B08ED; Thu, 10 Dec 2026 12:40:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5AE2E6B08EF; Thu, 10 Dec 2026 12:40:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 49D4A6B08F0; Thu, 10 Dec 2026 12:40:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 248706B08ED
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:40:39 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D651112079E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:40:37 +0000 (UTC)
X-FDA: 85528788114.18.3EB217F
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	by imf27.hostedemail.com (Postfix) with ESMTP id 3153540013
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:40:36 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linutronix.de header.s=2020 header.b=MrF9dAvO;
	dkim=pass header.d=linutronix.de header.s=2020e header.b=meVY9xnO;
	spf=pass (imf27.hostedemail.com: domain of namcao@linutronix.de designates 193.142.43.55 as permitted sender) smtp.mailfrom=namcao@linutronix.de;
	dmarc=pass (policy=none) header.from=linutronix.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796924436;
	b=u6DjqZ3bShjGXUVpnvu3m+lV2nZAY9ssDE6jd6Qg+NbahDlfX5Ju+Tl9+BNu3nhPy754e1
	nwb24PwqL5vbX4S8o1mh9yCrMi3WcujQNXwanRxj/dyrGnvvNFSPlPHAid+cqGCYv+1Ehp
	/9j6OMPfN0ojs1MCjdmXlABwDRAWv7U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796924436;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wO/eBIRx2y5YNzseDur19LwpzTYMZ35/061/7oiMGMI=;
	b=YA9DnIZlIZRXGym4EzzOWw6iKE99/Aa1YLcnyCSmIT/tqj/8vuwo6UONyWv0v5mOlnLWkd
	Jx0RyemDQDoF33NIDvxIOpv56ZXCgEBChWM+GTfZ6kR7scwRMN4uDpUa2HUn7ItubePY+t
	eH9MoR/K+htmUIyfIjOEfVA+qLofDYo=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linutronix.de header.s=2020 header.b=MrF9dAvO;
	dkim=pass header.d=linutronix.de header.s=2020e header.b=meVY9xnO;
	spf=pass (imf27.hostedemail.com: domain of namcao@linutronix.de designates 193.142.43.55 as permitted sender) smtp.mailfrom=namcao@linutronix.de;
	dmarc=pass (policy=none) header.from=linutronix.de
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796924432;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wO/eBIRx2y5YNzseDur19LwpzTYMZ35/061/7oiMGMI=;
	b=MrF9dAvOgOdXb3pysws9zG5At4t4p29OOEYWmHikckw49R/yirQFZq9meG5E4Jna5EeE0I
	Swhp240NWWIVVWXGW8xiRCXnQzxdZuB6vmvYtR7yS8PZ++YdSxx8hnN4AzunQ5wTb5+Iw6
	gIsfv1jUM4PCvEy2X906Eh+DrOKS6g1h7JROR/LjHKjbr+WGgLnHlCU7202b1iXGV+fKXM
	KdX65sMH1newApBsA6mQBUCXUt9PP7vC2n/r9JEQxqyNqVF2dVmaA9igGr+dEr7UgnOaQv
	5yuey6aYYTNacpbQWsDOSAiPtJ2zNl9Id5dGNY5PJvjaD/HpuFog6mXp2sOGYQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796924432;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wO/eBIRx2y5YNzseDur19LwpzTYMZ35/061/7oiMGMI=;
	b=meVY9xnOd4Xc2sQU13ev1a8H84US3VNr1KvHWLlj+tOYFOgMiOygeqdqgQzK+fBplLOhGw
	nUbJ6WbJfoz7L8Bw==
To: Dave Hansen <dave.hansen@intel.com>, Steven Rostedt
 <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, Mathieu
 Desnoyers <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim
 <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Alexander
 Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa
 <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, David
 Hildenbrand <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon
 <will@kernel.org>, Justinien Bouron <jbouron@amazon.com>, Balbir Singh
 <balbirs@nvidia.com>
Subject: Re: [PATCH v2 4/4] mm: Generalize page fault trace points
In-Reply-To: <70c10e69-cd2f-4d33-ac16-08b5aee8ef6c@intel.com>
References: <cover.1796911662.git.namcao@linutronix.de>
 <3b14a1e19d418ecbb9ffe01c45f7b638bf374727.1796911662.git.namcao@linutronix.de>
 <70c10e69-cd2f-4d33-ac16-08b5aee8ef6c@intel.com>
Date: Thu, 10 Dec 2026 18:40:29 +0100
Message-ID: <8733s5t4oi.fsf@yellow.woof>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Stat-Signature: wayoqhjn8micergtzryaihwnjp9sfpxw
X-Rspam-User:
X-Rspamd-Queue-Id: 3153540013
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796924436-9816
X-HE-Meta: U2FsdGVkX18zXglOJxeQVK82jDxAivR5UWvVIimOe7BpdS9FsJCv1Mek76ktC6mCitpLkWYONluQ17aKLmMFyj6Ng8KJCb0DzIYWxZqaVx39lpuPPr4dhOIzGOC8FR9OEql0eJpso/3EzDMbv96SeP/foHK5PpHV5nbcwzBMBrJ47IPrptfGIxtV9d6x+xohXwyGvWyXxUeNW7t7bmvaHPKEBanqVTSkp4G9+TTQPC8eSx8Y4nSKeF5xgLsDZy4saAbhyNQEn5UAcS4SIxIpEMjH61/W8DusJV3YSjO+fdqSiSD8optD4D9uxxPVwmKB/0pW+VBm4yVj/AAeiuZkEzH1t3al2WeacyIYKgGWl81aPyKpQ73szGwrhobv7Pj0lGYaLUCiEB3eNtNgDZKjGgGFBiAsNCwRAkZKaQfsGIY3sRXIvH1Z6SYKFmFB+C1fYgDe5sPUhmQaZg/Q0KHIBjSM9e59O404HB/BxT5VNr5nAiAepSpt7qZ1Zvr0tpxiRxKZ7bzijGeZInI0CbB6GcYc5EQBthc4sJRvJTEEuHId0kNnrTvbMlKZxcB6NXKn2owBEmyQKXWw0jfWPj/Pm3md4MZHcqCfLc6wWvJBqeUg25B0pkUsoeBeVFUJn34v1uWScBBXASnNeWTAx45amhqZVqsNCi9tkr0zCsOC/z86Dcj3kNJ37hMN//ys5G2OwjJ8UsEwUp4h1I+JJWlPDw8MOfrOr2tmYV0zIDSfOAqbIoClX5PAu55cHX/DJfQdz7WyHGLo13rSDAGWXBxEIR2RY2q8vOFZtAqjGAN6XabX1dsX5o61bjfk7oZdrRGs0yPNFo7x+FTCDusOc+NiOCL61aP8KYyutWIrg/FCV+gcHy4N6t3BpKZMEdmHwnVMxCbEyVFciIc7eafIYp4c3GDxMr4vgsVhySwZwrDLseDx/WuoioO/EdcblQaHIZnLGQVFLFaFnguBI70g4a6
 VOuOVehh
 /zeLJZObzzUQUoJ3t3K80CgzwOpDqFKi3uz7kcQqnP7XnGyHl7/jnzO0elHGH6UZ2sUGgVA0guubU/iTSXmRN8pvHh7CMUFeA0lV6z9D8Ytp5RLzEaSrgZMP30j01KVv8EVJ0Iqlix2YHOF0I8RnlDuauIAp7W+7/a4NXTi6dhNZbq0oLVkvMrK8XZ8O4pbnywxS6onVaSqjpafwGRRuNhvCox7VsnyvvmTvY0QPFOM52M1PmynBlDRG1RF2l/2CRXSu6i+V0btMRlpqEIZCGM1LONA0wm2faCKcqN7mMuqm8lHz0ideGMySQRnSoQpjE4Z2fqSAWUXxrfnObGyv3bXM/+moN5JlBAOBg74HOS0RhDDCHY+genxtdWUCR/6SUhDYrNfUhbUp27RRi4hqRxjRnetXKSgjlEdyK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dave Hansen <dave.hansen@intel.com> writes:
> On 12/10/26 06:31, Nam Cao wrote:
>> This slightly changes the tracepoints' semantic. For instance, before, the
>> tracepoints are also triggered on erroneous faults; now they are only
>> triggered for successfully-resolved faults. But it is unlikely that anyone
>> cares about that.
>
> I *really* care about these.
>
> This means that if the architecture code screws up, we can't see it on
> traces any more. Things like errata handling, spurious faults, or wild
> user accesses no longer get caught by tracing.
>
> To me, an an architecture maintainer, that's basically all the good
> stuff. It's exactly what I need tracing *for*. I need tracing as close
> as possible to the hardware event delivery.
>
> I can't tell you how many times I've used this mechanism and the
> *current* (before this patch) tracepoint placement to find and fix
> things.
>
> I guess we can go back and add a new tracepoint to replace the
> old one of this goes in.

There is plan to add tracepoints for exceptions entry & exit. I trust
that will satisfy your use case?
https://lore.kernel.org/lkml/87o6avj02k.fsf@yellow.woof/

> I applaud moving things in to common code. The intent here is great. But
> the implementation and impact makes me sad. IMNHO, this is a sign that
> there is too much arch-specific code between hardware event delivery and
> the core mm code.
>
> The current structure is backwards:
>
> 	#PF => arch_page_fault() => handle_mm_fault()
>
> It needs to be:
>
> 	#PF => handle_mm_fault() => arch_page_fault_bits()
>
> Or at least a _very_ thin arch-specific wrapper that gets to
> handle_mm_fault() as quickly as possible.

I am not brave enough for that and I will leave it for the MM folks to
discuss :D

Nam

