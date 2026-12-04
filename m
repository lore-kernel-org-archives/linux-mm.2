Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB380606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 19:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dc/Qi8yA
Received: by kanga.kvack.org (Postfix)
	id AA0F06B05B2; Fri,  4 Dec 2026 14:10:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A77EE6B05B3; Fri,  4 Dec 2026 14:10:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 966CC6B05B4; Fri,  4 Dec 2026 14:10:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1B3EF6B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:10:35 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 725C4A8058
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 19:10:34 +0000 (UTC)
X-FDA: 85507241988.04.9D620D6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 4B3032000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 19:10:32 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Dc/Qi8yA";
	spf=pass (imf03.hostedemail.com: domain of luto@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=luto@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796411432;
	b=n147onqgTayP4Z8Cgxj3CBhwSHBKb0ExkUiJqlDElWvgw2nYn7tNeeJEWhWuo9o6HNvscC
	JH3OVYSnGO2YQOL86YwMNtkoizAn375bzfqR1jPGwovV53/n5B69gOLR+KCDDWFGhknf3B
	N3lzGfhDVkn6p7uoqISGAid/Zk7+pEw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796411432;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bqIdKSPA753AQtcbyd03M7iiz2UHr0xQWLMkw4kBM/M=;
	b=ilDC0iMrIxFn/PTysrWmLidTobfzg0axWJ27OMKNDbwLaQDR3Zws/5htq52h2s76Un+1mj
	KGoUCTPLor7uouN0Zq240bBeMzqJoKITTRLSuKw/m4h3xu3Iqeb0v+rNYFiXcL6Cs1S6s/
	sVA8E7mzNKYSnejDecWbTuC5HcHVdco=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Dc/Qi8yA";
	spf=pass (imf03.hostedemail.com: domain of luto@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=luto@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 68BB2462FF;
	Fri,  4 Dec 2026 19:10:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB8651F00A07;
	Fri,  4 Dec 2026 19:10:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796411431;
	bh=bqIdKSPA753AQtcbyd03M7iiz2UHr0xQWLMkw4kBM/M=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=Dc/Qi8yA5ZL5fWHVl6F13g3u1em46bofxyWQbOvIZYSS7TDqMcETfAeWRVaBiXhq3
	 OPHd/CD2eWNAD3SHxatZD6kd6cqi5LghHZa5Yr3NLxn38c5dA+VudZjVsLdR4pgUdM
	 RTMMxwcsqsCLeM7hfBcGGgp4SvWFFqp8+wlv+fImtJ74zsiUArFQ3gsF7jzYv56BaI
	 ml4QHxj2wCXBfkpFPerDFK2Egfu1QPthYW6062iEcBU9pPbwVkmJ2S1yMl0ipBU9KM
	 9RS4UIV3/7eI5UhTGr9unMhN48++LlSA+DCMJu0wVQec1f2WLas44xqKLkxSabslaL
	 B1IKZV3uFDBFg==
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfauth.phl.internal (Postfix) with ESMTP id AC6E0F4006A;
	Fri,  4 Dec 2026 14:10:28 -0500 (EST)
Received: from phl-imap-02 ([10.202.2.81])
  by phl-compute-01.internal (MEProxy); Fri, 04 Dec 2026 14:10:28 -0500
X-ME-Sender: <xms:JBATa18Oo5YF_nsrvLqXt0YUWCV4aJQma82668Y7Go3mBqbkvyroyw>
    <xme:JBATa0hMeR-Z71uJfsDmXYpfCt90PF6ZQShs8ylDN56n3JjSezAEdkkCBKhkR0omK
    Fr8xC8jKDDIofZHyuKGcGFyl8L47U496S6n-1LM6MZppHALC0E-6QMN>
X-ME-Proxy-Cause: dmFkZTFUIea0ohE1cBrE8rQ1vIz+1OpEx3pWFtijuEE/vM5X7opCAZ4Tvh9NoYI4v++EGl
    5UWLwYeR24Bxh1KtuI147HJZ+xzVLj9LEUCFHSw8dn8bth/7UinxL+sfGGkYn2BOWsJNWK
    UjxFitmVGbFWMLJ3jFHXEUBrmz+jrwUXHVzR/QSajWZYMywOBLSpGOqc8PbGBA9DvfBdH3
    xyQjgWMi0+V98rc9LSQvdOgAbq704HDiCA6/b61l0PkFrcGgVvlIht1qOwSzN6KUlyX2yd
    VfNWkMGX6YT6A1m3uWmPKCQBBYdCzzAUVmwxuqTDAZSuSk2MMMqnGP4oMNmUwc6FPsCHOF
    bRGuQAApdON7fPwOw2tYPMXfmvNYu6peNTXAdgfWJNwV87i7y8bxRxywcx+I7GqHuJodcv
    TPcRE6MX6rWo2byBJSjiDKkKeu6QfT8WK7Uc5FQLPUNkEhTsAZbt8oWURyQ0BxiAUAOrmT
    3cSEVH4fPWykzVRM4aNIxiydsnxjfx35XI58tt8ubvOpQKIIreuyauvw85IF5jv8zDG4PQ
    Vjfk43N3SSxQhCwx4XbezoaGDzJgWU1WjRFb/2zinbjD4EzZsmvV4bEcnBnbIpPccySODR
    2vHMhR6bGcwpuZfRs9B97PI3vDhOLbm3JG89eC0gt2llxVDFLaNWEqvxOEZg
X-ME-Proxy: <xmx:JBATa75i1iFWz3A2xh1VCzUxTSqcmR88y-m82YMc_vo6hG8cfAycTg>
    <xmx:JBATa5_UmPWX55IT-TOtT6Eq-32ycGVN2x8c5WYHxZ9WUszAdKrwIA>
    <xmx:JBATa1Z4TrioWZ5ogcAsV_5H9ENgypih88V62t-BXmhTUfQAniGhGg>
    <xmx:JBATa5OQfN8ShbbF6T0fDYAjf_QnHY3YmEOi0KiOh3sJhiYu-gWwFw>
    <xmx:JBATa8IlG5wNs_ywz1Bewor3Lf2cAt86NZd7Z30ZyFPJ997exi3SR3MP>
Feedback-ID: ieff94742:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 72777700065; Fri,  4 Dec 2026 14:10:28 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AhcdI-Rdw43c
Date: Fri, 04 Dec 2026 11:10:08 -0800
From: "Andy Lutomirski" <luto@kernel.org>
To: "Valentin Schneider" <vschneid@redhat.com>,
 "Linux Kernel Mailing List" <linux-kernel@vger.kernel.org>,
 linux-mm@kvack.org, "the arch/x86 maintainers" <x86@kernel.org>
Cc: "Thomas Gleixner" <tglx@linutronix.de>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Josh Poimboeuf" <jpoimboe@kernel.org>,
 "Paolo Bonzini" <pbonzini@redhat.com>, "Arnd Bergmann" <arnd@arndb.de>,
 "Frederic Weisbecker" <frederic@kernel.org>,
 "Paul E. McKenney" <paulmck@kernel.org>, "Jason Baron" <jbaron@akamai.com>,
 "Steven Rostedt" <rostedt@goodmis.org>, "Ard Biesheuvel" <ardb@kernel.org>,
 "Sami Tolvanen" <samitolvanen@google.com>,
 "David S. Miller" <davem@davemloft.net>,
 "Neeraj Upadhyay" <neeraj.upadhyay@kernel.org>,
 "Joel Fernandes" <joelagnelf@nvidia.com>,
 "Josh Triplett" <josh@joshtriplett.org>, "Boqun Feng" <boqun.feng@gmail.com>,
 "Uladzislau Rezki" <urezki@gmail.com>,
 "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>,
 "Mel Gorman" <mgorman@suse.de>, "Andrew Morton" <akpm@linux-foundation.org>,
 "Masahiro Yamada" <masahiroy@kernel.org>, "Han Shen" <shenhan@google.com>,
 "Rik van Riel" <riel@surriel.com>, "Jann Horn" <jannh@google.com>,
 "Dan Carpenter" <dan.carpenter@linaro.org>,
 "Oleg Nesterov" <oleg@redhat.com>, "Juri Lelli" <juri.lelli@redhat.com>,
 "Clark Williams" <williams@redhat.com>, "Tomas Glozar" <tglozar@redhat.com>,
 "Yair Podemsky" <ypodemsk@redhat.com>,
 "Marcelo Tosatti" <mtosatti@redhat.com>, "Daniel Wagner" <dwagner@suse.de>,
 "Petr Tesarik" <ptesarik@suse.com>,
 "Shrikanth Hegde" <sshegde@linux.ibm.com>,
 "Dan Beimborn" <Dan.Beimborn@qube-rt.com>,
 "Pak Hung Vincent Chiu" <pak-hung.chiu@qube-rt.com>,
 "Linus Torvalds" <torvalds@linuxfoundation.org>
Message-Id: <901aa103-9b95-4de8-beeb-097eaa27bc18@app.fastmail.com>
In-Reply-To: <306681de-7c6b-4a04-bbf8-5a1e2d30cf6f@app.fastmail.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
 <0ec10a62-c496-431c-a6e4-158b2c9a9a6b@app.fastmail.com>
 <xhsmhecc1ntib.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <35f7bf0d-651a-4d90-b0af-b4daa53f1f8a@app.fastmail.com>
 <xhsmh5wxcnetm.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <f41e27af-8db1-4ac9-a4e9-d25c5daa3b33@app.fastmail.com>
 <306681de-7c6b-4a04-bbf8-5a1e2d30cf6f@app.fastmail.com>
Subject: Re: Exact context tracking (Re: [PATCH v10 00/10] x86: Quiesce text_poke()
 IPIs)
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 4B3032000B
X-Rspam-User:
X-Stat-Signature: wzeamueyw14nj59feay7jibxhy1we9iq
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796411432-716876
X-HE-Meta: U2FsdGVkX18JwrSWi1FjgVgZ1f+WNgXLBWnVSTSgo2TKXkioEC4n1vW0keXrmJpfXtceJJXzq78YyYvthvCseipmG8xnh5RdvDQqdW1CevhCBtzieP2H0tPNiKcoSUfwv0w/1UzC6T3OIpGSj4yi7P3rRUhy7pGUliOf98KtDGGLZr4/5K+a0JqgSt08yJKkVQeH1/U7hBPyrYJKw4ZbmJnPb2VqRUEmzF8Q2Wwfg2iw3EXjB+4Ma+HnjepSh0mw+LCTKXiIELVzVjyCVeb+3/D/D04QLkTCw5Xihud8/MY49rGyK/ZlZuRFmQsNz1cPjeetKKgchsyn4Ksd+wOArd10cZnLMKbnBs/+c1NTGlCpNfo/x/nG0zLoYeLAYwOLCYBTtydoz9npbZ+RqdJ1P3LOlDpnoPxjpjAA8PQoViZStJ2dSpHkcgTiP4BXOx1dAOAnIF23M2c52zPfPxBydbUMfx7/d4BHRj8sraVRYp1SRO6/ZZRY+K1y4nWGzqVtYM9Nvp0EPDgt44BE1jEjzSSgCy/g7gzcXZ1hSCox77zmeMvr8spuRzOYrUzVcgMOuSPHQunHoaS7Sz1WY98SLsI6ZU/ILPlatbKF5XfKQEUPjgTGNl7eDMPcfzHPx3N8CqGEVjYRLG+ibd2cRE5sMJ4VRNbLOoaJwNnixhNsd/Jp1oG0WLFF7kUH+biIzI0McngjLzLpuhnx50+PhQg0qPEsbF8IbPXZvjktxPdUTWA4mp+9ey+UR+hqoW0mk3D+/NAdS3zaoT6zCHiQ8LR1Ght+lvY8OctIXeDwgW0opvHt6dBID4qSYobqkudpIRsWEL9UDFETQdwcZk2BgvGzFF/OPTvBSqV9MY3WzuepWd89mp1RJYSd4eSLfXrhx/3cIEe5PJO8Dqv4AHF+irO1AJx1W1L9YfOb3awdLYVekkQTnd3IIgp9HyPujVauknLWoeNrie1qU3arhXoJTkj
 cvAvSHQN
 aSsgmBvPdTw7R7vwwzli4TUqZFyCw8G0UzOqo9P/bRzgxM36BB8M+MpS0lAlLXCeWJLgIPn+jgcTSQsmqYr0Im2vZy2QNVFGzH+G8k/TTR9t9cQa2GBeBhwLs1jCP5WxTlMJELHiUEMKZbM17qE1xcjhSavCcIvgHR4AIqxPIuj+ndGPURw5jbaBfU2hRGB+hQ5NwJtLEtjDDKIjYpl3NkVQWFLk9suFMY4p0O/927U8U/2LPlEEw/5AMZiRG0bIKb0sIN6G4aXW2iXTuiRjdM0gx5WSdzE/iN4KjSu0gtbJB7WRo3fEjRXtCgdkDt6350ol5eLxy0jkhNaoV4N7RCgHAKVRXY+ybQ1AzjGnCaStL3KN1dIHQUVaiZiK0tCM4BlhZMAhKlLf+kFa6kXOQjumcQET8CTzGUkmW+6x9XbG1HxmT0eGlBAR/Lw2qaSd6wj0VWpc6/+iKb4rITZaMWemh07oEg63k12labrCyxRvFqea0DgIkiib+1iKpf7P2XiAc+JZgRYTurfWPX8x4rNHf7m7vJnyPW2VBwwzeclEW9Bg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For the record, lest I confuse someone...

On Thu, Dec 3, 2026, at 9:11 PM, Andy Lutomirski wrote:
>
> So all this discussion of whether it's safe to run, say, the idle code 
> while we may have stale TLB entries is 8 years out of date.  We already 
> do!

I typed this, realized it was obvious nonsense, and I thought I deleted it but did not.

We may run the idle code with stale userspace leaf entries in the TLB, but that doesn't mean it's safe to run with stale *kernel* leaf entries in the TLB.

