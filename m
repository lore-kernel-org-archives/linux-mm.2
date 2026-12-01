Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 11175606A333
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIOGfXSv
Received: by kanga.kvack.org (Postfix)
	id 1B97A6B0615; Tue,  1 Dec 2026 14:29:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 16A266B0661; Tue,  1 Dec 2026 14:29:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 00A5E6B0672; Tue,  1 Dec 2026 14:29:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C3D9F6B0615
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:29:56 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 5BE2F140535
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:29:56 +0000 (UTC)
X-FDA: 85496404392.17.43FC956
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id B6ADDC000E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:29:54 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nIOGfXSv;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796153394;
	b=BrjEb1f7+JVSDPDn9q5VjaeXNBEtZINPF0Xgqp9to1w7WSS2u8WQFkNxrtRTlk0QY7aldg
	5xRuL+aeM2T5uCU8UOSmBA3CQLOsqqKSe5FzoC0/+r10Mw1fzaur3TgDqfdWmw6B1idsRK
	vqhPimJTWLZgqvmiZP5dWNX3fTgKpdQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796153394;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KJrcDNy9lf99MCMp3Vg7r+Q2gCjYwF2jExXylRFNa78=;
	b=dhxNLYAY9jAOzVaEb0tLlf+mfORV/Nh6gr87lkSCCvhhSLE9tKyfJFBdqvxUta1dgykQ3g
	kww27GGtZ7kxsRYMJ12n3DzqmVC2V4SB33AmJSOzgAnA/a12f/b/ETrGbomSSuXf0CYgZq
	N1NuN47E8xBFKDD71LAJlZCOL2w6QVU=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nIOGfXSv;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 4FC6360CC4;
	Tue,  1 Dec 2026 19:29:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 435A31F00893;
	Tue,  1 Dec 2026 19:29:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153393;
	bh=KJrcDNy9lf99MCMp3Vg7r+Q2gCjYwF2jExXylRFNa78=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nIOGfXSvxbAr+KJUQtHdmNpfYtwtzzcwguAq9P0p5A2x5PGrxvokqmRntRRXjat92
	 CKbHtye0kyWJRbtxnl51vwNrrfKXN2/3Iav2JIBHULNrEBXjbddcdXwvLkeL/VlnNb
	 /Xbn/uYDAuDkrcf/Y1lo0q0mXjK/6fJxs3m0HXexpmAtm09AGfipNWeERr5qI9olSh
	 6irfUDORffcFzptgsxAh4WJDqEHZhKUqh4c1mRKh8AntuTgAXRDKf7zATfRjdpyfQY
	 MDYurt2iLLszomJqV9wz0+Okyh9+37r4EjiO72l/srTiHCILbTGpJ8MbPQDolPuMfI
	 ED9TCcojKnR6g==
Date: Tue, 1 Dec 2026 21:29:49 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org, containers@lists.linux.dev,
	linux-api@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ben Segall <bsegall@google.com>,
	Christian Brauner <brauner@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Hildenbrand <david@kernel.org>,
	David Howells <dhowells@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>, James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>, Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>, Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>, Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>, Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>, Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: Re: [RFC PATCH v9 28/29] selftests/nsexec: Add nsexec test suite
Message-ID: <aw8gLX1GWGqcUI7h@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
 <20261201031002.593830-29-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201031002.593830-29-jarkko@kernel.org>
