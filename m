Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D6C4B606A32A
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 06:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Yi1tRjIp
Received: by kanga.kvack.org (Postfix)
	id D65036B05B4; Thu, 17 Dec 2026 01:19:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CEE986B05B5; Thu, 17 Dec 2026 01:19:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B8F5F6B05B6; Thu, 17 Dec 2026 01:19:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8B55D6B05B4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:19:15 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 6001340203
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:19:14 +0000 (UTC)
X-FDA: 85552472628.28.D766CF9
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	by imf25.hostedemail.com (Postfix) with ESMTP id 5B738A000E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:19:12 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Yi1tRjIp;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf25.hostedemail.com: domain of souravpanda@google.com designates 209.85.160.182 as permitted sender) smtp.mailfrom=souravpanda@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797488352;
	b=LbZ5gsF2JCTg70BCmGNlbvwPJ9Z7eTctY4Oy+kh7QYhJC6oCVjaRuTVrW4zJ/S9nQesenT
	PodRaUf8j4vHqsTpFi4iRU0FwGz9kojIwJySNPSQoVldYy34HRNLBXyMfoYnc3XI1rBNz8
	WQI3JcKXFZUEowu8vLTWvw0Bv1QGJmM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797488352;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d1OMuCdbrHwpi2L7pl+xpY+3ccG1ftxhTbKqoA43/ds=;
	b=zdkLFFEXuQ6fpOs0kyZChzudbiGR0qchjcdkNVnV3n8TGoE8vblRcdNDTmkMh70Wol+N9O
	7bIbSd2msTcDacZ4G+1J7BpX8hMx5+LNt3Q5KitbDMDWVC4XSPTb+8cobSWz5Svfvkc4P8
	t963CkuWr6YCYIaJQRmZnQgWk2q02hE=
ARC-Authentication-Results: i=2;
	imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Yi1tRjIp;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf25.hostedemail.com: domain of souravpanda@google.com designates 209.85.160.182 as permitted sender) smtp.mailfrom=souravpanda@google.com
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-56020306a65so167481cf.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:19:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797488351; cv=none;
        d=google.com; s=arc-20260327;
        b=HnoZ7RJC6PivH+T3gQeLsrEFZVz92jBH6JII7T03ip+Z9C+BZ+5Qo5P2uK+sZIOcW6
         EMzI0Iv/RDuC+WvivDruyaPRWrRzZIZfAAClTf+l+pKMSHfV253vIedHQBq3OW2wqvnr
         Cvd1cUsLAh1xEidv483IOGtsUvt8srEOOFWddgLQJmpQVQ7mQTRZSU/3Mi0l1yve5e7O
         qILRN1fNDSmAkrhbuLTmL+Tb8KPktBes84ZMhG798/pkjbHyDY7ZygyvFk9GktZX/ISG
         p8ua5FlJAAC4vSTMi9hFMZ3mJkraMGSAdUMpmckzSi+jGzaEThydMu5Ryw6JRSVGoLhq
         JQIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d1OMuCdbrHwpi2L7pl+xpY+3ccG1ftxhTbKqoA43/ds=;
        fh=4LfYSqpixkJ17TnTK4LCZxTnsUTfguj++YQgTbpI6CI=;
        b=s/v85pSvoYPzm65JcZuu2VbrTLZ/K64lm4c7Eysm5Mmw185giKC4bAu4Z416GU8p25
         qHERiW9p+CogT3TtF/j5HmT5F6kTlcCreODZOAzlVmzJTk8q1KvtBv9fBDoo9BrcoFDa
         wecLoYHNLBkfwP9CINsuBb3gkKybEIxYk0M4nnYq9sulHWmIGroFMeGE0DTdSynWW4rP
         hlUEuRPA0xjP9ArCERZJvWvBXJUjSTRKgDk4iKEAdyp7St/Gr8cJE/9Ug/M+rxpwvdpG
         r3NTFj05llv7KGc5/3ZbeiNoQhNtOetcRqeoZ3CKvyyDcJu3sSL3Ehc9ZMAiCMZXE+Gr
         vXww==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797488351; x=1798093151; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d1OMuCdbrHwpi2L7pl+xpY+3ccG1ftxhTbKqoA43/ds=;
        b=Yi1tRjIpesn4YFQL71nt2wCSV8R7f16XgkH4K91AtWKwVB1mll0Es8eB7djGcqH4I4
         35XJaZZzCMFiMbxD3+uF1Ep3kVs4Lkz0wa4ECERnhH7mE5Gq4U/Aylae5Juy5iOtxeIh
         k2vvEdCfRovVpEAIFpc/MwDWsiIagdbhvh/WvCJQ1xiB2nfund8M1V3cfBXKUlzoEsAi
         uTnJRLq9sgxj6Rrn+qR/UbaNb52GhX831ohr46sXsIylWzbWuVeDG0l4TLC8wZcBMuDk
         qPAog8iiTJskcWi9sMuw+DysudNzgp93XaGf2zIQcZai04/rXxipJwIApV8ui3beP3Hj
         1mXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488351; x=1798093151;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d1OMuCdbrHwpi2L7pl+xpY+3ccG1ftxhTbKqoA43/ds=;
        b=zaARsF0P+fZ5K5/hzJF1eESCm6xhdnPwQHBxkEkW2J60HyLeRrt5QOOCwj/1r6nowl
         ll4XhoMh3BSDhbib4RpFaaHmZmYpbF4wwUQa4b0EAEpPNT6/n7JS3Td+xZBbcZezmPgW
         W56jJqr6lKQmv92LIS5HtqNSoksrNpA4ChpjNrfvf+PuZRHFyf3hg36BipbIBt84lV54
         lSickKnTtXBv6P/PPNaNH37F5EI0DMipfxU8nVRjWEP/VZv5F4GG2l1+5zdwDTODTpDD
         mRfhgY60wZ6x6zjGY5RZFkg6EJKS82ToaKWUgAsFWzJmjm/BYiIFmF9Ji13a1lwwnW2m
         GMQA==
