Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67985606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 02:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=MDtJfJNN
Received: by kanga.kvack.org (Postfix)
	id 1A69C6B00EF; Wed,  2 Dec 2026 21:23:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 131186B05B1; Wed,  2 Dec 2026 21:23:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F13706B05B6; Wed,  2 Dec 2026 21:23:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7400C6B00EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:23:13 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id F1B23120543
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:23:12 +0000 (UTC)
X-FDA: 85501074624.19.5BF1FF8
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	by imf09.hostedemail.com (Postfix) with ESMTP id 9C32414000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:23:10 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=paul-moore.com header.s=google header.b=MDtJfJNN;
	dmarc=pass (policy=none) header.from=paul-moore.com;
	spf=pass (imf09.hostedemail.com: domain of paul@paul-moore.com designates 209.85.215.179 as permitted sender) smtp.mailfrom=paul@paul-moore.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796264591;
	b=N9PBa6qkePjWDda93+5Dvo9LbhHIGaCFHWQrzAv2XH1w5qIGaKapvGQ8jBT2AKIT2jpuUi
	1ellzZCu5+xm8xCS5yIFzLpBUTgPP7pFzJBpd/OIuua2HVutrAzGsZzkf/op6yVt88JDRH
	Wx0nINms+mTVvuaC9JOEV3Mtik1dq7I=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796264591;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zaNNDxXsxGcas7ARN9KCibQuTRQbkCxCnqgXJ6J0YRk=;
	b=Qs8Wr7Hq8r7+2cgOdkcU7CX95c/2+NIhtVj73yrqjfIzlBM4ASUhCSIV44Yq9g3EW1c8Aj
	pUlXHI9fr2PQ3dzkWySV9NO7M0qq3ovuPYgkWtP4S+1ggZporewaGJG/e7lKWL8mm9iiZI
	dpxJ+24aR62EwC/GpsW/CEqoVw+7YMI=
ARC-Authentication-Results: i=2;
	imf09.hostedemail.com;
	dkim=pass header.d=paul-moore.com header.s=google header.b=MDtJfJNN;
	dmarc=pass (policy=none) header.from=paul-moore.com;
	spf=pass (imf09.hostedemail.com: domain of paul@paul-moore.com designates 209.85.215.179 as permitted sender) smtp.mailfrom=paul@paul-moore.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ccca948203aso9520557a12.3
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 18:23:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796264589; cv=none;
        d=google.com; s=arc-20260327;
        b=ryq7WiPFVRgZB9qHC5gKMQEUujcQoc5rlCbZfSwK11YKvRbuID7F5PQ8yKarL7CnJ+
         aEhydRBK7UN2dH+unGqT3E6dLAQQPfaBJ1aqbuyZvR58f9BPDXdbuj5l3UIBZ2kmfsKi
         LB5ymxxtYrHu4r9S6Y00s4ejOxu/cgSTeqabi6pGrWMs6FAHIWuaka5n2Es8tFqciXem
         /La1BAj+LMPACt1p/88/JpFSPHWbzQwvzW+GG0xKPzh1pKepA7UNNUJzUozSHL0x0Wrs
         dXZoyQl1899xcAdbjtiWOQcUeL717RNBHbXGAkyonLtspDOzd5KVmjtECUHc+pbxMwH+
         aqpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zaNNDxXsxGcas7ARN9KCibQuTRQbkCxCnqgXJ6J0YRk=;
        fh=bOzmbx56FqN5Gr7OLN4gRcSgcHPCvTivHUbhZFQwnIs=;
        b=eTnWdCdTJsKkyiv/rScFgzaTvQpBjbdVUApA6RnTBFkQK+nLYup5X3sId+GF3uXGEJ
         GMVew+wIxVS0A9+6z2S6CakYWcRdNmL33lBXk3G98B29ikHe6Gnmgw5KaS63ja+LgrA0
         /KzgCqUUr+0WrICxe6AT1MqKhxj795E0/t2kbukhVzgU2IBfmcUELHUVa2mBKl1NUWt3
         qqtCw8K/CGa0ytLKdkwYg0C7Ht1TTJuXlr0YF8deiH8mmTgHHORivbRFXAn9CS7fbySv
         +HCCIHkBdEalPMMyXGrmbTppi0qHWD7LdS3YZB2QxN2b7+R80RkLHaOxqS7Uk8pcctSs
         lPVg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796264589; x=1796869389; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zaNNDxXsxGcas7ARN9KCibQuTRQbkCxCnqgXJ6J0YRk=;
        b=MDtJfJNNLvV3rBi8khoKs4ZUXYm1M9MJ41czlBaQ2hvNVeBgwS+N30o9J7DSW4HanS
         mAzSAmDrTTaQZu4AjMtwcYkSdlDR/COHs/UjKHEU9jAZLebIPX2ZceVn5doK2p0Y1MaS
         VyxUlf2COkeDbZdBmunhxqUm5I3F2WR+6Yu8uSy5hiP0AKoOnDo7+vEeofUKgokfZIY/
         4eUccjG7IslPoushj6MGp2AxmnfNSbcV18H05aOQyfImKNv0u37J8rkFkc4un2YmM5hh
         BUl2al+TbofhPheSCahNlVUvjkKILM6uYcEf22ooln57o+9FhMchQ/82OHQw2W+cGJb3
         e9IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264589; x=1796869389;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zaNNDxXsxGcas7ARN9KCibQuTRQbkCxCnqgXJ6J0YRk=;
        b=BFws1YEkNnPjVfeMam8QKKJXiBEi2QTxyZytU2N3J3zTcxPHnNCJtVfEX0Hj/r6bGh
         JgWa29HN3Z0GlulcopKOgBWG+pIgKMJqNJhqUsk97EeYy9Rd7I74emsQVxFalvYSC63n
         INDVpeev+bnos8aRxaVHpGWm88VuPP823UpiBIq0Qg7eNdYujUauT2aeKuUd4F0JWuz2
         Y38s/ZBJqCMS/OpcCcDqzJ9bunuWxjJk71TIqQJC9eK8RUqWDo4nGpcTqSQZRudVVqDP
         uj21fGhnLnwGFV8zIWNQTj1qEq5iy8JOy2vsqepDr4ZzMVyM5+IahwzeBG3UapcI3175
         nMhQ==
