Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 520D2606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 18:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B/1U30Zs
Received: by kanga.kvack.org (Postfix)
	id 396156B05B0; Sun, 20 Dec 2026 13:40:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 348256B05B1; Sun, 20 Dec 2026 13:40:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 236C56B05B2; Sun, 20 Dec 2026 13:40:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9E8036B05B0
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 13:40:15 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 72CD0A113A
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 18:40:13 +0000 (UTC)
X-FDA: 85565226306.11.544D42F
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	by imf08.hostedemail.com (Postfix) with ESMTP id 7206016000C
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 18:40:11 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="B/1U30Zs";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.221.180 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797792011;
	b=iCushlvhR12Wk1YtjD8us/YAQ6D3GU4xSlpSJUBo6HXdEv2ChK0oId0vgLiT7cveHSE0xo
	kE2wuc01ybkb2bmavAA0116AD1cqGBGaAuZsXLXJQx9vSbTryNNI87U3/3rsX2Q5ouM/Cp
	4pP7xiSbb+yC8UqAl1Q6DLMtoL1ipaE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797792011;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mfG5pPOyZfp+hmw7ojOz/aIBlAdRvg3j0pd7dyoj+yQ=;
	b=JTEoF6A91YwqEOWE+VXAmFu2ljjeuJ09H03IZkGJrEKNNzen2m1QtkPyn3ZoXL8slZ8YQh
	5gIdJ40Ye8hgFM1jlBcU2ZHcHVyR2PKxqRCXzbp7JJ3kNPOk8+g95iOCs+EMNQrnFR/Biy
	ZMP1tQAi02Qe9R2EyvhZaYViKNSTRZg=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="B/1U30Zs";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.221.180 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f1d313e901so710787e0c.3
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 10:40:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797792010; cv=none;
        d=google.com; s=arc-20260327;
        b=GaU97ZKh6XQF1UhWnhJJ8gMi1q8cgpx+CBecJ3NWFy49SMUqRdkzedK5afC3Szzwua
         06gQvYO1XMVSYtYwveZQN3DDOZBEeJmtmI8Ys5lNz+WjmFGUv9xOrINVexoH64SbXZZf
         vU25WZOUi6dwLz1otAVXeL+15GodHUW76lf/ON2zM6KVU3duqcK6ztQErvgTsCORzHjQ
         xB0YVxDWco1S/LgOXwGEIBj0gbC9f0DWaCWiz8BShX5wP2QmHquPXsXdqyQ0OMQIxkL2
         UucZdo3nzB0KNly9LPs+qKWKFPIOQDSOcIXPBs2zQBb4XvEUnSGM80+ISe924XYmMPAM
         lbgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mfG5pPOyZfp+hmw7ojOz/aIBlAdRvg3j0pd7dyoj+yQ=;
        fh=DzlwKrG43/1y+94z5w9+2E8HH0e5yhUanAJtfDsUvbE=;
        b=CDASiCSA+SHC2KsEGNiNPvxYQWlKwGzcxop42NS18vRZR1tKrB2eeqMUEz0O8WZWio
         haRz+7yWzE9AdEF5zSztwRCS+GuYZQGC2EMwi4JqEZwGi9a12w4qgxGsUjJtTgqJ1dnr
         zQVtxrFyxz+xFzM+zR9jPmQ6nLDaTwId1bL3PFmrRvpL+hDpqxggSnYZ8HX2aB0HHSs0
         Kkh7e8k2S5fH5wn/OgKhGJu+M9KW6SNojXCSqeIplkSMyCLWXZbgztnmFOAqqkfS6/6a
         1PirK9XYohfrWBIPW7xTvAd8YwJL3pHq3oVm7TiQG87O+mV4+tWkxnQKC5vdT9/JMRBr
         PLrA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797792010; x=1798396810; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mfG5pPOyZfp+hmw7ojOz/aIBlAdRvg3j0pd7dyoj+yQ=;
        b=B/1U30ZsNIY0HNfbI9ylZOK3nPnVcTOoWwMt6Th1XsF7mFaC9jC37ocj6274CUTp6o
         9mC4+4tiCuQkQ7Yjnh/JucPAc57i0N3MER5QATe29irnere7VGl3UQCpN2t6nNbN9ct0
         BCneKMLgHxhFvM0jIVhSZyXL8q2j/uf8pX/Y7Fs5TG7IQ41GZqvZF4QFDybn4HHuxihP
         BsBeas3s6uQIXv4EiiWpvAxJYw5U3oMLlhQtLq2oSMhNW1cdpCiSPRg4gzkzeezj2Pcr
         zCHvhMvewjQ1vX4Of1lMbRVk42tV4hC57ITQisSXCyhGxlry+dKRkYmj0eqUk9Xfnm0D
         PSgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797792010; x=1798396810;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mfG5pPOyZfp+hmw7ojOz/aIBlAdRvg3j0pd7dyoj+yQ=;
        b=lQXDdoVn8t5QE3b8QkkA9Abav66Gshzp+yj15wbDSkG1Pssb7BbM8PhXD/Ai6wFPEu
         K3TcP2iKEDVtujuhNSpuSwE2RgBR1IA7bR2BtpOfqUeItphXbzvS2zJ21ZBn6aSODK5d
         NNUF/TUU2qlk0tgJ5YygVuM6StKzgEmOKklRZprlpdKJW6IjuZyV1EH4WNBCkQ0mCLMS
         z1nVJKO/HI2T2o/MOCnLZtoywv5uMXs4oYrH2QWBmuxSjb3aUO43IEolVR3n0r8HFtTB
         UVJgWIFsl9CzzdQCM4ljxI1GS/macxs2lPMEyvIi9OSIAJdYCb6nsqFkh2QTnf4D+WSS
         CoYA==
