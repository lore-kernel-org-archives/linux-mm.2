Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7944606A33D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 10:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=D8+4KDIN
Received: by kanga.kvack.org (Postfix)
	id EA2296B00EF; Mon,  7 Dec 2026 05:35:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E79FB6B05B0; Mon,  7 Dec 2026 05:35:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB68E6B05B8; Mon,  7 Dec 2026 05:35:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BCD5C6B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:35:56 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5FBF31A08B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:35:56 +0000 (UTC)
X-FDA: 85516831512.15.6D87CAE
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	by imf01.hostedemail.com (Postfix) with ESMTP id 6A8B840008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:35:54 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=casper.20170209 header.b=D8+4KDIN;
	spf=pass (imf01.hostedemail.com: domain of peterz@infradead.org designates 90.155.50.34 as permitted sender) smtp.mailfrom=peterz@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796639754;
	b=8lOGv9089LknLG+Eqz24Fny/KB2qQmEXctZT76pRtJCFFf3wBid1JhwJ8VGTbk1HqyIHe3
	+m35VjWvhZGPTzI2wPF231SwmRLqGcx4Lvj73KYVLDS91bvUwbF3LyHNXxK2NW+Q/EQ+CM
	bsANpufSEzi8glWbOqnAZug6P4Ny5O0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796639754;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Mo5CLFUzA9JkOBbCd3BxUbCDr7Y77kPyew4xURYRCUI=;
	b=yqiSE3y5hxgsdeVQv3hj54ymoMYBqcLIsAxBSZHJ02ZspodXYYRrQ2lorxlna/yKBibNpe
	/6RCQ2TyMCI2c2ZcvtEOW1aGcHgt5SRgdRqVf0Iovx+o0GJR49ShJXhtAYZbzeMkO5Iy9r
	yPRuQ8oqo0wS8cOyE9dVNqu3BR/3a2Y=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=casper.20170209 header.b=D8+4KDIN;
	spf=pass (imf01.hostedemail.com: domain of peterz@infradead.org designates 90.155.50.34 as permitted sender) smtp.mailfrom=peterz@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=Mo5CLFUzA9JkOBbCd3BxUbCDr7Y77kPyew4xURYRCUI=; b=D8+4KDINQEK+IsrFUV6L6AdYbU
	FpfAvHZyzatRoajry5dhA5MH0WoORl6nuFqV1dFYCBkzXAcqqFT8MfNKPy+glxukIGkeJW/imdTb6
	73uySPewgh+rba67uDKv025o0tYfFNDy0sLJc6hu/Ocx9RJr9Viwx0aL2WqKvrrEWho3Ap8TkoNHR
	UEsOgCeyrUW8FUh/M3FRMxcsUN/o6SOnZuht588tyVzzcbkE39lNJohKulnlA+fYwAsutivFTaMYS
	xePGgg25gUhx6kciEd8vOtRqNR7D0pwlvUsrs0Gnh8jq7JQp+DvWCGbSk6hZfYSPeA5KijEZ//8i9
	HwwnpsXQ==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaW4G-00000007Ttx-1Sru;
	Mon, 07 Dec 2026 10:35:36 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 631AA3005E5; Mon, 07 Dec 2026 11:35:35 +0100 (CET)
Date: Mon, 7 Dec 2026 11:35:35 +0100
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
	Justinien Bouron <jbouron@amazon.com>, Peter Xu <peterx@redhat.com>
Subject: Re: [PATCH 1/2] mm: Generalize PERF_COUNT_SW_PAGE_FAULTS
Message-ID: <20261207103535.GK2668564@noisy.programming.kicks-ass.net>
References: <cover.1796634200.git.namcao@linutronix.de>
 <0d47a1d6d9954299803b3a2f2a60cd4cbc0c94d2.1796634200.git.namcao@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0d47a1d6d9954299803b3a2f2a60cd4cbc0c94d2.1796634200.git.namcao@linutronix.de>
