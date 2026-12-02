Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32BB0606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 13:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gUBcKk2l
Received: by kanga.kvack.org (Postfix)
	id 028CF6B0616; Wed,  2 Dec 2026 08:08:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F1A9A6B0629; Wed,  2 Dec 2026 08:08:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE2666B062A; Wed,  2 Dec 2026 08:08:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id AA8AA6B0628
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:08:10 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 4945F1A02F4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:08:10 +0000 (UTC)
X-FDA: 85499071140.10.A9A200F
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	by imf01.hostedemail.com (Postfix) with ESMTP id 4828C40003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:08:08 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gUBcKk2l;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.167.42 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796216888;
	b=UtzOvwDwrQFQV/v5JlEfcEq2zPSY2rnCAHPXZMMUNTqsTxjJY6LSxeWLvbbAA79B44U4bJ
	qi/9U/kCo87A2FW7rqtKT98nbs+NsK7kBrqpXLR1VEcY9yfdWVQ1M2HeSTQ+IcNqHZCOPz
	gdBlg6/Gq6yKZhGjEMMF/Ak1ljRZ3wQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796216888;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SBoOwV7ZoWo3OY2or5QA23nqptVWsXkcc8tdBEMP6H4=;
	b=z59X/rcPlbIClT7YK9v4EcytYhIsr3Zd2osjMkp26S12rcHAP7z3UKFKdeKNRnVCzixzkF
	5c0KpPjMxJutug1ONCjkyNzDFAVxyjcALzrioXXBzCl9+XFsuGT899vx/fIJAwstqycUP/
	cU2rLOlAzO3nC0t/QtgK6IcsXT4lpzM=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gUBcKk2l;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.167.42 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c0ea47f5b8so1531671e87.3
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 05:08:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796216886; cv=none;
        d=google.com; s=arc-20260327;
        b=gwZ2I2hh98j7DUFK9yw0lDQ7fwM/LKsgUETTCUsc9wvN1gi4YyitZaeScUp97mA5yl
         xJu0xcAgEu4scrC2MyDxtLEJ3Q7GbaWuUoj1mCP6J46SHKUaXyuZVq2ftmj9kG6TUAEI
         aDgahgRyM+BB3wWH34uY5zwlYyU542qiHLwBvjA6Qp2VAg1WuON2Wjs5Z7vj39DWeCyK
         ObWOx2NraGNTSxHxU+0waFrK9xlxkl3oi/hpUlqBktJPecf4k9VebmROMrNaNMw1+LtM
         idbGdwhogkMOaG0kMoB7HfDKFzQKC1ms2zAAUwQLfp9uRyir0xGCxRbrfPb5eNgfyhXA
         jKvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SBoOwV7ZoWo3OY2or5QA23nqptVWsXkcc8tdBEMP6H4=;
        fh=97DDrFGaUBI9wh09d+qmDveX/YfaUy2uR3vcpQB6SEw=;
        b=EY/dwq6V/e6/7XnFZpdevwcUMd2OWIzKglH0jRdGlA25/3DU/ffN0iM+RrT4CihCWG
         qZ+yjPP3GzNJbTRmDzBdxbbZ/lQHi8kJ6Sl/Eh/3wUljip/R0mJQR693gDsBOzsFYbit
         QxyNo7HANyuAKIiFOuqvMhzWZh7sgiarE4NO5y7EU31JxHK1OfSax65U+47gi6Q8oe4r
         Mp+lG9L77lHYWmPR/sM1l8dHE8qRyEyiY21zdlbXaFRNWk4kuwAwC8I3VDYjPwogHKgu
         mXXqKL5CgOFfkOGbHoyo/F1D2XC3NSo2ciDz9BAiQP4Wd1pwhbTembGG5yigfy7pBRBv
         K6Sw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796216886; x=1796821686; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SBoOwV7ZoWo3OY2or5QA23nqptVWsXkcc8tdBEMP6H4=;
        b=gUBcKk2lJRBz+jxAmP30mxOSeeBjWBxad1menR05wLbdQvGuPGiDVZmjhFLx+YxUtU
         vZq6YVMqib1u/W1FXOVOZ9tlpvqmU/yK8R3YeeCzavTX9VYisKnVHheYYJVXPlIEKYjT
         qIERY+rEyN7k9PetWae996GJJesGODBHulTNUYBErhAaYS+pr6DPICCBki5y14SaGvKx
         nU/tEYZyiNcewiz5whw3tRzpvRfaqhE8/WSLRBrlgbivnk5H0zlJ3VUWkLIzGMNwLyD4
         H6pFBHdF+SSPvtIoLUymElYccmlMpN3LCD3LSEbQ0B6bHMVTvCRmmt0gWMCZ+uw7SNB8
         M7ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216886; x=1796821686;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SBoOwV7ZoWo3OY2or5QA23nqptVWsXkcc8tdBEMP6H4=;
        b=SHM7fT2LtFrJxCdaLPITjJSyIZSfPdQvZfm65emn4Uqkj2d0rOY0Uwbae4hsWPkXQc
         gZ1tWFrbip8GkFfqTxa6iJkQpKK3SKhGg9rIVmDC9Rkh1ufn3jNmhNTiMzWUycpyh95C
         u1iwa52e0uxawjkeSOdQGrjdxaLbT2O+p1zEOsbcd7kiB+4n8XDXhpdLoipJGIwLgOgz
         Xm7gCskbHFt/jVdt1fPM0sZ3L9TFvpkqxIOW7Y9gDgpVUk9BDWlSQolkm8aEkf2GwyAX
         23JSkmcuiRvt1qG5BEat0sycN3c8TSMmOGor76ygmENMjU3wr4sN99yLSLm0vtnI0be3
         i6DQ==
