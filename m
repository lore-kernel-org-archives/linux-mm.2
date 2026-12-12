Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E5093606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 01:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PINcALOm
Received: by kanga.kvack.org (Postfix)
	id A3D0D6B00EF; Fri, 11 Dec 2026 20:43:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9ED8F6B05B1; Fri, 11 Dec 2026 20:43:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8DBA06B05B2; Fri, 11 Dec 2026 20:43:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1A4BB6B00EF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:43:26 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id A2336140BAF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:43:25 +0000 (UTC)
X-FDA: 85533633570.17.B75A1A3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 11C9A180005
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:43:23 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PINcALOm;
	spf=pass (imf16.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797039804;
	b=42aMC9oOqjUY/6iVEYoY6TUx81Um0/z6/LoDY9RD1KHAiN+fobmX+XCEKznSVsSocvoQ2L
	DlCmtpvYsghXQ0vjiFh+Bn40TZSp3ahN7LlSfajG0gC+KNnN+U1ECQj9iLHQ9lmTyXTgQ5
	Had6DEbkydJDl71mjZbs6rfMzsVCGnU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797039804;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AhYZUku7bPFQv1d1Oqxorqq673fLTN7+CNphe5d83e4=;
	b=nmd2NyZ0GoK8HrDz9BuCxOclxJq08LVkoL1rPPtFzYn34AL/w6Cg1a2gFAzX9jw7TadU/P
	EajDYZaimggInAuFaucuekOECh4pQ9yVAapqzks4QhN4N5MS3XlHGT5sj3CPB4j43FsgL2
	9ByqehGimVPHLVQC2/Xim8m8+VI4syU=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PINcALOm;
	spf=pass (imf16.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A3B7960D79;
	Sat, 12 Dec 2026 01:43:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 850391F00936;
	Sat, 12 Dec 2026 01:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039803;
	bh=AhYZUku7bPFQv1d1Oqxorqq673fLTN7+CNphe5d83e4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PINcALOmjzAB5NUeit498q1Dhun6L7wtLuRXLM1DPpmj0nFq1LjVYj31cqRI9koLK
	 zw1HEGEv5rJtan9bUS14/yS1p9P0qI1vDvFy4C7Nba17L6y+PM2xi5IpwgQeYxTrBH
	 nIwfl9zF36tILIs55rN4X73cRc5Kcq7OBUqrCjMzIuiU5eF9/2K3lNRtVlea+I6/CN
	 2dvMPkrW9/otgZj+uT+bptA7P+1qM6hMZEX9OWWQnk24rDufdEGxvWbqVl4sQGCGY3
	 2MOohDwH8IpScZsc2EBqEK3CByDoqsFciOuwI89juEqDKdKQgBiZRIbxr4yH61MLtj
	 NorTxRBOhUBWw==
Date: Sat, 12 Dec 2026 01:43:20 +0000
From: Harry Yoo <harry@kernel.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Muchun Song <muchun.song@linux.dev>, Hui Zhu <hui.zhu@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, Hui Zhu <zhuhui@kylinos.cn>, stable@vger.kernel.org
Subject: Re: [PATCH] Revert "mm: memcg: skip the RCU lock when the memcg is
 not dying"
Message-ID: <axykLT7fJrLzXBG4@thinkstation>
References: <20261210083855.482119-1-hui.zhu@linux.dev>
 <20261210113941.b2315ed4d0c5de07b380d50b@linux-foundation.org>
 <5DB37449-98A0-4755-A3E9-0BA487BED23C@linux.dev>
 <20261210192531.eab18d91d2400ef411dde389@linux-foundation.org>
 <CAO9r8zMkr5YFCXzJcK78uY+gakEsX4DSSOpaZOH=aefO9_sLqA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAO9r8zMkr5YFCXzJcK78uY+gakEsX4DSSOpaZOH=aefO9_sLqA@mail.gmail.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 11C9A180005
X-Rspamd-Server: rspam03
X-Stat-Signature: 9b3p3dbhtcz6obcqnmxcs3femix96ff8
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797039803-793437
X-HE-Meta: U2FsdGVkX19ib6uE4aytgmOgs7t1KUlPhDv2EmvVKlQQb5yjfQQsLfDWBW3Uv6EtXwVrJ0OPn8tXEAwwxbE+KJM69VUWvxx9VBZXvZG+DSf3PopQk+EEsVx/UsjKXfK1RY84tV4QS0lacGGwV4g7N995QMD7liag8Ikrl2cHHCMVlSRfcD7ch/CJa2Z4XfImcXHBK7bARHj9nooMYA5tPUIL5lAA5QPo2GjlLQm8PEMg/ez9HGEbRlBORvSJL5xHEBxLBfRi77o/8BpFhgWiqvsvHWtRPmWHACErekSrdq5jqTeImVbiivp4hDebnbYPbfvH/tkoGcZGrohrqZDih8aew1bIaHHcx5Tx9wuTR/mutC7NDMTp5yIo/lFNAnnMxNW+IAy7W71y3K2oNQ6yWc4gvDHHSbuQkP6Zi522M+OCVJM50e3YHoHBvV4cDs40dv7FZnqotnTAS61XMmv2lNSp4rSxtsKBT0I9V/VZc0dyJCXtm/oXGjHJzG4SpsHSRqhQk4+MYDZkhtjU6K/wBIZNBUbRHqYxIZDzvyFXB/zJsq2JEm8xCQAHY9JVyOixcRJd01qIxxZrQNtmZMevi6uGPgQfYcBdMPR9ndlzgkblSZ5ZeRMMrPioQeZIMtq8UJdPqPsqc/bqqfFzYSuCkIIuHP7k0hpyK2AzNm7Zco8dbTHEwWyPviXSE8ljKa2FhMme9B5V8Aq+clSmJ4DWWhDxFHYlqrVTpIo2hZx7wL0hTJUrWH9UcH/B5mU5Wpmhr/BvHI9aBJjL9OLJsQHUiqk3KDlgOKbchSdnVB5UzDMomaYiTT0On3yG0POIzKHcGuHwYiGJ1VnimRXgBnjLt0AeKJa88F2cWxz2yRLk01JBWWIDq8BTDf4g714z+GVl7HLMZB4cLQkN8tCUjnNJlZpRhEZCbedzvQjW2hssOkUyC5aNUmO/uvCUMI5D2sgQhzSTaNk4tQY/9VFx/Ig
 XR2Hl1FC
 UYS4Fk0DpNFJggS3rggErSPXGibOG4Gj4sAnLt5leNgctF4cVNGuNpKahja95732Uy45xI3a91t4NEEWhXp/kiK+V6rTNZ2v6E+Y3uuRSjCqCMPT8EXXWRja7QD4z5KI4grvtJWFFlQxX4phrABd8Jr2I/ogLuzqDKM5S+K/MER8PIwIRhKPDqPscUwwCkyTUKBoCFPhaeCso0mAs9lXYFCzC/UnOvd8tPLyE0flxpl/yMYyUJEf+CxkWwqGTIlDM7/ASJux6Gqvj9ZlW47QFx0+4L86E4LN3iPui8vnbsGkdjZFP7LV/KbLpkVX0VFTtJXWX16j7YrE7zGe3OIRECsxJQaC4Mll3wRflxD1TwockqoEbubJWTCJli8ATuf/60Vjrnvo/ROI/o8ZgTqvFiglRXv10V/l1ZQlBWF58AR4/LWHt3W700MMVL9Xvg+wcT3nHlhC96aIA7pze2oTHOCM6pWB30u0T1fJTbysJLfMn7VGfoLhrD3bW7/aRqi1go41H
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 05:15:17PM -0800, Yosry Ahmed wrote:
> > @@ -915,17 +915,6 @@ static long memcg_state_val_in_pages(int
> >  static inline struct mem_cgroup *
> >  get_non_dying_memcg_start(struct mem_cgroup *memcg, bool *rcu_locked)
> >  {
> > -       /*
> > -        * Fast path: the caller holds a reference to @memcg, so reading
> > -        * its CSS_DYING flag without the RCU lock is safe.  The RCU lock
> > -        * is only needed to walk up to a non-dying ancestor, which
> > -        * happens only while a memcg is actually being offlined.
> > -        */
> > -       if (!memcg_is_dying(memcg)) {
> > -               *rcu_locked = false;
> > -               return memcg;
> > -       }
> > -
> >         rcu_read_lock();
> >         *rcu_locked = true;
> >
>
> Do we still need to keep rcu_locked around?

No, we don't need that anymore.

7ee68fff2ba67 ("mm: memcg: redirect stats updates of dying memcgs for
all hierarchies") made it unnecessary.

Sounds like a good follow up?

-- 
Cheers,
Harry / Hyeonggon

