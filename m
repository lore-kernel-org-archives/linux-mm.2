Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7340A606A686
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 17:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDMSKXxm
Received: by kanga.kvack.org (Postfix)
	id 939796B00EF; Tue,  8 Dec 2026 12:58:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 910C56B05B2; Tue,  8 Dec 2026 12:58:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 825C46B05B3; Tue,  8 Dec 2026 12:58:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5BA4B6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:58:24 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D4223C01A8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:58:23 +0000 (UTC)
X-FDA: 85521575286.24.148902A
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	by imf08.hostedemail.com (Postfix) with ESMTP id D7E13160006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:58:21 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kDMSKXxm;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.54 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796752702;
	b=5wM+O9DmTid+XkwaWiKVv5acVS2zErW/I7XugLpztFFNOyBikYTsWnp+ObPSIgskkzAWff
	Uf0/ROd71gE1AEWNeiLayPe8tQD71wxo+dL51elwdc1NRkjB3/kSa5+BNKJqejYyB45bmK
	vxOVAMnimT6ePjyB+M7aGPONHqXt7hw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796752702;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Z+2cgl0yjYnqmHP4EZ0c5UOhhALmiKtcZ9IckLRnFXU=;
	b=Ck9bb2vrOQe3PLmQ6hkdHlxXXhD8XkdlwjARalBZy4xzfAF4HswqItFqRrgfYxUrFNGl4u
	waDYrLcHGF44q7WDSfJE2P6Edb393MiLIkBMK6reL3/mvZKr/c2pg0RwgkfuOP/5I5ALla
	ZrsMRzAl4mPXN1E/mUCJ8J4zsDcXLv8=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kDMSKXxm;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.54 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso707645f8f.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 09:58:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796752700; cv=none;
        d=google.com; s=arc-20260327;
        b=bbnlh2QR8bOqqu+Qm69OlHHuu4rjgGGZC43zE3ci/BQk+wY7C6uLWJiMvYNy1owo1P
         Nzwrh0xPwNs4BL2nkcfbBfY42HkiQ1ywrqPlArd0pJ42BnZckqBGZQhYJDWGgT0dbAEI
         90HeDyRxNGNF0OZZTXxOaK8kgWCbQ9tkSvm3FLk4JsJCUygXEhUQLLctSlCrGlYeFopA
         rhGNmJ7TiwRY7M94Yqyjv3uEXzUCYCDJldhjneRllDQdQm2N6Cn2jVODciaO2i9Vsy+9
         eMrNjJ8SWjkcV/Ef64ekeLsuox+HMiFZUSGtP3srFoyYhbfJggVGCV4K3CjpoWFGiQ/x
         DEmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z+2cgl0yjYnqmHP4EZ0c5UOhhALmiKtcZ9IckLRnFXU=;
        fh=VNraQKHuGjo4PpISXDjt4svDe+OIN7kHv4x+vxSm7xI=;
        b=o/uCqOG0lHp4ayRc6PZ8BkvPUpF/p7lNHYsIB1YkCPZa3lCYEh4sY9kQdZI+6ZLJDc
         YWX2G1sM8DWnLqsojsLXk80NozvLNo/+ZcgEoVSQaZ8HFRQ4kZkQIte/g5hYwx9jsVCv
         Xm3Odvo5NcXRQMTX4/UhB56lk404WcGHBWH0nrGsenQ+UINXqbAVZWWctp+wBbsC3B8F
         ct4/JkYJdzvfneQOKNqCARw5PPp4iEutVQMOWLeRRDf6bTkcIyTQ5CKts7KfWNmeGdpT
         TVTGWH55hWmWgbkdsS6+2nJuSLr4ToT0rv4TAoW7N4Tr41e13geUxxdR4MBsonThLqDh
         etFg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752700; x=1797357500; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z+2cgl0yjYnqmHP4EZ0c5UOhhALmiKtcZ9IckLRnFXU=;
        b=kDMSKXxm7CqGbxWisaGBN4oFDbbPHF3wsxdXABDXJMl5QPMmRrR9Hc68oz5c3wTdO4
         9VLteiLyZvnK7Bv1HnbjyBIiY4H/5p8fKjmbZu1eZg+1wDhB33Afe91TKWyQ0g4/HGDV
         7oDkN5VB203/1/DnIMyffb/JqKEMpODMOSFaeodVBdNlD7uL1URTwqilY/AQVOCT6qOf
         Z3a4hTz5eIwCPCDSLcXTBe7H/286oOpeOxhOZsdjNjzoGZ8N1VeEURPZOqfLoH8vyi9e
         VIqUuUbiUBcWPe4yD/5sUZF3Ys4g8X+guKv7zOC07lkB+OCnPEVso11pVsW+z04j4k8T
         n02g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752700; x=1797357500;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z+2cgl0yjYnqmHP4EZ0c5UOhhALmiKtcZ9IckLRnFXU=;
        b=BE8l6CdmEvR1x+eGt/Np8wWiFukD+NBerlG8EdmfaqgNh/RX7jdFpAtNUWAdJkq9Ly
         nUawxJkrBjnUz5BeaIm6+4aCJfSCWbtpbPaRCsOEjmrS/Un5P9W3/IhsXsb5rdctqpu7
         o8qZ+p14ft3tpQVjcwu2xyIXcwERtm4EziBUggYzJYuRKXmuJqP4hsZqVqANrAHIgHpp
         Aday+bjC1b8YVAvmzK5Lw1iULXdBR4V1KGy8Z7ROUEh+En4749cDCffUHq6Khpcfd1DE
         22Z45l42NI0Y8eVH/BbBvZbLklT4mmjqwU00xrSwttfQC+O0JQsnX9Is2TmNcpVzvMh4
         J/Hw==
