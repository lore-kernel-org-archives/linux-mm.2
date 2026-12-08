Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C2CA606A336
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 17:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=WBX7tBqP
Received: by kanga.kvack.org (Postfix)
	id 8076F6B00EF; Tue,  8 Dec 2026 12:44:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 791036B05B5; Tue,  8 Dec 2026 12:44:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 658C16B05B7; Tue,  8 Dec 2026 12:44:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 436E26B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:44:50 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id AF0F84012D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:44:49 +0000 (UTC)
X-FDA: 85521541098.12.CB4D2F8
Received: from relay.hostedemail.com (unirelay06 [10.200.18.69])
	by imf27.hostedemail.com (Postfix) with ESMTP id DB5F64000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:44:47 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796751888;
	b=kGhVNaByZsXOKEK92DE5dW8VWAEmCabE9VkaZzFrorZu+f8sQL7llcu4yLhoqNs5x+P8q1
	WYhoHaxqQMviv6dKjxFs3hfQ3GKZ07M4uuXzhon1g+C88O6kT2ya8Z9RLGeIeplFlMtVcE
	Ej3gj1VqTUcG7ZHaOavxd5S7j+aiA2o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796751888;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4pNRSZxbEFpi2Q9UUBQYichENyN8k45OnFrIKY4uZqw=;
	b=Mfnr3SR2Mz0EoYMjOvf8ds1hqzEqTOUjB2e9K1LojHjP5fJ6hkSbvLI+o/ywPlDXGIDrV8
	8Uv0Kbp8u8AsXBp9gj1hrJIWOdDLbVQhOxIFCjuMo7Frpn9Xkv9LVjmFtuALBVmOVYn6WB
	3fTJ7YS7dq9ZIozqMP25bnOcs4sZQdM=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	none
Received: from omf02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 8464CA7232;
	Tue,  8 Dec 2026 17:44:44 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf02.hostedemail.com (Postfix) with ESMTPA id 3178B80013;
	Tue,  8 Dec 2026 17:44:39 +0000 (UTC)
Date: Tue, 8 Dec 2026 12:44:38 -0500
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
Message-ID: <20261208124438.1827522c@gandalf.local.home>
In-Reply-To: <87o6avj02k.fsf@yellow.woof>
References: <cover.1796634200.git.namcao@linutronix.de>
	<456802cc128c99acf6520de7c445e32bebbb6377.1796634200.git.namcao@linutronix.de>
	<20261207110400.1032794d@gandalf.local.home>
	<87o6avj02k.fsf@yellow.woof>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18wCgzq9uHLiRefszk/4wisSD97jpVsHAE=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=4pNRSZxbEFpi2Q9UUBQYichENyN8k45OnFrIKY4uZqw=; b=WBX7tBqPfJX6KsmgzPMNspa2Wzxj/Uqz0tL0XzzH4qwTdLReIJ8sPcn2ktQj8nHOFZ28uTFmgeOwTZ9OGQb8By61s6u3udXd3llKnKT8rymUNMHmpLqCKphtm1qSPcXAcMxAY1gs1A+8vIOZeGj4WNB29JuCyRzFFuiF4PCPftc=
