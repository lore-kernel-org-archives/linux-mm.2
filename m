Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62B53606A327
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 01:33:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kR30iXdD
Received: by kanga.kvack.org (Postfix)
	id 6A11A6B05C7; Fri, 11 Dec 2026 20:33:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 62B096B05C8; Fri, 11 Dec 2026 20:33:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 519336B05C9; Fri, 11 Dec 2026 20:33:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 291CB6B05C7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:33:01 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 7DB3440C29
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:33:01 +0000 (UTC)
X-FDA: 85533607362.08.2C60CA5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id DB8C480012
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:32:59 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kR30iXdD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797039180;
	b=I0u2rXUxQPW5siu22KueLcScS9d8uBn798G5h1mTGShgS1b5vBNPKbqxzMHlfk+sNBxLRe
	uqAn8U7ERzk1B84hzmFDXSZ/rZnn4g/6WKW4vZoIiwX7Oc7KOtNp9zPqjGny1w24mvlTjj
	uzCS2JurUTrKbqsaRtNxXkycwYr7uCU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797039180;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WV1w+mvcdWJh/Cu6owDIUrFJhuOuwl/+NrN+R+hG6Fk=;
	b=bVOYO4BZsdv/wrNnnnKXUiFacU3nzdgDEoMY4O3Ai+/FyVxR5smOAeWX+RJVpWiIe7JHxy
	+89FTSKn6RfVPrh+MJ06auS5Ql5Psqgmh73adcOBwwzcIJRNtL08bJMfaIs5JOllQ81F8s
	eN6zALxImiDC8MKotLMZQ0gTk2MAjsI=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kR30iXdD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 65FC361B45;
	Sat, 12 Dec 2026 01:32:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E62DC1F00936;
	Sat, 12 Dec 2026 01:32:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039179;
	bh=WV1w+mvcdWJh/Cu6owDIUrFJhuOuwl/+NrN+R+hG6Fk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kR30iXdDturXCKe8IMkjvxao9J7L79V0OdSXUT6zPF6LgO7RKsBtAgr+2CZ7zlHxR
	 jrRGyFu5VSfcZkkYVfXhlFSLI4Bjla6MB8xqG76XSlTpwCpa8jCzRZ/JzvN2PH9VTm
	 mtgGRjJpLPcVukGXNk0ZAbU46kDT/uKArE5q4FRcgYn7kqQiYN3DuPewLc4GedexGn
	 okUpY+kYLCzjlFYciIwCBGGGARgQIwC9/yKt+7fzBoe1LnYBBolbfNfzTQxmk5Gg3Q
	 44uKyPFcaZtchLdcBg6/u5nE+4pbEBlcucqTftvYwp7KvqHy1bIV4skb5YLbnFAH5E
	 Ez+yuCI0GQ3Mg==
