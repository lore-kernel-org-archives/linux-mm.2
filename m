Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 55AD8606A683
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 16:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dxcf00tG
Received: by kanga.kvack.org (Postfix)
	id 789956B05D1; Mon,  7 Dec 2026 11:15:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7610C6B05FF; Mon,  7 Dec 2026 11:15:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 69ECA6B0600; Mon,  7 Dec 2026 11:15:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 478126B05D1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:15:07 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id DE4EA1A097A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:15:06 +0000 (UTC)
X-FDA: 85517686212.20.8BB209B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 35D8F140006
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:15:05 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Dxcf00tG;
	spf=pass (imf23.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796660105;
	b=LqhRC6ipR6X1D+qaGlT8VsqMpprxxPdO9zZvF5W3ZFfBYgIbIF1C6uJzmcUc+5ZcBvHc4K
	wV7oa4fWUJC+ELWZyH6QsjHZn4iQnFvquRL2Sg6lekJezMp2mE08WJIAfvYeFLG71FNvVE
	uQ+TntSBXJ+C0aR4JogbY2XssQeKHPY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796660105;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UEyT5RcmB9HIUt6MaQfrlDkMWfIfrzM27wG6HeidBl0=;
	b=lqoyYzFdKguAz8jzoW4WJWzySGSDi9uBbuwVxSjbqrX5C3rB8NRFVBEDBI6UpG2hDWrFNq
	s9XSGhKBLjKZJTlwmwx1ecFWm8U05lVLqd+QZD/LzGek0ET13DZEubIv2R97jiOBfYbO96
	9H6twQs/FY8lS3K+ZJIXd9aMrd669XY=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Dxcf00tG;
	spf=pass (imf23.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B6160621E0;
	Mon,  7 Dec 2026 16:15:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E434B1F00A07;
	Mon,  7 Dec 2026 16:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660104;
	bh=UEyT5RcmB9HIUt6MaQfrlDkMWfIfrzM27wG6HeidBl0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Dxcf00tGy8SDJq682m13qKrb458+HvBLk7pBZF/odQEJofgRKKgDm4WBSOd83S23G
	 +3rYzDVCM8caMv7cidpFz8h2WiUiYt4oqsp21ipO7RNtHZYsJevkQ6eCdMlXW3w6B+
	 8NiLMq1DAd1kUGx5m8XcXYI3X0NgCLWvpWJPYbNlvNLfA45UF/hCRXiwTueFkmjvqC
	 PUEYGPQR2jaOMpelvViXdZmTMBokkypRM/dklvi+mSwuW7E59MbUJQNm3s2wuJWVYn
	 BTg+wGSpadwwIfQUhdGz5+9E9UaGzneIClpfDdgnm2o9kgiPPlV5A/TIyz8YfaMc3p
	 Qr3CsdIXG5QoQ==
From: "Harry Yoo (Meta)" <harry@kernel.org>
To: Vlastimil Babka <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
Cc: kernel-team@meta.com,
	Catalin Marinas <catalin.marinas@arm.com>,
	Breno Leitao <leitao@debian.org>,
	Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	syzbot+527fed49e5b988882c9a@syzkaller.appspotmail.com,
	syzbot+4d078516add5f4f12cea@syzkaller.appspotmail.com
Subject: Re: [PATCH v2] mm/slub: don't let kmemleak report rcu sheaves
Date: Mon,  7 Dec 2026 16:14:58 +0000
Message-ID: <179666007834.2350166.56771120146200553.b4-ty@b4>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261123152313.359601-1-ngocthang2710.1999@gmail.com>
References: <20261123152313.359601-1-ngocthang2710.1999@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 35D8F140006
X-Rspam-User:
X-Stat-Signature: 3ghfojzkpkb96ahh5o9bdgeqf69whiyt
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796660105-442025
X-HE-Meta: U2FsdGVkX1/pu0JqcLQcnUU3HTTiBmTQjntIAha5hHokZMECZiy9SLrXmI17PD1Ad/IpGTWHrSsIieVNAhWjvsfMX50v2R6JE3D5hM0ymF+oMi4XyHIW7SZbqUgfW5ST3+FA6cz/rjzuBRvwvxkPyIta3lVZYc1t4UHrpKkHGf/IbKUypsfwcXVS1/XIZ9CdSnqACYSHxv4v+oEbkB3nnItm/FB9TEHozrOY0b0mt5u7xb1A5MeUGE6lQfsQYn6zHoMHw0PoerLCZiVW16JD5gii+2y1cvkZR0gx/lh0APjdJjwSneiUqxZfwQKGHJ7I7mv/IB3jxZBPS0b2eEkb4TTvDwlJqF4yAasii1zer+6sFw2d3XKfVC01kOX+LvfSA7ZBFbKftJVkN3GZHfyW0c6aPFrolYGg8QuKTI493I5WOuLg6omPImizXHD2IJjPMnKra9o0HSK2XuZDZMwZeyf8AGk2Qx9WMR5Ta5QpLMQpBl9pEyPLhqa48s1TSplJvcMYT045g7MosDcdbWQmN3EteqSZuLhQQ518KZ9d+GGIsV4Rv0rDnZunVZXk6YpMKNsQuVscoRwqE1afdqstlS2wA2DnhcLCFwhQf5AZH9JTIPNoBUxzWwHR4IJJq/r0R8bNBSiApUqEWOPV2Zgnck5leW9ZH2Mo66myMXuk96Mhh+LCdLW162SQK/n8RjOkDgkZpoQ5c+Mzmgb0JuOXenr3JzQKatIAKh/BZPqOFWDcDMeiFoHiPqxhyXA9J3mpsUpY5/HJG/W4VZU5RSwXW3S+qfnRsr6xVcRj9nDsPe+ijauozuuVqcYEIFklvCsR6wjPaWA5bvTJyCFgVO2JC5QAMGGzbngQER/CARmoH/OtMrOpfFDA3EPRd2u9LyiGYgyaqC4CDsVWksfYmF7AhCuablpAPqYq+t7fLWt3xaLOToFJMthPj/IukFmwe+4w3MpPXp5W7jpGKBRcXN1
 7NlcYFTl
 wnMsMKpgS7nMnTElhwV3lAgWxsT70GM5BRGlogy2YPmKawA7gP3j25FfSX6tIrZQPRxxZw1pX9W0LyDH8etZVSnpsaOQAVqow5PoxWCjSpP2NbZVOpUzmnflySA63P++SsiCYITeyo/pCeH+Edjmv7C+jk5WCgDsvY8TVatQDzUzaMoe8cdtyR4ue/Z8YUTTVaGCACAkVY0UJwAzAwUrxwE+nE++SxsiyFsDGk7GLjFDiwpli2nXKJwjswJ3RKf4+374/u+B92E28tz2OgrK8tsLr5la6qUkJMRvRRxcIoULKm6WqnI/+tAmdIXEWRdpDTVG2wQImQuEnU0zWF7i2zgFAbgQgCLpapXDh134eu50PBpF2GGux0fOIVaeBfbIwpCw+Q3F7MW/i2ICwi1chIqesLovXb/PvF07W14W4xGpYlhiK2ZsCDlEb4xGdiipqRTvI9pw+Bc3JUxVhjwGU8LJU5j2peeMw+kC0TSDIqgC/mhoN3HgAdExYWjp5ysYDCUmnpAsVCP6qmandwZz3VCES2+Sc1USGpyhnkrtY4ZKN/N7KflkWF3EM/0KHPhfEvKlQiYpzzzMY1DaSLXbyExO1P+0r8Z+/WgO7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 23 Nov 2026 22:23:13 +0700, Nguyen Ngoc Thang wrote:
> kmemleak reports sheaves as leaked:
> 
>   unreferenced object 0xffff8881009d4e00 (size 512):
>     hex dump (first 32 bytes):
>       b0 7e 81 2d 81 88 ff ff 60 bd b3 81 ff ff ff ff
>       00 12 04 00 81 88 ff ff 3c 00 00 00 00 00 00 00
>     backtrace:
>       __alloc_empty_sheaf mm/slub.c:2854 [inline]
>       alloc_empty_sheaf mm/slub.c:2874 [inline]
>       __pcs_replace_full_main+0xf7/0x330 mm/slub.c:6094
>       free_to_pcs mm/slub.c:6147 [inline]
>       kfree+0x353/0x390 mm/slub.c:6923
> 
> [...]

Applied to mm/slab.git slab/for-next, thanks!

[1/1] mm/slub: don't let kmemleak report rcu sheaves
      commit: 9d776af4833ace38e43e120ab077db8895493fc4

-- 
Cheers,
Harry / Hyeonggon


