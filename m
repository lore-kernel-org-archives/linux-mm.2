Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 22E62606A327
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 20:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jQrSL/Zn
Received: by kanga.kvack.org (Postfix)
	id D89926B05B1; Fri, 11 Dec 2026 15:07:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D3B5D6B05B2; Fri, 11 Dec 2026 15:07:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C503B6B05B3; Fri, 11 Dec 2026 15:07:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8FA4F6B05B1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:07:49 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 1CAFB16039F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:07:49 +0000 (UTC)
X-FDA: 85532787858.05.4098769
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	by imf19.hostedemail.com (Postfix) with ESMTP id 0F2FA1A0019
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:07:46 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="jQrSL/Zn";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of bgardon@google.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=bgardon@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797019667;
	b=hM6T8DnIzs8dgMqquH2m4vFtLcvtkif/VJD1kGpm84px+dC5uFXBXSlH6Hom8A4+8VgvUJ
	2pvzYzCdGyxjq+cd78XLSFcK/CE5yKqscSHp1BdwRMjiExqThQd5JS6rxXWp3K9ntXhW2k
	f6DwB3fBOis4EObthIvtWHYuunAAt/g=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797019667;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+i8hxMDge5YvxwqUimcS5y5YjJ/9YZInYVD3yw7tflo=;
	b=8WzRqnniU+UeXBBn3qd6mZUeiPUKLjQ+icmZZAH31C39zU3M8KXPrUUDmVZd6n/XSkD+3C
	zEEp8BCCLX3MdHriYjH37h+Odyrk9E9LtOoz3JRGJodAewE42gu9DoI27LIaBIstXVurt/
	AkMcuZ5SeY74lhrqaQ9oMSBgrxd5Fb8=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="jQrSL/Zn";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of bgardon@google.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=bgardon@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so5085725e9.2
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:07:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797019665; cv=none;
        d=google.com; s=arc-20260327;
        b=X3Jj5ARtYRk0GE0cdMPNkhuujqtTnmQYB1XJ/LvuO6lnJ7Ysjzd1lnh3wEfdyqGCiF
         4e7WgzzmkvafhGdyb5JTk248n+BSZ68QBeLV1SHb3lsPfA13DvvklrWtEjS68Cw1rEIz
         kE48Yttc1B3b5aJdmXWjTLomuYhFvxzaNFBqZpHHAfqGFj6ZyNMAFGFyX4NmnIx9tXj6
         q2L+qTyXEHlOadG9R5HVJx8MpMbmcMUMcs1GahSc8IsIBfMvD3jfgPAL1sc9MO8+mhSk
         Ir2XaJRKqL4VSRj+8VXjCVpX7qvPQN4PH1Oley7JEOmx50ADzcYIgIBYIOHwFdA/vauR
         pADw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+i8hxMDge5YvxwqUimcS5y5YjJ/9YZInYVD3yw7tflo=;
        fh=MVn6/BoferiPIyiRe2fBYr4gj72VYCUj3xPD98dOx9w=;
        b=CvJhRcOgz9hGUlDdE3XWWLgH7Y9MFSJTIq92LvGUl5UXaJdMqq5JmdyPxW6OY1w5rm
         66qRUC9YyTpJgVdZbQecSV7hfQGNocGFdTwP4brmdnnol+NWz2Z2ReACfNa5er5KW4tc
         Hppr9catMbLnDejrQF7jGunIHTtJ/gMtn6oMq9ymjM+SKFAyQ07UPgq0itBE+hWZzdjc
         dNAOhTpiA6rG2hiRIo5+FnRYmR0nmEnyDemVXkWmjNw2JnQ9obB5cSAd1q0ui48CUBjT
         qR6Y4BL74pJgVCvuGItrHyRoSqfDStSJoaY9gnuWfkYznmH20+DdGGl4fOwwSup670Th
         0UiA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797019665; x=1797624465; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+i8hxMDge5YvxwqUimcS5y5YjJ/9YZInYVD3yw7tflo=;
        b=jQrSL/ZnlbpZodoBRk4BTDZ0qw+lSRfu2PTUg2R9sXx0Q7tTBrqwgAGMU50eJdUsLT
         A7SKkjMqfzWeYNykhdFxXnkF+wYTeZyVminndBDMzcmCvL/SwnCkW+kNr3ArpHI442CI
         eX0QmrGSt0z0Y0GHJnIr7n/wEx3yHTHISJ3Y62h/E69yEC+oRAC3r9nY5Xec1h6JjuMI
         N1I6AUaiJD6XwQBLtoTFSfr2Q2jQXCu56VzyQ7cK3XcGrrSHYSzmzlSuFORLSHugmS0R
         Lam+a2HIhk054xI0ihlIaJ2JOUM4IZQwaWbers87sHtCioAQ7YfJlGIKTldp2Z4BZ2vG
         iLLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797019665; x=1797624465;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+i8hxMDge5YvxwqUimcS5y5YjJ/9YZInYVD3yw7tflo=;
        b=JcPYvANdIUbdf5ZxorTQY2+4eRs8EFouIzrIIv3lnJDIVwF8MQSePRnsGNED8KhraL
         /fCkmw8OM/H+4i95SsJV8LSCxnfwT+7RnnULtDaWfJHqohoVeEdyj3ZJltu1DlWz4bcg
         ZUtejLbEUmF0IWQLuHVi3f/8AsXogCZBHVBX8fU2DAHjhpaPn5dN75SqqtQ1iVBoGE5+
         1J4gCZ4PTgFaJazPTF9Kfmdjw9pI4Jxp80s64zo5aEIbTHJdCFIfpRvde9aHxmIqDvDp
         v+rmdZ8pA5wTq5kCt+QPywFc3oW3UGRs9gqY+aywaSWEmTvPiah3L9V0lW7Z0eTaDi9B
         ikTA==
