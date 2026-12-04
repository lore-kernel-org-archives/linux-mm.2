Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C0FB606A333
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 19:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=DjIle3ng
Received: by kanga.kvack.org (Postfix)
	id BBA186B05B2; Fri,  4 Dec 2026 14:31:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B92776B05B3; Fri,  4 Dec 2026 14:31:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ACF626B05B4; Fri,  4 Dec 2026 14:31:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8E9226B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:31:16 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 26FD58012D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 19:31:16 +0000 (UTC)
X-FDA: 85507294152.13.59A2771
Received: from relay.hostedemail.com (unirelay05 [10.200.18.68])
	by imf04.hostedemail.com (Postfix) with ESMTP id 51DA840009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 19:31:14 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796412674;
	b=OQHqHh+4GMe13EtNeXT0IUf3hQE6qsZklDW2ULwNDdH3LyVa4n6u0Z1OPmwCCGrTFx2nti
	93L5iaSXy/HN5jf5QEW8NdRbmCpgbmGWIS3UNba0dVxtDOuWSMGVblYwhBntesNyL3g4ND
	GrK4Iag8ELmagjxsP9ox0e1Yctdhyhg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796412674;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SjWj1N0QYLzjlo8Mt8v8mIMwnyDjU6Z7ZV6EIlC/2so=;
	b=2cOCqIajI5dCLIpHLXI8tcLYS1Zwpe1nep6LI15ISht6XxTdo+PDUiA5+QrBjtkfamE3s4
	r7wkiRRQbeqaWb8vEmHSw2KmpRM16Vj+TtbSS2FOKijx0bDMNGZul2e7rg63Wz83/0N03d
	yMtaWzu8A2G62c9iO/8b6t7EaWdGvzY=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	none
Received: from omf06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D0BC3404CA;
	Fri,  4 Dec 2026 19:31:08 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf06.hostedemail.com (Postfix) with ESMTPA id 8F22F20012;
	Fri,  4 Dec 2026 19:30:56 +0000 (UTC)
Date: Fri, 4 Dec 2026 14:30:55 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Andy Lutomirski" <luto@kernel.org>
Cc: "Valentin Schneider" <vschneid@redhat.com>, "Linux Kernel Mailing List"
 <linux-kernel@vger.kernel.org>, linux-mm@kvack.org, "the arch/x86
 maintainers" <x86@kernel.org>, "Thomas Gleixner" <tglx@linutronix.de>,
 "Ingo Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Dave
 Hansen" <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, "Arnaldo Carvalho de Melo"
 <acme@kernel.org>, "Josh Poimboeuf" <jpoimboe@kernel.org>, "Paolo Bonzini"
 <pbonzini@redhat.com>, "Arnd Bergmann" <arnd@arndb.de>, "Frederic
 Weisbecker" <frederic@kernel.org>, "Paul E. McKenney" <paulmck@kernel.org>,
 "Jason Baron" <jbaron@akamai.com>, "Ard Biesheuvel" <ardb@kernel.org>,
 "Sami Tolvanen" <samitolvanen@google.com>, "David S. Miller"
 <davem@davemloft.net>, "Neeraj Upadhyay" <neeraj.upadhyay@kernel.org>,
 "Joel Fernandes" <joelagnelf@nvidia.com>, "Josh Triplett"
 <josh@joshtriplett.org>, "Boqun Feng" <boqun.feng@gmail.com>, "Uladzislau
 Rezki" <urezki@gmail.com>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, "Mel Gorman" <mgorman@suse.de>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Masahiro Yamada"
 <masahiroy@kernel.org>, "Han Shen" <shenhan@google.com>, "Rik van Riel"
 <riel@surriel.com>, "Jann Horn" <jannh@google.com>, "Dan Carpenter"
 <dan.carpenter@linaro.org>, "Oleg Nesterov" <oleg@redhat.com>, "Juri Lelli"
 <juri.lelli@redhat.com>, "Clark Williams" <williams@redhat.com>, "Tomas
 Glozar" <tglozar@redhat.com>, "Yair Podemsky" <ypodemsk@redhat.com>,
 "Marcelo Tosatti" <mtosatti@redhat.com>, "Daniel Wagner" <dwagner@suse.de>,
 "Petr Tesarik" <ptesarik@suse.com>, "Shrikanth Hegde"
 <sshegde@linux.ibm.com>, "Dan Beimborn" <Dan.Beimborn@qube-rt.com>, "Pak
 Hung Vincent Chiu" <pak-hung.chiu@qube-rt.com>, "Linus Torvalds"
 <torvalds@linuxfoundation.org>
Subject: Re: Exact context tracking (Re: [PATCH v10 00/10] x86: Quiesce
 text_poke() IPIs)
Message-ID: <20261204143055.0662f835@gandalf.local.home>
In-Reply-To: <901aa103-9b95-4de8-beeb-097eaa27bc18@app.fastmail.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
	<0ec10a62-c496-431c-a6e4-158b2c9a9a6b@app.fastmail.com>
	<xhsmhecc1ntib.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
	<35f7bf0d-651a-4d90-b0af-b4daa53f1f8a@app.fastmail.com>
	<xhsmh5wxcnetm.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
	<f41e27af-8db1-4ac9-a4e9-d25c5daa3b33@app.fastmail.com>
	<306681de-7c6b-4a04-bbf8-5a1e2d30cf6f@app.fastmail.com>
	<901aa103-9b95-4de8-beeb-097eaa27bc18@app.fastmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19IzNOyi8IhJ90RSXigw/0NIh21M8kFQOE=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=SjWj1N0QYLzjlo8Mt8v8mIMwnyDjU6Z7ZV6EIlC/2so=; b=DjIle3ngjkioJsb2vZUKqyfuHRvX5sQn8F/FtsBGXZ7uSI4T1M1PmRapT9ZOUhb1b/jadqHXZOCQEEXMe1+8DD76JwydqtQCTpiwiVgdC339DnficUrbo3V6i2qovfFgAOsqYNQcwcnamhtsV2rF7ZTc5iMHfnRP0v6jbLpUqpk=
