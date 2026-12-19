Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8001A606A684
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 15:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ee/VCINd
Received: by kanga.kvack.org (Postfix)
	id 4C8446B05B0; Sat, 19 Dec 2026 10:46:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 49F1F6B05B1; Sat, 19 Dec 2026 10:46:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3DC436B05B2; Sat, 19 Dec 2026 10:46:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CAF2C6B05B0
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 10:46:12 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 2D931A835C
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 15:46:12 +0000 (UTC)
X-FDA: 85561158984.12.EE6F2A5
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	by imf21.hostedemail.com (Postfix) with ESMTP id 0318C1C0010
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 15:46:08 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b="ee/VCINd";
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf21.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.114 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797695170;
	b=kQAlsh9JOwQ05tcxuswjVxI68xEY9glN9agaCvMRi38UD92+QoCChemNHnWy3sLU1Sro++
	Ob3PezukeCx0PDBpcqKo0wVlaCKx7AzdAA6Ev9WcLkhZvhpY4kwdx2QMBJx0FA3o3dDEXV
	GN5oVtaBhOVkBDU8vlcM4oVu5w64lIY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797695170;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pPU/Mwapr2l6bJDI5O21c04YwswjwzbQc5CjrctOuNo=;
	b=m+qEVD+x76e7sNVsTYZvy6POht6qW4VYZGRicIjBLlBg+SxD0Obtvl2sWCKFJ7rAFP/MPJ
	vzwRHQmf1dYJp7JuzxkLI90ml9mppQqXCRRB59qxOeqLd8JkD6XY+yDTLt+xZMLtsu4h5Y
	wf+xNNW9oSpxbDa/pPNDTKCt51xHCbs=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b="ee/VCINd";
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf21.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.114 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797695163; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=pPU/Mwapr2l6bJDI5O21c04YwswjwzbQc5CjrctOuNo=;
 b=ee/VCINdmJ0Z+Iwu3mQbmPY3hoNibclMBV1WgHqd2rRndLtfd8XUslmwctgxgkezz3NXfg
 4NaOPcfYBhp8x/VsKWUjEN/k/Bys0Us7rV/loR+hQF/aT7rAxzNIS1EpOOTahDl1iJ97it
 tMUyj3xpw/xkjBtYiSEhK10QWpMQXgTh2augKRzHzOPuNMRk7ISrgPYTxA2qQhFfOnrJnt
 gFAOjrVrwa3RZVvUTuBOo8WHrfvAiugQdZ4g9RWO/78EIkV/7w1S+yEpmzxAmjDzrXtLzx
 v3BhE6q5cqqVrw9nAIMC3LwzifqTrFK8JBEHUacIPM2Xv6lTZQuw7gAIXf5OXQ==
Date: Sat, 19 Dec 2026 23:45:43 +0800
In-Reply-To: <179759216201.453210.8816161408135261612.b4-reply@b4>
To: "Aveline Noir" <jm5905938@gmail.com>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
Subject: Re: [PATCH v3 2/2] mm/mglru: cap priority in lruvec_is_reclaimable()
Cc: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Barry Song" <baohua@kernel.org>, "Kairui Song" <kasong@tencent.com>, 
	"Bo Zhang" <zhangbo56@xiaomi.com>, 
	"Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, 
	"Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Yu Zhao" <yuzhao@google.com>, "wang lian" <lianux.mm@gmail.com>, 
	"Sashiko" <sashiko-bot@kernel.org>, <linux-mm@kvack.org>, 
	<linux-kernel@vger.kernel.org>
