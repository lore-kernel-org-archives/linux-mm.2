Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0300606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 01:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aBWKgrP0
Received: by kanga.kvack.org (Postfix)
	id BA6806B05BA; Mon, 14 Dec 2026 20:03:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B7EAB6B05BB; Mon, 14 Dec 2026 20:03:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ABB206B05BC; Mon, 14 Dec 2026 20:03:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2F5506B05BA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:03:21 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C113A1A0288
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:03:20 +0000 (UTC)
X-FDA: 85544418960.28.D786043
Received: from mta0.migadu.com (out-217.mta0.migadu.com [91.218.175.217])
	by imf20.hostedemail.com (Postfix) with ESMTP id 9CA7C1C0018
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:03:18 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=aBWKgrP0;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.217 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797296599;
	b=DEu2svRlIdVCFCnQWSNbzab1pf/kAk+mpLWqrgnptQOnF3kCi+6DJD+F9LAEXb8aYJONHw
	dQsoKt5As7MAgtoW3FNDKXNpkS8f+PGnbmuim6ltP8sK6CRip8YidQ3bXhu5DK8yIIZjel
	69VMBaqFPTRlOfO8iH+IXALWk6gp7bU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797296599;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jVV+IOezuoaQtfzyRfqtBgIK0qx4wrelyX1cH4oAngU=;
	b=pYhWi7gCpgI/pldWWtHYmqI0KSMYTU8vEnNTdo3/KNK42fI7yVUSit1r7/1O49twiPrerO
	tbZWysXUR1DQI2yPlMl/mK8klY58Ve5zyNW2eZZgwbvy8IKboBe8Z6FFQ05mHTY2RU+EDQ
	BeZDN0re/MB8mpwY/x17ThH2UCXHotY=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=aBWKgrP0;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.217 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=tk9EBBP6VI0kCDFLCQpnC2sOgnRqwZm5U9WFJbYo8BM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797296595; v=1; x=1797901395;
 b=aBWKgrP0g23Tsm3MA+NB+o5CMlBbmtph/N1R0VrVZ13+UbpmWqNApLOWqcgbKhAIcf+YRVev
 6PZ4nJ0a0qDerTsKCAIqAg6KReo5e8iUDHEckK9ONyaiz2J4nXgnkp33yizTD63CaywyUG0wLg4
 mJakWGbXfYueGc/YiV8Dl5Z8=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id e4f2b508015ea547;
	Tue, 15 Dec 2026 01:03:15 +0000
X-Mizu-Trace-ID: e4f2b508015ea547
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 09:03:08 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Ridong Chen <ridong.chen@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
	Michal Hocko <mhocko@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Yu Zhao <yuzhao@google.com>, Kalesh Singh <kaleshsingh@google.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Charan Teja Kalla <quic_charante@quicinc.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, Ridong Chen <chenridong@xiaomi.com>
Subject: Re: [PATCH] mm/mglru: account refaults regardless of the evicting
 memcg
