Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01FCE606A332
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 17:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ph/81+Hh
Received: by kanga.kvack.org (Postfix)
	id 1A59B6B063D; Wed,  2 Dec 2026 12:08:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 157086B063F; Wed,  2 Dec 2026 12:08:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 01DA56B0641; Wed,  2 Dec 2026 12:08:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CB1A56B063D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:08:32 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id CD6C8A0418
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:08:30 +0000 (UTC)
X-FDA: 85499676780.29.8705338
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id A72B8100010
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:08:28 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Ph/81+Hh";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of luto@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=luto@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796231308;
	b=PWA2MYrxmvJjFl3pIrc9oyTIljRSjaQ67ePsGJowDYTQASr5oTN0gkOOqfxCa7qnbn0hMk
	BhmoGqdKghszD8y/qlRioNcKJSJHuQF35cu71JeuaTdYA8+Mfrciq6iWkWP0ll6UmRwZ7a
	61uvzwkzgOkuj2SZOSTAcpF2n7clqSo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796231308;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bjXUh/1d9+wOvSdAbzighq0usqxKuzYrm3vMObz36bg=;
	b=bmOxrZfl4dkh63C6/klQHudY/xqPJbbNy3NsYLhoOmDdxiT0nt9niX/AqmLEyDV/iWgMed
	kB1f3QxtTUpk6bspQigudeiBY8eZNIj5p6bWJwxUgvwdmTrRBVzzMDNT4RCirOxQEv0XMl
	KGCAYmcYJ6qF7sV6DGlYYarP1s8i/jQ=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Ph/81+Hh";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of luto@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=luto@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DDA0A409CD;
	Wed,  2 Dec 2026 17:08:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A90481F000C1;
	Wed,  2 Dec 2026 17:08:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796231307;
	bh=bjXUh/1d9+wOvSdAbzighq0usqxKuzYrm3vMObz36bg=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=Ph/81+Hhs3QXwZKUsKRMzvMv5k8XamRVXC3IFFB4qICcPWK4HZqGfSrbSvlaHo8jx
	 p7ka11gDRd4d4uZFmfQ6sxk6VAZ/lzTXghH+iyHHLgp+NZkJK8fOumpdkTzeIaxKmB
	 90jU432+zQ1E4RIGo9a3cxyPxjg8pVR9UtjZcv6NyM6ri487p8Tn8TbJUh3xZHE2FW
	 3X9nD4V9UQdovmQzP5jsBldetMuu4lMJc1Pks/X2lofan8zqEXhf1bGJIPAmYsywIK
	 zD8eIeeuDjnIO+0BveJXbzytKABrVpnVKThx1GvJOIs7eqwmB3T7Ft+k2iBiq858K1
	 Erw9S4kK4mq6A==
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfauth.phl.internal (Postfix) with ESMTP id CAB69F40068;
	Wed,  2 Dec 2026 12:08:25 -0500 (EST)
Received: from phl-imap-02 ([10.202.2.81])
  by phl-compute-01.internal (MEProxy); Wed, 02 Dec 2026 12:08:25 -0500
X-ME-Sender: <xms:iVAQa6amm9NzLCyIx2UZ2jx0cBqD2pKdIoNF1CLDtHbMjfO1uqU9jg>
    <xme:iVAQa4PslWHRArUix74-8uL7IjjVgu27NDnaTPKG8s6FT0wVpn6RBf2oudYzn8Hvr
    EBkOcSxhYlO3yklqV7cwfPt38QeCliEJ8kleoNCnRo9qkP6yz-i6w>
