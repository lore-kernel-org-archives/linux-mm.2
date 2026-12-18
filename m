Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2A79606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 16:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NlCuK3Pw
Received: by kanga.kvack.org (Postfix)
	id CAC716B05E8; Fri, 18 Dec 2026 11:52:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C83B56B05E9; Fri, 18 Dec 2026 11:52:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B995D6B05EA; Fri, 18 Dec 2026 11:52:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4BE386B05E8
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:52:35 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B5424402F8
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:52:34 +0000 (UTC)
X-FDA: 85557697428.26.B689D55
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	by imf02.hostedemail.com (Postfix) with ESMTP id BC14A80018
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:52:32 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=NlCuK3Pw;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf02.hostedemail.com: domain of surenb@google.com designates 209.85.160.177 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797612752;
	b=ky9xyRerGycnEKzalD418qo2AvWCJPvGV+qoEcbXphRl9KcgAaRNBUE/ZpeKuuBFxujXkL
	xDrvJ+tyqDI1KjKiBwkcfxbAR0RtHuHfsHrm5SyCbgde6wD874bDmuMfypZC51OBm3eyR3
	83Qp/W3vcuGFxfsHoyq5Z74yYYDumDA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797612752;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fpX07jTNS4hS3rd5eAIUEXB30mqKyyf6G1vgNWxolQ8=;
	b=ErcRVDLRKoqj+UYr/3nV+JDv1jnNFb9zcXanh69MkEFFjFojEaApXe+Ku9EVIKUdpxjI3W
	ZAivziIZAdK6YCzl/u4LEnz+R772aVdBTfn3PhDYoQoUskpVHQjfnf/g0P5ABxvJ6l4iFw
	pP64eSvQI2M/S7BZS3JpQofiJculYxg=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=NlCuK3Pw;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf02.hostedemail.com: domain of surenb@google.com designates 209.85.160.177 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5605ae666fcso27251cf.1
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 08:52:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612752; cv=none;
        d=google.com; s=arc-20260327;
        b=ipbvN4anhQSsugVBAqc2UrlE+Y33GttcIrPX3lMaLm/1QMn2cABr2s/1tkZiWu78tx
         WGex990tYnYtR6qFiEnOB+a0XXNnNlNA0hTuVYVdBTWAOwewsDxJ8DTm/psrsb8CyfaH
         0Y0+xpm24kJujnOKYnv0Jb38kcNm6dHNMRls4mPmOiQmLZZWrdHIYuyId7fRsdybScR7
         Gxv7V6X2cJdMiAAp2YKQzWCVkGFTyBX6y7loe7qPRZGMxAsDnWDwW+iSJ01NXxMvi6j0
         S6wJqkOVODKjJnWiBtIGVxyejR8KWcEwiy3R/eD8Dqs0jfpfER4SeeYD8xqfcs0SxuuE
         wuxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fpX07jTNS4hS3rd5eAIUEXB30mqKyyf6G1vgNWxolQ8=;
        fh=Mo9UXiNxlfar8P4ouWlyBSlsLXY6Ti07rdpSTdB5roE=;
        b=ZYE8SgG4DDJiLl7+KaB0f4svljuQ7VzoT0wSsAVmKNL2nlVZPNTJOFcvYoG9D98wxp
         Mi6a/pggy++4JfIk9wRMxlN/IwGryoK32cRlOzjerIiK7MdW85LMlvj51FawSyzwwp+d
         8je87kw1kn53x5LTHuQWjb9JbHGL6IeJRoIrfNV5Gwua/X1MmhFAo3YNclorWBEdLoTz
         MHsUQ06jJhR10/9wabn2ZBZwTl7HHpi01U0+EFfDwwEZMOUUixw1mRliqs/euOEUvMst
         JVfkYKriCikJICmrMw7H0/DCPaqRc6l/hX2ugbSgsQJcDhUdfFlQUsVa4fKu2QaC86kx
         Po/A==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797612752; x=1798217552; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fpX07jTNS4hS3rd5eAIUEXB30mqKyyf6G1vgNWxolQ8=;
        b=NlCuK3Pw9+gTmL6hTUzy4D+ra8P2LbL6HsO7NMetbDYHlZe/xbXhCUqIQTBkAOZReg
         RRdSTxiRw2kmRzUHHV/Ea6DAifRXjk1/jR4BRydXNcu7wxpeIGqLAHj6NWA8MlWwCVjP
         onwOBakmLHUWsfNgUMJUH2KWHZUQ9dhlkpClgDzMep3PcJ+3AWe60w30YYEjr8HHBmdP
         6vewIIy+0akL092NuGrDcbK7+bOS2ODvuzqLMZBBHzTYVQJH2SFgFmG2Wv1oi4G9P9WG
         /fKbGpTKLhJsNvvLaq5UPqcX0y9UkcYxOGzacbDJelSi0n5yyKrSyk7weyk+ndji24Bu
         Nmng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612752; x=1798217552;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fpX07jTNS4hS3rd5eAIUEXB30mqKyyf6G1vgNWxolQ8=;
        b=AUNnS3N4Fcxn5LLpZCNXkneKIeKRATm/5/xE4E/BdwOegp4ueWv1yojdfagt4gyZXi
         iSf3zMcn39uQOT3m0aFFcbHG7rlY9IxcUQ0ucI/2ep9V+pUuUAfhXxDGh6DEm6ELGXsv
         4f8ayxyAFlcn9CLMkAmOQDlAAFBq8tKFp+mqyQ4ASah0PJ2JQ+TXSYXiwLYCTOJdZtmv
         eOEbcgNdo0JCvXrOVwvo1SntBq4cbXgtGAL5JecVXy5MZ3HpKNLEbCDMoDvT1UgufC0G
         hIDswvYZrYVKskQ/r+0UCAkKqAdwQd3KjTTJZ97bfyrkpFE/0wjpIfomS0W5yw8ZDuHJ
         HC7Q==
