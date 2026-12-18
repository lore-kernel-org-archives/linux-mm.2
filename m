Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5D48606A336
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 05:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IV6VQ9z0
Received: by kanga.kvack.org (Postfix)
	id B640D6B05C2; Fri, 18 Dec 2026 00:25:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B148F6B05C5; Fri, 18 Dec 2026 00:25:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A2AFA6B06B5; Fri, 18 Dec 2026 00:25:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3DAC06B05C2
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:25:37 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AB0D5805ED
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 05:25:36 +0000 (UTC)
X-FDA: 85555966272.24.493D188
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	by imf19.hostedemail.com (Postfix) with ESMTP id B2FCD1A000B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 05:25:34 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=IV6VQ9z0;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of abhishekbapat@google.com designates 74.125.82.45 as permitted sender) smtp.mailfrom=abhishekbapat@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797571534;
	b=T8EcvsiuHVAQrOMVItN5qxH/uBXrxCO39IJEFU4j6bXPFvk9Lx90nF1TgB6Mi2sPRcpzzs
	J6hiAGpYdNqUGtmmpZVIVzJX95vdqawvlN6sWxm3E7njl88VqSefA6mTWwp5kYMhsQ51Qt
	vtKOMWfL7Sr/Wkc+iCWwbx4jelKar6Q=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797571534;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yhQNuOXY/iKmgK0geLW9R/z3epAf9iPoje+cH8LHh+g=;
	b=Lc4ShRewhw8BoS7xmV0t2Xhr+DqnHltSlNLjIho2PeiCUb5vjd5mEHTa3m07WTdzY3nmwN
	M9y+SMmR8h/IpVagQcfn/TeTUTOu1izqbBRD9TtGZjTdMXnWmJ3xOWpvC4JTx26rcDU13h
	qhOE0EOqIcikEB/4VZjSzBe00aAEQ5U=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=IV6VQ9z0;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of abhishekbapat@google.com designates 74.125.82.45 as permitted sender) smtp.mailfrom=abhishekbapat@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-194d0c31715so4147c88.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:25:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797571533; cv=none;
        d=google.com; s=arc-20260327;
        b=QpFmrhuIfpb7WSvdWUbXS1zQsbPdPSBpj0RWlp51C+iaqFjt+tXaGhnlgikehTB0b8
         CrUOXUtGQdZob8QygogLkwCDwGM5srszQY9dIKHK9yRg32Yxx0wPZafOHvgWWUvpsHqB
         v4Z7Vy2w3v2zxAqXxwlJmvkNWfS0dQ0YlYABPVfMJPJGyQWtS/GnC17Urvd67tmHZKo8
         WpP5ufbSnaAWtivT3xTL+PPxrrLVNzAjFZcqNbC3HQ3KgiPCyP+jFAUB8kr69fvMokr2
         sq3BRmFWbKpiZeHe+eTLIEW7wqjITPIU9PbJyTMwiZ9tDBItR71djor6zs42yNagxazC
         mxKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yhQNuOXY/iKmgK0geLW9R/z3epAf9iPoje+cH8LHh+g=;
        fh=CR+bhaqs4ap497IaqNRZtAY3W/Jdrj1W7vjKui+xOKE=;
        b=Oe4gaZTocMMxATpi3rAEA5jmRQ9KC9fzZvM31SizmkKP4SKYwTjtuYV1pMu0IvexjI
         oN/6fCUj8/soyPPOOuPro9+Ts47Xz47HaE4HCcbja6ECr6eZO8SAHXOTZ8eCkzgOeg/V
         bO8O6B7F6Acse4WmFM0zBtfPXnDz8TRZqA+CPjyykFIS8yS0Q4T6F+smvp4Q2id0I+94
         sZ/B4YPNn/K4jOd+ZH3awip2rmsj1UZhQuUofkexnM3uIB4PSjgWx7RJQD+Hd58CaWC0
         g6IIIGAsAM8GMDN2t5VU6ymPR3WFsFVwrSe3bbPo+zvC2AoEu9AMkkcsPJKe+AGHgJQA
         YbXQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797571533; x=1798176333; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yhQNuOXY/iKmgK0geLW9R/z3epAf9iPoje+cH8LHh+g=;
        b=IV6VQ9z0wQwFfLQ11DGlugM8mHac61YHROU2w1pRVyTzzoT5g0nGft3c3bor9NS/lu
         ovnZPwVR4YbUVd2p8M4eD2VFIbU2BtP78ydXz4ys1yBbNmeOwfcS76GrSSVbtjmmjq8i
         ftMyPPq1wNttE5nJa8nC2uxahdt+0kxUhErEruavyfjl8mNFF3Ce5K8M85bFgyvFqARy
         3pI01L5Rwq/9m/DP4UN/uD8hg7a0YkZjUCsHjrU9veyVJ2gnMyFujQ+FNRBtJS0x5X2o
         i6XNV7wXAnGTFYKoplCuGahWsUaaRNqje11IoaMPHnVVG6uVLBXVsvKc7sUyHC+NRGry
         PqUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797571533; x=1798176333;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yhQNuOXY/iKmgK0geLW9R/z3epAf9iPoje+cH8LHh+g=;
        b=k3mv0dHwwJosC8gOQ0Tk1Urkd0Tcw7hPveeGwdKsSQLCCAgbXKX/yRV2FauWs70/Pu
         9lVu0Z50KEiHN7KqroIbaZF1owzB7scumubnllI5BQJy95i+XBxVVPS4p6y7fp/PYoDS
         RSJmNQXmVfTIhhfAMqfzkR1mymrmVi7TWKdrZVkc9SVmb5wEpBGxrBoM9Rm1D1IgodnZ
         PAN1yDulH86i48YTeiPV6JIZsFkhwU9GhejUBLeFnTUXJAAOjgdw+km177I6Eyc528y8
         sih0J9SvtMV4yI8+/wawjSyAOHwF7orEIlUTRakhyB+sFiG+nzRo5wnTPHGyLygRFtck
         P5jg==