X-Forwarded-Encrypted: i=1; AL+hErGlEux/zoGkCD7qonCyav4GzqlFlawZ4OpQrJxndWfnillGLTqz/LiYx8VpFYoVFvVpn8gX0nuDzw==@kvack.org
X-Gm-Message-State: APuU4Z9UuWgPjXSDFjJbaW7Hk6FleSLdSlLjEp8qwwRvU1z/CJ1T4i+0
	aSGW3TfJJj6UC4/9fLsXm1S3svx0py3VwaMcTgQp8ZEfwfTycZpVDz6smRYtzPmV8JTp8v9IsNC
	1l8RU+MpYuYFqHUe1O5of8xd2W1RsubU=
X-Gm-Gg: AZFdTZfLe9yXk8yiR9hLIUhGFlWenY3sd6YPO4nSVnJSex8JPWFnjuJh7vOmXLtsaF+
	MGiED1McjZcZzcehxtEf77ofJC30yFU0ay+TrW05vKI29odfU/bXxHRgA3vJdzLzwcKb73me5II
	RXSKC6qqpM69oC5DNEWpMdNW7XeNuiEBEUrlYGC4B+HeFQO0S4AHjnVgt8HTtRE/RfmMRKJqdPA
	TJ2+FJP5AtT6n/fJDOTAxZ8zbNdFS/MnSEntU4NtS6WKjjpAggrY1NfrzUpNmfK7tq0YTWM6/mt
	8eU/KBDH+9hbKj3p7YdcM8c7b8uGOO5/FLXAmic+mKuVZZlWKu3usMwD2t5jYtfx5NJhojSkvEf
	ABspn1KZaZZIawiyMy66P7EzZhlnVp3zi8URd2i57KIV6ltt/v7s0ZwHItv1K
X-Received: by 2002:a05:6512:31c3:b0:5bf:e6a1:3115 with SMTP id
 2adb3069b0e04-5c1bc76a33fmr15539336e87.2.1796216886238; Wed, 02 Dec 2026
 05:08:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
 <20261201131135.2914944-2-hanchuanhua@xiaomi.com> <aw7IZ8i6pz9yHEYH@gremlin>
 <CAD0eUrbpyNFB7nRRb5g-SothGPj41CScx+FL+_W29N++OSbOcw@mail.gmail.com>
 <CAJuCfpFP_Zno2pN9GkUGJFKpjbe1=YRF8Qk5tWLck3uadgKFWA@mail.gmail.com> <aw_fpcuaRgHvMhpW@gremlin>
