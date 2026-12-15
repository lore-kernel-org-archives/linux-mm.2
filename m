Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9194E606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 07:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7rQ83MX
Received: by kanga.kvack.org (Postfix)
	id A45786B05B4; Tue, 15 Dec 2026 02:56:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A1CD16B05B5; Tue, 15 Dec 2026 02:56:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 932D16B05B6; Tue, 15 Dec 2026 02:56:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 681246B05B4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:56:06 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C8E9F140607
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:56:05 +0000 (UTC)
X-FDA: 85545459090.13.82A45D0
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	by imf28.hostedemail.com (Postfix) with ESMTP id D2BEBC0002
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:56:03 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=M7rQ83MX;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of urezki@gmail.com designates 209.85.208.176 as permitted sender) smtp.mailfrom=urezki@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797321363;
	b=p/7HCv+xfX2LHW+v6Hu4ANFKV98vxa1+K+z8KQgIK6Sz9g4d+lA92Iaw18k5KzLn4sfXmy
	NzKtuWoI8Ky0RTHnmP0Yo+xHKfjR4prBCnN7xth0X6uVoIuVwB7PgtE/MnLVKy1Zdo+sz7
	/mIj7d4ySNjDqemhBH9QrAa35F/jlr0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797321363;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rFSR/Qk3dIWwTvqBeXi5JPgR5D2hYQz4XLJVa1FQTUk=;
	b=clmJtnxO4kzLN2x402LR6n1p+pmWzfFRGUJDhsPHUaNtQ2iYSzTqwwagouWXmZZulV9TwL
	hdVigzrA0BGiQwaBnq19OxsmraUaEOY0WVNMj4bTcFxoDm9XGAfQImFpHdC+LccM3xBj08
	e+VQHqBuREi1TPf/cpisoSTUoPX8RHc=
ARC-Authentication-Results: i=2;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=M7rQ83MX;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of urezki@gmail.com designates 209.85.208.176 as permitted sender) smtp.mailfrom=urezki@gmail.com
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so4356441fa.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:56:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797321362; cv=none;
        d=google.com; s=arc-20260327;
        b=gX1tw5Aeyj560DJcPQbwN+zU3lt2JtCz2tK/lC8YB5e/qvTYDVAnzmPRe1NCW2il8k
         B7PQG9NXXz4RIXae1V2IhMmvnqhkygsUgr12zOWVSUrFkf4MAmcXaKnBlRD8WHZogL+B
         zQnleUVwbXHcUuiRWPt7COyz0qTQJeIrT8+xZI1buFItcoKP+Q02YE0gEg/o3q1l9zWu
         AYxFBW+LJxih4KPhtxNJe468FH1T1AZXZA50uBePO7GxTiPwjcIgTy5ex64tejkmIdgt
         cuHl46Vep3rQD4OONy9j5hKx4rEV0+O/8YiHaIX2J7VLAEmKi4M4/IUGLvVOAeWLMRLt
         oYbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rFSR/Qk3dIWwTvqBeXi5JPgR5D2hYQz4XLJVa1FQTUk=;
        fh=sJQfF9mp8VaftYM8iYfb3yoGUQ5etzQhuL/Tt9XUk5s=;
        b=Xe9CX4LaeVbvr6YufcnPYBYc2RMAGGax6VrcFCY4twL7FzbITgLs+ytcnPRvfgc3x1
         RFlYytIaXM+yX44ViLv645Rx0O7GwFn2bcidzUTUj4yDDknGkpTSI/LtqjUsMQUhl47r
         tJqaK6OJiaZX8LhMND8HfzuDHBy9bvdzF6RfSKzwHgGtdXl43Mw3LlNHEW1QCxbAXxTO
         pCcC9TQgkEMTujBBBrIpzwPAXwe3WCXh7HerjbcnjNkNCH0a1X03wCDptag2mtqtoNRh
         S27bZmPT5wSV+MgT7DNqG0kioNa/whyEByBAidPn0hyvE2rM+oTIw6Ir2qwVkC+TCcIc
         NTFA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321362; x=1797926162; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rFSR/Qk3dIWwTvqBeXi5JPgR5D2hYQz4XLJVa1FQTUk=;
        b=M7rQ83MXgp71juH+eKj5B6ZUF7iZPoBDHL9/mjhtcDY7e27f79flZ+3/GgulKyUbf5
         A5tWGpTyV7Prf+79WsOzy1yPnQOjiSlgOVhrlKNi668UAIX1CBeJSoG/RWFL90Wf0J2M
         4NT4L7crtUAcmZ6LQHCbPy2BqVL7lZ8CUMM6h/88XX7M/s3USkhTKyIEmPb7NZHvdHvX
         06XdjPuZgc+Z7VtvIaMg9bcNsqpupbe11S1pGkBbhXcovgNNW7Op2eNNtcFvFvygiism
         kPMfTtGODG4qWAKaUSwGrVJz3nWUIEysIWkupZ7p+ZbUa6OTchYJt1uOScV6BwH0ZprW
         FeSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321362; x=1797926162;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rFSR/Qk3dIWwTvqBeXi5JPgR5D2hYQz4XLJVa1FQTUk=;
        b=b8BYCG1jBu87HklIGYJ6MyMssG6r4XGYloz9bfw8s9BVJrs947X3MCew2j+VXQOnkh
         nrvxvGn1pp0Yg7wOIta0+psIEh0NG15VvLF6+SKMIG3D8qqbHUFmv1vKz73xA4/YdKAu
         EPBzfb3pS32UQBeOQKZxY+5PATySIWsTCMPTcIoYjIst+ZAn2c5ym9qDFYuPxVrqKBFk
         IGNllkJIcM1pvHgDEBPhh5IYBoLFK5KIIT5PSt2Fr0lyRqtPdU7rOfuhOB40Dg7w2+hJ
         tQulxVqSUW7OL1Bc+HUBEYbSZCvLccEJzbly+9wQ9+VtgcqVtuQJ4UN1WXOy6/yGI+lT
         wfQQ==
