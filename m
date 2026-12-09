Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D183606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 15:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=c0PExumf
Received: by kanga.kvack.org (Postfix)
	id BACE16B05C0; Wed,  9 Dec 2026 10:41:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B83BA6B05C1; Wed,  9 Dec 2026 10:41:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A9A2F6B05C2; Wed,  9 Dec 2026 10:41:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 91CE16B05C0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:41:06 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id ACADD4045E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:41:05 +0000 (UTC)
X-FDA: 85524858090.14.96BCA2F
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	by imf18.hostedemail.com (Postfix) with ESMTP id 513771C000F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:41:03 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=casper.20170209 header.b=c0PExumf;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf18.hostedemail.com: domain of peterz@infradead.org designates 90.155.50.34 as permitted sender) smtp.mailfrom=peterz@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796830864;
	b=ym0La68g5rXqj/spzmHcw31U4dSFH8aD+HbmlaJ4q5Ey53mkU5fCCDDlLusdAqOwBZexRO
	0ghgzSUWwjRRT03Drae8lVm+yUG764xgZBRTltDD5d+CIf+FgsuPnj6/GgRfSjIOVeeNyb
	8iIUiiHTELnPTPpkbf77jF8XJkoFaSY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796830864;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pUFXnFgKgnvSgJDqKSTIqJVpLQ1F6UNCddhRoo4qVWk=;
	b=qx3gl4cbHZEwIc2AVcn/cEKqNi4ZlJJM0+6o44n9TPUajt2/RcMiZIs24XUzJE+XcrerJv
	yjI4thJ3QbfHJCjlXR57a+7h5O05BP5kHG4Ia8DBp8BRa09yr7C1mxRvLJETFaSeXnWyoT
	w9SnYaZKOEs+pzN2TqtmYWPUCng+kIo=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=casper.20170209 header.b=c0PExumf;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf18.hostedemail.com: domain of peterz@infradead.org designates 90.155.50.34 as permitted sender) smtp.mailfrom=peterz@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=pUFXnFgKgnvSgJDqKSTIqJVpLQ1F6UNCddhRoo4qVWk=; b=c0PExumfsQmKKXbx+bmUHXtN8u
	QR0pk1Juce7ZjCwSBxBVr65M1VXY0zZRRM7q67JwhnMt2/vEhsBzdA4609L9cfxT70aZdpMXDRjLV
	XFBGYIPg3JEBBZT6D7DVto/51ZtgiaMgpdozmIeBpO73Qlt8XLZGNlwRRTPQmbMdqw4/O1rGL0/4x
	kZjeC391KozRUqc80J9g6/oJiXToUoluAoy0Bs1DnezvHx3r1uydb3zhdTAZK4fDgPoS+dIBVdUt8
	WTWvLLeQ5rm5WzIdBwPX2rhLVu0SvGs0xLghvn31ltRSKA9YcqxLOyn8u9hJG/1I6hL0u2bPJzJyR
	zYf3vDIA==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJml-00000009wpa-3AcV;
	Wed, 09 Dec 2026 15:40:54 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 62DAB3003F4; Wed, 09 Dec 2026 16:40:39 +0100 (CET)
Date: Wed, 9 Dec 2026 16:40:39 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Cheng-Yang Chou <yphbchou0911@gmail.com>
Cc: Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, "H . Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org, Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org, linux-kernel@vger.kernel.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>, chengyang.chou@mediatek.com,
	Tejun Heo <tj@kernel.org>
