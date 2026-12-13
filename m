Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7417606A329
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 15:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TOPOm2li
Received: by kanga.kvack.org (Postfix)
	id C6DEF6B05B1; Sun, 13 Dec 2026 10:25:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BF6FB6B05B2; Sun, 13 Dec 2026 10:25:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A99A16B05B3; Sun, 13 Dec 2026 10:25:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2DD936B05B1
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:25:32 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B161C1A0D5A
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 15:25:31 +0000 (UTC)
X-FDA: 85539334062.12.A64E6FF
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	by imf01.hostedemail.com (Postfix) with ESMTP id B37D74000A
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 15:25:29 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=northecho-dev.20260707.gappssmtp.com header.s=20260707 header.b=TOPOm2li;
	dmarc=none;
	spf=none (imf01.hostedemail.com: domain of clusk@northecho.dev has no SPF policy when checking 209.85.167.170) smtp.mailfrom=clusk@northecho.dev;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797175529;
	b=cX9HZk2zEhMbWJPaVrYmz8taWIvG/MPmP+D0RAqtno0mofsfSoefUBXe8H3n4+Bpz1NJ2b
	MQaqfEkS9pHO0xgwk63TUdHz0bcblBEpvUPM5DC6vWBLKq0uvHFdeS9pmxuGjo6DBGcIVe
	BOkgT74qGiBZU93mMJ4COijebJUiriM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797175529;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
	b=JX27+R9KDDLJqi4QQUOMLsK+hYr9FJWj+ps5N0yzkLW47w9ZxbdQpxhBxvLdTgsomwSJKB
	zt7Xd198KF2pyD54MMoHVIvKVjYmqtnqeaNFdnVyGEvx1VVLthPfQ4iEr0xF6SlqAhHUaQ
	FWUPGEv5bGjMcrKZnXRLSDlYc4bOyd0=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=northecho-dev.20260707.gappssmtp.com header.s=20260707 header.b=TOPOm2li;
	dmarc=none;
	spf=none (imf01.hostedemail.com: domain of clusk@northecho.dev has no SPF policy when checking 209.85.167.170) smtp.mailfrom=clusk@northecho.dev;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-4e5c8b3facaso633588b6e.1
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 07:25:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797175528; cv=none;
        d=google.com; s=arc-20260327;
        b=dApV3RZ1f8NHRIzSIeV7JbZ9vepT0A8NpRktRDf5Zn+YGRww5U5RCle2NHbcizBY80
         uOSfxxEaNFxIdRQA0+j4An62pkBsIZXcOIdWoDXSaivTBMoOa+OUe8YwQDfC2QpSlblV
         HRZMTPruvH7jrfRsv0CEDOecyFSidCueD+tzOGIaDbLndraKfRhsheNjLSYyJFg4g2Jv
         0hX5ZoxGRL9LJzM78/r8KcYw9NxuUWFOdKg6FhCK84T7CMDhSbZ+Mf78RqJddneIvltJ
         0NulVVxAeKkmT4/oCMCSEQ7ziDNm2SuOCXvNTyDnEoExUATdfp7+l4lB/Zt9PhJXXgQq
         8NXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
        fh=9dylnt4he3PAOQIy25M6p5f1oqisqkO8bQfg42Dw88o=;
        b=gzTCHFAqCnxA4gLFiuWIPUWRY+ouc7twyy6GH5fGXPqPtsjbzoC7VgD3kzifnksRJ5
         wdEB4vVPjzwgtA6qTETPdqvTq/aQDOibd4yTqCi3k8xhv7/g1OjlrjE7s8afP8xmn7Qs
         byqUYOWaoxqRwr0I3pDpSDKzIyz+C5bEI6tFRA0BQbJdgUOCZtnF+jGpXoi4qy0g8TA4
         jWONY3WSzt9u2BBb6ZuR1feUmmM58yRAN3p++JlawSgEY/rRsGXXbKZxZ8Cp5eocvnj3
         XwfE8tDwqh2mNFdICwur+jmBqZKZg8eOaht1eGQflwXED3XfhLvHY0xtt65dNqAyZ925
         1OIg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=northecho-dev.20260707.gappssmtp.com; s=20260707; t=1797175528; x=1797780328; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
        b=TOPOm2liQX7OP/GPJZLy3bDSHtsNstzgDimlJ7mz/TcvhTtGPfS6RnzBpzZrwAVpM9
         p7SVpUQhPjE6bRVr1yHmMYYETfREzIV2ZNZjbw+R+VBs4hnCF5AX4u655HaUgTFAIdM2
         typ6mdzG+mTkHVe3jT+h1tpsMH8JjEftnq70JDjnBhD2Vbrja6klbBJsRdFrxD5bk/m4
         KC56W0V/9ctI5n9+0S+7Moo+vveXo4qrZF3qctrVaSCgk3D7esLpNdHfMpGO/7bVKpCB
         bdQspOx3i0G33Kw0pyD8dGJ1jKzO0MLKRcDCI9FnbN4zR55jB9VVCgDvL/bHqFxfrlU1
         wrhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175528; x=1797780328;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
        b=ZP0uWu5KrNP7KnlO/lVunyDIyuMcfcE1iNON+4KJFQQnHSTQZOI5kycVUlCimcOVNs
         B551KP9Jl5IPaFfeo1Viwg4T7MbibBTAdNtiqHOcWUPDp36DsVQOTbxAwedp4vcSxE1H
         KwBJGhwxc/eFHzpJZwNoGuB/FYG6P1L4K57VoAW0RpehbBxKaBuKb4/Lb0qaaoQqBbGI
         rk2RSgepgMlvMkpnRLdlbBC9xRopWbj/Ufbg1Lde8cUnbMpFN3iHlMXdUPO6W2Mr22ul
         ND2WQ+IXu+TBntafCecPho2J834Z1httF5ty+rSSTtYBE8kEXlH6/6sDn1y0+I/YAAl4
         zDkQ==