X-ME-Proxy-Cause: dmFkZTFnWeexYtSl2gGQ4p63WzUZ6v3sioE6AVyWLCcadB6lxq4QPjGoD4PS6UoEFWAcvc
    7zf+KetUEw6PopQRa3tOx+ACrIOtczJ2k7eJj/1v5h4D7onTC8l2lJDweXfYmL67mOEubU
    FdSO5d3RMNHr0DgrYNUSLG8nAgc9pCJFMvhViHWyuGd9I7yg/G8utypdn1SuIhEVByHAkP
    h2hIo9oTG3vj3tCbn3qiojvOSBqfKV/FLrWLQYOaQxHHNxJIdUlUUpBYj63PWSJNq8ZWd0
    r0aWU/rtwMYtESLCYe9srwfY+2x3NpnMF89LZbtTfPZpZyLFdy+/KKCMrg4VWq/CXJuYFL
    AR0pU3fzn/lTnsGAG3BelzbjzUjDDA+LKu5d4UPR1KkOC07n5tu3a0ZYEwIAbKapSO/AHI
    sn79umlP+OmNpzGbyjpshELtSj7AlwL0DzcN0lY1QzP1AmmsaY6UJJWvaFSk5aEbQMfpRB
    SVar6y9tFyxWKZOMY+kfDg62sRMkRqnOMpY7GJSjJqzgZBpVjVuZ9V6t1CvOFb+5opi3l9
    e8K1roKqSnJkZ6DH78fLZi8XXsknvHn1SxTjgft2sIQRyJZ3BHHWIl/i/hMmphWeT3gTc9
    FeiwgZxVXsU2pwrBvJ3nU78yBDlTwtYA4foUaZnZ5FsNAOllHjqP0JdpIrOg
X-ME-Proxy: <xmx:iVAQaz87jlj50VJmnRTaqqy9KiVyRK1DFiDVszL5h-pJwXcyi-rl3A>
    <xmx:iVAQa2LWRc3gqW3cbwJOYiw5J-ms6hAXUZOjipCMhuL2ju5BgDzW7A>
    <xmx:iVAQa52K35Gza6Ya2hYimzGe_WE6n3odUtDBb7Y67hSBJSGQDnpcvQ>
    <xmx:iVAQa-sGI1Jb56EC2lvtFGIX-K6cZYWaxViOxVpcv0-NF1CtpoH6jQ>
    <xmx:iVAQa5ijf-Bdgavs8JVwXD-Ash0vWBt5YpTggyGUaGLTpH1-vouxjMFv>
Feedback-ID: ieff94742:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id A0D5F700069; Wed,  2 Dec 2026 12:08:25 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: Ag4FU-lxcIVg
Date: Wed, 02 Dec 2026 09:08:05 -0800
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
 "Pak Hung Vincent Chiu" <pak-hung.chiu@qube-rt.com>
Message-Id: <f41e27af-8db1-4ac9-a4e9-d25c5daa3b33@app.fastmail.com>
In-Reply-To: <xhsmh5wxcnetm.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
References: <20261127201221.434876-1-vschneid@redhat.com>
 <0ec10a62-c496-431c-a6e4-158b2c9a9a6b@app.fastmail.com>
 <xhsmhecc1ntib.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <35f7bf0d-651a-4d90-b0af-b4daa53f1f8a@app.fastmail.com>
 <xhsmh5wxcnetm.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: A72B8100010