In-Reply-To: <aw_fpcuaRgHvMhpW@gremlin>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Wed, 2 Dec 2026 21:07:54 +0800
X-Gm-Features: Aa3M54pKFq-i8VHyZ33I95TsT0V9TiVzLNJK2Uuz0AP9CLaNQPxD3-Glb8mIL-4
Message-ID: <CAD0eUrbLY_Jq7QX+c8Qd71tW6RiaX20KaDnVHhCYRoTyhhtSWA@mail.gmail.com>
Subject: Re: [RFC PATCH 1/5] mm/mmap_lock: add vma_start_read_rcu() helper
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org, Michal Hocko <mhocko@kernel.org>, 
	Matthew Wilcox <willy@infradead.org>, Yu Zhao <yuzhao@google.com>, 
	Kalesh Singh <kaleshsingh@google.com>, Hugh Dickins <hughd@google.com>, 
	Ridong Chen <ridong.chen@linux.dev>, linux-kernel@vger.kernel.org, 
	Chuanhua Han <hanchuanhua@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 4828C40003
X-Stat-Signature: sjp16k61m39mw346ike4d9nxhjs84ony
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796216888-614029
X-HE-Meta: U2FsdGVkX199Pyh9vrLFsI01PF5E5UXYI39slkK7ApFOzQRBnU3HH1EPcdGOAR7dWAW4llzLGZdkCKDQ0NcBnEUPs8NCzU1jJ2x9k1o/fu3Q/Q24/BHsPHBl1QO60juOpIcBcXH+TkVIYI2mU69DBJh66W6wJP+5owNxvAj3XGoexeNqk1ArOS6zlKh9n7UYvN3hxXT2gCDcOJshkaDoJtkxGHhRCS7BZI9XWt75ivTQGEAPsVW1kt2yhjQPBCwS12z1xfz1+mntl7tvmWHbDfXa4j/U9W5M02r1V0K7D37HG/78Wjj6XH6vA94dwef0Cx+1Ku65C7380kqwb/sxKs8fanx7Q3Nh8b49N46owFurTpwqaXNZLMYtZ6jmc4ab6T01iIpe2FuM9hWfS5TWuWqqAsE0LdHuhy97hAvQB6wEtUj5VhOAarce2/VNevinnrjB10GncIutsEHQIZDVTi5nacgif74wii8dM7zbkFqcYfmoM7KSD2pN+sJCow9KLajVrYIsILlsOWp25f7kV+6w6YIWhsODNb8lIJuXKIyftWn6hmi7KyhvDnljMCwHtWTmkvHjp00qVEkl96Wuf7z+/bhUH4wZExGUN+5zd+MNiz36vDRMdERXULcoLw9jmLB/3FOPnIjUHu6+uqGJbI47pA5r4xgM7g5AwC7TopxmIVShYiF/nVGm2u4UE5tvqYa7legCOVaWHidD0tpCyHQorJRRG2+6aoCHc2piL2RPF0nMQWWfPpxZANhRQfekqjUC6R71OX7rVUHEvIoMbRu+MQV0qmaNxhu05SAFPxLBDSWVNbSgt9d29EbSuDDCrrAZ5dHBs6IrNdGmZvTBmzDxCNuNCMpi7Ugbd9wqmEVZ0kWFYMmRHz/dc55XW2fZrBxcGM3atEff0Lxzrec/qAkcAhph8Or75gUkstMDtYcZp8Wzlv0e7XfW8hXNQc6wbxQlA8bzDBPw/pnwkLk
 +CAzXmpU
 vmXtHR1Q2qQ36H0mO4C9xnXimj2IqJS0TLq+ug25eZYpb6on9fzVDFkva145iSm8mU/fo1wbdZpWg7sloDCcu5hIBOxQZ8wKx73hIQQXRgaO4ecGIFsf8gspXmwFddDgnKCj+0dB6svk+RTHoSiJ4L3wmupTF3dpcRtLbcVf+nsa2EA6iJpHsTfvdPoQaDFhTWn9NucPimo705QexreaatQYe/XthgzmvZOzZcfAeXQtJMF9KORV8hgAzkBjwMVKGzEU+uH2rMqxa7hY7lOE3JdhkTtBBoefLwojQ34/KOCtpv5TLRxXx4nrY1YLbrJExiD1OQjt6/c8G80Ui8qBbfpopYGOas3BxrsRo+x5uVlCCayQuCuTBdNdtSvBEtmDWhhgaiMiM8TCql0ZQfhLDypSgRaSARUne1S7OePNK55CpvijtFXrvItUz9i89xHdFodnfD7BUAAK2KChWaSWyRvYQK48WMsccBC82kx2SF/SMXcU7yOs6sBPCjmXr6zFn3u3lyQg+aPhR0JtcHyyFEF6hly+8L+jpA0ZMBny/GWjGY/0I3yP4LRE8UcBF5n3XkCO0EGDEUFT0WgahpbgHBky0kyGpC7JSZSPcRkVwZ37wpRI8RdWvO/6VX36na2/o8mZnHZAiprKa3IK9oVx8t+J80Nxx4F5bVfQMPJObS2VoArsgMVm7buHAHfWKheqgNvNuvffVJwvx025/FLFK5PlgcCJcAauZkajP2h5GlJ9EArk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 5:10=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> On Tue, Dec 01, 2026 at 06:49:55PM -0800, Suren Baghdasaryan wrote:
