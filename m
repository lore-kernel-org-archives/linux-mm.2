Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5651609646A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 17:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8b6o3V2
Received: by kanga.kvack.org (Postfix)
	id C0E0A6B05B5; Mon, 21 Dec 2026 12:30:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B98086B05B6; Mon, 21 Dec 2026 12:30:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A38A46B05B7; Mon, 21 Dec 2026 12:30:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 7F2E76B05B5
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 12:30:02 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C19BFC07DB
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 17:30:01 +0000 (UTC)
X-FDA: 85568678202.17.C6C864C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 2514A180010
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 17:29:59 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N8b6o3V2;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797874200;
	b=tAis+ltBxSLoG2JNDmzvFYu/z4IkN613TrxqXJvyQ8olpJ/5VrsfKq9D+0G+gLETRM5oMG
	L9r7CZJ/SuK17pd+Br0jujtEgH5ie8nzQH4Mv4obVnX1iDdVfq14l2PHgsn7l3uhRZ4zWV
	C1oC8FEYxye/qAx5tygAO6SePf4avgw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797874200;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=G59JZMReQhlB1vl4+iWUY0vepKippI75zxMbflgRD7k=;
	b=qLrbNVDi8suDXR0dNStTXF1/JjfDMdz1X03M+dYccu3+2vFFqee5obrSYzP/ITlgakUBcu
	AS4E/ojo/HUv/13u5HBo2g7a7lGgZ8wjhDElgmI0nvFk1P1AD4DFDbIgqFczX7vrPZK9gq
	xux+XytPtPnUD/1pQnpnKdjofkKmBuw=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N8b6o3V2;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CCC6362480;
	Mon, 21 Dec 2026 17:29:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 565F61F000DA;
	Mon, 21 Dec 2026 17:29:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874198;
	bh=G59JZMReQhlB1vl4+iWUY0vepKippI75zxMbflgRD7k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N8b6o3V2HvePCKv8wlWfZcq3YRhyK1QOFtVdQtz+To3u49pfgV79nFg8hjCs5IYXc
	 fk0s4GboAqyaCdAMEim8Nf6SAvpIofF4edLFY2yag5YJmyI3issp0JOZEzp9SQB09+
	 QI7vIuzBbhqJWFYgqkBGwfCmwFqbyG69Mw0yVgvh/J4ogdkG77yvUu+HZmzecVS25G
	 tcY82Xk8bYQ/zv/AC69Ha0rsyJXr67bfRKjx/OqBScI+i0Vv4VJySdemYvdPK6hO4x
	 EghGagAzzKliWFkXK55g4zj+bTIYCP8If3bPViP0PMCZxzo3QUlhDi0sNO61gF4kWN
	 LgsPIRgCfeH3Q==
Message-ID: <sashiko-outbox-282073@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/5] mm/mseal: seal system mappings in
 __install_special_mapping()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Andrew Morton" <akpm@linux-foundation.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Lorenzo Stoakes" <ljs@kernel.org>
Cc: "Jeff Xu" <jeffxu@google.com>, "David Hildenbrand" <david@kernel.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Jann Horn" <jannh@google.com>, "Pedro Falcato" <pfalcato@suse.de>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Kees Cook" <kees@kernel.org>, "Andrey Vagin" <avagin@gmail.com>, "Alexander
 Mikhalitsyn" <alexander@mihalicyn.com>, "Shuah Khan" <shuah@kernel.org>, "Oleg
 Nesterov" <oleg@redhat.com>, "Masami Hiramatsu" <mhiramat@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Jiri Olsa" <jolsa@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, "H.
 Peter Anvin" <hpa@zytor.com>, "Andy Lutomirski" <luto@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Huacai Chen" <chenhuacai@kernel.org>, "WANG
 Xuerui" <kernel@xen0n.name>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre
 Ghiti" <alex@ghiti.fr>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Sven Schnelle" <svens@linux.ibm.com>, "Vincenzo
 Frascino" <vincenzo.frascino@arm.com>, "Paul Moore" <paul@paul-moore.com>, "James
 Morris" <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Randy Dunlap" <rdunlap@infradead.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org, x86@kernel.org, linux-s390@vger.kernel.org, kernel-team@meta.com, "Jiri
 Olsa" <olsajiri@gmail.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Mark
 Brown" <broonie@kernel.org>
In-Reply-To: <212de1ec48fba19e9e4ecad374fd2fdbe263ec7d.1797787473.git.chris@chrisdown.name>
References: <cover.1797787473.git.chris@chrisdown.name>
 <212de1ec48fba19e9e4ecad374fd2fdbe263ec7d.1797787473.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 17:29:56 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 2514A180010
