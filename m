Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C195606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 04:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XiNPla5q
Received: by kanga.kvack.org (Postfix)
	id 1AAE16B05BC; Thu, 17 Dec 2026 23:55:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 15BE26B05BD; Thu, 17 Dec 2026 23:55:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 04A416B05BF; Thu, 17 Dec 2026 23:55:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id BFBE36B05BC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:55:34 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3FB77A05D6
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 04:55:34 +0000 (UTC)
X-FDA: 85555890588.21.6679EAE
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	by imf04.hostedemail.com (Postfix) with ESMTP id 4B93E4000D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 04:55:32 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=XiNPla5q;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf04.hostedemail.com: domain of abhishekbapat@google.com designates 74.125.82.50 as permitted sender) smtp.mailfrom=abhishekbapat@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797569732;
	b=GjipOsiP31mu+swDXtiHLGIALaYclER4bS7ddVvMCwIYpbJdL6gsOwBHr/wO7UwynVaeQg
	srMkDGZC7f51UfG07A5eIP9+VJIgX3aW+0W8BEELxmZWukWsz9T66CafnFL4ib2/EfPAo+
	U6HhYF6z7gig2aCw7OcJ6heWUF7JTno=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797569732;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SFA6QgBZGMp+zfGvlGNkzwRq6fHwCJtlCiieCCdJrcQ=;
	b=PgNcp6Aw3fJLersEOEhbKc3KeviD4M3+1ozyryqyoqU5/4JQlfMA97KVNkT/AplXf1a3Um
	akYJm6ST0xmctUcSmDUlCSZsWPobW5IyhQ56kegaWNa+Y9803oKEa1muVZ46Tn2dIq7CSC
	6sS9hWuPh2MkaKzfe0i5S5xPVIuQiTk=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=XiNPla5q;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf04.hostedemail.com: domain of abhishekbapat@google.com designates 74.125.82.50 as permitted sender) smtp.mailfrom=abhishekbapat@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b78a37b6b1so3564c88.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:55:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797569731; cv=none;
        d=google.com; s=arc-20260327;
        b=hcT8Xc6EUaZ1RTiytSdru9/qwvlI3aZo1BJuzecKFs2cW310c2dLoMqpDr8iTVBLU/
         zyig0trAW1YvHbSTpV/Er7ERkStuKnjr5zwBd8W400Ks5BZgbvUiTYQlOk3g7UolpXw9
         WHlj5juAkt8DHylQBn6wBSlzCT0ZW1a84X+EOlEOSNxgYK2FrgcsorAxvXYTLWFoK5WB
         a2G5+mFz0sT6moXVBZr6O3nvN15e1FRN/t+abn0VKQA83wj163WWipqq99DMQRp1QS84
         S0ZwZv91rrlAZK08LR/pKvgehFcpEVbpG5XiMSZEn9u6Ok438U2uGSYCgBdMot3QbVdV
         GsVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SFA6QgBZGMp+zfGvlGNkzwRq6fHwCJtlCiieCCdJrcQ=;
        fh=TPLX4PeseGuyJWWd4K7cnuKzJ/a5XXeGArq0zKOrQx8=;
        b=VRG+xdJ1J2LzYOc1H5puGB+oFah3nIPBmCQhlD/BtvvBpf3nvjCunNOfpXwRIKQRUJ
         q8yrpudhsk4mc+jUrovPYOgQ6drT4Kl9hgk3UkI1+uVTepYr8IVPFUeUW2oM/tVyy9Ae
         ml89JyqU1HXIZPodxDMkTPtImAb7H1kankrUKcyT8ntlJ+TTGmokBTqddQ19EY2OuzjE
         NXjjT+cB2VI0YG0/V0V4OLjSntp5WBUBkjtEtXJluxcMIXBF6jh6pCkE7CD31+GVsJ5z
         gUCcBCa0YOeB56uQRyO57VKu74MAYBW0HLzCs3lik2+53JZaOELmAaAYEHBfp2z7kHLb
         EsrA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797569731; x=1798174531; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SFA6QgBZGMp+zfGvlGNkzwRq6fHwCJtlCiieCCdJrcQ=;
        b=XiNPla5qmAW3WIchxEwkmU2i/UJpOqx4BuREecYT19uCjrfTQBCjCUNoQ+R+mL2qCS
         p+PrCz82WbLgf3o8HPu3I6MIhHcTpmqGwjhSc1v766XlEf8QdGMDb6+CpiytTRoy4MAf
         gTDDxDKccKHAbNki9GflfqOPlI3cWVmWzrQ4DAAbO/fcOAbCCZ8rDFsfbp6W2D3eVgxI
         umoYfyKaGMFoEWiA7ItVipNBc4VQghGnGAJkxCH4PDflHziVOGd4H+yx62HA8OPMMFPA
         r0jqUHxSr72veZzspv2Ljsf53BICmD8nZBGZb/5tBNnIrUxIIASrw5wohAQ62ugN89cJ
         R5sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797569731; x=1798174531;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SFA6QgBZGMp+zfGvlGNkzwRq6fHwCJtlCiieCCdJrcQ=;
        b=ucIg9xnTxCKLeQEV8sW7lyb9AYDrgdT6jS2ZcPAtxJjFIiwyH2Z7rE+XkgaO3XOa+B
         akmxGkvZH17dp3d3Tj2w0YB7dzdf+5uKB9p5FZVAm4ylI/4JvYTOceugJkYIcUt9BX2A
         mqqFKfLn32a3sp/OsOhvHdOb9t2LpEpZA/d07McmzhSc9h9nD8w8kNG13KWJLe2tX7nj
         RXSqsHBgKJ9mWwPFGGuu9f9ktimOTECfaKHaK+AskFOda/vOZSIhSgk8Q+y0xIL4VbE5
         lfG5aQuwFv5tGhQQf6XhAddt9JeB4KUOd5LTgf+1BURfFCM1phz62a9ceCEIRRaCL0Vo
         vEZg==
