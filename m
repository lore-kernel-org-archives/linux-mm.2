Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 083A5606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 21:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hi6Ex9ih
Received: by kanga.kvack.org (Postfix)
	id 1A2BB6B05B2; Fri,  4 Dec 2026 16:30:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 153646B05B3; Fri,  4 Dec 2026 16:30:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 01ADF6B05B4; Fri,  4 Dec 2026 16:30:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CA3F06B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:30:16 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5D40B4053F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:30:16 +0000 (UTC)
X-FDA: 85507594032.07.6A6EC78
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 0FACF100017
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:30:13 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hi6Ex9ih;
	spf=pass (imf14.hostedemail.com: domain of luto@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=luto@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796419814;
	b=H12ROZKNpH3vy/QSEMycQyu6gMPxf2UbIl+eYAF5jtsnSoJB8dZam3YocLFlvv9bKaR381
	z1VyMdreDfI20KQd23k0Wi9Xi4FuCSMvJdiDrrGBhwN4m1olA/144Uj3qgtyJUKH1V7KoN
	FS2o5YAnvef39QvVuSSu+JmoStaNAqE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796419814;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=deJnNmI1JIuRfeRtcee8FWf10FIng/zu7w82+scLOy8=;
	b=XLU84uH/ljjohJa3Rz7Vv2i4cklHR0Mug5imp5yMmyXsHRwtDnt5PekwUlwAszvRvjkoiJ
	XlseqLAr0jZc054zDODXMon9UjYrbjCq3Cm6ySuoCjEgulCLMqP52MmKrlvHs/wl88z/jp
	12v+xBAIQyqUm18ZF8CKf4Xz3a/9w8E=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hi6Ex9ih;
	spf=pass (imf14.hostedemail.com: domain of luto@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=luto@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 05C2D42297;
	Fri,  4 Dec 2026 21:30:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFB371F00936;
	Fri,  4 Dec 2026 21:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796419812;
	bh=deJnNmI1JIuRfeRtcee8FWf10FIng/zu7w82+scLOy8=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=hi6Ex9ihV3zYGdgWBMAiI5iSHsnvS4Chns/7P/nsJy/uE0um9q1og9I89T+wAa7st
	 avpG4GSwIYZQNpb3cZsBi72/UaLYzGSckj6mhH7rruoeHupZ0JPn0KX6I7YwQQEY8V
	 xf47vnMIi30OpmF0790UN/blR3LTxPyPS3T2VaFdbLo9rDxtMig0Nn++S/xaElJTII
	 B9xHibJ+iPP8KvMqT/YYIm5tDYkNSWJqyB2sj+AUogUX5Pljd0jeMQsDwjv5uIw2ps
	 nzujEMS8btI8xMqJX55NvorFpIrakHoROUfjW9JFIqSZtkfxVigHCJ921ofTHFBpWW
	 EM6DryixgUmCQ==
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfauth.phl.internal (Postfix) with ESMTP id E69CAF4006C;
	Fri,  4 Dec 2026 16:30:09 -0500 (EST)
Received: from phl-imap-02 ([10.202.2.81])
  by phl-compute-01.internal (MEProxy); Fri, 04 Dec 2026 16:30:09 -0500
X-ME-Sender: <xms:4TATa6Abhc4vL8j0TMiXCtK8i-q050JPTTyGdc5F1KyHZ_0xn9RztQ>
    <xme:4TATa_VWjZjfm-45FeP8XOqiyE-zsU6d8yYIAy-Q1kK1UAv44FKIJEJ6dRtPDnxPf
    nTrweBDDE0BLHCcwXEGHYGblgBBmqWEluWtsJc8EimDuxjOJT8g1YrT>
X-ME-Proxy-Cause: dmFkZTGp9ztrSqBJftTWb5QybFL5TxjXPiUd3yejfUhI7uxUwDICdskRP2zpEdMoAz20z9
    GDXLochirX+1Axuc0W0dXZYQIMmw9QceyZsjq5L2GXVrygJywnkg0Ry7baHwvdD7eB7CHg
    d1CWg3QNkr587kS43EXVIm8V9i8122bMmILxBDmgExX1Hx+qPnbGtgC7XsilIO8cVnkPGo
    YPnJL7CxyfLoy6zH/CUXdxid/H5fw1+30LKGXy2XBnobOqvmAgVDlSQZxfzhSHB8MDL0XQ
    H6tZon5QU0jzxq2KiD+nqzVD273tdUP6jl1mTocURfNIf/SdFLrGrwYGLs+SK1mu0cKeag
    5sFtjfn2J6YUpHWapUgnf3gg3Pn7CFkEPPJwDo1ruxP3K6Otgen1y5M4mT1zo4ObJNQK7q
    tMmySrcBAVLMkpUINjc0AAguYvViO2AFOGsdjsmK9er+y+VapDrn8p3GNc+Ve9XRYP4fwu
    sB+vq0KWHxGgzTDU/ClAdS/b/MwYQpSefp3oDSDljF/5Gc5Z/Dg6tm5jk2VI5raSBv1sEr
    r1zfX5vRQkKkK8+QPq/dlLH5En6F/20fLQMcZWXv9e/kGueetCsNN3yBzPUA6znq2csEYl
    nHGjOAVkm6KWIPd8SQQez15+q79tsnWHIL4BsiEOX8Rn35pN4Ik4CHM8C+Cw
X-ME-Proxy: <xmx:4TATa29eMXtC1AYZcuzCNq6GJkmZ3Fhd1Pl7gN7G685M4Qd18ZKPAw>
    <xmx:4TATa_wEo0SIHGijEmGL_KuURGxz1eLJnVp8jOsdO7rgcTB_nG-KWQ>
    <xmx:4TATa--d1MIJaSy7XZ6a6gP7bW5M6kgL9zdrL63QET9NDg4VXZw_mg>
    <xmx:4TATa7gIbjf2UQDt9p4muBpOZEKtKK1l_InGM_1_xJAu2bkIBN49Tw>
    <xmx:4TATa4OL-Ncmd10F79VyHf5v1TWCvyjivrIETFi0Gams0WtB8Mw2-DA3>
Feedback-ID: ieff94742:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id B5A70700065; Fri,  4 Dec 2026 16:30:09 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AhcdI-Rdw43c
Date: Fri, 04 Dec 2026 13:29:49 -0800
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
Message-Id: <3df7b49d-5ad0-4ca7-947f-5ac362a96b60@app.fastmail.com>
In-Reply-To: <xhsmhecbwssrx.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
References: <20261127201221.434876-1-vschneid@redhat.com>
 <0ec10a62-c496-431c-a6e4-158b2c9a9a6b@app.fastmail.com>
 <xhsmhecc1ntib.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <35f7bf0d-651a-4d90-b0af-b4daa53f1f8a@app.fastmail.com>
 <xhsmh5wxcnetm.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <f41e27af-8db1-4ac9-a4e9-d25c5daa3b33@app.fastmail.com>
 <306681de-7c6b-4a04-bbf8-5a1e2d30cf6f@app.fastmail.com>
 <xhsmhecbwssrx.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
Subject: Re: Exact context tracking (Re: [PATCH v10 00/10] x86: Quiesce text_poke()
 IPIs)
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 0FACF100017
X-Rspamd-Server: rspam03
X-Stat-Signature: tie1fmh8kspdje5jmwxwzircje76hfpq
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796419813-781260
X-HE-Meta: U2FsdGVkX18T603FlEQdak2sXsMRvd0CiSQ05PZcq/PnBjCVfA0u26k+PK8qmIdMFky1AyBABN06XQ+zsY5BW78dOgxPv1g8K7/IuQW9EteYA5/g2ustO4qCmVl3eHTGbreDF2224yDcJdsfsC+wXjUTnpPrcbILjEhN8fVg2HMJEqig3MrJs+sSAk7KE6mK10FDHdp2ChOemhIkqe8B5IqHV5Ygeqv6pVpV2JaZ/tLZev7PgZQf8UP/+eb6ov+xnQT8rPZKu4VE0AHdnL28lrXmxtBMFLgLediw0tT5bFwvgmwOOcbzzqRzmJWAYHrVWNFk/cmLbXxF348KaYGlz6mxRmDyBfw4Bl8mKHmnYXHbDlPgJbOWi1GukHGJhBJgC4+ZAo4F0JOnKwuZQYRR5+ZlRoNbCIBk9uxvyY/ELW3uHPnqW9sbOGoR+Qw69CNJQAkCVUlA9s/dKlU2zE1eGjOqjmfunFDeP8RnNy4eqIGZybWX2gqPA1gMIBRZX1LD6P50umj9+ARA74xowpDJI0bF5ocDyc29IP552VZ7Tpv3lIk8/7NQSwtUsVy8NCVAyEZGCmmiHWjvfH8N17cZEjptE6Ud2zBPtn3I6Kri/UsnjQRrAbXIino/hDw/XY3y29BemPc4ADcEsi8b6Cxeha7d3+C9125OUUKUgWx1g/KZ8W2ADgBj+0pIigf6U8njZ1vQ6EDVKgkdH4lId19/tmFBCPRuoar1LkQkCuvo6z9PLGyxIIjj+tf5QuwDn1rxJN6mTgMYekXzmNrbl10+xP08H8kzdE7svruyHcN5gmjsd3MkUw0wYm6TyAMh1Cz25nzk1X+zHwv7nYyy2suniXV32gWRu3YyjkJEolyNY3UWhcTN4jV0K9izFLnIoLpGL/kw80mw0OKVVfamd8o+HFnPmeQ2qvaYA7QFEViNjueob2TzGoGkelEEdMIqYnqGC++4cvC5C/d5XhajfER
 B4SdB010
 npy8I2OJKE5/Su555Xvkz8kID0tQQBerzVwGYXmJyGaFrsEqumXTq221s+NfIiPTWIO5WnjNpMyLFOjBCLgfRY9YpxN/y4Tfw+AumloB4j0Uo/rq5O6OvJKWvN6gGnLs2tli583UkI5qzSWbatq3X9/0ktDg72RzBQRKuSM8tlq1XmGNcL5Tx8kBB2D1G6b6zW3nq/q4dno4YsAQZBeTtMgvh920JwUNAxM3wEnA03VAjecYG6IEPf0v6fWmQhXScTN89D4bYoa36hwZtQMi+5Y9rMx5HOhY0Uv14blrucgY72I/l8iwdThPsaLJCsykG4Ld4u48iRqzeVsfMNYoQFx8wXKpZwaTvLOI1bW6WPihb/Qpk313UXFZNY3sEDLKYVG69swyC/pVlOfquv1aK2R4Cbmm8MuPsjUeOWsrEMG1fANT0KOhYqPYvUCK4MN+eKYIfLGPk9VRNerfqbI7MJpqi+9gWyrdovmq1xmjEfKRhHQNrJA6DfZAXNRVGzxK21J8rb4QP8gURZTVxoVHlbTwxX5xz1DFlGvS4ur4zEF3qXxg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026, at 12:19 PM, Valentin Schneider wrote:

>
> Wrt tracking deferred work, playing with the CR3 RMW sequence has made
> me really appreciate having a single, unified & idempotent sequence.
> You don't have to track anything, you don't have to care about nested
> NMIs, you just execute the same thing every time you enter the kernel.

Do make sure you don't miss the speculative fill part: even sticking a
full flush as the first instruction of every single entry may be
insufficient if a kernel page table has been freed in the interim.

--Andy
>
> Yes it's expensive, but if it's limited to NOHZ_FULL CPUs then who cares.
>
> So yeah I'm going back to fiddling with context_tracking, but it'll be a
> bit different than last time.
>
>> --Andy

