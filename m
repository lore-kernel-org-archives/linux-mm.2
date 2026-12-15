Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 12909606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 01:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dac0749r
Received: by kanga.kvack.org (Postfix)
	id BD9906B05B7; Mon, 14 Dec 2026 20:25:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B8A376B05B9; Mon, 14 Dec 2026 20:25:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A52A96B05BA; Mon, 14 Dec 2026 20:25:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 711686B05B7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:25:08 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id F3B311C3DE1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:25:07 +0000 (UTC)
X-FDA: 85544473854.18.98DDC51
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	by imf16.hostedemail.com (Postfix) with ESMTP id EBDC318000F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:25:05 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dac0749r;
	spf=pass (imf16.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.208.175 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797297906;
	b=nKcL7heHCTR2XqDKziugwhJPNIqoLy/TiPS31KKgK4t/r6+NKnpf8lnDxJo4jVV9N8uXsf
	DNsHFoFrANHYnbwf4nZefaCd96hra1BTO+vVSdUtxRecnWGbfNUl1XVfUgO8uJKIEpuELQ
	F43CNtPQzjucAnM8HqkUMhbxWFmCTh8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797297906;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YcKuEZqOEPegD/ByyScpdp8IaB3NejWAgbR1lTMAe6Y=;
	b=Xyaon44HD/Uv46fqrWJHZRp34CaH8ckjn6SY/JSLGVdvW10xJdHyigP+ruXFHDidhM7Fer
	nfRtCBzIYu4milcct/0P/3z7Woj1uaNyVQn/Ih8BG655bwKoT/lQmgySTpgcMvtXnokg2c
	5cNWZL1HKVMpPJZ3GqiL3zuXIwscX1U=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dac0749r;
	spf=pass (imf16.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.208.175 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b033c5a4bbso326791fa.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:25:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797297904; cv=none;
        d=google.com; s=arc-20260327;
        b=dG/Uz7zl1yGhrcVlHXycJXbyX+8mKisSVu55U49Z769/TPleFpYaJu26LL9ps4K5Rj
         BVwe4XLxa+E+l5UdrwvFbi3BU51myGq3VXQIhQVjfC8KX418H3WTNI0uod0R/5c2CCAV
         P5Rsq/CXJ/1pdRQ57uuLlkYXRvF3MTAPhkbQQYtrC9aeLw3aT8NYJR4+Tf14bVwb0Rpg
         UHjtYZz9marT70wVEUB7J7BtKciNZJFDbnCqQ2D0SF2JTmfItCf02dMSUgKfAYV9Mwuj
         ULJYE4kQ2NF8/0c+gdr/sF3KMYjWLXdLVR5qJE21mTUlDCzm0Ra3I5kfVMGO5VP6mRLx
         /OTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YcKuEZqOEPegD/ByyScpdp8IaB3NejWAgbR1lTMAe6Y=;
        fh=fuE5yBxWTBY/RatuSVKuZvCuvIowhUAmReIzdGlzbRw=;
        b=RzKqXYexbnNkHdBcbWDyQ4RjjgFrcF+PMA2Atv8CnU6RdahRTo4HpicwkR7q+Gf/h4
         VX3CKVHicZWhee+mh34BS16uF/iTpDujartKHXphdUxqB9DZeME+w4CeKMyvu2QxsJjH
         ZmBOAT0mb/WaE9izoiCGmmLYOtstIJ+K4v8caYzZ1hsQE4+3YtHhRr+Ubtt2fSf1fkFH
         uXgavQwNBsLUVdRdf+ABpXd0a0ShbFNUvTxyl+tPW44DT3FyxMTaucnkUQ4fZMMQVHUz
         tnpZL/fppFN4fQRpEnPSpWg1U1fAIIqCt5y6XZr58CffGYr8O3OoHD+aritKRJ5T8y6y
         2SOg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797297904; x=1797902704; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YcKuEZqOEPegD/ByyScpdp8IaB3NejWAgbR1lTMAe6Y=;
        b=dac0749rAW0WL5Tc6YHzOj8LDpM20MISHaf82iQ+kumMycDNYS80HhmYqaOGvldoU8
         jPER8K3TMSonEf4zCflkQUJdFvUTY0UjKSWgxVxmeE9Nu6+XgsyiSvY31IMG6o6XwghG
         VhUho1SK0mMuKfaO+OmR8PcFERt+NtXaM/kU57KXM2VvWl/rTlxylzpHh+iel9S1K7aF
         u75IlnbJT60NuNRA90nErLpu/V9K3rncSgxgR1FF9Qg0FzNi1a9KkZUcogN6+uq29UPd
         lmG/O5wrtv2/xSPxS94BZY8+7v0uouTv5bCcPsC+JXRLwFI7P169FcH0W55seED3Ioto
         ZFrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797297904; x=1797902704;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YcKuEZqOEPegD/ByyScpdp8IaB3NejWAgbR1lTMAe6Y=;
        b=pnLW7IpORF1RZS/H/wcNnvFJ58l84JlMJFDPwe1M+mKgOEtt1KcRHjm9DHgHaAGuYS
         25lCx9ESYywRAV/yu8HdEVVWPromrkxz+IJeDTPFKoSPjhiG3CS1hHE0k4vjnHKn1wVU
         l3SGLnrsWf5DYGQPOzDVR8PQgS1ppyEIek30thUsAyf5D3XRpfvsRApC+FD+PuTMkIHT
         ySaYUWdACv3t4ZpPZMs+u+7G5+c0GQ8nNi3hW9I5YJncAGtthHT+G71EMCPn6fRyhNDa
         FWQwT4+nSxBOggwE8ZD9Yso6B8vggiZhwrJ5PPgIbIvBGZ7TAL0g2zTKpYBl+WmKRwqv
         XQIg==
X-Forwarded-Encrypted: i=1; AL+hErFlynEpIB6L/AKq1e6Avx1N4+E76TS/JJh3iti+z2XeeExzH3RuQDyPWGTMwftPLqZmMmaJuqChhQ==@kvack.org
X-Gm-Message-State: AB4q+uHKT6p3v9XeXiYuQrdg0qK8P3X9TEaHjdsT6ztA+X5Uxz/aEhcz
	K/z4PegNXka+dVdEubhW0Pt/yDn0J0nkJ6Begt73Gp9gdVhIoveZudFqDTetOY3ngw6CPb3olzq
	Tf9rxvVePRxM1cxHIUSxYnS1nJvhJBjM=
X-Gm-Gg: AZFdTZf2BsXVAmMUTntL/+Od6APoO6+EfJ/ZMyHeBopP9gD8QZFdVFJHC0sr26W7N3Y
	1GyyaImsHYy5ZWMFTh7x0IRmHinVNtzXVcm8YxQnHpqO4wkx4obHsnEKJbgpwUuYAbiFB6dzMz6
	MydzYRNQZEzttJZTu0cGhJtQHKDD8hckU9Kt4nMDRcc3BgCYkg1NJYPYvzIfD2JYS7rJMaVYCHp
	EMXBJGJI7gZBiypozLurBNSx9G3K6qNdZvczWpvczsbeNYeAiyciuB00YrUBnDHaMVk5MjwQIBF
	44hM1z4nVVvVlZgUbypohFH8Q97TQ22KNh7xPfiQeNURfBq0axV3/H8z1uVopAG9VFY/X29Vzn+
	D0fcovNy6uChv1pqCHiSj+b5wk0V1tOZm2KmcBIOxayzXbENDbC4OmwIfHl0=
X-Received: by 2002:a05:6512:b8c:b0:5c3:9015:772f with SMTP id
 2adb3069b0e04-5c53efd530amr244653e87.1.1797297903755; Mon, 14 Dec 2026
 17:25:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214022125.150073-1-surenb@google.com> <20261214022125.150073-4-surenb@google.com>
 <ax_k8ttX9QFZuWpX@gremlin> <CAJuCfpECm3Za5_YcONw_5zfQMa8HY6YMoAOftw1Pxcz5dWdAEw@mail.gmail.com>
In-Reply-To: <CAJuCfpECm3Za5_YcONw_5zfQMa8HY6YMoAOftw1Pxcz5dWdAEw@mail.gmail.com>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Tue, 15 Dec 2026 09:24:51 +0800
X-Gm-Features: Aa3M54oIG0OwjOZhqBbGzzw3QiMIWWDT7ky8kgw43RWp7g-BbVYQAYN9SmOze7k
Message-ID: <CAD0eUraxC-naXcJZJ5G9-1MgwtOtqFLsNFt_nRA4mkgHo=vcqg@mail.gmail.com>
Subject: Re: [PATCH 3/4] mm/vma: add trylock_next_vma() for iterating without mmap_lock
To: Suren Baghdasaryan <surenb@google.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, akpm@linux-foundation.org, david@kernel.org, 
	liam@infradead.org, vbabka@kernel.org, shakeel.butt@linux.dev, 
	pfalcato@suse.de, jannh@google.com, rppt@kernel.org, mhocko@suse.com, 
	baohua@kernel.org, wangzicheng@honor.com, ast@kernel.org, song@kernel.org, 
	jolsa@kernel.org, ihor.solodrai@linux.dev, daniel@iogearbox.net, 
	andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, 
	jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: EBDC318000F
X-Stat-Signature: 3dxob3uqfaj3enaywzu3cws7hc445gaf
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797297905-875456
X-HE-Meta: U2FsdGVkX183yhE06b77cmOfkeh824IUqcYkiXR0A9B6sVoDY2IVqzRwDbFGsTMUftxvhACdKkx+UvnOyb9U0DR4xJ3Yb6JZzWkEseuoZo5UuNdsx5NBSjU/D+P7tLWLPuglYa4h4OtJGyjV/frWpMAwJJSux3vGJgVRmgzy8AxkVfPA3RIMLrT7Fgz583W3x4HbTIgIAkhgAI4Dqx2k1hxRkea1cwQH2NTBGqrOuwODDnudtpGZDfnsVj/OJSAkBkVBT0I5G2UyRN29+gyO3SacXUJcoebP9Yig7aZhpkPVXESCqQBagLKSzDXztjKKp1q9h9OMc1wjQOpVMkcfvzf95z+nFOMMhYDGBJjovOJOJ/oyMhKMRRXC4OhdrxT5hZvAFEnwpb5dghBtUQE7eeQG6gSBY1G08UUxqiW5hceFXw2YR0A+by3GCk05jExZoGaRvTncl7I5HYI0v+GxvDhG3ZhikQgGGjqTgM45a0ErcLAFxCNfltsawAYXFANv5Dsacj1saSeq6acAouMdaZI51V8NUNdyklc5Qy0nf+rYga0EcAo++qdYcX+9FZg7MuCx5JOziREsTDxh7yS+14UpD57fCNC0UXwVUYR0r8yQfnxY8AtVXwrc4J6CnPYnZgwOOODRPUULZQvv1rfr3MV6Sz5JztP3gwkzaAQ908SW8Uz8ANgs5aTgzyiwajqgjjMrZvpyQ258jElNwE/dNLPDNFp4JQ+omNmQndO/4BvhGLE11ZEOymfY17mT3sROKQr1HKlRp87VcK5f/LAC5F2PucMHFDkFv0Hc+w+k3IwbeK/SIaBtxzCzCyGcIgQeU7K+NVAoHxWnqgU/1DB4LKbBMMathGIdzgO4DZ5f+snRHMr6ac9EgXMs1wnQSN2bNXhaSWzE5ww39VBoST+2IdOki7B0+Z5j3pP5b1T1nWxY/zCbvX00wiBpuSIleYy930gky8cDR9Q6GpGx8H6
 aaoxaZ49
 E4fJMmEbCQOWRKu1x4sZ+zAcPDcjmeaFLwJxOMRERxEE5hImCl9hKZc4CnoTGxObDpYVqiPYt2u2zFYRy/ux6/rN11Msi71h7mG2H3bln7GVkbLiODOwBR4zqWxVxhJNxo3ZoxKZ08gKStT4tzImxZnpb2gdqeB2y2CfYuA74UePd9Sh7i3jAAxt69d8iaW9RV4VwNwELQim1+kykenwLMHyeQkJ+B/lVxUlu28x9YqAn0JCMFiL301ItR7NwUm+flr4UNiQ7rWHIueuVywb53zDVuvklTVp0fWUmYcZ5CkO3LlTORE4vnoy26k0ffCWQc+e3zE/8SCYhv21Dec7jAINpuB2xfFMd2qpwal1CQCVgqr9NHRFeuYNbh5HE1260MIFdsHbA8OkgJqWRQBO/7eesM0YIP9AntXEeo0m76Bhw5KPSTeiFLTqr8t8W82f8cnOeGTsgUE/Lp4j2jH6wPYetKjmjCtbJyotvWJdIBCkekura+DAPY/twwhKs7WGWtnmIpdAt75zw5lMip9EwR5wPfvsSfo9q/tTGULNPxBeHFgdqGqJg+FaAozL+/1HjW8DIrwc8x7nF3uc5TaSkhxgISokcQhxL1hyKcf4afbV7Pwu/JiEX+7/Fs6JReXNvnM4tQqJDwg69i4u4zu36tbGzJRe/Ohd26oybO1DQNBc3tHk1Twoag0TZiD2pe/oRTbyMm4W/U3DpY3tF67RMjKsYJpqiEsqDO49+LxJVoTekcKfWjP8apxuGG9eELSi4MP/pNw1hrKKKEL0NZcd1Mqj3MbHH1m4jGtWKRBypT/eagLfuKZucc05aGsPpAb4EY7dR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 12:38=E2=80=AFAM Suren Baghdasaryan <surenb@google.=
com> wrote:
>
> On Mon, Dec 14, 2026 at 4:55=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel=
.org> wrote:
> >
> > On Sun, Dec 13, 2026 at 06:21:24PM -0800, Suren Baghdasaryan wrote:
> > > The BPF task_vma iterator cannot use lock_next_vma() because it can
> > > be called from contexts which must not sleep and which might have
> > > interrupted a holder of the mmap lock, so it cannot fall back to that
> > > lock.
> > >
> > > bpf_iter_task_vma_find_next() therefore reimplements the lookup witho=
ut
> > > the fallback, by walking the VMA tree under RCU, remembering the boun=
ds of
> > > the VMA it found and then looking it up again by address with
> > > lock_vma_under_rcu(). It reads vm_start and vm_end of a VMA it does n=
ot
> > > hold a lock on, has to step by PAGE_SIZE when those turn out to be st=
ale,
> > > and has none of the checks lock_next_vma() performs to avoid missing
> > > VMAs when the address space is modified concurrently.
> > >
> > > Provide trylock_next_vma(), which is lock_next_vma() without
> > > the fallback. It never drops the RCU read lock. Where lock_next_vma()
> > > would take the mmap lock it returns an error instead:
> > > - -EBUSY or -EOVERFLOW if the next VMA could not be locked, with the
> > >   iterator left at that VMA so that the caller can skip it using the
> > >   new vma_rcu_iter_last_end();
> > > - -EAGAIN if the VMA tree changed during the lookup and it should be
> > >   repeated.
> > >
> > > lock_next_vma() is now a wrapper around it which adds the mmap lock
> > > fallback. In lock_next_vma() the vma_end_read() (vma_refcount_put())
> > > is now called before the RCU read lock is dropped when falling back,
> > > rather than after. This is safe, vma_start_read() does the same
> > > (calls vma_refcount_put()) on its own error paths.
> > >
> > > Convert the BPF task_vma iterator. It keeps its policy of skipping VM=
As
> > > it cannot lock, but now takes the end of the skipped VMA from the VMA
> > > tree instead of from the unlocked VMA, and retries the lookup instead=
 of
> > > returning a VMA when one might have been missed.

With Lorenzo's comments addressed, this looks good to me, and the
iterator is faster too. I timed the lookup and locking in
bpf_iter_task_vma_find_next() before and after this patch, with a
debugfs benchmark that runs copies of both versions back to back in
one kernel, over a task with one-page VMAs (the worst case). On an
Intel Core i7-14700 (turbo on, pinned to a P-core), the median of 24
runs over 8 boots, [min-max]:

  VMAs   before               after                change
  50023  3736 us [3719-3788]  2176 us [2157-2210]  -42%
   5023   344 us [342-346]     199 us [197-200]    -42%
    523    31 us [30-31]        17 us [17-18]      -45%

With turbo off, it is -41% to -44%. This is on mm-unstable
13d1ec07c560 rather than your base; the code being measured
(kernel/bpf/task_iter.c and the lookup in mm/mmap_lock.c) is the
same in both. The BPF task_vma selftests pass.

Reviewed-by: Chuanhua Han <hanchuanhua@xiaomi.com>
Tested-by: Chuanhua Han <hanchuanhua@xiaomi.com>

> > >
> > > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> > > ---
> > >  include/linux/mmap_lock.h | 12 ++++++++
> > >  kernel/bpf/task_iter.c    | 55 ++++++++++++++-------------------
> > >  mm/mmap_lock.c            | 65 +++++++++++++++++++++++++++++++------=
--
> > >  3 files changed, 87 insertions(+), 45 deletions(-)
> > >
> > > diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
> > > index e42f391a8ab7..cd5cf930c457 100644
> > > --- a/include/linux/mmap_lock.h
> > > +++ b/include/linux/mmap_lock.h
> > > @@ -549,6 +549,18 @@ static inline void vma_rcu_iter_init(struct vma_=
rcu_iter *rvmi,
> > >   */
> > >  struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
> > >                                    unsigned long from_addr);
> > > +struct vm_area_struct *trylock_next_vma(struct vma_rcu_iter *rvmi,
> > > +                                     unsigned long from_addr);
> > > +
> > > +/*
> > > + * The end of the range occupied by the VMA the iterator looked at l=
ast. Meant
> > > + * for skipping a VMA which trylock_next_vma() could not lock.
> > > + */
> >
> > Should be a kdoc if we're exposing this as part of the API.
>
> Ack.
>
> >
> > > +static inline unsigned long
> > > +vma_rcu_iter_last_end(const struct vma_rcu_iter *rvmi)
> > > +{
> > > +     return rvmi->vmi->mas.last + 1;
> > > +}
> > >
> > >  static inline void vma_assert_can_modify(struct vm_area_struct *vma)
> > >  {
> > > diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
> > > index 2ee7b3b3c10b..202c715b7a2a 100644
> > > --- a/kernel/bpf/task_iter.c
> > > +++ b/kernel/bpf/task_iter.c
> > > @@ -944,48 +944,39 @@ __bpf_kfunc int bpf_iter_task_vma_new(struct bp=
f_iter_task_vma *it,
> > >  /*
> > >   * Find and lock the next VMA at or after data->next_addr.
> > >   *
> > > - * lock_vma_under_rcu() is a point lookup (mas_walk): it finds the V=
MA
> > > - * containing a given address but cannot iterate. An RCU-protected
> > > - * maple tree walk with vma_next() (mas_find) is needed first to loc=
ate
> > > - * the next VMA's vm_start across any gap.
> > > + * This can be called from contexts which cannot sleep and which mig=
ht have
> > > + * interrupted a holder of the mmap lock, so lock_next_vma() with it=
s
> > > + * mmap lock fallback is not an option. Use trylock_next_vma() and d=
eal
> > > + * with its failures here instead:
> >
> > I think we don't need to talk about what function was considered and re=
jected,
> > that made more sense when BPF rolled its own, but now they'll be using =
an API we
> > provide I don't think it's really necessary.
>
> Ack.
>
> >
> > >   *
> > > - * Between the RCU walk and the lock, the VMA may be removed, shrunk=
,
> > > - * or write-locked. On failure, advance past it using vm_end from th=
e
> > > - * RCU walk. SLAB_TYPESAFE_BY_RCU can make vm_end stale, so fall bac=
k
> > > - * to PAGE_SIZE advancement to guarantee forward progress.
> > > + * - If the address space changed under the lookup (-EAGAIN), look a=
gain. This
> > > + *   only repeats for as long as VMAs in the range keep changing.
> > > + *
> > > + * - If the VMA cannot be locked because it is write-locked or has t=
oo many
> > > + *   readers, we cannot wait for it, so skip it. The end of the VMA =
is taken
> > > + *   from the VMA tree rather than from the VMA itself, which is not=
 stable
> > > + *   without the lock, and is always above next_addr, so this is gua=
ranteed to
> > > + *   make forward progress.
> >
> > Good to make that explicit!
> >
> > >   */
> > >  static struct vm_area_struct *
> > >  bpf_iter_task_vma_find_next(struct bpf_iter_task_vma_kern_data *data=
)
> > >  {
> > >       struct vm_area_struct *vma;
> > > +     struct vma_rcu_iter rvmi;
> > >       struct vma_iterator vmi;
> > > -     unsigned long start, end;
> > >
> > > -retry:
> > > +repeat:
> >
> > Nit, but this feels like an unnecessary rename?
>
> Oh, missed this after refactoring the code several times. Will remove.
>
> >
> > >       rcu_read_lock();
> > > -     vma_iter_init(&vmi, data->mm, data->next_addr);
> > > -     vma =3D vma_next(&vmi);
> > > -     if (!vma) {
> > > -             rcu_read_unlock();
> > > -             return NULL;
> > > -     }
> > > -     start =3D vma->vm_start;
> > > -     end =3D vma->vm_end;
> > > +     vma_rcu_iter_init(&rvmi, data->mm, &vmi, data->next_addr);
> > > +     vma =3D trylock_next_vma(&rvmi, data->next_addr);
> > >       rcu_read_unlock();
> > >
> > > -     vma =3D lock_vma_under_rcu(data->mm, start);
> > > -     if (!vma) {
> > > -             if (end <=3D data->next_addr)
> > > -                     data->next_addr +=3D PAGE_SIZE;
> > > -             else
> > > -                     data->next_addr =3D end;
> > > -             goto retry;
> > > -     }
> > > +     if (IS_ERR(vma)) {
> > > +             /* Skip the VMA if it can't be locked. */
> > > +             if (PTR_ERR(vma) !=3D -EAGAIN)
> > > +                     data->next_addr =3D vma_rcu_iter_last_end(&rvmi=
);
> > >
> > > -     if (unlikely(vma->vm_end <=3D data->next_addr)) {
> > > -             data->next_addr +=3D PAGE_SIZE;
> > > -             vma_end_read(vma);
> > > -             goto retry;
> > > +             goto repeat;
> > >       }
> > >
> > >       return vma;
> > > @@ -1020,8 +1011,8 @@ __bpf_kfunc struct vm_area_struct *bpf_iter_tas=
k_vma_next(struct bpf_iter_task_v
> > >       /*
> > >        * The verifier only trusts vm_mm and vm_file (see
> > >        * BTF_TYPE_SAFE_TRUSTED_OR_NULL in verifier.c). Take a referen=
ce
> > > -      * on vm_file; vm_mm is already correct because lock_vma_under_=
rcu()
> > > -      * verifies vma->vm_mm =3D=3D mm. All other pointers are untrus=
ted by
> > > +      * on vm_file; vm_mm is already correct because taking the VMA =
read
> > > +      * lock verifies vma->vm_mm =3D=3D mm. All other pointers are u=
ntrusted by
> > >        * the verifier and left as-is.
> > >        */
> > >       if (snap->vm_file)
> > > diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> > > index 83dda71b59c4..259fa11d96b0 100644
> > > --- a/mm/mmap_lock.c
> > > +++ b/mm/mmap_lock.c
> > > @@ -456,8 +456,34 @@ static bool vma_rcu_iter_may_have_skipped(const =
struct vma_rcu_iter *rvmi,
> > >              !vma_range_is_empty(rvmi->mm, from, to);
> > >  }
> > >
> > > -struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
> > > -                                  unsigned long from_addr)
> > > +/**
> > > + * trylock_next_vma() - Read-lock the next VMA without falling back =
to
> > > + * the mmap lock.
> > > + * @rvmi: the RCU VMA iterator, see vma_rcu_iter_init()
> > > + * @from_addr: the address to continue from, normally the end of the=
 previously
> > > + *             returned VMA
> > > + *
> > > + * Finds the first VMA which ends above @from_addr and read-locks it=
, confirming
> > > + * that no VMA between @from_addr and the returned one could have be=
en missed
> > > + * due to concurrent modification of the address space.
> > > + *
> > > + * Never sleeps and never takes the mmap lock, so it is usable where
> > > + * lock_next_vma() is not. In exchange the caller has to deal with t=
he
> > > + * cases which that function resolves by taking the mmap lock.
> > > + *
> > > + * Context: The RCU read lock must be held.
> > > + *
> > > + * Return: The read-locked VMA, NULL if there are no more VMAs, or
> > > + *
> >
> > Unnecessary blank line? :)
>
> Ack.
>
> >
> > > + * ERR_PTR(-EBUSY) if the next VMA is write-locked, or ERR_PTR(-EOVE=
RFLOW) if it
> > > + * has too many readers. The iterator is left at that VMA, so the ca=
ller may
> > > + * skip it by continuing from vma_rcu_iter_last_end().
> > > + *
> > > + * ERR_PTR(-EAGAIN) if the address space changed during the lookup i=
n a way
> > > + * which could have made it miss a VMA. The caller should repeat the=
 call.
> > > + */
> >
> > Yeah, again I really don't love ERR_PTR(), it's just begging for people=
 to screw
> > it up.
> >
> > I know lock_next_vma() already does this, and actually I'd love to see =
an
> > additional patch in the series address this for that too, but can we ju=
st have
> > this return an error code, and provide an output parameter?
> >
> > Like:
> >
> >         int lock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from=
_addr,
> >                         struct vm_area_struct **vma);
> >
> >         int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long f=
rom_addr,
> >                         struct vm_area_struct **vma);
>
> Sure, will change.
>
> >
> > > +struct vm_area_struct *trylock_next_vma(struct vma_rcu_iter *rvmi,
> > > +                                     unsigned long from_addr)
> > >  {
> > >       struct mm_struct *mm =3D rvmi->mm;
> > >       struct vma_iterator *vmi =3D rvmi->vmi;
> > > @@ -472,11 +498,11 @@ struct vm_area_struct *lock_next_vma(struct vma=
_rcu_iter *rvmi,
> > >       }
> > >       vma =3D vma_next(vmi);
> > >       if (!vma) {
> > > -             /* No reason to fallback if nothing left in range. */
> > > +             /* We are done if there is nothing left in the range. *=
/
> > >               if (!vma_rcu_iter_may_have_skipped(rvmi, from_addr, ULO=
NG_MAX))
> > >                       return NULL;
> > >
> > > -             goto fallback;
> > > +             return ERR_PTR(-EAGAIN);
> > >       }
> > >
> > >       vma =3D vma_start_read(mm, vma);
> > > @@ -492,12 +518,14 @@ struct vm_area_struct *lock_next_vma(struct vma=
_rcu_iter *rvmi,
> > >                       goto retry;
> > >               }
> > >
> > > -             goto fallback;
> > > +             return vma;
> > >       }
> > >
> > >       /* Verify the vma is not behind the last search position. */
> > > -     if (unlikely(from_addr >=3D vma->vm_end))
> > > -             goto fallback;
> > > +     if (unlikely(from_addr >=3D vma->vm_end)) {
> > > +             vma_end_read(vma);
> > > +             return ERR_PTR(-EAGAIN);
> > > +     }
> > >
> > >       /*
> > >        * vma can be ahead of the last search position but we need to =
verify
> > > @@ -506,16 +534,27 @@ struct vm_area_struct *lock_next_vma(struct vma=
_rcu_iter *rvmi,
> > >        * not be there.
> > >        */
> > >       if (from_addr < vma->vm_start &&
> > > -         vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_star=
t - 1))
> > > -             goto fallback;
> > > +         vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_star=
t - 1)) {
> > > +             vma_end_read(vma);
> > > +             return ERR_PTR(-EAGAIN);
> > > +     }
> > >
> > >       return vma;
> > > +}
> > > +
> > > +struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
> > > +                                  unsigned long from_addr)
> > > +{
> > > +     struct vma_iterator *vmi =3D rvmi->vmi;
> > > +     struct vm_area_struct *vma;
> > >
> > > -fallback:
> > > +     vma =3D trylock_next_vma(rvmi, from_addr);
> > > +     if (!IS_ERR(vma))
> > > +             return vma;
> > > +
> > > +     /* Wait for the writers to finish by taking the mmap lock. */
> > >       rcu_read_unlock();
> > > -     if (!IS_ERR_OR_NULL(vma))
> > > -             vma_end_read(vma);
> > > -     vma =3D lock_next_vma_under_mmap_lock(mm, vmi, from_addr);
> > > +     vma =3D lock_next_vma_under_mmap_lock(rvmi->mm, vmi, from_addr)=
;
> > >       rcu_read_lock();
> > >       /* Reinitialize the iterator after re-entering rcu read section=
 */
> > >       vma_iter_set(vmi, IS_ERR_OR_NULL(vma) ? from_addr : vma->vm_end=
);
> > > --
> > > 2.56.1.987.g2ec0ab4260-goog
> > >
> >
> > --
> > Cheers, Lorenzo



--
Thanks,
Chuanhua