X-HE-Meta: U2FsdGVkX19ujZnn9jfsdsipfeaegdoM42imtNcMs8CD6Dvy7rE2IR033EkxHybgmgiEdWfYnTfMOmTJdMnxCQ/+DDEKePc/F8sUCIsPwxu5w7r3iCJE5m21QWM4MftrPMxETozjbakIYDipov7os8LXx8/pM+wcLDVgeJv6umWlu88Phgf3GcLlRn0ai/+Oh9RitxBVa8qnauslq3UxrztkiqnKaHFHgZ+TM4bZzyFwhk73NVB01zIwjYJLQwQAXLIhA7GuqL3PjgatpJ0DI3y7f35fswSLrJy4ivMFVypW4bMzdhKWSMt7Zjiu/Npif5fLOfExdwsbnIwJ3WvBVTIwi5nGt41k9P/qJSfqBLaV+oMN20wx/SpVstzoBJBbjnMeDl1UQvBg1+zXvFqG7w==
X-Rspamd-Queue-Id: DB5F64000F
X-Stat-Signature: jwzmx1s5k7ib1msrrwynxtbpxmha331n
X-Rspam-User:
X-HE-Tag-Orig: 1796751879-830636
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796751887-798220
X-HE-Meta: U2FsdGVkX19ctgIbXMMRbTmR6DpNAN6GNyUfSJy9aLKgpIKXQJ6Y+QT4Wz9ouonteJJ+UpWOXsglppqgP0FIwjE2HxtbCX5Pk4I1UpqDmjB9FKifZGmzMvdlN/WYwXhhayPouEK1UkjbDzOcqL8h6rOTTfFvjI/gOdjHQI2n7Ti4oz4LBZAaknCbVzIJIPHYgRDOoSR9hvzzJBOh4VjPAYOjIePWwrFTMQRbioN6u3oUptmmTf8tWytd2hFp7kLrJjq1deEk6K/kQ7ZouRVAVndctv9Y8kfmO2Uup0k71TSIrdEHA9OfmeF4tzHcRjsnzhai5lMSkq6JIlGXwdW/VPDKwlj46JNU60NeGwjwhdi3c3Zz/spCGR4EYKVtVBJLuMm5b+nctJDVAYfnWtincixWWwbhd6LbU+9gj65bj66BL77uUyv5PNud1MiKcqV2Dfm60/nbE9drhIMwsn6U/9G0/AgXtk99zwAlz4CCxmyZurHoEWkEBVomtUvEVDZXhakHtByPdTSj4XcyEZfHX/VUb56DYRFJ41RtI2jebfmV7xZHr5y7Ke4VfIqBqweemoPNr6qunKC//7zR2IdA+60FbSYUMTtz5ocKHx1Wn9wmVIoYxUBMVt/5aJ4AqbzKdE8yRgZQEfI9ErJtazE9qOyFwQRA/+RA7reRLo4LhzPtwCXNLy0IC9MHTQhUF38y6ydvizov/YLZ/sWRyBWZC5s974BPbD8f8FIsnzGkxqYldPEK5SKDa5BxvVkKWW/X0auzyiohU51afJLjY9USOXO0SQPsbwxDTGaXCKL4XsjbFRs1AWb4qjAKvVThHzmiE4FIfmVgIjLv3JvXkknGxKS5uVGubDmwjk7IU5bG1hZSiLnYwPGOYPP3moaVuUmdctrSEVXUv3Kk3sPrhL/T5+kLmHdx4oz8y4QHxWSA3gwkhPd2Y1fOrQCDkTzAW4Ke5S0HwaiPrmRS07Lt7Ma
 HynizKtP
 dOlL+UD5cLcPeFWPf18CAArw6syAnUnXvAyMX9dJu8evliYYMVMgoIG3c8ZnFxA495EUH1oi2gNbUXAkJiB6ObXWHv7hr6gXKPcUr7TjBwqDKXci32IK+n3uZIeSXvoIiGXVChtZGCfyRfGa/7+mE8cH3iyJy1uwzMSPF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026 15:53:23 +0100
Nam Cao <namcao@linutronix.de> wrote:

> Steven Rostedt <rostedt@goodmis.org> writes:
> > BTW, there's been sever requests to me about timing the costs of page
> > faults. I currently do it with hacks with kprobes and function tracing but
> > it would be really useful if we could have a page fault entry and exit
> > tracepoint for timing purposes.  
> 
> I think the best places for those tracepoints would be
> kernel/entry/common.c so that we can avoid the work for every single
> archs. We can create irqentry_exception_[enter|exit]() which would be
> wrappers around irqentry_[enter|exit]() with the tracepoints.
> 
> That would be more involved, I don't think I want to include that in
> this series.
> 

No, but it would be a great second series ;-)

-- Steve

