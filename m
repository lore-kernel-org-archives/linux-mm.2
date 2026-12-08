Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7538D606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=JkAfDzMa;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=MgJZlV/q
Received: by kanga.kvack.org (Postfix)
	id 217416B060B; Tue,  8 Dec 2026 09:53:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1EEC56B060C; Tue,  8 Dec 2026 09:53:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 12B5F6B060D; Tue,  8 Dec 2026 09:53:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D94E56B060B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:53:29 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 23C151A0BB5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:53:29 +0000 (UTC)
X-FDA: 85521109338.10.7532491
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	by imf17.hostedemail.com (Postfix) with ESMTP id 6229740017
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:53:27 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linutronix.de header.s=2020 header.b=JkAfDzMa;
	dkim=pass header.d=linutronix.de header.s=2020e header.b="MgJZlV/q";
	dmarc=pass (policy=none) header.from=linutronix.de;
	spf=pass (imf17.hostedemail.com: domain of namcao@linutronix.de designates 193.142.43.55 as permitted sender) smtp.mailfrom=namcao@linutronix.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741607;
	b=G+EAq0Qqs5vR+v6aSf7Qs31spb2Gs6UkDpDrn7x4L8XJMVHt7NNF6IsFRwWq5X5hrLp6+X
	VP/v/OLdzx4VyOF4E4lBU2L9Sr5oTwGjXTXzvHc3JYgm2TNg/ThwTC4VD3nbdiO8MdY9UF
	2t2xTUjQi+1C+dBdCRdpb7YVQPhait0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741607;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5+Zo22SQmONTGRCVoXmhIxjmysMOIZ75mKvnZwUZqPY=;
	b=pHXkKx4YLURZVJt5ykKK9w3GKEG0eTD1r723wzYBjIr8E8j/EWa3BD+WeqNODIm1fuxlwD
	dKStP61fxkC0NofYo7EOpqxUC2LgBPFJmRdDI02/OvNRoLwDvXLaqHBPkgh+ZfywecTXnJ
	j5TZFP6mTeUQJPTt77BDnLrFJ4hqVd8=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linutronix.de header.s=2020 header.b=JkAfDzMa;
	dkim=pass header.d=linutronix.de header.s=2020e header.b="MgJZlV/q";
	dmarc=pass (policy=none) header.from=linutronix.de;
	spf=pass (imf17.hostedemail.com: domain of namcao@linutronix.de designates 193.142.43.55 as permitted sender) smtp.mailfrom=namcao@linutronix.de
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796741605;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5+Zo22SQmONTGRCVoXmhIxjmysMOIZ75mKvnZwUZqPY=;
	b=JkAfDzMau039BJNEvIFZK1TKuvYZAR+fDLr1nlQIp5RijDk1Hcpgrkozk6jbWcUvMtnGht
	st6dIElHkiZA3wjqeO3pamHAxTuD6PhaO7oetAk0JN0/82b9bEjvYu8ZMqIBomq3DFhU7s
	txcgKjUCMnNfnEiDZc+MN/2qSHS1tuCyCnznf0h8PSg7K28fNZQict4kzbd844OP8LX22p
	4ScuBwV4/Z0/990n0d8KIAXSyIjwfr5N0qpGO2Cwevsqnbn9Vk1k5f9t+5IUUuwKhaZd6u
	sGFGb6NgDvJudJbZm0IJzx3Kt6idWikhwGpmKfXqO6fz4dh0bI1Ugj8iNbHOAA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796741605;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5+Zo22SQmONTGRCVoXmhIxjmysMOIZ75mKvnZwUZqPY=;
	b=MgJZlV/quSCbTo5e8esTZujGW3WUu+m1nk4Ks33tpaO3W+yBrJLYMoOz0U36MeWnsEevz0
	v7AxUj5i8UlNJVAQ==
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo
 <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Alexander Shishkin
 <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, Ian
 Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>,
 James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org,
 David Hildenbrand <david@kernel.org>, "Liam R . Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Andrew Morton
 <akpm@linux-foundation.org>, linux-mm@kvack.org, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Balbir Singh
 <balbirs@nvidia.com>, Justinien Bouron <jbouron@amazon.com>
Subject: Re: [PATCH 2/2] mm: Generalize page fault trace points
In-Reply-To: <20261207110400.1032794d@gandalf.local.home>
References: <cover.1796634200.git.namcao@linutronix.de>
 <456802cc128c99acf6520de7c445e32bebbb6377.1796634200.git.namcao@linutronix.de>
 <20261207110400.1032794d@gandalf.local.home>
