Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 004ED606A337
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 10:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MXA9b1SZ
Received: by kanga.kvack.org (Postfix)
	id 0A6866B05B0; Mon, 21 Dec 2026 05:14:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 07FA16B05B1; Mon, 21 Dec 2026 05:14:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EAF426B05B9; Mon, 21 Dec 2026 05:14:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C48526B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 05:14:02 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 8DE8514038B
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:14:01 +0000 (UTC)
X-FDA: 85567579482.25.B3DB7EC
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	by imf08.hostedemail.com (Postfix) with ESMTP id 9574F160013
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:13:59 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MXA9b1SZ;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf08.hostedemail.com: domain of wujianyue000@gmail.com designates 209.85.208.175 as permitted sender) smtp.mailfrom=wujianyue000@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797848039;
	b=G+wSbfMtlz3aaRnFvlt5+eIMBnVeORb82cUqYoGNGrd2zaNmr5Dhz+X5qjve0gvEbAY0hs
	2LPd6bKq8xMJilDT46oNLdyLscUDHRABlMn8AdY580IgI3QAsKuhVRFifsCTKaXCeNgWHK
	R1y6MIPKvR6+T8tU5dK9gehZbHfiVoE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797848039;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zvQ98fyWmEer91K6MBnEhAs3ZmwvCz9SBDnHCN11mpo=;
	b=4fONgYsZDq3/ozf0OIi5HNTmtvulgXtPjKV++Ab87pVjGGj2Twz8Vhp2ckMsM6I0tvPk00
	0jiMyz0Sa6u0ivU85xwaepu/dqswVs4yrVhEZy9D4I9y5kEWund8ESfYsDdk6pdFfTU3S7
	b7YUTGOw7mT9f5ro2jXbn7rNeLeJGQg=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MXA9b1SZ;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf08.hostedemail.com: domain of wujianyue000@gmail.com designates 209.85.208.175 as permitted sender) smtp.mailfrom=wujianyue000@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b04277e6f6so38065401fa.2
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:13:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797848038; cv=none;
        d=google.com; s=arc-20260327;
        b=JF/qtCpOzuw6syn1AgV4/7UYGGcnRMDiIdpPHhaVm4P7CUm8LdpTT3acxbH7TUb6L+
         LszFcN/VUyN+XWgXziJ5e0zz3f4O+pkXfKEiyWToXD5f5AtAr1SulDTjXadT3OuL9hIV
         dPxRPmJk9bYDf9uV+zB7Wg1ZrvN0+tTBJv0zFeK9DY0tLQ5mm5l2ztR4ouGXwLV7UWE8
         6qGl55aKls+lLEmFq7ACeKLxNkIlAqXy1pwzTWCf8f1tmhLHjUhPdWgsPjuR4Jnme2m0
         froqgV3/D5pgrcwTuc+SRIiM+Jg6JXNN8Axijl7bgLEmuJrTzGbr5iNof+u6MCcAt8fm
         +4pQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zvQ98fyWmEer91K6MBnEhAs3ZmwvCz9SBDnHCN11mpo=;
        fh=7LDO3sKLUFiaRyhcIymh7mTmZfwlUvvyiPRCPZTPDQo=;
        b=CfvjBY20IVUAPVMYS/7btElEze1OyU2LS03He6njf5t+I0wY0ZbyHSTRu7+ahaJM/I
         rhl8HfRya6G6FB2ukLJqyK6NX8xvLB3Nwdq2tBIkv/8tJklBU1BPF/L6LRqY+EBUaVjh
         klyUb/3ZRcgPkm+R4GSpX6i9h8cmIwI3ln7DhS6/z4T/KsbDX4Y0PzfZWWKM1j2VPn7I
         5Ej/OEzj3cnnWNt9YARaxLwB9+XQ3/PrCdNKJo/ii0hWSpV3pP9H6BKUtp2qoY4drSzF
         F/HgggzWkEHkZ7T4IB+0BOdF0RwyDHLnuBN9AzCjWK5/t5PtwtFfWViT4TnKWmWgxSod
         5HsQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848038; x=1798452838; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zvQ98fyWmEer91K6MBnEhAs3ZmwvCz9SBDnHCN11mpo=;
        b=MXA9b1SZu4CED8LgXZ+ww1jGYsWxa8jLmTFuSw/hTLZlhkeS+PVfo5nOLtWcBDdHul
         uH0Y2pv7EVHStLhMIaUGSaB7PLSM7P91Csbb2J+wDLu8CM2UkHcGYksSlA03IlFlZrvO
         j6lZVcQ2n3qZucapKBUKZMM229FEJ3jkdICv9YhL9tTV7K1HUc2SQ0Fdsz42/59s2tRe
         uJEBVOU/agBgbflPHJIj5s8RHTXhNR6H7VjShdkIHv1JoQdA3tZFGHzLzEL74K6MQ6d9
         4uAJaiiD8OtR/eKlwGDndqb33ZA5qMzUWm2gXA54I1POkxK3YsJQ2o7MT5L+Qk9A8HbR
         Mlgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848038; x=1798452838;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zvQ98fyWmEer91K6MBnEhAs3ZmwvCz9SBDnHCN11mpo=;
        b=O8Co0wZQAOblPHJrQ2524pY1pcOvhN1qC9+ulS1KzqfrHSAJvnAN0e8NmtoZ6ulXEr
         uxddqaYzYVqWG4eSlikLwjOfnp7URkT14DabI1gKk2o6QsZPtsV6GCpsuBvbJ//TUJgw
         8kBzgY3OWFUp0+oKoxn9zlpcuoPF2y3MtJnyV+648p9rtEl4D7sYX4kj3P7yseJArYx0
         ZHFaNASXfqEBfHIY/W0/ObyTQKqAcfznWJDpLCQRhCXDZ0ZZ6CQKWVFISJNIyvWKYuLD
         cJolPWevW7mrEIEp3GT3I+7/qpc/98TeFixPXtLh8PXCI1lElM0lvvAzWe9csd1QnJoV
         VgCg==