X-Forwarded-Encrypted: i=1; AL+hErH3HkPOc0aN9V5mXPNy8T9iI/gSJEW/O1+wp/V2JVlcSj32y6w6jdJCGfnIAnAdlwhAsL7FfnuHog==@kvack.org
X-Gm-Message-State: APuU4Z8FB9j7lY5DiZV9+EZxM7aBltH16kVjC2m317T/Y+936fc8gxRh
	yyIn4T/0Qhwcu4xj0a60RnBcuI9qVRN9kVAnYlvp2xiQrKjAfu+rfJEux63xBQAcOmW01tIbERl
	9C+N3dqJ0AvHgHOAAIK+d9yUWtxuDOI6avQIDnlOf
X-Gm-Gg: AZFdTZeDMe19NOi7kwEgfn0ZxCCwHmPSXa6K6/eezZ7XnmD2r1N2u44snEZWMHIaxwd
	UK1JOLa4NFdGKQM3sZlOX1r8aXItNquFU/5BfxyLdwAuVZ1xFlQFND06ih8gnzhjxh01sUFLw2z
	3NFe3b8P2qtasBOLrbSeJy/xTiv3pwZhIblWnboVZIeqjosU4RYfSJTdhSFdvhDf+OVJbtEbGfF
	jrJOJBLohkNsF/RxvBo4wu2meQZGWWMLpJq+unMqlXY0EDa8Bmg2w0W+ulSsxFowvr+Ho0jejS5
	ZlaapFbPHCCt+3I5zo/Sk0eMFfvRVCKi5AlWrip9sUk5Qjq7Oelu0+3J4OBhz4AxwW63ZGyZHPS
	Qrj7qFaqJWTbuWn+HIXFpfRpJ7DCjq33bmmXpVm3/hxNLJx2ZBHjauLcD+pA=
X-Received: by 2002:a05:600c:6994:b0:4bc:26ab:abc9 with SMTP id
 5b1f17b1804b1-4bc27a12ee3mr75442695e9.19.1797019664950; Fri, 11 Dec 2026
 12:07:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209183232.2129429-1-bgardon@google.com> <20261209183232.2129429-10-bgardon@google.com>
 <axpCEDE0qg3Q4EhS@chrisdown.name>
In-Reply-To: <axpCEDE0qg3Q4EhS@chrisdown.name>
From: Ben Gardon <bgardon@google.com>
Date: Fri, 11 Dec 2026 12:07:33 -0800
X-Gm-Features: Aa3M54ope1H6Ph3h_BmwrJvn3eoeX0J35DxeGHuHWhazBQaklig4WpKJBjYzAQk
Message-ID: <CANgfPd9JqJuBnbGB26rj9SFVDJ45iWsoP-z3mpKDOKnPxk50kg@mail.gmail.com>
Subject: Re: [PATCH bpf-next v5 09/13] bpf, preload: add systemd-oomd style
 BPF OOM policy source
