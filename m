Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0274E606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQr0HfgI
Received: by kanga.kvack.org (Postfix)
	id 32AC76B05B9; Fri,  4 Dec 2026 22:52:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3026A6B05BB; Fri,  4 Dec 2026 22:52:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 218226B05BE; Fri,  4 Dec 2026 22:52:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id DA8D16B05B9
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:52:10 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3548112028A
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:52:09 +0000 (UTC)
X-FDA: 85508556378.15.A7B184C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 8D23440004
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:52:07 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BQr0HfgI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796442727;
	b=j9pOH7DZeTLr85doOlajnpHPR7pSZ5FnMclGCoh+8gZFZZoEdxngiUC/YwB15QTA2QwgFt
	BSou2NW4ABjwejN4QOS2HP5zB/M+BXcwkEBxuALlWQctpSPUkLmlfiHJLrnYocIiUsq6tS
	5X+QQcAXcfZP/Nsb2+bOLgqy1otYTk0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796442727;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yzKiQ7+ygSX6nilcTeRaq4zhXQxxVwKuBRUw2+znJas=;
	b=GZoK3IOdOjVU11AvO9bhFM2Bk8iec6aDOCgUkHBvXkMH9XUO3TwAWU0cARgnlTpn//R9X0
	xBZykNRdagTrB3FyUx7t9kmUrh11ZMMbIUPycWpSyWtNYk5rKs43+FPDQKnKmK15uWKs5s
	gemG3+vff0vRhPC1pCVrIWjBPDULIhU=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BQr0HfgI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 05CFF601FE;
	Sat,  5 Dec 2026 03:52:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEBD81F0092B;
	Sat,  5 Dec 2026 03:52:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796442726;
	bh=yzKiQ7+ygSX6nilcTeRaq4zhXQxxVwKuBRUw2+znJas=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BQr0HfgI2h0NKTrxreijLx0vK0uvNTYnWeZvIH1EcDx9467HMBSCVwT66nSxwgKRp
	 Q/8Oa2Yq/x3YnN44GwXF/QKcj0R9njczbppsnJxDtZt6HVypST8k3VvQSe+uERZG25
	 h6iQW0XI8r7OHbdKki54rs/l0aORXf5n2T6L+3DkCgZj7EGQEbNLa1EYqh+VgZNIVM
	 PNXbL2UH4syCutlu/N2NGJfXw0eUW+2deVLygW2svTCWPc82X9QDAzr0wdLgmJhrZr
	 gZMyhoBrY9ruE0YbNMYcXtD6m1Bbs53oziiPor6fLf2/bNjnxmdAZCW+YXdIqE1rYO
	 ZFarFdQxRu2vA==