Message-ID: <ayCRzKhQSJS8WeHm@fedora>
References: <20261211073611.3162162-1-ridong.chen@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211073611.3162162-1-ridong.chen@linux.dev>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: c9875xxwdba63u1khckuiw7w7rk5rfk7
X-Rspamd-Queue-Id: 9CA7C1C0018
X-HE-Tag: 1797296598-164779
X-HE-Meta: U2FsdGVkX1/eAE5Yed6MuiX9iQ/3aGDLhFtAp8/6sMsg2UEYhR5PMDUTQQryppmyc3mSTDEuCMwWldsl+V8e8ZZ+aqovUs8z9ir0DBIgG6o9aGgdQ8LtXf6w1oPZEyk1QhDgAdtTJFM2YgrbV1aOhAWebiRmQyufl/j8AANgr7pLljQZLT2Ha78J6WbXtg6gktdXysvJuKo6Sfej0IK8RDzmQAqsqDhRjcpXi4n2uXuAbzpIZy1BCeA8nWkhIY90/dLtNz2Xmzt7ftk5KmTMIPaCely7Zq94mRQyk/gerXxshbpa9gfWFCnD1rvpvb0xKsJB1Vmj1ESHFC0POCiTigNIJBo5kS8Ay2uXxDwpGyN3OWlhnzzeS8nOeuMWIW+HqzsXl2Zr5bmlObcpIuK8e598q9Knl1OUiCG0cMPOltX7Y39t8Y7+a+xUpGRdXG0DNmP4G8kLOW8nfS5AoeyEVnUjrn5j3ENHP8blmCCbq8me0tbg1JKl0YBe5CTi9v/8FufdWPLyFh1ndTm+tkZ4nToYP2GOT1NzGVKLjFbw9LvxrYkqwcSNYKgUm/HISM1uOPei1Qra/EMoe0vsl1rkGxZb1Y6g29BqPCIRflNr4REhni49B++BeiDlSaO+aqY1Zdo4aOTwdl3T3NhA1hCYBD1P5Yz2VRQ3TU6NGrPgkY3MFvBDlqZP6wX+oBp0HrpozUY/p+azQBx5IwsaRk/1XpnDPK7ffugTfJl7wA0bQPYxWz/jKGRkjouppmj39nGpdb2iO2HkigcRVkFZXseXn1vV5nZzGh0e56B0IKLNqncN6dhD9pMW/XcySnQdaXnB/XouNeXtUQWe+1Oc9I3FMbijxeQiURBPot0jigzCtUlHoyxa8GSigmI0iCeb0ASVFXvlondDAclxtkcxAsQQ/fdWdh8taVPJyxBu03k/eOkVw3Sslk9uS8Gqic934fzQu7iWflp3Xtog/Hz7nA2
 Et7ORLuN
 CIpv0U5jhNSZoLCk+K2OIT+2Aec8opIjWKsbl80BTv02niEoDPbKoAU4FhlfS3nnyEbeeK5kAEB38AW/Jbxvj7rwc3yC4ZGGq2DyXVYCiO6i8fgcogBoBvZJr+xy2HjsIWKVQ70acJ5+e+kH7/ZVnrUNsPLwapmSSx48yHx8dSUCKYU0+LwleepdPX2JQl9DmVwueISISFj1/+gPf7FVkxVk7yPqMto4BFq6CpOspmgf/lyQx3TAcIZniDxr0ukiflbJHCtRr7K9okSy282fGrkqw5itrW1ekcai2rDQxukHtUakO0aqPm7JAgrKcte785cqgsrowUYEgdrbw1gSi0UQCfVZdGNzskh8SLLsuTsnS6qU3IQ+E6E2GQ2/yS0SFZaMjl6x1j3ugAM+dz52+J4Wv57k3Hn8rBYsT+IfDmcjEI94CzClGAvGri2QKrNudiPxEG0XGhrCu1N3fvk32mz3lQDZ/s/yLM8R1T+b9YLgvdGPaJQI1JzihC3vTmizHtKL/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 at 03:36pm, Ridong Chen wrote:
> From: Ridong Chen <chenridong@xiaomi.com>
> 
> lru_gen_refault() only counts WORKINGSET_REFAULT when the lruvec
> decoded from the shadow entry matches the lruvec of the refaulting
> folio.  When a folio is evicted from one memcg and faulted back in from
> another, the refault is dropped from the statistics entirely.  This
> happens whenever file pages are shared between memcgs, and also when
> the evicting memcg has been removed in the meantime: its private ID is
> gone, so the shadow resolves to the root lruvec.
> 
> The classic LRU accounts the refault to the memcg that owns the folio
> now and only uses the shadow's memcg for the activation decision.
> Reading a 200M file in memcg A, reclaiming it, then reading it again
> from a sibling memcg B gives:
> 
>                               workingset_refault_file
>                            classic   MGLRU   MGLRU, patched
>   A kept                    +48648      +0          +48643
>   A removed                 +48648      +0          +48643
>   read back in A            +48648  +48643          +48643
> 
> Userspace that watches refaults to detect thrashing, such as Android's
> LMKD, does not see these refaults.
> 
> Account the refault to the folio's lruvec before looking at the shadow,
> like workingset_refault() does.  The per-tier refault stats and the
> workingset handling still require the lruvec the folio was evicted
> from, since they feed that lruvec's PID controller together with its
> eviction stats.
> 
> Fixes: 3af0191a594d ("Multi-gen LRU: fix workingset accounting")
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---
>  mm/workingset.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/workingset.c b/mm/workingset.c
> index 1504f91cdca5..475b390977f2 100644
> --- a/mm/workingset.c
> +++ b/mm/workingset.c
> @@ -302,12 +302,12 @@ static void lru_gen_refault(struct folio *folio, void *shadow)
>  
>  	rcu_read_lock();
>  
> +	mod_lruvec_state(folio_lruvec(folio), WORKINGSET_REFAULT_BASE + type, delta);
> +
>  	recent = lru_gen_test_recent(shadow, &lruvec, &token, &workingset, type);
>  	if (lruvec != folio_lruvec(folio))
>  		goto unlock;
>  
> -	mod_lruvec_state(lruvec, WORKINGSET_REFAULT_BASE + type, delta);
> -
>  	if (!recent)

LGTM,

Reviewed-by: Baoquan He <baoquan.he@linux.dev>

>  		goto unlock;
>  
> -- 
> 2.34.1
> 

