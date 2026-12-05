Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10A57606A682
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 20:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJOkTXsc
Received: by kanga.kvack.org (Postfix)
	id 006E16B00EF; Sat,  5 Dec 2026 15:28:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ED3F06B05B1; Sat,  5 Dec 2026 15:28:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D73966B05B2; Sat,  5 Dec 2026 15:28:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 99AE86B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 15:28:26 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1910A80704
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 20:28:26 +0000 (UTC)
X-FDA: 85511067012.05.7EE7BDF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 69D3D140003
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 20:28:24 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fJOkTXsc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796502504;
	b=C76ZKhIuS2LnRVezshdcJvEplHYpRerXLx/+66wQqLHV4cVzeDIrTzapqs1r1fsboM0Wm9
	UdLzbT+xDLfrjKs+JE4+A8/7cdK1rbXEU+vCBhG5fk5V6GNWekS7ED6KXmiURQsAcS4Ufo
	hiOG2A1dRJfIj9voNEcUSqpeLHcwhJY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796502504;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=T/+VNwhKm8oWtOqIdKhMgn9W+TB9VN3yMAr4utICN6g=;
	b=T9tuc3VCpW/Zxhx/TqxDgIJRphHPE/Bihx/ssUJjjvczsQb464TCP/oyc4gEIKlhEMszX/
	MZK1vxDoBz82IeOHT3ctWHUlsPHQl1Ncdy1nCH0f4xovYB5IoBbK6wArx6OMh7TrwBu4Of
	5/JPz1MRc2O/+Y2pfio+T54gKBD6LJ4=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fJOkTXsc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 8B06E60CAD;
	Sat,  5 Dec 2026 20:28:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 85B0D1F0092B;
	Sat,  5 Dec 2026 20:28:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796502503;
	bh=T/+VNwhKm8oWtOqIdKhMgn9W+TB9VN3yMAr4utICN6g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fJOkTXsc7AYMluwbDRLy/ceyCvIWvbSUFOosVaxG2tcBqg0Q+6vJEJj0CYUITTza6
	 ozrAtfYVTb2b/CQhfXzFDw816JsbofXjesKwg0+jKYDwxAZYYcGaFUHSpB3Z+8bc2H
	 EYSb93/0RgYq1Gh6jkw/u30qvRTRFTHVhu7wHSGqfAhHoo84uhHkIFAzjHVQ5t4KnI
	 5OX01F0VXdiZuzMbM4OrgV7eurwYdb0sKRF16KDIvnFXJXkQJCgpombwZiFyVEX2HM
	 ipx39+r0DF6yu2/AUtuxUHNLi1VLSoA/r+lD+NePgxsluq2fM7O0typ8WpcCkf1Ww6
	 Pa6qG0Pw8Ya4Q==
Date: Sat, 5 Dec 2026 22:28:19 +0200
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
Subject: Re: [RFC PATCH v10 00/28] runfd: Staged namespace execution
Message-ID: <axRz48HlUe--NnpX@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
 <axRCTbaneaPNOEBz@kernel.org>
 <axRdou_LGQ0L9RCA@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axRdou_LGQ0L9RCA@kernel.org>
X-Stat-Signature: 57zecazb65rrdq1mrb89uhw7b4so3amh
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 69D3D140003
X-Rspamd-Server: rspam07
X-HE-Tag: 1796502504-579514
X-HE-Meta: U2FsdGVkX1/Md7Ae0vITU/ULZOxzdnhGuUetcxcHZ+Kb1GslpZi6dFRuYoT0U+HYCXN+/DIcN0VdAYMx/dcSGtrKkART0GjXTiUACQUprSqbjR943TT2OzXYlARTLxMrW3UKwix2jCvvdV9UTTwPYJsjvlmV98pVmIeDS+ManNw2pkUdgwzAr+mqYFmaTDvNP2oK57qRxFzx4N7auzcpNa7rHdAGjQoTZLcD4h6RTTdDOucTheMp/cVEqMhIjy6CCuSLO6O5o3DHmrc/J1aK7aU7ZDRUfQX8HQjxF7LGLhm3bf+8++3lNiVvqW11pqLwYO2rjWiobSF/JKRHb1huk82mVyxE/akY/kUU4mdGD4MeuQScr9PXaoHtEkC6EKz01y6Fpc6j7siPTSiHv4oQGD9HVtJrRcQocFIlLPLSrkottA06kHv/56p6cE5LTEuDuL+fx52NJRawi52hALwy6fALN+wtJo4tQytXFMaZPunQ9mcVWusoB1fI83usfbGmLV8LLJpHvP8B66laCB9an7YcnIZXBs347EMyt0V2qbWm5frq9u1Eoytmb3kB+xHl4CV1AZNaLDJjbSlJKgWGDdbFqyw3v2pjPoUXdtoxqWGJ8SldUvLUlUaiV3N4BJY2tk7751r0t9AtcdMMxXTOlicoUHMyh6qEzc+YdQK0bs5IAmiLjzAAEQ67Qfqg5F9IuT3Pu+rN5Y1hRL5DPoJsSCwT8tx2S9itI6Gt46lYXnRc4lU6YndgILnLVRL7cmxxeY552HoFWs5avYLrIzPm58Cfrjx7JUMRMursvh8jcjKJ5QfFE22xWEHsqLg0QdXFZPmupEr/TCOwTFN/NFyv9jVsOyAhK77pcx4GzLyBX8nRcpIOC7aFtUsV4HZvTeOh+fgrY2pcmNHsLdmOQygp1ELSQsZ7Q5fZOSzkXbHHF8YcvED4psQNxSsYAPS5HiYC7pjR9HvNU9aD4hARJQk
 bdZv7xIO
 pouLp6jJ/YumeeW/qjpPkBUrBObI9PwGniuVnfLQtO3W73hkQmAaUpR4XOObulf21C55howxAV3UAXtJ5wnzreGj74ZP3rtm/nnCqksJQFkj7oHgUYD2eJ3V8s370xkg02IZirKkMpS/Z69hlygbNyAWni/RmsAUDLKbFL5nBIeRoB3NHYn8O62vFsiqyn9BddlcRNP+jPVZToMmDXIbtm6ByoK3+yudR+PYl6hJXgWGFfz/42wzT/I2eq8k9j1BO/cEqFZcAvLxW9pZhZrauRuidfTNjrPu8iCI8E0e8OP907T9rrnchj2Ziu3m4h0ciipDkuzRW06MZgXcp1KTfPRibCCCZTmiLWrTwCgOMJPaY34lBkjIrS7cZei2TYAarDy3bqq2znqOqLoSGbKIpZrVN0fsC9obcKhW2s6ao7AdYEnlQBBB743yOffFfpUQPnJ79/b3dv52Sbjn7Xs+pem09QHfXPIFizag63fDvQnKQIc+nXwFRVJCo6vnb42pWkUd7hlkMCNoYvUOM90If63ZtVcqY+McuQfCZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 08:53:26PM +0200, Jarkko Sakkinen wrote:
> On Sat, Dec 05, 2026 at 06:56:49PM +0200, Jarkko Sakkinen wrote:
> > On Sat, Dec 05, 2026 at 05:26:05AM +0200, Jarkko Sakkinen wrote:
> >  > v10:
> > > - Reduced to *SINGLE* new syscall.
> > > - Rename nsexec_open() to runfd() and update the related interface names.
> > > - Replace userns_set_idmap() with the NS_SET_IDMAP ioctl on the user
> > >   namespace descriptor.
> > > - Drop the in-tree nsexec selftests and package the standalone ucells
> > >   runner in the Buildroot runfd image.
> > > - Include the runfd kernel-doc in the userspace API manual and register
> > >   the ioctl range in a separate patch.
> > 
> > LSM pollution is the next potential target of redundancy now that
> > syscall pollution has been fully addressed.
> > 
> > At least these are low-hanging fruit:
> > 
> > 1. security_runfd_free() is redundant against namespace_free().
> > 2. security_runfd_share() should be replaced a shared hook with
> >    Landlock, which already contains an equal hook.
> > 
> > I'll address this and then I don't know i.e., need to see first 
> > how LSM surface appears after these updates.
> > 
> > My goal is to squeeze this patch set around 2000 LOC but not
> > sure if that is possible :-) A realistic bet would be something
> > like 2300 LOC of added complexity but let's see how this goes.
> 
> After:
> 
> 	85 files changed, 2446 insertions(+), 267 deletions(-)
> 
> That's ~100 insertions of complexity reduction.
> 
> I'll look the remaining LSM surface and try to see if they can be
> tackled; or do they stick. Less is definitely more here.

This is the refined set of hooks and I think all have a place in the
life-cycle:

- runfd_alloc(): authorize creating a run.
- runfd_clone(): authorize spawning into a specific run.
- namespace_use():
  - RUNFD_SHARE_NSFD: check whether the caller may add the namespace to
    the run.
  - clone3(CLONE_INTO_RUN): check whether the caller may enter each
    destination namespace it isn’t already in.

Only by a pure guess, I'd expect security vulnerabilities appearing if
namesace_use() is not invoked both at the time of namespace addition and
entrance.

It's a clean LSM surface as far as I'm concerned.

Br, Jarkko