Message-ID: <sashiko-outbox-251012@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v10 21/28] ipc/mqueue: Implement ->set_run()
 fs_context operation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: bpf@vger.kernel.org, linux-mm@kvack.org, linux-security-module@vger.kernel.org, "Aleksa
 Sarai" <aleksa@amutable.com>, "Alexander Mikhalitsyn" <alex@amutable.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Alexei Starovoitov" <ast@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko" <andrii@kernel.org>, "Andy
 Lutomirski" <luto@amacapital.net>, "Arnd Bergmann" <arnd@arndb.de>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Ben Segall" <bsegall@google.com>, "Christian
 Brauner" <brauner@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "David
 Hildenbrand" <david@kernel.org>, "David Howells" <dhowells@redhat.com>, "David
 Woodhouse" <dwmw2@infradead.org>, "Davidlohr Bueso" <dave@stgolabs.net>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Eric Biggers" <ebiggers@kernel.org>, "Georgia
 Garcia" <georgia.garcia@canonical.com>, "Giuseppe Scrivano" <giuseppe@scrivano.org>,
 =?utf-8?b?R8O8bnRoZXIgTm9hY2s=?= <gnoack@google.com>, "Hugh Dickins" <hughd@google.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Ingo Molnar" <mingo@redhat.com>, "James
 Morris" <jmorris@namei.org>, "Jan Kara" <jack@suse.cz>, "Jason Gunthorpe" <jgg@nvidia.com>, "Jeff
 Layton" <jlayton@kernel.org>, "Jiri Olsa" <jolsa@kernel.org>, "John
 Johansen" <john.johansen@canonical.com>, "Jonathan Corbet" <corbet@lwn.net>, "Josef
 Bacik" <josef@toxicpanda.com>, "Juri Lelli" <juri.lelli@redhat.com>, "Kees
 Cook" <kees@kernel.org>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "KP
 Singh" <kpsingh@kernel.org>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Lennart
 Poettering" <lennart@poettering.net>, "Liam R. Howlett" <liam@infradead.org>, "Manfred
 Spraul" <manfred@colorfullife.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Matt
 Bobrowski" <matt@bobrowski.net>, "Mel Gorman" <mgorman@suse.de>, "Michal
 Hocko" <mhocko@suse.com>, =?utf-8?b?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, "Mike
 Rapoport" <rppt@kernel.org>, "Neal Gompa" <neal@gompa.dev>, "Oleg Nesterov" <oleg@redhat.com>, "Paul
 Moore" <paul@paul-moore.com>, "Pavel Tikhomirov" <ptikhomirov@virtuozzo.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Serge Hallyn" <sergeh@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Stephen
 Smalley" <stephen.smalley.work@gmail.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Valentin
 Schneider" <vschneid@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Zygmunt Krynicki" <zygmunt.krynicki@canonical.com>
In-Reply-To: <20261205032633.1702772-22-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
 <20261205032633.1702772-22-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 03:52:03 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 8D23440004