X-Forwarded-Encrypted: i=1; AL+hErE3EJphuKFxba6HKOiDri1t8a3rW1g27+JTk0wGvLzY/Tt9lutPOU6UtUQcVB2bBAKKhoWjtNi23g==@kvack.org
X-Gm-Message-State: AB4q+uEqmrBX2+eYlRG/jPj/UVDBPMx0U6woF7RrEZF/wtbAEdkKDsUG
	IGsnFup/LfeXHiAIZBQBMsPnG2W2/NnbbGz0oCxwOVxgQb1V2Aush5jJNXuXBs2Ez1sg4wMuYOe
	Emr+TCqeC5dT6vNF+b7wpQB+KCMI+bcaaIhZIVe4=
X-Gm-Gg: AZFdTZfmjNHmxe2DJXICvrQw03xXyrumsf8h6NDn0FYa80+ER4XAUuDhEMxOpqwq2Hv
	m5+iaDqadBBMsigLn4CO74Is/GYfKgAWXmis1IQrUPGjkMl6dad9m4ehGqLxH2Wwl2gTHQe1pFk
	eytjod5iWC3B0MJED9AUVvt7poNJabL66aPKGF8OFHMQtwDdaS0OBkn2+rVXWxcWrrwQbdVqyu/
	pYUYiGaeCjvno4HBiOwoXDyd6M0eR5YseYRHaa4WRiQZvP7yjCzwdqhIXnAt8yyV3gf+vPdWwqO
	6nuLEe1gcsPZ6c0Us94Op2DO1gIwNZz407GaYq8Z+A5kei7o0l2gVDhCckCYd7hnik0h4B784p7
	7kdaPAMjnMvstHVyBYnljeSHH2R7YMo1jO7/ScnP10tJLVLoqsNQl31ammvXhZReWT48sJ6KFWU
	b7+oIdh1EtMULaN0z1CX67zIDjZfraOB/bTtior9r77thS7LfhxmkT4CCsdQ1FOqZTAFU8cj0bD
	w==
X-Received: by 2002:a05:6000:4a16:b0:4cd:bca9:56d7 with SMTP id
 ffacd0b85a97d-4e048f421b0mr165049f8f.22.1796752700192; Tue, 08 Dec 2026
 09:58:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207210723.703678-1-usama.arif@linux.dev> <CAKEwX=MWn_tE+mCkedWfr6wcaiT97supip5PV_YKsZ7GzvH4sA@mail.gmail.com>
 <CAKEwX=P+TKOw8nm2BY7zR-uEfa3AWkUNmg8EpjDk_Uper=_5UQ@mail.gmail.com> <8b5fedbe-1c38-45ed-acc4-255b5c7f68ca@linux.dev>