X-Stat-Signature: 55636kamgtuymryy9rwobuotozu1epkd
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796231308-921411
X-HE-Meta: U2FsdGVkX1+rDFtCcevHW7sezq5nJIt7GoITgVrgVddRVf+xDzIXLFdPpU1Jn+ojfteBSSUhDNjQERrHhU/6tjG9H7rxSUT2FamSSazhr/hGI8PesmsSlCRH1xns02VB8ApptfoetFn23J5lROx5d4eH2CZsLKc3vCTAWp8athX3Mhp6ZKGHUJfex6dWYCcpaYIzd2oLmJ1mOr4LY9S7HG0BIRmwNZqVv9b3nC5G4qt0747Z03ktCQDO6Os3wj/62RYG0aFdE9fNWjxTgIOBr2IGGZFdN6XjImU5ZdKO8T7X6qppwh985hykFkfnJ7OQl8KmWbBBGOHszSBlPJ8kTuEuMahBwq5WkpC9BbJBjLcm9x/8oNmX9WazPLsmL6u/nakTKNEjP+pElu3DikS+cOU70kP3KH/A+bmkEr0NglgPvui8pH/4CYIJeNJeYOu/YxmQa5V+mKaOY45k0MkzdiT8ujf4ruVuWdlwgSSUyRU7XXB6AZUkcMdoymiHbi/8mR8U09QPi1ELWFMrfzYDk02GCUtXxvk5gnl47b7f0eyRTqs8SyADzA7/+OIBUYADQGYmiawENsERdXRDxhuTi5qtx/nBj6hMhid6wh3lzBOrfJt1ZFmusnxBGEw4CBdjhH0q8YWWr3MJUmON27fc34PgngWAxF26tj2EqXn+PQ0GVenJ2vePYCIQRK3iPQtTCnFir1iaO5qrTu8dL3q88UQdFywLTnJvWlNNUVLVrLKcaoYWqvCQvv7xcduZb7UaJ/A1hYbJF2FWAwl+4UwEXn3uG61+K2vdcTDaU03bwnaKPlhCoq6ETKAFqCzbDFky2+Jk1/MZL9U87FbZxeuo9HLRoiSmcdTzjVBTfkNAoKaTAuAYIMTFTtRCF42H80zphDv/uWStu67WY8pYewPzgCoGBSBxriiz2NP9d72h8ejlXHtzsxblIrmmRDzQZCWESwx7DThBFFdGGy1MH0Q
 zWaKzIUq
 9GWeMR5coLu4x3AwMg8p/b2+r2gwTqml7fdsDJpIsARjEN8pdbvg4WhvcBjULATojiZGyEAAPU0/Q9ymT/CVyN1DXHPNSoL9M8sH9P8TCQkMFD0XKxWBA15xJhbNxo7GvaFLVSp0OOk4GjEB91Af+iPffwDhrPbdhQ3gqeaSOc9BexF8bG8PeaxZnOKWCFjr27DOVYanouJeJb8LyfEDv2R3PBKAu9t9euZ9eHgYF1Skhrigb5asaVrCDwMsd7YHK3mMqSLX1nXqizFdiHwW3hVrj4w7PcEuKjiH7WNpmYpHXkeB5iPHaauuNN7D+YrhEbecl1DDWvA3toUesJDrMJiWsKWbhFkPrfH2XTEAYBchD1M1jGQxl2EG50TiONXySEHISo257osLz8Hk4Aj7wYX5/xbnb1UlxZ/QCHAJ/lKGVUntS45Z4bSSZQeSvItnlZJvorLJDBGQJacWz+O/fZj17mRzZPs5oci2m6gwzJr59UQJX42DOIk4Er00uqWmgQzna4ILdh7pSJ80cRv0ndSkOVJD6lSyFdOOQG3YJxZ0qz8U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On Wed, Dec 2, 2026, at 2:43 AM, Valentin Schneider wrote:
> On 01/12/26 13:31, Andy Lutomirski wrote:
>> On Tue, Dec 1, 2026, at 3:13 AM, Valentin Schneider wrote:
>>
>>>
>>> Although now I would just not store anything and have a single,
>>> always-run-at-entry catchup sequence (like the CR3 RMW).
>>
>> CR3 is slow.  Even SERIALIZE is probably pretty slow.
>>
>
> If we can get this enabled iff NOHZ_FULL is enabled & in use, then making
> kernel entry a few times more expensive is fair game IMO.

If implemented cleanly, my suggestion will boil down to:

u64 work = read_clear_quiescent_bits_unquiesce_rcu();
bool serialized = false;

if (work & TLBFLUSH) {
  serialized = do_deferred_flushes();
}

if ((work & SERIALIZE) && !serialized) {
  serialize();
}

read_clear_quiescent_bits_unquiesce_rcu() is mildly complex, but I claim that it can likely be implemented at the approximate cost of *one* MFENCE and/or CAS.   The entry into quiescent mode should be a single store-release.

I think this entire sequence will be cheap enough that we should seriously consider enabling it unconditionally.  Or *maybe* do it heuristically where we only quiesce in the first place if we think it makes sense, but I think it should at least be compiled into the kernel unconditionally.

If, on the other hand, we don't unify it with RCU, then we're starting to multiply the cost by a factor of at least two, and maybe we want it to stay conditional. Yuck.

FWIW, this code can (I think) be fully shared with the RCU idle EQS code, so long as we can make the same promises about vmap in the idle path as we would in the userspace path.  That should be possible too unless we have truly stupid driver code, and that's where objtool would come in, I think.

--Andy

