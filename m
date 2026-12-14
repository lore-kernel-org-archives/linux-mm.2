Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8F403606A329
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 06:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Id0ZSJIN
Received: by kanga.kvack.org (Postfix)
	id 51FDF6B05B4; Mon, 14 Dec 2026 01:30:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D2186B05B5; Mon, 14 Dec 2026 01:30:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3E5956B05B6; Mon, 14 Dec 2026 01:30:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1DEE86B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:30:39 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 95EB914025A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:30:38 +0000 (UTC)
X-FDA: 85541614956.08.B60C3AA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id C7081140003
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:30:36 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=Id0ZSJIN;
	dmarc=none;
	spf=pass (imf26.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797229837;
	b=FKRTONDQxgINA+hMvbdFzBGmPZl5DM2OCYtfwoQYslNfHfRdwBfZXbEJS9fQofvJOKtZXU
	DMdyljbsW18XugiqsZSAoOcyL76NAAvbBWM92wRI2GkqsZnh9Pm6wDLaDge80VMQ0IXDSe
	3y9qwyFDWLZJEDUP78KsPtPPGePUr/o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797229837;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aB0oofxbLvkSWkvJnSxgrVPcgKOK9uIkIdMQjzyN8TA=;
	b=ClJhBcjnBrDx1Wb1DhxCcNthoy4X+Pjjn9b1kvfNojoIeX730K8UZD5MY07DNNEU2AWwYv
	Y9KvbYZajrl25Q+yucT5CG2xHJNTClyMEzsMY1gSBhQwZYrC8bPFPZgxvDb12isp0klj2P
	PSX1y4njXh7Rk8Iaex9l9dvgjTOnnjc=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=Id0ZSJIN;
	dmarc=none;
	spf=pass (imf26.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F0B2840DFA;
	Mon, 14 Dec 2026 06:30:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CCD01F00936;
	Mon, 14 Dec 2026 06:30:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797229835;
	bh=aB0oofxbLvkSWkvJnSxgrVPcgKOK9uIkIdMQjzyN8TA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Id0ZSJINqk7Wbtf3dB7TxsEd9+ea8YW7TkjBpdyLcfC0uKjYEGgZ2bhSWSw5Cp5w8
	 HenTV5phLZ/Nlp+9Z9Gnkfai3whQHXueQ2kDlqcrNoLgfPOYBrs4+9AdruqxwLncoX
	 y0renfzaXAhhMANTKgul3F2y3mq4C2FpCpULwtLc=
Date: Sun, 13 Dec 2026 22:30:35 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: syzbot <syzbot+3a6ef48975242c6cabb2@syzkaller.appspotmail.com>
Cc: jack@suse.cz, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 syzkaller-bugs@googlegroups.com, willy@infradead.org
Subject: Re: [syzbot] [fs?] [mm?] KCSAN: data-race in xas_create /
 xas_find_marked (8)
Message-Id: <20261213223035.f351ec0c3b42dbf9c655cc0d@linux-foundation.org>
In-Reply-To: <6b1f898f.77af066b.f53e0.01e7.GAE@google.com>
References: <6b1f898f.77af066b.f53e0.01e7.GAE@google.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: C7081140003
X-Stat-Signature: zb6uasywt174y845hg5u7ms1nsj58nw1
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,NICE_REPLY_A,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797229836-434685
X-HE-Meta: U2FsdGVkX1/g4wu5ty8ssbLgIWALRE5daIBx71ZU3IwXvMuM2wVCmdX2tCsKVZgTrNehJ+QJShZUBYsjkj6jLkyZiQ3XckhASidi6FIypzW7/DCy/wv4EKRTk94GdAF21WWfaOnD4Y0HtGa5Ovg4KhCbjR85SZta1KVZB56dYUD5HZIaPAk0ODig/S5KpPhuotWg9qKDdgXsCcVQ1lygmv4mqdrjfhClBWkubFRe9rqMYWbo4OoOMQMNGlA3iODPpw+VELvCGro9nTXJC1w+TAtdeQ7aubJjHsHna5TeXEWdEZnkJA80Qubz4esURb5w5FW6nVd8KJhZdTf3StQb6z1TWVILVOpMJpPG1ZSm2ZH3l4SjQB8GZbw72C/IpYvR+SLnN2wBx1rmNhXzrF+Ss1zVIeNdIRPr+uw0D/rcv0K8w/xJcBOGdXCVhppg0h0X+javeOf+3LroAsAS06I2o1kDLfpIsj0nFZguwx8fXTwYOriily0DR0/9gT86uLQVtwQXdnoFaH1ToxrSQA2OPWoqT3r9Fwaftl417pjNXnDigLB0zPtXgT5e0TwohxbrfMR76sRO/F3/UzKW/u72wLcxQ3ImhHmRNZdCpVT3GY71txkm41cDF6banD+TFdkXEpROE3A2s5VQB9tfYMC5q4Xg0F4hUW63fP8+/f7Tmvvi6L8QcfeFz3IpRIhEJxWh+d3utDkeJh7d2xDWpll1vyc56taDExe8i7/OFfZYExm/Nx1uWRy9SWKDlyjnxBhgxre5TjZJYZ9eTgDkhmO6KUVQPrkzAH4C3w5d+cLAypHItGeeqFGo41kMR7vn9J3vz8bnIj5o4G9lqIygxqwuvKHVF+puObmwHDDhrZdp27eYF1Z6Cb7OPK22U0RHphAJLHEnPbhDCurywCHs1nbcAR/t8kE8VTSlmK4BMpwV6v9duaHog1Zdgx7Ux7ZVLTjjXx+x+xsgi9IQ3MlSklG
 0JX+eqKX
 yL4ncvnlgYVzXz6dXHehAWnycx2i/UT9Ser98HY1ohB7gOgah62MlVPCifN2SDgJ8Sw7WdG30E71OTyQIbxC0K6R/n1fXqhYrY/4VfENNjicnh98fnf9bm3iVuliLTKgt1szmRtIRitrBVJHLBygSBiLKtgQJauLyMvijJoitGLW1+WEKk7durlrEKBmMrFISjc2MkpjvmoM4B86GIe7fcFTYGzxvSUtD7ANbO7+sIVzNxmsUzUo7e4iWYzQEbldXm6curRLpPzqx/Tr37gPQGZU+gkH5AI8sYiRcJPS5CyIydC9Wn0pAeOIqKWsgGXy2oyG+RNqCIxLUpSBwdknfgulZu+yDssyBTKFV73gnhUWXSPCscVCjiGFMoPnysw5QqPoD0++DPNsZhxajbna7aB0e7XNyI352IsetFyBwO9g1EMW19KbI0SXHs5UuXZj4wjNshhzas2Kpt/FxW3XaW1Gtepz6bBugP45iJfBYAdj3eCLDsctHxQbzLDVODuC0qspT/wE0UvzOQdEahwke8Sio+jmW5myxzR3eCof4fnxZu/R87enm84SORUNGuIYi3H14tRy4SrJm0GlgFkBDEie+0yIaYY9ygjWaurP9SLFrL1ABJn0Rhc3bkFE12shVPfAksFwhIl/4HWlABn9xjnp1rCrRX6P4cwT32HapbOkW3lvnP4El8s4CVeo56Nx9Lklr+q2kM1a/JkaK+5tO45nPLcjr7W/+9vEIasRy456bct5/v9IJqeqd4z7xQ7H4QwuWaf0UHcWh1QZSZLGTHY0iwUP1j65VNh4g37SbWLopZFd8eMbE71kakFNM/WVc/1aKQ2ySkAFWxYZUFpxfYdsDZWf4NZf1HAWhThjF3eHFQJYtZ36h15zLVUjsU4xai+JMSQC5jVRdwjbLF9avFkU5uqji9aoLbVz7+pZlE+587IBbY6Vew19HBju/qDTZd8BTDXxMfQrioXwQJIQJ4clnSMrF
 s6aQPH+b
 COgD5IasjxQXWCsxJinlOmBAfgZuE3gV/Bcx1PHp618fvI5MhjEjsaGXf7Q4wYdJgsS8XW3C0d/iLwvZo3khgdPUJtfsTii6jwamX3lr+xWKTrLLB387Ubow2PrmmV06yi51NKQwdKxnWoEk1rrp0ci9QUygrmI8QtQgcYvK8iZNy5sy++MlIQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 22:15:43 -0800 syzbot <syzbot+3a6ef48975242c6cabb2@syzkaller.appspotmail.com> wrote:

> syzbot found the following issue on:
> 
> HEAD commit:    c7e6e95444f8 Merge tag 'ksmbd-for-7.4-rc7' of git://git.ke..
> git tree:       upstream
> console output: https://syzkaller.appspot.com/x/log.txt?x=12119d6d580000
> kernel config:  https://syzkaller.appspot.com/x/.config?x=56904b035e217f5a
> dashboard link: https://syzkaller.appspot.com/bug?extid=3a6ef48975242c6cabb2
> compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> 
> Unfortunately, I don't have any reproducer for this issue yet.
> 
> Downloadable assets:
> disk image: https://storage.googleapis.com/syzbot-assets/9d876320e666/disk-c7e6e954.raw.xz
> vmlinux: https://storage.googleapis.com/syzbot-assets/7205595b4e60/vmlinux-c7e6e954.xz
> kernel image: https://storage.googleapis.com/syzbot-assets/a6b3a010537e/bzImage-c7e6e954.xz
> 
> ...
>
> BUG: KCSAN: data-race in xas_create / xas_find_marked

Thanks.  This should be fixed by mm-stable's 1d67c218bb60 ("xarray:
initialise the offset of a new root node").