X-Forwarded-Encrypted: i=1; AL+hErEg4VFa/ipT45qkpT/QdTLtwZfdd/FNgEeJLupikh79/Zo3RAWTq1EB6B0TmiL7DHBdwtK/pl/ClA==@kvack.org
X-Gm-Message-State: APuU4Z9e/u+rL7FtfiHtW2HGNWvNIiaAuLDD/ThM48zaBLs2PSx9Uup2
	Vra6TBLXms7B5yPxt9AisiFj0786ZZA7wQnhuNelmka+xRSYzrU+Vu4Q+M9+k2IdidTfj+Gma9/
	5D3fxqwiuJBSN2KEhDtLwhysgPoQFwb1YZ9FUJNug
X-Gm-Gg: AZFdTZeIfqAVIMRsyBTnm4EnJFRgF9bmLfQvD1ZkRTCeocSUTo/vb1FBcFkxB+1Z9PH
	pztE4evNeNUZgaALnzk/AUYO5HHjx4bb7WmqDOKt0yWJh9M9yQEHT5vla9QY1q09N/lEi3vM58V
	ofhnkbafsJG5PcWypBdpCCGUmvwJiwsRPLmNMvd5sfgm0QzT0NlWtyjGq27a3UCjMb8cCVlEe48
	NEOmtIsTr3TZyUxfGdUBEeMwel4+Z8rgQRxjVoqlP5S/3dzIUBzjiCDoehRN2fX8okDBTnoEDBT
	M29eX2xmy1Pvo7/TbUEsZXAuOriOozDqJsC5uYtBQbpe+oKsfETqI4JMvM1zITETOReRPw0NKWv
	qpD8z1JJWLdSQfs9N2QONYzNSmwMC6w1/Lh55it9P72xdZ4gsA3LFHY/iKH6XTkdpk29K0w==
X-Received: by 2002:a17:90b:578b:b0:3b5:a3:4433 with SMTP id
 98e67ed59e1d1-3b500a3463bmr27000421a91.34.1796264589301; Wed, 02 Dec 2026
 18:23:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260907-selinux-pokemem-v3-0-0bafbaeafe50@google.com>
In-Reply-To: <20260907-selinux-pokemem-v3-0-0bafbaeafe50@google.com>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 2 Dec 2026 21:22:57 -0500
X-Gm-Features: Aa3M54r7IY8HxspoSwcxwV9DbKR7nom8AL02p45wk7bOUpe1xivT_Vnvb9JjAXI
Message-ID: <CAHC9VhQ=YAVmtidQXU9PE5nx85txy3ERQHMZjUGC4Ug6pjEH1A@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] proc,security,selinux: let SELinux block
 FOLL_FORCE for /proc/self/mem
