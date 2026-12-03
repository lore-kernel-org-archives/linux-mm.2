Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32922606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 23:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSyBvLuY
Received: by kanga.kvack.org (Postfix)
	id 2A31A6B05B2; Thu,  3 Dec 2026 18:00:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 253E06B05B3; Thu,  3 Dec 2026 18:00:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 143796B05B4; Thu,  3 Dec 2026 18:00:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 962C56B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:00:39 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id DD182C01E9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 23:00:37 +0000 (UTC)
X-FDA: 85504192914.12.47F0C35
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	by imf01.hostedemail.com (Postfix) with ESMTP id E8FFD40008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 23:00:35 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MSyBvLuY;
	spf=pass (imf01.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.52 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796338836;
	b=lVLHyJRw3Q8p55IAmmSt9ASL+tzhY9R16iKmxG0XQKggHQtGF6gjWNKmfkQZWijm8Qn/ud
	M6PILbfMa+1KEiLRzpxcrMOepooEAMNnSDzwFvl6vCgvnxRFqvwj93Ekz05LVMMnplO4GQ
	bxYQkUxGa2AThfpZrNX38zByKi7/Z9E=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796338836;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WwUE0y9LN9QJR7+OiiVllktKvjO08S+2YCxMlk7WPxA=;
	b=Zo9eKc3zrk8Z0S+kszEuMApeK9f2YhJgzjUWLwc2llrRpSAZc8TxvmXbGMk0YULOLBZgMa
	hrwrWNNvU/Ac1AzHbEacSXe3UajNNF6t5pioB0q+U+lqKxlXHuv11JdG67AeiQnc62HgsW
	dV3O/vGASLCAMz0qPsligxDJusjw/Vs=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MSyBvLuY;
	spf=pass (imf01.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.52 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso2818385e9.3
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 15:00:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796338834; cv=none;
        d=google.com; s=arc-20260327;
        b=N6eqtbqNEEuQhvHWVFgHZZG8NViiBMLci+GfuQT+O0bBmjlrq3/e7+czAG18JrNEkh
         1bRwbpdn/NKhK14rKIeDIUUxjSfHm5EaX4lciXV821mbV+VSzJ+IH2VcRQsvpr11Dm8E
         hTORpXVhpUeK/2l+qBqCLkvsR6VurbNgVN4Yfnql0FkXkrdlej1/wAH0zzTpeeBAvhEj
         YZF3+ODeh8cMuUhCbh9/8m93EdTdVmliyl6huCPElk4Ux45aUBD3PcI7iwuZDR+i9M3Q
         A5raKWVxNcMOW6E6HHJtW4JxvhFIFh8julopgmPm8YLcskMQWeD77Hz4Zp/hgjhv0JP4
         p3kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WwUE0y9LN9QJR7+OiiVllktKvjO08S+2YCxMlk7WPxA=;
        fh=EGrYx02GgxhQ8IEMKn5hr/zTEEm1GfkZtVeNcpjfYes=;
        b=jrtVx7odRW650PRQXnG8fV086SpWDy6F1YU6OmyTxqooxxcZW6HFDXU63U3pryNTUD
         gdTzucueSRI0G+/CnaRn6vEaJcAWesT//+Lw4QYgU0SV21uvIboPbs7vsZ87LSQC+RHu
         tBxiTx4e/VxO1+PgPEZLZhi9KQZFDIBCGykGXqsOe9rBFRsb1ZHn6MJv0hf5D0kXylWd
         0jdokGDr8PrUySyb+mIli7OBMRbtRuN2yIrQgg4YwmBohqWtWEkBH+xbFhRYPgtLYgv+
         cXHRP8VAU/eQCVVPE7pOjxGpYHtyQ/eOuIav2Kj0NQd+R/awt+H7BUbHLUDY4W7QfVc9
         RxWQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796338834; x=1796943634; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WwUE0y9LN9QJR7+OiiVllktKvjO08S+2YCxMlk7WPxA=;
        b=MSyBvLuY3rvxTVvysEO+jJVtiNBKY/+R/sxqGJQ75w1PRJ2DDZVwcuJyip4PeVFlIJ
         dy5wb4Lij0F8sl5hTr4UppjTM5tlC2FHrYrUcf15WiH1WukvCSMBFRrIkZwZXDVw+Af2
         MkYQaAzgOtGS1SvIU4n68HCtrip8HFYMn9Ry7RczWBnsaIEes6jlSR4/pw6IegvVNkH7
         i9hJG1OE31e3tw//edn992SKs3wIQNFjhpjvZh2Bo2ZpY1zB+3+2lRePwj7CJ+QVUYac
         acb2VJlOiJdQXqOyQLjKmjUrBHhmUQet8je6Df/JMyV11a/vaRine1CIteUqK/ZFx8NC
         r8uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796338834; x=1796943634;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WwUE0y9LN9QJR7+OiiVllktKvjO08S+2YCxMlk7WPxA=;
        b=WfHb81rBv4HuUm1WK4Lccvzx9bSkEj3zU/KAe4fBuWuO7dxrWwBSoSadcaSJab0c12
         Sovp9kJ/+yrXXEV0CxZo4ZnyagnWXBHevGlhuZ+GQSrXmOlV/357FQ5deo5DLGDJyrhW
         sknFm8PeucHzYm29EUtdZfW5zn0g56b8txSElN0gRufSawcH6FbJs8vaoB5FdETWVq4I
         FkBQajJ8InLxMuGKOYS1gtMhpehVSMxKHjQf06n7wpbmWy1pI8qGh1OFpo26f9urXkhU
         QUrnuySWaN3w0xl2cL/PuT3OKZ53rVkak2Fvrfrr1aUk+B4u5kEWD9GTKibvtdyH1kXG
         4H/Q==
X-Gm-Message-State: APuU4Z9fUN3lhAeam16DVxJhWlVMQ5jEQkFgG2rtbIitzMsfbRHQIQJi
	xBnYm1azTt77SshwcEMGndlJugf5KuOev+OD+vFmfluejc/JriBGdXWyN9Gxqk06KcCnsRoie+C
	bV/QcuqaoDYJE1ZOTMJgwZnzjA5ySsVQ=
X-Gm-Gg: AZFdTZchD0xTk9xnQZEwcgCmf9ZfEGakOQTxzkm+s+pkcDNk324tQ1sa7AE69XSo2k7
	JYzhEbB0/ZmDN+CxIXaseYdoyll1fb4XKbmj9bbtuIGTfO3XYi/NWuF963fpuaGjKAdWiSR7zXv
	Q9/6lHKtcTudWR0g/0GgirGdJt/UtM58MhrEiBq1DOokuiLtD83/A3t9W/7QT8lirAUVVKu2iRQ
	F8ODs36dssbBSUj0SZ3ebi6RtiLZR9y4Khm57GyoGIm0NqIOy5lLsk/5p2ghD6u8jLBEDzaVcHn
	HYiCf6xbzV3MudzfOePNt8lsbcNncMQeij4g+MOCem3nzIHHQYqnO8aN/cJaL1E5JcVqDJvlqaj
	o02sFrw4hEt8F7UIfoZwyHMh5nCiXTej4LIMiI5wa2m8e4UPZvN9S5O/KMSzeT8E9LbkrEwpv+d
	bNftElm2CjAzLqT4xGVjKxLCeyDeRZDhC9zQ6Qcj3iC77kjA5k+D1c
X-Received: by 2002:a05:600c:a02:b0:4bb:76d6:1f5d with SMTP id
 5b1f17b1804b1-4bbeb6ec6a7mr2472795e9.2.1796338834065; Thu, 03 Dec 2026
 15:00:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203220010.1302207-1-nphamcs@gmail.com> <CAO9r8zOsyFWcB3omX4aHu8Snfrc-bsv50EMygK0b_wARPwVWMg@mail.gmail.com>
In-Reply-To: <CAO9r8zOsyFWcB3omX4aHu8Snfrc-bsv50EMygK0b_wARPwVWMg@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 3 Dec 2026 16:00:22 -0700
X-Gm-Features: Aa3M54qftdIhJeUffvOrMzMc1TBVYRQTN0SrYkFlXtYUWrzziKiDXTxXvsiHz9c
Message-ID: <CAKEwX=MtY-ivj4xGiajVV1ePy4XH_kJ93kFQirehUHqmcveD8Q@mail.gmail.com>
Subject: Re: [PATCH v7 00/20] mm: mandatory virtual swap
To: Yosry Ahmed <yosry@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Michal Hocko <mhocko@kernel.org>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Hugh Dickins <hughd@google.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Arnd Bergmann <arnd@arndb.de>, 
	Karl Mehltretter <kmehltretter@gmail.com>, Dapeng Mi <dapeng1.mi@linux.intel.com>, 
	Marco Elver <elver@google.com>, Ethan Nelson-Moore <enelsonmoore@gmail.com>, 
	"Borislav Petkov (AMD)" <bp@alien8.de>, Jeff Layton <jlayton@kernel.org>, linux-doc@vger.kernel.org, 
	cgroups@vger.kernel.org, Tejun Heo <tj@kernel.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: E8FFD40008
X-Stat-Signature: sz1sompszwbiqtycfy6yp6peqkant7qw
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796338835-154325
X-HE-Meta: U2FsdGVkX1+bxp+cx7XesqAjeHXnPrIz4Fn1W1rV20VWVg35DhU0J7VJt00XGEK27hlLwy7ZT78EfK96rkpXJTwLnhE8+0lafXjbbdX3kohwSlwg6UDEPqn60fxEcCs2trdH1GHPvgum36rh8Fixn5Mlq7U74QoU2QqcOIFr4Q0Doq3SHqbH60Rk9MH0uU5SZdg6Gt/3DhFf30mdbbzo9InDhlI/vBZcnmEKd+P1oVqeYJ7DIO2sdxpofZtHp7G7784IpTMEJdXzaA97lShSqBQc/zWMfv/eIM7AEHTWaDPRKMgAG0CqLm1DmDnJR11krsFdjU6Ih0+DfNOZ3jo2FIbYGxoiWy2FU0k9/bRuS029vSSfwnAybFHG9pcGizOgzMCqztuuaRJ343Zxc2KOuJSP75K3Ehi5YI/rNmWTISz8KQWbnmoMwu+s6PXnpb5I8WKGzpC8ZlUXtM+CWQLnKsIAJ6RqGtubRZ966F1H0TDzJT5kJP1l5wnsGspX1S8MNLBsGvCBwMc7InI3zW+vEttgqoNnmnngq3i7iFoEXS5q7moxear/erBQjDCCcffoc4a4h6kb/SgWwRTgkUO7dpgViM+oOEXs+Ny4G7Kj5e4ebmECBCsEMnCzweGffbptdAsEDbKsqs9rOIOSLHbBKufeePRjEvKrqe/KXSpogc2HKPUli1Ula9OsYtna2SFyOQGzFIZevd9FbOhP2wam4J7XrRjmvMqPfbFPSSEMi63paqsmbrBJP/hqn7LOVHFXTSPEVEpifpe/Jp1XoLAdoB0EVFyAB6uUZS4E6GxNxXsEwpUNY4WT+HQ2tWxIdyvQyrLrVMhZ0c+X30sTMd5liPflV+u0+/p88rG9VTaeI+0txi2MyprOt6fTUdQMjA9T+xo84vKmzBJIlq15xjpyiH5JRoibCIRvIWLHBzm8eEZrDXAF/JPU0/yWfL2fhcweOYUueow6my3a7vNUjF7
 2UNWuV+x
 /VzfacNN+PhBchsqHS4+bHXs0b6mx4M722xSx1p8wwNAWqv1XKeKE6jW5ZujCre6YfHKjy3gwhusjPAn0zE3eppZX5kxWjE3MOvU36hBio67Ze1LIJFqk9Kt/Y9f87NSNVlPcMwe2FZp0mIS9Ij8hakzaG6hNwEfaM1R7/+YULWDO8j5KcDQAPVOH6jTPgd2YZSQXZNyJr714NyQ03VjS+poD4bqcxqq1jNKv/PKA8zpqljvzbTg5MkA+p88UrdnTzj/Htvzvcd6ebXVRDasq+DbGIjqbZQuoHXQ4Gv7ndVGs8l+gLdZ3sVpzU4ZpmE4JWyKBGYneU69JhWGtiu8s3yN4X+owZjj3RYYy+Jh5sAJ9eYMs9QmEQoB0qHWEPS/97QJ6fq/bGu4t39REzjRC+b/F9x+qydElO5ZvQ+uEmOjLNcJKs/4Fw8f9wLWsVaWjQIOGKAWoWGSxlKBchh+4zkcLs2LZfTu/MylcrYzgofDTFXLZwd94rcto2tGd5DpCfRCsKRQCVqwATEkRP2jdbQrdWb6ACct0G736scnA4BE4EUBFddD1XaAzwQLfwED6eWkRqmEAE2FJ83n9979OWgVDx+IB01VsilMREksCuAbq9P3ehpJQE4KbuX3y0jlhjReInz5cAFfnkVx2sjqzIG7NRh1hOlxJncluzEUOJBfpnSA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 3:14=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> On Thu, Dec 3, 2026 at 2:00=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrot=
e:
> >
> > Changelog
> >
> > * v6 [v6] -> v7
> >     * Append five patches that make vswap mandatory after the optional
> >       implementation. Keep all swap counts, cache entries and ordinary
> >       cgroup ownership at the virtual slot.
> >     * The mandatory conversion removes 437 lines net across 19 files.
> >       Calls to swap_is_vswap() or is_vswap_entry() fall from 61 to 25,
> >       excluding definitions and assertions. Physical cluster metadata
> >       shrinks by 16 bytes on x86-64 with CONFIG_MEMCG.
> >     * Rebase onto mm-unstable. Keep the cluster XArray in this series;
> >       the v7-compatible VM_SPARSE variant is evaluated separately.
> >     * Restructure the patches for review. Keep I/O preparation ahead
> >       of virtual-entry storage and allocation, and split allocation
> >       from the zswap/zero backends.
> >     * Split physical backing into allocator, backing-lookup, swapoff
> >       preparation and final wiring patches. Register the physical
> >       backend with the virtual layer.
> >     * Walk PTEs and shmem for physical swapoff. Extend cache-only
> >       backing reclaim to allocation-range scans.
> >     * Fix cgroup v1 accounting and failed zswap writeback rollback.
> >       Register the vswap statistic only in swap builds.
> >     * Enable 32-bit with a one-word vtable.
> >     * Expand the zswap shrinker benchmarks and add MariaDB read/write
> >       results.
>
> Not sure what others prefer, but I usually put the changelog at the
> end, and only the most recent one with a link to the previous version.
> This avoids the cover letter getting too large.

Acked. Will move this to the bottom from now on.

>
> [..]
>
> > II. Design
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> > Patches 1-15 build the optional vswap implementation, roughly equivalen=
t
> > to v6 in functionality. Patches 16-20 then make it the common layer for
> > ordinary swapping.
>
> I assume that if we decide to go this route we will fold these patches
> into the series (i.e. start with always-on vswap to begin with)?


Let me try that one first. If it's easier to review then I certainly
can give it a shot.


>
> [..]
>
> > III. Mandatory vswap
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> > In the v6 version, vswap keeps separate virtual and direct physical swa=
p
> > paths.
> >
> > At the last vswap sync, we discussed making vswap mandatory to simplify
> > the implementation. Patches 16-20 apply this conversion after the
> > optional vswap implementation.
> > Anonymous and shmem swapping use virtual entries throughout, with swap
> > counts, swapcache and cgroup ownership held at the virtual slot.
> >
> > Physical swap supplies disk backing and raw hibernation slots. Its swap
> > table records reverse mappings to virtual slots, so backing reclaim can
> > find the owner directly. Compressed zswap entries live in the vtable,
> > removing per-device zswap trees. Initialize vswap automatically when
> > CONFIG_SWAP is enabled, and move virtual-only fields out of physical
> > clusters.
>
> This section should call out the extra memory overhead when zswap is
> not used. More generally, I think the cover letter should call out the
> memory overhead for zswap and non-zswap cases (I believe the former is
> 0?).

Yeah the former is 0.

For non-zswap backend, it's 16 bytes per entry! For the forward and
reverse map. We can get rid of the reverse map, if we can get rid of
cluster readahead, and implement a different scheme to do
swap-cache-only freeing. We can do it as a follow-up.

>
> >
> > IV. Benchmarks
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> > Highlights
> > ----------
> >
> > The largest gain is with zswap and its shrinker. Host usemem throughput
> > rises about 47% and wall time falls about 32%; kernel build wall time
> > falls 3.6%. With zswap, usemem free time falls about 10-11%. MariaDB TP=
S
> > rises 11.7% with the shrinker and 6.8% without it. Mean p95 latency
> > falls 12.0% and 6.2%, respectively.
> >
> > Overall wall-time and throughput regressions are mostly a few percent i=
n
> > tight-memory microbenchmarks. Some separate costs are larger: cgrouped
> > SSD usemem free time rises 3.8% and host-zram free time rises 7.0%.
> > These overheads are a tradeoff for simplification: ordinary swapping
> > shares the virtual layer, removing separate direct physical paths.
>
> Do we know what the specific cause of regression is? Is it something
> that can be optimized later while keeping vswap always-on?

There's a couple more places where I can optimize. For e.g, on the
free path right now I'm separating the reference dropping and
uncharging options, but those can be merged to save memcg lookup work.
I think I might also be clearing the zeromap bits twice - a simple
check might be able to shave that one off too.

I can perf around a bit to see how much we can reduce it even further,
but FWIW though it feels like I will just be overindexing on some
microbenchmarks :)

