Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6F2B4606A332
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 13:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkfqTpVE
Received: by kanga.kvack.org (Postfix)
	id 97CC96B05B1; Sat,  5 Dec 2026 08:11:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 92DA26B05B2; Sat,  5 Dec 2026 08:11:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 843FA6B05B3; Sat,  5 Dec 2026 08:11:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 631D46B05B1
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 08:11:43 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 060251C3EAD
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:11:43 +0000 (UTC)
X-FDA: 85509966486.16.B2592AD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id E0D112000E
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:11:40 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hkfqTpVE;
	spf=pass (imf03.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796476301;
	b=m2U2wH3B9jje8pGrk42b7nQ9LDRbc8f48aFen+aPWLHBh+1qPsoI9YjkPxuW1OP9Pt8aeo
	bW8qfelby8/DeM7QUYk4//QHcMhHbcRwDyuAwA4uzb4bfbIElxNryTunZjlrxefDKF/jDV
	XESNRNqVq+U9Y8NuGatTiHjq1/9aCx4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796476301;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aIRus1Eat+hxd7GiThI/Id13Et2pPvhgr+W6fl2NxKc=;
	b=UAUdbn/2vJ5vrxy4E/VpU1/nhuswg22m4xY7qQqtpg1/UBFT5+Vzoh2g1bkeYOwg0suGJC
	O/OwDjFEydtzM0TEtIsBk6oHYp/UEx4zq3VjWJeusb9rxaSd95B3xuBEzadd5nAP9GE9bI
	26fZ6UYgR37sjp+P/rpmBTZrPZnLYcY=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hkfqTpVE;
	spf=pass (imf03.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3BC2745AAF;
	Sat,  5 Dec 2026 13:11:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 883FD1F00A07;
	Sat,  5 Dec 2026 13:11:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796476299;
	bh=aIRus1Eat+hxd7GiThI/Id13Et2pPvhgr+W6fl2NxKc=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=hkfqTpVEZARZ/4vbvO8+5i7guGNp2xqnU0vt8Zxd5Vk/155KtuKBNqQSs3ba+qJDX
	 Sc/7JDucWrIQkrHjkC0hr7HzNxYtVJ+H4aCgijYdHjPcp//fHcT1X6ZK8rwtdWMYJG
	 mh9KmctaUqeeklf1TuyJX6UT5wiJ8Gv1XCsjQTGta7LnpTktovF0U34ArBIaXKf66Q
	 rQXHhMw7+FbhlIQzLFRnRpwnS4zZM5EeDJD+jWUmxLNvt4xzmSXEoExqrqfFsj3Qk3
	 llbT4+yh8AFIBCh9qbmcRrFhX2saBwWkrbYIHO06/iy6pBKbjvqEiE0a0DHU5DAZpv
	 ha70j5INBh8SA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 17313780043;
	Sat,  5 Dec 2026 08:11:38 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Sat, 05 Dec 2026 08:11:38 -0500
X-ME-Sender: <xms:iQ0Ua96bzWzAPO-2ZGd1OVaoF8_Kgs6dGo-FhlR5xZk3t5MzvOiKlQ>
    <xme:iQ0Ua1ulyx1c6yzrch6RRQ7LmF25MHy4bwRV7-eSksLUN6Ngd7H1BT1EyQRTllF13
    yZ6CjlYkxBuGb60r0VPsHimO_2hDgvlmbm3b_0ADa81lEklpv1ht260>
X-ME-Proxy-Cause: dmFkZTENVPwwf7rNSrXtgy5yRvDna6LlDgPF3dJue4FF0+ZLLsZMQUOli4AqvUbOpddLyh
    iFYvN4nXm0a7RF592hOJk9ElQow3e0qKb0PX9uocLZZ1/IW9EvJt89l+a8bwdbCFN082vS
    5ssdjYL7gUe5xn31aBEv6vf+XqhiPk/2orbbocpl6WAGdP3X3v5JQKO+ax/6lSDMx9/qZj
    yh67E6y5pz3yXw+ozY6hMupjkcQrEXmdoomlKaxR4+7y6WQ+sMTHpMsqEizEIVqOELrnzj
    PEOdticmcSMyyOZp8N1/ZfWCnI5T80qWubSwOI0yQBwqLFawhffVOVUo7STf30L8dT3XVf
    cUMRP6lkJLFyq/VvqDyz2drYoxePPHhRfnIA0ew2MAB3ndIONA5QjVWwBQvwcg+EV57fWN
    6toRbTIQ2kIbmu9WEBu3FOKjMLiol9baWpPjRwwmieLqfFTBBi1c1aWEi66CwNP646pJg/
    FPgsLZaP++voUajvkTgMBMF6+qyu3bKSR/pVDpBWxuGkgEa2ZqF8mQ8HUzQDs3dIa7m96m
    d3vXjCe8nll+PboI2e4h9Cv4ozwqpsCGPmYYZZlfhaevtkYRIyj6Op6nI/Qq4DGxKg0ee5
    knHgeNWF9ruKb6tDKRUCwO3kxR4SF+tbLdXdQ/z3GyLUty8tOXeqOol4sNdA
X-ME-Proxy: <xmx:ig0Ua5cWBPBIXsAPTU5l1-0AFh4H_Yt5oZG8Ovd2-PkQbndMdTwDEQ>
    <xmx:ig0Ua8h9sG1rJxyfbQvF3QavTqQjhVuKqmiFmR-TFn0Y2GA1MKoMdw>
    <xmx:ig0Ua-k1VQaghq-HNH7n0VEG7M3bJru60JxISYlgI4xr4Ahq5QeSWg>
    <xmx:ig0Ua_gsEN-pYx4tTh8ZkTPMoiZ2TQavt0f-wm06yxlQJkjYtaV4ag>
    <xmx:ig0Ua782SwZTXwt1Y6jiX0KKJFy-1ae9GH-M9Eryko5FkKq937kjFSjq>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id D4D7BF60088; Sat,  5 Dec 2026 08:11:37 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AuvvtD4j5FdZ
Date: Sat, 05 Dec 2026 08:11:17 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
 eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
 martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, sched-ext@lists.linux.dev,
 cgroups@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 mason@kernel.org
Message-Id: <20261204233428.14861-2-mason@kernel.org>
In-Reply-To: <20261204233428.14861-1-mason@kernel.org>
References: <20261204233428.14861-1-mason@kernel.org>
Subject: [PATCH v2 1/8] tsacct: don't dereference a stale group_leader
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: E0D112000E
X-Rspamd-Server: rspam03
X-Stat-Signature: yjnprbya5y9i8j1ubnt4recspxxqmssc
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796476300-54541
X-HE-Meta: U2FsdGVkX1/Qu77TbMf2D03C3tiK/4qe38NeGExsbIYp+m0hbXBkBce5FLZ34J+Nqw/geKdxG6N4gXUg7K7wkXHJ1ABdeZEIHKWIb7EShjy4b1c21sDfmnKxJQtUBcbSX2YeBI488P7Ggo/DszzU+Wq6IQy7aw7WIyM4u73CRQwWmmR+LWgzWgGCsdY4IZ4MOF7caTSrxJ64oUkHcujaNAbnNEPvu0l1WclFOA4tJlVPBHTO9elVhJIYpQDC3Rznyek6ffOS5n1/82mHMgcQLFtro7aSok7xhoswoZxYQJ3lFHLFF+Y4uu9oyPPcSxAkln51yk9OOZ3iRI1HfKQxlOqdCNc3kV3ZJW2pf9iBZrEmVfH4YffBeMEfcE8XtBw7ADduCi29YMS0WFOKaULfIdbPKM4JAr4ubl+MEsl/XRe0ktaZP8fvU8kR2TeoxtIvpdhabZMP1Uw0xUY15Hkj5AzTbiGE/OLEPsWAQChqGo7GHtPhkFeyUgSOUQxVHzjgTPsoIpWDZ3s545hHsNVgjKdXu/IFPtvhajrys/U/lqGEVN9N2DjPH2wuvfcvqIOpcuoZmymEyWV2r7b4/9rR4bYQtjvZ/i8dZmKmrhu4qO+3MkHzG4sJ+hlu/OrBV5QQQP4vqXwpKHwCL9TEDjYjoE93Fg/Fb7FBC3UQdn2G/D2cSUb3FcoC5uCZM9xoBRXb5Yd3C9EKthfXWktykMOpSj+gqLRiGZREVb0SPAVqE4J5ZmxJ+dxNiXzUgHAEOlts5Ws2d96cYy9K7+xgmlThBOFon6kPVez6gbAST2wSSgmqLVM9w+2qUaqXrsSuFipQzSTRZ0LJ5HjFJuwxr0ckykSHqkwurQ3GUZGiUlKaqCYu5QGM9c3KCLDeJQ+0nmelwGMWc123b5BGSX6Y6tPRiUEu83DtkZV+kzJrODAkmyjpaIJe3Yl7Ub382FLcy70WU2ye3/eVh8c2hgMPlAi
 wJiHAJwc
 iTZm4AzprKz809cfID3evxf9fOKDZJgC61X8suJdkNHQ6Cm0ewOb3BXaDxZsUy5+4qzyBFl9Imy3KWgpbUyVf7/cNOMAFXHQ6ynXrQ/nVzOoquU9kmdt3SFtU0EjYgKql9xsguP+ujfgvwXWRuRDTVzHou0NekB5j6XuVFdzOm7JunjBFQUdAFOhraiax2hgfP8e6IR7hVG5go/W5a1uCp0284V/fKlne+BEM/OvrluxwJAXAhz43JWdB59InLz3XNgaYa8H3GY+C8Vzn2Eb96nPti26roo3RBjPkRFwMyri2ji/avutrUkO3zXg5hfMhf3p8y+NZMWj6pAXQHrPTjW3SZwKGbtUKx0AajwJHWUKwBgKNaWuZUMzH61M5lHgOl4MjTIuvuQmuyEVaupBu5HTNUAtVTf256MWpPKsDT5pSWobuwMMRHMq+ECVw21VkPVa2wtIGYZUAk0gPU/QnHEobwIq5rIxY903KPfP1UJHK3KZETlzmxHGtZ7y0o2uOefIuaUI58XjUIu9D9KQn1BrBjg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

bacct_add_tsk() hits a use-after-free if a group leader is freed during a
TASKSTATS_CMD_GET for one of its threads.

fill_stats_for_pid() only holds a reference on tsk, but bacct_add_tsk()
also dereferences tsk->group_leader, without RCU or a pid_alive() check:

    bacct_add_tsk(tsk)                  process exits
    ==================                  =============
    leader = tsk->group_leader
                                        release_task(tsk)
                                        release_task(leader)
                                          /* freed after a grace period */
    leader->start_time
      /* use-after-free */

The fix used here is to check pid_alive() under RCU before dereferencing
group_leader.

Fixes: 0e0af57e0e91 ("taskstats: version 12 with thread group and exe info")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/tsacct.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/tsacct.c b/kernel/tsacct.c
index 48320684c7c01..d8e941674fb13 100644
--- a/kernel/tsacct.c
+++ b/kernel/tsacct.c
@@ -30,8 +30,10 @@ void bacct_add_tsk(struct user_namespace *user_ns,
 
 	/* calculate task elapsed time in nsec */
 	now_ns = ktime_get_ns();
-	/* store whole group time first */
-	delta = now_ns - tsk->group_leader->start_time;
+	/* store whole group time first, or tsk's own if it's been released */
+	rcu_read_lock();
+	delta = now_ns - (pid_alive(tsk) ? tsk->group_leader : tsk)->start_time;
+	rcu_read_unlock();
 	/* Convert to micro seconds */
 	do_div(delta, NSEC_PER_USEC);
 	stats->ac_tgetime = delta;