X-Forwarded-Encrypted: i=1; AL+hErEAbLnBGIhJ6PNzkTP1MDw3oogYbssJyRIuy1/ofh8CgyTia/IirDEsFpo1tRa+2M3bnHUiVi4fIg==@kvack.org
X-Gm-Message-State: AB4q+uF4GnOT5coHF/i/6jq/fc47vWevr/Eg75Ry8NFIaO9glC6xUIqr
	H5WZABbpyrSQO+gr+0qJiYh/FqDjvAcd6vxLp5KwD9+hS6vFaYlBu+sp3N7NtzJ6S6t5fn8INGn
	J0qx2CeINgb0gDVlqlKG75P11MXgJMIM=
X-Gm-Gg: AZFdTZeKZwnAt6kvxXie2MZPTVF/bsImFmTvumWEuhu7HygX8qG0tX7mFTHEq0YbIDE
	tFbdC2vvAHzDR5mISrs7KqaeS/RX1z+SK/rLeBCBiGAQFwg2Ts8qsL5KqP6sw8/+5xscqXoZ4Yh
	VUmhb5SBoS7iPVRmNs8+BsNMl4U+kJ0no40ln6qJFHBWYY+J3cemFvRBPaHgYKzfrMAlkGMdtku
	Cu4u59ZqkkmIrR7xBv6KKD4WskRONxI1zMLwYtaSiSZ+gL6ZhACcGDBNh60sY8NTsQEZE3wtJnW
	EErlSnPnlyCY0+IpN42KbLayt3ag5tfdrSBh392mXLcvxc55/YhkpHf+JtObCYMTmxvXeV5FLPG
	VqUYdrE8kmgtWDKbmSkW2ykgdsYNxoTzs60BtBAft22bREZ1S54PnSooXYvPp0whS1bPKBSrViw
	zGS0bi4vUtXrDz2g==
X-Received: by 2002:a05:6122:2893:b0:5f1:cb48:3f54 with SMTP id
 71dfb90a1353d-5f1d9f08318mr1268736e0c.16.1797792010595; Sun, 20 Dec 2026
 10:40:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261220064108.9457-1-wujianyue000@gmail.com>