X-Stat-Signature: dqiz9ffcoqop4ko9akgjuzw7uo741fb7
X-Rspam-User:
X-Rspamd-Queue-Id: 6A8B840008
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796639754-788743
X-HE-Meta: U2FsdGVkX1/2F06mSC3Yp0Pyz4U3NzezRm+qkVmC2TJ86oSa3wdbQ0IjHfrAbQ/Nh42oh9VGYG2V8vUzxGGVdH9l1EhxK8OAOI8bR46tB/eNS+aXusRV72G3u4lzq8G8jk6l6lzryc7Hb+mjE4fXytdNYMJHve2D0IwR8pQDJgNEb5rvcEWIUOBalhokLIcXnprhejmdQjqhnoPttyPSoQz4oRNc2uhZHKnq8gBOXjLJ8sVzNiwYEojA0jS9ufaJtEgUT/212zsBwH5x1EPI+AXPOiDDe7YGw+RHMeKZwvrgn+UQmGHkezJmziDBHU+4yF3Rljs2kWiYL8zYBeipC0gwWsng8bcIJVncJdDH06KOfpHlWDxguQD05fl1vivUGPedQWrt3GqsW+cfDV74YDgNn2Kj3fOSQ/iPD+ujUUyxPUbs21zxFTLQ1ov4xIou/RiBi9uQQYnPch+TSBbjf0YZcVAN0KHKXrkV5JWvov0s35iLtojKhNQcuTtWfiAYTfbPp4TSmhYc03j/1I5EEtpn+B8kSmZeNm3+RFlhTC9Rm1rbEG9yAox3VXCSk5zki/HPeEuNLyqy6xISEtFiTO0FH9S/2JS4sP9F5NxhXvXPNHUZyjhtM3vWaqnNLntYwe9g4rNyoaGpaTuE4zxnd/5SHW/M7JfK79+ax7Zzfc9X46PfY2/81NI0bThbQugwqUUxK0wVJSK/2nmC8r+oRcpBOF4fjfZy3HdMDspMcwb05J61Mg9ly+kmY02OMVDBAyHirhNcJ0d5VN5WSJO2coJmYP5tL8PzBKPwN7bzYYCgrmhrJpqn8HJZBMkC2XJ4cAkbxo9FcQh5yPM2rRly6o8uGGpGUwEurj2+r7VG7EaglGHgdaGz81MvLzbjqjORCJjhCm603kK/DvsqL+NNKAIQ27dokldovpEkEGIuXQkoxBmymBCBChbsiHirapy0+xJhcOpgpf/esqif2X5
 mGXREmQj
 QEz1F/FhKEco2pt4t8d/KZfw/WobeFH2efL+KN6t0lk9LSky6qn5xYdENsyZolHVEnaFcJ+/yJTFvnbbzhFTT5jhVWPgFSC38NglgrspewVDF0oUYfXKOYH6ET8yt+emrjPSpfZeEErlGBHfqaSBWD/Ix2E4uY+E7mtZXSJRFLjwWhupJeEuli6Ky9WVFx6WVTWVOKBDoWX2pjgKTTUo2x/c5o3YU3VFvuKpROl+PPL5ZYBrT/dtI+Sg63WvBUjvV6HIO+6TLRQZ7GvnS9BejESFioT55wjhbMcfbUxM5djwTpvmH8FFmU1kA7kUEMtoFhOPhn4A3BJKsO65y3v7feGFaDkNuk/foRoHJdrWdlK+t00cBAZWqFW/XJtNGEwVX9TCMq4V1te4ylEyWcHMQqkxUhg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 11:00:59AM +0100, Nam Cao wrote:
> PERF_COUNT_SW_PAGE_FAULTS is implemented by every architectures. This
> complication is not necessary, as it can simply be done centrally in
> mm_account_fault().
> 
> This slightly changes the event's semantic. Before, it also accounts for
> erroneous faults; now it only accounts successfully-resolved faults. But it
> is unlikely that anyone cares about that. Before Peter Xu's series [1]
> which made this event consistent across different architectures, each arch
> implements this event slightly differently, and there was no complaint.

Not only failed faults, on x86 it also reports things like emulated
vsyscall faults. But yes, I doubt anybody cares about that.

