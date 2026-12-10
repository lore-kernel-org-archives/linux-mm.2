Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C04E7606A33A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 18:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byRKf3vM
Received: by kanga.kvack.org (Postfix)
	id 42CF86B0844; Thu, 10 Dec 2026 13:16:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3DD126B0846; Thu, 10 Dec 2026 13:16:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2CAFB6B0848; Thu, 10 Dec 2026 13:16:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 064126B0844
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:16:20 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1A65B8082F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:16:20 +0000 (UTC)
X-FDA: 85528878120.28.87820EF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 6F566A0013
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:16:18 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=byRKf3vM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796926578;
	b=4/nksZ1pXuCwePJHcc9Yn34PMcQpByL8snOk91LFPmWh5Stp/A3mF+AzgAOx8/pdlKHbnO
	/vaIcScoNXvRs2D/M0nLJkj8CRED1HiR6DztHDqCnZ4VKwqWvKie69xKOfp34IZRLQ4HOd
	tA2vcpq868PmEqGDI6Kg9VKN5nY6zWY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796926578;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=n0fW9JMrGUEgAw42Wn7bKjf9V51hjfC86Ly9fFWVswc=;
	b=zCytiBrHA7eZ+DE+8i1lz7PeO1/N/49Y/Ask9KNK+Y6yJ/nSsnShImiH1RK0IJw6tV8s/q
	0Vk2SRLNNdgGBx28Ppg0MnekRdxDrVk6ks3tN/EmOyhB0uq2x6+kzrprrCfG9WjaTmsOn0
	o1otovtsUJ1bs+HyWwDg+JiPTN2T5BQ=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=byRKf3vM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 955D541FD4;
	Thu, 10 Dec 2026 18:16:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B5591F0092B;
	Thu, 10 Dec 2026 18:15:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926577;
	bh=n0fW9JMrGUEgAw42Wn7bKjf9V51hjfC86Ly9fFWVswc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=byRKf3vMSqbmhPUdfqCNIhehBTE59vSfbHkD94HgyQ+9KvXKkvV/IDdAr1q+RefEq
	 5fWfZsPOpK/3wxPTjyfSiR0qrMHFhFVij+E8FEg3Y8s3QGWCg1PffH2pKWs5B3Y7+u
	 Jn4mKkkT0ckalESGzf7T+6t9RQ4g20YA9sx7qfSf9etPZ4Mql5urTOcguJ93LGeYYF
	 30Q+pBvWHwqZh4/+LlCirdvk6KqcxYiItLU7jfv2qPJGUu1d8t9SRFHMp/r2lsCU3/
	 CLvXp5534LB1/f7P42kdT/awA2pUZOTC1j8a87NoSHb7CNt1KnF94RBvXwvxA2FUxc
	 vRWjoFnaqvctg==
Date: Thu, 10 Dec 2026 18:15:55 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, 
	Chris Down <chris@chrisdown.name>, Steven Rostedt <rostedt@goodmis.org>, 
	Andrew Morton <akpm@linux-foundation.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Jeff Xu <jeffxu@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Jiri Olsa <jolsa@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>, 
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, 
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org, 
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org, x86@kernel.org, 
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, linux-riscv@lists.infradead.org, 
	linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <axrr8RUUPC7VEBL6@gremlin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <axoVBuk0ugHqkcgv@chrisdown.name>
 <20261210030614.GHaxoXJoH2ETOekCxf@fat_crate.local>
 <a54444b6-e156-4ff4-947e-3eadd78dffe6@kernel.org>
 <axqUSAgGO8BFUKu3@gremlin>
 <20261210180105.GAaxro4WjJ4CpZ7U30@fat_crate.local>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210180105.GAaxro4WjJ4CpZ7U30@fat_crate.local>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 6F566A0013
