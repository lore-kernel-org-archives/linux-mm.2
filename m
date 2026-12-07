Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C533606A330
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 10:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=OpOmGgqM
Received: by kanga.kvack.org (Postfix)
	id 666066B05B8; Mon,  7 Dec 2026 05:37:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5F2846B05B9; Mon,  7 Dec 2026 05:37:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 52E9E6B05BA; Mon,  7 Dec 2026 05:37:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 24BF96B05B8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:37:44 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 8BF2FA8646
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:37:43 +0000 (UTC)
X-FDA: 85516836006.19.DD5AB2C
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	by imf14.hostedemail.com (Postfix) with ESMTP id D843F100010
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:37:41 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=casper.20170209 header.b=OpOmGgqM;
	spf=pass (imf14.hostedemail.com: domain of peterz@infradead.org designates 90.155.50.34 as permitted sender) smtp.mailfrom=peterz@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796639862;
	b=Tm0bn/NSmwQg+AzMEkIRla/hixeLufqPXgLv4OcM0UW/k4RS7IHadizfntTfVYLPRbfzG4
	IPTc1aXbbewAdTLjuHs55aL6Jn/xTijVhy7gaDGn25EUD1vDqNwEXTPZbMayWj1w/OokEw
	+r4EIJKx+b432X2OBBsv7208NjxXh8E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796639862;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0DqM8oyfS6hUIAD28w/MHTx0EvijSzg3hhGtQzZ+Y3E=;
	b=lGvHuNHYoIBVD+L9UYKc0cdP9wMM3Wu9lo8rxtbWFkZic9SIGwHyCdUCyTli/Xa+1xRpmd
	bfGS7JOftV/v1McFs2i3XCLTBCtY8CNtPcOIzWd9sSlmxlU8KFExq8JXQZgRr7IiTjRgmI
	advYNr40mPL6kUTiQ7M1dLKAjpouWJ4=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=casper.20170209 header.b=OpOmGgqM;
	spf=pass (imf14.hostedemail.com: domain of peterz@infradead.org designates 90.155.50.34 as permitted sender) smtp.mailfrom=peterz@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=0DqM8oyfS6hUIAD28w/MHTx0EvijSzg3hhGtQzZ+Y3E=; b=OpOmGgqMbvnWrk3TDdZsCGZCtn
	lpNC8fehiFXuUj2+FWecDCKdNuOPrMyJ2eazI2NUW+M1WuHAE59y5+oTFPTp4dA59HFtVlslxnOTZ
	5NmpFhXvC0IvOEcyjvi6u9RgM37ElQPStsEMALUMWtG+iK8t3kjz02xaGMbtZwlBUtG9+BSMECNbl
	QzSE3LQusqfbgY+KKT6tdTsMcSHsqd52F3Ef0nQ69HFT9okl7XLrQ9Erc+v1NNUgVSaMhfoWh+Qtj
	KA13l1/YISZ2Yzblwlwsk5IlfQYykOfk50+xZCAA2CmGaBC72yb6s+Bt7a3g9+8beRmRpZcBCqSkA
	uEzZnF/g==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaW6B-00000007Zm5-2niv;
	Mon, 07 Dec 2026 10:37:35 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 110BE300323; Mon, 07 Dec 2026 11:37:35 +0100 (CET)
Date: Mon, 7 Dec 2026 11:37:35 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Nam Cao <namcao@linutronix.de>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Balbir Singh <balbirs@nvidia.com>,
	Justinien Bouron <jbouron@amazon.com>