X-Forwarded-Encrypted: i=1; AL+hErFoe1PPuBYGyd6PbcULl4j789L3Ba8QA5oRbsnj2F1/XjOCCEsjL3RrZeScyP7wEI5ZwgiGuHIhow==@kvack.org
X-Gm-Message-State: APuU4Z+ZmLofCuq8035Tj4880BneBDklG7UJ/YoaNFukECnzyqOoWsc7
	FXTiSiGuH8+qUsD4s2+4w/28srIUDMVh7xLzi4pjupPle5reyIyGy0ZD+XtGFTyhCetUrwYh1uL
	k7ZuUOrmj0H7BicPdlh40NozQRGZ3E7ObvL9T0HmoosE=
X-Gm-Gg: AZFdTZe2GagUaum2H8a6reIJXRmxCMe1bLZ/LFQFoD9m33pO7wlr4zPl9veP99kFD4o
	iwWkVPocDDPMk1qqPSvMG9ehWi0XIWWSAZ+IKN3Plcyjv0lfGC9HUa5Xo4eJg/mWFFKNYYHvq1I
	HZ4gk5YXwwqI5GSqQbBTPjltrJsyyQvSVYTiQD1sVkpL/4lJS80tTkZuVJbeqL03MhjBoDy6HMU
	xz7sh95IG/SqR4cpqr8D8zFMd8xsRgtRSH0pNDP7r1Ldh6uNt9KkYN+t7suZiUKsZgJhEKn1YFW
	tPbVSJl9MyHLhxOmamV+hgzPC60xL7EhYjO69wELjADOIUBCgyuQUvDCMBVnWX/puIMHUXMPdaD
	cS9kXFWQcJpDjZVJBJ0yOSq2OKXdofRC7xZdlnus4qnCR2k3vlkxE+v+8
X-Received: by 2002:a05:6808:1a08:b0:574:6f37:6720 with SMTP id
 5614622812f47-57fe171554amr10698202b6e.2.1797175528572; Sun, 13 Dec 2026
 07:25:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
 <20261212-b4-ext4-eintr-v4-3-08bf52277046@northecho.dev> <sashiko-outbox-266837@kernel.org>
