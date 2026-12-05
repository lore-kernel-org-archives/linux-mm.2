Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 971E1606A330
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 14:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a/rrfOLz
Received: by kanga.kvack.org (Postfix)
	id B7C516B00EF; Sat,  5 Dec 2026 09:22:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B2DCD6B05B1; Sat,  5 Dec 2026 09:22:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9F6BE6B05B2; Sat,  5 Dec 2026 09:22:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7F42E6B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 09:22:23 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0BA7E805D5
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 14:22:23 +0000 (UTC)
X-FDA: 85510144566.01.190EC4B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 540B3C0018
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 14:22:21 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="a/rrfOLz";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796480541;
	b=pkWAcOnsQxm9a8priJcqM7RzG9BBAVxUDadSk6q9qvOQwoxXhn/UfeM1eLFAliHCTwJJn1
	rqojpiN5dzqgDg9VFFjTCAGBfKLfQMoTDprEoXw7j1wcIwchItT/drUqHKKj/JwL9fhO0v
	ihnAdHqma32b2izUhIR83mE6peHlzqM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796480541;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0kS1uGaQUc0uFaF53//VZGbuEzlozCjISpa6+Wq2MzE=;
	b=GtB7+SIkJDKZ4fsqIGDMcQj9vh2vdlHIL1rksyj8kgcNZtmnW+qUVnGIwN3dAReASpe6TM
	66pmrCWbK4QfQiEMlU6eWg6gsMjJFSaw1TY1bbYWOZM4HIQNp5vObnz1BCIsdhEqlIejJ5
	thmRuJUEe0fbwAl6bsyDLQdZm/PU/Zg=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="a/rrfOLz";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id B36436091C;
	Sat,  5 Dec 2026 14:22:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id CBDFD1F0092B;
	Sat,  5 Dec 2026 14:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796480540;
	bh=0kS1uGaQUc0uFaF53//VZGbuEzlozCjISpa6+Wq2MzE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=a/rrfOLznWo6jR2xdeVyDY6B4XctCHbNHZqXwU2iX0Si/TLpZN5BHQKMlkAsc9z2Q
	 RT96n83OEZkUu//fdMXE2ytj5nAkzp8twme7OHtypQxMIqIgPOpF0NVQ3gGmOLLLen
	 RpA/lVY/sNrVjeLHQS/stWQeCVYBN01Qf2bUTamdK9on9mIxPA+SfFKLz4TzKqWwYD
	 yid31hpzBMC8FkDx9MXhCJZLYjNgJlGMqOhhIUr3uSima1VDmlke4KDIz4DYimv5+H
	 X2MKr/fM+r+pK2kA+oBFWAY5dztEjZComwlnc0G5RDQZzz3SYUF3NZHqf1wZUQKuF+
	 qPwvATIO7VGMg==
Date: Sat, 5 Dec 2026 16:22:16 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: bot+bpf-ci@kernel.org
Cc: fsdevel@vger.kernel.org, bpf@vger.kernel.org,
	containers@lists.linux.dev, linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org, linux-security-module@vger.kernel.org,
	aleksa@amutable.com, alex@amutable.com, viro@zeniv.linux.org.uk,
	ast@kernel.org, akpm@linux-foundation.org, andrii@kernel.org,
	luto@amacapital.net, arnd@arndb.de, baolin.wang@linux.alibaba.com,
	bsegall@google.com, brauner@kernel.org, daniel@iogearbox.net,
	david@kernel.org, dhowells@redhat.com, dwmw2@infradead.org,
	dave@stgolabs.net, dietmar.eggemann@arm.com, eddyz87@gmail.com,
	emil@etsalapatis.com, ebiggers@kernel.org,
	georgia.garcia@canonical.com, giuseppe@scrivano.org,
	gnoack@google.com, hughd@google.com, ihor.solodrai@linux.dev,
	mingo@redhat.com, jmorris@namei.org, jack@suse.cz, jgg@nvidia.com,
	jlayton@kernel.org, jolsa@kernel.org, john.johansen@canonical.com,
	corbet@lwn.net, josef@toxicpand.kvack.org,
	a.com@smtp.subspace.kernel.org, juri.lelli@redhat.com,
	kees@kernel.org, kprateek.nayak@amd.com, kpsingh@kernel.org,
	memxor@gmail.com, lennart@poettering.net, liam@infradead.org,
	manfred@colorfullife.com, martin.lau@linux.dev, matt@bobrowski.net,
	mgorman@suse.de, mhocko@suse.com, mic@digikod.net, rppt@kernel.org,
	neal@gompa.dev, oleg@redhat.com, paul@paul-moore.com,
	ptikhomirov@virtuozzo.com, peterz@infradead.org,
	rdunlap@infradead.org, serge@hallyn.com, sergeh@kernel.org,
	skhan@linuxfoundation.org, song@kernel.org,
	stephen.smalley.work@gmail.com, rostedt@goodmis.org,
	vschneid@redhat.com, vincent.guittot@linaro.org,
	yonghong.song@linux.dev, zygmunt.krynicki@canonical.com,
	martin.lau@kernel.org, mason@kernel.org
Subject: Re: [RFC PATCH v10 01/28] userns: Factor out idmap validation and
 commit helpers
Message-ID: <axQeGBZCTqCOOFQd@kernel.org>
References: <20261205032633.1702772-2-jarkko@kernel.org>
 <365dd57788b38361b492e0624f72521096a60f3bdd5c55e7d375649d6bac7160@mail.kernel.org>
 <axQcDjIibe6iP9Uu@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axQcDjIibe6iP9Uu@kernel.org>
