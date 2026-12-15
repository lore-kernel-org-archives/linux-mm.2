Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0811606A322
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 13:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=hn32VENW
Received: by kanga.kvack.org (Postfix)
	id BCFA46B05B4; Tue, 15 Dec 2026 08:47:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B7FFE6B05B5; Tue, 15 Dec 2026 08:47:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A6F5F6B05B6; Tue, 15 Dec 2026 08:47:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 394EC6B05B4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:47:13 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B8FDBC0737
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:47:12 +0000 (UTC)
X-FDA: 85546343904.13.CC3529C
Received: from relay.hostedemail.com (unirelay03 [10.200.18.66])
	by imf19.hostedemail.com (Postfix) with ESMTP id EA7071A0019
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:47:10 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797342431;
	b=mv4i4ZVwcirddocnRKO1x4ZiFWu/HbRQuEz6wA3ioqr1hiksy96tb913IaJo4omSCHID8y
	q2POXMyK3XVBD9h+Rsnv+0KcvbmQlaEFCEi9hVExibi3WfWAo9TwtrM0ZBN56K65KFIy/f
	fTflDhrEXXHb7gJfrkLKfst+NJh5YAk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797342431;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BomARGDrlmQT2zoFkSmFvDXJEU8WCm8C9eiDNXKz/pE=;
	b=GJHvEAbmjbYZwa5nDjPJsCqGoJ/PdXHk9oH3meNzG2SMOij8AU5adMCuMMJ9pGv9mq8h4D
	w5tdGkdghVHrMWh++qQNLvnd34aIggQJ5ppc7v5mdjMjjBIylFaCE6GBXbs1TD42rqwrnN
	CvnRElnzJl6461NkEEnlkmIOZ+T3Wr0=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	none
Received: from omf07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 0F8CEA0509;
	Tue, 15 Dec 2026 13:47:06 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf07.hostedemail.com (Postfix) with ESMTPA id 182612002C;
	Tue, 15 Dec 2026 13:46:44 +0000 (UTC)
Date: Tue, 15 Dec 2026 08:46:34 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-arch@vger.kernel.org, live-patching@vger.kernel.org,
 mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org,
 ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav
 Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter
 Anvin" <hpa@zytor.com>, x86@kernel.org, Juergen Gross <jgross@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 bpf@vger.kernel.org, "Paul E. McKenney" <paulmck@kernel.org>, Frederic
 Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org, Tejun Heo
 <tj@kernel.org>, Dennis Zhou <dennis@kernel.org>, Will Deacon
 <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Catalin Marinas
 <catalin.marinas@arm.com>, linux-arm-kernel@lists.infradead.org, Madhavan
 Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>,
 Nicholas Piggin <npiggin@gmail.com>, Christophe Leroy <chleroy@kernel.org>,
 linuxppc-dev@lists.ozlabs.org, Huacai Chen <chenhuacai@kernel.org>, WANG
 Xuerui <kernel@xen0n.name>, loongarch@lists.linux.dev, Russell King
 <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 linux-mips@vger.kernel.org, Yoshinori Sato <ysato@users.sourceforge.jp>,
 Rich Felker <dalias@libc.org>, John Paul Adrian Glaubitz
 <glaubitz@physik.fu-berlin.de>, linux-sh@vger.kernel.org, Arnd Bergmann
 <arnd@arndb.de>, Guo Ren <guoren@kernel.org>, linux-csky@vger.kernel.org,
 Michal Simek <monstr@monstr.eu>, "James E.J. Bottomley"
 <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>,
 linux-parisc@vger.kernel.org, Paul Walmsley <pjw@kernel.org>, Palmer
 Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre
 Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org, Chris Zankel
 <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, David Hildenbrand
 <david@kernel.org>, linux-mm@kvack.org, Marc Zyngier <maz@kernel.org>, Anup
 Patel <anup@brainfault.org>, linux-pm@vger.kernel.org
Subject: Re: [PATCH v4 00/31] Move notrace from inline to __always_inline
Message-ID: <20261215084634.72e03a5d@gandalf.local.home>
In-Reply-To: <CAPhsuW67tGOAQQn1M4_rrOFW-g96Qo+Skigo_PMg5sLmaRDp4Q@mail.gmail.com>
References: <20261208212023.2149318-1-song@kernel.org>
	<CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
	<CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com>
	<20261214152708.56270e66@gandalf.local.home>
	<CAPhsuW67tGOAQQn1M4_rrOFW-g96Qo+Skigo_PMg5sLmaRDp4Q@mail.gmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+dD8LtTf6w544TSj60CmBDMBOPis8nvI0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=BomARGDrlmQT2zoFkSmFvDXJEU8WCm8C9eiDNXKz/pE=; b=hn32VENWBm/pzGoCbuY6PL9OOcH4fgMwqWkEd619wNSUEVg3020PCykOekICiaRRGxjhCKr6a9JhmzzcEVA7RxJNzTPoj/RjSivA5ZrxLwFvGBKfahpsSRYVWXtLuVKXS7jE652qsrNLSMGzaxGDzAkLv65tkYXkb4jzU1BmywY=