Subject: Re: [PATCH 0/2] Clean up pagefault perf sw event & tracepoints
Message-ID: <20261207103735.GL2668564@noisy.programming.kicks-ass.net>
References: <cover.1796634200.git.namcao@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1796634200.git.namcao@linutronix.de>
X-Stat-Signature: o1m9mjtj354pg1s3khc69gbsg1wpdh4p
X-Rspam-User:
X-Rspamd-Queue-Id: D843F100010
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796639861-514697
X-HE-Meta: U2FsdGVkX1+ZbwRhcjCfQP1BhAZ7SgyurMpNn9GkwaOQqRRsE9bvE3W6ZKzY+uPdhLqp+ue+zSxSzQMQUsSs76jLVQqsAqK1mwrJ/v7DsCqc2gOd7m5oEdAq6oPEA+qZs4x7EEoKl+a6g6rpjcwbHaxnNBDKBfIbqSFMkrpT+DTloo9I1f3aKGHYPAg0OXE9RG3wAoutK2+sh0qDl0FbiNbTUvu0g6uoRkhMiGAzYc/23Pf/paTWAlrORd4gPP+YMN36X9G83XZ0R1/Y8E8uo3zFdUx9Ecq3hSpDzLzvqGKQaboO3u9fXNgLGO5EUZ0GzUjjX9zyzMYbyn1nWCmTyQYGXv4MWn3jd0UDsD40Xs5KHqznqY+B319QxoqaOaromX9d/qYBxXDbUGF7PLipa32P01s9hhmNPCxW/2qX26cAoaYFw3v1Jtpbc/cMpl+NMIM1F/lkN/fO2qW6/VfYz8LqPzLYMvMGjEc1NIJzz9jzRbAXKXgTHTW9YA24TwsiyHE4fkPJmpJ99OFFHftextScL4rlz2fYTKfvAUEVoCfGULCpVoGxPei+UCSU3kCt3SMKtLcf8yuyu56sraIRAPQwlePw3PCUMYYVx3ndGWyKGUvRbl3hLOKyQDH5AWy/uEbtJlL+W4RrBr7m53fZn8FpC5sk8+RqN5pHppgXBLu03Jun0HoVCmSfljHF8Yt9y6HEwGQkmj77yxOa8na0Ks0a1R0B8pFyGm+3GSg0n74wliFRXUhSybhXOJu/DVpiAghtsvLMhDwFEg5bMXftIXTONNjqloVrQLiRMC1CumrYcxiWp+fahxBraP3wXm1/e776YlRWP1o8GdxohPOkGJ7hfzt1n4SYDrhw0IbKaPzTNtfTt6k/rkzRxMIAC/EKoHj33qF5Ns+ac6KWs2g4ghK+xDXbU1JsiYncfJhve/6SKHaAOTuh4UpVTGl+rm6nZWBvGwShWMw4XSTeRND
 LwILVDUx
 PmJNFyJCgUHkr2mE7vJ2Y56llgkyKJf9LL7XEhthH1nzfBGV/rqcQ+PHusGZQMpxobldnMopgPk7M1hcSs6Bh2wqBFJA9qJdtrmqcCCeZdyu0K3Ztfe0z7eESPCwsHRIvvnz8O5eiNaJtcErAkZAU6xBjWnQNuSGZ3WtEiXrynskls2yxt7h3PUq6ljCuEjaMlun3KPQO2C2oUeQC1dY4EQehg+260b6poW4yGhpj1HFs7d6SZD7vCwuqHrgqLexKQ9hZFh74QJg4Is4f5U6Oh6hCxs+qmPqaDnKxbmkbjXii2QNnxXq4FzPPgC31jrhYvyPEN1cYJD5SLf/zAUdpmlM7R6ual79pi+sE9/KuIgkpRjm5OZ4sSzDkpitvJsbgsvnIz9ZxIPrAKxWor6Loe9Vv18+CO0kNSQqBcFcizwdSbhKmJ2VxYzpOUtLLAXFvMEYlPEoD9U38q4F+nvOhE8s15bR+tWnwSoLVR6aqKeJCbyM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 11:00:58AM +0100, Nam Cao wrote:
> Hi,
> 
> This series is motivated by multiple rejected attempts in the past to
> add the page fault tracepoints for arm64, on the ground that each
> architectures should not have to call multiple different tracers (perf
> sw event, tracepoint) consistently with each other:
> 
> https://lore.kernel.org/lkml/554038c996662282df8a9d0482ef06f8d44fccc5.1745999587.git.namcao@linutronix.de/
> https://lore.kernel.org/lkml/20260520045524.75670-1-jbouron@amazon.com/
> https://lore.kernel.org/lkml/20251013035532.1793181-1-balbirs@nvidia.com/
> 
> A common helper was suggested which would call all the tracers. That
> common helper already exists: mm_account_fault().
> 
> This series move the perf pagefault sw event and pagefault tracepoint
> into that. This simplifies things, and also make the tracepoint
> available for arm64 and other architectures.
> 
> Nam Cao (2):
>   mm: Generalize PERF_COUNT_SW_PAGE_FAULTS
>   mm: Generalize page fault trace points

I suppose this is aimed at the mm tree, so:

Acked-by: Peter Zijlstra (Intel) <peterz@infradead.org>

