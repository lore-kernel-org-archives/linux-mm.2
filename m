Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 86B79606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 13:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=nuoixA/Z
Received: by kanga.kvack.org (Postfix)
	id 66F6A6B05B2; Wed, 23 Dec 2026 08:49:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6464E6B05B3; Wed, 23 Dec 2026 08:49:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4E6AD6B05B4; Wed, 23 Dec 2026 08:49:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1EE9E6B05B2
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:49:30 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 964CC1A1952
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 13:49:29 +0000 (UTC)
X-FDA: 85575380058.12.CB26DF1
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	by imf08.hostedemail.com (Postfix) with ESMTP id A1A4716000F
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 13:49:27 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="nuoixA/Z";
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf08.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.47 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798033767;
	b=8bpsN0xOr+rPe/QvWO5jRAQV1CS3FltfI7uLzwbdimnfFXi/iIHYetuqsle2eTXwpqG/f8
	j4cTaQbsIHq9Y9japnTv901Zstw/XENSWhSF33LwEXiJ6lglwpqpynWB1unA4Bb1GhcI5e
	g8YRX+7itMhPwkbnKMCNRST/K0PkolQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798033767;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HEy+bw8uXGO1nY0aDiLnvaYuVsFDxZfdZRHGyVuyvYQ=;
	b=iFavqKkDhWkY1vBsnfQA9Hiv3IgZIQjqa6wqXSZ4NR2OL+8Di7wu5DvjdVGN3URBGlipHb
	tpHQEvzml6NRn1l3nnzkOaeQMOvqN5nTW7dS90xm6DbMUNj1goUAjbw43DDMV7ng7MmznC
	vRSe6N+O/dXyzvV9r1HSPQ9saT9v3Lw=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="nuoixA/Z";
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf08.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.47 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so15081695e9.1
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 05:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798033766; x=1798638566; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HEy+bw8uXGO1nY0aDiLnvaYuVsFDxZfdZRHGyVuyvYQ=;
        b=nuoixA/Z/AV0MxiRXDbTSPGQVcAzqaydodKzmYc/KyXHAxDP5feZ/203Au7OWdpM7i
         z3vQvL9eHc4Ly1vCxGFxp8c+PgeZu1r4qwb/02j1ld7wXybU8KJs1Z28aN/zzZe3cjAy
         QNwU6Zo7Gl1GeH3QckftZ+O1ufAklfNVcsZCE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798033766; x=1798638566;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HEy+bw8uXGO1nY0aDiLnvaYuVsFDxZfdZRHGyVuyvYQ=;
        b=sSBRKo4qbdJGgG830g6/bw0sCJDRsxg/sMncvWQ3Z6SLvvYwgupspD65td77/M6/kY
         0E9Vjo1mPJLhHX6LnlF8CVRS5GtvCt6UUb49VtxPLKRuTEmtifZyVbd1VOugg7ea7PoU
         WRpeN0HBJWptgBTx1CaAhX9fs7GKb1mlM7gfshPvkBp8Gy1uJNRY5/dPYtS7ci0Nq4Jz
         S49Be6t2agsXh4BNqIj/Z2RiSNOAwatAtF3wzEZxCkaUdXGcrvnhdmijIdKxfGiATTXA
         szSPMK4BAklUEuU2f0bDcrRKqrJi/Z1rr5pM2vbFZsy4cf99Kyqh+R+55oD3uLebK3Eo
         pDOA==
X-Forwarded-Encrypted: i=1; AL+hErHuTkW6BXLUskU26oc7296Uzm98vhX8EKOXQXuL0U3QST1+pzF1yvfMvSopTzD6ZnCk3gqyh5BhKA==@kvack.org
X-Gm-Message-State: AB4q+uFgOtCMEw8e1AZ/yOE+WY19NohFRL09cxkV+a+XTmxk9OvmpDJS
	Gdcfpoxkb3ouXBquQF1+4wIAEyioIGQ8KEQIUhXQcVBCdbLHc7+KSCyo84dx/WpU2j8=
