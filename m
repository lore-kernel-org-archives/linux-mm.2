Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A515606A684
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 17:00:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=creVsmL2
Received: by kanga.kvack.org (Postfix)
	id 382526B08D8; Thu, 10 Dec 2026 12:00:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 35ABC6B08D9; Thu, 10 Dec 2026 12:00:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 249CD6B08DA; Thu, 10 Dec 2026 12:00:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id ED37B6B08D8
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:00:48 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4CB68A0817
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:00:48 +0000 (UTC)
X-FDA: 85528687776.23.82A0060
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	by imf06.hostedemail.com (Postfix) with ESMTP id 3FC76180006
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:00:46 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=creVsmL2;
	spf=pass (imf06.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.53 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796922046;
	b=yBq05d9sZfUHQZtYgyi7EcLTys1QWQa4B2uK9Mm5cWn5ikHo5me4BmoPhK0KYwC7V1SpJ5
	eI1Vy4xcZXoXyTYezbaX08uZfirEXDBIX0KPqK2nJEY+GtQ+JOYVsrgG8LCvp5Uk9vC3ls
	P7NrmMHRRMHrA4gYKhfQNVp3VBvgLPU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796922046;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WaGPIdrCqW+RQs+VxZLKaKL7d0cfYyGLcntwufSKYaA=;
	b=LgClliGnaOa5AGroLlNh+UfyAnLg0EsyZb2XIK4lDe4sZtC8zBm3XugSm8GPXtOmOc4V/L
	W3IoGCXu+SeNXS34+MeBSHdXvLyvyvgql5SIyspRIKifDO6mLw3TyU0/gNW3C/URwZH2FB
	S+BeP2owC6Cu+t1Y74cwMRkkPMlgsKg=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=creVsmL2;
	spf=pass (imf06.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.53 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c4d28f75d62so7699666b.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:00:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796922044; cv=none;
        d=google.com; s=arc-20260327;
        b=QpdNxZLEHALF4Iifz32ZgISuTHJ876uznqoP/Ids7RXmABaILxpa3DTGO03wZIigbt
         Dv6tia2EKqtB897ky1gdpvAOS/eoDoX5MCTrWmwFs1oMs5HZosHmBgMJz8T5l0d2yS/x
         qg/l2cW498UbaHA6EjyVPcnhCEFzfeHO6p7Tw6EOS8l8nv6FQkfexzqgPOVHlYEIr3Q2
         riT1GPYFyWmdwlM2/dSoxyiO+6kolnT8lNIEv//uw9KZYpV3un6fnpS3CB8POsZ65uJD
         4tmVwRoTi1kv6PLOTO+fAdS9l1BKWSkzNkb8QUTutzln1m0Nxt2CiBNyJA8Wf2Jkdha+
         cG5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WaGPIdrCqW+RQs+VxZLKaKL7d0cfYyGLcntwufSKYaA=;
        fh=maBhVvSvsZ2eR654NtjNTCi6F2rMlxUBV3vaNaeiRTM=;
        b=sktwI6h1MNqcsps+E++PKDJu7rb7u+w0Hrr7r5iHI4DS2vZFzNMVywyYMUaq/56Clv
         hupDmIM+/01GLEvPCzCm8Ny3AFUSoxnzbFb8CWlizJ7NS/3qeIUAqGfxvbKWNlLyt8PC
         q3V44oYU7zt7zbT8nl0+QoYIqCXCky1YiIEKBp+BpKAbUx8m7eMRM1jbuHEmT276TbEO
         aepnrWG9NiRf9k4ZrA57qyk0tWUEOzLYDq1CeQ7Kvl3J/DdS/vbWxtWXfmwXzFly+lbB
         X0h3iFOk0WQOw4nk07+RF+aTmFmEGfuz0smo/gIbLoNLJFW/QfZyE8zt2pQmoeShkvoB
         oGNw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796922044; x=1797526844; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WaGPIdrCqW+RQs+VxZLKaKL7d0cfYyGLcntwufSKYaA=;
        b=creVsmL2GKsAUtz70wcZHx/1x0JXohGueVvhq1h3QZ74SRTYe7WWxvCHB8JHPXwJ1j
         RW5H1STL6vgN0/8R5nJrc7mty8dRg4LejS4lkyYIble6xz57brldNIA6qf0Gh17V16Fl
         epq1SjZRHihRosGiDd4NAEiqRRXfTP6RRUHOt93nmCwiKBQT+CQvbhuQFOivoiakyHUj
         Eud1cJjK0vv2C+j3++xI3eqbicya1458/5o8H/uziUsA9Ql0jeixM8Hsqtri2oQmO0eA
         q6bYv3fKztZ8yjCwbcPme2ef2M9sc6ZxMJWVEOwKSF9cDaJuk2Y174dTiJqaC/yTAuSP
         I6HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922044; x=1797526844;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WaGPIdrCqW+RQs+VxZLKaKL7d0cfYyGLcntwufSKYaA=;
        b=yVVSeaa38HxyUg1uPmrb9wA0ZJ+JM2tLN7H/bVTqibJbY0PUzpyqZr2i/gztQTzNsV
         F+UQRwzwOR1NNW4u8YQJkQCZfbqXmk2hjWEAzZNSTn9Mdvs7GyD5RFuUJ3KMNJhFWfxj
         k5RgTD0p42T70pJFMdnhDUh5UcNcM8QQsWXfand1GXxpu/bE829ydb0tPBvtMzFiSPa0
         fpMpsNmppNeGnQav1Ek0+4VMxqi74R9WtwHLihlXY+i28ln6UKQDXh6O/+dLC4nn3XzB
         mvxV6wKyyEkFFMDgdLLQ2LbNhqyaFq0ErmeDxxAiFXf2l0nyy4cDmszDOD4u+HsIHx2U
         0NPQ==
X-Forwarded-Encrypted: i=1; AL+hErHG++sG0fbYYvhuLmBytZ4IHmHuKVN8Ahb40Tdgkw2q0bJs1sP7qefPHy5OzYASWhwtdkJWX+sJug==@kvack.org
X-Gm-Message-State: APuU4Z9Pb1WLYAyuB9MQp8luKZHG5MEEllcDFmsNVVS1keN9U7kB1Fre
	seD4GtpubdliC1rFE+JFbQPISgwjcTySA6EM4NwApN15T1p/9DNItZmGYdlYUGTk0tv9NUIJs/q
	/1L6Cfah1w5txGditw7CfnxiEThl1jhmPrOMyDsXz
X-Gm-Gg: AZFdTZfC6WCGwCS1np4VMIcfK5IBx+vBmgkNUQw2FwlVkDkfZc+eCIZZK/8/mYBrr4O
	m5zcORcxTW+MoMtBOwEdwja4Sf2c2CBkrV2Mt8fYGk0SeNO/Izdrc0U8AwAtt7Oy3lytNy3RGcA
	ojyi644SkZ4qkP0aXujREln77Nn/IiDmP3Mez0x3KrDW9X8gPSjzm7YRvcmqxs5qd8ECYOLo5/1
	F0TRZQcz0ftLKjlvyqvEd9eaoWavCgx4Pg8b95xfiSrH2nc7RXm9B8hdMv+4IWP446yzlIGrEm5
	YEyiCvIOXOv1VAXkXrKLTmdugWRt5DuSindsMrEHMM9tzOxrjMW2v+vVCtNLo/7WS3SA1v0cFxm
	IPdgqK7sq9DFQwRWHNN/DT1PV5j9MLA9Kl4lBOOcZIVQYdmHo9D/BZ8vYkA+A/MXw4rDPQpycPB
	xA5hb/nZXrv+b2+169kSZvtowQTfZGpJrEH4USi6QUI/hSZwCE5e+C7uVn5zj1Y4wRpdT8aNWpz
	QG6pOet3LNp+608p0tRoMPrZcN3IPwPCg==
X-Received: by 2002:a17:907:8511:b0:c55:71c1:4ce3 with SMTP id
 a640c23a62f3a-c55960f3f50mr480694666b.3.1796922043580; Thu, 10 Dec 2026
 09:00:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-8-jthoughton@google.com> <20261210100636.08ecfdc4@pumpkin>
In-Reply-To: <20261210100636.08ecfdc4@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Thu, 10 Dec 2026 12:00:06 -0500
X-Gm-Features: Aa3M54pRkx-UmyKZIT17Za5989crNGevXwPO9_kKesc2zfqOxd69a7ulNPWyiPk
Message-ID: <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
To: David Laight <david.laight.linux@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 3FC76180006
X-Rspam-User:
X-Stat-Signature: 495b54kikk54ho3qwdik45ss7y347y6d
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796922046-726723
X-HE-Meta: U2FsdGVkX19lb0amOX0OdqqAE3gCvSuGWYyBYkccHkhl74sZsEVTr5ZlFdU9ugLLwyrk5L71vlN5bilXNXmjN3tnyQ6+AI8hMwp1ZUFwoTzmeYRyp3qdN9XcZ/jaM9Dy22YEHtuI3VCzfwoZSVyIiLrvqrizWT96RFqwidU/su1wW2nWCGu3VD07YNlgXk68LW6LJoIOqWj0wdnwiIBv8e10s8vxyPXLkT1vfy3NN6WUMIxl6gv70soMfG91K/iDQJlpZVTXdUCppmmHYi9jG4+oHH2YtJTw/FbrRyekfIVDOcgQmwqrrP8PLWjPxRvUkYvUEvsbBKnKclANCnLy9HgQELfIAjMbPqZkDf0Vq/virM7TOefPb0apdWfeiOHL9QmIFE22ee5nGJSOCsyZBdZp3kuvmusq9wV3j6s3ZA8QDb7n9hldZSWgYD5Yut8UTVwL1dcltBEtBJKC3YoHFho/nVCxKbv+V3zA0iw3L/KQG9/8QEtvY1QOK3MPBdtgjud+dndGY32GjPRCN//XDevs64ztvArFZrqlfK7dxZgJj9PZLVF8Akd4/0hO7LwP2xG4HCPcTCB9J+6oX2C8H+wgjCdWGAIlv2InIWL08MoZ50DDyzAcmUsukXd+QQVcT8sKiJlOVWTPvWck0tIfiU1c9mmuetWWrIB50FWcIzkGwiBQ3oFPBIbVZE2by643hKfEnYXxZTDyBM2krPrcy2Nz00wehJpkWCI+Sf3xxyF3X/wc+ItaP/1qctsDTpmdbBID7Bw2fiEaJsL2VWPfQ06TN/Ct8B+oeaIzDP0hmqwnM41BYESwYJ6kzXiiKKBcN2UCA8xtVAXqZQ5PdLs3eMJRhWI4qexcJuNG7/ffFPAed6XXcEJ21z5VzA/fK6rwq0AZkcadTYkvdlOeU+hogTy59tULLkefrpq2dWVuJpHWbvo4PUdZuJNyxknrgxpGLpAGM5gbAKzYwE0uXz+
 VAQUF/rB
 1KRlfL4LPm3XYCqqUHX/h3B9TleBfaDN23dhcAu9pfHPngFHuxvC1fHn2dz0tEJCn6Su0PIHRMLiR6rnoJ5i1hvvbdeQ7Ig4abf8Ye7KtDC8IRt0Ow9gx3Vh0IRgp9v1J9RaaTsllIASz1L9LOiphhAak/1FP22ABnWZiaerHd3UVF3mAJ0szBf2lTh6SnQPfXHQXXQ+fD513UfKtNfsTbQcyXJv/h6s/0R8Lf5EprlsNWTEXDgTB4P0PaGJjtyD00N+T74AgFGl0Xy5YAQS+trFLAJNQGcTCQkkjEN5CJTdirdZBDU0kNYtDqwf/QTNOay2EqeVoM+k9Rvkbc7LhJNOy5zqpk/qROb0JG0H/zCPRXzb03B2Q9grOVg4MyaN1nIzHFFLgZ2iFJ1NiNgCrwwbrgG+N1IL2FtNQrNiRyHIxKGstmtdtfaj57W9LuhdJiOJ4LrP8K0n4W/xW+nTgYVrtrVcZ5x9/kNt6emSR2nsrI+q88Gcfa73Leo+XwQmezJH8ctdhc5opz4WK3Ot/WtoEHddS4us0wrsytr4d0bMWjcN5k6mrJZRKDs0013D53zDLnFL4HlVhI4s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 5:06=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed,  9 Dec 2026 16:38:27 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > Accessing user memory from a task that has no mm is always a bug. This
> > can happen from a kernel thread that is not using kthread_use_mm(), or
> > from a task that has already gone through exit_mm() (e.g. when the last
> > reference to a file is dropped from task_work at exit). KVM has had
> > bugs of exactly this kind, and other drivers may have them too.
> >
> > Such an access does not reliably fail. The user portion of the address
> > space belongs to whatever mm happens to be lazily loaded, if any. If
> > the access faults, the fault handler refuses to handle it and the copy
> > fails, but if the page is already mapped, the copy silently reads or
> > writes another task's memory.
> >
> > Add uaccess_without_mm(), which warns and returns true when current->mm
> > is NULL, and uaccess_should_fail(), which combines it with the existing
> > should_fail_usercopy() fault injection check. Use uaccess_should_fail()
> > in place of every should_fail_usercopy() call in the user copy helpers.
> > The copy is then refused as if it had failed, so no access to user
> > memory takes place.
> >
> > This covers copy_{to,from}_user() on all architectures, including with
> > masked user access, the user-backed iov_iter copies and
> > strncpy_from_user(). It also covers the unchecked
> > __copy_{to,from}_user() and __copy_to_user_inatomic(), which rely on an
> > access_ok() done beforehand, possibly from a different context: e.g.
> > KVM checks a guest's memory slots when they are set up, and then
> > accesses them from whichever task happens to run the vCPU, or to tear
> > down the VM.
>
> These look like hot paths that really don't want all the extra memory
> accesses and conditionals.
> Remember should_fail_usercopy() is almost always compiled out so
> can be ignored.
>
> I'm sure you can do static analysis to locate all the places where
> copies can be done that aren't always in the context of expected
> user process.

Let me respond to the static analysis point first, as that's the crux
of this series.

The KVM bug we hit in production (nested_flush_cached_shadow_vmcs12()
-> kvm_write_guest_cached() -> __copy_to_user()) was not trivial to
reason about *at all*. Several of us were staring directly at that
copy knowing it had to be the culprit, yet we still couldn't see how
it was corrupting another process's memory. It has many direct and
indirect callers, and tracing which paths can be reached from a file
->release() / exit_task_work() (or from io_uring cancellation,
workqueues, BPF callbacks, etc.) is hard for both humans and static
analyzers[1].

And new bugs can always show up later. The consequences of getting
this wrong are severe; user memory corruption is never acceptable. So
leaving it up to static analysis to get it right is insufficient.

If we could make "runnable without an mm" compile-time enforceable,
then I could get behind the static analysis argument. might_sleep() is
a useful preexisting analogue. If might_sleep() could be made
compile-time-enforceable, then we could make the current->mm check
compile-time-enforceable too.

Now to address the performance concern:

`current` is really hot (and is declared so, e.g.
DECLARE_PER_CPU_CACHE_HOT() on x86). It's pretty much guaranteed to be
in the L1 cache (or somewhere really fast to access, like arm64's
SP_EL0 system register) if it's not in the register file already.

`current->mm` is *usually* hot, but it could be evicted from L1, like
if we run user code for a long time without taking faults, context
switching, or calling syscalls that do uaccess. If current->mm has
been evicted, we're going to be pulling in lots of other cold cache
lines anyway when running a syscall that does uaccess.

And the `if (current->mm)` conditional will be predicted correctly
essentially 100% of the time. I'm really not concerned about that
extra conditional branch.

The microbenchmark results in the cover letter show no meaningful
performance regression, and that was with v2, where the check was in
access_ok()! I'm happy to try more microbenchmarks, but the results I
have in the cover letter give me confidence that this new check,
especially where it lives now, will not meaningfully regress
performance.

Thanks for the feedback, David. I'm curious if this argument has made
you feel more comfortable with the series.

James

[1] I'm not really an expert in what static analyzers can do in 2026,
but the call graphs can get very deep. KVM is full of indirect calls
too.

