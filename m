Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 19E00606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 12:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=f+rwAk78
Received: by kanga.kvack.org (Postfix)
	id 00FBE6B05B1; Tue,  1 Dec 2026 07:55:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F014F6B05B2; Tue,  1 Dec 2026 07:55:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DF0DE6B05B7; Tue,  1 Dec 2026 07:55:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B90576B05B1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:55:46 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5A28A40E69
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:55:46 +0000 (UTC)
X-FDA: 85495411092.14.E10B9F0
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	by imf02.hostedemail.com (Postfix) with ESMTP id 279DA80007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:55:43 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=desiato.20200630 header.b=f+rwAk78;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf02.hostedemail.com: domain of peterz@infradead.org designates 90.155.92.199 as permitted sender) smtp.mailfrom=peterz@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796129744;
	b=y9m810f8tpL18FNGYZSF/Wv8IgeNlVYHVhqi53I163MEa0qqIgIop/qXl0d40vwiynkcug
	Mi4PEt8xz3JTWc2J7yq4sgO30BkF4lWGHiwtuty5T7eFynu/CRXzg2lZYFIUumZj49B+HN
	nHetPE0HhnrafXwuitGj77KfuJfgdLc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796129744;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2uFexxFi/asT4f1aL0PQ18EbfONoE0XvGb10gxMvhd4=;
	b=0bM3zZpqh0jhXy9nNvevxjMiP7sSDWOZFChQwIEpn48DxRuXnnrn+fNrfq30laZSkfkm8j
	1FTHQjuFstYVa0cwcA9WuI4xGxWk11yKfjYpQ5cYxGbWiB+2/dU5K1PmiZ0Jo1PPGk4QYh
	+Nz3P0n1cWEE+TsXV/9QiOYOYl9nhKg=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=desiato.20200630 header.b=f+rwAk78;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf02.hostedemail.com: domain of peterz@infradead.org designates 90.155.92.199 as permitted sender) smtp.mailfrom=peterz@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=2uFexxFi/asT4f1aL0PQ18EbfONoE0XvGb10gxMvhd4=; b=f+rwAk78155YuBFK1ds79If6R3
	DzGPtGdvyRWXMMiswGt35Z2yiOLbYOtAUhxCDvNv9m1hPNZl4z24e03WB5fJsYslytlFSUpKtEZqC
	Xf64ioePsLKnTzttM2w1SZ1WcJzWi57FhPmC38auWJL+IDQV2V3EV98QAUcdjiD8YjvJwwPAVHMEs
	2oBrdGqOw2VnXfMH5VAtDT/1+PhF1DPBbBS1OamGHnvLx5AZs5WfujZwPjZMnn44uPUJMuGxKoNtT
	mEXrmKiOToEpXctWyuH6LMtdP5hhu3dSWklyNZv0XGdNT6xkbgKs4J18g4yyA8ewCl5cx2vL0dTm3
	SoXGwT9A==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNOJ-0000000B2ER-1BR4;
	Tue, 01 Dec 2026 12:55:28 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id B05E6300359; Tue, 01 Dec 2026 13:55:24 +0100 (CET)
Date: Tue, 1 Dec 2026 13:55:24 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Valentin Schneider <vschneid@redhat.com>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Dave Hansen <dave.hansen@intel.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, x86@kernel.org,
	Thomas Gleixner <tglx@linutronix.de>,
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>, Arnd Bergmann <arnd@arndb.de>,
	Frederic Weisbecker <frederic@kernel.org>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Jason Baron <jbaron@akamai.com>, Ard Biesheuvel <ardb@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun.feng@gmail.com>,
	Uladzislau Rezki <urezki@gmail.com>, Mel Gorman <mgorman@suse.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Masahiro Yamada <masahiroy@kernel.org>,
	Han Shen <shenhan@google.com>, Rik van Riel <riel@surriel.com>,
	Jann Horn <jannh@google.com>,
	Dan Carpenter <dan.carpenter@linaro.org>,
	Oleg Nesterov <oleg@redhat.com>, Juri Lelli <juri.lelli@redhat.com>,
	Clark Williams <williams@redhat.com>,
	Tomas Glozar <tglozar@redhat.com>,
	Yair Podemsky <ypodemsk@redhat.com>,
	Marcelo Tosatti <mtosatti@redhat.com>,
	Daniel Wagner <dwagner@suse.de>, Petr Tesarik <ptesarik@suse.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Dan Beimborn <Dan.Beimborn@qube-rt.com>,
	Pak Hung Vincent Chiu <pak-hung.chiu@qube-rt.com>
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
Message-ID: <20261201125524.GO2668804@noisy.programming.kicks-ass.net>
References: <bd44c11f-6f2f-4b72-ad3f-a8a9af23c4c2@intel.com>
 <20261130124446.72136a89@gandalf.local.home>
 <75c1f916-5696-4ac2-8c47-5d44fa567e98@intel.com>
 <20261130135027.364e6272@gandalf.local.home>
 <85c2ea19-a274-4a64-b8bb-b30ba3b7ef55@intel.com>
 <20261130141551.48e2a4a2@gandalf.local.home>
 <cb598f55-5140-4ebc-a14c-aedb5a808b15@efficios.com>
 <08791bec-73d8-497b-8bd9-4787d5325421@intel.com>
 <20261130152239.154d8f0f@gandalf.local.home>
 <xhsmhh5gxntnh.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <xhsmhh5gxntnh.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