Date: Tue, 08 Dec 2026 15:53:23 +0100
Message-ID: <87o6avj02k.fsf@yellow.woof>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Stat-Signature: 9udjcwrimsqczksr35d1axkp7pts1b9p
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 6229740017
X-HE-Tag: 1796741607-216297
X-HE-Meta: U2FsdGVkX18rtxiUaGSBqr1LVdOu/zTsxKip95ixhu/5wMMEAkegw5aLIgLDIm9JrxPhyJYB/BG1I9VDmKaDtdmBERMedS7qjFNBfk0Mp6n+M0bjTQsUYWNp84MCIr94o+PiatuB5ON46FfBgdJlz6CLN9D2y7rW0RxRwR1Ze2K9oGciRdBhsKLANCgnU79lj5HXxszxE1wEpzLObgm+pOxa23nZxQPFNDJmxhvyJV4Ok1TyjXfyPRmckiPQjP2Mh/PdtKmSZxsuLBi1OJWdiN52op44LV0DnIvVz6biDUEKwzOfMoph+tegZ0XzM9bf/XlgKnY/IadQVn1OhBdR2nSNQj/IuRZzMh5q9jVVNYKx7X5b5W1ODHBq7NWJlnYswdq1wcoX8UKzNg6EWfRgvD+5R6qenGzx38P1XDUJx3K6hnHkDRjUDWCALPdZ9e67EC65w4Q2SRXcG0fvym6hHDriirWqj52OOXpKCixZT47ih7zgM6cV2bNjb+jZGrW1Cl0D38bk3HiHTugTf6m1AD3dvkNjMQ4n1yVrFH+zqWHaDBVBiitMqoCyF620APSb59z2X+e+foO/UwfQJEK538Vt0t4QXrNHP3rvYQCz0t88j2BO+lPD7hQi0EBJV+XdZEXUmsUOignS/W3XV/J4On8YW5p8vjANMFTfn2H36KZOz1+K8RrCGmJgs+7yFK0d2pagVsxInP6un1TZ31Xqcf/8pV7ZMm3JNFDotL3Oq9TzMAd6fKXrQSI5frYvG9Mzye2im0TIhOTiD6BKWVm9WWANvAqAlOftxmFkbFXdbhLzTr6x2OuHErhKHRQfCCR7QuZCex6vj+JgXrXBte1amiEz0aUneZ62fFnt3R9DZWHEy+FCp6L7dD23+RzwyHrvQSlE1xok8F2Kf4asb+GvDmhoS5txhvPwu9SM0RjZI11VUZATi4bomKhzxE73Bc28OOCqE6x7Q/u+TRCD1sm
 MiQL2LOB
 ygkviZ6eHNj9VQIUOO4wDKSYbLBlDPZW0GagMfdQ3DKxIcwC6q2YwsvZJwUhkkLEYHkdSNonnROjYEzD7OTlA308guyc3xgC5CY2QkbqQecFznAxLMyOp7pVEtp63mso3bwPN6knyRPtOa/7VisAagcBfSG9gsIwXtrru0RMpSnyzxMHFa0teKIEFpmfq1z335YfSnBq4lR2ntAAfYSeUoW2+v8Ot6YzTxcDHlNY2js9+zf5DP9Hmus6kSrGYVAM3cN8tb3dUYgFsFvBr0lT8QADpvHqL3DSfV2hUdtQzJJuLff2zAR7in6aD9TFQgD8XOF5bYiD81klVCX4otBbBJOXVf/uMyAIF69cmFX9yjL4VBDrYQtBjwBlu587TH0xGvp/taWL1xBh+s427qeAguJJXErzm8GYXH0laVZg3fqmmDIbcApsKDTHZoCBL4DhXeGaHJ8qpv6DBFtQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Steven Rostedt <rostedt@goodmis.org> writes:
> BTW, there's been sever requests to me about timing the costs of page
> faults. I currently do it with hacks with kprobes and function tracing but
> it would be really useful if we could have a page fault entry and exit
> tracepoint for timing purposes.

I think the best places for those tracepoints would be
kernel/entry/common.c so that we can avoid the work for every single
archs. We can create irqentry_exception_[enter|exit]() which would be
wrappers around irqentry_[enter|exit]() with the tracepoints.

That would be more involved, I don't think I want to include that in
this series.

Nam

