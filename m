Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7815D606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 11:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Q6QFXzeD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=tYEmiP0m
Received: by kanga.kvack.org (Postfix)
	id 574606B05B0; Wed,  9 Dec 2026 06:26:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 525F06B05B1; Wed,  9 Dec 2026 06:26:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 414C16B05B2; Wed,  9 Dec 2026 06:26:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1A0CE6B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:26:10 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 15459A032F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:26:09 +0000 (UTC)
X-FDA: 85524215658.16.1FA16D5
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	by imf18.hostedemail.com (Postfix) with ESMTP id 3BC981C0011
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:26:07 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=linutronix.de header.s=2020 header.b=Q6QFXzeD;
	dkim=pass header.d=linutronix.de header.s=2020e header.b=tYEmiP0m;
	spf=pass (imf18.hostedemail.com: domain of namcao@linutronix.de designates 193.142.43.55 as permitted sender) smtp.mailfrom=namcao@linutronix.de;
	dmarc=pass (policy=none) header.from=linutronix.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796815567;
	b=GDASrZO4xQSvfzdhCQbMIse93jZkfeiokVpZf6VYSUbnspIpvBNvIY0uQlNi5LsK2TP8Gk
	z4WfZdTWp6ByNM5mik7k9mJ6LjSjAAZhL7Uea7KxuTXArwzL3omwY7osspNokYcGn3V9/D
	YDL5IrjVBMaVN9wnqRaV4R3vhfuBw5s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796815567;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N204IPOab7a6S3g3R/I/ymW5Nd6yY0oH4uMDB8mzcV0=;
	b=TllEoSmrK/VzEnqgnTJsawF0c/CqLKi1uILggUMzBuzkdSEZqeqTmlBZ2WCsrUQnpGeIJD
	wIMN/KAtupBW2SMhzYIj/xRqWR2a5rR9VmXkeWrBvRhWOHqpAQN+kuyB/u2H3Fws+R/9DR
	ImsBDoQfyuoyn5Hc6EUvMHj44ebegzs=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=linutronix.de header.s=2020 header.b=Q6QFXzeD;
	dkim=pass header.d=linutronix.de header.s=2020e header.b=tYEmiP0m;
	spf=pass (imf18.hostedemail.com: domain of namcao@linutronix.de designates 193.142.43.55 as permitted sender) smtp.mailfrom=namcao@linutronix.de;
	dmarc=pass (policy=none) header.from=linutronix.de
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796815563;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=N204IPOab7a6S3g3R/I/ymW5Nd6yY0oH4uMDB8mzcV0=;
	b=Q6QFXzeDvoEQsQc+9uy4OHpTdiyc9362BBd2eL2Yla10WIN94lWytoizva9T2SDzxKN7Oi
	ZNXuNb1IKdTKUoh12UjFsDFaS5sd/ZjNM/su2o1tH27W4ET4dLocl5dLWmVy2vzoBh8VA2
	Sg40NoDS9TG3G/ldBraB58SBVLocWwM7kgbckzSaSPeSdCCjmRW9lxfttdsFNoSujD/YhI
	zcR14Iyb6JzFwTzYMg5WLwreD4FBBkltb/2kQ8sE+g/P9w2rjQkw9fDkNQoOdztP64pi5y
	FU27L3Q/+N+iTbjZgAkT/hqiiI+YCZVwdD+/v8hpbBgHdc7nFP8HI0500vi7wg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796815563;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=N204IPOab7a6S3g3R/I/ymW5Nd6yY0oH4uMDB8mzcV0=;
	b=tYEmiP0mQuaV0kkaFqQVWuA0sskYOgeRiaa0vgMKw31EUiHzAZeJj1uhNad/zXW4Fr9Rzx
	jcC6OIqkIBboaLDw==
To: "David Hildenbrand (Arm)" <david@kernel.org>, Peter Zijlstra
 <peterz@infradead.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, Ingo
 Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa
 <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter
 <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>,
 linux-perf-users@vger.kernel.org, "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org, Catalin Marinas <catalin.marinas@arm.com>, Will Deacon
 <will@kernel.org>, Balbir Singh <balbirs@nvidia.com>, Justinien Bouron
 <jbouron@amazon.com>