To: Chris Down <chris@chrisdown.name>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>, JP Kobryn <jp.kobryn@linux.dev>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: pguqu18mz5dzx39yrn3c3aknbcrkw6b8
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 0F2FA1A0019
X-HE-Tag: 1797019666-841185
X-HE-Meta: U2FsdGVkX18j/NZwj9zdnwLIuPTu0oCOyNwlsacb9ADnLuiqmDDPRPSq/tnUZxMfFq+KePt0LPE/d7hhI0ENIIf8Mnh4/n/SQG+auu+CnMtNq8+L8z+hAlI9gMKau5ESD5zok4eHj2wyjIH86xxfEAdv3iUh0I6li59qrZ2P1zyT3jRe1ojVXw9V2RMhdaFLtTvW4KMIeqK9LYYQt9cDRXcnRaliG9FCMQife4RAd2J1oYn/rx6sGN73js6Xkk+pK6vP5etr3VVhFaqaRNh2k+pj126GvJ4TYiDweXh7L4peiCJb9SWQaNbYomA5zQA3nC+ndBueQFFZ3Wu35Qt1ImyCiob/7lVA/NHOSzpMwJr+93812eBxe0TQsiiT757wNlmFRAE6ZoLLoTgjcVDwBwTJMQIRCTrw1gAwKrvxqQpclRtnRzXvk7hN7aqB2XnwVyI+3w8DnThW4duZBmxefRTZD2gFD/INr39lFEhS3STsDrP68dn4MFVMHdU4ERN/tnOdzmiGlZiGuVjpg+fLollQC65WSk3xVzRuiYeYnkrXgUKaI5av1hYKgOT7gVF+4nK8kqu6lfPJbejt+zBwXyWDCRusgQFfbRGwyobiL68ixJiSV5oTH2feLt3bDwLeXPV2l2bAyNyWZ9Q+uP+l1csL/AbtXm2kSYCvgGxc78K1PpS0RkZy9op1bSM1OavriC7f4wJmPNjhX9N+Gy8N4ULV978j/6iG8LEOYUMLs+QGYcvjHlC6oj4Aq0RU++8rCWd7e7QRanZSHf/b4iE4sGRtsktKQT2tS2MFDAxrWCe8lSsVH4nHargFcBAyetLAP7QWySZbbv5+TeOWUGhpr+jhDeemL7JtX3R+yvT5KdzomY36e35MTb4VWxiNQ2p5JFx45VMqZXuBfrPIJPP5Tnx8XiYt8mvRrnRxvnhe0link6gCx1IuDfIt6Ugwtdwm0vHEm+U7aTc2e94CkYt
 Bu9sLHZF
 OM1O27Lre3Yv4tJ4ZCX85prnxSNR6gGuClxUTez5f1OZvKlJF303h70P8ZFu0V+QnIAlE+JngaG6RtvCim64tBeHFTgy+Ovmu0s9fbbd/f3QndPqwOQMOwIIO0V7oq1gwnvIWmbopYEoQTsOcRNLG5vWOqAxKN1kODT2X0yjSub8vk7oImPGKD83UrfNsrXvzVwfPUK7YfhcwroAHSXr+c7gcDQxHLpIU84Yd6O2qSY9ZiTduAA41iaJhHIuBMFZAs2HAsM4GyQ/U59popvPUIjiL/F64HWFEvwewJrc6x89G1IEL4c2TiEEtMjB0XlX8SFKdBLAy9DgzwveMb/C5TBClEXDiPWhbpS/joK6ksOoDH8SBG3IuaHYp2KLaZ69kJEVV0b56fHkv6vuxZaduGKuxpIPCF9prDNmUAuSBj0lREGu/743j35AzWng1qJug4u/2snzOFwZfwOeibEH09NrInCLlo7H0PZ0bD8KBCiZz2eAAhW5+DiVpFLiVwgEn48DCu/ldxCl4RBv91TztqVYSVltgR4U6eW52
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 10:09=E2=80=AFPM Chris Down <chris@chrisdown.name> w=
rote:
>
> Hi Ben,
>
> I thought I'd chip in from systemd(-oomd) side. Given the title I get the
> impression there's an attempt to instil some amount of similarity, so I
> thought I'd have a brief look through and go over a few things I saw that
> are a little different :-)

Thank you for taking a look! I added you on my reply to Alexei in the
cover letter too. I was not super familiar with systemd oomd so your
perspective is very helpful.

>
> Ben Gardon writes:
> >+static __u64 oomd_pgscan_delta(__u64 cgid, __u64 pgscan)
> >+{
> >+      __u64 *last =3D bpf_map_lookup_elem(&oomd_pgscan_state, &cgid);
> >+      __u64 delta =3D pgscan;
>
> This is a little different than how systemd-oomd does things. In oomd we
> rank by reclaim over about ~the last second. Here the window is since the
> last relevant OOM. So that has an interesting effect I would imagine, tha=
t
> an idle cgroup with old reclaim history is much more likely to get killed
> first.
>
> I suspect you want instead to have the policy have its own periodic sampl=
e,
> eg. from a bpf_timer.

Good point and you are probably right. This wouldn't be too
complicated to add and just cache in a BPF map. I'll extract the
consideration of reclaim history to a separate patch to make things
simpler.

>
> >+ * Terminate an eligible task in the chosen cgroup. When memory.oom.gro=
up is
> >+ * enabled on chosen (or an ancestor), bpf_oom_kill_process() delegates
> >+ * recursive group termination to the kernel OOM handler; otherwise it
> >+ * terminates an eligible task in the chosen leaf cgroup, retrying up t=
o
>
> Hmm, don't you want oom.group semantics? We also do that on OOMPolicy=3Dk=
ill.

I'm not 100% sure what you mean. We do honor oom.group=3D1, it's just
that the kernel handles it, the same way oom.group is usually handled.
The divergence here from systemd oomd is that if oom.group is 0, we
only terminate a single process versus systemd oomd terminates an
entire leaf cgroup.
Not sure there's an obvious answer as to which is better in this case.

>
> >+ * - user-space-only systemd inputs such as ManagedOOMPreference/xattrs=
 can be
> >+ *   supplied through oomd_policies, keyed by cgroup id;
>
> I suspect like systemd-oomd you will want to only honour these on
> root-owned cgroups, or users can omit their own delegated subtrees.

Good point, I will remedy that!