X-Forwarded-Encrypted: i=1; AL+hErEjjohQKCTUjb8xBTRPs81K7heSmv5Qly9p2XioeeQ9nN2yj3BMeuc38gEp364Hsrz7Q/FgzXrPtw==@kvack.org
X-Gm-Message-State: AB4q+uHLpuyh8pySVKbzyLbTa9ThK4OgbNeBOiQxhKhwQZW8NtIO2jCx
	Mp/vw2cTsSOQzLdvyTiQD48D5lKliEtjNyI7tUAHFHibAp/mqZPZCa24yiaVD0PhHdKPdPPcGH5
	0KqQOR46X/hZO8PcD9N4UBUeT6TgC3Mg=
X-Gm-Gg: AZFdTZd+UoBadvPyGHiEqFxEx+Gy7UBHTJB0+2Z2szV5ufuAS3UQYTE0O3rw9bQE/aG
	wtyCA4oLDLkPrNrqlrpP0EHapcI07dHu2TRP5Z9TeVRImRskUVwY40MPihA5YIMMf0Po+sVE+JH
	AW/20mKiasndUiFtyhygVK8aqDyMxTRsARf/VSpWMP8/iLIDW08tVkwPPpcG49TB9k4uuxKK7Ed
	LHiO53MmABYepuEgbHj0+1Gu6ad7j3wN2/psnBuLSr5Du7yLMltDL7qU+WowEwh1qzELABWrDpi
	ud0NULdA5D/R+UOPT2IJvJPFp/FTigB1ZtnkeJlHG6XDzd6xvasGucZmycB0ilZ3cY38Mqxji+i
	iLLtzOpB8MVFbHBUCJqUrRqHlnVHTigA8pUVb
