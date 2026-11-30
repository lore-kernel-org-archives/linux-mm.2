Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2531C606A325
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 03:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yz5QPkDw
Received: by kanga.kvack.org (Postfix)
	id A76B76B05B4; Sun, 29 Nov 2026 22:22:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A27F86B05B5; Sun, 29 Nov 2026 22:22:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8C97E6B05B6; Sun, 29 Nov 2026 22:22:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D7C606B05B4
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 22:22:41 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3F4E4A865E
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 03:22:40 +0000 (UTC)
X-FDA: 85490338080.25.859C613
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	by imf26.hostedemail.com (Postfix) with ESMTP id 6248B140003
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 03:22:38 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Yz5QPkDw;
	spf=pass (imf26.hostedemail.com: domain of safinaskar@gmail.com designates 209.85.128.54 as permitted sender) smtp.mailfrom=safinaskar@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796008958;
	b=1BCBfol3keauDsLsnUbN+6+NKzaT2AVph08J7EcoNE4aHEeXAAL1m8JRpDPheSj6f/3zMr
	EVw+WJk5V//CAiOBTeZeiyRbbD+X2W6CdAnDOYc5UbktLm18zK3JnbAMFyibkDuyXTMXDC
	e/+y9KISkZauCqcKfODhT+uCpD23+Z8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796008958;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=T0Uw5W+/AUzsrAmfEWBpLxIBGUpj+OGtVEd7PFCON5o=;
	b=kPruMqVM3BgLDn/IA4WkkCRzXADIoJ5KBzQIgctWhrrDeMq1i0XP3aLiJQhQn6C3Xj68ti
	nXXYEgGSicTfyInn9jJZuxwKEBL2oCdA82GOZmkL04wtqzgCdn33waAziwqawWEmA5+Oxa
	VI2HG4Hng9zSOA0bjJKVWlQcrN55gd8=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Yz5QPkDw;
	spf=pass (imf26.hostedemail.com: domain of safinaskar@gmail.com designates 209.85.128.54 as permitted sender) smtp.mailfrom=safinaskar@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so82583525e9.1
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796008957; x=1796613757; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T0Uw5W+/AUzsrAmfEWBpLxIBGUpj+OGtVEd7PFCON5o=;
        b=Yz5QPkDwXtMH7rw4/h7KD7kDPdUwjQMUtWVB7aMFrEWVdQ9D29L5w9SkCTMxSd+UuX
         PwxQVEcEX7SZObY9ntHF0E5srkv9m0kV+krdqyZh++rVwnyqbMIPzsAiYSSZbGQuL7Bl
         LaMD3iY3GXK7LvdXrkgeV7Q3sNN+7WVFeaSu51AEbnyqdquHSCgGSRhK+0xnEhGywcZQ
         C8fdLfOtifqL7Wel7ZvueW+WV85DLf0NgtX5iu6RRZn36YMwRJ+GGYgOJU1pHG32zfTh
         r/OpgvOm3Popz1AFMl0l7/wP4bfw/pW0/w3JCWhUjX9/+XUJJJwfnZMUmG8q9klCY0a9
         taJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796008957; x=1796613757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T0Uw5W+/AUzsrAmfEWBpLxIBGUpj+OGtVEd7PFCON5o=;
        b=Z6eLCVBTnsAZeXdG5h9PDa1dWd4R52yqmFoyUyDbjs6wxDPIKJr/fLLuJYc7hiRdyi
         tYxosqziZ4zaoVYOfzbUeh+vwJME45pEfqnSx9qpsfHfPWkDyncaP4ix1RS5QUUx63gt
         zgcqmLuAdXt0chP3hQ2BiRzzF97PsiokSH6TiXdEwxnHNcJmufS0fr1lwtX0+EXP6nY/
         QNrFTaprRc8mr38iGnCvvDWs86tgWfR1Rv9NeAAi0CcVJJVs0EKoxnrZerQm+HT3hqxj
         kyk3sKIgQ+x9nZSYKwz6SNDjSG4B86S8XkZPl75qNK1a8vuR4jfQ/pvXStF4ptcz4Gpt
         10Kg==
X-Forwarded-Encrypted: i=1; AL+hErG5CQZNTrA8YwRzy6Qz5ltUMhtBZB8/DwOiOYS3MqSHHVlnKV0H163xOLOx1rrdqvyG1DAprBlCbA==@kvack.org
X-Gm-Message-State: APuU4Z9uQI9GHQ4dXuN3etiAQX1PvnqdV3N8FmSz/KbnMKikpG+kG8wT
	w3tsoKIfJrPVu396DKBTAAmkhEQoQ2XPtK/DURtuJX+SReL7NDq+7Nza