X-Rspamd-Queue-Id: 540B3C0018
X-Stat-Signature: po6cepqr9xozw3affwdhfr8wefd3gzn3
X-Rspam-User:
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796480541-945685
X-HE-Meta: U2FsdGVkX19t1SLuzKNNc+aZ9FYRODU+BBNuEiClJI5NgMTvO6WjBSMx5cWrprrzIeIEsv2BBtTZBFft9qvdIJZF/I+J6YZosned07V/FsWmTJIel4Lva/m2/oU/EdBSnyU8Y98fbVySMkB1+3bxFhZLMW9FdCs7S2vaWqlMfPz1Z9yIhmyN4oAqNROEswXjCq1v3fniEssfA/ywLHWILkdUUYS4GSZpp+GlLnloIfjXCuM1CdbPwQi+m59NWCVIb/CrFGol5EsjVy+zlWdFhGoWvD7dP6RVCNLBxAAZn1/gLv4+zT57a0OGz/SqEmOTvc3ylDIbZjF7ovcLOyihLEHu/UXUwgKDOQf7X6dCUJLIi3RpSHEhOI/AW5UAIzXnpHtjrsjwX/OR3XA4lHWWCTbuoeU+nMH7OM2gBQ9nwcm9wR6Ugn6W7xaCu/KQPyEckW0SYNCjTKH3EwC4VWQnuPoZYWgtHS+/T9MJQfS+Ntir3EJE99PRIbFXxS7YcbkjCVubkxqDNyDuinLt2t9dVXKJwaCdcNtqQlIbAYobRqDx0ZInPRDJAPxAywKIn2B1W1tcH9lVBd0zdqTYgkPs/2hm4B2IxCvuUAYQtMnehwmhOmuSMtc/z32pQP9gAWU0V9wxPw7zNDhiyMXimMpF7cYF6KYwWPZbwmtBJw5A4UcdPveYdUIfbohIWW81ccw+xD5bZel+Krebo/SioQAcQqbd4EuCleiP+J6KjemptxMJxmi0cWMh9vcrNYIt7Y0xxDTQD4Y6cnelrTPdYeEY+hBEx1fusRYtGqucS0VgZFPziM61dKZHC7hA601F84x+PwuIQ7oD2RgONn3qL5piZ2tkva6Ltb96nucYMTml2MWJQKJ+J3hc1QMmfD3HiS+jSMXhO/j2Lp1GbF0Zlwj4lfbmHaT/Cd6RJuexeAPLIIKIJgKkeq3dwxJjkMN6ZMkvNA+YljbUzxQus54RS4q
 84slXaRz
 WAhrbfcowtcSAhky0Izwo2DmUyDTBo0jzO6b8T6j0r0+Xy7v3M1JbV9HBYFTjayqc5OCFSMIrD8Me05askYm/WGSGT1nm4tBjMD/xCovBCKDJtubo1bGeaEXHrz0+GAXOnPFKEbGG0vQsWgyiNa+bZIgSqoZVxjdG2/SQ8dEPKG3fIkNaToGGHM7yLRidkgUdd8wy2I9ApCvKto1Oxb+5z/HPqFVNptdMjDaDPXDPJRDVIO9lRnkRA9nmaeJLpBM37S1xS/2XBUexNHp+gvLKqpO+QZ552Iu29ZljBjC5og4vU7fDpeyv7MvwiMr4r0NeLXdZZYMPQTKzkARX118ITxlgACZ54D9e2MrAiw3qjfvGK18kWa99TlRLkzGcv+QfduIlbumVkvXYAkqSEzZVgzDSgdiOg6ee5acCNj59eperDfTiDHXo4senuyzWWaw7Bk2J46HwJ/HTYCuisCsGQat15L/HX9jE+aLDu8Yfo+OxVugI7trxyHY9wNQUfT/intmCDBIb+FwnNUWAOAP1YUfyVBhEwR1zXXXgdzxHw1/sP3f47QBYw11LEvyesypm/iUPfVCA6AMJd9Q8Fmxp8LUK2Bm62l77wcvF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 04:13:38PM +0200, Jarkko Sakkinen wrote:
> On Sat, Dec 05, 2026 at 04:01:58AM +0000, bot+bpf-ci@kernel.org wrote:
> > > userns: Factor out idmap validation and commit helpers
> > 
> > TL;DR: Commit message only: it claims "no functional change", but the
> > extent-limit check and the map_write() error-path cleanup were rewritten. It
> > asks the author to say so and explain why they are equivalent.
> 
> This, and other commit message issues reported by Sashiko have been
> addressed at
> 
> 	https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git/log/?h=runfd
> 
> Other Sashiko and BPF bot issues have been addressed too, and fixup
> diffs have been sent as responses to the corresponding patches.
> 
> Ucells is a Cells v3 ABI written in C:
> 
> 	https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/ucells.git/about/?h=main
> 
> The gist:
> 
> - Ucells uses seccomp user notification to intercept Cells v3 syscalls
>   and handle them in a userspace supervisor.
> - The supervisor uses runfd to stage each cell’s namespaces,
>   launch its init process, and track its exit.
> - BPF programs enforce per-cell isolation rules at runfd and
>   other kernel security hooks.
> 
> It's much more realistic than the Python daemon I had.
> 
> BPF LSM is still relatively fresh kernel feature that already exist in
> the mainline, and  would really need more use cases so that we can make
> it better.
> 
> I was wondering a while ago how I would practically use BPF LSM. Now it
> found its use case :-) I'm glad it exists; otherwise this would not be
> as conclusive as it is now.

With this, I guess reached singularity, and the rest is recursive
self-improvement.

Br, Jarkko

