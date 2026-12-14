Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0C27606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gmmybB1X
Received: by kanga.kvack.org (Postfix)
	id 7A2186B05B2; Mon, 14 Dec 2026 13:48:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 755306B05B3; Mon, 14 Dec 2026 13:48:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 642706B05B7; Mon, 14 Dec 2026 13:48:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 38AD66B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:48:32 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id BC410A8B6B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:48:31 +0000 (UTC)
X-FDA: 85543474422.29.5157F46
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id C691B40007
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:48:29 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gmmybB1X;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of song@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=song@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797274110;
	b=ZdoO5N3K7wyp/QLDXJN2m8+1DMb50hOKhq/51D1q0IZBvXign4fbYzr+8p91OQM6vDIjvQ
	H3bPVSHRvlqjYpNRG9owkHuKCYiHpUZk2d+fO90vZkBqSTydrDou6M2UySyOXj38PDl1y8
	28WypVWf7MheWzCVly2Jdsq4Wkd/j4o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797274109;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=D5S/UeaOWwdAJeC3+Ib1QHXQ92ugkIZdM6m+WU9NnDM=;
	b=7cNKfakhGXHaWiKiiazEKFCvNdUGsjCe9kqo/pkQEGnwTJjbqdMDGLPC9c4v1SAdDMCkbI
	C+9voMkxMQl05F2hZei2QjQQktq1PA6YcIZnrIyHjtOpB7fTQtpVbWl2lIf7i+mCLt/BUK
	r1CqfhpoVJq8lqgrEZ1EUohNrws5xhU=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gmmybB1X;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of song@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=song@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EBEAB455ED
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:48:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D160B1F01570
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:48:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274108;
	bh=D5S/UeaOWwdAJeC3+Ib1QHXQ92ugkIZdM6m+WU9NnDM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gmmybB1XdjO8iN7NedPhLNa8MkV/62DgO4ytyCVpLqxd42Gixcw7xTemjoTQjDABX
	 EnCKPRMT7MvM18sGB3EDaFIWrAnixn+OyWvYSSoZeu1VRFMwrwmIwct66/lmdS4dmG
	 O382uUqMb7Bf5S191KVsKjs3zbb/LWDT5YAf8h4EpFZGBCZpH0ljJBzLFPuhTkJ4jh
	 Ci8LH3+Df78NuQgA7Q7BCuZ9Q+SesXcEG3YXT2NuVk33JkAXaHm7HV9AumX/x53Vs/
	 rZqDSidEnpazVWMtB8IZD7M7FgZ7kj6He95C4GrLprfduQWp7en4AWjCD0MkdLKx/u
	 OGFaHfPMpO7Ig==
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94c96db5e9aso130474285a.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:48:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFzHDNCn0OWK/1x7uBsItuV5/XSDgmmM/p7RmGMkn0u189DBQ/ejp6FrAhaRlUiutZL0bXU2jTKdA==@kvack.org
X-Gm-Message-State: APuU4Z+ZTnjcHFAH7cKap7M8DLsKCDW0or+wOti5bFujVa1Dhd3f6Ulf
	2RAxp+KFP5JRQjT4r58dNih70fY+TUspaFSoy4pz7Hse+FL0Z8Jn0b02LqkgvEccBTPrG/FkCz0
	SwR0SEPDNBcO2S69epFhnQfJWOa8z4DI=
X-Received: by 2002:a05:620a:470d:b0:944:dbd:8253 with SMTP id
 af79cd13be357-94afdeb2f9dmr1534340785a.59.1797274107442; Mon, 14 Dec 2026
 10:48:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208212023.2149318-1-song@kernel.org> <CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
In-Reply-To: <CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
From: Song Liu <song@kernel.org>
Date: Mon, 14 Dec 2026 10:48:15 -0800
X-Gmail-Original-Message-ID: <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com>
X-Gm-Features: Aa3M54ox9IkJoEbD2MuokoXFheEUfWjK0Ri2gVGrjvuR0lQMuXEWo_VUAoc42pM
Message-ID: <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com>
Subject: Re: [PATCH v4 00/31] Move notrace from inline to __always_inline
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org, 
	mhiramat@kernel.org, rostedt@goodmis.org
Cc: mark.rutland@arm.com, peterz@infradead.org, ojeda@kernel.org, 
	david.laight.linux@gmail.com, kernel-team@meta.com, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, x86@kernel.org, 
	Juergen Gross <jgross@suse.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org, 
	"Paul E. McKenney" <paulmck@kernel.org>, Frederic Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org, 
	Tejun Heo <tj@kernel.org>, Dennis Zhou <dennis@kernel.org>, Will Deacon <will@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	linux-arm-kernel@lists.infradead.org, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Christophe Leroy <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
	Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, loongarch@lists.linux.dev, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	linux-mips@vger.kernel.org, Yoshinori Sato <ysato@users.sourceforge.jp>, 
	Rich Felker <dalias@libc.org>, John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, linux-sh@vger.kernel.org, 
	Arnd Bergmann <arnd@arndb.de>, Guo Ren <guoren@kernel.org>, linux-csky@vger.kernel.org, 
	Michal Simek <monstr@monstr.eu>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, 
	linux-parisc@vger.kernel.org, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org, 
	Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, Marc Zyngier <maz@kernel.org>, 
	Anup Patel <anup@brainfault.org>, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: C691B40007