X-Received: by 2002:a05:651c:981:b0:3ab:3bf3:1606 with SMTP id
 38308e7fff4ca-3b875b139camr5689221fa.24.1797321361917; Mon, 14 Dec 2026
 23:56:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203092728.157806-1-hao.ge@linux.dev> <20261203092728.157806-8-hao.ge@linux.dev>
 <axmSYSASzxsGQLou@milan> <2f703c03-fe7e-4eb3-b39d-2c80f79d0cfd@linux.dev>
 <axp9dfB6gVAGu0UH@milan> <axrc9EENNEUQMr7m@milan> <8682ec45-d1c1-4c4c-b77f-b3794a5bb5f3@linux.dev>
 <96a72139-cbe6-4a00-90ca-d4fd07eb7bc9@linux.dev>
In-Reply-To: <96a72139-cbe6-4a00-90ca-d4fd07eb7bc9@linux.dev>
From: Uladzislau Rezki <urezki@gmail.com>
Date: Tue, 15 Dec 2026 08:55:51 +0100
X-Gm-Features: Aa3M54qy9xUdv-oi_XX0ndW9x7dTEgC-XfpTD12A80K95ySxUDLeHlsu2EC7udo
Message-ID: <CA+KHdyWipphrocBDwzFQyFv_-pD2zZw-KZSY4PNf1xT3opqSVA@mail.gmail.com>
Subject: Re: [PATCH v6 07/10] mm/vmalloc: undo what a failed vmap_page_range() installed
To: Hao Ge <hao.ge@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>, Dev Jain <dev.jain@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Alexander Potapenko <glider@google.com>, Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
	linuxppc-dev@lists.ozlabs.org, kasan-dev@googlegroups.com, linux-mm@kvack.org, 
	Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: D2BEBC0002
X-Stat-Signature: 7bqhgcbt1obfjieaqmnmi8jaa6rexh1y
X-Rspam-User:
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797321363-511926
X-HE-Meta: U2FsdGVkX188od4YHRkCgicR3k8L2pP6SJpAB2Gqi+DKbrn6/d3vJIlHkxH0WSfIffyx53OmQguLpwesu6KIXvK/tc3sp+7Bdt1kKaB+xOrA2aSkf+fov/s6kuIyXRclCEtKJCVnzt6R4cAxlYHpmEl/Ne8gjxCuYZdKcJ8RpF1K6XhOxoRr2OLNZkZCBqj0pCevrsKa5CufS9NgMyEQh57SehYK8lA/oO6UeVxMJl58nC31UKH801XNQSP2NKNSwhKbkmW1PbfrbkT8DgbFWta3NOjRYVl51QXyftTAN0o8+DDidnqToGRnxBbG7Uyr3Qrtdv3T3AHJ6s75WdonNAFPkeBh4PF0UTVSEiYE7vLLStLuKs0C8RWCctnFIBv+mV/gmREdZFw6sz8e3SQ2EOy7ShraLs9nZ03Es8B6Cb0fDVLprF8gVpGdoUHXAbnZI56ehnMFdVv7Xpd5akmruk8T9EJkIr204MzHCI4G/4mtO6X7/q4lHyzZSuRMwW38yysxe9x8sIm2SfWP+2dQJ+zRupNktbZbJpMmer3GJaQ9ypFfzWUu+BTgfLZJwKtY5Zm3LZmCUIGvf6Qz0gt2whfiD0b9DTvqVMUxJeZ+7UruTAJyEjqy3zHGImKFSiGpGaY8aUpA0VV99i33KHmIw/MOBhuiF0neyJP6WRZnLfc48x5cvqOz1d2v4IjKa46vyTAi727kCZPKnimG6pmNFZojgZMeZKcGeakxjG3h2ygDpNt4+iqDp4BJklO9V0zPoCp34BqkZN09lrKSzZah9sD+z+DTvBUpa6VAuZwFA/VwXg47yhfU7Scz5Zpjh9VqMVWlRzpWtF6BDswrSrQUy0pmgffjaMonM7rK6X46+fyM+CujmYNUYdmGv786n+aJtDQcTBE0xtRKp3TscgVwGwBTD9FF62xoXJJNli/cnlOxOhfly50eYWAFGPh1jLVd2GgtnjBIcn+5Vv+A+QP
 HOQMEbZU
 KgkzLIi1wpIqqDQ7Jb/ylu2SjrAiGrWqGc+3H0gfsKLbDjcg515O5/IzWqdq4FD8WkEt3IYD/LBX0ytZ1QLbe6B6m3GFjBGT4J4vLoCC3pUS/1TfoyuiV2UXdsXscdTMVjXyaNh+bC+Vn5oD5WXe//soCxsHe2Dbivd1Ddwun6ji6m3/RnGInfVBHNw+57oarVBk4babPJN32T8ymnsPXzKmW3tDrfcfn0qVe2wLBAixL1w4GbEH4/lxlUSfu0bhb8/MAGIky5qidnZINHBbHyGQBCFoQGKBIgXuKfG1xd1GCYzGgTuwjwRbaQG+KAqA34Z0a/ZTUMudUPYn4AvSFHCVnhs4p9+fu8R++BqFfX/UfXW+lWfEMYbIsBe+oZx/D1oOAKutWQ+yFHwO5w8zfoZMLz9yLHechkSur/1m9/mXO2J/+seMXhFz4+wXeCBl6AzcsVHiu2RC0v0lagBxzf8lgsM6GBpSTGv9Ldmb/bfsnf7gg46UIqm0+hLsZvGVbI8I0XGAG1u2dPgfh/iaiDwLN3mfqBmCJ0CeafuO4FlcdM6DL1svgM7TRV5/WxGjPY7qcXdYBAnvhehleTdEOJv9bp2m8NQGnU5w8GShhLWrUleYlsgyjPLfgjO1boKyb0xY54A6lRfGOuAZpQBT1DdsS18Kj4xKbXNlTXYJW6VEI8MR/O7tmZCgbSHhC1iw1rCgxd2pl4XCCxIGXf+0IIhG/SUuAM6hN7qMC2Q1JtN6HQsy9aIdl9GJShA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, Hao!