X-Forwarded-Encrypted: i=1; AL+hErHra2lCpkVxKXWopqlYqFllNpkSyZVq7BQSXSVLD/NZyOUA+4U2/AxkzirHOsWDfEyCW2sBLDVkEg==@kvack.org
X-Gm-Message-State: AB4q+uEkZe5mv7BRegP/fYsaclwBG+LLyFfT7F5pOnvJJciBPqA05wq7
	7RuY1JdByej342ks4ku9yooT3xMjDkJ80KB+w+L5sOHlzj3j0qB7oPkeWGzuZ7rgn/UCiuknrF+
	JunXNgmFzOlem29OU+a4bd27EfLlkqjMyLbVn2rH1
X-Gm-Gg: AZFdTZeLg/zDuIGeQNgvvS3Op8f/cN4zmCFBqJEAgtoXUMVhISzFVGxNaRPJ1HYwReA
	1VmzLt363vSNusbg4ZUXmgpAyCLNATQVQ5oZNF4Z3etey3tVaCfIGHYIpOt/g301aKqtqbsMrY/
	S13Dgl9iJoyXk0HUJcm8+wDT+OUQseqpVwWrOlDTEsMt4A9jG6/9gryi73GdyoKVfmZG0oM2qwO
	h9mLERtp6j+FJPiC1mSQb/4MjWQXPveM7nZNKCpaKOmen9Xr+7PQKnwaHSD4CB+dpvcYAMw1n5l
	RgG8GjLjWmeN+DRx2MENmDnUS1LF3LmAa8cOcfpENN+U+ul3R7iSfC2j1tiKJtr5YyrotJ6CQ+n
	z+0/zJSXPsa6A4i4urrS68Iad87ZolCRF+EqchtFD/BFpIa9Yfwg6bQ6ziam66Fb2JEILE92UPU
	/FLMyUeBcGdfohx8PK2kBFhk/Fznn2R3hoQAvuNjgRdnqtCyY=