X-HE-Meta: U2FsdGVkX1/gpvyy5Jbr74jUejHeHeB3RshwZ9GolMZ0KeKxeEr1vxrewMKmvI1bkwfvEge2QgnNpGjR2TJYYhHC6sAbsj+lHIQBWVVBWX+7Y6QuRcYxw4F4zM/zY3sjsnSo/ZcpLeNB9fLv3fvGoUMjhperXPlEikwd8xilQOogdR3wjiAT3QcKX4/4itFUbOpkeHEMkxQUApTWb5o/zsXlzqF9ygdPNJliQCJQM+xb/oT+98aT20zX/6PzrMvjqG92lU0al3BPQRuk08aZXenuSA28iPYIqcI639lz9z7pT5bashhuOELGkXJ+dJl2iW8rBKi8Xi70z48RP10ZkoZQDYi5itob
X-Stat-Signature: xap1gex1rpjbqgijyc6aaca8cnx3hz6s
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag-Orig: 1796412656-564476
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 51DA840009
X-HE-Tag: 1796412674-24069
X-HE-Meta: U2FsdGVkX1/oww+EEw8WFFnCu+Q94aCQK0t2z3kGdp8QIDnqNTDdhVfdqCLauK3ypvGf4WTyDLuTew7IgnsEOA9cWdQ60a+Utc95icf1+EX6swj6y6iS3AG9ACCJuSD5Z2SupxhP/ca0FLcB/mmg5X7033PxCzj7iYvVWAB4QCn8my7oDTZSXdm8ds4SFRwpf5NZiW5xnNJnMJmdmSa79g/9mttHeK7t6PBcbUwFmFIiCxP/xSrF0Kr0YMjVs6A+OA7LV2hWe2lKA00Q6gWYLNbZUyGoalhIKHDeAiOAz+VCZKsYzkfc/sy9jG6lUZVUeiPiu3q80L56+PNkOdQaS2IrHwtyxmToibVlH3iyhecfSptUg6k/TEJrZvr+67eTU66pyobJiEzRmbWfjevotZvMjz9P3MnUHwQFo7Ul3HF10ItX70OCrUMX8C/KoIP2wxqfB32vuw0wkAFJrdbLaU0r7dVxKrw9393nMgqnSS7kgLWSxkZXUnO3cp64WADf/VEGl8ZEZq3f5T6LRUWBgW7qVhhbMYr2N+WbdT8FWyh1rYSg0B/dxKK4pN80MsrpirR5j0dRmjBP6LHWJDirKn/LRjH/LUyPIpfw73prdp26K61V8zuRUcZPXtLoY12x3C/xKdEFdpVbUvS8WDTy+VjX7ncGukNoQJfMREIOwk8UyzNUxltXynwB7Ju3FA41VIdEN8eO0zbEyGU9dTFr4CxbOjLvWiRMgk0N1CXwCWiPa3hgbux6c6sr/Wk1LFeTkwm9Pa9PLXKvyMunbPDwCEJXQBX7Osm2o/ykXv8Wk9RauqoSDKY8lUJV0Qm5hkevVjpgRPVVeOrLJTS0t+JggdJmzYbIohSoW0r3QVD2y12m+osrAvRALgmmld+hYReQrcVZiFGZR1YsqHwfjNZ+EV9DRL+IJzhM1gLQF1yvH/OYz4oW3RpS0BmWpdSaZK/o7Y//0Q11hrGLozduM+Y
 IEMxG4zb
 Xucu+Av6D9hVcxo6bvt4ErxmS/AzN5ezgjF2yMssPVJ+XjLB61QUDNKwmgN3c+z4qgFVpxJOfW9XcuF9zfJFj5HJnGOl48PTE5X1Bng+rFOvQHK3FKQvp1JAw/5JhhFA9C6AikKOYoWt/aXMSlwYwYy5QS3G3qJ3XS/ETUhaeNsQBSV/DDgtYjc1xyHjy5G3LL+RSFN98Gpw5/5Tlu7E7++g8XV8vbHnRVppU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 11:10:08 -0800
"Andy Lutomirski" <luto@kernel.org> wrote:

> For the record, lest I confuse someone...
> 
> On Thu, Dec 3, 2026, at 9:11 PM, Andy Lutomirski wrote:
> >
> > So all this discussion of whether it's safe to run, say, the idle code 
> > while we may have stale TLB entries is 8 years out of date.  We already 
> > do!  
> 
> I typed this, realized it was obvious nonsense, and I thought I deleted it but did not.
> 
> We may run the idle code with stale userspace leaf entries in the TLB, but that doesn't mean it's safe to run with stale *kernel* leaf entries in the TLB.

BTW, your emails would be a lot easier to read if you had an email client
that line wraps your text ;-)

-- Steve