To: Jann Horn <jannh@google.com>
Cc: James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, Jeff Xu <jeffxu@google.com>, 
	=?UTF-8?Q?Thi=C3=A9baud_Weksteen?= <tweek@google.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org, linux-security-module@vger.kernel.org, 
	Ondrej Mosnacek <omosnace@redhat.com>, selinux@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, Pedro Falcato <pfalcato@suse.de>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Stat-Signature: t8nhxu4r98m4ejc95je4jpqc6iiadwbe
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 9C32414000B
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796264590-657975
X-HE-Meta: U2FsdGVkX1/0L2RrUEK1fYmFf7SkP0KGHmRcejt5CjgBbayE7kQ4tqq8dO8/qhdg8VjrKShi2TtgUt2d++ks7DQoiMBDjqUxJEh82u0h+Pr9J97zy/wQmmwEfHs+zojKWGiaQNs19yjE4A7SIiNVMIRT7whHEuWLWu8BY+0ruW1ubcejqIVUgBA0cwfFFrLMVsxIg99JuXzEFVBBpLsE0DTyV+cG5gaf/ExdjSUvqQ/Y5c8GXAD3BYRiUQFJuk+Pd/EBWyh2O5xEfeIEdO4VaskV9vUhTUo+B/GYoe8DPNNosVJrwky/JaFlaVHtTUU/k4tKTWpuQgHL4lsP21UI4FlK7jY/uxRSAOEb35IYbWzeDa00RtHfUbr6TvVPjsVhzGdG1QmA/1AQ11PuymeHP18e1j8gInHUwcPHgSOu7BMwq3izax/oX7jnaOhz/IDe5PYuCyQzkUSseWxzymcjonv8CkAB/L0loeAxExC6wAUj3c5hhWgNW1EhxmD3AkGgO0pG/00wYrVkXRD6FPZxv/stptieizcT6EB3cZZSReWoJ4elD/f3VAM9TDl+Cjf/l89IQF0o0oj6FJ3wVL7rBo3RR0ogogUUZanZTv5t83daAxTcZ6KlHed1PmzMq/TPh3EYjeetIB4H9aW2whRvPFmarqgzQ4TuBr6qNu76HfwdPn4C/K5v8vsH9JIg6d7P+r5dVh9oXuxENM1qbPKz/NLdSLYFXHdLVk849Q7S5OjPkA7OegBEtrvgiMLkdBS6hbSQzuUKlYHuvvRg7n2nYS7Z4KNG23XWdWszoa/284o7m0YFYCTjBXCBC938OXoSn7ajQ///dp4eweZQHc0Ie9o7JRSeS9g9jxRbowU091bmgXBs/eB6nYdH5xzdlZvQiAb02ImRwJxrNs2Ux54e19Ggv/2Ojdxea4jiOiVZGhPYZ2Mix6kYJrhPgKphyDMRyf0LqfrtZi8K8QLXkB/
 7Ckm6Jeo
 7ZK8vaDHynTA3vAc9yvdPJVi8tMeGvanTzklpq7Iq/WpfePdDNOm3sn/EsvUkYrXts0xbKYNTI+7KifRJwAbIgbgn7gm2A2fj61hPJvXrtdrH1vvh6efjdWLUb+AeOt1fIT42L7tlIdzLKBGosfAfAX2v6XzLtJf0jgZ4iZZD/AlbQYzpyZh230vzfBMsftFitZZ9Mu7UuxrTF/M13kKDc+p/Fj6LO/E4QZlmTr9m/DflKNDrPBn91ZF/3lH+G+Zqyn0uUaAHCM3tkgAzPPvwVesa6Z8iq+b7zymfq4NQYynQ7foavOH3w33EQcQHmXGut93mK7lYROtIMqivEQhOL9AJFfqNpW3+v9cZrD+iOJlz+KNY+raBVvJ7iik3Kc5cnvESwjGadY86E6ZikGwrDuSwPrE1XinVlhfM56RLNKvvlQWlb3MqZ5dAUqab+cL7uHPXWkmGhEGifvLP5STvJJr1XvDLBKDj26uQchMiTJ8fxrP5MkjPWYVo6DFGV77RlZLLFgLU1NglUOJ8JPv+IsNoTLG6ri5UoIpPxJzc8Oqfo+hT8LXBFYwsA8cQUMcfaoaSrBZR06F8vjQ3VlgyBBMFBEEeqiEdyMaxPdL7r5hxfwNnFEDb7xZMyfnBPqj/IsLExs6p7ZtEP1UInXk9qCRcsrytOeOk+RVMKGUk0dc6lBpl7Q0gfeSQ9tzsAmXaYlsvvzKPSc7eT5dkF9qi61HX6FCKS4fJ5qQ11rxNsbZJbWytGZJ2RFxYx1dKE/VYc0oh5WxSVPwAC3v0er39OaqGgwUfyLpHjn7CDoSINv5xCJxAZVPlArc/kjvoYIGVNBF6FDXN3DAJ5N3SRVEw51n20ouXvoz3bYhPJQwIvwMlSQO/fcxQN7pOog==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Sep 7, 2026 at 5:00=E2=80=AFPM Jann Horn <jannh@google.com> wrote:
