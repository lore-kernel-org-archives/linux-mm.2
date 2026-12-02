Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32C9C606A33F
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=in9vOl2C
Received: by kanga.kvack.org (Postfix)
	id 3DED16B0633; Tue,  1 Dec 2026 21:50:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3B6366B0634; Tue,  1 Dec 2026 21:50:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2A4B96B0635; Tue,  1 Dec 2026 21:50:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C815A6B0633
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:50:11 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 54B494018F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:50:11 +0000 (UTC)
X-FDA: 85497513822.26.E539F29
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	by imf11.hostedemail.com (Postfix) with ESMTP id 64F1640002
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:50:09 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=in9vOl2C;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf11.hostedemail.com: domain of surenb@google.com designates 209.85.160.170 as permitted sender) smtp.mailfrom=surenb@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796179809;
	b=DwBXHNcA5cVF/qcVshFSAH5BjbK5bjSrpIf7Ps6NKfJBiipg4T2UGkczuh8bGvPAva4T4a
	qUpfOj9RHTcI7Bp/739c/LmChCXcpobMAFUzzi5D75R7igWmKmx9DvJMURviAPhO0ZHudC
	1fCKeXa7OvF5DN/LxXk41+evRXq9EjA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796179809;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sXHjAE9RAj95ndRe2x2wRIyt8Hje/kTGGx/vGkaCuzI=;
	b=7Uz+6QkjUo2zQuXVuQ2IFfu8xAUh+Vxj6YywEiyBVcq8laZLz0HXZuKJLOOu89LwvSGsf8
	QVZR8XmpRyDCA21JB4UZLVSY/viCLkjsOZQcz7Zzg6dnGhdJtz3dtTEr4cPLhawgj2cmcV
	MqFakmsYIcONJqpc6XKAJGcSFD5FEHE=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=in9vOl2C;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf11.hostedemail.com: domain of surenb@google.com designates 209.85.160.170 as permitted sender) smtp.mailfrom=surenb@google.com
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55c7445cf85so56741cf.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 18:50:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796179808; cv=none;
        d=google.com; s=arc-20260327;
        b=ivbup79tTsFlwyC83gRlVXboClNZMt6bCQCtKBihRnY/Oma1IGVlfopHB7mnjBxmJO
         bSLbVqa+NcCAwN3lviXnJzudFUWVcuUto8yuShmSPUBsax9GJQHYqemBaXnmYSgfIQYn
         lJPHxo6a7XFZ36d+4NPMSxmMHcLz95AOH+oj+Kjfu/3G7D+GeZAnlhKzRg3RS86+62dg
         yUm6W6forPdrjnZHz6rg+Vj9GyE5KgHS2t3CO5DJd33vMcteHlXJ5infOUuC3KvTbpyw
         7l2XaqOQqGcjGbEl1KmPBht1bshhd15m/iv453+uauiixGz9o6ezPSDdN6lFzJqwxeHD
         vprA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sXHjAE9RAj95ndRe2x2wRIyt8Hje/kTGGx/vGkaCuzI=;
        fh=M+IqBRAMWpdoRH1E8dgG6ahI3af1HFDoqv5Vzzv+7so=;
        b=kbple8qLlKPQPJXA7qlC3yQua1kadnf2lcVFl307yFpcNT5v3vjY0wUdFIEI52u6XI
         jyWQSnPUh9H/sPFLvvZbOdRTjgGtVM4htp4nkAMWgARg1HdVF7vmauWToYDNO6utokKx
         hdcYLuiSiujWJmRjSUeilV1LmQcG47onpNkS9cisvhMWnQVf91WZktx3zmCj4QmTh2sW
         3w3hTwbShSDXZqpIbPUfyUyh1Fx3wue6mP8Xv7cAmD0Ul8uuiLj9L1NaAV2ORm1tOKEn
         HMXoO5k7vWdcDrAkrCSCc6VB1+TcmYNz7dOJ3OAVrmGF5A9MnEu+Y98DIsTskZWi9XlK
         O8hA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179808; x=1796784608; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sXHjAE9RAj95ndRe2x2wRIyt8Hje/kTGGx/vGkaCuzI=;
        b=in9vOl2CPr2l7n9MThbneXcUHb4ayBfaXXaduMLgLxIpljDfGPoTXWXYqee68zLz3+
         DoBRTWjOkpQzEkAw+8NaUKyN7Fa0lZ6Ccu2GwFydXepLf6F6IxasAKwrPVq8hHYjmnRd
         +2JmpqrvXoVFnZCYuksu6EnG2BQCbsE+LP92udla5ufNtazn+lGhSMtnh+LFI0heMy47
         Wnu8dX5Md/ZKC5x3s/Fl5yKdQX/sWUbje5ijZij0xKqBhXt+c+oGoWTbpKliJ3A3/K73
         2bZzoX7hKMh422J57WVvjCvBfAYBAPzaZkyyLsqWogoNGGQeHFdBneRKbbk7F6a3id1O
         leKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179808; x=1796784608;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sXHjAE9RAj95ndRe2x2wRIyt8Hje/kTGGx/vGkaCuzI=;
        b=muvvUFxLrE6b8OS8fDOHV5GWeRyrZ4VxqOIWOuBYRtG8n3jP2QxRlaYC6x3FqMpRgb
         e0l0O4/v7KcKvA3GUwIt3WjvJ0WUbxsBNW1FYZg/47F+VRgWCPKz8/rlx8lR70kI9SgH
         CcgIsrvv7m5gXGXmkB0r2v2I7+6vo0x5B0FhnPHxzPn3rrpMv23YmHiqNseaQ74jcYFY
         CYFJzRHu0UiDIV1GA/uSBlwx0iFWjwcFsx2Q3xLusGnAPwEixEHfxEE/KepoZTe0Yo8k
         ACMHVtxAgGzyh86dzXwrIIZHXwokYGcjOT1LmbM/ddYnOG/3C+3PQgfVyy5AHZDBALA4
         ulRg==