X-Gm-Gg: AZFdTZccvhfK/tfYusfkXrZiy5ytwIYMUHs1QV0EFZ/VWoJ1oHHmRHIesyKEgwgm6A7
	m9dBTdwJm+VUUheCXpc1gyMCkJmnvlVd9A6CV6/FqO8wXfTWQYjQr2Rsiha9lMYF7wXG8l7cctQ
	oDPlwiiC7eKWY+uxM4NCmlIzlb4IUb5r9Q6tf20EVuU20qzV1x0W1Krbvycb1OHLfLPqqc1mn5w
	CTNjyPdNq1T90UmPlGsV7w8bMBH7CPyBRKWu8FQyUQHDUKJBO00mbzm6e0twa5DGb2s0IH8HQld
	OegRfn4irEM0BZZfv4aqF9slTVXBSajTGjzOvlwsVT/TilCS4KPjS/5c8oc1qdcydkUF32Dtmp6
	puwZ/FNkb1LysH3wgUmKZMUqX3TguPVYuzFx01jw4vOH2weaitE7wKG7ZODaaCghn+n1jsw6wdr
	kWy8AwC5Qf4i5n40YomLSXpYEPSvhlvDb7IDNGptsucNOQ3y3wzPtgFLGXQij9KAS+Si8s7blO/
	Rj7CCsg7nrO92KoTG3mw+j3YsUScPukEpJXcqx5TwT5QmFWnyJ8TDUiX5CzepStUvX084P4BP9T
	CeqQwmyL+yKhY1f0OCO/BL+Ubg==
X-Received: by 2002:a05:600c:4f10:b0:4a1:88de:9e8b with SMTP id 5b1f17b1804b1-4bb88807909mr712482085e9.5.1796008956584;
        Sun, 29 Nov 2026 19:22:36 -0800 (PST)
Received: from localhost ([212.73.77.104])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bb884911e3sm1102537545e9.6.2026.11.29.19.22.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 19:22:36 -0800 (PST)
From: Askar Safin <safinaskar@gmail.com>
To: jarkko@kernel.org
Cc: aleksa@amutable.com,
	alex@amutable.com,
	alexei.starovoitov@gmail.com,
	arnd@arndb.de,
	bpf@vger.kernel.org,
	brauner@kernel.org,
	containers@lists.linux.dev,
	corbet@lwn.net,
	dhowells@redhat.com,
	ebiggers@kernel.org,
	giuseppe@scrivano.org,
	hughd@google.com,
	jack@suse.cz,
	jlayton@kernel.org,
	josef@toxicpanda.com,
	kees@kernel.org,
	kpsingh@kernel.org,
	lennart@poettering.net,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	luto@amacapital.net,
	neal@gompa.dev,
	oleg@redhat.com,
	paul@paul-moore.com,
	ptikhomirov@virtuozzo.com,
	safinaskar@gmail.com,
	sergeh@kernel.org,
	skhan@linuxfoundation.org,
	viro@zeniv.linux.org.uk,
	zygmunt.krynicki@canonical.com
