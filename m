Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58C8D606A682
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 00:27:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hN4q2iST
Received: by kanga.kvack.org (Postfix)
	id F0E7B6B00EF; Mon,  7 Dec 2026 19:27:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EBFBA6B05B0; Mon,  7 Dec 2026 19:27:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DAE346B05B1; Mon,  7 Dec 2026 19:27:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B85C86B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:27:54 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 438FD1C464B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:27:54 +0000 (UTC)
X-FDA: 85518928068.03.369DCA7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 4E23C140007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:27:52 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hN4q2iST;
	spf=pass (imf26.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796689672;
	b=F/SgEJrMpq7C6B73Iyfmi+a3+p9ZsCO9ylZZX0LRWIbEnHDoAN4/3wL5BcAa5svG5Tb84Q
	PbC6690Lx4NPwPtj7r4PaBxlZti/jrRV5i2sxJkWINxKlnUImPjUmLqnJ6vWWvwkVwN4DY
	2x7BTDMDlPrZuxdbryY4X3SkCttyfl0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796689672;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=52Pz9OCXS5Z+7F7teh26TKgNOiHgnKZQoCepH7aT3v8=;
	b=unJz0r0LJHZW3UcZoDdaip8lV6PoyYOEwJzQDZIaHDba/ZXkCWqrXSbdaNYqvnZUduA4yf
	39bOSOPAwdmddPiyVReedeZkgMuZpQB4CjKxtKnCiobIbElo+poA++i8ZiEC0NKCCb0Fxg
	yHk/yHhHiCIZnCNn4e5ntKmtzthPCbE=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hN4q2iST;
	spf=pass (imf26.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A167A61164;
	Tue,  8 Dec 2026 00:27:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5AB41F00A2D;
	Tue,  8 Dec 2026 00:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796689671;
	bh=52Pz9OCXS5Z+7F7teh26TKgNOiHgnKZQoCepH7aT3v8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hN4q2iSTT1C9JX/3xbzi447lrag3hajAV440s619DJHsfcyR5wpcz0VfSKa03UqwQ
	 zPNcUHyMQemVuGnfxM3vONghsTZtUpHm6/8oAHuffJoce2Bgz9medqXaNKbRIWIXmG
	 FrDSEe6DzeTXwSrqwB4aibZffclwzmNYXi3s454TndQcte/56UrdD5Br6elGplngzU
	 HePqwrvftYKOj98G1VEbQsaaOUWxROfuNbD3GlgHBQX1X59RDv/e8JJJIFe9n1Aasu
	 /oyiw9s7a1w2drZ+B924lA1N6nFvak/8+hnwxXG4rUw4uZ8WDmiNESi92LoBluD/Aw
	 9ZIHVGDxa0zBg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id E998C780069;
	Mon,  7 Dec 2026 19:27:49 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 19:27:49 -0500
X-ME-Sender: <xms:BU8Xa9bWbucQemJDlW0_pe-agAfHcyeE_57D64YJpAeXqCII5mwfsw>
    <xme:BU8Xa_OQDJxy8fypYLOzC4Ki81CWt4dny5KRLUZIesXgE0vV8S7jqq0L5-kqlObiW
    f6lcg2DrtcpKuXj_-SjSIq8SP2AbHGO4oqDgEIxqoEX8PwtSSP3ols>
X-ME-Proxy-Cause: dmFkZTGLPm01HCBN0F6rdd8JvhLn4uxFbYkeoE31SnuNIEUZhhHgL3S0165a9XkWi2aMVk
    8rZXoRi59hzDjBqAbEZtQvitdMe+jEKAwWYVeGNyF/FwDA2TQ3/OAGbbF5v4L6Ta4B/+La
    MwCCH1+mWd2l2SLejnNzRcnuylRBJfdMeWSj8phGtbKhhZzlMDUe8xNlzQ8NB2xWHkxFVj
    PudPZKb/4KMw2PMp4/JJKH3mnMay7LVBK0MUr8E7DuF2KOkykBNtdiTuJeb+8FjfeLyiw4
    emhOw784hD78CngULix2GyDQbpKXpWcz0YLaBxsP4+5SkgTBCTV9vLnkNv9YN6ny/f1olQ
    kcaPh3lAr8NznXd3U70JmauEKDFTLOd6RX550aY+y7OXqTGlr0SiQVKJclrXGRc4Idz5H1
    8dIDhnF39qEirjULMSMY24CDiutIT79nC0XY+Y+r46BCwmWAOVqoZ9X8AOXu2b36G7KXTC
    yJ7HlobErG/guca+DiUFHEwhUcn6CrYr6jkHtti1uO0O968qtKDcxd+9/Ja2mG2mAt5wVg
    pFTjM9meApAD8V4Ydldry8r2vQmtbpZVCpu8CSHcI72jtBnAMRA+U4sL5SGfz9gtkkyIhj
    9RtSbSs+gYtjh2qPGztBcbTX7RjpX0bWVg4SADCh79Z+kGbHl7tI/+SwCvQw
X-ME-Proxy: <xmx:BU8Xa88hNBN1NoFhlKrFklVWw78RxSDZU8KFwXFQ6l1IOcDUzZ42mg>
    <xmx:BU8Xa6CU2Xqe7LTEWnjM2KXUowBV2CnE-AoasIRCYetufiCgTCwIZw>
    <xmx:BU8Xa-H_eerxvTWrGCkZtypGUviNthF68uA5R-TUfUko6VAExl00HQ>
    <xmx:BU8Xa5D7zlCLHvdxDozlxJQdAno1iD9UlcosQVoGR4dzQCG5UJlKsw>
    <xmx:BU8Xa3e9RSb4IVsEwbN7YjjTWo8uMYhhcdFSDhu3Iw78uTrdaZ3LImGo>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 94C91F6008B; Mon,  7 Dec 2026 19:27:49 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
From: Chris Mason <mason@kernel.org>
To: bot+bpf-ci@kernel.org
Cc: brauner@kernel.org,
 oleg@redhat.com,
 ast@kernel.org,
 daniel@iogearbox.net,
 andrii@kernel.org,
 bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 felix.kuehling@amd.com,
 amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org,
 peterz@infradead.org,
 mingo@redhat.com,
 kees@kernel.org,
 tj@kernel.org,
 bsingharora@gmail.com,
 eddyz87@gmail.com,
 memxor@gmail.com,
 yonghong.song@linux.dev,
 martin.lau@linux.dev,
 song@kernel.org,
 jolsa@kernel.org,
 emil@etsalapatis.com,
 ihor.solodrai@linux.dev,
 jason.wessel@windriver.com,
 danielt@kernel.org,
 dianders@chromium.org,
 kgdb-bugreport@lists.sourceforge.net,
 sched-ext@lists.linux.dev,
 linux-mm@kvack.org,
 martin.lau@kernel.org
Subject: Re: [PATCH v3 2/7] fork: make init_task the parent of idle tasks
Date: Tue, 08 Dec 2026 00:24:50 -0000
Message-ID: <1796689489.1.21264.0@kernel.org>
In-Reply-To: <655043a6853fd574bf7e18e565b09a110b5a1e18559023be48305ce7052c9f87@mail.kernel.org>
References: <20261207195925.14861-3-mason@kernel.org>
 <655043a6853fd574bf7e18e565b09a110b5a1e18559023be48305ce7052c9f87@mail.kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 4E23C140007
X-Rspam-User:
X-Stat-Signature: 91ot5jxfy8wtrijkranekynqgtiqpm3k
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796689672-687773
X-HE-Meta: U2FsdGVkX19TllT/1JffxgbH0osaQQkebzpMhWOAQXnxRTRS7a1KG7G0Jwh29LhON8km7T8vuzIR5t2VbjKUzUrQW0qui1x+xGsWc39zmUi2mWiu3jHKzNGTeTeXZhfZ6DnPnnlS3WAC9acJ2PHny38zkqweXNHlE+8bZgKfMf/lPU7VOu+N7EQa3McwBVnKZopNWeQM9SDf1fTT24ZgyLJZGGLz8ksGHQLPD1h4iYc9PhTa4TDhpHrI5OINYikVJ7o7sp9s9wAfSICbq11CxGfCEYT/iR7aW+tCw8ZyjWTfCQKIUJw0FDobBmU68UOd9u/Buw3lvPntMMZjBBYS1aG+0qRvnGDuUtHu96t0KtmB9G2cCglLSA7muZNZ3Qe9E7MCsTWECRs+j203eMRy38sokDulP1SMebhoKGwtoVZ7WvTvLqD2Yry9b0NiUPugWPH+9g4TrstRcmzF4b/3XDD33JIcIen8/TegKKHilbADJYYu1bMyD98yITemObRyCENQG7eJ/XPVH9fj9rwQtdWESvneOSIm8UThLXDvrsyU7bfbWzpoxRiBZqRytgznT/ev121oedbz04pWQu+nZdmdyLIDh8x1OTNzwHlWz5d8R7wtL4itGWlw8I1HY668zB/2jt7ggcJCIibERcNMoLFCv8x6Wyv3SytSlrOn1RYJSigKV/FxTlHVYUCYMOgKBUjwSenIUTo8VyC3q2TgwFkfzVGOa+mfUte43g6di9EJkp1mlZd1rOiIerW/Hu+GcOEDA3UWW0FFoAqh1S55PoOPRRdIzxWh8Hwzkj6TnRfg/cRU8RhkX19J0LOP9V3xTgZVapIpcaRmgfxC4xsG8uCDeKxSS3HTYYRxiE19haCssdR9VmfIlQzpjCr60vCNRLeQ1AA9XPPjKl3BRkVKRIkXUihBSRZqQc5v7XaxYzZXXafIvvIwpv7lxesn6vvjU//IK0ZRy7HXhv38B/M
 +qH1cwaJ
 NOl0RyhuNv2xiO4mHyzUa+vGBGV90K8JZKNxtO9YNVtVBL2CeZArEb/MXVjrj6rxKSu6KAU06TWOaNjpkDNUEEzXbsWdtaNhTPC8AFNLQe4hROFvfsyPYLGLsjjh9jRw1Ta6WKc6htIveIf6Oyi0HqOUsoOYyd6tTrF0ZP5otrnFDbfkZE4hlHo58GWl1Mg5d7g3Q2KN8iI02UxPsgkIyscrk4bT2XnNDjMY+QB8sryuTnedAZ0xRfKi6H4Jx4LQ4aV0yugSsJ913h5vccSSCuE5a0eVN325x5UJPZu8YhLHGtgsN+kcbFGZrNJ7OrHDpxUK9jd24cvHEj7KOet7HhfvxMK14kMQz/GeskDfR+9Z4uglYndPl3aMKLYsmldYTtXpcWpSSBCIBfL6qFQmDFlwXhmAiOa+k/FCH5XZwtjM1HwqAsf9CkPPBnAv9o2SHk39b+Use9udwL0ILuHO/6bIbey+JKEo7Oyjtwhn7fePQ+tXPdqj6f19koLm+8y5Xp7R5gNAOn5Jf41FsNKnMddGmcsr5hUXxkVawQWPEzumPpG9x/Zf4K+z6o/dRz5eFpxeHICBRhmjI8cU1qOrkUV5U9GzIJvL5iDVmGrpmitH2XVGdeDj1643WAJz6n9qxwzPXr4yB3CgFP568SM0aCpsIiWMV7FGVZmd3F/jgP86WM/qYM2I0ZGxV2z+iC9Yil9jd
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026, at 5:29 PM, bot+bpf-ci@kernel.org wrote:
> b637a328bd4f only added dump_cpu_task() and rcu_dump_cpu_stacks() for RCU
> stall reports.  It did not touch fork_idle(), idle task parentage or
> real_parent handling.
>
> The problem described is that fork_idle() lets idle tasks inherit the
> forking thread of PID 1 as real_parent, and that thread is not
> reparented when it exits.  That predates the RCU commit, and readers such
> as sched_show_task() or BPF programs are only the victims.
>
> Should the tag be dropped, or changed to the commit that made idle tasks
> children of the forking thread?

The stale pointer is older than git.  It looks like b637a328bd4f is where the
kernel started to read it: dump_cpu_task() passes idle tasks to
sched_show_task(), and that prints the pid of their parent.

-chris