X-Forwarded-Encrypted: i=1; AL+hErHFAZpzL/5joONC9VxyVcUqcrdYMRpK4qELOUt6FDnyWATjXB66l46g7FpjtKp0PENEaG3qyTUZAg==@kvack.org
X-Gm-Message-State: APuU4Z9xl79KLxe8eq3j1fN7V5kwd/6LJ2Dl5dHQ/+cBA8cRc1FlpzWT
	ZO55LLon6yJRK1IeOf5FFfT646bUenqW0Hy7fJooufJsxuecjw3t94qrsSug+SqyJ6rFDYRh/Ki
	vP6oH17jTzMPD0L0mS9PzI1rpPANaq5lvcFCKoInR
X-Gm-Gg: AZFdTZfmux5yEKao54vSt63Tvubeu65QzOb0QWUORHJ4Amc1tIZ4ADogJToty/12rly
	uVEjvjmrDH8CqGsGZSEZm47zQkvTZz2kt2XyLoIEbfJN87c+nisBw+kr3VEFhkjZKnusGjMWNZY
	10f/zWAW5QDA4gDe1WudAeJr/hUXDd3GtnLGCE0HdEZ7uLWiWXuAvpBsJn+k1+i4YH9pm2hjBw1
	r3zZmgQ/ew8fKkpbiIhXqp6tj8o3ah8CLuOnbpcPdyEPimTh6Ls6Ib70vgCnh54lcBDD7hSo8aX
	WnLmUZJwy9b2z54OVMMDQ+wZaZaMeTxO9E22mkqCKy+VPxNiQkS2mbekTmAirPZUqI0xcJwSYSa
	qSJBNhucaETMPna/UbYJWlkWVKeD1YfhkAy8sBMLOm6jasnPRnSlKr8COTA8SZX7gxiq84DM=
X-Received: by 2002:a05:622a:8883:b0:52f:8389:29e0 with SMTP id
 d75a77b69052e-55e164ddbc2mr7354341cf.0.1796179807901; Tue, 01 Dec 2026
 18:50:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
 <20261201131135.2914944-2-hanchuanhua@xiaomi.com> <aw7IZ8i6pz9yHEYH@gremlin> <CAD0eUrbpyNFB7nRRb5g-SothGPj41CScx+FL+_W29N++OSbOcw@mail.gmail.com>