Subject: Re: [RFC PATCH v7 00/26] userland: Userland containers
Date: Mon, 30 Nov 2026 06:22:22 +0300
Message-ID: <20261130032222.3688140-1-safinaskar@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <awqkft-e6Tbj7dbJ@kernel.org>
References: <awqkft-e6Tbj7dbJ@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 6248B140003
X-Stat-Signature: sbqajszoh4muorwdeuehgw7cqk78k979
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796008958-155267
X-HE-Meta: U2FsdGVkX19aNG50QDN9o00qhZV9Py1DtRE89AGTbhSn/KcQ/T8GEbB8dgxFaG6opoVahMA6jIH5Vq2WUvc9BgQxWS6qBrqiaxOCFrMWcyxrCIunBEQSpPjLcGGzOVEQW3gy4cH53cOLfukA7fP9T2Bxn9bwZal/vWk+LeTqT1GiQi5PS9odHyQu4p/AZypAdLtNuwGLIsGs4z3mGyC/XWNpg1EKzx2vW17V7AvPAcZhK4KHzicrlcruqL1tgB57qBr/6kGXFuv4bfNsI3AglGNLSsEj7W79AlUhxQTp1gChPPao+O7M+4L6Z78ea4j4r8shv7fHudNI72xZRo/rZQg/JzZ+w2OdzPe8/4zHVaasjzbx7u8luozPZieVvRrsw5v2zpQBVyG9etyDX+n17c5zxZhBJ41lrFy9wIeYsD6Y5+LTtsa1Qk6D2Podtei5Nevzrcml9gEvSZpZC11GX3hR6TMtzsrktPPZBiDWgrxCzLapfsrj1KR2okZXfGj+nMrWa0SN1f3h8nmfAknNlPqTxHL1ONosQV8SfH5jHd0URUbkSpHrmPhhrIKbGQmXnR+uqMHneTXAVgtIGoy5l5z5jUkK6IYrAlnI07mlHIuxSKmbjDt9MUtIuG08FVpBTx1BbwWWL8ixDVGmhF4yEhaCCIU0Lrj/UVwQ+ItC7zNu6pxutC4Voa6eIl4yZUo+SPTOPXOj/YGlPfPMZTkehHiD+PzsTdD6bRg8MDIwXfx/4HFOK5x3q1c1GCvbph/MBrZVJAUHgEWTjhQpKnkcK/et2hE56rHcMlxejCHJTo074x0P9iwl/eI7U6hXyq3KHoxY13V5mK/hVsYuJ+7WCPZUUqxTa9FTQVDGmyKvHENhPZZVi9J7CfA3Ynhmwna3skxSU5HFDWW3f9hPVmLNPlMaIAo4bvvJeeMOz2khv4bFvNyrCn/wYNm7mgmi3/MxBPVa6kd3W6AX6HtN/RF
 2gBCX5lu
 exsx3TbsJCU2GjSCBirNBulfauPxpOy5zzFdahJ3sGirGJiwM9LHBvEd/YP7buzgLIXojgJR+VMrxFGmOum28icRUqpgXz1HN1U7D42rYMuuU+k56fXyo/3IY54Vc5oB/V1SSzD8Fw5+u1Sgcdj18uSM6CXekWK92bSnyUx0oUXqFeKbRiEr0YA0f7Mzrt9RWOjA/6v/YJSnOEkEs2zd+sPVkk44HfQ8F38uhYhhu5z03fo8++TXzD33oWcg2jM1Jn8QDrYOSqw1OftVhAveOGQuWf2lcX/UQ6CxyYK2NY8gfF/iKRF8zyiDKVyp7oKAmMnzRDv2KfN/TZJr/dIKIBMMSDj5Zl6w7sHStWOHKC4h6SNB9+qUCmHGwqvpV/o4qeUSoBrByKbJSVzgANHgtXlQi7mBex2DGV7TfnPoYDwKLa5QEDLDA4inIW1bFzUALkDYM6pFUzbx/34W1Vuzt0EDHnUFL7CwX0dknqttny8glr4ASTRxWEP6ZTGSGxdnvF/0SoJzTRA3BnHQ8fS9Ss5kG0xPK4BmNGPkgdX/KHmhJjfeJGbfvz3nMpQ/vbvFbulSWdvoiNmwWXSTx+UnHGurK0rvvq4hul2+ujwVIKPwQvKG5M5SoTe0qy9/97Lz5TFerz7DUYiOaKe6+QdoYE4RfL+j1TOec2CS1RuOhUyo22OCWTHYswG9NmlQZ2ovzIcAFR+rm1Q3DU2Rx+u4PcTD0HYXCf9t3Hf0SNg4XNHjNSWXRgh4Q8urPWTHH9dlcrI+5Qf8xB/fF/IQVBbTl9iMQTiUpgHzHWcxidXOI7eJGZZdaytvZeQG2rr0uy8HLWjj2KRQpZRwP95hHkIcf/EnqTC60c5DEIZKkbQxBvu3rlQ628UJS68mEvHytB/3sz7XxaecuLr9nDZLrmM8SvxCGhQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Jarkko Sakkinen <jarkko@kernel.org>:
> We all have things that I like but let's talk about facts instead.

Let me clarify: I don't mean that we necessary need to have
embyotic state. I meant that we should not have time window, when
we execute code of container manager and in the same time we are
already inside container. This can be achieved by different ways, such
as embryotic state or (somehow) by atomic fork+exec.

Every time I say I like embryotic state I really mean that I want
any kind of mechanism, which prevents that window.

When I first learned about fork+exec in UNIX, I thought that this is
very ugly design. Later I learned that this is needed to adjust
state before exec, for example, opening and closing descriptors, etc.

So I started to believe that fork+exec is clever design.