X-Forwarded-Encrypted: i=1; AL+hErELv5EX4oFBLUXNZVP4rB4HI+/zj9DD/uz+HliCkXH4j+R5UOsXi2qc+9VvRTVwM+r4Jbm+3W4ejA==@kvack.org
X-Gm-Message-State: AB4q+uHnwgxeUxwfSN8PLR0cxiYS0X68+jClro+gfW9cRbtwEYA1yvVN
	/OCLwVfTBJC0vX5QwZWKtX2MR8fQTaaGsZb7ATrw1y7i5OpMMD0U+30TTyvQObvkQrSCVovfMq7
	UTA+kPlObUuYPPOzodXmgAbmrUeEKkvLzm8yPxTqp
X-Gm-Gg: AZFdTZebilgM6fLPxyGSFwn/C5CyRf5C90TQgsQ2YsJeYzWVwBwfoqBPt8YWj1WDWfu
	U442x//FCCpb11jIMqwrmipsloqfisRC1BMvTJgjAu8sWOYNrsqEJFzB1Ihu2qbCrYJpD8Fbw6b
	FKh9D83o97Dvfxu25o2teVuM//WDiZHuY4Tov44lZ+KUPafgYcAJT5ZIz0hgOp4Aq/D1YgN1uRc
	L1Ua+KrjNuyBTW/nIZqubVklps+yPIFFhTjmFOKlB8IbUU9iQryQZjM3ZvVHfoTWUyrrIDORG4a
	ZFkzYaXigOOaX+1lnKPoBPeXdlOPsPKiHtLlQCeXyVLrjqOTG+hhY6R/2DXMv6vf0mIWT6DED3D
	1I2U/NGlDJSZ/RRHgjnng2R2JEOSY2Jv4od0BSQs6PiLRiQ9YMzDbAhpT+nPdIQDnwc8bqOydYh
	Z/Xlpu4PMHbULAb9Wk