I will come back.

On Tue, Dec 15, 2026 at 8:53=E2=80=AFAM Hao Ge <hao.ge@linux.dev> wrote:
>
> Hi Ulad
>
> On 2026/12/11 14:26, Hao Ge wrote:
> > Hi Ulad
> >
> > On 2026/12/11 01:10, Uladzislau Rezki wrote:
> >> Hello, Hao.
> >>>
> >>>>>>  int vmap_page_range(unsigned long addr, unsigned long end,
> >>>>>>                      phys_addr_t phys_addr, pgprot_t prot)
> >>>>>>  {
> >>>>>> +        unsigned long mapped_end =3D addr;
> >>>>>>          int err;
> >>>>>>
> >>>>>>          if (WARN_ON_ONCE(!PAGE_ALIGNED(addr)))
> >>>>>> @@ -372,11 +384,26 @@ int vmap_page_range(unsigned long addr, unsi=
gned long end,
> >>>>>>                  return -EINVAL;
> >>>>>>
> >>>>>>          err =3D vmap_range_noflush(addr, end, phys_addr, pgprot_n=
x(prot),
> >>>>>> -                                 ioremap_max_page_shift);
> >>>>>> -        flush_cache_vmap(addr, end);
> >>>>>> -        if (!err)
> >>>>>> +                                 ioremap_max_page_shift, &mapped_=
end);
> >>>>>> +        if (err) {
> >>>>>> +                /* Undo the part the walk installed before it fai=
led. */
> >>>>>> +                if (mapped_end > addr)
> >>>>>> +                        vunmap_range_nokmsan(addr, mapped_end, tr=
ue);
> >>>>>>
> >>>>> Why do we use vunmap_range_nokmsan() here? Shall we just remove PTE=
s
> >>>>> without flushing? Since the mapping failed and should not have been
> >>>>> used.
> >>>>>
> >>>>> Just __vunmap_range_noflush()? Why do we need to flush the caches a=
nd TLB?
> >>>>
> >>>> Yes, the mapping failed and should not have been used. But we
> >>>> cannot guarantee that nobody maps the same address with different
> >>>> pages later and then accesses it. We do not flush the TLB when
> >>>> mapping, so the stale entries stay wrong until somebody flushes
> >>>> them.
> >>>>
> >>>> This is based on my limited understanding; I may well be wrong.
> >>>>
> >>> No problem, i also may be wrong.
> >>>
> >>> We have a reserved vmap address space, i.e. via allocator. If we
> >>> fail to setup PTEs. Do you have a real example how, when and whom
> >>> it can be reused?
> >
> > Yes, back when I dug deep into vmalloc, I was already impressed
> > by how well designed this whole vmap logic is. For the users
> > that go through the allocator you are right, the lazy purge
> > covers the reuse. But there is another kind of user: it takes
> > its VA once and then manages it itself. alloc_tag is the
> > example, let me show how it works.
> >
> > At boot:
> >       vm_module_tags =3D execmem_vmap(MODULE_ALLOC_TAG_VMAP_SIZE);
> >       module_tags.start_addr =3D (unsigned long)vm_module_tags->addr;
> >
> > execmem_vmap() is a __get_vm_area_node() over the EXECMEM_MODULE_DATA w=
indow.
> >
> > So the whole tag region is one vm_area, allocated once. It is never ret=
urned:
> > there is no vfree() in its life at all, the area sits in the busy tree =
until reboot.
> >
> > It grows on demand as modules load: module_tags.size tracks how far the=
 reservations reached,
> > vm_module_tags->nr_pages how far the mapping got.
> >
> > For brevity, I'm not going into the code, just describing the concept.
> > When a reservation extends past the mapped region, vm_module_tags_popul=
ate() needs to set up
> > mappings for it.
> >
> > vm_module_tags_populate
> >     alloc_pages...
> >         vmap_pages_range...
> >             fail halfway
> >
> > Even though alloc_tag disables further population when vmap_pages_range=
() fails, it will not
> > attempt to call vmap_pages_range() again later. But some other module m=
ight adopt the same approach
> > to manage its own memory region someday. If that module does not disabl=
e the feature after a
> > vmap_pages_range() failure, a subsequent vmap_pages_range() call could =
trigger the issue I described.
> >
> > So to sum up: callers may grow and shrink their privately reserved addr=
ess range via vmap/vunmap,
> > and we should do our best to support them.
> >
> >>>
> >> OK.
> >>
> >> <snip>
> >> 5.10.2.3 Details of TLB Use
> >> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
> >> ...
> >> Subject to the limitations given in the previous paragraph, the proces=
sor may cache a translation for any linear
> >> address, even if that address is not used to access memory. For exampl=
e, the processor may cache translations
> >> required for prefetches and for accesses that result from speculative =
execution that would never actually occur in
> >> the executed code path.
> >> ...
> >> <snip>
> >>
> >> So, TLB has to be flushed.
> >
> > Right. make sense.
> >
> > Let's think about how to fix the issue reported by Sashiko.
>
> Sorry to keep coming back to this one.
>
> I've thought about it some more and wanted to run one idea by you,
> though I'm not fully sure it's the right one:
>
> +void vunmap_range_nokmsan(unsigned long addr, unsigned long end,
> +                         bool can_resched)
> +{
> +
> +       WARN_ON_ONCE(irqs_disabled());
> +
> +       flush_cache_vunmap(addr, end);
> +       __vunmap_range_noflush(addr, end, can_resched);
> +       flush_tlb_kernel_range(addr, end);
> +}
>
> My thinking is that the case the report describes isn't reachable anymore=
.
> kvmalloc() bails out when irqs_disabled() since 693c2e04e3f1, and I could=
n't
> find another in-tree caller doing a gets here with IRQs off.
>
> I'd appreciate your valuable feedback.
>
> Thanks
> Best Regards
> Hao
>
> >
> > Thanks
> > Best Regards
> > Hao
> >
> >>
> >> --
> >> Uladzislau Rezki



--=20
Uladzislau Rezki

