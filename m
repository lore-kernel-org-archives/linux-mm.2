Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E0C3606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 12:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MS+sXBBN
Received: by kanga.kvack.org (Postfix)
	id 5CC1D6B05B2; Mon,  7 Dec 2026 07:57:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 57C936B05B3; Mon,  7 Dec 2026 07:57:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 492F46B05B4; Mon,  7 Dec 2026 07:57:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2674B6B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 07:57:50 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9CE2080989
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:57:47 +0000 (UTC)
X-FDA: 85517188974.26.36808D1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 013FEA000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:57:45 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MS+sXBBN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796648266;
	b=TSEab+KeMcvZ9JsOGCDCVXU3tgmxySYOGTbKUHdKyut1E7/EJGZWLzp98HfBaItD88l6WY
	7B+Q3+b1E868627trE4PzPlIbXSsPas1UCeC29ei4dvrpo1ungXuafiGxknsAs2ZX7zVfE
	L9/bA0j370yiYQQlmti1MFl+gUSMtSI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796648266;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EIVFVhcoPffEJfc/VK5/ufX+dfn0FQatYTfbqphTtrU=;
	b=KLCGf2CBHyY7QO0L2diq93MgveC13skbIuKuqv15lsdJ+1euh60GeFvAn69YEbAG3mxWnG
	33fNXE6TbPOMsIliUNAy9nrnfoPUzeYoRd+ZR3hOpDAK4Aps0s/BwchfG0zFg0YG+ub+ih
	ep1P3etskvCc1uDDLThr2Ai+PaVVFHc=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MS+sXBBN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C820D60E4A;
	Mon,  7 Dec 2026 12:57:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 353EC1F00936;
	Mon,  7 Dec 2026 12:57:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648264;
	bh=EIVFVhcoPffEJfc/VK5/ufX+dfn0FQatYTfbqphTtrU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MS+sXBBNsQpa6chvOiqEXR/MjGl0hkv+6EIMOYr19ayVVJ1YS+/+tBCeA829NWy+M
	 RtPPY0u6KxfSA0k2g8ypKjuOc7WkEsHQ2s/H/Wqi2ZKs1FZrLASq9qLIQQRcMTxuwm
	 WQROw7idMt4LOaoqcU9a2XznhbcjQnpPPXk7fPBFwzHUWX+Pvc2cp8v5Bt04doVbYA
	 L8dh9AHiYFq+f7f1+yBFEo1BTO3WWsPanrPDb9jKp45eMOKXqi5uowJ/Yh/pBkoD+b
	 2ugJJyk4IrQySTFMgvKPAojyELuo0rd7DvAmZlIdcwNMaHB+PViMksknsiJazVkTEZ
	 OLDFi1lIVJxoA==
Message-ID: <sashiko-outbox-254074@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 28/29] docs: Include runfd kernel-doc in the
 userspace API manual
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: bpf@vger.kernel.org, linux-mm@kvack.org, linux-security-module@vger.kernel.org, "Aleksa
 Sarai" <aleksa@amutable.com>, "Alexander Mikhalitsyn" <alex@amutable.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Alexei Starovoitov" <ast@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko" <andrii@kernel.org>, "Andy
 Lutomirski" <luto@amacapital.net>, "Arnd Bergmann" <arnd@arndb.de>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Ben Segall" <bsegall@google.com>, "Christian
 Brauner" <brauner@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "David
 Hildenbrand" <david@kernel.org>, "David Howells" <dhowells@redhat.com>, "David
 Woodhouse" <dwmw2@infradead.org>, "Davidlohr Bueso" <dave@stgolabs.net>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Eric Biggers" <ebiggers@kernel.org>, "Georgia
 Garcia" <georgia.garcia@canonical.com>, "Giuseppe Scrivano" <giuseppe@scrivano.org>,
 =?utf-8?b?R8O8bnRoZXIgTm9hY2s=?= <gnoack@google.com>, "Hugh Dickins" <hughd@google.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Ingo Molnar" <mingo@redhat.com>, "James
 Morris" <jmorris@namei.org>, "Jan Kara" <jack@suse.cz>, "Jason Gunthorpe" <jgg@nvidia.com>, "Jeff
 Layton" <jlayton@kernel.org>, "Jiri Olsa" <jolsa@kernel.org>, "John
 Johansen" <john.johansen@canonical.com>, "Jonathan Corbet" <corbet@lwn.net>, "Josef
 Bacik" <josef@toxicpanda.com>, "Juri Lelli" <juri.lelli@redhat.com>, "Kees
 Cook" <kees@kernel.org>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "KP
 Singh" <kpsingh@kernel.org>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Lennart
 Poettering" <lennart@poettering.net>, "Liam R. Howlett" <liam@infradead.org>, "Manfred
 Spraul" <manfred@colorfullife.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Matt
 Bobrowski" <matt@bobrowski.net>, "Mel Gorman" <mgorman@suse.de>, "Michal
 Hocko" <mhocko@suse.com>, =?utf-8?b?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, "Mike
 Rapoport" <rppt@kernel.org>, "Neal Gompa" <neal@gompa.dev>, "Oleg Nesterov" <oleg@redhat.com>, "Paul
 Moore" <paul@paul-moore.com>, "Pavel Tikhomirov" <ptikhomirov@virtuozzo.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Serge Hallyn" <sergeh@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Stephen
 Smalley" <stephen.smalley.work@gmail.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Valentin
 Schneider" <vschneid@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Zygmunt Krynicki" <zygmunt.krynicki@canonical.com>