But then I have read "A fork() in the road"
( https://www.microsoft.com/en-us/research/wp-content/uploads/2019/04/fork-hotos19.pdf )
(disclaimer: this article comes from Microsoft)
and I changed my opinion.

Now I again believe that fork+exec is bad design. This is UNIX legacy.

Proper design should be what authors of this article proposing. Here is
text from that article:

> While a spawnlike API is preferred for most instances of starting a new
> program, for full generality it requires a flag, parameter, or
> helper function controlling every possible aspect of process
> state. It is infeasible for a single OS API to give complete
> control over the initial state of a new process. In Unix today,
> the only fallback for advanced use-cases remains code executed after fork, but clean-slate designs [e.g., 40, 43] have
> demonstrated an alternative model where system calls that
> modify per-process state are not constrained to merely the
> current process, but rather can manipulate any process to
> which the caller has access. This yields the flexibility and
> orthogonality of the fork/exec model, without most of its
> drawbacks: a new process starts as an empty address space,
> and an advanced user may manipulate it in a piecemeal fashion, populating its address-space and kernel context prior to
> execution, without needing to clone the parent nor run code
> in the context of the child. ExOS [43] implemented fork in
> user-mode atop such a primitive. Retrofitting cross-process
> APIs into Unix seems at first glance challenging, but may
> also be productive for future research.

I totally agree with this. And this is exactly what Bacik proposes.

Note: I don't mean that I agree with Bacik's design fully.
I just want to point out that I agree with his embryo design.
I also have a lot of objections to his patchset, you can see my answers to
his patchset.

Bacik wrote in cover letter (about existing containers):
> and a task can be half way between two sets of
> namespaces at any given moment, which is where a depressing number of
> our bugs come from.

He meant here set of namespaces of container manager and set of namespaces
of container itself.

And I agree. We should not have that half-state. And this is why
we should have embryotic state.

There already were a lot of attempts to finally fix fork+exec. Namely:
- https://lwn.net/Articles/908268/ (Introducing io_uring_spawn)
- https://lore.kernel.org/all/20241209234316.4132786-1-krisman@suse.de/
- https://lore.kernel.org/all/20260528095235.2491226-1-me@linux.beauty/
- https://lore.kernel.org/all/cover.1784204592.git.me@linux.beauty/

> CVE-2019-5736 was also not a sibling process racing the pre-execve
> window: it happened inside execve() itself via binfmt_script resolving
> container-controlled #!/proc/self/exe.

Okay, my mistake here.

> CLONE_INTO_USERLAND rejects CLONE_VM, CLONE_FILES, CLONE_FS, and
> CLONE_SIGHAND, keeps exec_state->user_ns in the caller's outer user
> namespace, and resets exec_state->dumpable to suid_dumpable (0) when
> installing userland->user_ns. Until execve(), ptrace_may_access() checks
> CAP_SYS_PTRACE against the outer user_ns, so processes inside the
> userland cannot ptrace the child or access /proc/<pid>/{exe,mem,fd}.

All this sounds like kludges, instead of proper design, i. e. embryos.

> I mean just saying but wwanting an embryonic task state in Linux is
> backwards architecturally for any possible topic.

We should break free from UNIX legacy.

Please, read this: https://prog21.dadgum.com/74.html .
Especially this part:

> Enough time has passed since the silly days of crazed Linux advocacy
> that I'm comfortable pointing out the three reasons Unix makes sense:
>
> 1. It works.
> 2. It's reliable.
> 3. It stays constant.
>
> But don't--do not--ever, make the mistake of those benefits being a reason
> to use Unix as a basis for your technical or design aesthetic. <...>
> Use Unix-like systems because of the three benefits above, and
> simultaneously realize that it's a crusty old system from a bygone era.
> If you put it up on a pedestal as a thing of beauty, you lose all hope
> of breaking away from a sadly outdated programmer aesthetic.

Next.

> The build phase on struct userland (USERLAND_INIT, before any task
> exists) lets clone3(CLONE_INTO_USERLAND) stay an atomic copy_process()
> step and execve() stay as it is.
>
> It fully lives in the *pre-existing syscall paths*".

Did you actually read Bacik's patchset? Know your enemy! :)

His changes to clone and exec codepaths are susprisiongly small, too.
"copy_process" stays. Changes to "copy_process" are minimal.

In his patchset we first do full-blown kernel_clone. The most
significant change is that new process has no (userspace) MM.
But it has kernel stack and can execute kernel code.
New task immediately starts executing kernel code (just as kernel
threads usually do). Then it calls kernel_execve and executes userspace
binary. Everything is very similar to user-mode-helpers.

So effectively (in Bacik's patchset) we keep usual fork and exec code paths. We just do not
execute parent userspace code between fork and exec.

Also, "It fully lives in the *pre-existing syscall paths*" is not
necessary something good. We should not be afraid of making big changes.

Also, I just asked Claude about your fork and exec implementation,
and it found a bug in your exec design:

> One exception: if the process has no read permission on the binary,
> would_dump() [during execve] moves bprm->user_ns up through parent namespaces
> until it reaches one that is privileged over the file.
> In that case exec_state->user_ns after exec can still be an outer namespace,
> and dumpable stays at suid_dumpable.

-- 
Askar Safin

