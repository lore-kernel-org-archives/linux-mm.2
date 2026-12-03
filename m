Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 03D9E606A683
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 12:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Mg6QX/wz
Received: by kanga.kvack.org (Postfix)
	id 0D09C6B05B3; Thu,  3 Dec 2026 07:37:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0A8F16B05C8; Thu,  3 Dec 2026 07:37:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB3A06B05C9; Thu,  3 Dec 2026 07:37:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B54AE6B05B3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:37:39 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 33398804A6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:37:39 +0000 (UTC)
X-FDA: 85502623038.23.5212388
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	by imf04.hostedemail.com (Postfix) with ESMTP id 4F33A40002
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:37:36 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="Mg6QX/wz";
	spf=pass (imf04.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.43 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796301457;
	b=VgWn9hGY8+HIJ42lkr2mlHqNzhn+Tqu4jvHkibjQbHjutWxOmiINZY+cTMUdebhPTT/MkE
	yPj5Mvhuj9+6CbEsbnwUWlpuGB/SIRTRWIiXPJZc7hWw/rANBfFV+uHAkZoK8cH64d/uHt
	0+wCGbLAoWf6UxLFQni3l2WjpPYbE6E=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796301457;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E4IoF+kXJiOwNtMOzXK/1CxoJ+JRYqRAF7v1RoNTQ5s=;
	b=V0sbfzuqxAXX7ZrlbFOK5EcWMfqaiuUwqdL/kjZLFKXoqz+9wwrqbynTEoRkEMEtPch9JN
	LnDnvGvMqKLkzHHkS56L2m81qpRK3usNgBeEMmk32vMR9eRsfVOxahZOvF8E37Tl2w9KQN
	MbsBaqbH7mAQjKzf7Edb51KSXH2N9wk=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="Mg6QX/wz";
	spf=pass (imf04.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.43 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-862a5b64755so7671602a34.2
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 04:37:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796301455; cv=none;
        d=google.com; s=arc-20260327;
        b=AkgWlXhq+vs/x/KOTuINsHOwT8ooXZgsjaYFaDdfqWJ3QtCA0vMp2RgDXBWkmk/j64
         ObjIzTqEy/uf3iKXwXFt95FZzJyGOl0Ew/IjaOZo6aTWsSmGN6MQU6KjSz5qjNvBrzNE
         rPfwH9fr2K1Omz9E4AF8yBorlsNb5p4hMnFEvsR2czp20gnrBSoZgjNIun/K6W8WSPI2
         uM0p8RD8GOa/XHYsVb37kPEcqWwwNifhJr7+XToGnPwb9nmiWKJhg8XUQroykdB8gzrb
         Nd5hEuNZji2tVTqRTMeiwgnUlr+J6oXLfJbnPVDOlt3CroJ8x5Z2LA6ogbKFJmNulkfe
         8xCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=E4IoF+kXJiOwNtMOzXK/1CxoJ+JRYqRAF7v1RoNTQ5s=;
        fh=Fv7+RwPIdy2XYKG4zjMsX0fW+qN9IcKlUNIwb9fXHkU=;
        b=Mhl305fbCt8/mTkn3sSZ00eC5zWgw+IxpwRRd99vATWSjzNtq9oeMZrFgPjA36ulpM
         sGzqvvCkHQt5zPI38saA6l8ACJrZ9qAntydCrDk1z1yHtKtqWAlrkLVOjz/B2N6lVwGm
         a7tS/+i5/JsXoWAOloBNpZmGx8wwL1JTkdAIyYHpwcuMCOY8wzeVLD4nZqnWsWKT11zJ
         LHK/8chZi+YAGdtOikb+eJBeZ6Mex+zvBTMQBbPtuSZk/THUvDQaUKPobIS5PuhzCH1E
         0zQgZkhBR0nnIS6HKMABb5eCl4W60+Khgh4m08DO7+uBZehJhj7btx9qMTOzbX98Bl/E
         dI+g==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796301455; x=1796906255; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E4IoF+kXJiOwNtMOzXK/1CxoJ+JRYqRAF7v1RoNTQ5s=;
        b=Mg6QX/wzDMCV0IsGkbc4b6JNTwNQZAmp/eYCXlTjTpa8sp/bigFWnuyROwb3dEi/iH
         I0LUBcchUeFJdLJf/jyT06h5lEJklJGifsNxCC/JU0f07lFXsmO7vFmkOHAauaSB+EP5
         Jpx09AbhJThi8VTkiJ2kA8admpum3PwZNhD5oY7CQhRiHLRdaEcFbca2ufXbsyZ9Wf/l
         6QAcqNqBds5BdwElkQTiC/OCmbmej5e8GFXC9icN2owbiZgdstx67bwjY27Ia+nVJhQN
         Ljm1HtlylLzBXMRfolu44CL5x/DOGsK9fl//0BqoQnxr9qoreutTdOeKt+M4gIkc4Buf
         UVdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301455; x=1796906255;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E4IoF+kXJiOwNtMOzXK/1CxoJ+JRYqRAF7v1RoNTQ5s=;
        b=B9C2MJwbpVsxj05gV5NWtfjjd7m+ikYJgS1F1ogl+Ufb0U2CySi5zdKr4Uf/vFXJ53
         8nJ10ckFOmDvQsMjaZ0Gb75W5nV8kk+h5nKOgX55d6C4Uc7ey+IW/hZFJlODfmPKFeVE
         Pv/t22UPjaesV/XzxjqrjWv+z0onlsRhTctviaV8RFKK10JMETtGhc+SskZYqjNDNg/Z
         cI/A8O5x71XoSPAsi0U2dTpcsixM1eJKXMlvk5RoUxJPW6FD/AkGY+mMyfjvhMX39Gmj
         1SegPmkn4ZE7E95IQVkePM0OG4c2C/P1bi1UbqB7RZ3QWGDbkwOVvT6y17aTjEcyDHh6
         PcLw==
X-Forwarded-Encrypted: i=1; AL+hErHtNc5zriSDZkIMVYO7WP2cv9n3WuiNz4IeIKHvLXhsyKdbKzRbZHXmKEU06lvKUczgSXaontPp9A==@kvack.org
X-Gm-Message-State: APuU4Z94j/0PQflXo5LM6LunICXr8Sh+lJrdysiFOnexBg1zBcZSVjwo
	k6pLEfQzpddmVx+ODKNvuafVktjIPcNPuNTdjY8glINVZcA0zFmXbO/6JpcnTxtQR3u8FrkhHBx
	lx93NIq1NlYkODbQukVqkwcSO1+ioGFhrcGFINLvNaw==
X-Gm-Gg: AZFdTZcddUJ37rUVSzPYyPLi/p9Htl8z7SbxvhqWlqV3igHCWyna1Dptcvp6loHnr/X
	XWNnPhC4bomRIqdl/hPccT8JJ5g/M9cyHWXcTpGZF4GV/dsbrVe4hUx0/XTZ0rQboz++qP4ga3i
	fWCCQb/8Ibr1c0BYJPUOy2qmU8LGQde0ZqdC4R0ynpS1NolUdmdYs+8OozuQTsFVPNVYjmQFsZu
	K1z89XCcjKj4zfOaa7QOc37DPYncTFmHiKvrCpWlpQ1almtNzqwt/QTz2DgfJ4YbGE6Gw3mxAxC
	x00FkcOlc9VksI4gYfZnVr3c8y1TzPeANPTbUl/6iM/ZH0MVtjc53dWGKYm+Pvhn2xdjogZksqL
	UX/v4xd2adc6OKgPif0dtXtF1uuAQvn2dfWJB54UMUpnP
X-Received: by 2002:a05:6820:a510:10b0:6f7:b0e0:63c3 with SMTP id
 006d021491bc7-71b3963c8fcmr25482186eaf.86.1796301454887; Thu, 03 Dec 2026
 04:37:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261112104149.38589-1-cuiyunhui@bytedance.com>
 <20261112104149.38589-3-cuiyunhui@bytedance.com> <20261112120248.5c8265e2@pumpkin>
In-Reply-To: <20261112120248.5c8265e2@pumpkin>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Thu, 3 Dec 2026 20:37:19 +0800
X-Gm-Features: Aa3M54qbBZk71V83Jj3YVDOw8hblWK5Kf0VurdnZnLULpdPhuRXCkt7qI3V89hI
Message-ID: <CAEEQ3wkJijB8uV-i92ek6vaZZ4TTfpbUYJbSqx-=m-NPaNTeHg@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v10 2/9] riscv: add infrastructure for
 preemptible this_cpu operations
To: David Laight <david.laight.linux@gmail.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, 
	puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, 
	jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com, 
	thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk, 
	rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com, 
	debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com, 
	menglong8.dong@gmail.com, cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, 
	atishp@rivosinc.com, apatel@ventanamicro.com, arnd@arndb.de, 
	nathan@kernel.org, nick.desaulniers+lkml@gmail.com, morbo@google.com, 
	justinstitt@google.com, qingfang.deng@siflower.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-arch@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: hrxrqhwnohxi9r1penqy8ygfwhdb1npr
X-Rspamd-Queue-Id: 4F33A40002
X-HE-Tag: 1796301456-918129
X-HE-Meta: U2FsdGVkX1/sX/uSvvY8oWb8tvjx8mW5Mg/etqdrWR5lBTg/9wJGuTC6DyRYKa+6CZFabaaSmvCld5Ir12OrjMRPn5WQk6wXOyVKoxo6y0/T2JbfzEBm86AJ56M88oCN/IdrOYeAswh+122B/gmfex4zG1mtXX+Mz/TFJYlHs1KLbX+2cz15Nxg8YwAegzIXENuL+bPZKYwhgKJdvSceMfbv5lPFpldrY1iK2okQFtLKME8JNSw/rqmb9DamFpU6oE/Ly1ZXoZQJiLZFpBUdkpvbuN6M/hztCQxQlwAvVtgyGB1orb3QR1Kp1YTIT5UAfib8eIxwZQLwWDXCfGTutH9aq6X4aG9UH4jhOb+2VzNEtRCsohAvbnsnIZ9z6cDsbomjpoAM3uWYyr/e1MZORkL2coXKSP/zrRQaWBhJ+5Zhp4qkURCHmLDxS7hSZvLXljtqNIw8Qfu/MQ7PYLJvlvLEHTeZCObIB37lxem3Z2JfKQz93nsdfjhSNbvO/D5uomcDMdyTkndcYOabpdDGkd7T5/zLWD9rwA1wRHeLGHiBFdkzdaaQPebPayiVh6Am/GM/N2zK4gBb7Zk/XZyuwWdSZKux1bQP61exMWu47O12Yjuu1g/YAY/0XwnlFeHi3H8eqgh6EQmoBSdmRqUWBMadWKu/KibursFuUfzj94iCE2OponJlPHGkcfhE4uQGi3b6qPDo89NliKJ2dSP/oUIPxzJDcMNTOP22M4Vo2HPMMFXZ8izXpCzdx6XCRywXvcACLlkDTcRhjmB+KPq7Jp9URFhyHLNQtm1UA43/qn1NaiHFmh0QcRGKF4q4IbSa3nPdzpcYZlBfcoY2WfSxdCvMnFNIherRaa+ZoWiJ+48NCUVhezeVU28EQ2CnxqXpxFc0tSsY2QK6Pdz5AyzUrTHNNnFpOCDQjMo9gJi6fQKiuvMOMvJbhPjBIYzb8Wq5aXDFEksbU0+jHhVT2KN
 YZxILIm+
 Dtp0vFmg43KA+TdmTtAJdy1g+9JxT2bJuIt+YZH9N5975X5zGdHXjM7nizhKm5zyS39lnx5VkAndRDZ9CqofHaHO28tNyzmKH9uTWBF0ggbOIaDhBqHsnmCg2wryAXlP30cYcoIA79biqbWWLZxsyCxp2/cgO3elE2jrtv4P/wNyxbVuaYAqN/sHsEv8osfxz/tNLuUJOlBU1ld81Gn3tMZTmwduT9ooQC6ZY3TuHNWM0weZej9uf7vdbDdp3JhPrx/6coepAb7j5bqQfIsfuxICPQYssq9QTfL0BCmg0pEnwcBIwsZGynP4D9d4LZODpZ/YQ5bvEVS4oZn40OGOqi5ej/Y1V3ULPY7Fh+3evPIv+QPaKyfyGTXYuMbBznGQoXjdHuUo2hXaPAb03Qp+evjRn5qrAqW/AyQBmzZaV8pKk9vYAAXZr9MQIU55+E5tlo7FnAzGVV+XeHW517uJb5setPJn4V3mTNjp7IRfWw+RqDG6LA/MynVJ/hETvLdzLLWyAcoYm41L2R+cNCR12H2XdCm6pgYjNsq7fcbUvXsmfIM7KoxKzHJYfwDnUsx0BrhHvroWubcrblUKa4j4HXgKSxtBgrYcwVovWVLgTEBvXDwPtB0Z8BFEqyxP0NW19WdlCr9dCNKTiMtxjs1RDbBLj5g2Uqo/Glv/QC/llKtVm5BfSc50n8pVnrw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

On Thu, Nov 12, 2026 at 8:03=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Thu, 12 Nov 2026 18:41:42 +0800
> Yunhui Cui <cuiyunhui@bytedance.com> wrote:
>
> > +/*
> > + * Mark a region where the per-CPU offset and address registers may ne=
ed to
> > + * be rewritten by exception return after migration.  The three regist=
ers
> > + * must remain distinct for the whole region.
> > + */
> > +#define __PCPU_GPRS_BEGIN                                            \
> > +     __DEFINE_ASM_GPR_NUMS                                           \
> > +     __PCPU_GPRS_ASSERT_DISTINCT                                     \
> > +     "li %[off], " __PCPU_GPRS_VALUE "\n"                            \
> > +     "sh %[off], %[gprs]\n"                                          \
> > +     REG_L " %[off], %[pcpu_offset]\n"                               \
> > +     "add %[addr], %[pcp], %[off]\n"
> > +
> > +#define __PCPU_GPRS_END                                               =
       \
> > +     "sh zero, %[gprs]\n"
>
> Those are quite nasty with all the hidden variable names.
> It wouldn't do any harm to pass the names though.

Thanks for the suggestion, David. I'll update this in the next revision.

Thanks,
Yunhui

>
> David

