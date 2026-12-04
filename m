Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE7CC606A334
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 03:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YO9UJ3K/
Received: by kanga.kvack.org (Postfix)
	id 6473C6B05B2; Thu,  3 Dec 2026 22:22:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5F7AE6B05B3; Thu,  3 Dec 2026 22:22:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 50D706B05B4; Thu,  3 Dec 2026 22:22:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 362296B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:22:13 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E37AE140240
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:22:11 +0000 (UTC)
X-FDA: 85504852062.10.E6461D7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id D5B9F16000F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:22:09 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="YO9UJ3K/";
	spf=pass (imf08.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796354530;
	b=cHaLt/+YMAQiPp0hNhbyZE36cVQaiyVIenFa0DTas0xk3KIKC8caTdndbS97PU1XeEH6q8
	cxZabg0jUpXq7TkvcB1G52GF3VsuI67TX0McKP7Jqrbo61BG16zANlwBux6hkBhIPMqlmT
	tr92ExhpWX/0MZlsczt3KvmX9rYJh5g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796354530;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zylnNX43svfN0jRa0zz+ip9xcGxd8hNFlTfdyTHavjs=;
	b=JaAWnMiLrtgtk+9jG7biPegpIMbPuHnqkGlERlNw6Df+LA2ZKh8OhxQ1G1AUdXf3UbBLxP
	7AMu9iSQzPMk+p0+cRl7LeySNMs50cPKwL1G+RBFRT3pFoaK1GlZzSuP9CeQeQ5g0pRfEp
	9Otp6BIWkbgiu7p7yyS2mJNq7vgL3lg=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="YO9UJ3K/";
	spf=pass (imf08.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B2C32457F6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:22:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DE491F0093B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:22:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796354528;
	bh=zylnNX43svfN0jRa0zz+ip9xcGxd8hNFlTfdyTHavjs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YO9UJ3K/pRl367srBreF0++dI7BQqY97u29IIx6zg0HorcuNmhGj0GyVqLzm53sxE
	 rbSInuZsARAApgXFhEimpya4u/pvfb20bHarcj3VSTdSZDp4XSroypUlWg3AAt9hzr
	 AGpzF/1MaRdBukmTgHT6HZgqlvQj0mTGWF9BsqkDB8pq4qRNvd5k72UYCCLibCfvUT
	 /B+EX6MsJPzHWKYw4CCk7xrMjH8sA4vK+jtlyE26fqObBMtIbZ1/aY5ddmg3bwZN3j
	 PYzlMVbIHAm3RgTlmKkScOtAcjmtGxyeGP7WP2yursSAQRJJtDvHspUnrWt7U13kL5
	 wI4HrGb4+B9vg==
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-921e49d62d4so867316d6.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 19:22:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH82gvQ3qErCNJGGYHmSwk450ZUDfq4a1Uj0ZIDotTGCXLdT/tL0yBJWXN94umCfgW+tDRyOy5Eag==@kvack.org
X-Gm-Message-State: APuU4Z+NIVpx6ZITFGBecP8xN6GaEGK3h4j1pik6rAjtfLMZMTa58MCP
	YB4yiVcXUqoOsOAthS/uo3q9EB8s2mFYajdRQjhc9y0BpxhlrloMHul1PPbmHIXcAdEtQWnkWOr
	0vZZKWGibPXhfdh52m12ufHd1c1/HrUc=
X-Received: by 2002:ad4:576d:0:b0:921:152a:b102 with SMTP id
 6a1803df08f44-921e23b9effmr12566436d6.3.1796354527822; Thu, 03 Dec 2026
 19:22:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203180253.2129141-1-usama.arif@linux.dev>
 <20261203120318.93fa59f7c29f7a030338df8f@linux-foundation.org> <ec0854ea-944e-4848-add9-061f60f5dc6b@linux.dev>
In-Reply-To: <ec0854ea-944e-4848-add9-061f60f5dc6b@linux.dev>
From: Barry Song <baohua@kernel.org>
Date: Fri, 4 Dec 2026 11:21:55 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xT57UEuQbU3An9hWe+xvgQyBUOh7--OF-WjUuY52i88g@mail.gmail.com>
X-Gm-Features: Aa3M54o-i3h4aDS_K48akcjL_PYi81-OJS7bwwITCoRD4nAsfqdcSy4a77M_Snc
Message-ID: <CAGsJ_4xT57UEuQbU3An9hWe+xvgQyBUOh7--OF-WjUuY52i88g@mail.gmail.com>
Subject: Re: [PATCH] mm/shmem: bypass swap readahead for zswap
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, hughd@google.com, david@kernel.org, 
	baolin.wang@linux.alibaba.com, hannes@cmpxchg.org, yosry@kernel.org, 
	nphamcs@gmail.com, chengming.zhou@linux.dev, chrisl@kernel.org, 
	kasong@tencent.com, shikemeng@huaweicloud.com, baoquan.he@linux.dev, 
	youngjun.park@lge.com, alex@ghiti.fr, linux-mm@kvack.org, riel@surriel.com, 
	shakeel.butt@linux.dev, kernel-team@meta.com, rkeilty@meta.com, 
	atish.patra@linux.dev, dgreid@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: D5B9F16000F
X-Rspamd-Server: rspam03
X-Stat-Signature: smwpus9rurdgjk5ui8t6itdqkmj8mknc
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796354529-531476
X-HE-Meta: U2FsdGVkX18oFjidwfdRdJB1qmzziZ8tIVPhJnwSh9t8+HkeLMwlkr82ZMv4R7RDXCQ15E03kky06/DTVl80begiIrW80tir8xn3E+1x++oCc+r2IYLJWZTaauHyYxtfupWxdHDHKqs9H0Xn6pWf58BF8/OZdMvrKzm1ns4uakYFi5S79JnoMDI+L7bFKheVdklt98lOuYfizJhO79lBmbwsfpuH36yaMuaB+mwoMzf6GXy0vjZKwYdx47KK2l0jUkboU42Aa4zEtJRPJqHbO9PrqBzY4cCtc4w5xF3JLwpyiiEt+8tTjDIF/6k9d/XHMMVvdK3iqDL90KZzcZIT0UxBHbbzQl2hyZWrtdR6JboLiJfBNYix9u4/LrX+x1OcJWgaKZzmoyeqNxrPLzIhdLSXo2vHyajN/8LS8pMMrTJavy/F8S2IF+cW5gwWr6tsTRqfCXR2qxyNyi+ifpHwkWE3h34BgvOQAM4C/3XP9IJF8W2l8LtvCNeIBh8YUlSlCfnSibTRKoyhdXWht823qfZpe0s1kgwU2M+QG1vutDsNfd3z1qKNvtOjC4MoYrr46goZwswmvI/WYTdFuBsAsYU3LV3L/mGloHI4CpH1gAyN+w1ZggqREv//S5jsMueeRkntWhX9urKRVhn7+soKJGUVwFepC2fiPIVK465qUzxyNkZg+/5IoMRHbuCt3ynffaS28VIWQCWKgq3AzJAedmnCx0dWjtJmD5Tyo5q61zPn9rGiyIj1qGiqvf4T5ttfnUXomK8wQyN9H1fNbf736RiEHAi6etEvV3wcjQLWSO3YPFov7aPbkstvdsczrkGUsUPUN89BirbrkZ6Nn56MjDVpKhcgAe5ppJLbgWfnVnUvySGktHW6Ey1wZKgB61g3acaboJ59lsxHHzU1+9FS79CJ3yxgO572GWyJ8nrot00Cyva0cbVkCDPm8k5oPQm7383jmFR02hOXJaICp07
 DBJgj960
 YP1ta3Fh5OAb1wYNRDGDqwAc8Nlm0koU72RvcXua78G52bMVSxGA6EVt0kv9fgQ/uxjamQZbMZiJdKEfPpAYoOJxoxPFNkin6sRsSyger5JfLO9CFk6VgacU8z7wrMcJKiHfPvcEMgo6KBUF6RNNEb79rqrTZlnZeJB6aygebD3/aYpTqnlQe1qyu10ZYabl4i5PkqqtxvtOvl0SWn4tpbEluKy6yL6RyIxl8iELVvG1+lA8UpKbEBDqayDu+B4yDOa+aeRrj87Lsch4aU1xIg1pbq/nbM2Ek4tHyzDRP5rMhVPV0Si9AkTDHPlUsiMg+hWxf19W/lmqNuKWxVvSa9Ent9eRg97ObQsUzzTnWgY6fEr7SzFU0jsPkwQWbWmGfq6VsmIRkGfUm3D6F+smnH+UauISdr7GtD9t77slscKcFeaUctVVk7b8nxBkyWIkjSam9+yHHwv76jrCHb/FAD+UJuHHtqIhxU/4l0HN0e+clmCbJFCfxuZDS6xahHGs9BZk9A+5ITJp2ZxWIgcIZhc0ckf2KaH9u6SzE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 4:07=E2=80=AFAM Usama Arif <usama.arif@linux.dev> wr=
ote:
>
>
>
> On 03/12/2026 12:03, Andrew Morton wrote:
[...]

> >> --- a/mm/shmem.c
> >> +++ b/mm/shmem.c
> >> @@ -2570,8 +2570,8 @@ static int shmem_swapin_folio(struct inode *inod=
e, pgoff_t index,
> >>      /* Look it up and read it in.. */
> >>      folio =3D swap_cache_get_folio(swap);
> >>      if (!folio) {
> >> -            if (data_race(si->flags & SWP_SYNCHRONOUS_IO)) {
> >> -                    /* Direct swapin skipping swap cache & readahead =
*/
> >> +            if (swap_entry_synchronous(si, swap)) {
> >> +                    /* Skip readahead: synchronous device or zswap */
> >>                      folio =3D shmem_swap_alloc_folio(inode, vmf, inde=
x,
> >>                                                     swap, order, gfp);
> >>              } else {
> >
> > So I'll add this as a squashable fix against Alexandre's "mm: bypass
> > swap readahead for zswap" if that's OK.
>
>
> Ah its not really a fix, it can go in separately.

I agree this is not a fix. It's essentially the same thing in two
different modules.

BTW, the do_swap_page() change is still in mm-unstable. Is the
referenced commit ID stable?

I checked today's mm-unstable and found the following:
"Object 7ed825f0f766 is not on branch mm-unstable"

So I think we should update the changelog to drop the commit ID.

Otherwise,

Reviewed-by: Barry Song <baohua@kernel.org>

