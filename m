Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C000606A6A0
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrQSaJDV
Received: by kanga.kvack.org (Postfix)
	id 4594D6B05B4; Wed,  9 Dec 2026 11:51:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 430C36B05B5; Wed,  9 Dec 2026 11:51:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 347936B05B6; Wed,  9 Dec 2026 11:51:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 030036B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:51:42 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7840216045F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:51:42 +0000 (UTC)
X-FDA: 85525036044.09.FB504FA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id D1DB1160013
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:51:40 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UrQSaJDV;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796835100;
	b=7op+DjXZkZaLfBSdTCrThv9gaUbrb3f9btHVUhqSPiAnikqHRpQlKfTAp2xl1pZ+VYe948
	hAU8XIojXth9Z7dAJSbFtRg/Y0HxGn5IyLB8JUFYifU7tg1cxWOlPL7Wu7auQKbI/U4nLy
	tnFkDX8+j9dc8sQC3xNjWljoNRTDZ0Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796835100;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zX1Grpyh4Kz7ZTt0CsMUHNqDNM5rIJLuDqFoQGBPhX8=;
	b=0V8UVaEWwCrhMIIrYQH9WmhIPUJG+jcKSGbQI6BmKnasdAQmMPhdy+gX2ph5KUdpYAOsy/
	gFs++lQ+E4Z9kjpYfxPKMSXeY6yPZUxmaS4Aw6/StxnTI4XSGQJj/qVhePAjUlzvaRgdzF
	QeqtLh0p8m8mGOVKk3rqaXkpsevEKLk=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UrQSaJDV;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5B336611D0;
	Wed,  9 Dec 2026 16:51:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B2931F00936;
	Wed,  9 Dec 2026 16:51:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835100;
	bh=zX1Grpyh4Kz7ZTt0CsMUHNqDNM5rIJLuDqFoQGBPhX8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UrQSaJDVEcTCnyOw8G7ul7I0oA1vaTOP+mmGBJpceP8upitA/G4bTee+kAdjb7Ayg
	 bqh7Vpp7gqauv3voYbga5LXHaPXjSVnG5Od4j4ipPgAZn/YwDBk06AatbxUoJ4jH+N
	 61vx04YtCKmmxhtb78+C5YIL5OfjIG3F0McKho0tNmds2uigddOKbt+Dw3cnkR5EA3
	 UzCsfpycDdcEBU8gF5+u3+xXVlLDez9UAgVPU4H8pDSbRX8XnpUWxfBc9lZm5tidYi
	 atPV0OeZH8zDoCup0eLbDm7yCVqA5mbrnj2VoCakYNlK7BaDtp2Cm9LQB6fMAMj/nB
	 PbfpjfR72RdIg==
Message-ID: <sashiko-outbox-259194@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/9] uaccess: Fail user nofault helpers quietly when
 current->mm is NULL
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Houghton" <jthoughton@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Arnd Bergmann" <arnd@arndb.de>
Cc: "Sean Christopherson" <seanjc@google.com>, "Paolo Bonzini" <pbonzini@redhat.com>, "Jim
 Mattson" <jmattson@google.com>, "Jens Axboe" <axboe@kernel.dk>,
 =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>, "David
 Laight" <david.laight.linux@gmail.com>, "David Hildenbrand" <david@kernel.org>, "Chris
 Zankel" <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>, "Dinh
 Nguyen" <dinguyen@kernel.org>, "Simon Schuster" <schuster.simon@siemens-energy.com>, "David
 Sterba" <dsterba@suse.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "KP
 Singh" <kpsingh@kernel.org>, "Matt Bobrowski" <matt@bobrowski.net>, "Peter
 Zijlstra" <peterz@infradead.org>, "Ingo Molnar" <mingo@redhat.com>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, "Namhyung Kim" <namhyung@kernel.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>, linux-mm@kvack.org, bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, dsterba@suse.cz
