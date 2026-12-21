Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F05D0606A332
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 11:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zKg05H0o
Received: by kanga.kvack.org (Postfix)
	id 727916B05B1; Mon, 21 Dec 2026 06:53:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6FFDB6B05B6; Mon, 21 Dec 2026 06:53:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 61ADC6B05B7; Mon, 21 Dec 2026 06:53:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D92E86B05B1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:53:55 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 4AC511414FF
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:53:55 +0000 (UTC)
X-FDA: 85567831230.01.FC92FE1
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	by imf23.hostedemail.com (Postfix) with ESMTP id 5514C14000A
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:53:53 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zKg05H0o;
	spf=pass (imf23.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.221.173 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797854033;
	b=22cHD39k7bm6GDRYG7V2ZsGnuZ1O06iynwc1It3oCVdzi3gniC3ucBEYGcBgnpRwnrlu+L
	RR93oaTK/EqBq84cHU/SLU3LLH7+C8uznMEFKh+GHKy873Wemb84wXbeu3kaso76GNgIRp
	AxqNfrHnRI601c2JuYzRJKA6ZEcW8Qw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797854033;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jl6ZmpGvgN29aqBLu9yoMCqEqTB+VpkDttU1EuE0W5s=;
	b=iUwwlsvRsQ3Irf9QMvo3ECzJIM1rUOmim+hEjrHyUa98knZos956udX0ec3bU+DDsIKD/g
	yDoDL4cylQia8mIEfnW/sisWL1Na9s05aUlj0eq+dnBbJI9klfldeLg4ADQ6nKGNVk9Cmt
	Ml/wry9LJZZ/6h/w4Tw2DOXS4IswSEA=
ARC-Authentication-Results: i=2;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zKg05H0o;
	spf=pass (imf23.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.221.173 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f1da282e4cso31108e0c.0
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 03:53:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797854032; cv=none;
        d=google.com; s=arc-20260327;
        b=s2JPspoyOnHeZ/NLJPAUVwV5+PHZP3JvnKaSkvZvc/cuHgOCUNrTPCk8AHRxGCMMUF
         PalvW9eakZUx92JHlTdR96pR39FN5bAjADLEJTlZn4/O99Ekga552fwf05302D+YctOA
         LbCgf6IenIIpD3npi1X2H2tJmIJembYQZMgh031FWkJ0jrQtdqI2kB7jpE01V5sm9wXD
         Z/aSZG/nGxMXNETcGP32K2RxKSsqlND5LQFwbD4zWrEP5QcG/PX4QYiGwvQYluHGjbtX
         gYbYWsNQ4OpGC8U1dgkz75d8j3AivUgw/4HvDR15a1kIAETJS7+njoKSCLcauqe7GuXJ
         JAWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jl6ZmpGvgN29aqBLu9yoMCqEqTB+VpkDttU1EuE0W5s=;
        fh=hJWEtz4d3T+LQAtEKMqbeFhhAWXcS3exN5DgJkTSM+Y=;
        b=WB2gAUKa+rFPHJVabaEKVVatlVL2xS1Gh4S4je6VMLYKNb/j4+5and9kZNUt9R5lzf
         6pI6N/yO+wtY4qvRV4THElV1ppOnFia7Cv7Q9suQQYiNh7ZHaCHo8C9j7nWER4ijmuTK
         nG1J3Mmyp0YfanO04EyseRx2vpERJP8upgU3BqrGLDR6UZDTmmyDyuApvid+mf/q63ZA
         aJSqi7hFyICoZ541/XALZu3qscuczU5nl6BEjQbWg+EbI0V2iclMTaLWUSmw7XXcQenH
         sWlQL/qKFV863q3N5ROPioJwqVxG1KZ9sdDeEyFpS/Hsivv9ptFh7UQX7g4smuDyxzpT
         8dcg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854032; x=1798458832; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jl6ZmpGvgN29aqBLu9yoMCqEqTB+VpkDttU1EuE0W5s=;
        b=zKg05H0o9qimKp/EowopXHw0x91Bwbr758Togqi8rAyJ4+i+CfVh4q5Zf192oPdeoZ
         VGxwUf7031ESMejgoj/1WJ897re/A7A6C09RewbQyUzWzdp7AroUSakqTZ0+70oERWrk
         pIYDyYcLNSje0aGkM6fLpb8CK+EsVOk3lg9nPMh2leCqRHfK4VYdEAXtboPKjQ6RQ8GB
         CGQV2RcqnV423659PsyzKcd8vhI/IL+YwL6Q2s3S+JX2m0Qn3UHJaBfdkNzmiRb6wKl8
         S0CUsZVDtlMeI1m2Pf7XPl+7hszGxSiCPMFHv39n94jVmFpBd/HByVTsqkDa76114zQv
         WBGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854032; x=1798458832;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jl6ZmpGvgN29aqBLu9yoMCqEqTB+VpkDttU1EuE0W5s=;
        b=GPhP2K/lCz/fnR5KDLvdgnGl0KmqXKqC+2uzvGUmfVU0dsTCIgp+AjL5SnGACsqKnC
         LuGwCgOqM1+f8bvpxmPk4zsc8YdpgLs8YcAXyyAGmSEwPYK02k4kC1Tw59caxiNxx78Q
         BY+DBfWO3985Y58stlWW2LO88BP7R4NSmX2MYbo00y0xRl8gTy9/eOPUIbJF7QfvEvX/
         BEJU1Yk7JosFnp9ni74JcLRak1kSowYbLeXD7Af8MDfXM04hyV3cWm7hM01V+wEreDRd
         ey0ArDjW6uUJCfWjmzKx4eSefptGyfnjU94Na2Y84WCDFE9E3qZpUEFF2GbVcXQIGKzf
         hcsQ==
X-Gm-Message-State: AB4q+uGhfuzClJCjW6BQGsV0rvLsfGx18zN//6JIJUgsA9zPWzD/FSTh
	SobNDBI3p3DmVhKF6FXHBIhxvqVYOop8S1PqI7IDvPDb0S3beASC54CmAQ+OxJ7ok/PCSyrUmUH
	Z0PtuNTcvzckTjvyUb0kUyExoloHl9yo=
X-Gm-Gg: AZFdTZcV9pcNkXy78LaXvUtqHykz8fi/jlDSzQ5EFjjtkIcd8oCsN0vZIlFDnatlkRy
	KVIHwrcSeCm6G5/uVufJX5Y8Lbkp9EDN6xkeQjvq4h/squZC6wQAkzzD2ZcY3sOdW+wFC/2gcvz
	OIgeN///6kI0i2TVPRW58OKJiZy9XOCwwOnud7au4RiN1ZNnBCPf8AvArKc1U5zje7152iphI3p
	Swjo+fDyV2g36id+D1BVj/qqP/S5rPKiK3fZln6lF7aiLiYA9r2jO1Rx1mYN8/Z69qao4K0WBsU
	CLBHxQMrE5hyqtU4EmBqo2AXfw0Rw/z4Qtchnow5N24sMghiz6MUHUfapKnMMIswGbJO6VAp+BF
	2+C+7pPdhm1TUtNGZNzlOU1gLb6EwETw2N1hKzH98T7ScDkLWSqnyl82QPuWJ5lv4lify3f8Nvg
	CJxMoSFApvdf7WB0bclaXdszCuhGQ17MIUJ0uI
X-Received: by 2002:ac5:c778:0:b0:5f0:355a:37c4 with SMTP id
 71dfb90a1353d-5f1d4ba7abcmr1312063e0c.14.1797854032400; Mon, 21 Dec 2026
 03:53:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261220142710.2727-1-lianux.mm@gmail.com>
In-Reply-To: <20261220142710.2727-1-lianux.mm@gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Mon, 21 Dec 2026 19:53:15 +0800
X-Gm-Features: Aa3M54oB67h_iIbhgHBReRwSkGcOMkHvn0lbRqE1jidfAr3P7PPUIsJbGztBihc
Message-ID: <CAMgjq7DZdCEMfGNiAoKC2LYku2CgB1fp-gVvqZfYW5kAV10=hw@mail.gmail.com>
Subject: Re: [PATCH] mm/swap: mask the off-list bit when checking whether swap
 is full
To: Lian Wang <lianux.mm@gmail.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Chris Li <chrisl@kernel.org>, Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, 
	Kunwu Chan <kunwu.chan@linux.dev>, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 5514C14000A
X-Rspam-User:
X-Stat-Signature: 4sosi61bn4ufaqhcm1a8et5dj9c5h1o8
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797854033-128063
X-HE-Meta: U2FsdGVkX184OMc5C0l+T8ypRDKgiTDsWqmBJh2hbW8lPnZXEo/geTCFr6HUyQVBd+I1aiv+QPBOVpLbWb87VHUp0U6/ZAlmAR5lzdkXFssQHB4yoa2fpMi4Fa4ON6nwV/ch5aeP+R1vkz8I2Wpil+RDKvR5iOgs+iEDcY8OFS+KMqdOD5i3WPG1LkGGoGWhI8tOjt+ye8vnzXLLyC8bB+EDGHCYf/fm8gj1hrYkt/XIV9ODceFoGgI6Jl7yNErOKlCJfYc3uAHqSTdzjt5ah9uGkZI4yadVVeDjymCiSYHCA6xcjN6REQ5KfKWnfCUSb6d9qjDgEw0+G+Jg4tNKzZLC1APdgGpjr209c0Liam1AaB6yxmvXcUR9S3QjEvaQwrT48G4AEykyjkAeZfTQnb7stiMbrDQgEM4VxfIeQsMGiEh/YSB2GRz3w6eZ+uPz8cHWpNhw9D0Sr8BqEUeiO9jaaLvofF6HTwJOHsrK0IejJut85p46m3lrXt/6Q/C4tmxXqaYXT9RU7Juj2hOYGuIL4xK0agXg29E4wOhimNPl81PJ5YPAFxcJ7gtUvn4YPhTMttqDiYeY9tqj3gIs8LCoONPFcrSvsODc0aquwvU95KL08bfViDqU4iNyvzF9xigpVdc0V38p81maptO6eHtKf6O6vb591SC18GJce28F4rEoCRvFV3+P2xcHW5Rxk4H8MHXNul575X+bh96K0uHJKUcpcCLtHLHga+3KDr8zm8D+zNB7WEk8vF+ZuFKYZea0iSRX7CaRMhO2hjfIFs0TAqC8i+Z2dSEZs+FwzZjeloxnnioVa82kLvzPp8dvhfEz4N24bAjMjaVZ3feSAlrvQ7eogaQeDyl+PV11vXGXBBfrvDyTvRUmZdPf4boimfqk9aAoGr6PHv1JAfMFEU7u1oEW393/JMCeg0XLTL3wSCBDfR7AsbbaJpRtrh17M/By3FMhQ9ehRP/8LfN
 3ijqRi6A
 jt5UEHr8nB991FS1PXEGElLplBLFVsoOACq3oR5OqkPcdiRV08lquOnIDgQPzPnldp9HdFfons9u0J7/kgEl17Ch1Vh+nM8QaITljo587BpqDRJxYtkx1j3+hO/0hN8D+Tr2nYnqAJHxtFXfcGVS8zZJFSfuyPlP1Veu2CEFwLImqMkGW0f4cAO+HHCId/vErDJvxA1yBmUex/2m0YCCC8cruNvA2MqFoUg8cZnT/VUnv1XcopWXlIpZY7eefW6lL2jQcRystKnjQwSQZepqT3Mj2xkTZPzgVOsMnPB/mc0uKYs+RJLTx/A+rxm8ZC4w6HykURC2R0Jk49X7FMKMZjdNXcm2jIOL5VIp9qXrEDvIfIVSwxP5KAGPP18zSJXQ3pfN2AQAusBLG3l58DK51BfUmcWQVQelO8hqbArSPWM6qobTxFe56xUXDQA0L0FblyHk86rHSCjXfRENg6+WKrtNigVJfrZYUThDDUzN37abHAdKK7+a/+1SpnoMEtM0jhww9vTniKv5/4fhYNN+58IFjnq86MkbVdEBkmsfgk3zK9IixJPiPYUlz6qgCbZ8ODt9paf+rXk2Vz69YHEKkwuyk+TYODcSBlY+nbHG5mCVMDKoJBnjudUg4meoJrtKyAmtLEk3i6nr7FsArt7wbO/upoVyY0estXme3FVeCxxLp9BNvNR/n8xCVUI82IkaKALXZu7/4iPtsKAoLaHPoM6rOVzt8P4Keap7pBBruroa1Al+eh9q8Qtw15sK2zSmBLoulgd6j/kSe/e0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 10:27=E2=80=AFPM Lian Wang <lianux.mm@gmail.com> wr=
ote:
>
> If try_to_unuse() fails before freeing any slots on a full swap
> device, swapoff calls reinsert_swap_info() while the device is
> still full.
>
> add_to_avail_list() clears SWAP_USAGE_OFFLIST_BIT with
> atomic_long_fetch_and_relaxed(), which returns the old value with
> the bit still set. Comparing that value directly with si->pages
> puts the full device back on the available list, so subsequent
> allocations can keep trying a device with no free slots.
>
> Mask the state bit when comparing the page count. Keep the existing
> cmpxchg so that a concurrent free can still make the device available.
>
> Fixes: b228386cf237 ("mm, swap: clean up plist removal and adding")
> Link: https://lore.kernel.org/all/f53b388e1bcf6840457fe5041e989a3c0d0cc4d=
f@linux.dev/
> Cc: stable@vger.kernel.org
> Acked-by: Chris Li <chrisl@kernel.org>
> Signed-off-by: Lian Wang <lianux.mm@gmail.com>
> ---
> This was patch 10/19 in the v5 swap queue series [1]. I'm sending it
> separately because it also fixes the current plist allocator. The
> one-line change is the same. The commit message now describes the
> swapoff error path.
>
> The xswap v8 series also includes this fix [2].
>
> [1] https://lore.kernel.org/all/0d61898075921b05c626accfa34a60e16472b556.=
1795439990.git.lianux.mm@gmail.com/
> [2] https://lore.kernel.org/all/20261203164336.864691-3-baoquan.he@linux.=
dev/
>
>  mm/swapfile.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 29a53951b628..3c79ff7f53ff 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1326,7 +1326,7 @@ static void add_to_avail_list(struct swap_info_stru=
ct *si, bool swapon)
>          * that updater happen to be here, just skip adding.
>          */
>         pages =3D si->pages;
> -       if (val =3D=3D pages) {
> +       if ((val & SWAP_USAGE_COUNTER_MASK) =3D=3D pages) {
>                 /* Just like the cmpxchg in del_from_avail_list */
>                 if (atomic_long_try_cmpxchg(&si->inuse_pages, &pages,
>                                             pages | SWAP_USAGE_OFFLIST_BI=
T))

Nice Catch!

Acked-by: Kairui Song <kasong@tencent.com>