X-HE-Meta: U2FsdGVkX19lPUTV0hT2Hap/LXNavZ+oFeCjHrNW9XratZTy9luN24Cziywxt+CgE3gRijOmwhy6WwO9pDbhTm+k6FrBEiF7d22E+ihqUbuNKZ7+rogjUoJI+Du21hXUbsWHJkK8vu6uVNKIUxqxH60kW5va7sGVZzI4fHKQD+LTPV8qgS/PF4oKuj3qGG4pw2SRw1UxaAG2nKiUXHoQjgbNHKD1CpOaDETjkydbwo4i7an+uIw2Y1BY1wMvPUzhl1cJUfiRBvsHRIVkkRA82NQGz/jW0Z0IaZpArPhy/wRrle4ZMcqv9bKfDohcc0mzx2RuHRLRrH4JtZJho9uzEPOPuYOIOOssrr2tBrMX8IcwngCw13WPDQ==
X-Stat-Signature: 13wg38ou5f3wwik7dh56e9maoa3j4cfa
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: EA7071A0019
X-Rspam-User:
X-HE-Tag-Orig: 1797342403-460724
X-Rspamd-Server: rspam07
X-HE-Tag: 1797342430-60262
X-HE-Meta: U2FsdGVkX1+ixTW5mvQjMYLGlmG3Og5Ei1nSGtpsn9KK+/PG+AQoH8WWpZ5Cqaji2MI40P8/HRr1Mblm1geBtJhLEfiTNiLCupUCMroo2uC32eqmNI+YBKT6bnsopYsp12yxIAGd7U1vjrcCsAnuQ2D2JtXc6PJRW3LO9jDeU/t46vZzMOp66W+4UniwOIwrAXNOCAYdiK7gg17eX47kTkGtgBQyq4ScMGCQ0tl4vNO6AEh+X3maOen7av/BmQwb94pVzA5+108NMSFiapB28UatY3RZYqxRMP6RtTB21Vr6r6q9rUFH0l6hmO4WXX5pA2DviY3d5+QiBqnKCWn7m99MGoESOrrd0XTbgud/vfikfPQLJ+GoNUmsSVN9qYefz5SnGUjGAzuENVd5bKpS02ZkOG2vcv0OEgyu91S95jE7UxX4WKrHZ0r2EdiDHauAr24tPae80m8cThrAw8thKBQpoy3hdNENyt0N7hDvl99ywMTwnNdtYboBTbyIBvHUu3ZVnXCrfUudKHFEOrJmnvpd5kSCOG9dIiAJrvpHe1naPPB02vn5sIYnJwREIH97w5I2+iCPFi+BYtGyPxmPH9ZPtp6mOPs6bEQwo4e01ie3dAhTmnCQk7FGTO3wWl57NwVhyFJMN5iW3d9yQGoeq6xyqfqq0A/nkCJqE7ys3E0A8VUadxn9WdhLPRm6bEtjzAUNmDZ0+xFkVHXNBV7Vg+iiedIaYVfnK6kBxbCVNvT17U5UBElbxCujZ/FXSEGMQ3Ct9JbUKsQ5DPynd3oN+Q3+XHC714FMoOcYzuGDg2rnNokA5sLPw1Mw0rEVJrsqOXelWmpJIi6Fs679nBfIfxDrDxbtuy9oPHRHKgaBr7VCTbqo5dcXP4asJnsfrNgJwrAM90JwdQwkEOqUrwmpzV2ZyvWHK27Cf9umuMsTDZy6pjPqvRjI53MyClun02j9YDF+56HXvEjLiXuJca9
 XWE92Wrn
 QT/n/bH/2xzc6hNKbj3NjqdWqVZhOjOHXlIjc0Ktj2TfOwqjrUGbUyfmYSpCiyJOHF8kljwBHvpZGILldsOamPAi1X1p0ghFbxtJ6Xtfnr/upgUvICrJG/JAojOEjgYoHgeSnEfw2zIfw5OAutwLSiMCgWXivyKpk5qfg2gigu39iS9v9B0c9jt5h0Km+jXqGHSFQcpymtwlOQBr5eektt3/XrJnCE7IW3M9oifGZZ1YWjrhj27ny93b7+UKtAtdcj/y2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 16:51:24 -0800
Song Liu <song@kernel.org> wrote:

> Some patches (17, 19, etc.) in this set apply s/inline/__always_inline/ for the
> tracing subsystem. Shall we apply them to 7.5?

I'll take pick them up.

Thanks,

-- Steve