X-Forwarded-Encrypted: i=1; AL+hErFOMX49/q1u2wZ512MUgwBqlqntX0MuDajBIpRXR+dj0ItMzCjotmEhh9CV+kgH3qpYN/dfmdDgiA==@kvack.org
X-Gm-Message-State: AB4q+uEsYfaOKGikexPeVYu+u1EhC/mOI5ZM06P0PjxGWoKAJHs8A1Vg
	3L04btE2jsyulQzpBNX7QuPAUQMhsriBvaiPprgmBkQwAY2MnYDAtQR6RV9vG5HNKWzXsrvb83g
	tJIIK+nwsTJakl87788DsOYaTvXbZY24W3ay3ZPLN
X-Gm-Gg: AZFdTZfAIAMJMRbcn1GZxiLhyTlXXcghji01HjFAq2c5pU1F/IHIo+4poyuE1tsRZ8r
	IPpMLNol5GmnjaT9eXCsuj2dxNkARvqZghp7G+jmlQvzqeeYmrspwgBOU2V/lEpLH3sS6sgcC8a
	zeZbK2js8KqRgT1T1GBZ6r+hJxQA7dJDDEw9XCDBLCr7SAfjQgdvGMC+PrhYcmHSVTa/ie3YTO6
	UqcJpCz6i5n04ertLJtn410bxBE5/pPJ21l9Ei/4oLD8xLGV2f3Jujkz4JjAxGVC3XtzrGQNE+i
	mSoeL1cdnieuGxwxAzrjpmspjJ96qDNtxLncDd7AC/ZAA31/mGgZEBmPiGRZENbA4B7H0/j3yNX
	vDF9EUQVpiAzXjBLECdHf5bjhpwauVW2yzNtiLN7LoOm0Cxil5F9FwRifqQ==