In-Reply-To: <CAD0eUrbpyNFB7nRRb5g-SothGPj41CScx+FL+_W29N++OSbOcw@mail.gmail.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 1 Dec 2026 18:49:55 -0800
X-Gm-Features: Aa3M54rtggn3xhODEoqvseWM0UEyGrCFP2ym2L3ZLF3dvc6XI6Zu-kobQnjUkQk
Message-ID: <CAJuCfpFP_Zno2pN9GkUGJFKpjbe1=YRF8Qk5tWLck3uadgKFWA@mail.gmail.com>
Subject: Re: [RFC PATCH 1/5] mm/mmap_lock: add vma_start_read_rcu() helper
To: chuanhua han <hanchuanhua802@gmail.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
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
X-Rspamd-Queue-Id: 64F1640002
X-Stat-Signature: i4qt6y347nx1hj33sgc6rwbgyqt1wx6c
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796179809-5673
X-HE-Meta: U2FsdGVkX19k7QiqnZzWrHJrwvCg5PC59cXhY8yvjkDI3k+OFObDKladmzh2o1hOszLhTSk/tUhguuRjwDXUX5OnwAUKI+XeysKJoGr988ArWgNLEcHmhiszklvKnJelWeQ9W98+sullATeT9sFqSWUoOa2gRol/mfQWbjsEd7S/bBV2eC400283oVPQC4XkvaFlTBgTz4zGyxf4Ka+eEx5PpEZ02DdCSNLg1iGZCEQUZDN07oEmBUPQwZncFSFf9wQGcYx9PS2Pzb+npogQDa0LDr47X0KTSqzHQwQBfylm+ClRq+oosLwC3PcGv2oZBs+uwvdu4GejAKx9pXuMcjymmSv8Zgyr1ZzAPtENyMmUQLGRpsyz/tBqEFFhzJ31PdQiRx50Us9RRg+HRSuHijQcAUKUlVsw880/A55Cgr+NryG7ZiuUeYeCWclyCSN+UvOoiku0fxmpvjs67UifCaTDf6bNqx380nsTfLkACdsbOmxMFlbl9SjmXpOBVdDfeKaAdUm5JPV3TD89WtT8QH4HgxFETcEko6hSslB0vEiq6+mE2P6TMa8DblMn/lGQd03ZDzavmwYcoWJl2AvVZOgOTlRYLtg3LeCBejY2WiQPxEb0S9RT6e0Mmjo04HykIvnT29wAC8M5w3Z0ZpyrfX4zYRJphV+mYWnpP9AJY7hrIJpPSoa9Jhcqz5haHBDUPuE/HXqeS3em7VAJPB/INOMcAkdHH2P3ox2G63YNormMY0ShO15E1ClVMj9F+a4BoXelGSJyVT/eIANiM+SbwGslmWD+ZciMPqtAgVpEghqwBCklepj0b1c2FPFlkILwfa4CPE73dizzyolDXdDHl4NoGKmj5VfkTdJP5w0pTnm3Itp+OH3ScZ4KpgFOhHlyU8HZTaApFXWg71MsYAw/Jw1eSXCrEEHBrb3lzj+czlmlntU8QBNrdehuaEfIRv+P72KrBajny+ErkheYLlY
 OtOXAuAe
 wQLUuiNJpLC2gmpfaT/jEOfBLkdRzlMUnFRg5UC3O8jAAKRY/IjKWlJWUQBmh231wuLH6j0tQJDLc8oPaKZtK8MLtRQrQRqheyrVT4eJoT0DCq6gZKNwsJDwQQ5G456RgW27YAOyuhhaATJikuJUVd6c9OpwUxd/6SU3izBEZkMb/AiTlKhcqV84hYJxgB7wmwIwfOQXrV/Il/sDS1RReQHAVtLonWsWmp0EsgmJMGkC9KZ7j6X9t1kqWOsO84T1FmPe9miVwF1kXiFFQEdsWYOzcjnKDJQDSRXu9cmGSGaKiaPKqtzQCe7yxAjgcMjajAf+HzgwM3NiNP7Dt59+OzsPeRnbdZQqvPJxJgji5QwjWVWZVg0Q53Ru8k//v0FTzZ3SVqdUAb/umD41DRWwEBR3WZRrYM7aUStkmKAO9y4TsBra5uZ4IMA3oOUMTtjbASuMXgK2kxR/9GwA0R3s7N4/Ntd8rYMWxdec0hQ+B1GaMiBeCd5aZSZaUUFsjrunvPTJoJMaxaTpxk0wkKDXVzTszgqOU9gQIb1xP7NeKMwZzaJ6odlMwxZ99FoJuja9bIYjdIHZDvjdFrj4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 5:24=E2=80=AFPM chuanhua han <hanchuanhua802@gmail.c=
