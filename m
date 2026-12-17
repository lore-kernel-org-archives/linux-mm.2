Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6659D606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 16:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNEwPhEC
Received: by kanga.kvack.org (Postfix)
	id EB6BB6B05B3; Thu, 17 Dec 2026 11:18:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E862F6B05B4; Thu, 17 Dec 2026 11:18:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DC2D46B05B5; Thu, 17 Dec 2026 11:18:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B1A426B05B3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:18:39 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3DFF6120345
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:18:39 +0000 (UTC)
X-FDA: 85553983158.15.74F650F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 7C763180018
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:18:37 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LNEwPhEC;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797524317;
	b=LYMXfAmQlGVpTI37qRwLLdalZzuLqhggm4pJpihAuL6Nurl+bcwCg/R4tMtCv8t1C51eog
	yi0r/K1UMQMIbJ3wQO92r5MT0g5X+eIqIUL1i1rmEgVgB4tsI5G9kNe5OzwgMfkzSe+bXj
	P9jT+DqNmHZisOUMm29rcPsu1S44Kb4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797524317;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Wwq5QqBaAv3sMq0z0bsuJHVsoC+7Cu9vTtDOO1WIQAw=;
	b=mlRHhuXvHmBu3G9jS5UECedWEWG7hZ7+W43UhZ/GhvdvIRL0pFBFqX9AaMv76zHCvaSm1f
	rIgFbPvCvwcOXKaKHO1/xgB8K51JiPV5SeXMhJy7kgfWV//GOjxPoL+AeZKTgEz8XB6ysn
	z5ehevOKC/KTupzyaPFxgPe6tjFr76g=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LNEwPhEC;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7086C44464;
	Thu, 17 Dec 2026 16:18:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD1A51F000D9;
	Thu, 17 Dec 2026 16:18:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524316;
	bh=Wwq5QqBaAv3sMq0z0bsuJHVsoC+7Cu9vTtDOO1WIQAw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LNEwPhEChpgZVjcOX6eL43scXzJrjjA9e9vp4pdr1uOY7lScw9FqioHRQFMo82j/v
	 A7veqVaLrBq6x3byjYeHsRn+3c9eHhjoaXVooKcJiQAAmAG6quHYyejxjxn3ym0om3
	 qaR1xk7mG0CQ8WRkLXkpzaUHIJqyiTAAeEipJlYwI0Wqvq9xHMxXJaopZLzCfu88Jn
	 g+r5vEs0bYElrM32SoWWc7hCCNeY0/5MdgH21kRuYc8txw/9E5HrxbP8OW1zhbRSgG
	 N92C4BKVZ8JLpYm8cGfxEF7b433GcgIosatOn9qSgK9CD0vhWpkg4xyaytFH/yNjaV
	 +ojdXYO/hUouQ==
Message-ID: <sashiko-outbox-275634@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] mm/vma: add trylock_next_vma() for iterating
 without mmap_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Suren Baghdasaryan" <surenb@google.com>, akpm@linux-foundation.org
Cc: david@kernel.org, ljs@kernel.org, liam@infradead.org, vbabka@kernel.org, shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, rppt@kernel.org, mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org, wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org, ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, linux-mm@kvack.org, bpf@vger.kernel.org, "Chuanhua
 Han" <hanchuanhua@xiaomi.com>
In-Reply-To: <20261217155756.3506853-5-surenb@google.com>
References: <20261217155756.3506853-1-surenb@google.com>
 <20261217155756.3506853-5-surenb@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 16:18:34 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 7C763180018