X-Received: by 2002:a05:7022:687:b0:1b5:d768:1402 with SMTP id
 a92af1059eb24-1be21c2a8c8mr383154c88.11.1797571532561; Thu, 17 Dec 2026
 21:25:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217164853.3671152-1-surenb@google.com> <20261217164853.3671152-3-surenb@google.com>
In-Reply-To: <20261217164853.3671152-3-surenb@google.com>
From: Abhishek Bapat <abhishekbapat@google.com>
Date: Thu, 17 Dec 2026 21:25:21 -0800
X-Gm-Features: Aa3M54oGy7hKSxFxysObGmtfscLOgJlHF8Pte-GXR4c0qQa-pW6zn02Q1jDRPIw
Message-ID: <CAL41Mv4XJcW_f3YHu5TJ8-n_cHDJ0skYBE_XW5DioaSFoBdEkQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] mm/percpu: allocate obj_exts only if memory profiling
 is supported
To: Suren Baghdasaryan <surenb@google.com>
Cc: akpm@linux-foundation.org, david@kernel.org, hao.ge@linux.dev, 
	dennis@kernel.org, souravpanda@google.com, tatashin@google.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: sj9pq5kwjxoodatkwkbsr5fwhrfwpdzx
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: B2FCD1A000B
X-HE-Tag: 1797571534-536121
X-HE-Meta: U2FsdGVkX1+9JLsRkKlAfrQanKc3iwkuofp39PrP7AvWI1Hq5TOB2Jhb9ETKSG2c1Koih6eFTXb5mY5YCt37B5+cdhGHOnarQgAlj5FcuWhIpNgdnaQf9vJ24wvQL05ZLol6DrQQjnbRcmiaItyR2la+JLJyOV+kryaEkxF/4yhX2Bi5akmfn3Vf8cWmYsjhAF1zkfM+lAjA/Eowa95WtIROfmyEYQXgsr2IU2ZxV6LKomDu2b/VdezF0a7yVST3IpkpreN7H5wiyZPcwnHzm0JQWGprx1JmddZuIfmKPm2b6SAkuTTymNEvgN+AB1wSc+hIKQDw+gTCgdYalLExpSOblIWarW+Lvf1gHPIEn+3/n6MClA9C0qHF1S5hAoHVeBnGmWejcGg7qb4LSeQFIzse6BIfgZN0STCXtVqpLEz/FDeAAy27/vQcYPSXYQXkgFTkRuvnfj6lS5gtT/zaN1aZjUgP/Sq5JkzS9XhKteEb/b616zIeX+fvApuBWY3vuuCBk/KaOiXzVTSNInfAZ0fcypujY6ZEIgsmJdpbxzKGOXKQ2y/tBfAbW99jjTE4TwdnE6njR+V/NqYfMvTM/uHo/iQD2kmaopk+jq0935Lk4Wchknvf+ERWSvzdqWXpPnmqTR+LxnYHCVtCgzrUGYnXY02IR4f54XYLT9kwwAXzg+SNp/iJDVlDNNIbKsDb5dbzaj30DFmC8fwKmg69V3w+KixQdps5FE2QBp400wHS2WJz22kFwXKu6017Eew9+mW9F07k3oEKh4RlE4//1VfzfP0O3H1mjpq45zx3TeQ17itKCNjBj03XPTtVmDqkRUT9cFzOlQrlWRovRGNBKzQanweFOxud6vylA1Bag5eXOWRmUqjc7Nbbzkpk41FW88n3C7RKV3nI6VYbXRjWOhjcEL/Ky1ePlO+tvrloquHoD6WqrZD7FEkKIQRDHq2+e9ErJStkCreMSsUYFPq
 KAeBRE8K
 Mf/t4+nMQlgc/7iN7eHnLF8t1VvKybH45CsA/LuRCSg3OGoQduImPpKrOzpClWdD8+iHqFlG9MYOB+EYRDhYIyRq/3HbJ9P2tBOA1qcggjLjcsWoyI6UH1turbpxWGVnHP0hEfC2U6+ah8jFYDX9IM4eTHra4UNJElH4Pj0RMR5kdC6MOUoP2t1DThMlVU11QN6G/sUNP4SiM3sWljVGv6tWt9pz7iTQOc0lGpVxDXsoh7sfkxsZagOiDdGqFftXjviEIDA1ulVss69PEv7GKuuipkIrK71zzI7vSR446ZqGXvQdD7I5xRnFrOV9QxbHS5sbAjVZp71xStTvQSuYTmHMMGxRLA6QJGaB3pXAlUTch75IIc7x171hmoEFZCEQOPmGwAVed5b3Q/2mQhDDpY4vSENLdlqM1+KQ0/UBAyK+bX4yyOrHOEz8m0bhBLp7kDs1AW/tiZn43h04VPjJaKEAzJ+mgWRNHYfcWpKVNbGrJka7sv+flMNcke0EME622vzksQuDaktdfXbpo9ir048CYZKZ/G5yfP2cv/TGVlhTLSyU5GhIsF2D4tg==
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
> need_pcpuobj_ext() returns true whenever CONFIG_MEM_ALLOC_PROFILING is
> enabled, so every percpu chunk gets an obj_exts vector even when memory
> allocation profiling cannot be used at runtime. This includes:
> - when it was disabled with sysctl.vm.mem_profiling=3Dnever;
> - when it is not enabled by default and was not requested on the kernel
>   command line;
> - when it was shut down due to an initialization failure.
>
> If kmem accounting is disabled as well, this vector is never used and
> its memory is wasted.
>
> Use !mem_alloc_profiling_permanently_disabled() in need_pcpuobj_ext()
> instead of the compile-time check. The early parameter is parsed before
> the first chunk is allocated with pcpu_alloc_chunk(), and support can't
> be turned back on after boot, so profiling can never get enabled for a
> chunk that was allocated without obj_exts. If support is shut down later,
> chunks allocated afterwards have no obj_exts, which percpu allocation
> and free hooks already handle by checking chunk->obj_exts.
>
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> ---
>  mm/percpu.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/mm/percpu.c b/mm/percpu.c
> index 3a42265a79bf..60439d34040a 100644
> --- a/mm/percpu.c
> +++ b/mm/percpu.c
> @@ -68,6 +68,7 @@
>
>  #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
>
> +#include <linux/alloc_tag.h>
>  #include <linux/bitmap.h>
>  #include <linux/cpumask.h>
>  #include <linux/memblock.h>
> @@ -1304,7 +1305,7 @@ static void pcpu_init_md_blocks(struct pcpu_chunk *=
chunk)
>  #ifdef NEED_PCPUOBJ_EXT
>  static inline bool need_pcpuobj_ext(void)
>  {
> -       if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
> +       if (!mem_alloc_profiling_permanently_disabled())

My AI noticed a KCSAN race here which I think is worth mentioning:

This introduces the first runtime caller of
mem_alloc_profiling_permanently_disabled(), which creates a potential
KCSAN data race on mem_profiling_support.

Previously, the only two callers ran under __init:
slab_obj_ext_has_codetag_init() in mm/slub.c directly, and __init
new_kmalloc_cache() in mm/slab_common.c indirectly via
need_kmalloc_no_objext(). Now pcpu_alloc_chunk() calls
need_pcpuobj_ext() -> mem_alloc_profiling_permanently_disabled() at
runtime under pcpu_alloc_mutex.

Concurrently, a module load hitting reserve_module_tags() ->
shutdown_mem_profiling() runs under module_mutex and writes
mem_profiling_support =3D false. Because these two paths hold different
locks and access mem_profiling_support with plain loads/stores, KCSAN
can report a data race.

Could we use READ_ONCE(mem_profiling_support) in
mem_alloc_profiling_permanently_disabled() (and
proc_mem_profiling_handler()) and WRITE_ONCE(mem_profiling_support,
false) in shutdown_mem_profiling()? (Either in a small prep patch or
folded here.)

>                 return true;
>         if (!mem_cgroup_kmem_disabled())
>                 return true;
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>