X-Forwarded-Encrypted: i=1; AL+hErEavFisprekapkUsNNwFEE9N0Q6/l/RudRHnLrIbjDxDBcpveXjGaCBeLqpXivtyDaY/H8USoOtIw==@kvack.org
X-Gm-Message-State: AB4q+uHMXvtyPvzOvl2HWMgHrk4cHlxpHz3GYENRwu45DVm1PX1nqxES
	mxHr/Q1gLi07mwamh5zhv+ExIIj/eAM5zTBZYjFuzYJMx24i2AKV4SjuUNEQiQ5oQGFg4xSXo0b
	w8Pq3up7WpvnlxGvFJp5HCMd8J4urzbg=
X-Gm-Gg: AZFdTZdWzd1HOozPXJynxpy9I9lCrlwzZFuVRlQAJb2U3ywiHCJV/zSGDJ7/RQhFCeT
	1/RbO+o7qwU7nUClVlBndfsI41/xfsYCbUX1uIqdLZ5rL0VUTviAY6PJDsZX0KLpdvNKKbeMECR
	bpAOfJD3n413e7vkp57bRkU7v++25RgcwLxBN59H/2gXWml7NRF5QeLlkx1ze9w9LADOuqOaic1
	q1qJZju1yi+nWQP1afp+XMsBOHMqdbwNVrlvXysRUmbBB4Pka9VGDfZaRjLcM7xl/6C8pE0AjrV
	xOIUIz9ZakPQw/XFiWUiPF1GdWHSNg/464TGSX/MNQUgLBAgWvtUqZgSt3OVS5ULzASKiKqQ7Fi
	gfC2zZKPG3I9caW1NYiCYJUrvBOMrZ99n6ucCGV7py2Yexd1erBhIULQLe9XEWMTAmn8GqbbVZs
	0HeSH0631cviM=
X-Received: by 2002:a05:6512:10d6:b0:5c3:a38e:cb0d with SMTP id
 2adb3069b0e04-5c580a69143mr1355580e87.58.1797848037504; Mon, 21 Dec 2026
 02:13:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261220064108.9457-1-wujianyue000@gmail.com> <CAGsJ_4xUEJp2Cz0iprEHgh3eZrGwPWKOu6jfqyCDc2+XBiyagA@mail.gmail.com>
In-Reply-To: <CAGsJ_4xUEJp2Cz0iprEHgh3eZrGwPWKOu6jfqyCDc2+XBiyagA@mail.gmail.com>
From: Jianyue Wu <wujianyue000@gmail.com>
Date: Mon, 21 Dec 2026 18:13:43 +0800
X-Gm-Features: Aa3M54o0MeIakhULIyWP-XjzbPMGcrAwqv3ZgMe_NNp__cwLWLxPqOVi8qo1AMY
Message-ID: <CAJxJ_jjNJGObJnVLMwy5rzvXrMdT11YW8cUZYKb9T9gM66OpWA@mail.gmail.com>
Subject: Re: [PATCH] mm/swap: skip swap areas without a block device for hibernation
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, linux-mm@kvack.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 6658do6oz6gc3onef5x3pd1dq96teq1r
X-Rspam-User:
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9574F160013
X-Rspamd-Server: rspam01
X-HE-Tag: 1797848039-957936
X-HE-Meta: U2FsdGVkX1/pwqO8TAwOPOZFIkaIgRylgqhZAFfl9blrcccOwXk1SxwaERZopTsKQm8LZ3/uDETmsypiq0rcExA4ZCurXdaHRN3DTCk4a+LS7yFYaVCOEjTKLtLWmKjxK+uIEnVXKdGN0M9avWoMZhFh1s2ziA1oXikm8SHAcK9fALJiB0FcG4VJFb9F3ggF2KrGGAmbLOTRQuv1hEMdDn9zweWrWm9m3YA8XOy793fKAZD9VsecSGL/ffA52hNbhwD9iT2jaWhtP7eO5T8dTC2Z/pv4OMPYLSRWTWJBUe4zvT3qMTZCWA4HcWUwP3qb7AkAqsNTXTuyY9WKGip7oHeqMgiPrHlNZs6M1s2h/rgO1FSg5iKY+hk1D1sp4ZbT0X9Tp6ykBhHPRMaY7yzMOzSnaJr1fs8whXy0r6YPFjC9nwJc/FzRjfo/LVy5JulSynevEyoRrhsXPhYsb3AhfJMIIlsbRwPk6jglBA209qs68QKAsWKZlXEoJsZDFUgGilsXC66LpEqr0mWocdQ48MOWi9OqnCHCPkoZu3TcCQdsz/WxxGdC+mrokpzulBCHpwOQFjFZnNuHj8dgbB2Ur1wskGepZYTOc884CfNMMVE33JKHofld3vSAjxIKkbaQy/6AJcW7TVIPB5OzlH7lH9ZIiamwrxR2mv3CJujfA3Xkfrh6n7ArJkvDqI2TIwJL5PsLPFimf6W51iQrN2VwryJoIrJ2hSmXjvYDr+k4bjF67EE4UrgO7Oqv9GcfXB/VMXoAPUpsOwm6Zspuj9JoOEEUheaHzhddF3UOAoW8ZkK8K4FmfcrV/975PUMYszo4SaBkIwPpK5WtmaHW4n9660XBgFsswlOKL0JlunYEb0NwIO8HUWSasCmaHqRXqh2CBrLN0gsb2OxF+LKSNaJveiAdvFJNyHHMecIDaSs6vZ8SuWgQSsRLa++vffQuMmJ146AVlTnAfGZurEDW/7n
 9Rxntajf
 +VPereNiMA8fw8Ge1e+DQhx66c4V291tV1/ub0gSP5P7Ll5cWvpECAxykv04vOy5C83rF01B4unfHCKBO70GDJhOfdF8zgwuYaa+/lQbngm3qKTocp/i4uwqDjtIrmoo3WqPXRNxa97INbsbIFXNiOfsX7vVUNsnbDQv8+e0ItrQAn9TPSR/DlDSKSFlzvIVjbI4HnJa9rDiF3Du5fh0w3Q5KSojgn+/6B0eh3VPveY4OYuUbPX9mtEhuZo1s8Ein44UYbVMGZgo3h0euMWX8ghfg0//b1UCnAJFNdGfPd5GAQhV4vVBGrdKNHw6uWauU04cTqhH1RdUzzFeQh9HTpAO1RjKbOb2RFhDQkEKCYO6hD/aY0ju97v5avyiyMcmcsZZvhTx1ddrouNP1kJUmUgejyaZVosIhW65i14h0jzTcTUg936asg93xrUdxIFtBONdeqZrE6tr0QvP0eIAOhyVEoLlKw7s8g+NEXU5vSzgIDlCthHDserZ5OXAsxulhpZDTCuHIHRzZGwRpk5JS/6RfqCKWZn0hRCVwvGGLBvCYQr+c3AxNe/TS0mlhr9t0XDWHYaGBu5L9stbVZGYmtPUPdW+w7v6gMGGfYPoMMdc+NJJeoW3cu3f30Wear7Aisb3SY6u1pSjZS6KoVrEg3LzVSMhpJN5xgwQBOgnI8Q+ycilcBsSpBjZDY9/GdVKnjRqg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 6:49=E2=80=AFAM Barry Song <baohua@kernel.org> wrot=