X-Received: by 2002:a05:622a:408e:b0:55e:3713:54d6 with SMTP id
 d75a77b69052e-5604aef3253mr6924801cf.28.1797488350769; Wed, 16 Dec 2026
 22:19:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com> <CAM9Jb+hB97Z6Rr2seusZKAw1it-MnqW0Jg_8VaHX7oOonaYWHg@mail.gmail.com>
In-Reply-To: <CAM9Jb+hB97Z6Rr2seusZKAw1it-MnqW0Jg_8VaHX7oOonaYWHg@mail.gmail.com>
From: Sourav Panda <souravpanda@google.com>
Date: Wed, 16 Dec 2026 22:18:59 -0800
X-Gm-Features: Aa3M54qFqSjVAO2twF4q2IOeoN1dC94a0cH6xdqMxgNTVCPePf8D-h4nEaaOjNU
Message-ID: <CANruzcSRf7KGq7fJEJs70EOL3mSwztW4oj6TfDEdZE0K+wVCEw@mail.gmail.com>
Subject: Re: [PATCH 0/7] virtio-pmem & device-dax: host-backed range discard
 via fallocate() / MADV_REMOVE
To: Pankaj Gupta <pankaj.gupta.linux@gmail.com>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, mst@redhat.com, jasowangio@gmail.com, 
	eperezma@redhat.com, viro@zeniv.linux.org.uk, brauner@kernel.org, 
	iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, shuah@kernel.org, 
	david@kernel.org, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 66qhrhfaoycxmnztxnhiw39k7uzsmas4
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 5B738A000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1797488352-591120
X-HE-Meta: U2FsdGVkX1/qxHHGpdB1VXDCkbh2KE4D1L8nam71jJEYTPmP0P5gQFA+GOCQmlpnn4tni7Yj0hfPQ4NsqyBboP6WWnCVOi2RzCU7x9O2JVgqeZLqJOZiQFW78/Z1l1z2ehBL3pA2NDrcD2Rj1MYLfGexVuS9yg8frYG8FD6AlgIMDdMeEq8NI9gVGXmtTSZZQtCPAogsjkDJxd0xmbsg9W81taipmNzqMFAX3XdSWnMf2Lo1Q2ikSenPE7vkZ7cw/Z9831oTqFxZBy/D9dz0xzG92rzq06M/ZwoYnM4YjRduXx0Zu3+/VKYnCaiIPA/dOtqA3Ir1E49bn5bLdS+KxsUKmVSCBRQzHaSAQDkBXLhrijozXakVe36mKQcvtOa+8BmU36sciMMeU1IlHSBhgROqlzE/Lc+0x5/itOe3JI7Y1joJAHqo2g77xEq+56Dk6uCQbgDVN5lkn7OACQFiIaPIcVegxIA2oiIb2Bb9LVOnFNNkLrslZ/9tdQ4BJ9V9LUWE1aHM6a4IicvqaR/od8M782Scz3Q0saRBUo55X24ShGWxlltp6aobsQib/N0yxxWTIOtNKB8IDTXSNQjuVbeHBJDpbG89ELFYahYQlnb8f8PKo+BDcjE6UuuVW0AUMTW9RonFUVjJJCPVxKV++eVz2W1jQspzWI8Tkd/YLnRQEcQcAjbLC4Uyy4FLeDUjKUskVtkpuRgYCFQ0douzx7lNF88anco5Qd0RlzxEGmjGB4iWUtJmFwEmw0S6isKT+YoXfPdPjJPBChyYWGaXcy3p36CQ/2if3AwEwKAW4o+rSzihmm/bHk18XDbPnjjuYO+MWiKRrV/zVoIRUkmUvCEgwPNX2UXW/LlOnBP+3wsyMxmIeCexnebvrNnSXCZctUAtrcjOFBBpUk2ZM+BiIS130vWd7Mmr7VJKIradGW1pY0EC/2ptmB5sI6wHAnFc8xmzeE63f49JN6K1v+a
 gUHOvO+b
 kB6WbmkBBg9qjpS5eNJTy2Wk98hKYUJ23RXt0WisAOE5U+4WZkrBy7NQmb1KnMXOXPTzv+iWMEFgmIAGfNY3m3/czHZ0+5Tg8oMg6NEJfwdYZvaclcdbfraJFK9WHO/eqTN0qD1UV3497pibyzDjlsT2Pmu7il9rpOsvpD+rBbVkV5oUBX9dQmlTzGnZf3FgZO2NUFLG0fmvTLqB3mHBtgBGb7Nyp3WpB4AAZdaaJ0I7UaRrbB/RxCrinAVTkg0YbdbChvd3rnVe/o0EfHC34BvtdSbD8oOzp/yTd0Ea8d5+UEySPUecJtTajl36IjDJJvMW5wypVmid4v9UrDH7T1Xv6H/0nKpAQ3l8+Xx3R3El4YRgQV0dPgqhOZR3jH7KkkIxJDEWFO9JcS/kdY0xnSLJDjaZG/WEd54XSQUhvEBqfXvGF2r4cOHcXyJ6xOtF2u410L1rLiHOj6+C5oJPhnbn8ET9dIUmTxjvv0N+U7/wgvKQdofMQ1ipXjfnfa0ktSmC1wjfZO99o0plDeIH21r7h2rWQrTfhCIg0TAK8yX8GMCsmet+LyjuU1uimcaF6s/1qvh40jMGo0PnaUcRZKdULHfcbEPGWW2xcqE/PGOEAqfbglQzKKrGNc53AlcA2d/v6BbyVfKUThr/7QGF9iM/wgQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 11:54=E2=80=AFAM Pankaj Gupta