X-Forwarded-Encrypted: i=1; AL+hErFNcOd+/oUo6OekUNUuiSt3LnTGdHDvgCCMeXf+lJY8A7PMk4XJq//WOpSkb5/PJYSiDYFNSrQMQQ==@kvack.org
X-Gm-Message-State: AB4q+uF2nLaOa99bKL1kM7+pB7VWofF9hCZFhyq6lhCbDQFy8Cyq52kI
	/diEJPCWzMVVxucP7MgS+n2X1mZa5qvyEtC9MB2OrcalO4LfIuMSfSTiDFY6gAIM/cSqBSjpDBp
	9O3aqVnAYLf/ioVQx6OQ06gMobeq3idbTld4GRx+6
X-Gm-Gg: AZFdTZd7RrsookiAa0KAUOm/3gXspVSOwjtFOUr3lLqDYyL/6oOVbTifAfDkzn65BY+
	bw8m3L8dx87+STUwWIVdrk++8HVpiinbBHLtt2Ar0o829jjh48yA8L0KHTWfhzY4RyFyerlLIEx
	yvBNKboLbiytmdX7BsKFkMxpaQa6VUHP2VG7Au4NY1wZ8PmkhpTG8lzowPek/BqCDM65DAK8z4g
	6entZ6nY/Bq6Sct749qnJcoQ/xxN+iTyjD8iTt5ooAaqqEy1fLHJxEARuaN2c1J50GGetqYn9XQ
	bBj1up2/9Gxz+nbHlTQcONocLMl++7lptay+Io7fjob5TQ6YsFLOCGcrmZ1w3/ektdrYV47Dx8m
	TS0VdPOLtaaVZWLp0yKNSeTxuo4YFMkn3xOa6fvF1rh9vs2MTuXh2WN1OqA==
X-Received: by 2002:a05:7022:781:b0:1b5:d73f:9031 with SMTP id
 a92af1059eb24-1be20bc0197mr385973c88.9.1797569730068; Thu, 17 Dec 2026
 20:55:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217164853.3671152-1-surenb@google.com> <20261217164853.3671152-2-surenb@google.com>
In-Reply-To: <20261217164853.3671152-2-surenb@google.com>
From: Abhishek Bapat <abhishekbapat@google.com>
Date: Thu, 17 Dec 2026 20:55:17 -0800
X-Gm-Features: Aa3M54oGgkaBehPhQ_Mc3a3V4CdLy0M2tvVmAF0FOoi87dX8tl4XzaY8rnwt5gE
Message-ID: <CAL41Mv52xadbbau_h14Bf0Ffkm63ahqCGLiRUVM8aawiVAP38A@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm/percpu: move need_pcpuobj_ext() and clean up
 obj_exts ifdefs
To: Suren Baghdasaryan <surenb@google.com>
Cc: akpm@linux-foundation.org, david@kernel.org, hao.ge@linux.dev, 
	dennis@kernel.org, souravpanda@google.com, tatashin@google.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: hictuzagkq1z4g896twei7bor86igr13