X-Stat-Signature: ir689x4pphp7m7h5jx3ojtegji1icg93
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796926578-295075
X-HE-Meta: U2FsdGVkX180OKGPstgQULzUiV6X0PSfQaHhW9nJMn6V/nL6prUShelhkM5bvmI8yMzaekSleW9f0oSb8Tx+PDoZrzM0bJP4NNtUurQEjhM6uciRQbFB8K/VSFDrWPYW/2EZ0GfCMrkjUan/n5XjjoIAiQdFFx18VuqnW2KcGYA+5W4O6Q55qwQrusKnI607OjBmhOR1Xdw/9MCE+3cNa6jZGhgj/06l3TvB2MBQSoDsfn28SjcMNfWSm3qY+vb2F4ixECq+dYB7M57W2566s+nQiIASfvgLMGYGn3v+p/j+CRLvsAILKF6y8TWq4UHov0hx/vsclO5fcv/lQTRW3X6qC/Svo7cTK4byaJpBsuCyf7ymL86o+BPXXPHrbnSzu5ssjDQQwoKZbzdRzoljlojlydTU8JY/9p8iRX+d2q1jsAoLeqPfaeEY93+6vGEa0uGL+xBLPUFkMK15r2fb55cH2V0mFQqn7ja9v6dTVB8M0WFN7Lp9qr1njo/AMDEL8gL0aAh2kdVAzO2BFJSgxBYz3wJlBmay/SmTtMvS9PZDeiYdI28W9NdMf9RBhePhrYavOKqwqY4SZnM5Y62MaGh/QiTa9MUk2csLDq/Pway+KkhRjOkKDotiimDIQMSUU9Y3jBTsrOAwSTYv3wMV/bmgpbBjcDiRXGppYvt5y99FydRa5QRuVm/mbMLg3dJmOxl3eEEOs6JLkeTurDH/FuPOpAkM8z4J877lXnW3jVVOL6qXJgGweOOwbz30KCSHmtC3IW+dgs90rgILSfCqujSu6Enl6WMxGDB2xSkVR2PPIRhNx8JHNI6u2H+ggoA5a79ODgV1SEVGDQd+wPFFtxrKxX4jsgDKCtOxf7Ek0c7Cosf1Z/0DW2OGidiE9L88D+YBcllsfwPVojmrA6KGcQKIjcoMY3THlifw4nlTbDyU5VrppjP2Q7ECy8/RTbe9XwOgZ3nxKHmxeRcQQ0/
 gXWeeUVc
 i3SRDL+iTHGQbZWKf30bbrx4wP5WgGDTVdZfe0uoiaTr8Bun870NspNSAJMjzKOxFB6FsiKmv0UJH93HPJt7Gg/gCKp4wpEL5DTDIN/N7wU+DR7zm9cviV7gJj2wKW2d/ievhBpEm+8MCuPkEAIjZCcyKvnfpQ7GGDpph0aAgZXV0PmC0owlcx31uemYZieoh501pxYA1sE5uqnzvfWlVNTewvxGR8oLYz3FV4vXwEQauDJlgJGxBPPmiUgcIx6U4qsAIsIvgFQqi9arlDPjhd7SM6EIsTrGxd62IjJmRrBHlVyE++h2fOq3kriH8PHP51gmIP6Oktfmd+I8swS0CDMpo/bPFSy2a6KoJMCattLaWch8BDCa+yDa49bY1AeSSzkGOHS07BTZMYj4HVmHSP4/Ts7BkJt5kBMWSweVt/B2NmtsCz/1D7Y14a9/XXzwbPD/Z+WK+SkyJ6zwhPzFdHRqsFb9Dc4oZR3/v
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 10:01:05AM -0800, Borislav Petkov wrote:
> On Thu, Dec 10, 2026 at 12:01:59PM +0000, Lorenzo Stoakes (ARM) wrote:
> > But to be fair, Chris has been doing review :)
>
> I don't mean Chris only - I'm hoping others will read it too and realize that
> the current situation is simply impossible to keep long-term.

I agree with you wholeheartedly, as somebody who does
disproportionately-more-review-than-most in mm, and who has been burned badly by
the AI slop wave, I'd like to see more of a balance.

But sloppers in general are not going to do that. They're not going to do
anything you want. They just need to be ignored, long-term, it's the only
solution.

'Write-only' developers need to step up though, especially now.

I already dropped my reviewerships because I simply don't have the bandwidth for
this any more, I know many people who've stepped back from review who used to it
more, it's really a time that people need to step up.

The silently relying on the 'usual suspects' to do the work thanklessly is just
not working any more.

--
Cheers, Lorenzo