X-Received: by 2002:a05:622a:6f18:20b0:532:eff8:3491 with SMTP id
 d75a77b69052e-56067102d95mr579031cf.14.1797612751441; Fri, 18 Dec 2026
 08:52:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217164853.3671152-1-surenb@google.com> <20261217164853.3671152-3-surenb@google.com>
 <a28f1c25-9b69-4024-bd95-b10ee1a98d0f@linux.dev>
In-Reply-To: <a28f1c25-9b69-4024-bd95-b10ee1a98d0f@linux.dev>
From: Suren Baghdasaryan <surenb@google.com>
Date: Fri, 18 Dec 2026 08:52:19 -0800
X-Gm-Features: Aa3M54pC5FDWWAlMtASMvY16th5kCdtK1VLDqPIym62jeLfTwffMv0-SPXtn10E
Message-ID: <CAJuCfpEHxqjXz-8NmBkyZ-ASXvOKKy61NFf=xFDruMhgUtzYzw@mail.gmail.com>
Subject: Re: [PATCH 2/2] mm/percpu: allocate obj_exts only if memory profiling
 is supported
To: Hao Ge <hao.ge@linux.dev>
Cc: david@kernel.org, dennis@kernel.org, abhishekbapat@google.com, 
	souravpanda@google.com, tatashin@google.com, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, akpm@linux-foundation.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: cgp34b5wogob1i8yezua81fktkcewqac
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: BC14A80018
X-HE-Tag: 1797612752-492623
X-HE-Meta: U2FsdGVkX180ZZGf+nJYfsRI9OwMAlugkxKU3IBQS0WQ/EXGWJEZhtyHMvEu1zcfb7Fpm9sn9rfaym3nRDb1T0iNp4W0KTt/KqNU1WBiFS37Ytnx7ucW7FQnZ2vn00eQ89xcH9FFNSN48cSd7fiabO2RSsuaGFBAN9Mljof4pYrFeCqRzh6fVWZPasvO7dj+dRn0cLx6jxNG40QSDaQ5JbZ7gAJEvDM7Uaj86brlk8+GCfPNDwq77Zd08xs6nDDgKHbTlaL+K84KgTYsWMiaOBAq25JQ01Myl68m0oxTc6omexFrrrCd6YbgBJqsIiriBycH3DyBZGx9gubJoc6KybqQt7IKliQW5i1pzv07FblcqsweDl7LNUZWb/rHie9ow7hAbcc+THfShFXlOLoRK93Hm9GUa/1/nRtQ/X5ajCb8D4nWzdYbRqKCs2B8J1mBrYjgGAcymmVeF4xyRQMMAkhpKiQKr9tUariai6cyYrrQlmRL4AJ9tqAWbyGp+tCFhDX7EA/qJxvof1boZKbcT/qFVYgO4BXc/vmrmCasgp5B/hCcRUQ9ZtwNhGJGYhfb9JGtBZ60cSycVN/0vKSMOAs16kjpkB8x67YAPwcogqbCLXyO5dg87rjWy85cBBQw8MIttrCVm4vviYhfGX/4RXCcur45hmC4keHuMaAEFwS8P/Tv029FvoZamIXEln32ImzV4MthtjdWviGbsGUnBXEArgEuV8+63FYAcrIyIfDe/wBg2Q0B36MfvVZJ9FN7ogxZtRvfZ4xbQT+KJ3630mPV9ljEfY2LfsNUf9kiKFdb0rjhZ4qN00u+zrLwXIBBsjLX5dW73SxxQqDsH9jPLLOgayhg7vUu/sH82djtiQjICOiUarGiBPT12y/FixOjnkfMKJdEilMmajJe+6zz0/GoTa/PAMy/EpDSjFRuIo2xnmwLja9LtkY4NoTpPmCCTPUL+9YgfqcuWN4Mtbs
 K7pjG+ut
 AfyYBDLUTAjs0axDbxNntvrTR65xCkXEMqGXT58aFZLW0jts/1zX4LAgPIR4EO/fC1+HbitDLMS1ozH9G4Tpuq8pqZEueDZL7YVtJiO6sJDPwp1hbtCI6SOF651NOfk88oB97vMKoRyQw2pHqB/il+zgB6dHxK5xovjXVTGo6RhsoT4u9G8K00QxqskG2U6xO2f83jD6D9fA2odXGbmFZ4c2QMASynpxlzFWNzpNzsg8TQmk3mDk+mwHbj62J/YfYXh8vQi1FEf2HvitNHeHUVU/vCEg14igmTU29A01Y7MuBf+62ztiGAG40kOlNoNVJYDPv0S/fvzJ/k/rMnBp24f6R4dD70dqBx+9XfuPuNODtCTequFuM3nohCCLIIfTVnpnpCHKGR32WXIoOVqCMgJBl29jYP7tRzjZH++B0PlyXhWMXLGDc8XtGE3ZKhXANPMY7QdYJUuRz+5CCdCz3BjPEQDqq1o15d0W7ieKW6t97Z+DZrYR34BQ8/QendAHbi+qO/vTLyoNoV4u65sQZ4oIbCY7YJ7bTSNaTrw/T16pgqxOxBY9kWJBwfBSJ13dWCNQE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 6:31=E2=80=AFPM Hao Ge <hao.ge@linux.dev> wrote:
