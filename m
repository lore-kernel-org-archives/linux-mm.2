Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 794B7606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 06:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+QJr4HJ
Received: by kanga.kvack.org (Postfix)
	id 1B8BC6B05CB; Fri, 11 Dec 2026 01:54:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 16A8B6B05CF; Fri, 11 Dec 2026 01:54:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 07FA56B05D1; Fri, 11 Dec 2026 01:54:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DA8D66B05CB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:53:59 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id F10411C3ED5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:53:58 +0000 (UTC)
X-FDA: 85530787356.24.038F36A
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	by imf30.hostedemail.com (Postfix) with ESMTP id 2D98280002
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:53:57 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=m+QJr4HJ;
	spf=pass (imf30.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.214.182 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796972037;
	b=GUBnr8/Hs3JRsmKcBi29G4chRF+/0ebxFIIEKWoh0b3vTIDCuCihuAE6X+Qc3S6tziph7r
	Fu3s0Knwu4362bTrs3erCSMltOIzo81z8IplldXCds42nph+DheGYd1Xe+qcT/9zjtop5d
	9ywHrWSu2AexeCsheg1Z8lzqKlII/mg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972037;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IeGCvk+Gw372x4zx7/9+VpCr/79h3zcCZsVDGR1D0Qw=;
	b=Kr6fwSG0mj8hIu3foTtIbF/H5WCcXuxTHLFtWNFZNd/8bdgZU6z125LNDP94mARFG7z3DN
	fVvEh1b8gh6t03FyozjKMfVrccq87693wVyw05zJNgH4GbCWAw9yrt2LiMJIlLOngPOclr
	HOGFWYNqWxhCj4dPwKcoqSCvnTX8xAQ=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=m+QJr4HJ;
	spf=pass (imf30.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.214.182 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f01f296937so5208325ad.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:53:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796972036; x=1797576836; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IeGCvk+Gw372x4zx7/9+VpCr/79h3zcCZsVDGR1D0Qw=;
        b=m+QJr4HJoUWYBx+9xVuHq72PpZOFignoSkMM1f3AoiPt1/alzt1otiuUGAlS/7Y3Gj
         7vieCFo/UfwViX6ELFzluJmet1Z/CB+WPFrtvozQdZxQXPKxynKZeuE8kC8pcH+Y0rk1
         n1R1gg60wam/+iffzauu40vGLVrKUu/FfXfJLI/ldbqhE6/4d6T/OCjXdQrtKQ1DWMDy
         tLpCTur9KY1P+UVrLvgbfNurWsaQjbezMcAp9ZoMuV8mfuXjQt2UoRuscz+VJJ38N+tW
         C4+n5DmLf6+B2tDkfGD00VJO3oJ3DHbqQZ29xkse1TXED86gATwyGaeZ0TnrMs98+JuH
         pQGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796972036; x=1797576836;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IeGCvk+Gw372x4zx7/9+VpCr/79h3zcCZsVDGR1D0Qw=;
        b=cFkbowOnMxXkWK3PFyGpUet150OCjmIh6crcQjaKcGHIDpyO2k5U5m15HAwcsVfHvR
         Jr4CVFavLaGRZyBWqZRrOKl+Y8Mvg9OubT2cH4OYcBheU4ZzST9B23hqwNjC8DVk0gP5
         8v503ACdONoXJ4S8/8zCkkCruyg1K9pRUP7AT3hLzxpX04HuXMlBYfJ5IVfLC9jFtE2N
         XnPKJWJGQ6dWvJWAB2Y2jxiyQqbrsYhjmyNGMX2mTNX6CQ23vikflMWGvqmyNIwHZYhj
         1kNQwksnojDU3RQm9hmms/5Gg6gQFeYSbpXeBPMqjFvr0cT4IzoK7T9jPbnQbYH6I5rS
         QSWg==
X-Forwarded-Encrypted: i=1; AL+hErFVc9IZ5r6Kn4l1zGjJ006wkngHMsmBtYSLFlvpQkjrQpzX/IpPaJFQ43RlAcoI3gJhx0rsI1ujSg==@kvack.org
X-Gm-Message-State: AB4q+uF4oq/9w5OG/hY2QCxtyTZwwtLv2fHRbotqH0PEoIWETeMc7b0w
	GHY5sQAHWYA7EZEwqy9P6Id/wfgS8OMJuQZUR/WfYi85L0lAW/0SkLZDYKRJdRyH4Wk=
X-Gm-Gg: AZFdTZcPYTbVliQqfFPRblnp9bQ/SV1tRLknkGErFxV6YM1YrxThGgBMzT4pvqsJi3M
	LR0Sw9gBRBoYzEbVF1Bb7c6Pj4Ql2qZtfzRukIaeSfrMfLawSrgj1M5D19zzVm4SnZBMjENxaeu
	cFOSMzVBII9hofpAB+uYsF7Vpj9OtveTzSN1HyBRPU7/AqD/Kk6kmNB4FRLEJeg7qJaVXNhkcNV
	V6ULWJ7ZKkrLgxrBHVWfKXWLleMd+TpcEGKO23o33Mf0QKJvroYEZ4dBTloTCOY0Zatk6KymAo7
	ZSIuOjHuQseincm5YMd2dcdwn9h+7qMI9RvL8RgbWlUp3XAAA7wDMuMbn/rlITVJvs13HIPBCe6
	7jZ/GPVoOqErHFBm/GNyGfCmGzSnfKQo6Gn4fkVraixnJtHPunkUT/FxjZeGAtkkpN6NDbyZLd6
	R7t00uSJ4HUkMj/O3U3hWGoQaSGwyFMZOvkAmQqw5dycDaInev4aZopZjt1ks+RFx2eXbvtQqdm
	taL9KA1a58HScgYMZjMFqEqo6zw20QE+K67dxZFoOE1OKMFD0mkwNYnVkxI8USvFN3lUDzUXytg
	JW/B/j4MwYklG5eAwpUFKMurTvlkhDqqbDyNfAJel721
X-Received: by 2002:a17:902:ea12:b0:2f4:659:860d with SMTP id d9443c01a7336-2f47b9fb2cdmr19866305ad.22.1796972035914;
        Thu, 10 Dec 2026 22:53:55 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a94fcsm9398185ad.55.2026.12.10.22.53.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:53:55 -0800 (PST)
Date: Fri, 11 Dec 2026 14:53:49 +0800
From: Vernon Yang <vernon2gm@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: david@kernel.org, muchun.song@linux.dev, osalvador@suse.de, 
	manfred@colorfullife.com, dave@stgolabs.net, nao.horiguchi@gmail.com, hannes@cmpxchg.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Vernon Yang <yanglincheng@kylinos.cn>, stable@vger.kernel.org
Subject: Re: [PATCH v2] ipc/shm: fix SHM_HUGETLB size overflow in newseg()
Message-ID: <5c16f4dc-025a-4f09-a978-9a4e7f671d70@gmail.com>
References: <20261210150743.613959-1-vernon2gm@gmail.com>
 <20261210095702.786fee8469b00edb451c45e6@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210095702.786fee8469b00edb451c45e6@linux-foundation.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 2D98280002
X-Rspam-User:
X-Stat-Signature: g6spce8t93j4jwnxig1creus1sxys4zt
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796972037-365624
X-HE-Meta: U2FsdGVkX1+rCAvQSH63F+Cl84G4WjT1gABOFHDQtAuPLmOlm6rsg7iaL7DgY1aH+KfnX5gL//DhiKOLMXHa05muJOZZ0hukd1geP8aPQfAKWqKDh6ED+hZlz2cCl3ifTVj0VrVItB0gkR+abg5/ftLqyydVF0LfJ6ivmlY/M0ZalFltAFSF0ld2o1dFQzcW/56YuMuzrrJf73TOZfPRMo/Rv903PwfY5e6FI6IPsvaSh4Bj4xM4oWkUNko1uYG2ycjP5mVj8QTg/T0QaJsex/4JHsg95Lnv0vdzxnTFVEbln9zBhFOh50mr863na30nbbE1H3LbW5a17WnLrZ7BP1VMEsARylcTbau4SRjGuw9JdzTtt12zi5VdIcBVekSpbqZTy4r4+HSDiyrBNxzTf4V9jPjzvnhSQfgaW5Kq6FnJlPVON9m5oHPEf3NcFvlq3OmXNUZB55LqQ8mKGUuKr/vMb9CIioDH3h2jzVq48Xsk7C0tUZxJzQz4CNp2xkldfWyNfzvuFsrEj6j/GKIQtALDVehOxhhQXlcEAeY0OsJiMB1jbWtk0arUKGxVOxjdYkemGFo9KOSx+aT8PzTjykOxgKCrkk3KCRYrE58QeQ6gC/8F6IL6QDdbVY7+ONnQcUVbDiMAJWhRoofIhki2hz+8ojAcOgXhs00sDDtKeEWM9UhbTUaF3NHOwmE/ewd4phRKre5nSlUyokvj6w3bKsk3/jBB/NfzrTL9Zow7dvL4qfEpUwLGaeFbGDf4FYvu6j3jtGGN4GNGxDodMmBl+sDqPlv4tgID2zGh/SjkUaXOqSGs9Smg52QE6olgPbI0pbiRIje2Nwd37vjbfY6t/ly4dpSe+NRPbW9WKN6O+SzNn1h/vehiKH52mc2pdJ7xQZNx4RTpgIC5RFZgXNE96ngaCSFFbniYrMDt4Yz8ft4D7PU4IhZxvqq48J9P5O6dS1mBU9Hp00ybRJiI8aU
 TM0dienJ
 q/pX553juLNd9m/RFUhoAABT+gDqliSVpKJJbbsK0hI3IOtRy0h0C+cD0PYiq4doUrlw5zv9TMFB4dUGgaZhaVA4P0wKEJHuRh8aw8n2budU4eS+JYl4UQtMGteFAWHR4q/6mj9+Ne9n3ubu+cLPjsTegnIvC1SdagvU27pBDJzjplY65eHl8EP0uk2dMyuNxYfaso1GQ6I7pPwMeDHMAeTCKoc5pez+Hdidr8ri8nO0Sc22FIXNvkbJdcIdn1IX/NfLyTkJ8uHdYYwLFYeeNY2KlT58bPHkm8o1MmqG7VK5Pu4uUzk6DPo5377GTOxXulTOggQGUERa6bXngLu3BxvDL3eBgtZpxrl4tp7RZZ0N23GMQRLnaGRZrhvwMlGI3dI4BU7uQv0hp+PpUcWNhWXcr/UGa6KQqAi9dsGri8B/vgfvviiBH1BDJ0v0d89/P7X87rbJgOxVV9axKC5QkPMdSWJVf2xtkPx6Ro2Z6wXW6ZPD//OdE0wOm3fnpzrwmEo35dv+mgQhl75M2gbX56zQJu9bjnhVb0jK+9+XKnJ/4JF0uV3jMkN1/f12Xa7DNvgwIE/VC4ntXIynTSvaiD6SyxiEbvk11yfuSwrKQiOW35Ga+4RYrsuWGk1V3wHpmwBvOD0PRtKOcHvw1IbpZSr2zeBj+qgLlC1QTJyu1AEdW3WbudIwH/DV0Aqvlb8QLp3B/h+TgEvoe2ItKn3/EaWO909FXIZ0WBwKTBub62nrtbc9BQpBcYbklj7Ii7JJiXDjHn0g1sMqhClOTF4IAaehVagLvllgWXQ/pie0nTl2doU44JS4hF5+knxk72Ts34kkICHgCCdogcTo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 09:57:02AM -0800, Andrew Morton wrote:
> On Thu, 10 Dec 2026 23:07:43 +0800 Vernon Yang <vernon2gm@gmail.com> wrote:
>
> > From: Vernon Yang <yanglincheng@kylinos.cn>
> >
> > Two missing size overflow checks on the SHM_HUGETLB path in newseg()
> > allow shmget() to create invalid shared memory segments:
> >
> > 1. hugesize = ALIGN(size, huge_page_size(hs)) can wrap to 0 when
> >    huge_page_size(hs) > 16 MiB (e.g. 1 GiB) and size is near SHMMAX.
> >    This creates an unattachable segment backed by a 0-byte inode with
> >    no reserved hugepages while charging ns->shm_tot.
> >
> > 2. hugesize is passed to hugetlb_file_setup() and assigned to signed
> >    loff_t inode->i_size without checking MAX_LFS_FILESIZE. With
> >    SHM_NORESERVE and hugesize > LLONG_MAX, hugetlb_reserve_pages()
> >    succeeds and leaves an inode with a negative i_size.
> >
> > So check for ALIGN() wraparound and (u64)hugesize > MAX_LFS_FILESIZE in
> > newseg(), returning -EINVAL for both.
>
> lgtm, thanks.  afaict these segments simply can't be attached because
> do_mmap() rejects both sizes and creating one needs CAP_IPC_LOCK or
> vm.hugetlb_shm_group.  If that's the worst effect then I don't think
> this needs -stable.  If there's some worse impact, please tell us and
> we'll add that info to the changelog.

Hi Andrew, Muchun,

Thank you for the explanation. I am resending V3[1] to remove cc
-stable, and adding a comment to make the code easier to understand.

[1] https://lore.kernel.org/linux-mm/20261211064748.759170-1-vernon2gm@gmail.com/

--
Cheers,
Vernon

