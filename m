Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C4CA606A337
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 16:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=6lFgPu/I
Received: by kanga.kvack.org (Postfix)
	id 2DDFE6B05D4; Mon,  7 Dec 2026 11:04:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2922A6B05F4; Mon,  7 Dec 2026 11:04:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1CBE26B05F5; Mon,  7 Dec 2026 11:04:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9D0566B05D4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:04:13 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 27A3D1C41F2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:04:13 +0000 (UTC)
X-FDA: 85517658786.01.7BB60CF
Received: from relay.hostedemail.com (unirelay03 [10.200.18.66])
	by imf30.hostedemail.com (Postfix) with ESMTP id 2CEDF80017
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:04:11 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796659451;
	b=yBCu607eXDkhUWc/L0jcn34BLUA91Tu+3vLcfjvmGyNnHSTWsM7V7rG4xw95hPt8FBOzKg
	dEUENoS9lM2NJfTNrih7DD8KXO5BhaTJ5xhD9+kxRF0RJxiSO73AcRpEDqpElBBj+3ChUE
	/YRnMvsN0YPwLXYAOQD3noBG7PevpdA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796659451;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XzmsfSU7Fx1LRnqu5xAn/zQm9u55eOvUqAjBeVGSR3Y=;
	b=Tz999OuW2URgWO1BwZK1XJUL9LjYu+fZibVbAclZtBpPgIUs1k1ddhokUjVv6Qwl1wWpuP
	elaOtZ44qyY1Zkc3kaF9M4jCwehOxhaB8DbCb7lxQmG6wwM/JyN4yrHHevuIHcEXJ6W54I
	4NokyJsvaoZqxn7TVAsG6ED5AvtmHpA=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	none
Received: from omf06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E03BCA09FF;
	Mon,  7 Dec 2026 16:04:07 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf06.hostedemail.com (Postfix) with ESMTPA id 66A3B20010;
	Mon,  7 Dec 2026 16:04:02 +0000 (UTC)
Date: Mon, 7 Dec 2026 11:04:00 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Nam Cao <namcao@linutronix.de>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa
 <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter
 <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>,
 linux-perf-users@vger.kernel.org, David Hildenbrand <david@kernel.org>,
 "Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko
 <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org, Catalin Marinas <catalin.marinas@arm.com>, Will Deacon
 <will@kernel.org>, Balbir Singh <balbirs@nvidia.com>, Justinien Bouron
 <jbouron@amazon.com>
Subject: Re: [PATCH 2/2] mm: Generalize page fault trace points
Message-ID: <20261207110400.1032794d@gandalf.local.home>
In-Reply-To: <456802cc128c99acf6520de7c445e32bebbb6377.1796634200.git.namcao@linutronix.de>
References: <cover.1796634200.git.namcao@linutronix.de>
	<456802cc128c99acf6520de7c445e32bebbb6377.1796634200.git.namcao@linutronix.de>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+WM37eWAl9EzaHaVp9VDxvgLSn6/L1maM=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=XzmsfSU7Fx1LRnqu5xAn/zQm9u55eOvUqAjBeVGSR3Y=; b=6lFgPu/I3K7RKlMN5GmkeWIruov10GS7rBVah6ghHfl8IwZHD9kskE1UC+IDrgsWltvdDmUmwU9gQcd+QTBrH33bNI+1suWoOGeD0SgYBtVQmXsA2qJzuS4naWStLaW0F2HWzEeOzUOFrUM+BynYRMhqyTBGgAgTjyLWDdO5UE0=