In-Reply-To: <20261220064108.9457-1-wujianyue000@gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Mon, 21 Dec 2026 02:39:33 +0800
X-Gm-Features: Aa3M54pvu4cqoWwEshn7kDkt0Zbswillgtgf-wGcl_Q-rM989vw9nIiVxpLOy5I
Message-ID: <CAMgjq7C+5F+GOk238r8gOpPaUJ_xqSGFYzZsAd058iEvNQd_og@mail.gmail.com>
Subject: Re: [PATCH] mm/swap: skip swap areas without a block device for hibernation
To: Jianyue Wu <wujianyue000@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, linux-mm@kvack.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: g37zqbakowgfyogcog53b3mpn3hbcy7f
X-Rspamd-Queue-Id: 7206016000C
X-HE-Tag: 1797792011-688189
X-HE-Meta: U2FsdGVkX1+6HthYbbNuBOlhVswJJEpgJnvTMMe39sL+cKy1pOocSHvenncQYEY8z5rxUcJSjL42LBsz5PRi8d6ADamm00S1wwpzTfITRb+N0Zqy4qWB5DlhKKz+d8SSUjnEZ6QYHmwR2M1bahpXJxmEWNifqGhmZm8XPceuoHr9hPzHkIKsg2tAkN19duzTnewXxOaxPBqmXlcmezII6CkLd+CUwu/ClzO1qp6jadTLohsjxetrfvjg/J/xpUvRGVW7CM9HMyk9KRGlXXtLr4Oya0ULU+QDu7VbvijVzj0Ya3G/Tcmmcmf15VPvZhPpK59OLBFEG/F9dlLDy4HVVz7IrdQid0NOzLfpUfMS25UOCxNOlI4iki5Q+CMRU8hhThCLOfZJZ/R9TMbyKQ8ptFyTH+FjLI3/LE40lpT3Ix9f06S2VRtFZwjFwutIaMmegAZS3XgxKPOwSKFu7y0qJF4VWGW+foEFkzBC0RwUq3sjeo96VrIz2OqI9HNBFy/Xl7sKybImXF15KJGBcq+N8BRrTOhwHYZTaIc8umaUq6fiHN8IXRJErURJF/YA4VrQsaiP71ZuuEsbSdj7MIxQJ+H7vrm7ILY1Sa7R4GPAAan0kAV2aLo6iz1Jby+nhb330J2u8rmaNZJ4P/v1BABIbU5/6h8IY1PHC28949VavjgXo1KRDOW7+Fz0VDvnbFJAKnxYCxRMlAWoQl+YsRCfN/9bnhIwr+E2qB/7OpmWkg0dLfdf5YMMtOdLoFNyJj9JPTE9+ZvCyyAkiJdTFdD8HLoUvYBKsQhAdPslWK3dT05tMdALO3DAJlFH0JvOhucZN3sfynhiLpt/qtSee9J5uQtc6MziN3ZROH2B2FIR79VUjMQLek///7BPCD42Pu2zFhftPKour41h2LtmI3jsQPL0TV4UmgMSG2UTut1ufGZIlXJD/6FHIYqLuzXEgzRjpi2MlQCkl8N2blw4MKz
 uLxXrzU4
 sWfAjChFHiKifvutx4Bggy+M7ahbFnSGJGSu+n2rQjPZYuCPVTiO0RuQkQubAvfHxrff7m7IYZ9T3t2nL1g9iQD0uWEIpcDWmt1pd2c8XM9TgA756FPObcGaPl4n9+DxXISKRIav5jYKNoNd0WWiww9+82DNyMmgvmw1XBkDvADixyY/7ZE2omikAg/PoRF1gMPZ/2pejUL2B2Bk/zTHznmJwVOpuHafytLjOyy07pr/n9ZMpRZ3IoyAl6Jxan5WO8Rn55ZoIiqT9CPc0xPozL11wLaSf8vofkdXQbcvPddFU7lX5JpAqBjbiEVbd72T2P/4Zon9lgtmQLDtgyRIQfhfBMPnBtHUGiW3Oa9QXw309KATECuIY6ePzLJ2DpGweu5G6gv8Ity7n5TUTr2vqv3BX6/6/JMk1fIfULNjWhg6c/+v5Yoo/hFcod+S40ZIrz/jYV6OgSdWFEQU5d9ES+3glJzYRyO0c8ynpxE6DayEL6BEAO7kfruNgpMyeVE6BFj8x4uWMuqCd4cWjQ+hWxSvTpAR6ZluZ22jDYS/0XkzudCeEaOz1MO13kbd1wteUkT6cVNbR2We4pyhjLmxLuwjBoShXbad5UMcJKI/Qe0qQl2/OO9O4wGrkcvs/yQ8rIQgbbWCqJz8auRM800n/awsXb97+8aY/ZK0E7y+bzDjy5hVymVVzxAaYa8sPA5PVNMQx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 2:41=E2=80=AFPM Jianyue Wu <wujianyue000@gmail.com>=
 wrote:
>
> Attempting to hibernate a system with an active swapfile on a network
> filesystem (such as NFS or SMB) crashes the kernel with a NULL pointer
> dereference.
>
> Network-backed swapfiles have no underlying block device, so
> claim_swapfile() leaves sis->bdev as NULL. Both find_first_swap() and
> __find_hibernation_swap_type() dereference sis->bdev->bd_dev for every
> SWP_WRITEOK swap area. With an active NFSv4 swapfile on an unpatched
> kernel, automatic hibernation crashes in find_first_swap() and
> SNAPSHOT_SET_SWAP_AREA crashes in __find_hibernation_swap_type() when
> the NFS swapfile precedes a valid block swap device:
>
>   BUG: kernel NULL pointer dereference, address: 0000000000000034
>   RIP: 0010:find_first_swap+0x64/0x80
>
>   BUG: kernel NULL pointer dereference, address: 0000000000000034
>   RIP: 0010:__find_hibernation_swap_type.part.0+0x2e/0x70
>
> Skip active swap areas with sis->bdev =3D=3D NULL in both lookup helpers.
> Regular swapfiles on block-backed filesystems remain eligible because
> their sis->bdev is non-NULL.
>
> Verified with an in-kernel loopback NFSv4 swapfile:
> - NFS swapfile only: automatic test_resume returns -ENODEV without oops.
> - NFS swapfile before /dev/vda: SNAPSHOT_SET_SWAP_AREA succeeds on
>   /dev/vda, and automatic test_resume skips the NFS swapfile and complete=
s
>   snapshot write and restore on /dev/vda.
>
> Fixes: 21bd900572f3 ("mm: split swap_type_of")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
> ---
>  mm/swapfile.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 697ee88f7010..b3dfe68d81f7 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -2308,7 +2308,7 @@ static int __find_hibernation_swap_type(dev_t devic=
e, sector_t offset)
>         for (type =3D 0; type < nr_swapfiles; type++) {
>                 struct swap_info_struct *sis =3D swap_info[type];
>
> -               if (!(sis->flags & SWP_WRITEOK))
> +               if (!(sis->flags & SWP_WRITEOK) || !sis->bdev)
>                         continue;
>
>                 if (device =3D=3D sis->bdev->bd_dev) {
> @@ -2495,7 +2495,7 @@ int find_first_swap(dev_t *device)
>         for (type =3D 0; type < nr_swapfiles; type++) {
>                 struct swap_info_struct *sis =3D swap_info[type];
>
> -               if (!(sis->flags & SWP_WRITEOK))
> +               if (!(sis->flags & SWP_WRITEOK) || !sis->bdev)
>                         continue;
>                 *device =3D sis->bdev->bd_dev;
>                 spin_unlock(&swap_lock);
> --
> 2.43.0

Looks good, thanks!

Acked-by: Kairui Song <kasong@tencent.com>