In-Reply-To: <20261209163830.476066-7-jthoughton@google.com>
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-7-jthoughton@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 16:51:38 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: D1DB1160013
X-Stat-Signature: tio41qjazbe4oqk8purufnnjgiskfxqi
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796835100-684928
X-HE-Meta: U2FsdGVkX18EKv/ekiAuwCZ1eXEe0TjA/vW0LBlwgkdts5aSzD432TeCA8L43GhVBOWEAmUISXS8R2EECxOnHI2EihKb2104NsqmPP1yWPk9HGtGm+8hOtFOtV1ZRWmCUzvUes2mRXN+jjFfBTIDQQfUUMa9LjUCCQLMJ/CXJIL3lxkt1lND6IDqHOjfGSmZySNcFKiaYxihPgPL3MP45Eng7/uYpmRMhnkxrpsY2CHX+6aDPH67R0xn8rvpK6wdkdIBRiAmfDlXEl7jqYiH/GaUg90iAI0C6UAUf1TwSnVcFhJh5QkDc4GB0GzbZCnoDX9LliOT9S3LgxsOA3jy+0TInc7hX298NEV/ZWhfF8UbEVI7tUeQI5V/81istz2gVSlTyyNgVULVKbmgRG3NNaLDyyNtX5ZykCncG2Gnxc89M1z7slP4sFeUE7HsKLDKfvl8wjrjvNsisgxN1sqtYPLeu0d/kVPkY7oloCuCT2TSG65XN+xa1CdE41iNOQQfkMPkp4Eb8K4MadGCUEBpS02j566lwsDaCtxGty7ULZSwWsTrN/l01pPvIcuG5OX1Z6M+8SQWR4BO0mNsk1z1lkun5MO89dNsQfsbe/LO3kNU8dcjm0U6dTpbsiDBk2KSI80o06RF6+SXIz9zPOVBzw2xxFDCvGXuY18ytQXgJION0yJ7g/3/WdknlTe8Xgtn3qfU/4TNKTJ1jwrf9wPiNjXG3CnrcA6r0p6rj6lCw6mLobBl4J/FSfHDC/iIFQ6J1bbPk5610rkt9hLd96qVt2Bfu5CEu4ul4oixJjmsS08TW9Sx9u9f6hqhZwpXNjSeh2ULkIFu86sPHaASWucCTbczt2OOMSxTQCkykRe8oN2LpNQ+nnKMCjl4sWn3PGIGXWYDHcxs5q7PyxeLeEUOiYPaC5Lx8ABMLpEBmjCq3/r/hTkXFuXOL3zRi3foIlBp+C+ppxjPkEvWjLznZbG
 Z7nEs9Xf
 OZXfZh6KOkfVRbBFfLZGlTJylNcU8wVQ6X1DJaeFmJwSfiqQNK9f4eIB6RBiIz1mnURkLm3n2T631Ml5+TrFPNRsfVbHBqtoLdz4NNiZAAFKqrWoWoN8S2o/wt9Jhumu7c178/2xZs9cotQFLPyE3BqIDuOV5O/As+FtGux+pyFbJRYvdJCpIXvbl3ah4YdJnHRoEJs1kaZ/epEMmZE7lwv01WG/JMVhd+aQRIPAQONcS7ns5d/sTOmgiMnmE3r5YlKgNYyOWA3YDIpDS7VczZln7YgRUN3G4R8d0Rz+mupcy/MFM0iYL/jgoIncALekW02/oCCc+Ry/NKHlQpHEWf4e2Uf7OyRDjzyBhL4JvBHJlgCmn6Adsb1sP43mANIGOpS04QTjxi/QjCXo+1QDmdG+fNjf5hRDWdyfVuvYdU5/0hFvJP5e9xfO+L69Atqchmh0I60awB1k4XV4z2uIbJYrlB5txOgd0hB7P51lsxk0hEEAxzHwye6RJ5oRemSxeBz60e2Nud2nLo0Y6r8Vec8sbhRVK+ahJ92eJfPhsSc3LjFZcw8D2zSycWLAHaMO7atGTfWXJ5C16IAaN23bzP5d+WAXGzG+2IyIVoPZfTdTSOSIahJZMiL/JKB9wKUxmbnK1pZKyZ+M1uytRSmkUZnJOJyZjhZTys6PTV9jwiafBD45Yb5Pr0uLSpRM5dDUgQXblafJCFSScQp0q9fHNn/tk43Dmad0jOJ+orFXTbJPIzlKWdkdiNgPkfGsJSlT7kqIjdzT7s1f7PhqawjWmnAZTlxsKZhSQSuu76JubOmE/51lCIcGkDxgBz/D13uL02Xd7ctarSBr4+AO7SdULOJ/HckYKRpjr6lAjZyYsEQkkHddcNLNLagMZFrREWK3Zda37
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: missing Fixes trailers for lazy-TLB and RISC-V Supm NULL mm
  bugs
--

commit fa7ff4223ca7a6ec1a07e5858dd3a9dcb1700b5a
Author: James Houghton <jthoughton@google.com>

> uaccess: Fail user nofault helpers quietly when current->mm is NULL
>
> The user nofault helpers (copy_{from,to}_user_nofault(),
> strncpy_from_user_nofault() and strnlen_user_nofault()) are meant to be
> callable from any context, e.g. from BPF programs, probes, trace event
> filters or perf, which may run on behalf of a kernel thread or of a task
> that has already gone through exit_mm(). In such a context, there is no
> user memory to access, and the right answer is simply to fail.
>
> The next patches make the uaccess helpers they use refuse, and warn
> about, any user access from a task without an mm. Without this patch,
> e.g. bpf_probe_read_user_str() from a BPF program attached to a
> function called by a kernel thread would trip the new warning in
> strncpy_from_user().
>
> Check for a NULL current->mm up front in these helpers, and fail without
> warning and without attempting the access. Doing it here, rather than in
> each caller that may run in any context, keeps the rule simple: the
> nofault helpers are safe to call from any context.
>
> On x86, copy_from_user_nofault() was already refusing such accesses, as
> nmi_uaccess_okay() returns false when current->mm is not the loaded mm.
>
> Some callers only use the nofault helpers because they can't take page
> faults, and always run with an mm, so a NULL mm there would be a bug
> that this now hides instead of warning about. They still can't access
> another task's memory, and none of them can see a NULL mm in practice:
>
>  - btrfs's tree search ioctl, and vread_iter() through
>    copy_page_to_iter_nofault(), run in process context.
>  - KVM's steal time update already returns early when current->mm is
>    not the VM's mm.
>  - riscv's and powerpc's dumping of user instructions on faults, and the
>    Freescale PCI machine check handler, only access user memory when
>    the faulting context is in user mode.
>  - The architectures' perf_callchain_user(), e.g. powerpc's, which is
>    only called by get_perf_callchain(), and only for a user task with
>    an mm.
>
> Signed-off-by: James Houghton <jthoughton@google.com>

[Severity: Low]
Even without the follow-up patches, this fixes pre-existing bugs when
current->mm is NULL: lazy-TLB accesses to another process's memory, and
a NULL pointer dereference in __untagged_addr_remote() on RISC-V with
CONFIG_RISCV_ISA_SUPM via untagged_addr().

Should this include Fixes tags for the commits that introduced these
helpers?

  Fixes: 3d7081822f7f ("uaccess: Add non-pagefault user-space read function=
s")
  Fixes: 1d1585ca0f48 ("uaccess: Add non-pagefault user-space write functio=
n")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209163830.4760=
66-1-jthoughton@google.com?part=3D6