Subject: Re: [PATCH v3 mm] mm/fake-numa: map each CPU only to its own node
Message-ID: <20261209154039.GV2883950@noisy.programming.kicks-ass.net>
References: <20261209153749.15475-1-yphbchou0911@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209153749.15475-1-yphbchou0911@gmail.com>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 7ewjbcraqjg65tfoomrs4ferhyb9prqc
X-Rspamd-Queue-Id: 513771C000F
X-HE-Tag: 1796830863-821057
X-HE-Meta: U2FsdGVkX1/fY5tAJzy26BQ+PGviXsHkyawruE9XiGujiURvGld1qZb5+Nmpi11ATnygUFx6jXnOBc2JmeWvVGpNhRulcvupJGZbXP2j0ZqHmr7c3a3XkFcB1zW0dbmmUtw+GQq18z1Qu5FwWPxa7AzLaYPL8TcBLxWSlkLChUxA91jH5oRRurxQ5ZzgF8+naDgocC/EBwG2owJg1/penGGba1rGy0FTVN1Sm3lL2oLSbQnze/7t3NGM1rLCYdvkYf7BbrH4ObEBTb3ErchKNzGunUi5TBDaPB1Blt9CiOZXYjuWR35o/ED53mTLLUguAEBz2anEgdqr2ROAWQ4CnUNySJPRnYaTL8+hzKIQ8pC8PFzFmayrSqn7IuHcOA/crp90bA4CT1D7In7fHAHm/vRwTFRXVMtGDJa53znwpvAijT7lmn+kb7mBOYLHCpOLWQ/nKoZVfhMTKY+o54mmLMCD3Px+ud+dM2qe1wKRmC9hoXJmo4F/lJ766HfaijRRN2STNy5RF9ahYpyvET48q8zRXFJQkaFTi+G0kS7y5wOU06zCyExSPSRwkckiOr8Qf38wpFLDPW/1nxBZj85U5+t6bWkZotwLrPth75ckB9/NqCOHfrTA75c/1J4IAETd8ZE35C6OEgob6yuiElEgwCYfM2bpkI7dPUzniL6cdrsKMPYcj4mg5V9cDkd0mQ0YNB22Xa8lkY4VeYsTtz/J3EQuST4k3yfVaR6dE8Uq5uhXDeCmWnbzoNoL3VrZDpwWcdmakeW0HQU7O5KCElu4Y7J5hULhF7O7QOH0poaPiY+Jwq5DbHiq3AxlA5PEi0TGNwZo7DiPxa8pKshAOqYx4oiMjg0ozOcYkvs1/KYpDQWa3JWVYrx7x8d9zTYDkVoisWla9Lfknbj3bwqtj+Dpgo4DgZ3Togqr5wJlrt3buADnI9Kyqw9868epfF3wAPGqLadYrnqmwZDEk77SQP+
 KrkX8geG
 90ELngQ23DAClE9WUIiKp0g5VvXFBKTsbemSGrzt3mYKcMbiWE8JIxBce4rvEGgc45TNFltZg+xYHgVSi46ZxW9JWEAyWpFlXqnEntS+M7H7ovT/Oa435m+cOZwRX88H8GnA8lsub3jFju3LMAWNLZyDyJ2smfUR0ViplGrPTryvoGvTbg0CK86HY2z05jvXHPu5jLm1R3Co6ALeONaQk9CZq+iADHQU5G5wngd3BxPO0bOcU/j6G1UJYxBC35C7z2/goCawsHaJjdcaao9CkjdLL1076O44U7rVaQae13WeMhSWJFjEwbN1kInN2K+CSsEzHYnRiKtkxxeG42lY/FP4V3bAUvRwAUG7GtAxL/6d5wPI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 11:37:22PM +0800, Cheng-Yang Chou wrote:
> With numa=fake, numa_add_cpu() sets a CPU in cpumask_of_node() of every
> emulated node on its physical node, while cpu_to_node() returns only
> one of them. On a Raspberry Pi 5, whose firmware adds numa=fake=8 so
> that memory can be interleaved across the emulated nodes, all eight
> nodes list CPUs 0-3 and have N_CPU set, but cpu_to_node() is 0 for
> every CPU.
> 
> No real topology puts a CPU in more than one node, and code that walks
> N_CPU or cpumask_of_node() expects them to agree with cpu_to_node().
> For example, sched_ext tracks idle CPUs by cpu_to_node(), so the seven
> other nodes can never have an idle CPU even though N_CPU says they
> have CPUs.
> 
> Set a CPU only in the cpumask of its own node, the same as without
> emulation, and drop the code this leaves unused.
> 
> On that rpi5, node 0 now lists CPUs 0-3, nodes 1-7 list none and has_cpu
> is 0, while the interleave policy the rpi5 kernel sets still spreads
> memory over all eight nodes.
> 
> This changes what numa=fake looks like. Each CPU is only listed in the
> node cpu_to_node() returns, and the other emulated nodes become
> memory-only nodes. Their cpulist in sysfs is empty, they are no longer
> in N_CPU or /sys/devices/system/node/has_cpu, and binding tasks to them
> by CPU, with "numactl --cpunodebind=N", no longer works.

ISTR suggesting deprecating/removing fake numa support for x86 due to
qemu and friends allowing spoofing all sorts of numa topologies in a
more consistent manner.