X-Rspam-User:
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 4B93E4000D
X-Rspamd-Server: rspam01
X-HE-Tag: 1797569732-377076
X-HE-Meta: U2FsdGVkX18cmA5vhv2K5BZvaphS78KaNJ3kPDhVKzR+y/87CEwCbgEsOb8CPyiW2CUfkuLzeXcrp+1ZGsw6oFg1cCulnH8Pu9bwxwD0JbKmWiqKMGiYnXjnbvC4pa/cWrrd8qYuc7AfcKjc1NR3iaLh9gb52r0lj2rCJxDCjSZNwwKf8oj6DWltnqN9SkswxZNaMs48CihPM3EmWsaAKrulEesJNslwf799hLcLEmJaw/rlCxk1SjgVickZS6o7YXRF0+qaBhqDPFABKymYswfDl1lR6NOzIK8X5L9iNLBZNklkpXxoGmLDJKe+DXX42etvs91+c5FSG+RmySSAqbUTZu+882Z7bAXHOZgvBtI97XV0HhPU55085ZeCEtw9CiHVqe+e1wX5dnqrRSit1kGHRJaAqcCE6slhZbBrO79ixFfWBWMLnZW3/ElTlnyMjIisRn8nXj0ktu+zVeCzeVT7+nopj1uUNN7lXMea9k+43mNlbejypHHBi82lM5iY0dJbkmC0Qc6+0N7WxoTj9SLIGJRwH2WdIVGolFI4hBi3ukeBt49kHGPHtRrtgMeaQTsqCSIKqcynERqhmMJ8mMQBmKmd9uTfrPgoVW19btmDu4LHAju1n4qpjLoNKF5bV9ZXfVReYIfvNTc2lJkR+UPYVx7l8J+zPiUmrIO+X8mWdrBLD6Ca2Byo6AXyACq6WhWihJG7UXXxSwiVu0cq97joq/zYZrziQzbqAL52v8DPy+ADlvNZ0W0aBLU9kX7Bd04FMsgrxNOJGbeXOkdXu5pMGr8GlKZzpq2oqeFkyXh/OL+XqMM7OdppdqXwRdaiIiU+NVECSKIvqd+DTGQIEWTO8lrjwJzDZbTw0v7LCGVQjjTPFDS3Q1H7gIh1hn7sIW/msDsNghh2u0gIn+svTbAKFaKv01yhhNUuMZn+T/v7z8ivw45VZnIqmQ138HG9WNEvriOBMecfHq0ur6F
 eZIZQ/P2
 Pa7neHT9wWLFbBWGe8deLQDrQE7mNtYhpPbdaX1fTCJsPxmJAVMPk5tPdeuwu6YRHVeVZ6DROwfKWTi+UtXH4mAkJJ6V6MlPRnERIguv23typUrm99L3Kg93t95Ip6UKdDaM0NxZF/SG0+ydBfNmPu5esPzuXz5l+9O7mbiuwKCNILPxwLpCOStbljne4Tg5JP0gQKWnM3x7TGf8ro3eDK7S5hga3qN0qdpvFh87h8L1fTWID/8VNE7H6NKEQAuxp3wDhD8atCZqgnTac8r8BC1aEnhbAe2soaouEjuCAY99B8R8q39hk6GReMTUxp+3xa/sSmrvPWP8dZaqow+X6Yl74UyFDG4TnxBBU4RyElY3d5kLYQscFdg2ReIrvYoHmuwMiXR5TtO4TcXvPJfQXwq723SOJ5jC4TZ5eHLqWNIkv6Z8zPG/Z6ECJdbZxvfb/6wondPdv4m2J9vi14KTUiyHQcniq3/tpJNHVt+NOhHxj/YRVbJSU+wpdYDZSo2A6ht0PuTdZAikpuWnLV8i4P0OrRg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 8:49=E2=80=AFAM Suren Baghdasaryan <surenb@google.c=
om> wrote:
>
> need_pcpuobj_ext() has no users outside of mm/percpu.c, so move it
> there from mm/percpu-internal.h.
>
> While at it, wrap obj_exts initialization, allocation and freeing into
> helpers with stubs for !NEED_PCPUOBJ_EXT, to remove the ifdefs from
> pcpu_alloc_first_chunk(), pcpu_alloc_chunk() and pcpu_free_chunk().
>
> No functional change intended.
>
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>

Reviewed-by: Abhishek Bapat <abhishekbapat@google.com>

Thank you for putting this together!