X-Stat-Signature: f83bp4wropgr3cmhok6xfjd7qckosjot
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B6ADDC000E
X-HE-Tag: 1796153394-566613
X-HE-Meta: U2FsdGVkX1/xGl1N/CeonsRa86a7O8v600p++1S3KcLmQQ6k9iatWbPVbNNGFN5JeETH2tdQGGI63KQG6XSsHODoCGAXWHKcw667O9OjRaCKjINBDaJsGCXjwV3+oA0Libf4LEhOsPXH90iul3rL17eNNL40qLUIB9zmgWZlHt1xBMOM7xZZc/Yh28lOBYDRXnoW0W5mKZ8L4+qXL8LhFP0XJW3Yg7RS/lsIc6Ju5GzOMVze9JX9mPZ3JBwjv79fVKWlGqbGNLi97jqYTbfpWAO0J4WehBqkZfjjUBO4bEBXH8hB+5/T+qbPJk6OKDy0Yws63pfwxUwFL4j3J2JQVMezUKYRAdKfrFIexpRveBK8r3Q8RLeo0FdcFKfAACo0tcTpwdKly9jJ/SgPjRO8UDZefec1Ptroo8t6n9+A9Dsunw/KWaYvWQiBTk/9zW7W9D8IPf6TaY4YqLyN39hJmLtWCg9SwrG8kEXl6RN7Cn2KD/R6dXzeWF/rD8vXxVFMRA+cpLZtMySYXw2OeAtExe7ejljv8CT3zZGp9kiM1I2xGpT1HsG99+RAzJfnddFbJgQs8kM7P8KScPcBVYfCxS2DYQC/a0+9LBfGk+g4tH3Dyy0vkLP07/hkINGjnN51PvpntXiaQVbyo4pg+EIDfXHlsDNbgNWQ4KYhx8JnoyBc+jH1oLwQU7Iu2cR77JvbxsAjjio0bftnhRCHat8JrXkgeUIVt8akPRkqUPiYmwG4w4wPRVZ+1Lp26SncrYF9PhlCKohyaa7vmRVCaS+L6oeN/mxtRylFJHp8t31w7HsSsJLuuFpSRcEOqsOK9Hptn2GvtEf0C0QU1NYA8U3oY59vzKhdccQubpAk3eqrytOUUJItZl3mPyWlFLP02FTiF4pwp1uvgbEzWup2yGhOUs4qfalTN+pwMQnErWKpu7zz2rUNoBT6yFvZOMr3KlBHoU9sVdSjvLqRJT1OgYq
 PLy1lKzb
 xQ1qi/e//6Tufj7Gog0Xfp0JUEngvWMZeB/YOg/aS94JWjINlesrbhHv1qLPSPrqGx3Aok3ssRsUpMbSm4EaZhWIi4hGZbdoM44SkoGaZm2DEkaxUYlKi5FxlXp3q3y1fgFJYfgPw8u2piFYOUWNaTz3jHTGXPzZfjMTAdmpD36ohxGKU5XM/MAK/LyNEgY0xOUZa63QQsgl2M7+YzRtUwMu9goLj+1QtKVdkwY2Tx8FRlhwav9GtiFdllNOnKIiQu07Oy0eb1RJefjgf242A5VCHWnYUYuJmvBYyWFpN1nOLpsrtVm8FcfD5jO/aZoouYeaFPl1blWcZoiICqylpXlFSQLavTOtGG2ZL6T291b+ZJmG7VhNXdixj0rP4bwhk0LjiSLq+S9VuHfu/9xJGumoBIAGeoQNcEoiQzWJNc8F39o7VzREynPVHUw/7dp/NoAperq1fvIMAafPRnnKMNXeJicLaADijyBVYuitNrLw3o1ukkia/kvQtkMCUE+AW7xEuH6X0/DlzJKz8r3ockdACRwxbC3MRSZt/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 05:10:00AM +0200, Jarkko Sakkinen wrote:
> Add a model-based stochastic kselftest suite for nsexec_open(),
> NSEXEC_GET_NSFD, NSEXEC_SHARE_NSFD, waitid(P_NSEXEC),
> pidfd_send_signal(), userns_set_idmap(), FSCONFIG_SET_NSEXEC,
> MOVE_MOUNT_T_MNTNS, CLONE_INTO_NSEXEC, and Landlock namespace
> mediation.
> 
> Drive lifecycle, ID-mapping, mount-tree, multi-cell supervisor, and
> Landlock scenarios from a seeded choice stream against a reference uAPI
> oracle. Each case is a pure function of the seed, scenario, and case
> index, and shrinking is bounded by attempt count, so NSEXEC_SEED and
> NSEXEC_CASE replay both a failure and its minimal trace.
> 
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

I'm dropping this if there ever will be a new patch version (no need
for new for the time being, it's as good as it gets for PoC).

What I'm doing now instead is a separate project called ucellsd. It's a
daemon with libucells + seccomp_unotify runner. ucellsd traps directly
Cells kernel uAPI and offloads the syscalls to the daemon.

The daemon provides both stock kernel and nsexec code paths for the
sake of enabling tri-comparative testing.

This way can leave this patch set as it is while at the same time having
tools for testing issues reported for Cells patch set against my
implementation.

The other option is to let this just rot, which would be viable if I had
to take extra length maintaining this but with the new daemon I can
gradually improve with a low effort.

For the sake of full transparency I'll also write down the lore links of
addressed issues and add them to the next version of this patch set;
just in case if there would be a next version.

It's an asymmetric advantage but on fair grounds as it inherits from the
author-chosen complexity and fluidity properties.

Br, Jarkko

