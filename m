Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7474A606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 15:32:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O6UD8fpr
Received: by kanga.kvack.org (Postfix)
	id B621B6B05B2; Thu, 17 Dec 2026 10:32:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AEC596B05B3; Thu, 17 Dec 2026 10:32:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 98D346B05B4; Thu, 17 Dec 2026 10:32:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2377C6B05B2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:32:21 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 81E3B80278
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:32:20 +0000 (UTC)
X-FDA: 85553866440.24.AC754BD
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	by imf20.hostedemail.com (Postfix) with ESMTP id 771E61C0020
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:32:18 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=O6UD8fpr;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf20.hostedemail.com: domain of glider@google.com designates 74.125.82.41 as permitted sender) smtp.mailfrom=glider@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797521538;
	b=4yhhUZsRb/FfPItEMAy6cF/7ItvTUa8HCkq+x6iuRk14xf69bBAsgDUgTNndJhUSb3UWak
	PRP0f8gk1uFA2vv1a+R9aXF4g4eitJJUyJFnfI1KDBkcJyJ/bUyTXF50QkFf7ryiU1bf3A
	lemN6fY97PTV3SsNmRBopoyj6+XjRsQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797521538;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Yszv7sIbmH1n7gRVt4mnLxYlmxry2kMgt52/IspciIs=;
	b=tIF20IkmnwcnBhIx57gD0U7jHhiQzI+2F0A8XC9EoEVJWYQDOEtrsItFrOXj3WTzpAuFc1
	uiX3B54yiNJYwX2qROgygMoRWgdw22rJHaUN3J9Qu4IUVpxfPHSJQUtLOUeep8ju9Lr8SJ
	yTfVNsGj5+eUQ9eLjAu1g7r74Q1Lh1M=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=O6UD8fpr;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf20.hostedemail.com: domain of glider@google.com designates 74.125.82.41 as permitted sender) smtp.mailfrom=glider@google.com
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1035854c88.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:32:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797521537; cv=none;
        d=google.com; s=arc-20260327;
        b=b4qaVRPKkYd8F06PJHGugivmiIHvEJfhEv8tCUxuqxu1AeR6LoO0yCbJRqiZa+6Iuc
         hsRblUQU3Jff2ZoFQ3uWVyHeYhpG84PWyxsuCQl4zkITDQVqvyHFTsZMOU9VJCvRyhX4
         ltLxgZzlrI1i25srlLSVE9i6+O/asDt64wqiQHcd+aQyomy/9XqkX+x3TD2Ly1eDMHLY
         6XM2T9ZmDSud+Hodb6Eb1XiROxs4+3RAVCM96Pn9XiLQY6e1pFf84eBK9ZworTd40Mh1
         A0qxvWO9Ksgq+PgY8Lm5e+pMZiyYn2qyVTK/0NNCtDWl6YtdTMI/XHpbiA/EOr2mdMrc
         jNTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Yszv7sIbmH1n7gRVt4mnLxYlmxry2kMgt52/IspciIs=;
        fh=wEOPWrL/sNfKt9KKQhU+3AaRGeOhyF0H1fdJuRBJfXw=;
        b=Lp0EWoci5OXN3IcHEPOtwTt5oXTkQrsLzhWBEII/WrgK8wKpqfw7PI410TrtybaUEo
         x+E0WRSToeGufOLo6o9wrUmyeXKSyRR9Ch2Au4uZ0FNFGsYbsKBvVdG8r17CYMLywPwq
         QlrTGT6Q0D88v6ZMpjPz5XjtSlAtOekeVCIum+c1h+jn4Spv0cCF2S+ViXkhIOlIb/hU
         J6ZclM/UIsR4J6a5Ga8E/C1p6SeOaxeAKPu3ZBF8HGyZZk1625mPdc7K4fOPxmOSkSKu
         yif/yHlhjK3hbwpdZ8np+Rcl97p/Lv5iYG0t/fYQTZudhu4RU0fHV1HfcJ8NsRCsOVC/
         kvlw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797521537; x=1798126337; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yszv7sIbmH1n7gRVt4mnLxYlmxry2kMgt52/IspciIs=;
        b=O6UD8fprjvDvM7lCR7RDI4VzZ6+lsWzfyzFyHL8FcNAT8LB5+p1EjffmWProW4AoIL
         OdM/x8HsJLJ4Hpx/BpQYeXGt/KD9+U8iOCu+CG3a6oepNPbdGEcptIjoMQtDG3eeqRGq
         fGa2SWNNN2Ae0qQoivDqk2s+M8vLyQdNZyOGJtaWMhh6hDwwjD67mfjseOOf5HNQBYt1
         c696zOt4nh0pfloYBesG4HZnfqqhexZpajsODIHz0ula+DE2XZ3SjO33NqRUEKUQMluA
         21ivXSdMlageUK9pOV80AsX6PQXjmpT1exUCboXfWxtukpt0aRK7gDjuUyzFiPLF9i77
         /LQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521537; x=1798126337;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yszv7sIbmH1n7gRVt4mnLxYlmxry2kMgt52/IspciIs=;
        b=0QvF9Jg/NbJs5ij1x5zngBHDIWz36OJWsSMnBF9Zo/tYodIMmXLdTNXUKzd0jGxKtJ
         Oq5ZvN7n3Yy0Y5pElWVmjZyfjwsNicvKcTtdNUznQgpWU67XOTYccmW5fQ11VmZ+7GzE
         lBIy7uBHhTp/GJfKuwuklH80C4PNS98z6+B7OlMZdGW4n5rBprbrwDmocsHEQ4ZFGvwn
         ODPzyWRIvZ5Ce3rU16OcRCSfft36TI7dcJCRYSfRmKIcTXEIXYNthimYo0wYHRW/R7kY
         azd5ExSAeCXa0ExK1DJrg8/Zn7GerHcBUcetif7bpP+gaFTNQIxuxkKpR/MT+Q/QNyYw
         MYRQ==