>
> The goal of this series is to let SELinux prevent the use of FOLL_FORCE
> when a process writes into /proc/self/mem and the system is configured
> with PROC_MEM_FORCE_ALWAYS (which used to be the default behavior, and
> is still used by current Android devices).
>
> Android has SELinux policy that attempts to ensure that only trusted
> code can be mapped as executable in several system processes, but this
> protection can currently be bypassed by writing into /proc/self/mem.
>
> I wrote this series after discussion with Android security folks about
> the state of proc_mem_foll_force() restrictions on Android.
>
> I'm sending this to:
>
>  - maintainers for LSM hooks
>  - maintainers for SELinux
>  - maintainers for VFS (because I think they generally own procfs?)
>  - some MM folks just as FYI since this touches GUP usage
>  - the Android folks I talked to about this
>
> I think this should probably go through either the VFS tree or the
> LSM tree.
>
> The motivation for this series is that Project Zero managed to write a
> remote exploit for Google Pixel partly because of /proc/self/mem, see
> <https://projectzero.google/2026/01/pixel-0-click-part-1.html#whats-the-p=
lan-seth-and-jann>.
>
> Signed-off-by: Jann Horn <jannh@google.com>
> ---
> Changes in v3:
> - pass opened_by_owner as boolean flag (Christian, Paul)
> - call security hook independent of kernel config
> - documentation changes (mainly to adjust for changes above or suggested =
by Paul)
> - add acks
> - Link to v2: https://patch.msgid.link/20260825-selinux-pokemem-v2-0-b46b=
c64916d8@google.com
>
> Changes in v2:
> - change SELinux hook to only check PROCESS__PTRACE (Stephen Smalley)
> - rename ->introspection to ->opened_by_owner (David Hildenbrand)
> - rename introspect_mem_foll_force hook to mem_foll_force_opened_by_owner
> - improve comments
> - add ack/review trailers
> - Link to v1: https://patch.msgid.link/20260818-selinux-pokemem-v1-0-90cd=
2357ee05@google.com
>
> ---
> Jann Horn (3):
>       proc: refactor /proc/$pid/mem to use struct as private_data
>       proc: query LSMs for introspective mem access (if PROC_MEM_FORCE_AL=
WAYS)
>       selinux: require PROCESS__PTRACE for FOLL_FORCE introspection
>
>  fs/proc/base.c                | 43 +++++++++++++++++++++++++++++++++++++=
+-----
>  include/linux/lsm_hook_defs.h |  1 +
>  include/linux/security.h      |  7 +++++++
>  security/security.c           | 25 +++++++++++++++++++++++++
>  security/selinux/hooks.c      | 31 +++++++++++++++++++++++++++++++
>  5 files changed, 102 insertions(+), 5 deletions(-)

While working through a patchwork queue I ran into this patchset
again, which caused me to double check Linus' tree and linux-next for
the patches.  Somewhat surprisingly, I didn't see them.  I'm guessing
this was a misunderstanding as last I saw Christian had merged them
into a topic branch for v7.4, I argued that was premature as I hadn't
ACK'd the LSM bits (Stephen had ACK'd the SELinux bits), and there was
no real resolution in the thread.  Since I didn't hear otherwise from
Christian, I assumed he was still planning to send the patch for v7.4,
but apparently that wasn't the case.

Regardless, not wanting to lose these patches I pulled the first two
patches from Christian's topic branch (the procfs refactor and the LSM
hook addition) complete with his sign-off, forward ported them to
v7.4-rc1, merged the SELinux patch on top of those into a new topic
branch for v7.5, and did some basic smoke tests tonight (everything
looked okay to me).  The three patches are in the
lsm/topic-7.5-03-lsm_foll_force branch and unless I hear an objection
from someone, I'll plan to send these up to Linus during the next
merge window.

https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/lsm.git/log/?h=3Dto=
pic-7.5-03-lsm_foll_force

--=20
paul-moore.com

