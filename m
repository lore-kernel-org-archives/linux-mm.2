Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50A5E606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 00:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QVzJYutf
Received: by kanga.kvack.org (Postfix)
	id 086CD6B05B1; Tue,  8 Dec 2026 19:20:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 036D56B05B2; Tue,  8 Dec 2026 19:20:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E68A26B05B3; Tue,  8 Dec 2026 19:20:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 79E0E6B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:20:40 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0043E12026A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 00:20:39 +0000 (UTC)
X-FDA: 85522538640.24.7B3FBBB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id E8BBC140006
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 00:20:37 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QVzJYutf;
	spf=pass (imf26.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796775638;
	b=oMhGLhN24LqJyyjA+8/dJ9mnrRux2HaXeRcpMAIqG9GWDUIVDYTwOg+pS8J4IT2I4JyblQ
	xBJWJh+p0IHDgHPR9EqYPa993DvHcyFkJWZxtKbB7Q8JF2KATglxz26YBr+qVZeNkMGPTW
	YLgNEeAEefJr8H9/dhSAgv+qCVNTw2I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796775638;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hsrxo0Bp0Q05N0HMwCXZjHtrE3xoob6GODrfEBiQW/o=;
	b=z1tI0V5fxQFgLLCVjm85Kyd6wd/tS+ufrRW3LKFf4Yqc0UHk5+tjrectWs872X0tAQKfoI
	TFe2Sobiffx3ugIwHzlGSlcWLF3TrUOVbxTCPTNoT1tiLgDpL47sW2o/9vRgJigKir7wj0
	r/fKPjBFHo9lnUT1e7yq4yyv2cpMqhU=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QVzJYutf;
	spf=pass (imf26.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CBD5B43453;
	Wed,  9 Dec 2026 00:20:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E9871F00A15;
	Wed,  9 Dec 2026 00:20:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796775636;
	bh=hsrxo0Bp0Q05N0HMwCXZjHtrE3xoob6GODrfEBiQW/o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QVzJYutfqMXTAzeH1x14f1VpiYQ7oa4MgMRJvvBmqDWibdOksMP1HtPBkPeeSelNB
	 tIABpVHzacNY9dR2LmRtYTLwiiEbmg/ashGxGOYlOLnDOpP6EIkSwdKsOZnLU5GSt5
	 WnLuLZWorAi/a8oeLRXND/0XMWSwB4ZgkaZozPvBPv5pnS2xLp+ORPjIFwCTTPTORW
	 vjSR5v3VLZX7vx6Xa4ROTfUaXS2czY+4aVt5bRrAD4QgMVgAGbge68/jWxLNqsWow5
	 pqxZNjhFvrOR8t0+vcGSduXbNgyDZ5ykDFC7BWT6u4JSbJNb0hBLKS143/1ijweqm2
	 x5ygfLbLdWq1A==
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfauth.ams.internal (Postfix) with ESMTP id E3CFC198003A;
	Tue,  8 Dec 2026 19:20:32 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Tue, 08 Dec 2026 19:20:34 -0500
X-ME-Sender: <xms:0J4Yaxj8eCn7D41TXmZ-vgb4vJc4SrCOopU9HFanjM6DAQW6pxhRpg>
    <xme:0J4Yax41JG2AkWUMypV6nDJi1BNhFaGbQmrq3KMufQUmlJV9yQyktLQ3YTICAX532
    M7NiGUBnGTl7HU6t2HlAlw2i8ThOHgVJ5aV0Z-TnVf1vxyaObErjZwY>
X-ME-Received: <xmr:0J4Ya8l43wRK29QKC0RN0T13KiGXZyqqTCDK-Zk4IJd5eYvW9H9VFNpKi0A>
X-ME-Proxy-Cause: dmFkZTFfkZwIue1ui3ncQH8oVquXwOEjDdRVflk8taQI3lKdNHnLKjDywgDJ3TADMy/a/Z
    PtEEvd4kqF1yu6jIrPJG362GSWE6C6E7JSl8UBtD3aEuZrdbKrO0sDG9J2Ew26tVfFYYvK
    ib67dzRlMsgHH1q0HnFOvg1tE8cB83VKLc33lpsqcUy0/gtqB7Bygw/KpQNGtdIo5NV5yv
    X9VwBRso5P7yAfCSRFpxwJATQGZmhsgRC0oe8l/0AbGJqWLOO3jFnPy1RL5H7aYtEbnDkr
    xVrciCzNFkNwAt1SUP5iSbQnVdIwLAFnSLHcSJiYwfsakeRmVBAC9/O7ti+Rt4RY+z9UCF
    UHV/6ZEGJaQ/rl8Nynk7MWD3tIMn0WY85yia3bc37knSni4IQ2fc0sH4hjX8Vtf4PfJveJ
    F+0cuqQw4lNsIELgE80NYlZhCsu8pwWNMJbJGMjX0vn2DwwG8KRESwABsQ0b1N6YVlG7gW
    HhWiFM+0fQqbegfXDb7MfDWY1JEjUkis11Eur8hpGol8N0cRTnTSaoEILiUYCH3t19QFZP
    6tljMd99fHQuQMwEGco466BRcrau1B/FQcaNhJRgcWMKsWHQ1Ml2EvMui+/RQ/MIr3U+g5
    dA9LwPRJs9SZiwZkpcFKh/GIybUzPSW3Lo3EDlFEtT/1GCUBQ190yN7lHn9g
X-ME-Proxy: <xmx:0J4Ya6PtadRUJiVGFyf51cZBs-Uc2GJ1TVSzY6i2ZHu0ejUbt-87Xw>
    <xmx:0J4Ya2pZSoRDNP5o_8hbT7G-WFEhnqdd7yoWG_6Gv4RI2hh6uPbMUw>
    <xmx:0J4Ya7vkEDpb60yaCsCwwj9MaIGwVL0D62QjTCWlJI--MMYH6HCtPw>
    <xmx:0J4Yay6H3_ZmhLhZZxfAgI7Is2ueh3ns-ghx0hndC0Vc4o_6NmQssw>
    <xmx:0J4Ya8SWFj0R4D7-Qyws7CCJX1um9QkgvvqFuP_OqTt9P1cVpxXb1TzN>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 19:20:31 -0500 (EST)
Date: Tue, 8 Dec 2026 16:20:30 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Matthew Wilcox <willy@infradead.org>, Chris Mason <mason@kernel.org>, 
	Gregory Price <gourry@gourry.net>, linux-mm@kvack.org, kernel-team@meta.com
Subject: Re: [PATCH] mm/shmem: skip fault-around during hole punch
Message-ID: <axide7USyCbBs4tV@shutemov.name>
References: <20261207230805.3005925-1-kas@kernel.org>
 <sashiko-outbox-257649@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-257649@kernel.org>
X-Stat-Signature: sd785bz678b9zyrqdqeswrrs3rcty1t3
X-Rspam-User:
X-Rspamd-Queue-Id: E8BBC140006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796775637-253765
X-HE-Meta: U2FsdGVkX1/pu+LVat/ZcZEV+/O8THyQtROx4IJldtHK9NGOyS+8Xa0flX8W9DJmwosTPUILIPwBuS8bPOUq9+zyBeXIB6gZy1xa8MkW7szNy7DMiAO6wpodFMqS4/uHR0TpXymOSQgEQW6CvYkR7eOsrVYTBj/9RYcPMyjdPFQqdv2FlwFiHznBP8LoIQLckUPn7yxpiYq24l77NAKEBOsikrE2VRTpaftwiJNKaNJogKtB22zWY7glgdgB4ORF299u4cfOjsVzH4exZFLw0gwf1vVyVXKeIkHVaz+UDNtVvvuMecDiSwM6x3RojTY7uZx3cN37Le0scCeh8PjOHBXLiObLw3TB4bst6xGAcFB2jSTSTG/s5AashFwoSB2lV9lZ+/3NTp/Y4aiktNj8bjRGorbZ997jHVPGflR8AJgmwlke4jhxBBlCKRl22mWcnYagvyhfBRIh2NZiWviisz3mxnhisDj+jAvv4ntiHNHf3x4H7Qf2CzlcwnwtjfcH+oNHCDbF5xEdDreBTt7yzW3Ca2BZ1tT/pnVRP45kzUvwmlw45+upeUhZvRt+dCC774cZ+u1JRlDw8uJcfGXbZSa4NopDpKoWyaA8ZBdODzD5wqxikmAedhWt0YxN/+18lqYF8UaNJigWeriMQtAWORWEpYdfveqMbsnj8aMh37WYAIAFqV8byNXD8jDJKz2JjLOgna+7RNSYUCFNch3bFdNz+H0xk2rpBffUOeuNETQuULzzXpVB8wXNttyw1n4pC4TDAUJv9fvdYxelpUI0uoG94MZbHFOJzf2SelBDZlccBsM2xOQUDCiioMDX1anCAn1zgjSUX7UIwfZxnEFmMWZ1y/tFLGakMFAXQRMqPa+Vck+YFmRKPlOcM398jNbxsm5sAn30mm8OyT9Ugd6UnLh1VLxo4z1u/HLKRObKkOjjkXNdI5b/6KlvjtzJf5WJmjhPdIQEncvXhiUc3Hd
 k5rySwt2
 cYZs8GwpV9XqYQaR2WzKWW1YwG4l5+Gq4g3yPsdewVSpr4OkVIuVPZ+wEE5X9BrVU7FLbtwLfmTj11yWlfMoBVzH1GTaD84Y0LDJ+XzBGOW+X+FGwu99CkBCX9WPmemLh35iCJeu/MnHZgrMe3ukIjhS9WBN7+OguyEIqeVfAYjRxYlUhq4FHS8YbUHGUdogHTbgdOQJYft7dltqRKmFVoflbiVXfBQXFuyUJCWHETMG0uV2Aw9GosTkNEosVB68EuOmdmyX7W72HTIPJgC86qW2xlZR3dLxYD5saUuTjhw74bMu2HdweIUu6I6TgL8k+6/uaDgxQ2uR7HIrlK757EvXY6SouLPWN9f8jmi4qpJskPPsS8d3ChvRcJUSey7Jqpud5PIaF5NhdUZdwJDnMpbefMzkSX75kUCTy8wt82uy7S23oaeTZK4JHmynKjVp6aGxA25K4/l39fNI6OVA4BQA5D3rrSV2I+EoU7EvMbYecizlFwGSjTKkffb9HE94XIkg3yVqnDVtKF/U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 11:08:20PM +0000, sashiko-bot@kernel.org wrote:
> Can __shmem_faults_blocked() return a false positive when a sub-page hole
> punch leaves [falloc->start, falloc->next) empty?

Yes. It only costs a skipped fault-around: shmem_fault() finds no hole
and maps the page. The single-page callers are not affected.

David, could you fold the fixup below into the patch?

> Does calling shmem_faults_blocked() in shmem_map_pages() introduce
> inode->i_lock contention on cached read faults during any fallocate()?

shmem_fault() has taken i_lock on every fault during fallocate() since
f00cdc6df7d7 ("shmem: fix faulting into a hole while it's punched"),
against the same truncation batches. Fault-around now does the same,
once per fault-around.

A flag for a punch in progress would take both off i_lock during
preallocation. That is a separate change, but it seems worth doing.

David, do you want that patch now, or should I put it on my backlog?

The fixup:

diff --git a/mm/shmem.c b/mm/shmem.c
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2990,6 +2990,7 @@ static bool __shmem_faults_blocked(struct inode *inode, pgoff_t start,
 
 	lockdep_assert_held(&inode->i_lock);
 	return falloc && falloc->waitq &&
+	       falloc->start < falloc->next &&
 	       end >= falloc->start && start < falloc->next;
 }
 
-- 
  Kiryl Shutsemau / Kirill A. Shutemov