X-Stat-Signature: rygccoimoiq9tubznr515qtuqhum917i
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 279DA80007
X-Spam-Status: No, score=-3.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796129743-278113
X-HE-Meta: U2FsdGVkX19WRA+1PP/08Hb/UrBhK7hrfVVhlzlcJP1M4FpTitl8VSQ4OTVOX4XkYAWb1Da6/IWYXioKoashY3JKdgfDEezfMRtt0vM8Pb+6Qwz5HPEpdsUB4E5p2PFcDJ6qXU6iaw2zBn6oVvT+ytl2g5Br1C8CvMshY2aKZMAP20tXF+ohoR0QEEkl711t1AapWy65D7Jmg2QU0BxmV9uqN5nsY+dzThvcIxkOZDQfwO/GRk04WUuP/M7/bftN+YQgScrRe766NZcaNVOWne+s90H1rgNFT+M5cv4WVYmBn96c+kTb257LkCF6NUrGP9MTICr2rEIyrai9pMEu2sy2qZZ2MlCFyHBMAcYT4E+Tmr4OPjbrBRGcPx1+NHeYYdmRBclU3bgUedmoc8cbcIaaALH/Zqb5rtiIRDQ0qOojP8byNjSaGGwmO8bW/62JFwTPWcIpBP2zUxDId5ymREryXpojCXlZ1Xa0tyOhgXHHX0ylSMaN5RIJTfy3X99N+WfIEPFhtoOAsZS+OMNvTmqACJPYkwACG1c7w4anVAZvfP6Mu2Nt4anKV1tFkfJyH2Bd7w4+iX7aZNoyRbEZAUjQwW/Lcv67EWFyDIyawHdKw4YvwCSUtany3X+Wv3UhWkPV9SetCp4iFfRraNyHS9wpocWsAbIBhdJyt78Zmd2js3TM2LpBN8A/WWFQO8IXKBZeqOS98ziP5RDszTQpTtHR4NVAGhMUYHuchxZk0HP2rrzrKXKA499lQ7CN0gu0oOqcfRLkx3fPenbGb28Kcg6aDIWgBX5UTiG8EIBGEak3+4oMW6+Tgamu+AW49MbT8W6VyAt0xKGibGvqfYZlTnjuVy18H4F8HHj+TvxEz/trFzOhRHTaXYM2+6wQ6Qlp6ulWnFS59TIP/jGN43Yez6uAC2rJ/1VNhgU0OTyFYSsM9+4vwEmleOru2Cb3ccxEFxB5tZnBTy/01l4Smww
 lVh2gsOF
 p0p+V/3FAQcawSUlby0clcr7OGXEdU98X+aE7h3O7Owq8JR6ziLpgyzFrC798i2aIRHeyIOdb5EROVZd9EAnDwzA2gzjvWG4cWoV4wN80A1jDwcitnQpihIPrNhI+g+hLHLO8BRac1N743BFBSrQAQUW/9gqrDbnmQf1BMO2DUnTbtFwlju/S6fL/tKg+huHpT59ZoZvggx0wAux/GFbgF2KVsg3pwBq1kgdO++n/fwkoxrstqb4F087XMRoxjAlVieCJ0XrRfoCxcEZKyug2mAd7Nsvmq08NKKuGZhqrojBCX7RhdIjDjEpW2rSP78npxOUOa262esjo9PgqzwR03PJZXKhzNA3+c3l0FhuxBof8eG20CJc/hufblTVXPM4HnlhrSqCpdBm+zKzqqDLcD1gT10gCdLnHo9cjrdzTsaAwqbhv6TjA8tEDs140zEnk7V75cTzeXIeisnR9r8TN6a6jhin/rXzszzOd0zZgNyBXRbU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 12:10:26PM +0100, Valentin Schneider wrote:

> The real problem is those (kernel) TLB flushes. I found no way to
> check/validate when/where exactly vmalloc accesses can happen in the kernel
> entry, so the only sane approach was to have the catch-up sequence (TLB
> flush) happen exactly when any vmalloc becomes possible: at the kPTI CR3
> switch.

Right, so the task stacks are vmalloc. So since you didn't qualify what
vmalloc accesses are problematic, it is pretty much the very first thing
you touch.

On 'legacy' IDT systems we do that trampoline stack thing due to PTI;
however:

> All of that ugly ASM code is to pretty much reproduce context_tracking but
> at CR3-switch level. If we can somehow validate/confirm that we can live
> with stale vmalloc entries down to where ct_kernel_enter_state() happens,
> then I could have this all be tied back to context_tracking() which was so
> much cleaner. Unfortunately from what I understood from Dave regarding what
> the CPU is allowed to cache behind our backs, it's really not that
> straightforward, nor maybe even possible.

all of that ugly CR3 ASM code is totally unused on FRED and as such none
of this will work with FRED on.

Realistically we will likely live if you do it from the normal context
tracking code (you done that, it worked), but yes, tricky.