e:
>
> On Sun, Dec 20, 2026 at 2:41=E2=80=AFPM Jianyue Wu <wujianyue000@gmail.co=
m> wrote:
> >
> > Attempting to hibernate a system with an active swapfile on a network
> > filesystem (such as NFS or SMB) crashes the kernel with a NULL pointer
> > dereference.
> >
> > Network-backed swapfiles have no underlying block device, so
> > claim_swapfile() leaves sis->bdev as NULL. Both find_first_swap() and
> > __find_hibernation_swap_type() dereference sis->bdev->bd_dev for every
> > SWP_WRITEOK swap area. With an active NFSv4 swapfile on an unpatched
> > kernel, automatic hibernation crashes in find_first_swap() and
> > SNAPSHOT_SET_SWAP_AREA crashes in __find_hibernation_swap_type() when
> > the NFS swapfile precedes a valid block swap device:
> >
> >   BUG: kernel NULL pointer dereference, address: 0000000000000034
> >   RIP: 0010:find_first_swap+0x64/0x80
> >
> >   BUG: kernel NULL pointer dereference, address: 0000000000000034
> >   RIP: 0010:__find_hibernation_swap_type.part.0+0x2e/0x70
> >
> > Skip active swap areas with sis->bdev =3D=3D NULL in both lookup helper=
s.
> > Regular swapfiles on block-backed filesystems remain eligible because
> > their sis->bdev is non-NULL.
> >
> > Verified with an in-kernel loopback NFSv4 swapfile:
> > - NFS swapfile only: automatic test_resume returns -ENODEV without oops=
.
> > - NFS swapfile before /dev/vda: SNAPSHOT_SET_SWAP_AREA succeeds on
> >   /dev/vda, and automatic test_resume skips the NFS swapfile and comple=
tes
> >   snapshot write and restore on /dev/vda.
> >
> > Fixes: 21bd900572f3 ("mm: split swap_type_of")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
> > ---
>
> Reviewed-by: Barry Song <baohua@kernel.org>
>
> I'm also curious what would happen if the hibernation device were
> zram, which is a block device but not persistent storage.

Hello Barry,

Thanks for the comments.

claim_swapfile() sets a non-NULL sis->bdev for zram, so it does not
trigger this NULL pointer dereference.

However, hibernation does not check whether a block device is persistent.
If hibernation selects zram as the target device, it writes the image
into RAM. Even with a zram backing device, zram_write_page() stores new
writes in RAM and the slot table is lost on power off. The write can fail
under memory pressure, or finish and lose the image after power off. This
is existing behavior before this patch.

The block layer has no flag for non-persistent devices. We cannot reuse
BLK_FEAT_SYNCHRONOUS because persistent pmem and btt devices also set it.
Can we add a new BLK_FEAT_NON_PERSISTENT flag in a separate follow-up?
zram, brd, and null_blk can set it so hibernation does not pick them as
the image target. Hibernation can then use another persistent swap device
if one exists, or fail cleanly instead of losing the image.

Thanks,
Jianyue