In-Reply-To: <20261207044042.3902629-29-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-29-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:57:41 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: m8gnetmx4kbmzfufra6hy3ewyxi77wff
X-Rspamd-Queue-Id: 013FEA000E
X-HE-Tag: 1796648265-324616
X-HE-Meta: U2FsdGVkX1/Ml+UnuqfBwaCdI8ASt8nBiVUUKt6PgEgsOzcHhIErhm0xSUFk8Hg+/jHfmzzlLVIA3qSQESeNWhuoJKhRPSU19Q+NCtIzfgMSlZ8PSRGq3H0NfmwVWt/D0LuJQFB72h6Dxy1gBlyA1BjTeGsRd4caWyfl4/r0RNKOIc8pPTWfgBInzA9yaLN1Z8EGTFNIPqCLOB8WG6JqfEzB8fx0iipz09LfrePSn2DTKtmTEMadBSuQI1LL6E9cyT6XXZ65XsBJfjgcRJJk2pHW0O6OFxdXtktxVLT9f1TEqYGjxY5Ydft/2wf/m7oWiQihZKOhi8oo/dKLhIUR4EpzFNU0PGJbno49PueP1k7CwbydG4X6fRS30tYCzkowqe232fVnlzt+u2bBysRrw1I4pQOdfZ4bBxxdHuGVA0gDaLGvSQZy8DV4wQRdhHgFp0hTEdtsNFPVgEnTimzdVkQITXy/IR0Ae9RXOONk8eut8pX2q11jI0J31aDK5aJ5C72YRlmIKg+XxwUgw9fi4InOY9090/39KBgwMoGXmESrajkH9jZUA45Ttg8g+8hVHKq8tFh3hm/1A/gcYPxvlpv4xfAGlJSboxhCmTPHTDy5iVtrVEDP2kaqEvOKlFiWMpZcdqhDK1vaM49luJ+d0908ZJSkU3MW4auOo3RJ+KJdpwGSN20pSsrXPAzaLiAgTCTK9S/YONBgTV2mA6RLIKGdsEwUDMe+pVduJjf9veyI6F6/ibT48O0+t2onrUIbYnjLG+PFNTzluQyxMNRoHMxmjLRnQp/wYNedet0ByzZyUz9mFnUXDwIK4lFl+KASbC4rgQICLdYGjvqnda6MlaDVdUD9760ZCgla5WMdwflEOCHv3lM9maSd1bt3Wnp1X4J1KP0h5pxqLZZdZECNGgrOVcLd9bfoiSBLgRzpuOdbIDP9PWMVby+dz36ewDFe7LgLnl1WC5T4Gvgu08I
 hQ76/xrk
 IbHWx+AsKrLyKn1zYccq4Zp9OVEd8JI7cufScYlQ1RtmGDSdcg2eINZeP/OrYSf1aGTIUBjArTjNwAZBLwxC8m5uf0Imog2/60lUEPseZ6vhN+4GbnhAAwy6Ej9duxilVirrsUP9WQGmO4msfjikjxgE4jfq6tkKZ/wiCuZG8M+tTyv8u94xqXX8dbwMGr1nk4yh587kiBGLAba+mcMkuUVPjC9AYqiFBx8dxJpa6ouAj0jxJIQgTQHDVcZ8bh6cbgrpwonpghjEugiFNG5aPBMKtEiP1C13ty0ft361G0+dP5Ka0nDGQtgXVtCwZ0JIdGmQPG2EzUvmMBnynPUBaJROFHI6kW61PE8v71Y7yuQya8K4/gaQujK4iyelMULVVsiTXNbSHDT5IrSXwDOZx4TSwHkWtIei62wmJSlfbOX0Mq0wi0QXVcbW1Ath9YDOE4ONKMq78BsPtgti3hq8G6TCVGvWu31LXl2uUlDVogNqqmn8+RKlnEtL638JFKCCjs2vbVKj/jVbeyhpUna7IB+EEGtUS0+2m02EcdncHCARz87sPY/9sa5DxXrsaa5W0CLUOzmyB0pxFh32Vw5nglfXV+1E13gOYVOc9LfnuePMA9sefL9zeADY0m/erH9ilTD8JeeO1kq48ZO+b8m4v8Uw6EQZi0+EjcY12NR7fnMHZTVMxf9pxXbPHHKJeKjPNk0DL7L+kzGW5G248X/vnFv9SD3bVoOS7BwbW+492NF4VxTo5CxGVhlqF7M1LOW51HngTzUEmqQ52D7AEmEKyTiNdlGCXQqGsQ1shubrSwufcLeeXN9N2YbNKtZ70h0h2+W0XFedwMm9aj9IlQk/UNp8jtu2rF/X55vllyvT6eT+J9x0eoAkskRKyPM9XbExp72Pb
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] docs: runfd.rst misstates fsmount() errno for FSMOUNT_NAMESPACE
- [Low] docs: runfd uAPI manual embeds kernel-private enum runfd_state
--