X-Rspamd-Server: rspam03
X-Stat-Signature: rg3coipnqefth6zx9pk76bmymonhujy8
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797524317-48044
X-HE-Meta: U2FsdGVkX19uxGjsO6Yzqjf+z1CA28chXOWIez4pWU4bjXca3HLOXxITS988uSFacfzMAJnrO9MH1z7XzIDnH+8ktb4fNHz7EmKa26tJdAUyc1TJL4GZupYnuxFJd30GCOc8LtQc1VYjDllwkM8+R4Isvs4MGrlUaJfNlMa8FEQ90bmo6h5BBFvfSylYHEcik8g9YxG0XGjUtTyquir17eo4NJvoc9rKgevryIRLsTahf/d2xUBl0iRTr4tSVFzHSUhSG8mkWPkKUwkCwFdCYm647oEWMcBXs8b/Yg6aX53phiS17WhleYksX4UJ1EQJgEtWfh1/hAK11lq9yd7Z9ecpjvhbEzTc0OEHZqZTFfaKxRFUK9/lKcUaucDqw6YLQ1rfUCSiHCG1I7dK/PjFln+EVDVSmlVNQQrSNL0dyE+prqx4uQcKYZ+j37UlqhAjG9VqbpxZ5HOv2nHgomilM+Q3Aobz6QJPPYfmUXpER84hAj97SnLzroPQbqvyb/P1R3Zm7kuPVXsxhCu36xojVoxi+QlTdfrToNkaC4+b6Iqd5ab4t/Y2wbScTHfClcBCBjxolhHlYSRS+SGlATuMPUL45ChPMukEk9aHmf0OalDe69JGUM0YNjh6w3h9TFJzS/QSHEjD2ySJ5a2EzqGDfUxiixKDL6uQqWTBeo0Zu7j/UDZz+OA/BIUAdbVrpLIBRUU4fTZRjaoBEz+HlQl4FSGut8pTj2gum275YB+FDGG1TQx4uHT1kQmwv9Z6XHxLZSCH1ypu5QgPFgaihjvN3Sx9ZAfV8HRTZh2XEo6B8Xlr2dQ9Dd/j5m5hF1wq5Uam2VSRX6v9J932B4pNzd7PtwumtObUI1drHdfso3y9acF1UhRZDtpViz7JuFbCGMpjY18p6PbqlhGEL1ImjIh0KtJEjMePGi9vRlTMKOnwS6ePQO1j3uvrHZBzM2sdxX1wd+6WwAApliozpKBiyIB
 ajkAC6al
 uZm5pDuJSQ/y2FchCibcuziHv5Dt/8V9T2UNPn18gZwtRNbSNb6en5SbNxPrYk7cYkV36795hKcrlmiUGbXLvFQ38jm3x4lUeB9UwqKBl4SZ5rHjzjB7RQhn4bvQf6uMTBnQ5OTDEpTOClrg1RbsSLlnMmsFSNZqARMZ6DjSm0DULHk+c8xZJLVeKRnZiUH9yD09wlDRHsJodb6o5PrHe+HR+K3m70LmspBNpGNKH01dGNKJh9PO6ftle+628kC1maSHyPxtp8jZ7kztwuL3gOd/QoINL2uR2jx5y8eCMLpI6fEgfViz42kOkGzDmvDvBsjddNiEgmF7J6HwREBgjdCQEYAd6VDWCfFYa9mTLIpGCVu5V83Qj7sM2Bp8VpTHj6KUUCazB5byO76HNAHC6Q8UucDlgyg3TMqPV0czAyhXYcc3kYimKet0HonqvphP2VrDmHDb6D4pObOdboz5wPLni/bsad+gccempe3C8LPUvukxsbz22k9nEBBdRb0nEYMy7N/4snJv1/Jubng9ZtmdOxdf8rbzJI0iqxwCTLp9e/qYKWgJLEvHfAOgu5Tz57mV4rzd4RJwMSqxP0YXHoio4JSN12Qc0sM1k4hBpXrbJJgb1wpbAnXuPZ0H8t746vUF1Q+CSvM/saxsO+Jryht0it6/gbRaY4n7biorE1TyEJBm+ll9PeCdpkFFw7TeYTIxkCoOsXvB4v7DGSSem70tQkJ/kD4HIvjBt9ORcxA5kHsPedw9TZcpuDYZEMBYxP3m2n7eXMivo+z7knW7+Rmz8McYsWQkRRThbH2s5gUkjhSkVpZhnZAcN9VDF/X/Z0fv6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: trylock_next_vma() may return -EBUSY with stale last_end
  <=3D from_addr
--

commit 57d5d65c05fb4fb94b44790e3af0ced110582556
Author: Suren Baghdasaryan <surenb@google.com>

mm/vma: add trylock_next_vma() for iterating without mmap_lock

This commit splits trylock_next_vma() out of lock_next_vma() so
non-sleepable callers can iterate VMAs under RCU without falling back to
mmap_lock, changes both functions to return an int error code, and converts
the BPF task_vma iterator to use it.

[ ... ]

> diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> index af0f46fa7af3c..84e2fcbfae9b5 100644
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c

[ ... ]

> @@ -500,13 +536,14 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu=
_iter *rvmi,
>  			goto retry;
>  		}
> =20
> -		vma =3D NULL;
> -		goto fallback;
> +		return err;
>  	}
> =20
>  	/* Verify the vma is not behind the last search position. */
> -	if (unlikely(from_addr >=3D vma->vm_end))
> -		goto fallback;
> +	if (unlikely(from_addr >=3D vma->vm_end)) {
> +		vma_end_read(vma);
> +		return -EAGAIN;
> +	}

[Severity: Medium]
Can trylock_next_vma() return -EBUSY or -EOVERFLOW with
vma_rcu_iter_last_end() at or behind from_addr?

mm->mm_mt allows in-place wr_slot_store updates on a live leaf node when a
single slot boundary changes, updating pivots[] without marking the node
dead.  With leaf node N initially holding NULL [0x10000, 0x13fff], vma_A
[0x14000, 0x15fff], and vma_B [0x16000, 0x17fff]:

CPU0                                 CPU1
bpf_iter_task_vma_find_next()
  trylock_next_vma(rvmi, 0x13000)
    mas_find() -> mas_walk()
      lands on NULL slot k-1 in N
                                     expand_downwards(vma_A)
                                       wr_slot_store: pivots[k-1] =3D 0x10f=
ff
                                     mprotect() -> commit_merge()
                                       vma_start_write(vma_A)
                                       wr_slot_store: pivots[k] =3D 0x11fff
    mas_next_slot()
      mas->offset =3D k, N still live
      mas->last =3D pivots[k] (0x11fff)
    vma_start_read(mm, vma_A) -> -EBUSY
  next_addr =3D 0x12000  <-- rewinds past 0x13000

Because trylock_next_vma() returns err immediately without checking
vma_rcu_iter_last_end(rvmi) against from_addr,
bpf_iter_task_vma_find_next() unconditionally rewinds data->next_addr to
0x12000 (or leaves it unchanged if vma_A shrank to 0x13000) and retries.

This breaks monotonic forward progress and can cause the BPF task_vma
iterator to revisit earlier ranges and emit duplicate or out-of-order VMAs.
Checking from_addr >=3D vma_rcu_iter_last_end(rvmi) and returning -EAGAIN
before returning -EBUSY or -EOVERFLOW would close the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217155756.3506=
853-1-surenb@google.com?part=3D4