In-Reply-To: <8b5fedbe-1c38-45ed-acc4-255b5c7f68ca@linux.dev>
From: Nhat Pham <nphamcs@gmail.com>
Date: Wed, 9 Dec 2026 00:58:08 +0700
X-Gm-Features: Aa3M54rJCNn7fMQFtBtelB_Z5a1UFf-0n-I-ztoq0XlNgJzr87f4xLhgiPtfKkI
Message-ID: <CAKEwX=PHyL16_ZVbozH6vcQpdqP-J2T0wUaNjhifEHq6H0qVkQ@mail.gmail.com>
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, kasong@tencent.com, 
	shikemeng@huaweicloud.com, baoquan.he@linux.dev, baohua@kernel.org, 
	youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, yosry@kernel.org, 
	chengming.zhou@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: g7g41ezhimmd9ej15nnk8qfejjchaj4u
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D7E13160006
X-HE-Tag: 1796752701-529353
X-HE-Meta: U2FsdGVkX18xdaVGGTO8d+jsIKOkHRNn67fHrc6SiQKB+3OGgKLSlLvwulepLs3bWI1P/AxU/Wn/oSfucaySYo9XZ3PkjaFVyQh5VaAjfl5xkKAHhTbc1TIXFdT1OMWyvvNVmJws0yCwV3uWPIfCbUeo1+ayXRrUnZYv8IWF3+J5vkQTCphyQIuAtlc30sVK1C3A/03URUBx4VLO8iCwYs+aZXioFJk2x46Z+kk8lLYOGeE7VrNjoUEoaYYK8OyHbJHOdrSFaiUFK1iiASsNU1dQ0pPjr7EYo6dTQ2aBBFfS4EA0uJzE7sEHIMYxZmi9nLeumeNrYQE9XoF7jZDG6nBICVO5/fg0poYVE4ElYpno603wNHC94bVrnWu+NXVRqs7Hvm/hLjf80GZCzd+6j1nAot02OGGN2AfrlwhFDih08gk5uWwWm1tB2lsisx/HZvWbi6Bg6m/28RlCVdeyAv052JW4nDrbp7dxFBFrfaif6RxgWx17x9DfmjLUGgTLD4qm8xCsOAcO7gPID99yPSXxTfISpqAnAh9EN/9wf31bkYebbjQgD6MvDH4oX6JRjpZVAWr8mKjgorpY08QJyleze2Kfv5ib3jzucz3xHwNlUtzmu6HyOlhrP1fB1kCT0wf+JLgpA1rT6VZ2qtQJyVxZ7h4GL5ADfScu2VwtwVPguBoJbwaQzy0bWxUZjWIOLrarn1r5sy/RpIP+DO3h28SPEnGt9JCxVnNQ9hxe/5/OTn8NyjVF2B7F7LePcVta/Tahy/56vkTFn08u3cbD2CoiUVAZkJdPX78KKGt4ctA2OYTbM0grejTei+dXxRc3ITnBI7CzCSXTbLOrj8aghqXtFtFCLUJSu8M1wf1X6u7eU63ZgodE7UnGb71St8H79flqw60qGa4ujQwFkBa/RaZfC0DmPeax1+UH18i0ZCXDCNW4lQ0IgEUzhW432fRXi5pRHeg5vGxZ6PIn70A
 YSlHXg+i
 J+usdL9M5zU3jZlCksCTzlGrx/etwVU56xQ/LPvZ9Xw5+0OHxKFGmRWiIfDwUi6Jro3Gwi5nst9+4ntQ7WwbPOX/xoYFrmHStvs3KC0LCJYrUcr4BgFoPm6847W+2KXXrZk5oztsR48pDpBI3yANv3wCD1a9jceY8mDgXWS0JQJ8SjzdkFRU/cYP2HAwiGoVYZuwX0LqIrNbvOECXTMXAgJzTwTpChobXyjMZHneiXQMAHDfQ/AXSx/Xx59UwyQQdD2Hc1s0wVu/+cfp7eRvqc08c1a6UuxoJEHAsGvSbKamIzAOJjAGM82JdpADV2Yrlr6C0eAVC+wtRjJ+jHwZlPPICe9kOA7ZrfyHaznlKW5S0oVmkmicMqx4od7WmLLFHPZDRjeWS/3ykDLqkoGubtbssjvhPjTw/jJ86mhD/+LsVrGzGgIcZG8E1i7oHCmRHdgg41dk35KPnJMjNOHy5wkeY7WANUMROaaeLD5Wm6cLER2wTkRd4St0HT36GGXr8yQNDfjHDsEH9LAtiM8oW4Zkc+Xh6cevf8x71w1FWwhVZlDQxuJKcpZ3fkCRytrT1/odRo13nNxKQzzNLhAemI8fb/hIzyPbIdwrnxYHcoDAevWs+eShtIcO7wfrUhsSSbFZFe+D5z2sQs6PYOyOBWv406fb8yWYsWRjM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 8:54=E2=80=AFPM Usama Arif <usama.arif@linux.dev> wr=