>
> Hi Suren
>
> On 2026/12/18 00:48, Suren Baghdasaryan wrote:
> > need_pcpuobj_ext() returns true whenever CONFIG_MEM_ALLOC_PROFILING is
> > enabled, so every percpu chunk gets an obj_exts vector even when memory
> > allocation profiling cannot be used at runtime. This includes:
> > - when it was disabled with sysctl.vm.mem_profiling=3Dnever;
> > - when it is not enabled by default and was not requested on the kernel
> >   command line;
> > - when it was shut down due to an initialization failure.
> >
> > If kmem accounting is disabled as well, this vector is never used and
> > its memory is wasted.
> >
> > Use !mem_alloc_profiling_permanently_disabled() in need_pcpuobj_ext()
> > instead of the compile-time check. The early parameter is parsed before
> > the first chunk is allocated with pcpu_alloc_chunk(), and support can't
> > be turned back on after boot, so profiling can never get enabled for a
> > chunk that was allocated without obj_exts. If support is shut down late=
r,
> > chunks allocated afterwards have no obj_exts, which percpu allocation
> > and free hooks already handle by checking chunk->obj_exts.
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> > ---
> >  mm/percpu.c | 3 ++-
> >  1 file changed, 2 insertions(+), 1 deletion(-)
> >
> > diff --git a/mm/percpu.c b/mm/percpu.c
> > index 3a42265a79bf..60439d34040a 100644
> > --- a/mm/percpu.c
> > +++ b/mm/percpu.c
> > @@ -68,6 +68,7 @@
> >
> >  #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
> >
> > +#include <linux/alloc_tag.h>
> >  #include <linux/bitmap.h>
> >  #include <linux/cpumask.h>
> >  #include <linux/memblock.h>
> > @@ -1304,7 +1305,7 @@ static void pcpu_init_md_blocks(struct pcpu_chunk=
 *chunk)
> >  #ifdef NEED_PCPUOBJ_EXT
> >  static inline bool need_pcpuobj_ext(void)
> >  {
> > -     if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
> > +     if (!mem_alloc_profiling_permanently_disabled())
> >               return true;
> >       if (!mem_cgroup_kmem_disabled())
> >               return true;
>
> Maybe we can push this a bit further. That way when profiling is shut dow=
n,
> we don't allocate the codetag_ref memory at all.
>
> That said, this is a separate topic.

Hmm. Could you please clarify what exactly you mean (possibly in a
separate thread)? codetag_ref memory can refer to page_ext, slab_ext
or both. Do you want to skip these?

>
> For this patch:
> Reviewed-by: Hao Ge <hao.ge@linux.dev>

Thanks!

>
> Thanks
> Best Regards
> Hao
>