X-Lms-Return-Path: <lba+26b26a6b9+b2e2ec+kvack.org+liuxiang.277@bytedance.com>
References: <20261216084713.3037720-1-liuxiang.277@bytedance.com> <20261216084713.3037720-3-liuxiang.277@bytedance.com> <179759216201.453210.8816161408135261612.b4-reply@b4>
Message-Id: <20261219154543.3493735-1-liuxiang.277@bytedance.com>
X-Mailer: git-send-email 2.20.1
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: busun5qru35kzs9ot36hm6db5wadyds7
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0318C1C0010
X-HE-Tag: 1797695168-506452
X-HE-Meta: U2FsdGVkX1/IEnfYRWN8Dixn/cklNCIEa47EBirpEtIe3ythmQBEfTVIPHszvwmdt/siYJzkCTy01eE6dydhMb79Kl/AtYXiOJLpTpeTEfI++ciI+kzASZVmQiZvis+gOaolaYc526mHxrkDSexgYrG/Tq02X9/2rwxhKs+6BnD5qU/WZ3M82YGu/E/6tGZaZ0sb92Sk90GO8xLHtyld7dZlF5BXOLNqgwcdBfFQQqAtZ08Ft4TZ5Vlrpo8wzQzPber8uZntQCWK6H1elo41PRuOiA2dnOCzrR56aealjDN105Auk6AiNAPjhawaHJvRIiOPMhvxy9y5w2aHm3QINYVLSnUDhYF2hlTfczSgsYNu2MTWYjggCnOBg+JmmaOHuhtDcCAcvo58tNh39zfmtlDBt6SnlaMq8G3C3rZk1euIW1xhiR9D7et+zpQqn0mD1usj2Xk9xEWQnfY3JGez0XjbwQX/q7Qe1kAlnIrX1YWMYwirpIEcXlP2JhfalQmqNXfKiOvLX0vdf+FxarINH63oOicPfWe0WY8R7RzT579aQccqFz4wfbwAZ1jnJ7VhPA3DSEv8cI9YB/ZJtcg6NKep/kaU9frkuCcend9OeVjN6smWz0jxr/0wJh0a+3LGtvpHQiScGslJv01qy3ellB4kq6qGAoiS1dAF6bhDWDxUEjXT3SX8Ysupj/p4c0t3LiqKDVAnMgZBPelvyOR6er+we8SZTIdPB6gLsF77MZ3acF2GGf0F6ZE88vUizH7k5He7dk00NSg9UAMzgipThmQ1wW3+MVTqtAF8jqA9glud68Z3ZezlY5S7gP9m0yQ+szFG8DDYCUHTNLYt4cdzdNrI80C2G81FmnpiLF8cT8o2+M8OuANTaMHFSi/hy8LaK83Oc6TuZchVYP8AiWLG8jTjngP263h0Pq2Ca38+YE9cC7fxTItkPJk38JuRKHMCte3WE9pcllK0ftvohA8
 3g8OT8Cc
 VXX+pFBbF19QBg+dfRVaHzl5XjrtG+946+icvNTMqUupPQk5q+ICkV9IrdOnJZgmpEUU7prcsKxsDnmLhgH8stoW4sMX6b8ikSNzyJTqQ2lOqvDOiVBm0Z+wO4IzEeD9v73yEodj+0wYiC/Q/62hfx8oF5QYVRXByVjsOUYIdqD3w7hMJEMCOg7BRwcswJxuVv710a2pbtt1u2mWjACWuloCh+Lmkb4T0o1LOyhvRqLIQMZFo78dV81SCZffmPMJX5ipVI++lQyHSH5tx2dsZbPkU0L83GQvgQCRgetqiu+UHwEIqt6y8vqVsHWsxK+4mir8Vh4glAp8RfwKKu8s/IO50/Ul5WITEAgSOUToSMZvGKH/hKBJg/KhQ8hqj74kKh/5mihQdhGqDbJ8IFQ7ZwokblW055zBLWTBsMd/c7sUJXKdCND1NSomBSPAhzvpDoqVxCKstmCP6vKCNclliQ3QMpXuOMfEPcIYpXUbDaF2NwMczw9JAb6t4FyZFkUbHCJ9U
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Aveline,

On Fri, 18 Dec 2026 22:09:22 +1100 Aveline Noir wrote:
> v2 2/3 had Fixes: 30d77b7eef01 before it was squashed into this
> patch. Should it be kept here too?

Thanks for the review and the Reviewed-by tags on both patches!

7348cc91821b is the earliest root-cause commit (and an ancestor of
30d77b7eef01), so keeping Fixes: 7348cc91821b alone should already cover
it.  That said, since this patch also removes the ineffective
set_initial_priority() call added by 30d77b7eef01, I'm also fine with
including Fixes: 30d77b7eef01 ("mm/mglru: fix ineffective protection
calculation") if Andrew prefers when applying.

Thanks,
Xiang