ote:
>
>
>
> On 08/12/2026 02:13, Nhat Pham wrote:
> > On Tue, Dec 8, 2026 at 5:04=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wr=
ote:
> >>
> >> On Tue, Dec 8, 2026 at 4:07=E2=80=AFAM Usama Arif <usama.arif@linux.de=
v> wrote:
> >>>
> >>> Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
> >>> synchronous devices") made the allocator take free clusters before
> >>> nonfull ones on non-synchronous devices, so that the slots of a recla=
im
> >>> batch are contiguous and their writes can be merged.
> >>>
> >>> With zswap, swapout normally doesn't write to the device, so there is
> >>> nothing to merge. But slots still pin metadata: a cluster keeps its
> >>> swap and memcg tables until all 512 of its slots are free, and the
> >>> zswap xarray needs a node for every 64-slot range with an entry.
> >>> Preferring free clusters spreads long-lived entries across the device=
,
> >>> so the metadata grows with the device size rather than with the amoun=
t
> >>> of swapped memory.
> >>>
> >>> On a Meta production host with a 256G swapfile behind zswap, replayin=
g
> >>> two hours of swap slot allocations and frees with free-first populate=
s
> >>> more than twice as many clusters as nonfull-first, ~180M of extra
> >>> metadata, and it is still taking fresh clusters at the end. Left
> >>> running, it would populate the whole swapfile, for 640M of swap table=
s
> >>> alone.
> >>>
> >>> Let's treat zswap like a synchronous device and fill nonfull clusters
> >>> first when it is enabled. Discard devices keep spreading their writes=
.
> >>> The cost is that pages zswap still sends to the device, on a rejected
> >>> store or on writeback, may merge less well.
> >>
> >> Guess who predicted we would need this? ;)
> >>
> >> https://lore.kernel.org/all/CAKEwX=3DML2oK4+8aaz89GFNgq=3DAwmEdXusG_Et=
kDNY8cbLbGtAw@mail.gmail.com/
> >>
> >>>
> >>> In a VM with a 768M swapfile and a mix of short- and long-lived swap
> >>> entries, free-first ends up with all 384 clusters populated; with thi=
s
> >>> patch, 129 are, against the 122 needed.
> >>>
> >>> zswap_is_enabled() can change at runtime, so evaluate the policy once
> >>> per allocation attempt. Otherwise, a toggle between the two checks in
> >>> cluster_alloc_swap_entry() could skip the free list entirely.
> >>> ---
> >>>  mm/swapfile.c | 21 +++++++++++++++------
> >>>  1 file changed, 15 insertions(+), 6 deletions(-)
> >>
> >> Reviewed-by: Nhat Pham <nphamcs@gmail.com>
> >
> > Aaaactuallly, on second thought.
> >
> > Say we have a system where some tenants use disk swap and some tenants
> > use zswap, relying on cgroup control to select the backend (so
> > zswap_is_enabled() =3D=3D true).
> >
> > Would we disable Alex's optimization for the disk swap tenants? Do we w=
ant that?
>
>
> They would lose it, yes. I looked at a per-cgroup check, but I don't
> think it buys the disk tenants much.
>
> The policy only matters when a CPU picks its next cluster, and that
> cluster is then shared by every cgroup reclaiming on that CPU. With
> both kinds of tenants active, a disk tenant's batch still lands in
> whatever cluster the last zswap tenant picked, holes and all, and the
> zswap tenants' long-lived entries still strand the free clusters the
> disk tenants took. A folio-based check makes the outcome depend on who
> happened to need the next cluster, and adds a memcg hierarchy walk to
> the allocator for that which I have seen to be costly in other places.

Hmmm I would think there is some degree of per-reclaim-batch (which
will belongs to the same cgroup, i.e same swap backend)
CPU-stickiness, no? Otherwise Alex's optimization wouldn't work in the
first place...


>
> The disk tenants also don't end up worse off than before: from
> 9a42aed48421 until Alex's fix, every device without discard was
> nonfull-first, so on these systems this keeps what 6.18-7.3 did.

Yeah it's no worse off than before Alex's fix. Would be nice if we can
get best of both worlds though :)

>
> >
> > I wonder if it's worth it to do a per-cgroup check here? We already
> > passed the folio to cluster_alloc_swap_entry(), so we might be able to
> > do some best-effort check here?
> >
> > (This is indeed getting really annoying to fix without vswap lol).
>
> The mixed case is what vswap fixes properly, since zswap entries would
> no longer take physical slots at all. It is the proper fix for this
> problem and I feel something we really need for swap overall.

Yeah no arguments from my end :) The core of the issues is really just
the weird coupling of backends which have completely different optimal
allocation strategies. Vswap (assuming we set it up right) just solves
it at the root of the problem...

