Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3DE4F606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 12:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnX9PZdx
Received: by kanga.kvack.org (Postfix)
	id B71416B00EF; Sat, 12 Dec 2026 07:57:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B228A6B05B1; Sat, 12 Dec 2026 07:57:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9C3416B05B2; Sat, 12 Dec 2026 07:57:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 6D0B86B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 07:57:38 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3BDFBA0CA7
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 12:57:36 +0000 (UTC)
X-FDA: 85535332512.10.81405B4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 2A8101C0004
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 12:57:34 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lnX9PZdx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797080254;
	b=k4AfJU9vfKKMcF9f1uOC6WxMVveuF/P58ORVcpvC729xhLS2bb8HQFqpzWlUaZ2yhFzEJB
	nGrC6L37JLe4cgQydPmZaswKT6pMW+qlpQmYpYgohv/pE6z8lsCOyVv66IPjrXpekaJK3d
	RarO03O0Ih9LSR52WiZ1beIVOwgLjGU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797080254;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Qez0ZS+R27y+yhRKzIpji9LDiCux49X75InG6c3ustU=;
	b=znze6vAaG7H+7LGQkLAnAcrExIhixLeg7INFqz4qU97lwM0O4dLKsr1VYQNQHaJU+4HTKs
	nGE+BoYEwryfnk0bpfRJ/gqWWK4UCKMKJTIXViwczblkoRVOJI8374i92AIYoOiAQhr+z2
	ntHDcSIDw9+8a1bT/QMZn3KUjn99d+I=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lnX9PZdx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 43D2A60E0F
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 12:57:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A03CC1F01562;
	Sat, 12 Dec 2026 12:57:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797080252;
	bh=Qez0ZS+R27y+yhRKzIpji9LDiCux49X75InG6c3ustU=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=lnX9PZdxuihoWdFcDQ5tS+qHRZIZ1L9931oHr/7pai4rlxZemOJtNarzH40sHRZxZ
	 JSQUk+BH6FphBBDA0OEMRaShnbgChsFAvrI1jQkszFdWfkgbUn78Mr3ubY9EbCWudf
	 kQg7Py40coIM5IAv95UM2Lb5lqgHKOSBAxKUjNjY8jWaNvsDvbRu8Pnejllia+eatb
	 FCNzRx3KW/6qNEHmx6S7lzs0Zmu9uovC7JbHCVdM6YJgFull7CV6LD3NgDy6e1Voy9
	 cEeDvz4V7RnmG718HU5r+SChQrNC48uOJuvvK1VnJH+KiA2x4BpCZVZP4FhMsODw+z
	 dIE1TCvveX8Pw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 0826E780043;
	Sat, 12 Dec 2026 07:57:32 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Sat, 12 Dec 2026 07:57:32 -0500
X-ME-Sender: <xms:u0QdazoquD96jRdOE6xtwZmMpmSANx3c2x1r9DR9UagdmD_yG0wfIg>
    <xme:u0Qda4fqYKwtgy6aEha7l0h0ReXJLkTleI_WAQEKO2v_331HheeZV4lxpvBAqjBTI
    pMAl0EYL0rLhuU7uRrwincicieRyq82E5bkv1wc1nWScFqzDHIfOvPr>