<pankaj.gupta.linux@gmail.com> wrote:
>
> > Device-dax on top of virtio-pmem is a cheap way to give an application
> > in a guest a large heap.  With 1G alignment the guest spends about 4K
> > of struct page per GiB instead of 16M, the mappings are PUD entries, an=
d
>
> This is interesting use case.

Thanks for reviewing Pankaj.

>
> Is there host side code (QEMU or another VMM) to try this with?
>

Yep I had it locally, now posted it as a QEMU RFC:

https://lore.kernel.org/qemu-devel/20261217042552.1929711-1-souravpanda@goo=
gle.com/

Other than that, I have been testing with CHV.

> The RFC said the virtio side needs a spec change that would be sent
> separately. Has that been posted somewhere?
>
> Thanks,
> Pankaj
>

Here you go:
https://lore.kernel.org/all/20261215034222.3075178-1-souravpanda@google.com=
/

Thanks a lot for your review.

> > the guest physical layout never changes.  What it cannot do is give
> > memory back: fallocate() on /dev/daxX.Y fails with -ENODEV, so once the
> > application has touched a page the host backs it until the device goes
> > away.
> >
> > This series lets userspace punch holes in a device-dax instance, with
> > fallocate(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE) or
> > madvise(MADV_REMOVE), and passes them to the host through a new
> > virtio-pmem discard request.  The host frees the backing, for example b=
y
> > punching a hole in the backing file, and the range reads back as zeroes=
.
> >
> >   Guest
> >   userspace     fallocate(PUNCH_HOLE) / madvise(MADV_REMOVE)
> >        |
> >        v
> >   vfs           vfs_fallocate()                              [patch 5]
> >        |
> >        v
> >   device-dax    dax_fallocate()                              [patch 6]
> >        |          1. block page faults on the device
> >        |          2. zap the align-sized mappings covering the range
> >        |          3. -EBUSY if any page is still referenced
> >        v
> >   libnvdimm     nvdimm_discard() -> nd_region->discard()     [patch 2]
> >        |
> >        v
> >   virtio-pmem   VIRTIO_PMEM_REQ_TYPE_DISCARD {offset, len}   [patch 4]
> >   =3D=3D=3D=3D=3D|=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >        v
> >   Host VMM      punch a hole in the backing file
> >
> > The granularity of a discard is whatever the host can free, 2M for a
> > hugetlbfs-backed region say, and has nothing to do with the size of the
> > guest mappings.  Device-dax only has mappings of dev_dax->align, so a
> > discard zaps the entries that cover it and lets them fault back in at
> > full size.  Guest mappings are never split:
> >
> >   guest mapping   |<------------------ 1 GiB ----------------->|
> >   host backing    | 2M | 2M | 2M | .. | 2M | 2M | .. | 2M | 2M |
> >                                         ^^
> >                     released to the host; zero-filled on next touch
> >
> > Patch 1 fixes an existing bug in the mmap() offset check.  Patches 2
> > to 4 add a ->discard() hook to the nd_region and the virtio-pmem reques=
t
> > behind it, patch 5 lets a character device implement ->fallocate(),
> > patch 6 is the device-dax side and patch 7 a selftest.
> >
> > Changes since the RFC:
> >
> >  - Patch 5: let every character device through instead of only those
> >    that implement ->fallocate().  One without it now gets -EOPNOTSUPP
> >    instead of -ENODEV.  (Jan Kara)
> >
> >  - Patch 7: the selftest no longer defaults to /dev/dax0.0.  It
> >    overwrites device data, so it now skips unless DAXDEV names the
> >    device.  (Sashiko)
> >
> >  - Patches 2 to 4 were one patch.  It is now split into the nd_region
> >    hook, a refactor of the request path and the new feature.  The
> >    ranges are checked in one place, nvdimm_discard(), which also
> >    refuses a read-only region.
> >
> >  - Patch 6: reject misaligned requests before taking the per-device
> >    lock for write, clear the device_dax binding flag before waiting
> >    for readers on unbind, and fail a request that the ranges of the
> >    device do not cover contiguously.
> >
> >  - Patch 7: use 64-bit file offsets on 32-bit builds, and skip on a
> >    device that is too small.
> >
> >  - Rebased on current mainline.
> >
> > RFC: https://lore.kernel.org/linux-mm/20261130012354.1894611-1-souravpa=
nda@google.com/
> >
> > Sourav Panda (7):
> >   dax/device: validate mmap offset alignment against dev_dax->align
> >   libnvdimm: add a discard operation to nd_region
> >   virtio_pmem: factor request submission out of virtio_pmem_flush()
> >   virtio_pmem: add VIRTIO_PMEM_F_DISCARD
> >   vfs: allow fallocate() on character devices
> >   dax/device: add fallocate() discard support
> >   selftests/dax: add devdax_discard tests
> >
> >  Documentation/ABI/testing/sysfs-bus-dax      |  10 +
> >  drivers/dax/bus.c                            |  42 +++
> >  drivers/dax/bus.h                            |   5 +
> >  drivers/dax/dax-private.h                    |  17 ++
> >  drivers/dax/device.c                         | 195 +++++++++++++-
> >  drivers/dax/pmem.c                           |  15 ++
> >  drivers/nvdimm/nd.h                          |   3 +
> >  drivers/nvdimm/nd_virtio.c                   | 153 +++++++++--
> >  drivers/nvdimm/region_devs.c                 |  45 ++++
> >  drivers/nvdimm/virtio_pmem.c                 |  31 +++
> >  drivers/nvdimm/virtio_pmem.h                 |   7 +-
> >  fs/open.c                                    |   3 +-
> >  include/linux/libnvdimm.h                    |  19 ++
> >  include/uapi/linux/virtio_pmem.h             |  49 +++-
> >  tools/testing/selftests/dax/.gitignore       |   2 +
> >  tools/testing/selftests/dax/Makefile         |   3 +-
> >  tools/testing/selftests/dax/devdax_discard.c | 259 +++++++++++++++++++
> >  17 files changed, 818 insertions(+), 40 deletions(-)
> >  create mode 100644 tools/testing/selftests/dax/.gitignore
> >  create mode 100644 tools/testing/selftests/dax/devdax_discard.c
> >
> >
> > base-commit: 368c8aaaef5e76664339c54d364cd65e0a1970b0
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >

