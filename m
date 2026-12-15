Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 31CA2606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 01:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Hii+QHyf
Received: by kanga.kvack.org (Postfix)
	id 55AE26B05C0; Mon, 14 Dec 2026 20:32:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5323C6B05C9; Mon, 14 Dec 2026 20:32:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 448D06B05CA; Mon, 14 Dec 2026 20:32:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 12ACD6B05C0
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:32:32 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B04C1A8980
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:32:30 +0000 (UTC)
X-FDA: 85544492460.28.023E947
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	by imf16.hostedemail.com (Postfix) with ESMTP id A91E418000F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:32:28 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Hii+QHyf;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf16.hostedemail.com: domain of surenb@google.com designates 209.85.160.176 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797298348;
	b=66z+G2/quZVDBr3YZwVZ2N4Hgnxfh01zfPybvC/6/Fd8DwPlwDwlgvhfG9N13nAeXprKCT
	yjvYxt0c9fhI/F9ZxltzOyypvOHbTSf80M/Lr8Oi7G4wQnlKUjkPItJlXgvgHezzDUeA3g
	jlY95wqbvmZCPHs+yrbY+c5o/kBIXP4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797298348;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=p+/L8SKXRdZmsJEfgphg+e2vmMa6/h4UTGZEmj8an5A=;
	b=0Zh5jl/UZqqgrk8VUFll/Yj0Po36jQFUnTCAmgGVPNHYZsHCQBAlnqOqXLoiVD8A+b6i0f
	jgI2oGaGoFzPl/7Q4K6Kmw74AtlamMuj5qLLLZ0iBQ+NaczXPnMVCRJzY7c7qOAqwarMAf
	hhwRcLtuhFuWXhsbpPF9tX+9Whs8/5A=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Hii+QHyf;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf16.hostedemail.com: domain of surenb@google.com designates 209.85.160.176 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-56020306a65so134241cf.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:32:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797298348; cv=none;
        d=google.com; s=arc-20260327;
        b=pYF+rSmS4qBiAwUwH6zbjfshX9ZEz53yZYyMyNubalA6mc60DGSqz+fA5QtQb3dxLo
         xHMiYCJh2LQvepN1O8qS1yy5tiXkbqViTyFwsx4zo8mJwaxE0rNY5VNarqy6AawOkOjT
         WJ36fvlgpLL6tVa71pRvVIDZg7yMXFexZe4gzpjjGPppT+yQ1ch4Flfj56zEg4ujQz9z
         FeQg9oleS7GhDfnTod03F6BuHvH+GbUKJZFxmWdN25xE5+cDmcqPZcPxpD55S33Ovhod
         ACo+2Tn0CrPSCjT7YMLjDwXxXNk39NSU854f/aIX7P9mHG5Ofu10791SV0kwfPsS3c+y
         niUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=p+/L8SKXRdZmsJEfgphg+e2vmMa6/h4UTGZEmj8an5A=;
        fh=SBtD++6Hwnx4LpOrw5SM3+CG0PRUJ3wwBpRv5U7oMZ4=;
        b=TmGqTUlazTNYB0058sWh0LQp7lsPXF0L8Zo15VECBq8SkKJUvITGPvluSo/4r1bJXc
         ey70Xqdgc/O/KMa9IdHHc2RZLezPC8VCklARQxCIfC0rtM96l3aapwm6ETLfJo5dplj/
         mljgZavw1rleDdgEuzBIjWN97xxa4gaAsDBAn/jvZQeUgvAaK4uMaFIUiE6KbGiJXu2M
         PelgKDHyoV1Gf+G9ozfGpFMItbJulr5rOgI4lMjbZTq6xMnTEtulxBVMiczjGLTsSdCE
         aBneQ7RlHo0j1W2VhtPLRNXhNuce/7hZBQucYXk35LGQB7zpjVD+4EBvxJlMXZlAjv7/
         lJOg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797298348; x=1797903148; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p+/L8SKXRdZmsJEfgphg+e2vmMa6/h4UTGZEmj8an5A=;
        b=Hii+QHyfMEp0WdaD0X82nc5NejFcArGUXbMe4vfCa1z1o/NrOfkIJ4UaeWvEy9A5Rg
         SXN0A+jpF2trM3Tz2Kv4yxYqcxghPgKpZPUeaCP3W7zLLWuxw4kFHpXoubt8u55+3y7e
         ofJqvHTvC1HcdP8OA5qBfmbzoPbz8C/XGhU4s8fT7xD8Lpu0QtfgUxRkkMmOu3Too7te
         ZiAWKwMI9YVkZwo9nZ3O3jise7ZCU9bM1J6ufWF1wgdUSWBectlEHY5OrWh4f8fS0NNp
         6fx03pKsLct/Q7sE/J6kOsVz9NNjZym/8C6A/g4hlXEXOIfXghm9Q4NjRiiZtCnURV3X
         adcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797298348; x=1797903148;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p+/L8SKXRdZmsJEfgphg+e2vmMa6/h4UTGZEmj8an5A=;
        b=16JSTKhbiIRM2i3JrDXRadN0lf2o6l4ArhMGY2UQ49/ZCw5DS6kATElX7syuo1qtqB
         2UhqviWIZKeFEBBFgCx2xTvki7FtALiWHWeqJaRTflBNoAARM42mBRpfwoD8ZdqHrA5i
         SYmha6EpNtkQZrlMlT1NXuI6njuUF22gTb/ujUr1uBwtBmBbY/au3rBJ/qXHi/0ZXx4q
         t7D34T/FD2J4Pgq7b+xzQo0CZ5+pHE1UHwWR88+5eRtaNcIOiVCUPPGLMJl3ystih2Yt
         jve0F4Ve4kLrfxsXvqkfwQggYM8U0pfR8F0in261DmDuXHzrZxcyKaBTMuYvyvbg4a3w
         1vow==
X-Forwarded-Encrypted: i=1; AL+hErFgLtJvyn4yp/g5l8VaPSkuWW61aG7L6VvA+N8N84oYmtu+x5rrhD/Q0RZcp4O6PghxfuL+LSoHHg==@kvack.org
X-Gm-Message-State: APuU4Z9UZ19sJ5/XmSJLsCpZnt9pVvqDvPZ+fCRS7keeou/hYaoOrP3F
	DsdJboNjxgXq/ZXIwgTq+rE4wsFKfxyMnMebHsF5raF277C0u1SUKMIY/53eowwAVnuPdhtOPO1
	ATSbI4EVBpC6qZnEDdLkkoMwvsMlaggg+TZReBnLF
X-Gm-Gg: AZFdTZcSWWaWG48ZEt2W8TP7C+hAdqtc1cETNZ1AOmiKbL8TiVpiN7DSQBo0B595C6Q
	KKsiyCRlwNH2Z1UCmPxyYoLOnulsHHMjtHYX7LhSDKPYUgQ01s1Gdy51A5GuR1FseSSC0xCmk+X
	Az6QdJ0UcISSrqXbMdVY/IaZGdxGhmrLVN158eZRuPUS6v/DXdvCB33Ax/4yy1zfR4QmnLo2aoc
	m4etcsWL2U+lAOrpPK8YFRQvekrctkfAT6fU7CmNztbqJl53GvbaWIJCXYzciyXABGSHk6dHomX
	IH+Y62a0tO6xx2cwhlRFx6EK/FMPhyhj4QbQ6FOTJJxTX411a2fcg89QohXwppV+AVmCR563djP
	coP3W3BxDVC4JlLSj9BuCKsJOyVMDNbROEE7ue7Tbg4Ln82/2zAb9N8hRHvQeVzYukVMUoLu+FC
	r2CRHc150wyWC999X1
X-Received: by 2002:a05:622a:4c0b:b0:532:eff8:3491 with SMTP id
 d75a77b69052e-5602f38dba3mr5045531cf.14.1797298347137; Mon, 14 Dec 2026
 17:32:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <ayAFbiq0ReugLA_F@sirena.org.uk> <20261215004057.765865-1-sashal@kernel.org>
In-Reply-To: <20261215004057.765865-1-sashal@kernel.org>
From: Suren Baghdasaryan <surenb@google.com>
Date: Mon, 14 Dec 2026 17:32:16 -0800
X-Gm-Features: Aa3M54owWwUY_H20yRnPXcBhqUKqum_F4-CONu37fFIs7mlnCjK3v3tf27owHtE
Message-ID: <CAJuCfpGthqDB0XFtzsAXKKC8TOu+x0tpXX_qv6BLSEG=9JB-tw@mail.gmail.com>
Subject: Re: linux-next: manual merge of the fs-next tree with the mm tree
To: Sasha Levin <sashal@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Christian Brauner <brauner@kernel.org>, David Hildenbrand <david@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Abhishek Bapat <abhishekbapat@google.com>, Hao Ge <hao.ge@linux.dev>, 
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: A91E418000F
X-Stat-Signature: skn8aomm48fpkbg1gjadty3cic9yktry
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797298348-76917
X-HE-Meta: U2FsdGVkX18f5axw/i8DpBKbJJz/KptieiL8bZYz4opXsEby7qSlZpWw5fqibGD0KdmQLVzv2xflWQYlMsq5Py/JnDqgnQH7NNyQi1OdmfdeQMQmDmXBFYrsPQV16ovhhtPsegyWWcmaIPcB5tw/rkb1AJGfsd52k7keYU4qiL759Wo2AX8TDVVToPEOVizPf6huXsV+cXQKc0pLSPYl5rXy7aS27uKIiedxnNeXK2jVEL4F48pfZSEITeySUdMwN+CvsLljsOLYxjitCn5QEBk8E40QtC8AWw6nHeuYclSvhp5hDAtaKRjss4Jf8Lol0v1sgBrQmV5UwU9MP9MdyaaXi81yF/GAAOkfJfjIVETpYPJYnNxnrriDbQvCd4xecwHs/6BlQcXMHWt/kpNVrDIpeXk5pnN4uFyrK8Ie/nxqQMMzjHTNkGnR3MKAcxBP/H15CSpLLYxoCo36ZlJ928UWsFPsKYCS22l49pvTGI+K7QHtN32OgoGbik5To4DYftnzKs+z43aDy9Fn8kUvA+WeY7/7GdXzjHWllGNJeuwSAcYVuIylwwJYnAMO/Q7oFGc82Pph+a7ET/N7PnUFxX1EY/cU38NyDEqRPbgDfl+cWzDL6wmaayuxawP9JjcMTaQHpk2aV7u5NaLQUSaAxIjkxeh43V5ycaIsUy3OHaM+8BRfmV/qJJkPyJz3jUMS4vUTQZuVDydUtjxIs0Y+8hv7lBs90/jAZuKArxJBcT0aV8SNWm8LVfeKzECiC9POdAy11tVmxpSMnDi7NOt8OLUrQIO2fXPYdusNsdWB9Cz6cuW8jiKDrImsOQ/Bq/rVHFDrr2a258HfYVw5wCMj/I3nnDg+x+T+IQdUmPUaTJd8ytHFD37kJJ9Rdvi0Rv0HDeTC/zRf5MhXz7fE1CxUPvk7UI8wq/EzRP4YOHdv3rjMtsf8q+bJc+9m8EoGsk0mfDRdyaHpuCj4OT3ycUp
 c56hu+Cq
 qdoX2F5Q3pWmq8gjsA1Qs7fBmjB33uI0Mch6n0Ra/4YRgGehT5DrW4x0PyJb+aZYTMEDHWvUST47vBk5pR7FS+K7kWSMxVJxXOUCxkat09b5pB2dP4+rrqBfl1PZMM1peC4b0i3xnw9g8J9sIZfGcv+xE2Tml6wnT9laiVE1xILVB6JbnFt8Oo659Rvz3rK2NdUJEnTDxRYY7nd+u5H4jSYN2eJaB6/pBn9ZjsAqJyU9HnAPV0K5+ixqFUsHYPhEcLZYHwQFz1dYaH2ZxSXV4vgTSHTQNyop1fBR5FxRPBF4R+PSc/+0Kua4+X0qeJyllLjKzVcGjyIZ2CeIYH2cTO1o9E5hKh8Vv9q5qPQ7sFOaGt9K2tkfubJeSo8HFHnAEInRvgpkEMzRA1yA95wDcuWE+RP2ErhgrlY9tz0M89fqP/pLpjTR8OiejuJzCUdo8whFDUHc9HGPuB258Vt4rnUq2aJ/f6reYA1CYhxR2wCcMq1o=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 4:41=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
te:
>
> On Mon, Dec 14, 2026 at 03:04:14PM +0000, Mark Brown wrote:
> > + static const struct proc_ioctl_arg allocinfo_ioctl_args[] =3D {
> > +     PROC_IOCTL_IOC(ALLOCINFO_IOC_CONTENT_ID),
> > +     PROC_IOCTL_IOC(ALLOCINFO_IOC_GET_AT),
> > +     PROC_IOCTL_IOC(ALLOCINFO_IOC_GET_NEXT),
> > + };
>
> ALLOCINFO_IOC_TOGGLE_TRACE needs to be in this table as well, the
> tracing test in tools/testing/selftests/alloc_tag still fails on
> next-20261214 without it. I sent a patch for this yesterday, it applies
> to today's tree as is:
>
> https://lore.kernel.org/all/20261213184407.1714862-1-sashal@kernel.org/

Thanks for the fixes, folks. From a quick look the code is correct but
I'll do some testing to confirm.

One point of confusion to clarify: Mark's email says that the
conflicting patch is 9614a3959d6a7 ("mm/show_mem: avoid unsafe locking
when reporting allocation profiling"). I don't think that patch is
involved in this coflict, instead I think it's the "alloc_tag:
Introduce IOCTLs to toggle allocation tracepoints". Please correct me
if I missed something.

>
> --
> Thanks,
> Sasha