In-Reply-To: <sashiko-outbox-266837@kernel.org>
From: Christopher Lusk <clusk@northecho.dev>
Date: Sun, 13 Dec 2026 10:25:17 -0500
X-Gm-Features: Aa3M54o8J2O8GprsNv5T81UR7N-KstPI2ReGpYCM969Uxjv9udVlBvNwpo52zBo
Message-ID: <CALgo1C8bp-fQrjqdJ-WUecztyA7T86N_+cuWwji1AdmzBeT3gw@mail.gmail.com>
Subject: Re: [PATCH RFC v4 3/3] iomap: don't stop zeroing for a fatal signal
To: sashiko-reviews@lists.linux.dev
Cc: Christian Brauner <brauner@kernel.org>, "Theodore Ts'o" <tytso@mit.edu>, 
	Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, 
	Christoph Hellwig <hch@infradead.org>, Michal Hocko <mhocko@suse.com>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, 
	Jan Kara <jack@suse.cz>, Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Zhang Yi <yi.zhang@huawei.com>, 
	Carlos Maiolino <cem@kernel.org>, Andreas Gruenbacher <agruenba@redhat.com>, 
	Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
	Zhan Xusheng <zhanxusheng1024@gmail.com>, linux-ext4@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-mm@kvack.org, gfs2@lists.linux.dev, 
	ntfs@lists.linux.dev, exfat@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	ntfs3@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: ff9yhuww5fgjrewuzomotctidsymp7ya
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: B37D74000A
X-HE-Tag: 1797175529-626388
X-HE-Meta: U2FsdGVkX18mKEusnpFhN2Q9S9RlyM1bFNKDfcbEpGyLujVq1LZC4eOCKnD5euBgipafuTV97dgAm/Sf5XuBF3JxpU/zZcMlcU4a2vSoc2s2jIDzYK5Iefjnk1clVy3M7ogdt77wSZreoB9Y3MGDu4VoGfhu9RE5o6hVzQ5tVL/y1GZwen6uCKDSCz5r/OVb5Ty4eRnGZrF22Xak7fqEaF5kHZigbcC6iOgEO+lvYRqdNAlj4NqFtsU3OBe7qN7CEH+AE/ngY0dU9PE9llwaJaaYjxFlf+5/R6XBrBlHIhvQnTOLvSqSdz5Epv3GFUGGbHCl+5HkJv6ce4HvIDObhrP9V8JSrQS/6aakcIqiqugp/jnXM0ViL0MfHMpXsENvK1ew4//TfdbYbUhM+uXuK7ycWegMEo/4YkoZxjw5UVFV8gZlUuDj8GVVYyLwcl6a4wA5UWgmc9v0C4jV1xsXEGLV/+WI7L4u7tT+2LqIV4Clq7uwVR87/nEmxLnG1xlEcQtjFDtg8jA9bdKNLmuqL+AR5Ge9+AafNK9GCWqS+E/S1fJmWEkCgyoy562I+grzs/PCePc+BhfeIWXoGx/I+v2klisUitPXNI6kxB8/pj3BTyy1yNUEBmGsauvSda40ZK1v7LCB071Sn+k32V16OinfuggthfBG+7Tmc+3IQDB3ODA3ApQHUhQwS7u7MzNviatf6yWp8miSAWJY/F0ysLMoJ2X3rbQvdIB0shV8ioWBRMSnlDm5snpsp7FudHg2dAIampfjSZE7kbKWQiQv2U9mdqgHcAKwHlGAV1RzcXsHlB67ji6JWbGNEt7Ot7m7L8JRBNC6uwHGMfkdmtWba8Ti0c4axNx88WHH9QUi1+nksfbKSpPU3MAUNdIHEmWD+PIq2iEvWPcIQWzOLyAB4hcYyBZalx1bMqd+l3o5kJMDcjAYu3P4hafplpoCEOXDUhd+i5obn5rMUrN2Hwx
 hV14pq05
 fCnIqm0+AtM6SieXskdznu2WYgnmW7xhOQXWMOVvx13hAyppW4+dHU+zndY3wUxM/gz0LspUU+x6Gc4+FrAnHr4VJEv69zVRGlz5ffU8aV6Lhvp/6ikp7MhgqqvgdHHdiXVnm7UlRUFFdU17izoutljEZst54OLwXXiiUnJjJrKkSY+QEbqSuzJLbZejKW6CBYzPXBK+KeEZu5T2UxxTDz3KTI9THUz8y6pLWrEqntHFuO6c/XweYReDa2NzT/9rMV63bzVGGaGqD8D2i7wsjgDjd5at4q9y2iZFQpPpztIGuKujhvATzY01eUefLyROgHqiaeu4zmMCekNAx12RIkDqav4lC7r76gpZMvx3kkVK8vEhosHxrbMhKBBhteUKWGqSxbLfZ+r9EF6wwd8XrFa2gBCIIoQMw87JA6qgVTYH9coADeAxtWrCAm60IvKryiN1WMzgVWXW8VxjYTVzp5wFLPjXD0FdjtHvXvuqvhiJzgVJ8gA1fIGvmA703QUg+OH9Z+X697S3Jigo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026, sashiko-bot wrote:
> [Severity: High]
> Does skipping fatal_signal_pending() here regress unaligned hole punches
> in ntfs_fallocate() into an unkillable, arbitrarily large zeroing loop?

Yes. I missed this caller. On a sparse ntfs3 file with 640 MiB
allocated past the initialized size, a killed unaligned punch exits
3-4 ms after the kill without the series and 152-160 ms after it with
v4, having zeroed the whole range.

v5 will convert this call to iomap_zero_range_killable() in patch 2;
with that change the punch exits 4-6 ms after the kill.

> [Severity: Medium]
> Can this also make XFS realtime hole-punch zeroing unkillable across
> nearly 2 GiB of pagecache on bigrtalloc files?

It can, for up to two realtime extents. But xfs_free_file_space()
zeroes after it has unmapped the full extents, so stopping there
leaves the punch half done, like the other punch paths this series
leaves alone.

Carlos, Christoph: do you want that zeroing to stay killable?

> [Severity: Low]
> Should the Fixes tag cite d1908f52557b

I'd keep 68738d77ce86. Nothing I know of hits this before ext4 started
zeroing through iomap, and d1908f52557b would send the fix back to
v4.10.