X-HE-Meta: U2FsdGVkX19H9w1NfKYGk48S6J4wko5y+RgfJI/FqnokoMwZ3IYMPnj4PMTeXa70hrHoF6jfeddlMnWrsclcqXDoOgOu7cBKxxnco6EwbP2rY0b2XR+CjNxjFNXt6O11VvPpkiB8V1caUs7MHLkrIfIhObyLmXSvzE/7h7D36IjBuJYGW3TH8MlLU6x4TW61mYgk+O1daO8Bs6KF5QCir4DumQVudW48fgMIASzsEO3dBIqg+jFf4bVfMjqQedS3ATdPasSHCB2QqaQ8Vx/crDIBv473/e3XbGkSsFXOhAvFPhHflXr6EjBeVMncBm8t3RfSADxPgWWdC12Visv74SBdhtmPVcKx3huDh3za/t6iSQgI1lvQ8kqCH4Yh3HGTGKeZlAeSKGs=
X-Rspamd-Queue-Id: 2CEDF80017
X-Stat-Signature: iyq1mcy6dba8uk7ocmggkodjrrertg6n
X-Rspam-User:
X-HE-Tag-Orig: 1796659442-374561
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796659451-668829
X-HE-Meta: U2FsdGVkX18gp8yg3tg5rOO5LNX72GsRcWHNX7lYfb08LkQVGDVVHN6TkC5rEA5Aqc1shTPh0qLPWRjy7Vo6z0O61BeNgRjZQhTwr+GJRZeaMKceJCxXxxnd2KnE/B9el5Mkp6BhKvR7B0/9AcavEQ8crYR12SPHgoF0nu/xYt+xsYSsVbFssC7I4da5k3FlkMeTSOYbctqB9CjRJIDqPRy69Qi3U7MoJK7oQzQMKcrzZ2fZkxWPb21Hi/h/xbetbsRKl01wmFow0zqTavNjV8HarFt+PxWfH6siOE+Pmr5kwwaplk9chs+DTFqPWuSQD5INUKTBhsrsxpAnRaSnDu43T19d7+uS3+Q4I3vvv0NMQqKH+u5ihnuxLiZh7U8x0t64kz2x67GKnbZ7Kc1G5YWjpm5otimCgNWi0H8EiPRWcZHjHQjyMb1sRXO0Q/7oWs05ejSli4loI09AHy6a0hqC9dDCV09n0bPRSqRDGf0TBw8T7RVBeMyYh4SBqw09KrxwFs2NnCPFr07dMo92jK7xJHT800pfnnqZ+Ve0E1JS3YCYYX+0to8WRtS8pazVqEWZnO4BiKanHj6wRa1vJs2fEDF2E99NQCGyOwxJvbUKtqSAgZ5rhr+mMLZOFOrm/FdJhok8Z6ZeyPHIQ5XuGREuzKdCgn1yWsAga0Y22TnPyXIsWlCckn6zyfTiKtDlABJXYkYre+0fNYaolZ6yh5SDSLJhE76JlS9mTKraHRVf8Q1pFxHoZbl1aYZgScT26HqWtuKyQ8Iq8NmqQA5i5kyMeoHIKIaNwZ2tzEINoVeIqxrhtkdrhqOkeQ1tXg3ht/L8PZ5St6h90nV7WEWh4vRswM1yrW6rGA3bE3Uo+7zgMVTPnKuhWb8gW/l1rWaAPAQFcnxDRM3R0RLUio/s0sVI95HqZ+mhq9R2S/lY503x7+teDAwx7UIuzzYJSqSgFaJui4Au8spGmdcOoJT
 zcHu/nEJ
 kUTs2tMYffmEzOcVPIv6hAfddUDGNb2VhzAbK+KPILraeEQiHOaU4k/sGw/9KIygxFdLmVbtsfDWVXRxppO5H+PaLPI2L+xOBecvgFd+WeErAR3iexfl1ewfhejka0gLB8JeNbTVGAjKEwyGMWrvr7WbDbA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon,  7 Dec 2026 11:01:00 +0100
Nam Cao <namcao@linutronix.de> wrote:

> The page fault trace points are only implemented for x86 and riscv.
> However, there is some interest in adding this for arm64 as well.
> 
> Instead of repeating the same code for each architectures, move these trace
> points into mm_account_fault() and make them available for all
> architectures.
> 
> Link: https://lore.kernel.org/lkml/20251013035532.1793181-1-balbirs@nvidia.com/
> Link: https://lore.kernel.org/lkml/20260902115216.49158-1-jbouron@amazon.com/
> Signed-off-by: Nam Cao <namcao@linutronix.de>
> ---

BTW, there's been sever requests to me about timing the costs of page
faults. I currently do it with hacks with kprobes and function tracing but
it would be really useful if we could have a page fault entry and exit
tracepoint for timing purposes.

-- Steve