X-Gm-Gg: AZFdTZeoH0KhajoZ9er1FDSkNSa6Qxv9Q60CL36ckfMg51vtQc6EI3hoalGxIoFyB9r
	XuEPB/hW2TvCpmavSjcq8lEFNjDePQJSnE/B+9tBCmr/32yQEqUH9106RonQ9qtnkdLJ21vimDX
	8lcRNEn6QwDpYo6Sotjde4OvuV2WCmrgenqs/YfBD3TJNVnB4shupgqxC+NfQmgOGLGOiTfQKGz
	CBFhdg5GpLvvV5x7aVV5iBtsb8BCuADA4Vive+iVAZFsqcc/MGF4wi6uO2Dc5roumsjGRJkb88z
	9zn2gB2cNhEsaX06dntBOjTbco/ZiGL9zgLLxmQ9vKwRl6+nitkOvOA5paedlyXvwXyxpWn29vh
	d8E/SQYW0OZW7sGbNq619yhMY8cVny8Q58JLgW23UpgLD+IcN9NdNbNI/rMjvkJFrdGQ5mk9noW
	GElaeEN3qDQr9LJT3r8nvXlferwQkk9BUAEdXFj1jsCqu5IoHcK5R84zRMG2qRuCMlGv/YFPVUS
	64lBQ43MV1ad0WBZsm+vZYDwxDgpEzNorUhX1971nwXC+nSejhcYQN0qUzZvAih+0EW+DHO6Cjt
	X6scyB48z06cE+NYTsHCIvocqT17aLGV8N5KaNB8+qIiOssr9AL5zVddzJZNkYZ1R3WQbZ393oD
	EY9OvGAcKnGdZ+fR5dySXo62QPa7u7xAXXZOVNxoEhIPdG2RC/kn5WfYpHdWxXg45zA8k2rYZ+d
	YT+P2znY2FzVmtkeYL7vJsRpohlX7BKvrVVfGj0bifBhaNFdi976d7ye00ErNTesGNFKlEyatDy
	WmBnsPR21Wr
X-Received: by 2002:a05:600c:3b99:b0:4bc:2433:520c with SMTP id 5b1f17b1804b1-4bdcf8dc7f9mr76899475e9.25.1798033765824;
        Wed, 23 Dec 2026 05:49:25 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm27129674f8f.19.2026.12.23.05.49.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:49:25 -0800 (PST)
Date: Wed, 23 Dec 2026 13:49:22 +0000
From: Chris Down <chris@chrisdown.name>
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, David Stevens <stevensd@google.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Thomas Andersson <thomas.andersson@gmail.com>,
	Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