om> wrote:
>
>
>
> Lorenzo Stoakes (ARM) <ljs@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=881=
=E6=97=A5=E5=91=A8=E4=BA=8C 21:24=E5=86=99=E9=81=93=EF=BC=9A
>>
>> NAK. You're not doing this. Any of it, sorry.
>
>
> Understood, and thanks for taking the time to reply.
>
>>
>> On Tue, Dec 01, 2026 at 09:11:31PM +0800, Chuanhua Han wrote:
>> > A later patch makes the MGLRU aging walk lock VMAs one at a time inste=
ad
>> > of holding mmap_lock for the whole mm. The walk only tries to read-loc=
k
>> > each VMA it finds under RCU, and skips the VMA if its lock is held for
>> > write, rather than waiting for the writer. It does so in two places:
>>
>> No.
>>
>> >
>> >  - While iterating the VMA tree under RCU.
>> >
>> >  - While holding a PTE lock, inside the RCU read side critical section
>> >    of pte_offset_map(), to hand the VMA lock off to the next VMA in
>> >    the same PTE table without dropping the PTE lock. Waiting there
>> >    could deadlock: a writer such as mprotect() takes the PTE lock
>> >    after the VMA write lock.
>> >
>>
>> No.
>>
>> > vma_start_read() does not fit the second place, and is awkward in the
>> > first. When it fails, it leaves the RCU read side critical section,
>> > which the PTE table mapped by pte_offset_map() depends on, and the
>> > iteration has to look the next VMA up again. If the VMA has been
>> > recycled for another mm, it also mmdrop()s that mm, and __mmdrop() is
>> > heavy enough that vma_start_read() already defers it until after RCU;
>> > it should not run under a PTE lock either. lock_vma_under_rcu() and
>> > lock_next_vma() build on vma_start_read() and, on failure, retry or
>> > fall back to mmap_lock. The walk cannot open code the locking, which
>> > relies on helpers private to mm/mmap_lock.c.
>>
>> NO.
>>
>> >
>> > Move the body of vma_start_read() into __vma_start_read(), which stays
>> > in the RCU read side critical section and returns the other mm through
>> > @drop_mm instead of dropping it, and rebuild vma_start_read() on top
>> > of it with the same behavior.
>>
>> No.
>>
>> >
>> > Add vma_start_read_rcu() on top of __vma_start_read(). It returns NULL
>> > both when the VMA cannot be locked and when it is detached, since the
>> > walk skips it either way. The caller mmdrop()s the mm returned in
>> > @drop_mm after dropping its spinlocks and leaving RCU, and, as with
>> > any VMA found under RCU, checks that the locked VMA still covers the
>> > range it expects.
>>
>> No.
>>
>> >
>> > No functional change.
>>
>> Not true, you're creating a brand new API and expecting VMA maintainers =
to
>> maintain it indefinitely.
>
>
> Yes, it does add a new API.
>
>>
>> Also to give you free review time.
>>
>> >
>> > Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
>>
>> No thanks.
>>
>> As VMA co-maintainer let me just make this simple - I am not interested =
in
>> changes like this from unknown people, at all. Sorry.
>>
>> LLMs have changed the landscape. Do smaller changes first. I have no
>> confidence you understand any of it.
>
>
> I did use an AI assistant for this series and should have said so, sorry.=
 I'll start with smaller MGLRU patches.
>
> The mmap_lock waits behind the MGLRU walk do cause frame drops on our
> phones, so I'd still like to fix that at some point. If the MGLRU
> maintainers have a preferred direction, I'm happy to hear it.

I looked ahead at what you are doing later in the patchset and yeah,
that's definitely not something I'm comfortable with. Lockless VMA
walks are quite complex, just look at the lock_next_vma()
implementation. Speaking of which, from a quick look at your
walk_trylock_next_vma(), I think it might have been much easier to add
an option for lock_next_vma() to not fall back to mmap_lock, which I
think would have been enough to fit your usecase. I didn't spend much
time exploring that direction but it might be a much simpler change.

Also a side-note about drop_mm part in this patch. In [1] Lorenzo
recently changed vma_start_read() to use mmdrop_async(), so that
"mmdrop() is a heavy operation" thing does not apply anymore.

[1] https://lore.kernel.org/all/20261124-vma-read-lock-mmdrop-async-v1-1-25=
7f99f551de@kernel.org/

>
> Thanks,
> Chuanhua