X-Forwarded-Encrypted: i=1; AL+hErFHqLBL5r5G22GImmFOfETkbDE7sv7VkokbY4qtQEXxlcN6rz/faLqlTFHijn+Kv3l/zH661aVP9A==@kvack.org
X-Gm-Message-State: AB4q+uGaQ2MojIlBWxpBau2Q97C6cbcNDaLt7OAyrD2ezn5D9/5JcJ9V
	sj8ZQXO2+/njU0h4d9ARVjdtWyDixwB93E4VX5rW8luSEUUdMLxOKrIdQFpCgP4e7lUCve1g2gu
	9JOdO5XfRQSx2fuzGuMHKECB74s/tLK9tiV0iWSdX
X-Gm-Gg: AZFdTZeHuZy+HFN6Iz211OPIXN2rnWuUMtdCjvV0IuuUCtPE9d/ckoB70myp5I2TSdh
	+nXBK5HC1Fl0Au8tWPf5hXCgGkEwPt+JXSLPdpAjCwKMWdIa9Cty96EnZl4zPVls+D0a9yTQ/C/
	70vxmXYL/4e8li1kWFnICm9vA9Ixtww1zqTvgd6LZgZDzL4YhF/E7bYQwephaHMn67ynUgSMBHv
	kyreeUU/KV/8G1iOu1ZcfBLC1nBz8WVVRzz/AeCo87AUC92/LQsR6lrbwdNczcdVosiYIm/oso2
	t9ng3diBh+S04Y3jc2Z3fSVIPk/DOToSwu7MtxE2hjzhKMQTuqrGN8TRkVyAbCbEgBetviKe/H6
	LOligCg2CSHJ5bdbzqHcf0yMfyVVeYrv/PLhtkTOxfspkxPT4sXp/oLrY5TLErA5dBH9V307w11
	4=
X-Received: by 2002:a05:701b:4512:20b0:187:c940:21b9 with SMTP id
 a92af1059eb24-1bc09e49fd4mr1845612c88.30.1797521535598; Thu, 17 Dec 2026
 07:32:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207133807.3175503-1-matt@readmodwrite.com> <20261207133807.3175503-10-matt@readmodwrite.com>
In-Reply-To: <20261207133807.3175503-10-matt@readmodwrite.com>
From: Alexander Potapenko <glider@google.com>
Date: Thu, 17 Dec 2026 16:31:37 +0100
X-Gm-Features: Aa3M54oW-PplB7I6UxhD9_s_YjqRdE1JvKVYTuEZMUxmiNNVmIMFbis0Z84zliQ
Message-ID: <CAG_fn=Whhh-CZu3qZEgDE6GwEuPRgK4w8HBAnqPABH407pTWMA@mail.gmail.com>
Subject: Re: [PATCH v5 09/10] stackdepot: Store compressed frames in stack records
To: Matt Fleming <matt@readmodwrite.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Oscar Salvador <osalvador@suse.de>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Jani Nikula <jani.nikula@intel.com>, Jan Kiszka <jan.kiszka@siemens.com>, 
	Kieran Bingham <kbingham@kernel.org>, Omar Sandoval <osandov@osandov.com>, 
	Caleb Kan <calebkan1106@gmail.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kasan-dev@googlegroups.com, dri-devel@lists.freedesktop.org, 
	kernel-team@cloudflare.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 771E61C0020
X-Stat-Signature: eanx8ssk7jbj6h7uto4qa5uutwx8tm4r
X-Rspam-User:
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797521538-623931
X-HE-Meta: U2FsdGVkX1+qRLAihkDNeiGVVIz+pxES2o7AEUY9BNcmNfrVGLXTAsMGobAJGFoJKLqberUIqGiPTMs9l4tzE5eqYEhbSDuW8ZrY9MZPH3/NaYYJMY9KKKwxtuSK1NTOw14tjyVCWyHTsOoGoWiaHZ3mYFwDKM6m484mpziwIiNqvbf6c7FIDet2aQ0HtyWRP1ZcrgWcALUzU2vdj4kxMslQNOuvd68JOqoXWiOQvfNBGFIW6OYjTl+unQJY2LvLei3azCdj2GLu2duDfbXSXHeSELWykX/p9lQxn7EuyQXaqowF1UpI20oOeAUoTkmH6bsuyuXIwDkN/XDY7kWQW+t3d5Px5kd1ddKwLQDfyzOTEsbauKoWbCK34cHGZ+y3Fkb8gphePm7pbD3/wcGsLgVTGGK2T23zGcV6zAvyJrxuCMCexBMX6JjOYSrZOWprIVTvEpFGDu5haUX2AwsJwHKvxp6s6s/wR3+//UNFYyatG/Ua5zjQWZMf3/dB4ePwxFWGh9L6eyd7HSroOTC3XCb65B8utG9mDNmXRAJNlKxsI1p41ie01rkFQmfHF7L0Q2CAfRs3V+eJ3ZhS/nCa/0kbA2e6CYo4dgdWcz9Vp0Rs41Ftjf5AIyIU/9mc7ueuR3sTsppu0ndVm3w1+SmNODq3hqQpECLPEznvFRDV5oC0QX8Ug9WuyD2tirnWHzPvo2FsX8mUzzMkDwRyGxssuBveLWlqArzUR6kr6xrnIMgAj33m2FpTSEtuukTuLYRz8GeWkzbV6w/frs6xwhm0qb0eHvObMaGSSPEIdmA491llav+yioG1iioEgWjNdwtTdm3/YVV/UElWZbrYyiyXpqvhYvIpBKx6QMugQmFHK05FY68ECGAxfkAbGOQS8im/RxTHwxyGgcy+URR/w1iXFAssYQ9MMKiptrkNVtMLHy6ATqYjPqek66ix+gAZvKwXxTPM8jzIOz5uTbG0fNy
 DgvMXvuK
 Gs7vHYIRah88QGi2Ip4nTHVNCz3ucoESGMz3w/h8TlhXMcAkAKr6HHKKAdiQjRaRkCJ7td0YeAW1YNfaPEnQW2KNpJ0lE0YioP7I+1+BC98f7YxmTc11F2mpoPycWJRx90EV9PraF+bpfBBOdBoS9cxiqyVaS+AUidqThc8bOyCQyHYjquPbd1Mln9v2TYGm9aXgCHOETHBlOWlZImxhf7N6LxHvHV4Edhdj83pu7UZXZ1H0VF9WBa3dNdnBNCymBxYB+g7iA4tFbQblSzAtGAagF/XVmxYdwVbQ6yADJ1hzASOt4PgtIl70AOB8lRwvMHQgUHBUoR2bGyuIjrjqTAYH8/P4Ti3hdvBccxImtcSKwhICLk4YYA6xlbPNDkfA+4xLEARng7NX7OMUKTn2zks3p5WNEODdJt2zfW/UYLhXV7tULj3P4l4hCmqf1y79mviFctCkHNoJL52BOkm/EM3shF5Qs9NuqTGdf5WE6/ICQQjn8pvuUXvoYRpUKlWOgPzWKYYPenz/PJ2AvFuGaawWrzjd9DLGDAmrrSz5JPxCyN/J1/bc645PtcA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 2:38=E2=80=AFPM Matt Fleming <matt@readmodwrite.com>=
 wrote:
>
> From: Matt Fleming <mfleming@cloudflare.com>
>
> On KASAN machines stack depot can exhaust stack_depot_max_pools. On
> 64-bit kernels, kernel and module text addresses can be losslessly
> stored as signed 32-bit offsets from _stext, thereby reducing the
> number of pools and saving memory.
>
> When every frame of a persistent record is within +/-2 GiB of _stext,
> store the 32-bit offsets in a new 'compressed_entries' union member and
> mark the record STACK_RECORD_COMPRESSED. Narrow 'size' to u16 and add a
> u16 'flags' field so the 32-byte header size is unchanged
> (CONFIG_STACKDEPOT_MAX_FRAMES is at most 256). A record with any frame
> that cannot be compressed keeps all its frames uncompressed.
>
> Evictable records (saved with STACK_DEPOT_FLAG_GET) are not compressed
> because those records always allocate the maximum size anyway and
> compressing frames doesn't shrink the allocation.
>
> The hash is still computed over the uncompressed frames, so identical
> traces deduplicate regardless of representation.
>
> Record sizes for common frame counts:
>
>   frames   uncompressed   compressed   reduction
>   ------   ------------   ----------   ---------
>        8           96 B         64 B       33.3%
>       16          160 B         96 B       40.0%
>       28          256 B        144 B       43.8%
>       32          288 B        160 B       44.4%
>       64          544 B        288 B       47.1%
>
> On production KASAN hosts this reduced the number of stack depot pools
> per 1000 stacks:
>
>   arch     uncompressed   compressed   saving
>   ------   ------------   ----------   ------
>   x86-64          15.80         9.25    41.5%
>   arm64           15.97        11.64    27.1%
>
> arm64 saves less because we run a lot of BPF programs whose code
> addresses can't be compressed.
>
> Suggested-by: Marco Elver <elver@google.com>
> Signed-off-by: Matt Fleming <mfleming@cloudflare.com>

Please address the Sashiko finding and the KMSAN nits below.

Reviewed-by: Alexander Potapenko <glider@google.com>


> @@ -833,9 +907,15 @@ EXPORT_SYMBOL_GPL(stack_depot_put);
>  void stack_depot_print(depot_stack_handle_t handle)
>  {
>         struct stack_record *stack =3D depot_print_fetch(handle);
> +       unsigned long frame;
>
> -       if (stack)
> -               stack_trace_print(stack->entries, stack->size, 0);
> +       if (!stack)
> +               return;
> +       for (unsigned int i =3D 0; i < stack->size; i++) {
> +               frame =3D depot_stack_entry(stack, i);
> +               kmsan_unpoison_memory(&frame, sizeof(frame));
> +               stack_trace_print(&frame, 1, 0);
> +       }

Nothing poisons `frame` between the loop iterations, so it's okay to
only call kmsan_unpoison_memory() once before the loop.

>  }
>  EXPORT_SYMBOL_GPL(stack_depot_print);
>
> @@ -843,9 +923,23 @@ int stack_depot_snprint(depot_stack_handle_t handle,=
 char *buf, size_t size,
>                        int spaces)
>  {
>         struct stack_record *stack =3D depot_print_fetch(handle);
> +       unsigned int generated, total =3D 0;
> +       unsigned long frame;
>
> -       return stack ? stack_trace_snprint(buf, size, stack->entries,
> -                                          stack->size, spaces) : 0;
> +       if (!stack)
> +               return 0;
> +       for (unsigned int i =3D 0; i < stack->size && size; i++) {
> +               frame =3D depot_stack_entry(stack, i);
> +               kmsan_unpoison_memory(&frame, sizeof(frame));

Ditto