commit 1495de2b72c2197876258c262b40c474ea1a17a9
Author: Jarkko Sakkinen <jarkko@kernel.org>

docs: Include runfd kernel-doc in the userspace API manual

This patch adds a runfd userspace API documentation page with an example
program, pulls in the existing runfd kernel-doc, and links it from the
userspace API index.

> diff --git a/Documentation/userspace-api/runfd.rst b/Documentation/usersp=
ace-api/runfd.rst
> new file mode 100644
> index 0000000000000..a00f8b29a7046
> --- /dev/null
> +++ b/Documentation/userspace-api/runfd.rst

[ ... ]

> +fsmount(2) on a bound context works as follows:
> +
> +- The caller must have ``CAP_SYS_ADMIN`` in the user namespace of the
> +  context.
> +- ``FSMOUNT_NAMESPACE`` is rejected with ``-EINVAL``.

[Severity: Low]
Does fsmount() always reject FSMOUNT_NAMESPACE with -EINVAL on a bound
context?

In fs/namespace.c, SYSCALL_DEFINE3(fsmount) checks CAP_SYS_ADMIN in
current_user_ns() when FSMOUNT_NAMESPACE is set and returns -EPERM before
inspecting fc->run_bound.  Unprivileged callers therefore see -EPERM
rather than -EINVAL.

[ ... ]

> +Lifecycle states
> +----------------
> +
> +.. kernel-doc:: kernel/runfd.c
> +   :identifiers: runfd_state

[Severity: Low]
Should the uAPI reference section pull in enum runfd_state from
kernel/runfd.c?

enum runfd_state is private to kernel/runfd.c rather than exported in
include/uapi/linux/runfd.h, and its kernel-doc references kernel-internal
copy_process().  Publishing it under API reference can mislead userspace
developers into treating it as an exported uAPI type.

The conceptual lifecycle states are already documented in the Lifecycle
section above.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D28