X-Stat-Signature: 41wscyhsq68a8qugom88rnctnwj61tar
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797274109-994929
X-HE-Meta: U2FsdGVkX19RqaIbIFf2tX96oQvDq9gvJ3EzPMWwV12NHY5I7Y4DSHhrUnk9YxrLZLXvV32QysSClT/j5lC7UMYTcdBZm8S/1BWU8pk8qvWxNJ/m9z7Wn6W4zVNScC501EznSDttjUWccug6IAtl/tMU+oY/X70vM1rXT6nEwNW+rSTlLwb0i3zbuZDb7jzuL0G8umGVI632Vv661c+oHhh7KUXHFYHg0r1b8fsC+txw9v27vxLFCjXVFXhSczly/B7FDLNReT1kj6Hbgz5HCcyY3VLa1pN4tbafO29KuNX23sjZoeC5Zged0hXqg8JE0cD7EYR56zOYWokvky6354de15ClH2Thw+2Mf+xT1YaNomHJaa0GkeObLFCGTCsNTafo1NNuBSBHc+vmsVmyAiKOviWTlAD26p6mz5XAZRM4XXNby35/qQganEPI7WRb1tGh365PKH0Sh2gqXJNDXZP1Jdjc3hDWsUga2duhvv3Lk5jR+3b0HPhCx0GTeCyFrj7i6YAG61Knceppec8rKD9ipHf9lLz6Usf6rZhwqpST1NaxjR5Fh9GAX2Fgj4zPJPA1/9vIp2Gg0rEJHgdE5xPTd3yDRvBQ0O0dke8cLfJOeS3oNTFKVCrXwVK1+N1WJFMmXG90Kwre0NruamoV6jUF4y5kvTbOZ9k6PWoJqEk2SeYqRyL4yYZT0yEZxJ40tWZ39yKQeHiZKRqj4i/JxN2GW0RC9BxuGn1JVC5QKxgzDLz6K5TJBvU1F8vhb6oxnQP8c0QgdjTQ6idH+ME2cmt8mujNox8UxfIL1vHotbpq4LTz0nygcziGvu0k3AQiaUJNmBqY5nGCD/pjEvFY4K9dG6W5XLcQw3VJOa5THI+xbVhi7DKAWu5JdZzrkQXAAoto13Xiuq8JD9VeEGVIleHqFq1T96+Fvrooba5ymw/Cif81kWJvn8CaDlZbY4G2CoYKUaizCjl6d8JTSag
 aAeUu7xn
 7NqBaX+Anyb2GgIjVqicM5LNjJPjNZG5luuyo2NdwaAvt5NeoOyNu4ARuqvsHmwhbJlsTBTloUIUkjnjI4NvGvtq5+4Qohuy1Kk9OErJ5Noe4cipuLTM7zmQnwrUYj/nD/ybq4AM8vGhYtID+yZ1iKA0980TWHb17DgfGjjV1+sbrjIY21LUpHuxQMcF4V/jZPL0lFkgkssq6XJ9epMEC+BMAjZ8lFnJ0frCKFXiYVJv3zalcYaIDTPBohjZ7Wqr1LQCAeG3iTgZ9HnVqRIFupdkvBol16rMBdjx5bGVuWmSXVQr6BmjL1r5HiGaNVudd39+556JXupnhq91dawBXeKvJiqRVWbUPbUuYsioz/ABdtU4K+BJxc6XKGWHJlmuq54rH60tJXhLOu2pqIcaYO5ViupOupfh+d91+Kk5n45VShaY0HG2A5TFFpNb2zeSxQendWdNVxMLo/cLYNePDrvxa48CMM7wcsW1e8N0/OoNaaUCPCVOVNyFKPvpcy4L4oPd6pWXwM2RrH2AGcldMNk6N+4lm4ocfytPTNTGqcI6JO/LhW6GONoNZlRwLk5Zyr4B1e38msamQv+9UykjUKTnUbaEMZHlMHHZ6h+J+wVAbULeyTbsoXoFxx6G3FdnOkKgiM3Ds1QdCKFxcWDUWzrwUXQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 11:24=E2=80=AFAM Song Liu <song@kernel.org> wrote:
>
> Hi Masami,
>
> Could you please review this version?
>
> Hi Steven,
>
> How should we proceed from here? We are already at 7.4-rc6. Shall
> we add this to linux-next soon?

Hi Steven and Masami,

Could you please share your thoughts on the plan for this work? If we
decide to delay the set, maybe we should land some of these
s/inline/__always_inline/ changes soon?

Thanks,
Song