X-Stat-Signature: 77zkwe7x88w1x5xoj18biobb3zipa5hq
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796442727-251207
X-HE-Meta: U2FsdGVkX1/QaSSRLW5+N3btewWofXiZ0yiFg9CY/iewK0jB49Z5h6xyhdnilJDvKBQ9fszI/eJoQZgN5Dthwa6OGLje2xx4aEgGJqbGSvOWW3f7AGE4I+RQmMJryK48cENMwuaVVeUJhSPOiN1NE79ND49qFjKokr7ll/OoBqDjV0JgYyE5qGSNAu8z1myKNdr5A6a4KCxenxDqy+DYIxTc6E/CGI/UdOV5IR9fTv4otu5m0Ib5e5mekd5yuOyMaq31+zJ4byvGUrP7rrh9H4epJfa1MgHC+7nqQF1HiuiFMgpD6kTjIyHdjHC+KSkCrj33KvqcBqOz+BHWUQdo8Kima4ea1zvdYHuMd7R1oSVrt+OP46qAOO+9RYf0Iv2c9DUxdYjgFKk65/bOjJX3XdBXmOgjtKNVSDoX71bA5sqR60EvXZGJocMHIAO18wQP+N5xNNHZExURrlPNzD9b/vT9RkRzFz5K4Zj7SXPSfVOSDe1aRNHgt+U1Kj1bKgrmZ29fIf6zslamHuRzLZ2lviK2dwkdPhLm5BPdJspwn/IHcGcB9FPCw5IP8lRfWE93DpsFxSx/6q+Yc4otKpYtR5Equ7qGr43WaYN5Mz59ngmwmtd1xWMD5gR4evB4G8UyPAzsynMWXY553uAMGWLW7azA1RfBXs0unAMGvV8et78TKOOX7cv+ed922+5DEO1J25D86E9auaQBJqNv/4H56y0SgvDSQvpu86CPBwEGLWMbMSIDRGL7NuP45Gjj20aAxmVidIJvHQ8sBnWoC0YZzMUC2qE2suEUbO9x/XzeuZ9U8k6o+FgZtncUyw1AAfnPaiCLZ839HWV1JwGIZjlGuxRIP9l32UtGuxVL3R4Dsj5klZv5aliHpVWgGP8xjRBhkVWJvhFM3XOShmfklk4VByA56G+rgQhlMy2jyUqDGilvs1CNPpHvN4tN3alUYgFP0vdmcma6kYNkSn1/Jxa
 m/3GzJS/
 1rGW/Or+IlqHk4UzRiLqHamA27ie54qbEI7kvBydZT3NSUFyJ2wPWGsFU0Jo++l0lEy3r4cJ/Rdkboe2i1dKWiB3Gfer2j+kwT1AI5xRgz5mWCzv3+4jsw8qGVW2tIqFLn5vHimYcWwwkQh4XCHoba2XEsjHaaRt3qYiiBHRoL1x4k4i+xw1F0swr1Ztp+gY6+8XZ58m8MTqBUxiLvXU4mIegHnbp8KqvKfUdV/gJZMEOTF5VV9g051uVC0mLnIk4A3vtpkTTGQRs+WEhrxKMRohY5mTQy/dBIY7qsvn1PVS864t8SoA963HMUCYqDJ7jIqdRFIgSfqluMMFtHY1V/JMv0fvyrEvb5eD2fwE84Wkoaqc4eX8C1ebh+gAz8IpmhczXgtJ4TLP3AnygS83yDHMrnPRAuhZEf5HQO4cdZ4Lq3kqe1wP7x0aE/iffHd8VXmKH7pdebzCyBIxVXsB88T8wxqllT8cL1TwZNSHqIDEeFzN3TzbX+X9g2kZg2QOJvIqIDhunMIS+yDUVu+ctkmwcjtPJvOSof4ZKhVa9av43u0C3mI5Zo0FwgHnni+TrzY1BLJsUglYe4y+p5xRGrlrkH2+w+0W4sR1qpLqd0STkPfI1CuqTLuVqgNMDa2DYkcK78tB8kIqh47OzsfVYTHGOIqbaK+ibbCt2HTBazrbpfWYU35BorOYHYnQhBhBxbgrGAj/684dCAiasoAmvdamsM0ZQKfSYlo/plcpJHUtZK39cBiNM+6dl1eT5VjmOg8FrvQ5LVwIznHqV724yusEfwYvT+U+6F2sANzWxc1l7k7h5C5t6L1T+LejNpwPiZ+smWKHKuw+yyYulBEHipqrKqEsCwnKKJzFOSTTVvRN/NQv3EV9TSDDxj+NuYtpDCufuDFw3nxkfZaMPmVHY+VVC/KWZdVglToFA4ZRH00vfa6/tykN1nbeUDr0JNSV3vs3Upg1fjpYEIt8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ipc/mqueue: changelog omits reconfigure change in
  mqueue_init_fs_context()
--

commit ff548e6f31a2bea33cf057d8097e063fe3026897
Author: Jarkko Sakkinen <jarkko@kernel.org>

> ipc/mqueue: Implement ->set_run() fs_context operation
>
> mqueue_init_fs_context() captures current->nsproxy->ipc_ns and resets
> fc->user_ns to ctx->ipc_ns->user_ns, overriding the user namespace
> delegated by FSCONFIG_SET_RUN and leaving the context bound to the
> caller's IPC namespace.
>
> Wire up mqueue_set_run() to switch ctx->ipc_ns to the target
> run's IPC namespace, update fc->user_ns to match, and mark mqueue
> with FS_RUN_MOUNT.
>
> Co-developed-by: David Howells <dhowells@redhat.com>
> Signed-off-by: David Howells <dhowells@redhat.com>
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

[Severity: Low]
Should the commit message also describe the FS_CONTEXT_FOR_RECONFIGURE
change in mqueue_init_fs_context()?

This patch skips setting ctx->ipc_ns and fc->user_ns during
reconfiguration so fc->user_ns keeps the superblock's user namespace
and ctx->ipc_ns stays NULL, which is explained in an inline comment but
not mentioned in the changelog.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205032633.1702=
772-1-jarkko@kernel.org?part=3D21