> ---
>  mm/percpu-internal.h |  9 ------
>  mm/percpu.c          | 68 +++++++++++++++++++++++++++++++++-----------
>  2 files changed, 51 insertions(+), 26 deletions(-)
>
> diff --git a/mm/percpu-internal.h b/mm/percpu-internal.h
> index 8cbe039bf847..c9cb948f13f5 100644
> --- a/mm/percpu-internal.h
> +++ b/mm/percpu-internal.h
> @@ -87,15 +87,6 @@ struct pcpu_chunk {
>         unsigned long           populated[];    /* populated bitmap */
>  };
>
> -static inline bool need_pcpuobj_ext(void)
> -{
> -       if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
> -               return true;
> -       if (!mem_cgroup_kmem_disabled())
> -               return true;
> -       return false;
> -}
> -
>  extern spinlock_t pcpu_lock;
>
>  extern struct list_head *pcpu_chunk_lists;
> diff --git a/mm/percpu.c b/mm/percpu.c
> index 9cae47e985b6..3a42265a79bf 100644
> --- a/mm/percpu.c
> +++ b/mm/percpu.c
> @@ -1301,6 +1301,53 @@ static void pcpu_init_md_blocks(struct pcpu_chunk =
*chunk)
>                 pcpu_init_md_block(md_block, PCPU_BITMAP_BLOCK_BITS);
>  }
>
> +#ifdef NEED_PCPUOBJ_EXT
> +static inline bool need_pcpuobj_ext(void)
> +{
> +       if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
> +               return true;
> +       if (!mem_cgroup_kmem_disabled())
> +               return true;
> +       return false;
> +}
> +
> +static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk)
> +{
> +       chunk->obj_exts =3D NULL;
> +}
> +
> +static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t gfp=
)
> +{
> +       chunk->obj_exts =3D
> +               pcpu_mem_zalloc(pcpu_chunk_map_bits(chunk) *
> +                               sizeof(struct pcpuobj_ext), gfp);
> +
> +       return chunk->obj_exts;
> +}
> +
> +static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk)
> +{
> +       pcpu_mem_free(chunk->obj_exts);
> +}
> +
> +#else /* NEED_PCPUOBJ_EXT */
> +
> +static inline bool need_pcpuobj_ext(void)
> +{
> +       return false;
> +}
> +
> +static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk) {}
> +
> +static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t gfp=
)
> +{
> +       return false;
> +}
> +
> +static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk) {}
> +
> +#endif /* NEED_PCPUOBJ_EXT */
> +
>  /**
>   * pcpu_alloc_first_chunk - creates chunks that serve the first chunk
>   * @tmp_addr: the start of the region served
> @@ -1351,10 +1398,8 @@ static struct pcpu_chunk * __init pcpu_alloc_first=
_chunk(unsigned long tmp_addr,
>
>         alloc_size =3D pcpu_chunk_nr_blocks(chunk) * sizeof(chunk->md_blo=
cks[0]);
>         chunk->md_blocks =3D memblock_alloc_or_panic(alloc_size, SMP_CACH=
E_BYTES);
> -#ifdef NEED_PCPUOBJ_EXT
>         /* first chunk is free to use */
> -       chunk->obj_exts =3D NULL;
> -#endif
> +       init_pcpuobj_ext(chunk);
>         pcpu_init_md_blocks(chunk);
>
>         /* manage populated page bitmap */
> @@ -1422,15 +1467,8 @@ static struct pcpu_chunk *pcpu_alloc_chunk(gfp_t g=
fp)
>         if (!chunk->md_blocks)
>                 goto md_blocks_fail;
>
> -#ifdef NEED_PCPUOBJ_EXT
> -       if (need_pcpuobj_ext()) {
> -               chunk->obj_exts =3D
> -                       pcpu_mem_zalloc(pcpu_chunk_map_bits(chunk) *
> -                                       sizeof(struct pcpuobj_ext), gfp);
> -               if (!chunk->obj_exts)
> -                       goto objcg_fail;
> -       }
> -#endif
> +       if (need_pcpuobj_ext() && !alloc_pcpuobj_ext(chunk, gfp))
> +               goto objcg_fail;

Optional nit: fold need_pcpuobj_ext() into alloc_pcpuobj_ext(),
returning true when obj_exts is not needed. That drops the
!NEED_PCPUOBJ_EXT stub for need_pcpuobj_ext(). It also avoids a no-op
stub that returns false and simplifies this check to just
!alloc_pcpuobj_ext(chunk, gfp).

>
>         pcpu_init_md_blocks(chunk);
>
> @@ -1439,10 +1477,8 @@ static struct pcpu_chunk *pcpu_alloc_chunk(gfp_t g=
fp)
>
>         return chunk;
>
> -#ifdef NEED_PCPUOBJ_EXT
>  objcg_fail:
>         pcpu_mem_free(chunk->md_blocks);
> -#endif
>  md_blocks_fail:
>         pcpu_mem_free(chunk->bound_map);
>  bound_map_fail:
> @@ -1457,9 +1493,7 @@ static void pcpu_free_chunk(struct pcpu_chunk *chun=
k)
>  {
>         if (!chunk)
>                 return;
> -#ifdef NEED_PCPUOBJ_EXT
> -       pcpu_mem_free(chunk->obj_exts);
> -#endif
> +       free_pcpuobj_ext(chunk);
>         pcpu_mem_free(chunk->md_blocks);
>         pcpu_mem_free(chunk->bound_map);
>         pcpu_mem_free(chunk->alloc_map);
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>