> > On Tue, Dec 1, 2026 at 5:24=E2=80=AFPM chuanhua han <hanchuanhua802@gma=
il.com> wrote:
> > > I did use an AI assistant for this series and should have said so, so=
rry. I'll start with smaller MGLRU patches.
>
> Thank you, I appreciate your candour!
>
> > >
> > > The mmap_lock waits behind the MGLRU walk do cause frame drops on our
> > > phones, so I'd still like to fix that at some point. If the MGLRU
> > > maintainers have a preferred direction, I'm happy to hear it.
> >
> > I looked ahead at what you are doing later in the patchset and yeah,
> > that's definitely not something I'm comfortable with. Lockless VMA
> > walks are quite complex, just look at the lock_next_vma()
> > implementation. Speaking of which, from a quick look at your
> > walk_trylock_next_vma(), I think it might have been much easier to add
> > an option for lock_next_vma() to not fall back to mmap_lock, which I
> > think would have been enough to fit your usecase. I didn't spend much
> > time exploring that direction but it might be a much simpler change.
>
> Yeah I agree making a version of lock_next_vma() that doesn't fallback ma=
kes
> sense, but I think best way is to model it on the BPF user, i.e. replace =
the
> open-coded work there with a variant that permits it.
>
> Then obviously others who have a use for it can do so.
>
> Maybe try_lock_next_vma(), since lock_next_vma() is trying to guarantee a=
 lock
> either way?

Makes sense, thanks. It will take me some time to get this right and
measure it, though.

There are two things I need to check for the MGLRU walk. In the RFC,
the walk skips VMAs that it doesn't want by their flags under RCU,
before taking the VMA lock. It also moves to the next VMA while
holding a PTE lock, so that lookup needs to stay cheap. I'll see
whether a try_lock_next_vma() that works for BPF can cover both.

>
> >
> > Also a side-note about drop_mm part in this patch. In [1] Lorenzo
> > recently changed vma_start_read() to use mmdrop_async(), so that
> > "mmdrop() is a heavy operation" thing does not apply anymore.
>
> Yup :)
>
> >
> > [1] https://lore.kernel.org/all/20261124-vma-read-lock-mmdrop-async-v1-=
1-257f99f551de@kernel.org/
>
> --
> Cheers, Lorenzo



--=20
Thanks,
Chuanhua

