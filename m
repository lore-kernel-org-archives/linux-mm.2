Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D3AB606A33F
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 18:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=XjQ3j4yO
Received: by kanga.kvack.org (Postfix)
	id A362D6B05B4; Mon, 30 Nov 2026 13:50:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9BF916B05B5; Mon, 30 Nov 2026 13:50:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 886A06B05B6; Mon, 30 Nov 2026 13:50:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 629306B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:50:48 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 06BC7140B9B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:50:48 +0000 (UTC)
X-FDA: 85492676976.26.E208899
Received: from relay.hostedemail.com (unirelay09 [10.200.18.72])
	by imf06.hostedemail.com (Postfix) with ESMTP id 2A687180009
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:50:45 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796064646;
	b=VoOmtRZkNS3x3FsGPh4nJ3githB47sZFrc9wojgfBWFo8tH4XvVxI1gqROT0f+yKb5/j0A
	gY3kLqXSL6KsoQ4gl7+3DxVui0PJZ+KlUmo84plkLtLrwqRQ/sxGeiK7mFYP9X0Khx1OfX
	f60WTYhhCSwJlpre28GuqO3HxYZJNb0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796064646;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/kgRXYg3AOFMWRJBY35dJoi7Y4pcYJTYLPwDI3j306E=;
	b=Pse+vUqURfu4NYFYOVZS1HkSOLC3uWygAr5RE4CxpA6GTvK79yPKnXIeto4Ya4t0bOcB5i
	nBekdAyKosI6RQFE/YrIhe4P61WPi/wtkgTI8ffwUGswYRqD5aYiqJgAxmNDo0IKx1YBd7
	ICtwkxLOF0a8zSzX4vyWbz0coTg21GI=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	none
Received: from omf10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D20DA80B77;
	Mon, 30 Nov 2026 18:50:40 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf10.hostedemail.com (Postfix) with ESMTPA id D77A935;
	Mon, 30 Nov 2026 18:50:28 +0000 (UTC)
Date: Mon, 30 Nov 2026 13:50:27 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Valentin Schneider <vschneid@redhat.com>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, x86@kernel.org, Thomas Gleixner <tglx@linutronix.de>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, Andy
 Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>, Josh Poimboeuf
 <jpoimboe@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, Arnd Bergmann
 <arnd@arndb.de>, Frederic Weisbecker <frederic@kernel.org>, "Paul E.
 McKenney" <paulmck@kernel.org>, Jason Baron <jbaron@akamai.com>, Ard
 Biesheuvel <ardb@kernel.org>, Sami Tolvanen <samitolvanen@google.com>,
 "David S. Miller" <davem@davemloft.net>, Neeraj Upadhyay
 <neeraj.upadhyay@kernel.org>, Joel Fernandes <joelagnelf@nvidia.com>, Josh
 Triplett <josh@joshtriplett.org>, Boqun Feng <boqun.feng@gmail.com>,
 Uladzislau Rezki <urezki@gmail.com>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Mel Gorman <mgorman@suse.de>, Andrew
 Morton <akpm@linux-foundation.org>, Masahiro Yamada <masahiroy@kernel.org>,
 Han Shen <shenhan@google.com>, Rik van Riel <riel@surriel.com>, Jann Horn
 <jannh@google.com>, Dan Carpenter <dan.carpenter@linaro.org>, Oleg Nesterov
 <oleg@redhat.com>, Juri Lelli <juri.lelli@redhat.com>, Clark Williams
 <williams@redhat.com>, Tomas Glozar <tglozar@redhat.com>, Yair Podemsky
 <ypodemsk@redhat.com>, Marcelo Tosatti <mtosatti@redhat.com>, Daniel Wagner
 <dwagner@suse.de>, Petr Tesarik <ptesarik@suse.com>, Shrikanth Hegde
 <sshegde@linux.ibm.com>, Dan Beimborn <Dan.Beimborn@qube-rt.com>, Pak Hung
 Vincent Chiu <pak-hung.chiu@qube-rt.com>
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
Message-ID: <20261130135027.364e6272@gandalf.local.home>
In-Reply-To: <75c1f916-5696-4ac2-8c47-5d44fa567e98@intel.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
	<bd44c11f-6f2f-4b72-ad3f-a8a9af23c4c2@intel.com>
	<20261130124446.72136a89@gandalf.local.home>
	<75c1f916-5696-4ac2-8c47-5d44fa567e98@intel.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+89cbd1kgRS+Jg2+yp4VqrVlSDAalVIRw=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=/kgRXYg3AOFMWRJBY35dJoi7Y4pcYJTYLPwDI3j306E=; b=XjQ3j4yOa0zNxnymsfb+pN5aA6u6tk8QuejYWkpP10jsRxPuyojbg1FeUtOsfU16zYxGouuj6Iaic/RQFLyMmRscriK2I1c/gYAyfZzlTl1rw7GG93g7VisIoBm0CzXkkkPsEnlAPBym6GwqCj3JCbOK3s3hQ88pNfI25PObihU=
X-HE-Meta: U2FsdGVkX1+kpuQENq+wEEso7Xy8JOy+BZLHFkT7WLYRlZub0vAX62CHX5iYNpoDZZY/ltUvdWsdz6nSIGLwPbiyNV/rlRZ35epKEIxzI7GDLp458sDfeVfrQDkvA/HO4dLnwPYaRIJxj8x2zVmBvDWvAggBUZB+Xf0N9ynz77JqLARguX6u6b3ixCxWAhBCdOCHrBBUgQ7wY8h57Kg9a5+PwdydRSzIOrH6oxZlRx2wJi/O33zKRtf1U8PH4PySHxEHKIOLhPHyMPHbXDQdBAYuLkJ9cGXDkxu1IjiEdbkzbCdcDf/sPe8arypA++1PAasEQbl/4Ai5iERjLkcWijkTgc9c9Yj9WvSNI1NJBMJwmf1sB0UEvqJU9bmsXbJ4ZNVij7ZS+PoZQVqT9MEs5w==
X-Rspamd-Queue-Id: 2A687180009
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Stat-Signature: arm53q5ycqzjq8657e6qzfqff7q4spc8
X-HE-Tag-Orig: 1796064628-568861
X-HE-Tag: 1796064645-906955
X-HE-Meta: U2FsdGVkX18NzGy3TCUcESfbI3gQTDshn7blWq9r7EYKD1C/ylSMQ4htw1IcomIzeuDMUmRWWlMRLQYpupnZJ33u9qVCh2kv8tJh+Vh+O6db1HKz0M/LnQye5GPGRtL35++HBnaM84S6SJmqMX3wwi9Wu7qYZO6s3L7YCATYu/YBUhxyOIj7NfLF/hR9hFfx0fkTfNA///NU+cMtc89nG7UVlQPA4TBgOnkYhrDvpQ8ScKYJc8bFvSMf9DZKk4Fpnlz8dNxpqLSjLlr2AqaOw6QU0tUdYb4xrxec7spJfjrnbPm37rPqQiq4zcDtyMmXhrSijV/l2KsymDrollKbcDaW3CqkjWeovKL3oCpR5Q+GCZdRpUeHQKUSQKQ7za/CmhUunbNYP6FHlQIvoOhPfm8tf63WMz6y4ITS4CV8BJmCo5gu1/twCumYgdq9izlllBr7kVoFZx3N4HLjHOdT+PlPPI4zQBtoyLFnbcxwQqnjyXcO+e7xUuLY/7aIMJyqBZtW6G25pFntMes24vOagiOjw+E7GZTJOiMnhaUmFUqwXD0NYI6fk7t6Z82VzcmWgvuw31mdJYlkhvfkLR/4nTdIyPrL8pvOy9bifkUSQNyru9HIZbTR+Jkex3ViW8Be2zrVdbpbyhmwRUNEqBAwMfKHkRlChRg96MUFUy+CjygczOzpcfGom2YGHsNN+LITdoKMP+KaB0gTf8An0VyGA5G8GMgUBAn2wjo+ty+6TOh4EtQ/tOMA3vHMQJQKta61JAfgSP+h+HxkeQR66kh6tqGOXdYoZ+7aebwVSE2MApN3zWUr1HV/o4aEeaPmIAWJulEdUNZQXW7aSX3Ub3aM5Fq+/fF7FuwDLyujaVWA94aPKcKOC+BL2nWziBhMHh7syqT7eevSMGsZh8o2Qw3x1oqoKsvfsR/VlHpdFr7QxbAjy8D+AD2YzdToT+Is+lEOm5/8OSe8sDBRTLzvmVs
 f+91Rgf5
 oaoPq87+0wEHlUWSIZZ3txW6+h2YDYEjWZJIuSp/CURml32/oR386crNPuAdzxZZO1GY0txxt+MXlRhJmQo7JFA2/6+MSpyCE5bHB1Stlky1XNs0gUF6qaQ3hEo6f07tw7C1x91lqmE54YMkFsY6rSAK1LliQXPwaygc0YaH33gqpzLfZ6F4aF1iSNT95wYcLxGuIByjCjrjsiA9L6VDYr2DRNgsdF6Tid6u1fkdskYEXXCy7n3TVT30rxnda50vuwBoN96l/2YwawcpVDlybpXnoIefAhktdgdX2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 09:55:32 -0800
Dave Hansen <dave.hansen@intel.com> wrote:

> On 11/30/26 09:44, Steven Rostedt wrote:
> > On Mon, 30 Nov 2026 09:31:55 -0800  Dave Hansen <dave.hansen@intel.com> wrote:  
> >> On 11/27/26 12:12, Valentin Schneider wrote:  
> >>> So yeah, thoughts welcome here!    
> >> My first thought is that it's not worth it. Want to skip text patching
> >> IPIs? Get a Meltdown-free CPU.  
> > Hmm, how does that help?  
> 
> I honestly don't mean to be dismissive about it. There are natural
> limits to how far we're willing to push the kernel to achieve a given
> goal. Think of the 4G/4G kernel patches [1] for example.
> 
> There were two ways to get 64GB of RAM on x86 in those days: Run the
> 4G/4G patches or get an x86_64 CPU. The upstream kernel path was "get an
> x86_64 CPU".
> 
> So, how do we avoid text_poke() IPIs? There are two paths I see:
> 
> A. Get a Meltdown-free CPU.
>    Pro: Simpler kernel maintenance forever
>    Con: Lots of otherwise-fine CPUs can't avoid the IPIs

I guess my question is why does a Meltdown-free CPU not need the IPIs?

Text poke changes the running kernel text. To do so, it must synchronize
*all* CPUs. It's needed because of required memory barrier that all CPUs
must perform.

In order to convert a nop into a jump, the patching CPU will create a new
page table over the text page that needs to be udpated. It then inserts a
breakpoint at the beginning instruction. In order to make sure all CPUs see
that breakpoint, it issues an IPI to all CPUS to force memory barriers. It
then updates the rest of the instruction and issues another set of IPIs to
force all CPUs to see the new update. It then replaces the breakpoint with
the jump op code and now all CPUs see a jump and not a nop.

Of course a CPU running in user space under NO_HZ doesn't need the IPI as
it's not executing kernel code. Which is the point of this patch series.


> B. Merge something like this series
>    Pro: Old CPUs are free of text_poke() IPIs
>    Con: A harder to maintain kernel forever
> 
> So, how does it help to just throw out all the old CPUs? It makes
> maintaining this chunk of the kernel easier forever.
> 
> 1. https://lwn.net/Articles/39283/

I haven't looked at the entire patch set yet, and I'm guessing there's ugly
logic to handle old Meltdown CPUs. I'm fine if we only make this feature
available for kernels without the meltdown mitigation. My point was that
even with a Meltdown-free CPU we still need IPIs.


-- Steve