Subject: Re: [PATCH 1/2] mm/mglru: actually full walk on memcg_full_walk
Message-ID: <ayvRYVJHs9wsRoNs@chrisdown.name>
References: <cover.1797540904.git.chris@chrisdown.name>
 <aecb4711f69942b318211b87becbd12accf42f87.1797540904.git.chris@chrisdown.name>
 <CAGsJ_4y_5wLjg9EXB4_K69R_r_Xz+HjvGQQ+LgiZ5ijNiErzRg@mail.gmail.com>
 <ayk65K650irphmo8@chrisdown.name>
 <CAGsJ_4xJ8T5p2Yj2HULYv2pdpB2zyUZzaBQ6t4kdjdWTUcnsyw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAGsJ_4xJ8T5p2Yj2HULYv2pdpB2zyUZzaBQ6t4kdjdWTUcnsyw@mail.gmail.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Stat-Signature: omimjhax7mpb9dyx7qtkn6cg6z61zqnu
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: A1A4716000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1798033767-610008
X-HE-Meta: U2FsdGVkX1/q9vjbDwzXeayX1rTBaXoLSDcU0eLyNZsvU1T2vBX0yaimIP1Mim3g5xzcAQmzGrR2Awa+sE6+qLgBey6/Ub6CgIotgZ+vOno55xFZ+Kjf7JTD8ZEzQ/M+18aloynO/1m4UM3rFxkkh0hTFIC+GJ9ZWw6sxQjWZ0N2HSg5q3l+z3xCHXrzuTF6MUueIm0I6A3rXiIntqzL0qtNT1giW0kZCCRahJJQrIF3wow5LyCj3bxPvQPOP2im5b0uELMUH3oIRy667veXsXKPdj0Argsy6VauKcE8oekfUjjX7N8YrSZE1lKhjNgsn9XigHV2Og58ayzN30/AlMkqRAMAsciOM2+pqfJKK2Y/VK7vp2vzpNuFv/Wnhrs3MnfGk3lzUnsGkVRz4yuafb0H16mMOnZ69uaDB2RQqfVSyxFxQ2aEG20vcPFL9WSUi+wPvk9PGlS5JUSqQG39CE/Y6mGkhEMJ2RUUYdl1OF3byq7+Zd8O31m5N9rcsOmEoZiFgS36iYctXM7Lx4P1YGPRZBEZvL2TZ2Q+gHE9kLcqKxyoKoY8c2imNzurTTR1oVpOI6kKexzLH/C7MTzYg1k7pwQQJgD1GmLgCjc4jnh9xrGooc8F4n104YEBSKcdIycPGCQux9uGWyZ6iIvcfwHfTmf9mz45u9j6f3GCB6KVt2K0TS57Gv4R3gQlb1WW9C6mi8lycAm9tOw0j+ygM0rVR6ZilzhSktD94GMTMoUzhZA8GokYKRFgxP64Vh8zjxeC42T9RjM2PFs55L6yhcTlFQQCWTAeSzfuztMqHuqLtN3oaf+gs04ov51iV07SvJMXLDCXNBAYQ0BdRbHaCtutiNbKrdJrNeg7mFiJLh7x7ZtRqjWLe2lrYHjEi0DGlos14sF1P5ZHAYOkslcBKbQdVamz8Pekt9xYul2wEaM04X9XGJes7E8DwzdqnVF3VKs2Tyi5FgBqeBYcCkQ
 Ls8iH4wj
 49nv+o3+MBEbBjStHizJfDmCgJpVbD3B2XZdHs5m7ANoMskjnBhLThgp8cwl537CC6eOd6pj/cDroAdrQjIsb3NQe+elGLvJaB25vuzK+u5diOz8xBE53ftebKCjEAsJvZOSzHvf//4MpmsKyQIMPiY85M0wcl8ikrC9ZTotIm2JUic1jWATK5bmHGp1ISLnSmtLEegTVTvuF7c64cfw8Jn/pqs5cXx585BCdFBEvCEYE2SFWHEGMtxWBKs7C3K3d0yNuNXHdiRVaIMu0oDiS+voq0EgYEVaKLWhXAnjKVLMevukmPgulu9k8j90gR//gRJGRZSeHugb9AyZXYJtJ6drrX5DcdS8m/VDOYjpelH3Mm9dqeCnZSXoO7AdqKrvamYTQJYyrfT9tHAC9nu7y6G3mAcZWRSLHkiJzStJxuYdLEjm61T3ksTg5lRiEIyLRsNev4v60UsWjtlzaTJvaNLHxI/MulbBfC9WzUuJ0J3MajkpWtcXDMRLhAQMZNZeOgov2HEwhfoqu6PT91NFhxWpLYi9YwwK390GA5d7b5SVp/PVm2Rdrf1cXnJyPa2aKibQQ++yYEI0mvO5zd4CyUJut+P6N54tMY6kIeL5FMnSqb0mZBkFLMMaPe8WgikV9Nn1aB3bILB4qrXUfbRvUpJxoi3rZ2HcJ6r8synq/dQr3cYxnjVNxOeC/vRSKZP46HYvUVf6fX399ywibFSGVzPGIHorGjHKwO3rrkNUCbcovE82QZcWumUg3v5dH02fke5ZzGh5OiV+Q0ilxogA4K9jRpPXPO4dbOcwr4H1uWrDs1botekVmpHXX/A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Barry,

I've answered the latency part in reply to your later mail, so just putting
the rest here :-)

Barry Song writes:
>It seems to me that the two approaches address closely related
>problems. I wonder if we should consolidate them?

I'd keep them separate. With David's patch shrink_one() rotates a protected
memcg sooner once it has tried it, but it still only skips a memcg below
low once before trying it, so memory.low can still be breached while there
is unprotected memory left.

>Was the OOM test with only patch 2 applied based on the latest
>MM tree or mainline?

It was on mm-new from 16 December, which already containes the change to
reclaim from the youngest generation.

>I'm also wondering whether we could do something similar for the
>memcg LRU, allowing reclaim to reach the young memcg generation
>when scanning the old generation makes no progress.

With that method I still see a number of direct reclaims returning 0. It
looks like that's because the walk doesn't take memcg_lru.lock, so a memcg
can still move while we're looking for it. So this doesn't quite fix the
problem at hand.

>Or is the problem that we've already attempted reclaim in
>try_to_shrink_lruvec() before calling lruvec_is_sizable()?

Yes, that's it.

Thanks, and happy holidays!

Chris

