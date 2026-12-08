Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 198F9606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 15:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnBLQugh
Received: by kanga.kvack.org (Postfix)
	id 3D63D6B05B1; Tue,  8 Dec 2026 10:17:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3ADB66B05B2; Tue,  8 Dec 2026 10:17:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2C41C6B05B3; Tue,  8 Dec 2026 10:17:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 03CB56B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:17:35 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8E5C0A0BCB
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:17:35 +0000 (UTC)
X-FDA: 85521170070.14.864A667
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id B81A514001B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:17:33 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lnBLQugh;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796743053;
	b=6Fn7ozoaJ1igivesivO+dgjsEsicc9aEzOx8MTrGzu4LklV9UksyR4+dUCTnOpjeBUDj16
	KuBF8H32YsCB+LiMQe2/o0DxyH6RQ3PJ1Jsi19ijzgRuySHzF+D40NuSFapuV2bXCTX5Jo
	OIHpawFCGPU1Na6+fBgPF2qbuSVuELk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796743053;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1zcEZXWZG5yySkRVTg3PZDj7QoZh9WFHt6mHLKWyv+A=;
	b=nZ/9+aE18ofShZo37M5bCAmHDoJSBUJopwpwK+pcz1jqbiiAx+5w9ppBt1KDCTnFNn26r9
	w5EVi9vwFu7vN0oOjTB36w7mjxqORT4zgjksAmm70vbBefNwyTlDYi9yL1ViDEvdVSMlH6
	xZ8xiKP07NMspoIgCLh6Z/Yto5jCxYc=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lnBLQugh;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DFE38418AE;
	Tue,  8 Dec 2026 15:17:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 533031F0092B;
	Tue,  8 Dec 2026 15:17:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743052;
	bh=1zcEZXWZG5yySkRVTg3PZDj7QoZh9WFHt6mHLKWyv+A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=lnBLQughHtb23QhVq2C7heWWcMWCOgGL66xaSw0KEJQU+GcKQhqt+o9BnU6ls+93v
	 BFVjFjqecjjwZsSrqEqKcQnVuz7ZtAbwgkIsg7idEGaTo4TgsB3quZbBRdDQQqGY4z
	 sjlonPB8VFhrQN1/q+MHL0g/iP3U2TcwsbXOEDN1taH5CNt7mefUXneRyLNBAUedQo
	 8jZZxNEDeuvfv7i6ef8M0v0izZkaKUkOC9Qnh1duxSULF0q/qgHsH+Vqz4TWhV7OWI
	 JTrsngMyRvxkm8qY8xMLYEPNt6XKNPs+G2gWGLY+N5RijaGb+o7PVHnPN8c9Gn8oue
	 temsVXk1SIgcg==
Message-ID: <647e2aab-92c9-434b-88b1-715e9a624d69@kernel.org>
Date: Tue, 8 Dec 2026 16:17:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] Clean up pagefault perf sw event & tracepoints
To: Peter Zijlstra <peterz@infradead.org>, Nam Cao <namcao@linutronix.de>
Cc: Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, linux-perf-users@vger.kernel.org,
 "Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Balbir Singh <balbirs@nvidia.com>,
 Justinien Bouron <jbouron@amazon.com>
References: <cover.1796634200.git.namcao@linutronix.de>
 <20261207103735.GL2668564@noisy.programming.kicks-ass.net>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261207103735.GL2668564@noisy.programming.kicks-ass.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: B81A514001B
