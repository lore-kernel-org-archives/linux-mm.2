Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D68D5606A321
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 05:06:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgbTuLmF
Received: by kanga.kvack.org (Postfix)
	id DBCD56B00EF; Sun,  6 Dec 2026 00:06:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D6DD76B05B1; Sun,  6 Dec 2026 00:06:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C354C6B05B2; Sun,  6 Dec 2026 00:06:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8EC2E6B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 00:06:47 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id E80BB407A8
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:06:46 +0000 (UTC)
X-FDA: 85512373212.12.E34A6D6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 39E8640007
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:06:45 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QgbTuLmF;
	spf=pass (imf17.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796533605;
	b=6fV33kzhLLX8EsnPET5Erwqb/MUsEMRT4O0b29hrZE1XtUOmX1U4TxAgNlu6w/eLjRRLF+
	DvfpiXcf2liB+BXKFkk2IPL3fHwqa864ViQJdK//vshqJyUYsCMTYKMDFlOnJUZqLmXYN1
	orXDw+K8aTTswMt/NkAE+MSANHvszFI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796533605;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3w+D08Nl0BzxoIEkdoy+Cu+fPDQRF9MYg11bEKcIby4=;
	b=f0cBiYqM0TwRSdvR3UrnEILGEaZzk0zbwbNIQPm1H94ac7n7e3hTaTAvf6kVKzYVzhWzPb
	YFAUKjFHFZ7lJS3F2PYwoSEfsbCBuIo2ajXgIkDMNIBOOg75IYYx7oBUn374U5Hkm/tW/I
	Vk5Fajg7ZaQt9FTdAHR/zcvist+PvDU=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QgbTuLmF;
	spf=pass (imf17.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 446AA448D0;
	Sun,  6 Dec 2026 05:06:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6AD2A1F0092B;
	Sun,  6 Dec 2026 05:06:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796533604;
	bh=3w+D08Nl0BzxoIEkdoy+Cu+fPDQRF9MYg11bEKcIby4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QgbTuLmFwsUOlxg3Vy9coRuDFxLzJl9QZ3gHjILJeo6c1R/lt7LL0n1txh2hXN/Ri
	 bMMq2ME+ua7LoXIjL4mYPiF3ojE9zeb3Q704imevfMOX95nzENVcSsmhkASlBMfIwM
	 KTze4YP3m9D8x09MG5nF0BZbxpta+SdCYSdOQhsPnxY40cfDXwR3/OHKnlvV66yD3R
	 pf97HbADgsQksMN62G6Qnrd6tIVvVGeeoH9rozpk9/Ytzfw+9wdOdA4KO9RgFQQpNJ
	 He0klwe06wdVSxH5XMsS+XAV/faPcNffzJdU15ypOqbPI30qYz50PG25pbdjT4j91i
	 jJLiKslm6TYrg==
Date: Sun, 6 Dec 2026 07:06:40 +0200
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
Subject: Re: [RFC PATCH v10 27/28] docs: Include runfd kernel-doc in the
 userspace API manual
Message-ID: <axTtYKYBL50Ppboc@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
 <20261205032633.1702772-28-jarkko@kernel.org>
 <axTqOcDc2MuGtrGa@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axTqOcDc2MuGtrGa@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 39E8640007
X-Rspamd-Server: rspam03
X-Stat-Signature: n9nbij1cm44pb6x1ihr3iuij1u8sre41
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796533605-963890
X-HE-Meta: U2FsdGVkX1+AB8BWmN2NU/FmIpFpb92OkhyBEvTNUb9CdiebVJJtPJKOcdOz1FaYvB2D//frtee8h9PqTHwdmOEibTTcV7c7AFI0+7t9tvikqynjOrqTv7L+m3z70gwDGBvguexR4/E53MUgdsiU+39b8ZiY49RPK5CtSJBB1lmB9H4reUC++6U7pJO3uk997dL794ai9F33kc31AKTSnE/8x467u9N5nnsapTy6qm0/ChfNAJNRUqQlGSyBXd5Yrlhe6F8VpIOa9EDnAYCNtdAktxu1oDV64RPBsXRuPQd35fG3rKu9jMGaIIwcFWOqjU21buJ7FFDvTzheI02cpnfv2NN1I0QbhCiDfztDuYAp0n4TgzEkyc2fIslFXm6NmQkiB1rxCL6moKVushOmjENrGQArjaE5QSsLg4XDz5HLrhZfvyw0MetVD/BT3KbMmp4pBYYGjkCeHOx/itKYeuZTSERBtqKZ9P3KLZl6SOUpuLH/mYUY0bWsPEVctt4DeBcXtsgD/Sl2qO+BJ/cleSbdBjwsYS48xh0HmcUw+YsR1HrU5yakacCAvwniIyJznOSOP0Vji2LgFvroNoPvGqcepOATKHm8Lq+Vbqwn0x5/iShPW8OgQNZnvVLnPxb5Tm0LYGXfc8sR70jJ7OlxMJukfinLOvTZNlO+14Rrd2++GETiADi8zzW6t7jF6+riKmXhDQNGAGv7uUayHI6ouXdj3QXxew5GXSQavHAZK+mqIq3OqsqX9+GN6UIlT1qgpM7WZtzyWfvkgewKAMls5btqDzIOWA1X6rktAcSTemr29E1rxwg2RJPfP2t1mHkRSXrUd6e4hlY17q9QJSFykIottv0ADMPDqX7mntmjMfF3CJRMP1VAk+bCEp21O5ADnuQ2+upA0fhNwp0O7z/RRQrVA3KqbfCKTSqApzzV2PFNoCE71FBkf0LVPTvB4DKHPUbYtM8z88K5IaM2vCn
 RJ0hyNOj
 0Kjz/OT/ZMM8KllvrO1djsN1geAq9so3UVlpCiKQygLOMgmd+BbJrE8/J24AEnS9iBoW9axiZtpm9t64C5Pss2RZ/UgW8WgtfkNmDZcHnc9LSQi4KItYOXNyYgrKJ04+iSz5nALBQOeFFTjTeNfKgZKLG2vuv1dqwU1EcXlu/FjLHFiVI74CjWmzeNhV/mjmVd3Cyf7OUTj4rizrgenoIfHB4MWV5PNZG9HGo76KaOafiDnj1dz3abo8VtGFfTqrXI9+hR+qq1r1ApUJgxVXH5qEhy5eKaBq77RDSeTgtiTke2GLPB94fYo8BzY3DRuZ1Sz1kPpG8PppJXeCFOvKZwdka01PE5VnBZb53d4cohqe2rzoSraOxeuzPVGLCq+TQ09KmBPwEPmUTWO7dOSnKRqoaOf8r/NJlB7UoNpiPW8pc971RCKFqowHCOHEx5OYNH5uRM7vwSNsp6+hwKISbbTRE51EN6u7OzoLsx+fdqIT9QPiKffAyuoSZ93ar3J7/AaqIWPAYijJwMuAeFC9+H7J4Q2lVmDIlu15G
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 06:53:17AM +0200, Jarkko Sakkinen wrote:
> On Sat, Dec 05, 2026 at 05:26:32AM +0200, Jarkko Sakkinen wrote:
> > Add a page that pulls in existing kernel-doc and link it from the
> > userspace API index.
> > 
> > Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> 
> Documentation has been extensively refined:
> 
> https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git/plain/Documentation/userspace-api/runfd.rst?h=runfd
> 
> It contains a lot of datasheet type of tabular information and lists for
> checking up things, and is actually a useful guide now to navigate all
> of this.
> 
> The kdoc inclusions from other subsystems than runfd have been removed
> as a result. Also associated kdocs have been rewritten in the style
> and conventions of the respective subsystems.
> 
> The supplemental documentation I added fully supplements it (and more),
> and kdoc-inclusions are only used for runfd API.
> 
> I made these changes because documentation was not in par with the
> implementation anymore, and any interleaving between subsystem
> changes should be wiped away as spotted.
> 
> The documentation contains detailed information of all phases of the
> container life-cycle and various constraints affecting them.
> There's also code examples.

I chose datasheet/spec style format because it is a checkup list for the
patch set. Something is probably wrong if there is a mismatch between
the written assumptions and implementation, and this parity must be
reached and retained.

Anything written to rst applies only to the version at the Git branch,
at most (as I need to actually check that), and future versions of the
patch set (as a precondition).

Br, Jarkko