From: SJ Park <sj@kernel.org>
To: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Krishna Iyer <kiyer@crusoe.ai>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: mm/damon: CPU TLB hides THP accesses (damon-tests THP 'always' case)
Date: Fri, 11 Dec 2026 17:32:46 -0800
Message-ID: <20261212013246.100430-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211185137.142553-1-bxrrosbusiness@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: juuusdkcd8if6jdy9hh6f1564q4hdap6
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: DB8C480012
X-HE-Tag: 1797039179-219418
X-HE-Meta: U2FsdGVkX19kjRZp4ZfKCrjqhnRI5158o2JbsZltuRnz6Rr0drrGNwk+I+Dzd/aOEE+tnotCOD5F8OFcS8/5itHGHrknwZIB3x/N+nAsdBPyRzGJeJZRPoxK65sTue3ZeJRoio199rVvOMWh5WP2gJc+YkJmnUAjBn2MvvAegEVobivOGfvmbn4qzmSby1JWdIUW94f5r7SH2Gm3HdWovDuha3c3Gb3G6ehF4vg81Dn7tgWo5LaOC5vYXykC4uuh8B8/oKxTiRWPhg6DvyDM25ftgLdlMmbuh7QpsCQasKNG7XzMEzVbbVJ8SHQoBkRtDnxJ1u+L5cTxvEoIvOPX93GbPl/O5mexwCYxhf3fTPEqkPJcgYvZG7N5wos2OmhddkHUzyUrLd6E8tnrqMFcNPRU79AVWOTj8ze630CrXc12FbwjIayLLYJxiK6BKmtlFTSVuO+jenh8tKjhZSCqXjEJZ6WtGiy1PTd1D5Dd6LClRpBvRGpVNsLX3qYCN8yV9m//9JTtgzhRZ70kfyrAlae4FOCXQpEX8/qAr0qTxbdm/h9/YdxBu/r2md3AwLOJPXoLBsLabvwLY1ddPzdms5Ix8l9YffslDxUB6HVLD+UeBFFwK+K4aUAiqxB/mXaGzIwIKMd9YKp4o3aRpboAhxgozxOnenFcXA7G3/IdM1Ns1jhajqlJkndxpKBVDZY1Yh0GIa+cEc/0VFl7mGc3AuWTZKscksqEusjt+5MgA57ev6f4ABkfonhpBZNkryAQZuC7NNKLOF4di853Xpc36Ic6NjDGVK1Dv0wp09xKGROGnzSxWjGQ37eywQ5pPjwMOUOcbXBO7pOt+G5amxlDMsdUnDAnYJMaVzlP6iSoLbHdGe2URpOKhRcwONp4yLSfi2i4UtmOkgXY7RoJ5IvmlfZ4C71OVwiyhPF74dZk2LrnNkKuwoEMQiejwocdbosnbL71PDS81DQtf6PxbCe
 tiT+zaBe
 ycyMcFKBFXKJ3XWs/9phHAuIhe2MeUSsEsXQpcvBXAD2GMpHYa1kG1iZ+zCYYqACs88qWlxlKvcwgCqJdYGJzUTP02DQ1iafAgpRRuiCkgBt00cSv9dra8L0wNqwbxreKYA5ZqgGfQuYDOqoODkWpRS7UFmBL3WrzSiGYaaCPxRaex5PQ6lWV6QkEkCwmUbPBvOzXk8fWNjtuJm1GUnIWNFIBSvryo2DuZvrU4Zt+Oeye53oB+4LTw/qeFiJKHZCjzKANicpkMaxApHMABr/mxbcs0OqjBYUkxVT6c5AhjdUCTB5rBsHI3OezspuErLm+RKE0/39pu9Wu05TdJKq34AAKmWcRRa467pIpMegCT5CQMVmVs16ycF4mjanaSzPD/7vN2fbnDad1L7QPUkCrsHr83VbQb7cw6KtRh+c+XSrVM7on9x6sKF2x+SCH68OGk59ptywxQIH9FEtT+2uBuVfj5QhiuwGzIO3q
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 18:51:36 +0000 Guilherme Pinto Barros <bxrrosbusiness@gmail.com> wrote:

> On Fri, 11 Dec 2026 08:15:48 -0800 SJ Park <sj@kernel.org> wrote:
> 
> [...]
> > What is the real problem that you want to fix?  Just DAMON selftest reliance?
> > Or, do you have some real issues?
> 
> Honestly, the selftest led me here.
> 
> But the blind spot also hits actions that need to find hot memory.
> With vaddr migrate_hot (256b0c7faa84) in a 2-node VM, 512 MiB of hot
> THP was never migrated in 40 s (DAMON saw 0/20).  With
> set_flush_pgidle, all 512 MiB moved within 8 s.  paddr is likely
> affected too, but I have not tested it.

Well, in real production systems that runs long time, 32 seconds might not be a
big deal.  Rather, they would dislike too quick responses.  In production,
sometimes stability matters more than spiky performance.

> 
> Since it is a prep, only users who enable it pay the flush cost.

This is true.  I believe having new prep action that flushes the TLB entry is
not adding a problem to existing users.

But I still worry about if we are adding a new ABI that must be supported long
term, but ain't be used by real users.

Krishna showed the problem could be real, in real systems having 1 GiB hugetlb
pages for nearly all of the system memory.  But still didn't show real impact.

So I'm still not quite sure if having the new prep is the right way.  I hope I
could have more clue about if the new feature will really be used.  But at the
same time I feel like I'm worrying too much.

So, if others don't object, please go ahead.  I was particularly wondering if
Krishna is already doing a similar work.  Apparently not, since he didn't
respond yet.  Please chime in if not or you have any comment, Krishna.

Guilherme, nevertheless, please try to find and add good justifications when
you post a patch for the new prep action.  I appreciate you taking a look here
and volunteering to contribute your time.


Thanks,
SJ

[...]