X-Rspam-User:
X-Stat-Signature: 85migastokfifzo56h686zt36tn39151
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796743053-438556
X-HE-Meta: U2FsdGVkX1+rWubA0TID3T0s3bsjpRBXNptcuA4RQYdlrJAseCdSmx+ELMVfLu4WIGpLlGV3m1qOB9angCLW6JmoEmwKxgub2e5wcqPJLIXz9zUmHvSTBpUi0SPi3LFwG64PfE34H4XoehDsM8lknCa0cXXyBIEX47ROdzfnkuus99tt8/RQxAZk7qpcc0WcqAp8IWuhmt3KcJ56Qfh2w/Zl5n/0eXuGZ1UevyAZvzi6bPSOPGENvpAaXG4dqkaE2TDPaV8LD75ula/hQTDqhchgI6ag+ubvZYk5Slwk0vb7yfGWzHXydc/xePFeHAtUZv/zUfQQSXzaHZjnyPag4IOCtRbtcObua8BacvsXBzzB5XCn/prNZBSldkAcgUHgXfHJxZacELCWVwVUn97TatxYoiLaIpXPgblKAPwveGBXT7Pgyx1AfBC/WAGbgb2rjd85O2FN1zq6PMAvBLQHL/jTAvMD1fCaz+GRPCd1aErgZuCgDEqtS6VZCSbz/I3VqN6iq1Rxr/uIGJ43ACzCIvhxjkrDnIrG1HZomrT/PyO0orCRWMxWNoUlqpaZLZWcO/Bz5sITjomUcaybSMpYXIyvnxchflV0ZyVdpehGgCPruMVTrt1oQatNJ0gloEx0mRzjr4k2s8M38nGq2xcyIv+b278OcYpsQ83F+BGl2wvBGC3yKTeba44xfeOwcIo6Sv7JXOMGyeF3DWzDie1WWnTi79+/4N8Oi6SBNlhQ6ZCE5H1f6YB1B/iMrlkrcfof6pRRAaNDZY2wojV7IOvLrbPNf+SCutldWoOhQ8VNqTvU726Hh+9IOMHi4JiojlsWpv5IcgYCtmhmX9HJXh9CC2xSlWEE6jOyOO011m6Q+B1RIvBP80Kupvl4soDcBK4b9PqJ0DUNwRsvGZ/S54anS3526qY22iPNpTay2jc+mTikqZF/F6QRLL0Dr10HVEA3YH77rdRwEv4aUIRAcTW
 QBRW/6nc
 DKOVF+rgnXiI/fnN2cRwlg87qQDDatcsyRQCTuYgp3OdeXuuCPgAQI4WXRAQIL3cxb5n1QHeSUZFPy7V+04qYCnv66+Pc2eTSuo2rv1nw7ilRqEDG3uFOZk9ufB2vRaG+z56oaQ2D38o4YjmEz/SjqYgVc0a9DK3jmNM7mCILapXbVIscTIfz3D9qeoe7I4F2U6SxUkcSjhRf7WNO4qAO9RLUYeemCl0z8Rv3rNfzfW+bnT2IOr4UySxM5OeK3NDJhDZg/XELUvi6BsOxaZRQS0JblnWlfWNJo91jGoN2wTEZzhdx97xLsgehWjZYpAf0I3qgWgeCso+dTg7OxKLrsoNSe4lRIMBUEocOzfRnzLx0uy2g6cVDPN2QlnOoF1lh3MrL7X5CMLeTo4xR8zWY8aLQPbfvlRpilyIx7fb9hHtk8As0kNKdZiOFekIiNC0v9NwYz6B/F++xL6te3HpsLO6Fu44kWfVjalVNN2LC3NYu32ET/doRlAmtsDdGTSdgXcIp6iEyQAmUaV5/8PfeP0dwdyODx3gFy+Fsbqh+VyOUIAarsCO1U3QWqg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 11:37, Peter Zijlstra wrote:
> On Mon, Dec 07, 2026 at 11:00:58AM +0100, Nam Cao wrote:
>> Hi,
>>
>> This series is motivated by multiple rejected attempts in the past to
>> add the page fault tracepoints for arm64, on the ground that each
>> architectures should not have to call multiple different tracers (perf
>> sw event, tracepoint) consistently with each other:
>>
>> https://lore.kernel.org/lkml/554038c996662282df8a9d0482ef06f8d44fccc5.1745999587.git.namcao@linutronix.de/
>> https://lore.kernel.org/lkml/20260520045524.75670-1-jbouron@amazon.com/
>> https://lore.kernel.org/lkml/20251013035532.1793181-1-balbirs@nvidia.com/
>>
>> A common helper was suggested which would call all the tracers. That
>> common helper already exists: mm_account_fault().
>>
>> This series move the perf pagefault sw event and pagefault tracepoint
>> into that. This simplifies things, and also make the tracepoint
>> available for arm64 and other architectures.
>>
>> Nam Cao (2):
>>   mm: Generalize PERF_COUNT_SW_PAGE_FAULTS
>>   mm: Generalize page fault trace points
> 
> I suppose this is aimed at the mm tree, so:

I can pick this, but the build error and Sashiko reports give me a pause.

Anything we should act on?

-- 
Cheers,

David