X-ME-Proxy-Cause: dmFkZTEvdAfvPQB/VKV8fIQoV8GnOFUyGZ4ZdgB/NxQI5PAexH6X8kLwNi9LAHIao0ERbl
    Zu+2t7oKksHRjpKW7BtIj7rVqeygFBejdX1XRraIWofQAZ8pMCyICd6lzbDM2OkN2BhezM
    c1VqXFh99Y/7uLOpTq+cFXC2XsMoHmQd2vxQNYXK2HnUMAubcRYd/nij4sesJahCgt2tXO
    ZQNjU3Pp0IWkKhuCtqmkueKn93XInrOzeY0u7+J4NF7PXY2FV01leQoPrYu63E/aqslVhC
    nMNehxA57ZlJ0k0d7AhdEufHb6lOkiITR940rhH385KIX2taPrBUezE4qZvMJcncQmCABT
    z5RNppSme1asjSazEakOUT/RtAQZX1/qYftlGKIFyrOJ6dtPnDtV26jcRP9kc8H+9llINU
    RQyNnle4XgrYsgkep9qariDkyRN6feyzkDUCqsXHdWVK2lZ+Ofqk6G1HKk5ifMZZRNP/bx
    5YA8zYc/tZcqtwHygyAg5pgFPwJklfc6F/C/6ekctiaWSPIXy8gS5uheKWhZZd7l3LrYnM
    NU3NTatwymdMigcSDvpvTV5S5joPlHWCF0wBH0/hLSGnMnVjKCU8tSeAUrqAYNa0JuG30Z
    m6hienJhKh9iz1hQg0UwsI6jlQgZOVVYPwSLVer3WqIN+dCNatRPdhph780g
X-ME-Proxy: <xmx:u0Qda4gp_IVBzcyQ4dhlB-O-JIvwyGYG5xJu2kQMcSiD9QihRuxeGw>
    <xmx:u0Qda5KwDP69hcrCaVIPM54gsY08gGMenEOe2e3mN_mB0KP4dXDorw>
    <xmx:u0Qda_lnO77OX_lLsW0OjQ0Jju83w2ahkhAzXLzHNpWI8ny8hFybKg>
    <xmx:u0Qda5N5q3hPuD6H6qzDLnjQSZdXkiMsRaSYxZu1kel2rApFwOBI3Q>
    <xmx:vEQdax73sHrdniQ2piN-1vKhHN_R_qB91i_dl4F1IqRdNoWwun7JRY7u>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id A50F7F60088; Sat, 12 Dec 2026 07:57:31 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 07:57:11 -0500
From: "Chris Mason" <mason@kernel.org>
To: "John Hubbard" <jhubbard@nvidia.com>
Cc: "Christoph Hellwig" <hch@lst.de>, "Carlos Maiolino" <cem@kernel.org>,
 linux-xfs@vger.kernel.org, "Darrick J. Wong" <djwong@kernel.org>,
 "Dave Chinner" <david@fromorbit.com>, linux-fsdevel@vger.kernel.org,
 "Jason Gunthorpe" <jgg@ziepe.ca>, "Mike Rapoport" <rppt@kernel.org>,
 "David Hildenbrand" <david@kernel.org>, "Peter Xu" <peterx@redhat.com>,
 linux-mm@kvack.org
Message-Id: <1797043635.1.22966.0@kernel.org>
In-Reply-To: <9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com>
References: <20261210190441.31702-1-mason@kernel.org>
 <20261210190441.31702-2-mason@kernel.org> <20261211065803.GA27134@lst.de>
 <9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com>
Subject: Re: [PATCH 1/2] xfs: don't retry unaligned dio on every -EAGAIN
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: gwg7wbyot7chyugx43webnn5gnqshhuz
X-Rspamd-Queue-Id: 2A8101C0004
X-HE-Tag: 1797080254-907303
X-HE-Meta: U2FsdGVkX1+rcvPFrO8n+lGTgIKr5jbjRx52mblhBm6Fcf3Psvz+tifzLxjwPQ/6Pu0VBde33inHUGK6nqpUx/0Hmxz6g4W45RsO//NpvJj4fbtGj+ZtzmrDubeuwlbERG1lJbiLWkEIyhamZAitGAUcIqWuYx9GbG7Uo9rJbPaDJIsbeSpd0wCq22UfmuSe1m1uBLUHGuExlinr72/Ufh16Q9j5Lwa7yfNIIgrqDCsckdfeM0D7OhHndwX1peKR6ZFSymgW+3rmmKiU2ZrHX0JikJkZuB5a3FtXO7/1ypsqI33ZgO71RRenPgrFRnL+piQbtFzwJVMFOTqQSmvxqemMPQL9I0ccdqvISVFLT/fegrOf8YouDEvf4MFD/+MZrOkcxBy3EDDzi57vw+Io4EUZuQbhHkfqCGtZ0q2//2t/eAiXMzQhB2AxLRLaY6pWCGoHSUgYQglGMdJRLzF1ASuJp8vMKAaJkv3+MtdeCeDx7TKwlvWmB71+RIo5F1UhSkBw/eSI/dcbeeMNZOD23gVfUtppQeCzSkXiX4+wnYONkIGTzi4EpN7rD6S1ZwMJRbKMoXlYzz7O/TSKD8OkNZFrgkdfl/+L30823pm9Rxn2hYxHyipe2icCSKg1vI6/IVwAnbSxg4bD58ZmQq1LEWWvaHfQn+AkcxgCQKwYOaOYrzQ95211IW2MQ7szRWeQ2qUT+rqLMOUpTWCzHZ1sK0okphj3XOKfWBI+5Dy2i5A7f03Pp1MC0/xmwCWfK9vtsYOY+iMKETNRPOxWK1fEHGzppNC7R3siHr0czz/qSoAXZMe+bzFvzkXaXTv72fn4j9HhEGtmCnqPrOef2DlojanTLWDGrVnVYQkgk77tfIrp8T8bVbEXhX4N+kxuttR4808tDsdh4YY8AqezhUd7QWgopKfvotUletI6nuVs+PhLx/YakAetGykYmNwv5rxskJQdZEK01MNhlIY64kn
 GzujNVbv
 K+yIzEUvH1lNZjTY/En0R6u7nMF7Sb/gcyMxETMTziSegQP7WUGv2jFWUdKWq5mwVVOTccbimYvK37UZY9PNvHBhgvK/XmtAPixxEwiU04YJ+Zon2dZHks4OmeISJrg+Aodt6BTcZ4rMqjBVuNNBtj6nd57QLz34zC99fEmcdNybx7cEK9ew6HC30Qj8/TcVHoxVuQOBY1JV9kCFSlOePDmX4Dg/2S+Wlj5dCX6QZmvaV5/vt20vLbZYnc1rPi8jppBkCccIt95DIObAVlxqSri5RduidHXHqncIF237k40tf+Vo77twPsJSWVl8v6i3imRsajWOjxcV+HQ5qHBLwPXVCX3akVcsGF0MEWFK7XYkXrug7lhnhK893uUt47P+qQXZXP6zFOGoziClkCvpL8vxGPv4Yu5Ek45/D//OBz4ksj/I2I1l33XNrG/XTlvq/vKhbNC4nUhRxDcmc8gy6s8zkJzQSLcS8A3NrDKcITH9ROHdMszlWgwfz2+Ceo2X/xREeUW1p3rq5Wwx8qyL57xibZw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026, at 9:17 PM, John Hubbard wrote:
> Thinking about this, I agree: it seems to me that using -EAGAIN, instead
> of letting the -EINTR flow back organically and naturally, was in fact a
> design mistake. Because it introduces an inconsistent, and I think wrong
> return value for killed tasks.
>
> In other words, something like this seems like the right thing to do:

[ ... ]

Thanks John.  The bots tested returning -EINTR there, and it keeps a
killed writer from spinning in XFS.  XFS still needs its own fix, since
a ublk server can return -EAGAIN too.

There's one side effect.  iomap_dio_complete() ignores -EAGAIN, but it
already reports -EINTR to fanotify as a filesystem error.  So a task
that's killed while waiting for the mmap_lock now raises a false error
event.  This fixes it in should_report_dio_fserror():

 	switch (error) {
 	case 0:
 	case -EAGAIN:
+	case -EINTR:
 	case -ENOTBLK:

-chris