X-Rspam-User:
X-Stat-Signature: pqceu4fk86gxyenrrqj7g8crdij1srdi
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797874199-600477
X-HE-Meta: U2FsdGVkX1/tNFEwJYrPk30qsuFvPvZ2wz62NnQ9CkCvhowsvVsG0cxJexWk7gxN7Fr2knrBn80KHlqyY54m2nsKg0/AVFRIuaZvL4+mdyxGh0s6UxieiEFILmzGig9+doEBLvIVvy/DkdEQ7kwQaiIxv58WMHRnbK1OLaxWBqdrrBZRoRHmsj6Uh4SEsw9mDqW3b2H9fIwVkw94TlJ2jPzzv9mC/GSzSyYTU61SVhkhiL3vCWXElt2vAuGUwyw/CoHn6HBkz8bC7tDw9XKS0Oc95p4JwvcWnHQv2kbk/ZobSwAaK8Ui+E6csyD3XiF8RwZtr2RTT3HJ8vmclKqU1ASFA7sal7jcj2msQbeN33hTl7/oMe0vTZjEqeUIFVp7tFH0VI1ojh1n/dCTMsDCRvbhy5W0COknFKMjDrOOr0FEFdI6Q7mImPEB98nJFj9Px2Qnvuv4Z9DBFCP4KOKTyrkCgn7UwuATn7X8RyQ2474x666aaE+WvQHwcFuZHBsQN04NGdh4bqh96eh/2RxxsFm+zA96cVkf9Sz2aZdrkrEi6HlvLYOQLo7jh32qM6L171rTiOI5+gQ+QvkY/Rub7Y+aEBOh2tJKXZ0rxgfQU2APPa0OClDPQ0CEoUX9PRisqVni3qxlfSJ5u+pSAZsFDNqgLYP5DYookfVnfTG+nF1jkhJuYXgud+/xz7pRX1+cWEGyj9/zj9wi9KL+zaQjUfiWctxmZDZIjd7c6zebo48L+pV3d06DvNcijwzrIj87fqGk15wKFUsuU1sEmNyfGzjJBuHp9aKNe+3USVTjKe9UpNH9mTTvzv1eVdwwQdxJqFCMHVTg8lltOBxChkTe0wPtte8jKmZKPhPu/jrRTzfp0wPcb/mOCcbESZJsZH2pzOb4H4bzZpY30ClTh3LJbsl8xY5FGbQgzS4x2Af2Or0HFchgfAeTh+B78TyqEHzFD3nMFA1cJW17ltpn3XQ
 Mod0U/OJ
 hVRjtvjWEjMeW1RfPiRZPcghqIuXUg8q07MV4KAmlFGXgV7kKSgeamooVb4ZJXDJ5njmqKJ2pfr4kdKie8uxk5HnzFFsrFaKdcxQdyAZY2ILFfpcj3/ZZonRtR+Cxo3jNhEpDhAUC8dsOdOBiho0uAvozblre9Xi1fC/BXZLBsuIwYwhT4Spot6Gn9whJ/QpctMZY7XpND4f8akIQviuvKh+ofsBACrKWutSPN8gr5ukOjAhY2roM7QjIz5OZx/NmFJLGRk9ymZpEXSk8zB/ZyCfMI5/wTFW8BZ0RabfWtNKEHeuK1n6GxoUOC1OE1VkeH2noUskR1bssfZw1Yjmt+nKAK+qfeM+mT4AxC0lREiCCepgEdJ5V34TgyW+1aseUTuOV4tIdQtpLimibMkYHxUcX/YboNU12PbEsaD+Mg3BeO7XqXqGt4ZGODKOTveYYufxWjVjPOgG5n+x513v+usbAesNkwlgTm4HjpribcfleaMoA5vwto8oRf3+ZZQLHrTap2f5MvE/fZZJR1zmKJnKFteYxMXqfboUZiNYG2cQQCFzAGWHjy3fMFB8nXgmVEVnytEwGAdG5olIhmxtl4cEypMzji+o71qRu7xHCm9R2UYmbvG3WWHk898xiiIJi8NetoUT8jmg8jHicPaw6xXuqMLJFcunBg7Wpyu4iqBQm98xtJzvTL6P2EMtFQTDdGtRq5XOzNDlVD9yclMsK+WMA8iB+EtNBGw1plVj2Q3K63Q+/YCfAjFykQ/yt71DIICDUP21r2jlvgckbkVZko+kjSHVEbBe7TqNe
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: __install_special_mapping() passes 64-bit VMA_SEALED_BIT on
  32-bit
--

commit 2ac592477e30d204750d79657260ba50a346d585
Author: Chris Down <chris@chrisdown.name>

mm/mseal: seal system mappings in __install_special_mapping()

This commit moves system mapping sealing into __install_special_mapping()
using a new mseal_system_mappings() helper, and adds a no_seal flag to
struct vm_special_mapping so the x86 uprobe trampoline remains unsealed.

> diff --git a/mm/vma.c b/mm/vma.c
> index da7f3b077007c..d433b73252fa0 100644
> --- a/mm/vma.c
> +++ b/mm/vma.c

[ ... ]

> @@ -3718,6 +3718,8 @@ struct vm_area_struct *__install_special_mapping(
> =20
>  	vma_flags_set_mask(&vma_flags, mm->def_vma_flags);
>  	vma_flags_set(&vma_flags, VMA_DONTEXPAND_BIT);
> +	if (mseal_system_mappings() && !no_seal)
> +		vma_flags_set(&vma_flags, VMA_SEALED_BIT);
>  	if (pgtable_supports_soft_dirty())
>  		vma_flags_set(&vma_flags, VMA_SOFTDIRTY_BIT);
>  	vma_flags_clear_mask(&vma_flags, VMA_LOCKED_MASK);

[Severity: Low]
Can passing VMA_SEALED_BIT to vma_flags_set() here cause an out-of-bounds
bitmap access on 32-bit builds?

mm/vma.c is built on 32-bit CONFIG_MMU kernels where vma_flags_t is one
32-bit word, while VMA_SEALED_BIT is bit 42.  Because
mseal_system_mappings() is static inline, mk_vma_flags(VMA_SEALED_BIT) is
instantiated on 32-bit and indexes one word past flags.__vma_flags.

Although CONFIG_MSEAL_SYSTEM_MAPPINGS depends on 64BIT so the branch is
dead at runtime, this violates the mk_vma_flags() bounds contract and can
trigger -Warray-bounds warnings or static-analysis failures on 32-bit.

Defining a CONFIG_64BIT-gated VMA_SEALED mask (falling back to
EMPTY_VMA_FLAGS on 32-bit, like VMA_DROPPABLE) and using
vma_flags_set_mask() would avoid passing bit 42 to mk_vma_flags().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797787473.gi=
t.chris@chrisdown.name?part=3D3