Subject: Re: [PATCH 0/2] Clean up pagefault perf sw event & tracepoints
In-Reply-To: <647e2aab-92c9-434b-88b1-715e9a624d69@kernel.org>
References: <cover.1796634200.git.namcao@linutronix.de>
 <20261207103735.GL2668564@noisy.programming.kicks-ass.net>
 <647e2aab-92c9-434b-88b1-715e9a624d69@kernel.org>
Date: Wed, 09 Dec 2026 12:26:00 +0100
Message-ID: <87y09yzodz.fsf@yellow.woof>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Stat-Signature: m1zjz93q5ijwhmg7qm9zyjrxy7pcgsmr
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3BC981C0011
X-Rspamd-Server: rspam01
X-HE-Tag: 1796815567-580157
X-HE-Meta: U2FsdGVkX18rfvvAV2k2sT2NFLIL2WufriFwZKf7Q8sPYOMxDFWF4YoZli+kyDxtphgN7kGCOVUyOuVfL9pNrZb3Gy/US7lk3TegS4ji77RkOb+UM9jPq94W/UG9jgfqh8n26daLnYGvcJP+CYJzUM+nK6V+mzOMiDj/cdyP5F7oWRmf9aD2TeU3QABQhusynqzG3WZM1zoElkg0LfivwX19/cl3kFumsH0R6hhyB/epUdq3k6fAa7YrWvh7J4YM8xJj6FTOR9zfJofT74g25nDgvU5iyeB3kJJ1ZP4xUOGaGyiopQMweXjxZqF6Sp2MH2PC6wbBDC5akcuqOCX0ToT7QNdoNXx2XwjsG0fxGlFPP3DhdfV3D7u9PELlw9WSOX0tKtN0eTVPeF3CgKevOrNpnTfoQmpRYUKPa2BciMKAwknaBPRNGsIrqLPDrpH4b8TM/SnXAONdqGxmFIrGTzZAXwsaPeSe0SLnt2/Pss+pJKuHDtPd+jQUyda53qjajCg1cMGbuyJVaglr6FghnZcM+lTaSCnU1GjT+Ps7zyWlVY112KAlyFO9T1k1oRJF+eyscN3mg9rAeG7HLewp08UKseo+/qa/eCtjUSau4Ciz1FYAXZi3AL8EXF1C3lDENqE84VQS7gnQ8PZKVXDvU/2XAEx4vsv1n4qP6xt6Yha0Ax6pZ4SS+R44ZoF5Lwhlm9vJieNLZo7xcs/hmO0DXVH+oeBTO3742w/ny6fXKezVX2ek2YcoXmOJ1NaG2Oc8sDaguXutNYGQnVt52JG1cm1DPJ8/llKbCWtmhsHMYSAxyufAlM0XEYmlEKKgZfLc2RBkDl7Q1m4FtfokGdp+b6MaMscuZnvhSU9PVaZem+Vza3Rf4AzwnPsMknLaoaO41Eft2fZs281tkR7VnoZIOb3qKcxR60Vc7zzGblzmNv1NNkwndVJHrn5JHFsY5tk4ZGSB7yYyW1ipy2DFdq9
 w4MqlVMB
 0yNGz7jZckhRbkk6nLZucI/sau6aj1Ks2pEyvJkqGkLA1i71FyzEDNnNPSdawqLCaw2iErEouMqcdOhDf/QWt3Ywp69ReayRXKY1bl+Y8aHIHChE3JZ1HY64Kd4nCyApHgYgivpuKtLTgpyslKtfEeG47LKxxDDwRGIiKWke6kloLsLwDGWpiBxFEvQcbaDlDPC0/AB53Z5LkVBqHrB41NRsO27XtUzz+GRNA5zu7cNedoig0bI1GhXUAxnXuqdWrb5edTZFTA7x4L50eizZyDfStt3MZtSREWEqFU+FGvFEGEQrBWQm9dBpx7hUI3n9wFiQ6wPQw6HXsHctmBdEtdV6NIFjNy/ouH4m24+0hNXKrR9ZmmVkkG6EYfFGlNDsP3kj/T2Fl2c00MParZVxelrV69BBBhJyQQ0KX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"David Hildenbrand (Arm)" <david@kernel.org> writes:
> I can pick this, but the build error and Sashiko reports give me a pause.
>
> Anything we should act on?

I will send v2 resolving those issues.

Nam

